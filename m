Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880038;
	b=o4LeLR/XQMsStofoHQpwww7qzJs44duVVuRO2nep+rXwcUvRhwXDu1o8FOBYoDdR+hja
	 gPQT6K3WI2bUxquQiVWyqbrz3kukHm2IsiegdpDDJy0Gi0Xd0F4OQMIPppcV7P/ok7qjq
	 9zbHHk5xkcUnI7YHcCEG07+8lOBFFGQjwgLI0oehkRb0gB5/WdK1c80+h6rVKr+DMxkaA
	 5vwMWAEGaevXu9xtvBkQNfNXlKefOg1ksJwRJAcibsDycd4POdvGUfBJMOIwh1kqKgI6A
	 BSwRngUfEYnoZ29nkfYJyFoOtopC7xKGdHfWUQbKF5IkUfraZBhNLi0Etxro+JsHv7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lFJVo/DX7NinEAM0iD6kKxHU1VzrBhGmLZRIWdlxvFU=;
	b=DF46QGTBLy1MGQBJ1tDRk4KP2A+GHpC+8gj+bVJbO2grgFl8N1kpf5++RhCN4weedZkl
	 4lIy6ecVE4MPOxaCxXD+wsmREo22OKSfdRkudomXDssW3HieSLSMH9IjfA9DvdqReJg63
	 H295irlNMMA7Lvo5LWwbi8p+EInme6xOx5GkZyho/3BTA8iNN3ATe46AWQeMDDXU9MKU4
	 JxJaBRXx6CZlUuCDE5qIdMpOR8wp2Se0CiWKpodFZD1MOperviUAEL8x2kxuuKz5tA7xO
	 w6H6EyA8qnPZ3eoF+xF0qM/vYMAcaX98l/lRkV+Rt7gX8z7JfoVYn+YT61jpsLiGEdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p67uOIL1;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B41606A335
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 05:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B41606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p67uOIL1
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso3468313c88.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 09 Dec 2026 21:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880037; x=1797484837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lFJVo/DX7NinEAM0iD6kKxHU1VzrBhGmLZRIWdlxvFU=;
        b=p67uOIL1PCIuuNGxpgPDJwaKLK896nkZ8VTrBPnfl5amNblwnhYermDWVtTlON9bLp
         QDCBZOOKsh36dXnGl6OAFd6uItDqt7V8V/VIUE6wv7WQRSBDWksIb/pp5T2Djlv/DuGm
         1H7be92lrPBTDzGBU3kSTHimT/Q0FiF0qQLRrNvf6CqFlrclLgZqrQKsfGdDdgoLu/BN
         jet3aXBm6cTcjNUelirt+wgyyZ05yNvMK2LiYZUcE4d17YEht7/9ZTf3M7h6UG2Warda
         ngAyNSIoFZkwHIkslFX/ETeWbVVczBffXuajZ0PB1T015DJQ5PqruXFoGvlM0snjba+z
         mkHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880037; x=1797484837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lFJVo/DX7NinEAM0iD6kKxHU1VzrBhGmLZRIWdlxvFU=;
        b=ONrKd0XipMkZfxp5+CqIzFADmkEm+D140lcBe8uuV0TD07pECL+/zZk7TCxaDmHmXs
         jWM9MrLNB6CYQYFwM7wyv1K4GEGWFrgtEwSYA8RFPtgyp4oWgWwc/uhyS3MkD02pS0YX
         pVwjYu648gN1JZUSzya7/C4gXzJvVMVPniyqqL2N+lUCab+r1UaUvPsV6uqBhaRwbhrI
         c0X3HFlCI7HwWRw2HF3N+R1Wd9u0Rmj8T0OjtLWKsb0XHNVK/mgklYEw8wEcAynmmqku
         N7PzaF/MhcFv0g5pb2ztsNWEMdJ32C+MZqX9oMe1BNcjGSkm+8RwWP/HLCa+JNkymLq3
         Ygvg==
X-Gm-Message-State: AB4q+uGMLnNfaTFejG6IuXFYneoLjoT4NsTpQS58D2S1735ADdLhB1EQ
	yk23v0K2eQ5xUz9om2soPSWQQHgIf1xYYQ4e1IoO7QZerQvMReXVLQkE
