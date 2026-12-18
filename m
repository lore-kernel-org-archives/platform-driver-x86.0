Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608708;
	b=oj3DNlhtGLJWFmcqyOT2qzuZEOTc4jSTf1xptMLP5x2TL9+ffWZoip4pbfg9w0Rt5h50
	 U3eJzWwLDW84HvrGVGKkbN7Od/2A+73vVTrbZaerILuTHEBzNM5IYH19eax/1fpNyeCs8
	 bOPsbPzbdIiP0iH2KOhGlz3Tc4nBEApaFmvo+8YVLHn0J0wpSbCzomOgjFL9uitdA2991
	 9lYVvHxsTIHeTweXRCXdhEC08eW9TQ2LKLnpMccEk1HUp3afOQ0qH6rsS7wWSmmCOmpcI
	 XZBfM1D0U/CPNu35wkSe9mcXcsYleZ8vFHLjHhmXgWPVQNox0cdRd6pFw6xZexsR8vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sbrou9BzSCn8BTkD1W6k2dpEttUT8vIh4k5EKtgIWxc=;
	b=dav/bmPpLNRpcBbNnqiGTKFgacIhxfbPXamGQ8UvLlHxT4r8PT/xkYyD88ANGwvg1oo3
	 o+jA6S2GBjxdbq1arHpJw/r/TzJSFprzJh5viSv+gFrCDBfw6fOENbKnikv+wQvj9WO6x
	 dHEOYQFji2y8PwI6gY4oRkB1UyoE2NNRgDtWob/7RUURp84lD7BrVZVDOQS9rdg3O4hO3
	 1zNbnT0/uvSt7T40EmDaZusquMmefnlaoXpZfrcVawENFwemSxDh08cFSwGixnRctXhyX
	 aGW7fJ6Jki5mAKbMg1tSeebuDMKStvfvp+2pVjca5/cvPHZsZU1BeLTmpuUzqJl9V2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tZo0rhH;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46143606A32E
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 15:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46143606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tZo0rhH
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5198302d38so335114166b.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 07:45:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608707; x=1798213507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sbrou9BzSCn8BTkD1W6k2dpEttUT8vIh4k5EKtgIWxc=;
        b=0tZo0rhH/n0Sb1W2pt5ibSetcPdCPanpao7K34n7Qp1ukYjRkil22YWllNyzeavXyB
         HGPDi+PSq1W53QEPa4NuV/vWbTfrUXYvkfgk7kd8SLQ5rknQgRDDaK+2MTwUlSut+tEp
         xTe+8V4XkOTihBGL65U7eqLGKp960SPRgT2zhADlTx0dj0tsmLGuNY8/F67acnhqHKG5
         t5/N6S/kw7f3tmvNssRtkA2IsJP4fLCqiJI1jkJmZfi1L83NPykPoWyDdi58gsLhJw1q
         z6bVKpmITBrksr/+ykB5juD3BklrvaVIfwoFqhCU39wbAgji4bHCswJ7mdu7nvGZI8nE
         PypA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608707; x=1798213507;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sbrou9BzSCn8BTkD1W6k2dpEttUT8vIh4k5EKtgIWxc=;
        b=b93CjUuTUJ424+QbU9v/wXMXeH2UVaR+5KHTK8n26ddr9RuE6jV0g6/RcJWqQS2Ni/
         48VrA5QJj0rXPXK/kt2W1BSCv9gkgaJa6dex8GMQJIN3iO33c4/D3ufNQZIC81EqcatE
         E68Y82u1WYTF5VSwvfbPVC/GB5fIrz0ImhS8QHzvGUJ2vMfixc48qw8KujiclvXR/S/0
         jRPeipsEgNmT1bq78C12Vbf7fGf8YOPvrMMQiMArn7xQDCqHDfFMNDyMraJ/NsJRXASb
         7Eqtnum164XGDCkyo0xVWpAgbc/OJAZw2c50Q0ph5ZPrNHNOGKAPu1tcCP90GgVckScV
         4dig==
X-Forwarded-Encrypted: i=1; AL+hErH8dcf3QCqq2WjXsNd5Ebdm5bgJ1kkBL1AcRf8Ss0HlYC07Vfvvf7cct3pnkrlVglQy3yd0Tjaaro76thC+oB5VTmes@vger.kernel.org
X-Gm-Message-State: AB4q+uFqgEZdpgE4KM+d7ggq7uQTrjLjKJbjnlc52TWDyttuHZE+HCoC
	uF6q+amx8O1Rn6PrqsC66+9vMcHrmua4V20efFCqoTHg7s2dS47VeDFs
