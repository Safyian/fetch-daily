# Fetch Daily 🐾

> "Fetch knows your pet's insurance. Now it knows their day."

**[Live Demo](https://fetch-daily-landing.vercel.app)** · Built for [Fetch](https://fetchpet.com.au)

---

## Screens

<p float="left">
  <img src="https://github.com/user-attachments/assets/9cb780a9-5d6c-4cf7-bb7d-31c8b5ca8a12" width="19%" />
  <img src="https://github.com/user-attachments/assets/4b930cb0-f029-40f0-87fc-80d4c00958b0" width="19%" />
  <img src="https://github.com/user-attachments/assets/68e9014a-dae0-4899-aec1-337689f78394" width="19%" />
  <img src="https://github.com/user-attachments/assets/0bf8f9fe-9cb8-43f1-9dda-7712c89a1211" width="19%" />
  <img src="https://github.com/user-attachments/assets/18f28449-aa1c-4232-b0d8-6f5181774029" width="19%" />
</p>

---

## What it is

Fetch Daily turns Fetch from an insurance app into a pet health app.
Five questions in, your pet has a daily routine built around their
breed's actual health risks — not generic "walk your dog" advice.

The Dachshund gets spine-friendly play and flat-ground walks (IVDD).
The Frenchie gets cool-hour walks and fold cleaning (BOAS).
The Labrador gets measured portions and hip-friendly swimming.
That's the kind of preventative care Fetch's own marketing talks
about — now in the product.

## The detail I'm proudest of

The "Why This Matters" section on each routine item. Most health
apps tell you what to do. Fetch Daily tells you why — and the reason
is breed-specific.

A Dachshund's walk note says *"flat ground only, avoid stairs —
IVDD is the biggest risk for Dachshunds."* A Frenchie's morning
walk says *"walk before 8am in summer, never midday"* because of
BOAS. A Labrador's breakfast says *"measure to the gram — Labs are
food-driven and will eat anything."*

This isn't generic pet advice. It's the kind of thing a good vet
tells you once and you never forget. Making that knowledge ambient,
surfaced at the right moment, felt like the most Fetch thing I
could build.

## Running locally

```bash
git clone https://github.com/Safyian/fetch-daily.git
cd fetch-daily
flutter pub get
flutter run
```

Requires Flutter 3.27+. Tested on iOS, Android, and Chrome.

## Tech

- **Flutter** + **GetX** — state management and routing
- **Hive** — local persistence
- **Phosphor Icons** (duotone) — soft, on-brand iconography
- **Google Fonts** — Fraunces (display) + Inter (body)
- **Flutter Web** deployed on Vercel

## Breeds supported

| Breed | Key health watchpoints |
|---|---|
| Cavoodle | Ear infections, dental issues, mitral valve disease |
| Labrador | Hip dysplasia, weight gain, elbow dysplasia |
| Dachshund | IVDD (spinal disease), obesity, dental issues |
| French Bulldog | BOAS (breathing), heat stress, skin fold dermatitis |
| Domestic Shorthair | Dental disease, weight, urinary issues |
| Ragdoll | HCM (heart disease), matted fur, dental disease |

---

Built by [Mirza Sufian](https://linkedin.com/in/mirza-sufian) · Sydney, Australia
Flutter developer · safyianmughal1236@gmail.com · +61 416 440 303
