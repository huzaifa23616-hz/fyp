# Skin Nova model

The Flutter scan bundles `skin_nova_3class_final.tflite`. It was exported
from the trained checkpoint in `skin_nova_3class_final.keras/` using
TensorFlow 2.22. The export keeps float32 inference and includes the
MobileNetV2 rescaling layer from the original model.

The input is one 224 × 224 RGB photo with pixel values from 0 to 255.
The three output scores are ordered Acne, Psoriasis, and Nevus.

When replacing the model with a new training run, use the TensorFlow Lite
export cell in `Colab Notebooks/Skin_Nova_AI_Model_Training`. Keep the input
format and class order compatible, replace the bundled file, and rebuild.
