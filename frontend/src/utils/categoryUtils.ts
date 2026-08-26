import emojiRegex from "emoji-regex-xs";

export function isSingleEmoji(char: string): boolean {
  const regex = emojiRegex();
  const match = regex.exec(char);

  if (!match) {
    return false;
  }

  return match[0] === char;
}