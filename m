Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797899443;
	b=J0SWDcbJKKC3rMu+I+UsLmtJnov03bjGdaux/hlaMLs6DIGSt3UJ0YUPqrEOzKHFHCGs
	 5igX+rJrw0gdYkbb0Zj5NIcUJ40+HnuATcd5dhlLbT9Br2JLFU+z/K+WIhq6WEtC9i386
	 ix57sO4RB5RUbo30bHNK9z+NF++jiZOghl+e3wvqcOGtMef/hsPdM3hlJLiVGyFO+8HvN
	 /oIR+MIq0y+kWh2dXY0JFtybvA/t8JWlL9A0OUlXwTUiXVjTktetCve0jZuuRoxBft67C
	 CBQiP0zQzNLCkZmobcFBlqCJD9KFOXxlDangCo/XU49B8bDRgXsEJyLVlXWWALf3Zkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=23IJ3NXpri5OGDnR5s0j3A4EGjYo9bA40QxU5E54w9I=;
	b=WPljBuf6NCjic2PxTXyH/VCAV2ktYvsSlIPAOt72/GRNczKlWoU9+bUN34O4qBcewu5j
	 atnuVVSyC7stjA8iZNH+SceN/AUvExnk5W6nJS+OF8cq6/f4BJEeh2n4XOYPQleio+aQM
	 Nn685f5oUJKVQR5RVgwznOQF+KgS1qfn/omLoID1Rs+SJNPRI8HnZUAV7R3Cx/6W5Xz4P
	 0V8TzkoEJ+OjoV25EY1gm7hAfYJNrp8SfsB2rha+8FnNDHPb7JuonzNdVQoxcsCbhBO6k
	 HlTPKctLDXrp4dNGK0ECG1MhIj0C7ZJt3mPdS/qnfOzQqzQGYabg7D8PtnmIh7F/FTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMzZLyQ3;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACF9606A333
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 00:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACF9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMzZLyQ3
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so2619745e9.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 16:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797899441; x=1798504241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=23IJ3NXpri5OGDnR5s0j3A4EGjYo9bA40QxU5E54w9I=;
        b=iMzZLyQ3/TAz4t6ogctgw9Mdgn4FxUqTxbRfXAswj89JSg42BZe/FAeRYAgZgRKDuG
         pb4ADGzFgX/YBk/XvyTPA87ERd9TH+GZ+fX7Er3TQC2mbb+krOMI45INR8E4SIOC1+nZ
         ST1LJBIQ9nAn2wGgjznXBaS56bWQzOpikE8isW22a7QR9Xy8TpFeSlHdKMn7baU0eQ3m
         4LsV8bT6o5W7On2USLdEdwGTG3/spK0423CHK7X1hjkxHpNo2U+vYSBw8WtHz1YvJd0D
         lpavBx/Hmr8+KbcHbSxk4AUzosRDhotPQxGb5NqsNEwzXqMFh3M3jCyXDouML43/lCWl
         XGPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797899441; x=1798504241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=23IJ3NXpri5OGDnR5s0j3A4EGjYo9bA40QxU5E54w9I=;
        b=GenU+xx9ujmzri8vZ8Hy8rbLkcdeE080eCv8GqHfIlJek/rwlU8P6tbJfEeg+s8Qze
         kN/qLYHLShxn9uHjU+1Ch2cK/RXKFEmLruiMN9xXRyDkGyD8fPdnJXSR3UlSWg8wsqEf
         A5/ebo9CyDaqHHAdWwUAT8kKgTNFb3YaStcoO8LSAntETUrcNlqc8Im274Lv9iYLtkJG
         I52H/KEEoMkeTGb6++6bYPmYYC/xrjCrJrI8VY4/APxJyA8j4DHPjBBWuIpt+SYz3AU/
         GUzW2CgG72ZES1t2eLejFb38iqK+oJU/Z5wiwgeJZSF85YACIXB6UaaCFkVneTtwKOcf
         E4bw==
