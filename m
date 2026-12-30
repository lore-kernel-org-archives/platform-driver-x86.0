Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645393;
	b=lWzSsIALyX45S1YFqazryWE4ml+5kpJmDO1L0IgdQ/DNCeNXjR2J3kInjyPGgzFf1OMj
	 Z1NvKTzAH5RbOJf7Lle/FfDV0k95KjwcyrpqfTKs8IXSZhkRFrPMcQUK5pF7mIAjnqSFT
	 laRmNAYULAKpkp7A2YEY++ZfL6L47RvnonGjn4Dxc9zQuk5rFuWHKpZPNHFZ/4sl6ov3W
	 InmofRHj9i7s44TA2PWp4kBRDHlga1na1J8tbW5RSwUfxvticNNe9tP0qQD4WNctSfH7r
	 rf91XaGtKtGxfDqugCgFMZ50/HaM0LtHaHva2yKzfOZqVr+uys2Uy+R+6dkyIHAjWoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:Content-Transfer-Encoding;
	bh=w9C194BlKif0fhh8dyTxmzk4BjcL7s6FM4A13lz7Hxk=;
	b=lt44QBK477Uh+iQG4pZLR+xg7wPu6GBCgPeAwwpe3THaEtexNRtUP3Z1dcyn8dlgMSww
	 Q0Ojor8l3TQDnP3aI8f4BBq/QKforA2M0BZ4yFmGpIzbjk6gueeWO0eJWhtg4pHZEYMFR
	 cl1sHPlPnWJCMQI1DLA0wrx9MxQeRcqUExDk9Ny5UVnFBfANoztbg7d6A/d9DjNrBWQ3S
	 Hv9H1juPTJMA3CmAe9iafhy8BBrbpt/y2B6d2l4+zT38uOYPQp+ijEXf8NESUpqrDUXu5
	 Z2aJdrDTVn5l8XROw+6aXomSvrl1Q9DeabIvgrwfVGcHv/0Kl8LzJWDwUMFCgZVe1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j99rLNum;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C466606A683
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 15:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C466606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j99rLNum
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so3047258a91.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 07:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645392; x=1799250192; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9C194BlKif0fhh8dyTxmzk4BjcL7s6FM4A13lz7Hxk=;
        b=j99rLNumeLN09hXYrj37WJxGSRd5LnvvWhHMqgGQRofjM/7sl5DTynsmm75MXvRgz1
         e4NciPFqL0/louVRWmUd8bDOeNhQbmzS17K5/Yl3zsWADYXWdJHXXy86oTI0y2Yjgojm
         sPkkyFeyf8iAV02whhLK9+KI1MyAIDK+HCFIEFd1SgSUgRFVOwPRNpiqJZ9D8TeZduok
         Z+/ZvM194KcJGwtZQCQlncrZVMiv7pvBVmnblca9Fz7+nDGAUDD7dInk5lXmr0JMriXI
         HEsVPOs5csqOobUzwoGbiox3cabzt8sZ1zjWz7CayQ63cQVTq88eLhdjO+evi4uN2jF2
         mhSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645392; x=1799250192;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w9C194BlKif0fhh8dyTxmzk4BjcL7s6FM4A13lz7Hxk=;
        b=o9vIyg1KFfmPa2/kus8TrlTVD2u1Tg5EvURfyK57Ox6NH/vOPJ4BgY3TH9NwmHyGkQ
         c7ZjhlMzYfloGpP+ynFCSnm4QoWJMjYgSAmuE6JkaXNrUZkcwBDHKKGTl+wRZtlf3XRb
         Uad0Tz3RuupjfpqoYNlBFU6BViX6iTO6itNyUeG3xmpnhh8PQKbUIIsgJc2Oi3T9BeeK
         wQSTrX0zW9qfEe2nROl8YTtS4XeMSH1mk0bKlM2393AAl8ZCKWcZJThts+u+UEuo7VPE
         J/Ln+t8eyVwP8vtM+HvQA4soPIZHWb3Z5Hwsdmo78YRm0zGDxxrtSR4pdQgX3Q4EmUzK
         Z3lQ==
X-Forwarded-Encrypted: i=1; AL+hErGRj+r0W9HYoA53vcdDU1C4IdMlUz1944PLOJFC8Pn56+Lqpo+Q32oLSAj0LFSA+nVQ+fkm2aCtzDuubiZMiIMlxp1I@vger.kernel.org
X-Gm-Message-State: AB4q+uGwoqwYKKXsds82gBj6TFD5IkqXpjGijwELOZSk8m4bJgM48pny
	GHpqn3joK+KjkQyE3R5Xw0WXL3f72VT2nXjBJAJQ/1MFGTgQl/eMzCaO
