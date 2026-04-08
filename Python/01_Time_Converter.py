def convert_minutes(total_minutes: int) -> str:
    if total_minutes < 0:
        raise ValueError("Minutes cannot be negative.")

    hours = total_minutes // 60
    minutes = total_minutes % 60

    hour_label = "hr" if hours == 1 else "hrs"
    minute_label = "minute" if minutes == 1 else "minutes"

    return f"{hours} {hour_label} {minutes} {minute_label}"


def main() -> None:
    raw_value = input("Enter total minutes: ").strip()
    total_minutes = int(raw_value)
    print(convert_minutes(total_minutes))


if __name__ == "__main__":
    main()