X-Forwarded-Encrypted: i=1; AL+hErHNCPE2pjyCVrtWs8JldX20GhOrHLRj8GsQTzh7/aQqyS/GedI5RWtSNTSu3ADK3nA0f2gn9kLW5sevAK0/cGIbhb1I@vger.kernel.org
X-Gm-Message-State: AB4q+uF73ddywZK37Wvbzc1ZEfH+qNRT/EpH2Cm4RS7WQhnlrT5h1T8r
	V9M5U9IKwyZ77hrn8ZfawH3dOgtwLTWR+GyQ3YbFPiCY44BxahMumIRL
X-Gm-Gg: AZFdTZfSnl1OHutrpzH4GxppEhEEpCmgMMsLwlRkJ38SWz7rP4YSaHSUnePTU2hm5uB
	j1nU2z0bM9mqAzzeud0+1SMrq4bojfw8EbIjnp518AInMPnNvFIu0UymErrjUnSHl13XDPWge2u
	TgUQ5CP2xPkb1gkrqZ6tKWOm36SlUy4dJhBksoO4EFHKBQyjUZ85I7+2YtelzMXV5HiSB5H93LE
	+reluOF5JstBnC4/YM7rKmHwMzpfUOcxMLbDoUD4nQpG35s8fK52k/nA0yc3AyyT72nyDwTtRpw
	VaRwEvqAUSZk3lTG3m6Zu7HUM9U3+VNFGWRkSjQYo08DR1UL36lz6ddRIIJ4g2ih7M8o/QztD88
	m4r4neEgFDaowjyCRlj36NKMKlb7nGYBtN8oR3rh+Uaavh1u4dKlP3ss4UNm0PVu87jN5qXrCnf
	zAE1VAzjPS9QcQ90fUSbz2X93XtsT3rlwjhjbYFPEvf8EgLAbZQvh/nP2PED2btkRPMwZHANB+W
	JS9AnKTJpTT4Jr+rY3lCarteYI0THBRL175K/AVed4ChRP3q3r/FkOkpZnO8c+2uNRRPIJi/3dr
	OMKF/RHURN3abh458R+vissBXl+MkMdUedxqrfAQ9IGRnBCScPN53Nom5gdEAsqjvFvnN4ve7Ob
	FMxBMGhZGVgu+7ObAh6z6JkSLWLCbSDPaS/4hD6+73yOfwQqOqkxTC8JpmHcivw==
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr6985035e9.17.1797899441383;
        Mon, 21 Dec 2026 16:30:41 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm252763835e9.11.2026.12.21.16.30.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:30:40 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Rong Zhang <i@rong.moe>,
	Jia Ston <ston.jia@outlook.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Cc: Aditya Dash <mradityadash@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
Date: Tue, 22 Dec 2026 01:30:38 +0100
Message-ID: <20261222003038.2765283-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ea992220d8861a9b4cb2ea044c8bf73d4951720b.camel@rong.moe>
References: <179757393008.187073.10858116710642468145@outlook.com> <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe> <179761362567.524388.7867011146823368110@outlook.com> <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe> <179766483640.696560.5163132851603718041@outlook.com> <ea992220d8861a9b4cb2ea044c8bf73d4951720b.camel@rong.moe>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Rong, Ston, and Punnay,

On Sun, 2026-12-20 at 06:17 +0800, Rong Zhang wrote:
> On Sat, 2026-12-19 at 07:20 +0000, Jia Ston wrote:
> > What we have seen is that outside custom mode the firmware accepts and
> > stores the bit, but the fans do not change. That agrees with Vladyslav's
> > report on LZCN45WW. We have not tested whether a bit set in balanced
> > starts to act after a later switch to custom, because our driver rejects
> > that write. Vladyslav's description suggests it does.
> >
> > I would lean to not enforcing. It needs no quirk table in either
> > direction, and the hwmon code stays independent of lenovo-wmi-gamezone.
>
> Fine. I have no objection as long as you three can reach an agreement.

