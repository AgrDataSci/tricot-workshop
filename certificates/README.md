# Certificates of completion

A blank certificate and a script that fills it for every participant of a workshop. Every word is drawn by the script, so the template holds no names, signatures or course details.

![Example certificate with placeholder names](example.png)

## What is here

| Path | Content |
|---|---|
| `template/blank.pdf` | The background only, frame, hexagons and ribbon, vector, no text |
| `make_certificates.py` | Draws the heading, name, course text, signees and logos on the blank |
| `course-example.yml` | Course details to copy and fill in |
| `participants-example.csv` | Participant list to copy and fill in, one `name` per row |
| `fonts/` | Inter, under the SIL Open Font License (`fonts/OFL.txt`) |
| `example.png` | The certificate the example files produce |

## Make the certificates

1. Install the packages once with `pip install pymupdf pyyaml pillow`.
2. Copy `course-example.yml` to `course.yml` and `participants-example.csv` to `participants.csv` in this folder, then fill them in. Git ignores both copies.
3. Check the layout on the first participant.

   ```
   python3 certificates/make_certificates.py certificates/course.yml certificates/participants.csv --sample
   ```

4. Open `output/sample.png`. When it looks right, make the full set by running the same command without `--sample`.

The script writes `output/certificates.pdf` with one page per participant for printing, `output/individual/` with one PDF per participant for sending, and `output/certificates-individual.zip` with the individual files. Git ignores `output/`.

## Course file

| Field | Required | Meaning |
|---|---|---|
| `issuer` | yes | Who awards the certificate, as it reads after "By", e.g. "the Organisation Name" |
| `course` | yes | Course title, printed in quotes |
| `start`, `end` | `start` | Dates as YYYY-MM-DD. The number of days is counted from them, both days included. Leave `end` out for a one-day course |
| `place` | yes | City and country |
| `signees` | yes | One or two people. Each has a `name`, up to three `title` lines and an optional `signature` image. One signee takes the right slot |
| `logos` | no | Logos under the ribbon, top to bottom. An id from the [maniva-reports logo registry](https://github.com/AgrDataSci/maniva-reports/tree/main/logos) or a file path |
| `ribbon_logo` | no | An emblem on the ribbon, e.g. `../assets/img/logos/1000farms.png` |
| `project` | no | Adds "Implemented under ...", e.g. "the Project Name, funded by Funder Name" |
| `date_format` | no | How dates print, as Python strftime codes. Default `%d-%m-%Y` |
| `language` | no | A key of `LABELS` in the script. Default `en` |

## Signatures

Signature images never go in this repository. It is public, and a signature here could be copied onto certificates nobody signed.

- Keep signature files in `certificates/signatures/`, which git ignores, and point `signature` to them.
- Leave `signature` out to sign the printed copies by hand. The line and the name print without it.
- Use a scan of black ink on white or a transparent PNG, cropped close to the signature.

## Languages

Every word on the certificate lives in `LABELS` in `make_certificates.py`. Add a language by copying the `en` block and translating it, using the terms in `../translations/glossary.csv`. A person who knows the language reviews the labels before they are used, as for the slides.

## Instructions for AI agents

- Ask the user for the course details and the participant list. Never invent a date, place, signee, title or funder, and leave out what the user does not give.
- Write the details into `course.yml` and `participants.csv`, never into the example files, and never commit them. They hold personal data.
- Copy names exactly as the user gives them. Do not reorder, translate or correct spelling. Flag names that look out of order and let the user decide.
- Never add a signature image to the repository, and never draw or imitate a signature. Use only an image the signee provided for this purpose.
- Run with `--sample` first and look at `output/sample.png`. Check that the name, the course text and the signee lines sit inside the frame, then make the full set.
- Give the user the combined PDF for printing and the zip for sending. Report the choices you made, such as a dropped funding line or a shortened title, in one line each.
- Logos come only from the maniva-reports registry or from files the user provides.
