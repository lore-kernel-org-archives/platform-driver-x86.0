Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028458;
	b=0iUACwUIsCZ1+jvr3MT9qko0ERdZfiEMmUav3uLmRYX9znAvmwyUtRLMFL124vSFqZRr
	 FOxDFFPk8JF13jPc/9qhups0MoE5TPzaHdsAgSJBfGlvMlRpXyOBY7qS4gFRsud87ewOz
	 5O2o7yZAL9X6Y56KWAJmxwammpyjDxwv8mw2xArqVFGUdyK6nONgHM8Uyd+cX7/GytlPZ
	 i32kHfYFnpSGrCANLZbAXWQ1FxqsfZCn9Ha6+psgMg1mKpAGorpV9d4Ab04RRrtKAsAi5
	 pedA6VrItRWE1WQY+GcjSSBTh37CUadh14maD1eIy79lgoPTTVXs3+MMDKZcfCZZaLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028458;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding;
	bh=I905GjMTVR9B/8MOLRXOdyHRIhfoqu44pw4dqwD42+o=;
	b=og+HXFc+iRF8HkBg9Hh+uWTFq/oGN1C4ljvVdsySAiUvkGTd/tgVK69RuzvRpVWKW/qc
	 Min16Ve2RYJV6gaKSsrJRk7W6FvnQIKakG7si/4k/vNxnNVcGEJhZ/BVx6mwXhKZpCDf9
	 iQDUGofoLhU9Xb9I4yp5UU3u6vJNHbu2niW7lMBdT23cLEC4e3E2QYmda6jdjjrA2MBbp
	 ZlTg9vc+Y9mxiyjUFVwMWn1HUGhurAwbUgj/aU42SiOzT61Pl4o7/17Vdmp/upRK/eCY4
	 jn0+O1jCjBVz7oEB74gOu9qr+WWcuCj6Sg5Bj502hcOfYWO0EdAdq8yuEGOEHc1yYDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=sh0BVC74;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BFD606A33A
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 22:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BFD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=sh0BVC74
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id AB531FC44C;
	Fri, 11 Dec 2026 22:34:08 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M1Eim2Yp1OrR; Fri, 11 Dec 2026 22:34:06 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 96686FC2C2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797028446;
	bh=I905GjMTVR9B/8MOLRXOdyHRIhfoqu44pw4dqwD42+o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sh0BVC74IS1dz5ejvoIONDJV+knDrSoIZSpFDHR5YJY32TQzitgdJFgC49A7Cv2kH
	 qTwUVQXKYaxj+R+6MYD9qlBaOw5AiJyvFt6tvRI+2nWqyPzAa+mFpFxqcj84yRjh9g
	 EvC03DoxcVMkV++WwXOobw/lRpvecP2I26sMeyoI4hV3YRQ4bjgved+nmhkqagC9ib
	 Se0rCxD5rK21LPoNk9pt4vqJrBUoRARnIw0lkKfcxrn9IKV7U6xu6DG7VwJkLi7IMG
	 +Sp0+sdPNPqgrpkLkNsAExO5ip9jn9VVg+N4taZnbckz26Twc+Hd6MPdXrC7GinIah
	 huKAoBhu5XM6Q==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v3 0/4] platform/x86: huawei-wmi: HONOR MagicBook Pro 16 (DRA-XX) support
Date: Sat, 12 Dec 2026 01:34:00 +0300
Message-ID: <20261211223404.113450-1-mfthesun@vivaldi.net>
In-Reply-To: <20261211201436.79072-1-mfthesun@vivaldi.net>
References: <20261211201436.79072-1-mfthesun@vivaldi.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list

This series adds support for the HONOR MagicBook Pro 16 (2024, DRA-XX)
WMI/ACPI features in huawei-wmi:

1. Map EC touchpad toggle events (0x283 / 0x2a3) to KEY_TOUCHPAD_ON
   and KEY_TOUCHPAD_OFF.
2. Register the platform::kbd_backlight LED class device (\GKBM/\SKBM)
   with hardware-change notifications (0x2b1-0x2b4), suspend/resume
   handling, and the stop_timeout sysfs attribute (\GKBT/\SKBT) with
   ABI documentation.
3. Map Fn+R refresh-rate toggle event (0x2a7) to KEY_REFRESH_RATE_TOGGLE.
4. Expose read-only hwmon fan speed sensors (fan1_input, fan2_input)
   via \GFNS (0x0802).

Changes in v3:
- Prevent queued LED brightness work from racing suspend by setting
  LED_SUSPENDED and flushing set_brightness_work before accessing the EC.
- Keep fan channels registered when probing encounters a transient
  -EAGAIN from a torn EC read.
- Drop the platform_profile patch in favor of Fuwei Xie's v5 series,
  which has been tested on DRA-XX, including Fn+P and suspend/resume.

The fan patch remains limited to DRA-XX to avoid conflicting with
honor-fmi on FMI-XX. Eren Özen reports that \GFNS also works on the
MateBook 16. Guidance on whether this support should remain here or move
to drivers/hwmon/ or honor-fmi would be welcome.

The v1 and v2 series were tested on HONOR MagicBook Pro 16 (2024, DRA-XX).
The v3 series has been compile-tested against pdx86/for-next.

Denis Yakovlev (4):
  platform/x86: huawei-wmi: add touchpad toggle keys
  platform/x86: huawei-wmi: add keyboard backlight LED and timeout
  platform/x86: huawei-wmi: add refresh rate toggle key
  platform/x86: huawei-wmi: add hwmon fan speed sensors

 .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
 drivers/platform/x86/Kconfig                  |   1 +
 drivers/platform/x86/huawei-wmi.c             | 444 +++++++++++++++++-
 3 files changed, 449 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

-- 
2.53.0