Agreed on not gating Full Speed writes on custom mode.

To confirm the mode-switch behaviour on my Lenovo LOQ 16IRH8 (82XW,
RTX 4060, BIOS LZCN45WW, AC power):
- I switched from performance to balanced and wrote 0 to pwm1_enable.
  The fans went from 4500/4500 to 3800/3800 RPM in 6 s. After switching
  to custom without another write, they reached 5000/5100 RPM at 12 s.
- I switched back to balanced. The fans read 5100/5100 RPM at 2 s and
  3800/3900 RPM at 12 s. Switching back to custom brought them to
  5000/5100 RPM at 12 s. pwm1_enable read 0 throughout, with no
  further writes.

For the capability list Rong suggested in the reply to Punnay:

Capabilities:
- LENOVO_FAN_TEST_DATA: absent (no pwm1 exposed)
- LENOVO_FAN_METHOD: present
- LENOVO_FAN_TABLE_DATA: present (15 rows: 5 modes x 3 sensor rows)
- Fan Full Speed in LENOVO_CAPABILITY_DATA_00: present (GET/SET)

LENOVO_FAN_TABLE_DATA (from the active table in SSDT4):
- Mode IDs are 0x01 (quiet), 0x02 (balanced), 0x03 (performance),
  0xFF (custom), and 0xE0 (extreme) directly (not 0x100/0xE1).
- Each mode has three rows: (fan 1, sensor 4), (fan 2, sensor 5), and
  (fan 1, sensor 1). Fan 1 and fan 2 share identical monotonic 10-point
  RPM ladders in every mode:
  - 0x01 (quiet):       0, 1400, 1700, 1900, 2200, 2500, 2900, 3500, 4500, 5300
  - 0x02 (balanced):    0, 1400, 1900, 2200, 2500, 2900, 3500, 4500, 5000, 5300
  - 0x03 (performance): 1700, 1900, 2200, 2500, 2700, 2900, 3100, 3500, 4500, 5300
  - 0xFF (custom):      1400, 1700, 1900, 2500, 2700, 2900, 3100, 3500, 4500, 5300
  - 0xE0 (extreme):     1700, 1900, 2200, 2500, 2700, 2900, 3500, 4500, 5000, 5300
- Custom mode temperature thresholds in LENOVO_FAN_TABLE_DATA:
  - sensor 4: 60, 70, 73, 77, 79, 82, 85, 92, 97, 100
  - sensor 5: 48, 60, 66, 70, 74, 77, 81, 85, 89, 100
  - sensor 1: 42, 63, 74, 76, 78, 80, 90, 95, 105, 120

A few details from the LENOVO_FAN_METHOD implementation:
- Fan_Get_Table (method 5) ignores both fan and sensor ID arguments. If
  the 10th EC level is 0, it writes a balanced-derived default
  (1, 2, 3, 4, 5, 6, 7, 7, 7, 7) to the EC first. It returns the same
  10 levels in both FanTable and SensorTable.
- Fan_Set_Table (method 6) accepts mode bytes 0x01, 0x02, 0x03, 0xFF,
  and 0xE0 with no bounds check on the level values. Level 0 gives a
  target of 0 RPM in every mode. Level 1 also gives 0 RPM in quiet and
  balanced.
- In custom mode (0xFF), the upper temperature thresholds Fan_Set_Table
  writes to the EC match LENOVO_FAN_TABLE_DATA for sensor 4, but differ
  for sensor 5 (48, 55, 58, 60, 65, 77, 79, 82, 89, 100) and sensor 1
  (42, 63, 70, 72, 74, 75, 76, 90, 105, 120).

Note: an AI assistant helped parse the ACPI tables and draft this reply;
I checked the numbers against the dump and hardware logs.

Thanks,
Vladyslav