X-Gm-Gg: AZFdTZedNOBml1XvkrGQqYTHSoolpe1mHotdEiuSus0sRoEi64ezyRziJ6mQhYTWYgI
	Q66p/8G3BZsF876p4W4VP7AAXpWJ3c6pAFfKLBp05t7jM8zyA2FZ7sPlQOraQ7EqCdvVFptxtAT
	Pu1ppBRFpmgx+hfO+SH5MUNFBS91MSj8k0EfAmH9F6K/9hLY8XWiv+4A59wHcW1IN+quYdPbO3+
	WBrA2tUfV6ouqHqws2AkdCncHffyiLr9XYqGKiOFpoI9aIE1oL9xiePVAIkhRQohh0/9egnm656
	cbIvK+4/9Sr7Jd1sET232YEd7ip58wEgPD2HAPEK6wqfimoF1HKhwqY6E2P5xmMybBYW/RFk3DF
	jt3LjrEEU3mg4UMT1buzAM9AJVEcO63ke0ZJxy/DisCs3STIAc9dvKKNGA4/T5tXebCwf9cruN3
	ouhiEPnGC7G+FLYPugh6geo7kf1cgvRzmCzdi6QrOGndE208xvBSU+C5kmb0AjRMH4fAmoPqssD
	3YdnmuY0X2nUUqd9NJ8BqZb+2HyJc8fzUFKMRv+IYMovRaZIJeoCZDib/pQA7m+wmOpzBjrRvW0
	dxWI+6RwHOCg7qb52GraU4+OVc1NfnogCeMIX8IReihdVAZXEveCID8Z0WM+VzTTmkPfUB7TXB/
	drK8tAnc0HTUvGCcFH/rVUvc2HLTGQwIV3sDh+w==
X-Received: by 2002:a17:90b:4a90:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3bbbb8db03amr16194875a91.41.1798645392322;
        Wed, 30 Dec 2026 07:43:12 -0800 (PST)
Received: from localhost ([2401:4900:1c70:74bf:43cd:5a20:384d:3b08])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm35366255a91.9.2026.12.30.07.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:43:11 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH 0/2] platform/x86: lenovo-wmi-gamezone: Fix the saved thermal mode
Date: Wed, 30 Dec 2026 21:12:55 +0530
Message-ID: <20261230-lwmi-gz-selected-mode-v1-0-e51df87e7bf9@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261230-lwmi-gz-selected-mode-23a24bcf85de
Content-Transfer-Encoding: 8bit

When I select custom on my LOQ 15IRX10 and unplug the charger, I can't
write the power limits anymore, I just get -EBUSY. tuned-ppd and
power-profiles-daemon usually hide this, so I had tuned off for the test.
Patch 1 fixes the -EBUSY. It's a small fix for a real bug and can go in
alone, so I tagged it for stable.

Patch 2 fixes a race I found on the way. I could only hit it in QEMU with
a fake firmware and an added delay, never on real hardware, so no stable
tag there. It needs my lock fix [1], so I added that as a dependency with
b4. Patch 1 doesn't need it.

I tested both on the LOQ (83JE, BIOS R3CN44WW) with v7.4 and lockdep. I
wrote "x" to a limit, so nothing reaches the firmware: I got -EBUSY before
and -EINVAL now, so it gets past the mode check. I also pressed Fn+Q a lot
and reloaded the module 138 times, no lockdep warnings :)

I don't have any other Lenovo laptop, so for those I only read the ACPI
dumps, the links are in the patches.

[1] https://lore.kernel.org/all/20261228105659.17254-1-punnaysharma805@gmail.com/

---
Punnay Sharma (2):
      platform/x86: lenovo-wmi-gamezone: Keep the selected mode on events
      platform/x86: lenovo-wmi-gamezone: Serialize thermal mode updates

 drivers/platform/x86/lenovo/wmi-gamezone.c | 36 +++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 10 deletions(-)
---
base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
change-id: 20261230-lwmi-gz-selected-mode-23a24bcf85de
prerequisite-message-id: <20261228105659.17254-1-punnaysharma805@gmail.com>
prerequisite-patch-id: 2a531b0c0be08368fe2b1655eba511d6b13db498

Best regards,
-- 
Punnay Sharma <punnaysharma805@gmail.com>