X-Gm-Gg: AZFdTZee0n/UyeUqsSAYUGjTlU4qTwPGGy0PhJjxtTP0HQevoUCSD+ksuQBOIq0q+i3
	HmnyKzDHv22ehOaV8JjDoQTKECjEdRlNDMtS2FF9kwccWi9/eGb6WAndlYboHdbPrqFea2IFtnu
	ZB4ZdhrmiGUZUn1zubF0p7IIVlBi4W+PNc0Y/WPQI2na3VbRhzDXR3GCmp/y3ImLN80Zp6dlDCo
	hBJUzRzWkDl5o1LR6ZBnIVTnxzlzacT+vQ/FIUa0rjjish1B6XpHhGxCTpYr/ovL6FESxf/j51+
	iPH/s0Ebxm4+E+NmtfgZxCgfYgltMqKUmv8rJUNEPrJu9Mln+bGPlP1Al8vS1BuQ3Ce0H7VTlGp
	2IzDcJQyEald8GkuRswPol5zfylpDpxd4tI/M31MNUALHQ+J3ELpbu5/jcq+I6MqkITMy/6mprZ
	J8+scj4buGbtOmAMVAU4hYdW9CkA0ik0/367Ty/zcmmnC7+0yLP2JGj2ZG8/c2cx7+rJH2B0fEI
	duO2Ieq5UE//Rhe4YWeX4SCePdxKJJ5kKbFMmz1+Y8ywLVLpeTxbuLxpylSKUjSARN1pef4H3h4
	c8frdiK5gyjZtSjmn9NcO+XS2GxiQueTn63nhsumREcOOv7yRl0Ub78niK8z8nhBsbW6+DHgOIe
	EoA==
X-Received: by 2002:a05:7300:4f26:b0:384:b001:4350 with SMTP id 5a478bee46e88-389bc5418famr4635352eec.24.1796880037028;
        Wed, 09 Dec 2026 21:20:37 -0800 (PST)
Received: from omen ([2402:a00:152:504f:2f3b:f6ca:4963:58d6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm15735279eec.18.2026.12.09.21.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:36 -0800 (PST)
From: Megh Rana <meghrana2007@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krishna Chomal <krishna.chomal108@gmail.com>,
	David William Richmond Davies-Jones <david@exultantmonkey.co.uk>,
	Megh Rana <meghrana2007@gmail.com>
Subject: [PATCH 0/4] platform/x86: hp-wmi: Enable OMEN 16-am0xxx (8D2F) thermal and fan support
Date: Thu, 10 Dec 2026 10:49:39 +0530
Message-ID: <20261210051943.20472-1-meghrana2007@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds platform_profile and hwmon fan support for the HP OMEN
Gaming Laptop 16-am0xxx (DMI board 8D2F, Intel Core Ultra 7 255H, BIOS
F.13, EC 75.54).

DSDT inspection and bare-metal testing on 8D2F showed that the Victus S
/ OMEN v1 commands are supported (EC0.HPCM at 0x95, GPU thermal modes
GM21/GM22, and fan commands GM2D/GM2E/GM26/GM27/GM2F), alongside three
board-level quirks verified with controlled hardware tests:

1. no_power_limit_reset: calling HPWMI_SET_POWER_LIMITS_QUERY (0x29)
   with HP_POWER_LIMIT_DEFAULT (0x00) when unplugging AC in performance
   mode zeroes intel-rapl:0 PL1/PL2 to 0 W and pins CPU cores to 400 MHz
   even after reconnecting AC. (Note: David William Richmond
   Davies-Jones proposed an equivalent no_power_limit_reset flag for
   board 88D2 in <20261122234351.278694-2-david@exultantmonkey.co.uk>,
   not yet in for-next; included here as patch 1/4 so this series
   applies cleanly standalone on for-next.)
2. fan_auto_speed = 0xff: GM2E writes SRP1/SRP2 (EC 0x34/0x35) directly.
   While EC 0x63 is armed, writing 0x00 freezes fans at 0 RPM up to
   102 C and omitting 0x2E leaves the previous manual RPM latched; 0xff
   immediately hands control back to the EC thermal curve.
3. profile_keepalive: GM10 (0x10) arms a 120s countdown in EC 0x63,
   after which EC silently reverts EC 0x95 to 0x00 and clears EC 0x62.
   Following maintainer feedback on generic board-driven keepalive,
   re-applying non-balanced profiles every 90s (and on resume) preserves
   EC 0x95 and EC 0x62 cleanly across >165s.

Prepared with assistance from an AI coding assistant; all firmware
findings, patches, and hardware tests were verified on board 8D2F by the
author.

Megh Rana (4):
  platform/x86: hp-wmi: Allow boards to skip the power limit refresh
  platform/x86: hp-wmi: Allow boards to override automatic fan target
  platform/x86: hp-wmi: Add periodic thermal profile keepalive
  platform/x86: hp-wmi: Add support for OMEN 16-am0xxx (8D2F)

 drivers/platform/x86/hp/hp-wmi.c | 103 ++++++++++++++++++++++++++++++-
 1 file changed, 100 insertions(+), 3 deletions(-)


base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
-- 
2.56.1

