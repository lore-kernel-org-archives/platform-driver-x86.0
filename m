Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798386638;
	b=XgwHry/LoztHJyUUr4B8FGe1xO3JdLGH9yJ1fzjGs+W0XwWtOFSub4JS5quA/TVh92LK
	 1H+wk0LmCr4GUvNXYJxiJihMnq4AAlOj8bGOhN6Xoq8xZyym3qD14XC7CmUGk7Chsncsi
	 qybbVeog7b8slEAs+hPeRuOaREaGpAM/+RTSTFgTJR9HDnGsP7mQO1deLO6KcawI+s5hB
	 /JGDZLpJ2s188gnRmPm/G4yBbYowxWyN361xWWD5EetYlcEdvQ9pNgTd/6SsJtgCLdQmT
	 DhMJ3+G/66NQvzzOggg/o3Ysx76aJW4b9d7RtM7dc4qrlDztjiSipZQLfJJt5as42BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798386638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=FOFy55rFkUn++IEN1he0s/cfQ6mFXIaTnizw6mNgoIM=;
	b=eXyd/ah+xpkcyFBk7nM94FFpyTxuwolGaGs5M1HbnDLRatZ4VPOXdzjG2lwPvAmoTxzI
	 I8CNybNEljM4TJsbTOoDsxN0MNBxcENrSSalUUViqfsq65mF3VzG63otuvKiWCZBXFK3O
	 MH3W1aE1wvH4Wy2CMnZ+E+LcJmBM/j/aozFJ9TdnEaOGg0Q/28G89MGwNhpbmPlg4ljez
	 NbuU/TvAoRYImKS6cmwBUnCeQNy12C1rpqdhsXvLm9vvP0I2sisFsGnue17WJz99R46PS
	 KJq8sNASz8GboIUW984QROdWKaZlMvrRvaakQV40UZ8nwmJg1s0emEWFFjZZ6D6dI9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXgdsVCO;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB77606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 15:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXgdsVCO
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so28215645e9.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 07:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798386636; x=1798991436; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FOFy55rFkUn++IEN1he0s/cfQ6mFXIaTnizw6mNgoIM=;
        b=qXgdsVCOnQKC8ejL4/jh2GtceficFzksK5pDEn63Pjn3xjdiNQebf2+yQjsTYKe/1s
         H4/bP+ZCLbRUVt6ISVsPo3P8D7E4pY9uTB2W95aFLtKqvFDGG+Ud9gbsI/EnAU0qvB2p
         5OJDKfPdf5Sqsw97mtACywMrI02sg04iiioElDmjIxJZfBi6cIjxXkloscmdr38O7URu
         9RlpT47N2ORPY4IukWUTdFAaSmURuDiUI0jJfsA3Z8s0ES3mkoATkzrglogNTdXkpxHF
         3LP0TOFu3Ed05HVpYio1iraVTtDoN/T1y9sK2rQLfwJvSPWctYj6e888rMqcB9AgWbTJ
         RScg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798386636; x=1798991436;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FOFy55rFkUn++IEN1he0s/cfQ6mFXIaTnizw6mNgoIM=;
        b=mwLyPc+7dphTP5bblz8rsWc4NWWgVQiAPyDqtWnaVhfTxQ/N56Qp2RCEgqgJET59ur
         D4j+iKGOSTABNTpCprX1OG1Q6w7SITbgjmVuZV3TItqhrpOGuEznUXD04jh+uIjGEMUJ
         Wqwz9ee7IJIpEreXdwVqBT1DUM3+AjEV3tmmryuUprhg8XjQgHxKArudRWI5v1mlYnGn
         o1VbEoGcrsyEjiix3hWx1lDj+TTfaHU65qzVrdGFaBFYC24q4mrI6STE4eqMLWbbGwr9
         /B+wcbwJ+TvRWvGPY1NH+0QoZoXMxMesuVwgPK9uNerWMsUD0ZvRkF7sINxWiAQMy6Tm
         0qeQ==
X-Gm-Message-State: AB4q+uH5hYjgGOQeLXz6Ij1tvlhiuV5shMr37fWwJF6O8pDS2Ejg9VOM
	8ATdU47GGtyrx/UHgrhEnzTwXh8iLv4bIBg7Tgh0gX8YDHNInoW6TAH6
