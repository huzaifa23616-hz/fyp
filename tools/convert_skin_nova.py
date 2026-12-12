import csv
import os
from pathlib import Path
import sys
import tempfile
import zipfile

os.environ["TF_CPP_MIN_LOG_LEVEL"] = "2"
sys.path.insert(0, str(Path(".dart_tool/model-conversion").resolve()))

import numpy as np
import tensorflow as tf

checkpoint = Path("skin_nova_3class_final.keras")
asset = Path("assets/models/skin_nova_3class_final.tflite")
input_shape = [1, 224, 224, 3]

with tempfile.TemporaryDirectory(dir=".dart_tool") as temporary:
    temp = Path(temporary)
    archive = temp / checkpoint.name
    with zipfile.ZipFile(archive, "w", compression=zipfile.ZIP_STORED) as bundle:
        for name in ("metadata.json", "config.json", "model.weights.h5"):
            bundle.write(checkpoint / name, arcname=name)

    model = tf.keras.models.load_model(archive, compile=False)
    assert model.input_shape == (None, 224, 224, 3), model.input_shape
    assert model.output_shape == (None, 3), model.output_shape

    @tf.function(input_signature=[tf.TensorSpec(input_shape, tf.float32, name="rgb")])
    def predict(rgb):
        return model(rgb, training=False)

    # Freeze the exact inference graph so variable reads and training-only
    # augmentation do not enter the exported model.
    from tensorflow.python.framework.convert_to_constants import convert_variables_to_constants_v2

    frozen = convert_variables_to_constants_v2(predict.get_concrete_function())
    converter = tf.lite.TFLiteConverter.from_concrete_functions([frozen])
    exported = converter.convert()

    interpreter = tf.lite.Interpreter(model_content=exported, num_threads=2)
    interpreter.allocate_tensors()
    model_input = interpreter.get_input_details()[0]
    model_output = interpreter.get_output_details()[0]
    assert model_input["shape"].tolist() == input_shape and model_input["dtype"] == np.float32
    assert model_output["shape"].tolist() == [1, 3] and model_output["dtype"] == np.float32

    samples = []
    with Path("Dataset/fitzpatrick17k.csv").open(newline="", encoding="utf-8-sig") as handle:
        rows = list(csv.DictReader(handle))
    image_directory = Path("Dataset/fitzpatrick17k/data/finalfitz17k")
    for label in ("acne vulgaris", "psoriasis", "nevocytic nevus"):
        for row in [row for row in rows if row["label"] == label][:3]:
            image = image_directory / (row["md5hash"] + ".jpg")
            rgb = tf.io.decode_jpeg(image.read_bytes(), channels=3)
            rgb = tf.image.resize(rgb, [224, 224])[None, ...].numpy()
            samples.append((label, rgb))

    largest_error = 0
    scores = []
    for label, rgb in samples:
        expected = model(rgb, training=False).numpy()
        interpreter.set_tensor(model_input["index"], rgb)
        interpreter.invoke()
        result = interpreter.get_tensor(model_output["index"])
        np.testing.assert_allclose(result, expected, rtol=2e-4, atol=2e-5)
        np.testing.assert_allclose(result.sum(), 1, atol=1e-5)
        assert result.argmax() == expected.argmax()
        largest_error = max(largest_error, np.max(np.abs(result - expected)))
        scores.append(result[0])
        print(label, result[0].round(5).tolist())
    assert any(not np.allclose(scores[0], score) for score in scores[1:])
    staging = temp / asset.name
    staging.write_bytes(exported)
    staging.replace(asset)
    print(f"Exported {asset} ({asset.stat().st_size:,} bytes)")
    print(f"Checked {len(samples)} photos; maximum score difference {largest_error:.8f}")
