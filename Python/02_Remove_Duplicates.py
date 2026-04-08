def remove_duplicate_characters(text: str) -> str:
    unique_text = ""

    for character in text:
        if character not in unique_text:
            unique_text += character

    return unique_text


def main() -> None:
    text = input("Enter a string: ")
    print(remove_duplicate_characters(text))


if __name__ == "__main__":
    main()