X-Gm-Gg: AZFdTZfS7qO4zoYDXhqQokRW/B0yK6kA1imfJhxsaCJvpM6Ui52E8ajLtKkzXZ97kpl
	78jALVoGDofHazuPcob7TwD6dzHl2KHZfDq501K05l5BKhUwsy9UmO2Yz8IbON2dqmY4WkwetJW
	iLmgNxWjAm5Co2IObpWi1JkIWZ+VLsNn+7FeNGutwuCHW745A/GYBDYiV8/aMSGBTnj2QSGR3q4
	FkpWMurAgT2QY+NyLMaphAERwSy04rTKYrLX2ME86uuyhfbSnFXPGZtav2KBmVk9Do+dY1KwB2x
	NgVnCZa4EP0CrT3nBB8ztxcZq2Cke7se3pjxLEyOw8SBHLGrcZ71gM2fjbjsYxnIDGCWqAMl4+/
	SK7+h7oGx7BZVihyz+Ciz22altuZBYCQ07BkCH/3of9XHB9Ooof5Aqu3X0zxEVFCV8rTvcxPKUy
	G61RulIW6uLXLdsmpt7twr/Fra8yUeJCEgfqtAyRTbSnn3YpBIzjWmEqYIOb/2t2eIIWX2My5pq
	YJL+wmL/ETicxEN9GRUYWFpA+FMLFMr0KDyHffddPOdNiB7lCO1ijqzvbfs+dBp2WHRM57+gQZv
	A/F34okUA3xNy9kvAsPkM5Hv5ABqpxbtt3OKbdeNY5z7e1Cq6DQ=
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdcf8cc5f5mr300355335e9.19.1798386635712;
        Sun, 27 Dec 2026 07:50:35 -0800 (PST)
Received: from [127.0.1.1] ([85.105.252.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm643546935e9.4.2026.12.27.07.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:50:35 -0800 (PST)
From: Bartu Alev <bartualev@gmail.com>
Date: Sun, 27 Dec 2026 18:50:20 +0300
Subject: [PATCH] platform/asus: asus-nb-wmi: Map 0x38 to KEY_PROG1 to match
 hid-asus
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-asus-prog-key-fix-v1-1-530f5ff57fa8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDQAyF4VeRrA04ofXSV5EuxjFqLKhMnFIR3
 72jLr8D599B2QsrvJIdPH9FZZ4iTJqAG+zUM0obDZRRbogKtBoUFz/3+OENO/lhVlZFZx7uaam
 C+Fs8x/lq1u/bGpqR3XqG4Dj+KpUyQXUAAAA=
X-Change-ID: 20261227-asus-prog-key-fix-0897f14c5a29
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Ahmed Yaseen <yaseen@ghoul.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Misaka19465 <misaka19465@olddoctor.net>
Cc: platform-driver-x86@vger.kernel.org, Bartu Alev <bartualev@gmail.com>
X-Mailer: b4 0.15.2

hid-asus maps the ROG / Armoury Crate key (0x38) to KEY_PROG1, while
asus-nb-wmi maps 0x38 to KEY_PROG3. Map 0x38 to KEY_PROG1 in
asus-nb-wmi so both drivers emit the same keycode for this key.

Fixes: f56e676a7f1c ("platform/x86: asus-wmi: Add key mappings")
Signed-off-by: Bartu Alev <bartualev@gmail.com>
---
hi all,

although they use the same 0x38(ROG/Armoury key) code, different key
assignments have been made. this patch fixes this issue.

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=1caccc2565a83b79dd6e4af15bea35995487a379
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=f56e676a7f1ca7de9002526df3d2ee0e47dfd8ce
https://github.com/OpenGamingCollective/asusctl/pull/518
---
 drivers/platform/asus/asus-nb-wmi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/asus/asus-nb-wmi.c b/drivers/platform/asus/asus-nb-wmi.c
index 756e3ab23d3a5..2217fb176f58c 100644
--- a/drivers/platform/asus/asus-nb-wmi.c
+++ b/drivers/platform/asus/asus-nb-wmi.c
@@ -660,7 +660,7 @@ static const struct key_entry asus_nb_wmi_keymap[] = {
 	{ KE_KEY, 0x32, { KEY_MUTE } },
 	{ KE_KEY, 0x33, { KEY_SCREENLOCK } },
 	{ KE_KEY, 0x35, { KEY_SCREENLOCK } },
-	{ KE_KEY, 0x38, { KEY_PROG3 } }, /* Armoury Crate */
+	{ KE_KEY, 0x38, { KEY_PROG1 } }, /* Armoury Crate */
 	{ KE_KEY, 0x40, { KEY_PREVIOUSSONG } },
 	{ KE_KEY, 0x41, { KEY_NEXTSONG } },
 	{ KE_KEY, 0x43, { KEY_STOPCD } }, /* Stop/Eject */

---
base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
change-id: 20261227-asus-prog-key-fix-0897f14c5a29

Best regards,
--  
Bartu Alev <bartualev@gmail.com>