X-Gm-Gg: AZFdTZd2B5zVTlcxE+Lo8LOG8oCKLxV1i2Act0lRDt7KWRBwsM3+vagGpX2cuhOAea6
	wisCDKB2yMAaPv6/sR52XMZwTFp7PEINLWbV1ezfXsWQNEDVzJqPMMOJKADx7rd/PkzBsFkfjkQ
	ffFCaNDxfX40H4+e6qOQ9DZ27hhj+cOvDnLN9SAnpZlAf+OZtYHElAKE6zZvfRWoJFP3EV5KJ4U
	xfRtycM0aIHw613NNWMrIYhihdPihtB4E+WpNrPkl/9tmwkn7bmKq4Jlf0tBaEwd8o5xl8NN2gz
	akAoxK8f2XOucqyaZPImwXt9X4mbIoRG4GiC6AY7SvJVEbLxMv0pGRaHCcmXlisZJqMbLn0OSxe
	CJnGekQtSX/2XLZPwyVhx1uxa6t7VA+OebKbizvbXNWyPQHEKcSG0huia5YfA6DYsjilpnc2elh
	ZSlmpqa8JnCd1lF7FXHcqhzjNW+nr+ZzT/bygvaqKrkJH/gtFpwrWVF4FwqZlT7Fjm5nfRDv8KE
	S9XGy0GupNvePjUBl04d3veNgvcQ7aXhCCeqFP/tcggQmSZynN7YTxxuMT8is8avc7DLmFNekeJ
	4eAQ0yaW12UXIboSFhAeePUEI2y8KqV6PLrJCtI4WqQ2txdMJZ/CZkY8RJZv4PyVaL8XNO+4+CC
	8
X-Received: by 2002:a17:906:c102:b0:c31:8cfe:9a25 with SMTP id a640c23a62f3a-c56a35a26eemr425471866b.9.1797608706071;
        Fri, 18 Dec 2026 07:45:06 -0800 (PST)
Received: from lfs508-Zenbook (iitdrt.iitd.pan.wroc.pl. [156.17.90.253])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c1cf8386sm62549066b.60.2026.12.18.07.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:45:05 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Ahmed Yaseen <yaseen@ghoul.dev>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
Subject: [PATCH 0/2] platform/asus: Two fixes for ASUS Zenbook S 14 (UX5406SA)
Date: Fri, 18 Dec 2026 16:44:54 +0100
Message-ID: <20261218154456.1745097-1-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compared the asus-wmi driver with the firmware on a Zenbook S 14
(UX5406SA, BIOS 309) and found two small problems.

1. The second fan shows the wrong mode after boot.

   This laptop has two fans and an integrated GPU; the driver calls the
   second fan the "GPU fan" (fan2_label reads "gpu_fan"). When the
   driver starts, it switches both fans to automatic control, but it
   only remembers this for the first fan. So pwm2_enable (the second
   fan's mode) reads 0, "full speed", although the fan follows its
   automatic curve. Patch 1 makes it read 2, "automatic".

2. Linux ignores a firmware warning before an overheat power-off.

   If the lid is closed and the CPU stays hot, the EC turns the
   laptop off after about five minutes. Two minutes in, the firmware
   warns the driver with event 0x6D. ASUS's Windows software hibernates
   the laptop when it gets this event. Linux has no entry for 0x6D, so
   it only logs "Unknown key code 0x6d", and three minutes later the
   power goes off. Patch 2 turns 0x6D into a sleep key press
   (KEY_SLEEP), as the older asus-laptop driver already does, so the
   desktop suspends the laptop instead.

I tested both on v7.4-rc7 on this laptop, where the files are still in
drivers/platform/x86; the code changes are the same.

Two things left out on purpose:

- The middle fan (pwm3_enable) also reads 0 after boot. But the driver
  does not set that fan's mode when it starts, so I cannot say what
  mode it is really in, and I have no laptop with a middle fan to test.

- ASUS's Windows software also knows event 0x6C ("Request Suspend").
  This laptop never sends it, so I did not add it.

An AI coding assistant (Claude Code, Claude Opus 5.5) did most of the
firmware analysis (EC firmware, ACPI tables, and a decompile of ASUS's
Windows service) and wrote both changes. I reviewed and tested them.

Cc: Ahmed Yaseen <yaseen@ghoul.dev>

Łukasz Sobala (2):
  platform/asus: asus-wmi: Report the GPU fan as automatic after probe
  platform/asus: asus-nb-wmi: Map hibernate request event 0x6D to
    KEY_SLEEP

 drivers/platform/asus/asus-nb-wmi.c | 1 +
 drivers/platform/asus/asus-wmi.c    | 1 +
 2 files changed, 2 insertions(+)


base-commit: 14d4d49ed486d30fc4f54c22d04ec50f249d58e8
-- 
2.53.0

