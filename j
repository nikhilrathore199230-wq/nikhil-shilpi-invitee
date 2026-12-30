<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>NIKHIL & SHILPI — Wedding Invite</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link href="https://fonts.googleapis.com/css2?family=Cinzel+Decorative:wght@700&family=Cormorant+Garamond:ital,wght@0,500;0,700;1,500&display=swap" rel="stylesheet">
  <style>
    :root {
      --red: #5A0B18;
      --ivory: #FAF3E8;
      --blush: #F3D5D8;
      --gold: #C59B27;
    }
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      background: #2b070d;
      color: var(--red);
      font-family: 'Cormorant Garamond', serif;
      display: flex;
      justify-content: center;
      min-height: 100dvh;
      overflow-x: hidden;
    }
    .app {
      width: 100%;
      max-width: 430px;
      background: var(--ivory);
      min-height: 100dvh;
      position: relative;
      box-shadow: 0 20px 60px rgba(0,0,0,0.45);
      padding-bottom: 48px;
    }
    /* Envelope Cover */
    .cover {
      position: fixed;
      inset: 0;
      z-index: 50;
      background: radial-gradient(circle at top, #7d1325, #3a050e);
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      padding: 24px;
      transition: opacity 0.7s ease, visibility 0.7s ease;
    }
    .cover.open { opacity: 0; visibility: hidden; pointer-events: none; }
    .envelope {
      width: 100%;
      max-width: 340px;
      height: 220px;
      background: var(--ivory);
      border-radius: 14px;
      position: relative;
      box-shadow: 0 24px 48px rgba(0,0,0,0.45);
      cursor: pointer;
      overflow: hidden;
      border: 2px solid var(--gold);
    }
    .flap {
      position: absolute;
      inset: 0 0 auto 0;
      height: 120px;
      background: var(--blush);
      clip-path: polygon(0 0, 50% 100%, 100% 0);
      transform-origin: top;
      transition: transform 0.8s cubic-bezier(0.22, 1, 0.36, 1);
      border-bottom: 2px solid var(--gold);
    }
    .cover.opening .flap { transform: rotateX(180deg); }
    .seal {
      position: absolute;
      left: 50%;
      top: 56%;
      transform: translate(-50%, -50%);
      width: 66px;
      height: 66px;
      border-radius: 50%;
      background: var(--red);
      color: var(--ivory);
      border: 2px solid var(--gold);
      display: flex;
      align-items: center;
      justify-content: center;
      font-family: 'Cinzel Decorative', serif;
      font-size: 16px;
      box-shadow: 0 8px 18px rgba(0,0,0,0.3);
    }
    .cover-hint {
      margin-top: 18px;
      color: var(--ivory);
      letter-spacing: 2px;
      font-size: 14px;
      text-transform: uppercase;
    }
    #petals {
      position: fixed;
      inset: 0;
      pointer-events: none;
      z-index: 40;
    }
    /* Paper Layers */
    .card {
      margin: 16px;
      padding: 22px 18px;
      background: #fffdf9;
      border-radius: 20px;
      border: 1px solid rgba(197,155,39,0.45);
      box-shadow: 0 10px 26px rgba(90,11,24,0.12);
      position: relative;
    }
    .hero {
      text-align: center;
      background: linear-gradient(180deg, var(--blush), var(--ivory));
    }
    .names {
      font-family: 'Cinzel Decorative', serif;
      font-size: 32px;
      line-height: 1.2;
      color: var(--red);
      margin: 8px 0;
    }
    .btn-row { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; margin-top: 14px; }
    .btn {
      width: 100%;
      padding: 12px 14px;
      border-radius: 12px;
      border: none;
      font-weight: 700;
      cursor: pointer;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 6px;
      font-size: 14px;
    }
    .btn-primary { background: var(--red); color: var(--ivory); }
    .btn-secondary { background: var(--blush); color: var(--red); border: 1px solid var(--gold); }
    .btn-wa { background: #1f8f46; color: #fff; margin-top: 10px; }
    /* Carousel */
    .carousel {
      display: flex;
      gap: 12px;
      overflow-x: auto;
      scroll-snap-type: x mandatory;
      padding: 0 16px 6px;
      scrollbar-width: none;
    }
    .event-card {
      flex: 0 0 86%;
      scroll-snap-align: center;
      background: #fffdf9;
      border-radius: 18px;
      padding: 18px;
      border: 1px solid var(--gold);
      box-shadow: 0 8px 20px rgba(90,11,24,0.1);
    }
    .badge {
      display: inline-block;
      background: #f7d52d;
      color: #3a2b00;
      padding: 4px 10px;
      border-radius: 999px;
      font-size: 12px;
      font-weight: 700;
      margin-bottom: 8px;
    }
    input, select, textarea {
      width: 100%;
      padding: 11px 12px;
      margin-top: 8px;
      border-radius: 10px;
      border: 1px solid #cfa9af;
      background: #fff;
      font-family: inherit;
      font-size: 15px;
    }
    .status { margin-top: 10px; font-weight: 700; min-height: 22px; }
    .modal {
      position: fixed;
      inset: 0;
      background: rgba(0,0,0,0.6);
      display: none;
      align-items: center;
      justify-content: center;
      padding: 20px;
      z-index: 60;
    }
    .modal.active { display: flex; }
    .footer-link {
      text-align: center;
      margin-top: 18px;
      font-size: 13px;
      opacity: 0.8;
      cursor: pointer;
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <canvas id="petals"></canvas>

  <div class="cover" id="cover">
    <div class="envelope" id="envelope" onclick="openInvite()">
      <div class="flap"></div>
      <div class="seal">N &amp; S</div>
    </div>
    <div class="cover-hint">Tap to Open Invitation</div>
  </div>

  <main class="app">
    <section class="card hero">
      <svg width="72" height="28" viewBox="0 0 72 28" aria-hidden="true">
        <path d="M4 22 C18 6, 32 6, 36 22 C40 6, 54 6, 68 22" fill="none" stroke="#C59B27" stroke-width="2"/>
        <circle cx="36" cy="10" r="4" fill="#5A0B18"/>
      </svg>
      <div style="letter-spacing:2px;font-size:12px;">WEDDING CELEBRATION</div>
      <h1 class="names">NIKHIL &amp; SHILPI</h1>
      <p style="font-size:16px;">Request the honour of your presence</p>

      <div class="btn-row">
        <button class="btn btn-secondary" onclick="openCalendarModal()">09/02/2027 · 11:00 PM</button>
        <a class="btn btn-secondary" href="https://www.google.com/maps/search/?api=1&query=Drmada+dhrmshaal+BARAN" target="_blank" rel="noopener">Drmada dhrmshaal, BARAN</a>
      </div>
    </section>

    <div class="carousel">
      <article class="event-card">
        <span class="badge">DRESS CODE: YELLOW</span>
        <h3>SANGEET</h3>
        <p>Date: 08/02/2027</p>
        <p>Time: 08:00 PM</p>
        <p>Venue: Drmada dhrmshaal, BARAN</p>
      </article>
      <article class="event-card">
        <span class="badge" style="background:var(--blush);color:var(--red);">WEDDING</span>
        <h3>NIKHIL &amp; SHILPI</h3>
        <p>Date: 09/02/2027</p>
        <p>Time: 11:00 PM</p>
        <p>Venue: Drmada dhrmshaal, BARAN</p>
      </article>
    </div>

    <section class="card">
      <h2 style="margin-bottom:4px;">RSVP</h2>
      <p style="font-size:14px;">Same name updates your previous response.</p>
      <form id="rsvpForm">
        <input id="guestName" type="text" placeholder="Your Full Name" required />
        <select id="attending">
          <option value="Yes">Yes, joyfully attending</option>
          <option value="No">No, unable to attend</option>
        </select>
        <input id="headCount" type="number" min="0" max="20" value="2" placeholder="Number of guests" required />
        <textarea id="note" rows="2" placeholder="Blessings or note (optional)"></textarea>

        <div class="btn-row">
          <button type="submit" class="btn btn-primary" id="saveBtn">Save RSVP</button>
          <button type="button" class="btn btn-secondary" id="waSaveBtn">Reply on WhatsApp</button>
        </div>
      </form>
      <div class="status" id="rsvpStatus"></div>
      <a id="waLink" class="btn btn-wa" style="display:none;" target="_blank" rel="noopener">Tap to Open WhatsApp Reply</a>
    </section>

    <div class="footer-link" onclick="openHostModal()">Host Private Summary</div>
  </main>

  <div class="modal" id="calModal" onclick="if(event.target===this)this.classList.remove('active')">
    <div class="card" style="width:100%;max-width:340px;">
      <h3>Add to Calendar</h3>
      <div class="btn-row">
        <a class="btn btn-primary" href="https://calendar.google.com/calendar/render?action=TEMPLATE&text=Nikhil+%26+Shilpi+Wedding&dates=20270209T173000Z/20270209T203000Z&location=Drmada+dhrmshaal%2C+BARAN" target="_blank" rel="noopener">Google Cal</a>
        <button class="btn btn-secondary" onclick="downloadICS()">.ics File</button>
      </div>
    </div>
  </div>

  <div class="modal" id="hostModal" onclick="if(event.target===this)this.classList.remove('active')">
    <div class="card" style="width:100%;max-width:360px;">
      <h3>Host Dashboard</h3>
      <input id="hostPass" type="password" placeholder="Enter Apps Script password" />
      <button class="btn btn-primary" style="margin-top:10px;" onclick="loadStats()">Check Total Guests</button>
      <div id="statsOutput" class="status"></div>
    </div>
  </div>

  <script>
    const APPS_SCRIPT_URL = 'https://script.google.com/macros/s/AKfycbxVASpcHgA46GSHZi-Xz-gt-P-lqznwCoGZNHFp4DjkpilIDZpkpks8qubHxoThGcPqbg/exec';
    const WHATSAPP_NUMBER = '917891335622';

    function openInvite() {
      const cover = document.getElementById('cover');
      cover.classList.add('opening');
      startPetals();
      setTimeout(() => cover.classList.add('open'), 650);
    }

    function openCalendarModal() {
      document.getElementById('calModal').classList.add('active');
    }

    function downloadICS() {
      const ics = [
        'BEGIN:VCALENDAR',
        'VERSION:2.0',
        'BEGIN:VEVENT',
        'DTSTART:20270209T173000Z',
        'DTEND:20270209T203000Z',
        'SUMMARY:NIKHIL & SHILPI Wedding',
        'LOCATION:Drmada dhrmshaal, BARAN',
        'END:VEVENT',
        'END:VCALENDAR'
      ].join('\r\n');
      const blob = new Blob([ics], { type: 'text/calendar;charset=utf-8' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = 'Nikhil-Shilpi-Wedding.ics';
      a.click();
      URL.revokeObjectURL(url);
    }

    async function submitRSVP(showWaAfter) {
      const name = document.getElementById('guestName').value.trim();
      const attending = document.getElementById('attending').value;
      const guests = Number(document.getElementById('headCount').value || 0);
      const note = document.getElementById('note').value.trim();
      const statusEl = document.getElementById('rsvpStatus');
      const waLink = document.getElementById('waLink');

      waLink.style.display = 'none';
      if (!name) {
        statusEl.textContent = 'Please enter your name.';
        return;
      }

      statusEl.textContent = 'Saving...';
      try {
        const res = await fetch(APPS_SCRIPT_URL, {
          method: 'POST',
          headers: { 'Content-Type': 'text/plain;charset=utf-8' },
          body: JSON.stringify({ name, attending, guests, note })
        });
        const data = await res.json();
        if (data.status === 'success') {
          statusEl.textContent = data.action === 'updated' ? 'saved (updated previous reply)' : 'saved';
          if (showWaAfter) {
            const msg = encodeURIComponent(`Namaste, RSVP for NIKHIL & SHILPI wedding: ${name}, ${attending}, Guests: ${guests}`);
            waLink.href = `https://wa.me/${WHATSAPP_NUMBER}?text=${msg}`;
            waLink.style.display = 'inline-flex';
          }
        } else {
          statusEl.textContent = 'Not saved: ' + (data.message || 'Server error');
        }
      } catch (err) {
        statusEl.textContent = 'Not saved: network or script error';
      }
    }

    document.getElementById('rsvpForm').addEventListener('submit', (e) => {
      e.preventDefault();
      submitRSVP(false);
    });
    document.getElementById('waSaveBtn').addEventListener('click', () => submitRSVP(true));

    function openHostModal() {
      document.getElementById('hostModal').classList.add('active');
    }

    async function loadStats() {
      const password = document.getElementById('hostPass').value;
      const out = document.getElementById('statsOutput');
      out.textContent = 'Checking password...';
      try {
        const res = await fetch(APPS_SCRIPT_URL, {
          method: 'POST',
          headers: { 'Content-Type': 'text/plain;charset=utf-8' },
          body: JSON.stringify({ action: 'getStats', password })
        });
        const data = await res.json();
        if (data.status === 'success') {
          out.innerHTML = `Total Confirmed Guests: <b>${data.totalGuests}</b><br>Yes: ${data.yesCount} | No: ${data.noCount} | Replies: ${data.totalResponses}`;
        } else {
          out.textContent = 'Access denied: ' + (data.message || 'Wrong password');
        }
      } catch (err) {
        out.textContent = 'Error loading stats.';
      }
    }

    function startPetals() {
      const canvas = document.getElementById('petals');
      const ctx = canvas.getContext('2d');
      canvas.width = window.innerWidth;
      canvas.height = window.innerHeight;
      const petals = Array.from({ length: 28 }, () => ({
        x: Math.random() * canvas.width,
        y: Math.random() * -canvas.height,
        r: 4 + Math.random() * 5,
        s: 1.5 + Math.random() * 2.5,
        color: Math.random() > 0.5 ? '#F3D5D8' : '#C59B27'
      }));
      let frames = 0;
      function draw() {
        ctx.clearRect(0, 0, canvas.width, canvas.height);
        petals.forEach(p => {
          p.y += p.s;
          p.x += Math.sin(p.y * 0.03) * 0.8;
          ctx.fillStyle = p.color;
          ctx.beginPath();
          ctx.ellipse(p.x, p.y, p.r, p.r * 0.6, p.y * 0.05, 0, Math.PI * 2);
          ctx.fill();
        });
        frames++;
        if (frames < 240) requestAnimationFrame(draw);
        else ctx.clearRect(0, 0, canvas.width, canvas.height);
      }
      draw();
    }
  </script>
</body>
</html>
