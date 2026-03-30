import os

def create_directory_structure():
    # Define the list of folder names
    folders = [
        "checkpoints",
        "loras",
        "vae",
        "text_encoders",
        "diffusion_models",
        "clip_vision",
        "style_models",
        "embeddings",
        "diffusers",
        "vae_approx",
        "controlnet",
        "gligen",
        "upscale_models",
        "latent_upscale_models",
        "hypernetworks",
        "photomaker",
        "classifiers",
        "model_patches",
        "audio_encoders",
        "model_gguf",
        "clip_gguf",
        "encoder_gguf",
        "vae_gguf",
        "select_safetensors",
        "select_gguf"
    ]

    # Create each folder if it doesn't already exist
    for folder in folders:
        try:
            os.makedirs(folder, exist_ok=True)
            print(f"Created: {folder}")
        except OSError as e:
            print(f"Error creating {folder}: {e}")

if __name__ == "__main__":
    create_directory_structure()
    print("\nAll folders processed successfully.")
