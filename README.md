# claude-ux-ui-design-skills

Bộ "Đội thiết kế": 6 skill cho Claude Code (và các agent tương thích) được gom về một chỗ.
Đây là **bản sao nguyên file** từ repo gốc. Mọi bản quyền thuộc về tác giả gốc, xem `licenses/`.

| # | Skill | Vai trò | Thư mục | Nguồn (commit) | License |
|---|---|---|---|---|---|
| 01 | UI UX Pro Max | Nhà thiết kế app | `.claude/skills/ui-ux-pro-max` (+ `design`, `design-system`, `brand`, `banner-design`, `slides`, `ui-styling`) | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) `95b29e8` | MIT |
| 02 | Taste | Giám đốc mỹ thuật | `.claude/skills/taste-skill` | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) `952435f` | MIT |
| 03 | Impeccable | Phản biện thiết kế | `.claude/skills/impeccable` | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) `bc91dce` | Apache-2.0 |
| 04 | Archify | Kiến trúc sư | `.claude/skills/archify` (+ `archify-pr`) | [tt-a1i/archify](https://github.com/tt-a1i/archify) `528adc4` | Apache-2.0 / MIT |
| 05 | Understand Anything | Giáo viên | `plugins/understand-anything` (plugin) | [Lum1104/Understand-Anything](https://github.com/Lum1104/Understand-Anything) `772c02e` | MIT |
| 06 | Diagram Design | Chuyên gia sơ đồ | `.claude/skills/diagram-design` | [cathrynlavery/diagram-design](https://github.com/cathrynlavery/diagram-design) `00d7c91` | MIT |

## Cài đặt

```bash
git clone https://github.com/sethinh/claude-ux-ui-design-skills.git
cd claude-ux-ui-design-skills
./install.sh              # cài cho mọi project: ~/.claude/skills
./install.sh ~/code/app   # hoặc chỉ cho một project
```

Understand Anything là plugin (có hooks và agents), nên cài qua marketplace của repo này:

```
/plugin marketplace add sethinh/claude-ux-ui-design-skills
/plugin install understand-anything@sethinh-skills
```

## Dùng thử

- "Làm landing page cho quán chay": UI UX Pro Max và Taste tự kích hoạt.
- `/impeccable audit`, rồi `/impeccable polish`: soát và sửa lỗi "AI slop".
- "Vẽ sơ đồ kiến trúc repo này": Archify hoặc Diagram Design.
- `/understand`, rồi `/understand-dashboard`: tạo đồ thị tri thức cho codebase.

> Lưu ý: UI UX Pro Max, Taste và Impeccable chồng chéo nhau. Nếu agent bị rối chỉ dẫn,
> hãy xoá bớt thư mục trong `~/.claude/skills`.

## Cập nhật từ repo gốc

Các bản trong repo này đứng yên ở commit ghi trong bảng. Muốn cập nhật thì clone lại repo gốc và chép đè thư mục tương ứng.
