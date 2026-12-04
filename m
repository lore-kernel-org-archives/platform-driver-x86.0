Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390307;
	b=ZzLcD2/uACh9O+HOKDKF/voVYMThAb55huX7QAEIANjLyitbn60xOvOT+ZMDA6LGHvv3
	 qMTFrUfFg2qZmmHBpd1QZhddfVxiaArZ0NWu1JzxfN4ETy2+D7RpOeiiGzlrDVrqzDQJx
	 QWATeRu1Kb19BjUXQYH2JWYvpc/k/xz9MVYqpzgBJ/Vy/4UzDyZBIEihJx6RxqA+wGhKv
	 kBGi6nkU0f5c9gdskgkgJgM3jZ6GC0MB5++j7n3w9gtTvCnd59TzkCxWn66g5TL485IwU
	 1E+1f6/nLp4lhxeJ58yywkb6yV+gKJEtG/YuoPedgz7mmdC8dWBEvnvJOGeloi3VKIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ly0vxZ25mfyGW1/QUSSUTt6ff3qnx/1D7kV7aH05xg=;
	b=mcZovbtCA7auLyvx6VTZiQ4U/OFjjz0rxsWAd2McBtIHSTbSO5+09u2qJXQsEAwaCwW3
	 lwLy+T8biT85+BEru/TkWauFZWgjCdNWyytXljhB19WtZAD4mzidxYJ+rqXR0hWv3Y3lH
	 vZeyLCx58CmouVzlq7zADaIX1vnr+I+bAWar6v6hvARYsY/p1NNH5+3T0o63d18VSKXst
	 qI4Htuj6XR6zTRS/IW9n6XayszapUBZ409T1HAnip6gyerAdaHK8+2BwgX7w9GC333/ae
	 NqISXnD2bKCoVpM1skQz64vW9Yu1kkWHVRPLkEVdpLZ3f97g9lXLA2Qr9riEalhMeqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H8cyA/oT";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C8E606A32C
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 13:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C8E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8cyA/oT
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so1314182eec.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 04 Dec 2026 05:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390305; x=1796995105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ly0vxZ25mfyGW1/QUSSUTt6ff3qnx/1D7kV7aH05xg=;
        b=H8cyA/oTRvWnA5Dvvo3slNbHvdHCkxUS4u/bvMoQNw9GDJHAi9HcTLh3fn+v27OuC4
         W/+HAY2qCbkmG0nMAI7gpdewOcdElLzg6fW1beyUOpxurADSP9Vz4IPvC5+1/MfJcJrS
         bLQTdpun2FwTcO0FzAsg3Z4xQL7ikFAaDazvRAnD8BDtAwFVB7F+5/G0CfFXDLIsNqn7
         ocSA2VYetB0c2FX/i3K6vpZC4hyLpIBbupdmCQ8zdFwp4IcaBUN5BMMcJmqjU3RjMT54
         V8wnkiX1EB93qdjQiStihO8Ul2csIKixtNWQAFqTHQ/+599ky4250g0AJ6RTN1hPLciz
         sxng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390305; x=1796995105;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ly0vxZ25mfyGW1/QUSSUTt6ff3qnx/1D7kV7aH05xg=;
        b=d1yE7+tJAee6p+iGj72gRwcty8A0kiBpMK6xBJ9XKiOQ8unYtRew2WzpYncYBPjT9y
         zwdkPBfqQdzxWfO31LSFOnrGD/GmwaT/EaP0ZWzJraGpQXQ3R0GxXz7mMK6/YNxD8QYy
         Qd0Pfz+pHJJ4RFFAVw+d6wJpy75VhNEI+TPk8dxZK7Of+nM/+oO7N1tPMdX1H2vw9ovn
         7ywgjNTJopaB5e1JPbTG9QVw4qVTXiD5mC7ovcRS0OKK28Id/ThEY55GYXuYWVAp/Uak
         4FMF1mr8tIVhHusdZpv1sdJqWovZlDyTbbUbC2y5l5+YDuCMVFsjNBxfBGiI2EFpqsOF
         pt6g==
X-Forwarded-Encrypted: i=1; AL+hErGXH/MywLlHU203aQq4RFJZXI9UoXFhE85LrH50KWTg2xdUoM2cV4ekfZtofIy1xR2h9DAnyCmbXlE6GfN3FVGzCOcH@vger.kernel.org
X-Gm-Message-State: AB4q+uF7WUX1ppjHhveg0B58f5NFPdDHFfSD66PtqY5X16N8cMV7Oc6B
	XqgPT9wcXYsYxtiHB8aqYdYbSEhXiGIJC7wXtIRDBbRoFD3bnVuyYVo=
X-Gm-Gg: AZFdTZcbm4D5onbjFufnqQj7PE+LwHSYmhdvceSZQm8vzf4PPKY0x66jcOhH6bG3Tqp
	mP/j/ss79UhY1JReI66+hHAsEOiGZ/QziPZuW5fmbOhm6iFhkvxYigT6odf9oDySMNAFPWpUAS3
	50MDyV2/A01blPwpgCemLzA8K2fJj6SrwIz9mZMnbFcyTmFvlRzFXsRMxF3epYpivd+zAUMDh2B
	cEWpCJ4g4sFPzkzvt4fPuU/NfGRtXfsL3zSWGqRTAyXweNAt0ReOCB5Hrsz3uV0hbZyYT3eRtzi
	AthShjFqPGUDgY8z/ULD3qdkceQey4hNq7hvtRPePULk36WrCBZTJY8Yhlk5AKvCE8KGjoxtg8f
	17IhF11hMjm9FhEb+is5sKFGiR4D2oiAEtZn4ttRBTbLhrh5Rf+VNFznNzLf25AZCPd7xF1RokH
	uxnXCCv5ufYpPYVQswh3+HyGSApoS56z/gXGXiC03RG5ijCr0Ty4R27AmOwESMFa0VRWQH/daWw
	vCD9cb8NezLGJSifhHLz1d4GesXVgKGYLjDvRzO0/dBH+aMVTQMUtm4LkyS0EkBj1qhuI4aKPlp
	Aq3dEeSSbgFDgO/KHMzRpsCmcWFO/vezFXJFSrm7G9kfQmdVitDw4k7WyCGbgQ==
X-Received: by 2002:a05:7301:d819:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-38752173510mr2046130eec.38.1796390305127;
        Fri, 04 Dec 2026 05:18:25 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:18:24 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-leds@vger.kernel.org,
	mfd@lists.linux.dev,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 00/14] Add macsmc support for Intel Macs, replacing applesmc
Date: Fri,  4 Dec 2026 08:12:40 -0500
Message-ID: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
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

applesmc is very old, and all of its code is lumped into one
driver. Fan control, sensors, the light sensor, the motion
sensor and the keyboard backlight in a single file
with its own way of talking to the SMC. It is hard to extend
and to support new machines.

This series adds Intel Mac support to the macsmc drivers that
were written for Apple Silicon (the Asahi implementation).
The SMC works the same way on both platforms, so we share a
lot of code with Asahi. Only the way of talking to the SMC
differs.

To make that work, patch 1 splits the macsmc driver into a
common core and a backend. The existing RTKit code moves into
its own backend. Patch 2 adds an ACPI backend for Intel Macs
with I/O port, MMIO and interrupt support. After that, each
function gets its own small driver using the standard kernel
interfaces (hwmon, IIO, LEDs, power supply, RTC, watchdog),
instead of one large driver doing everything.

On Intel Macs these drivers replace applesmc (hwmon, light
sensor, motion sensor and keyboard backlight) and acpi-sbs
(battery and adapter). They are mutually exclusive with the
drivers they replace, so only one is used at a time.

The series is organised as follows:

  1      Split macsmc into a core and backends
  2      ACPI backend for Intel Macs
  3-6    New drivers: watchdog, IIO light and accelerometer,
         keyboard backlight LED
  7-9    RTC support for T2 Macs, a T2 detection flag, and
         disabling the broken ACPI RTCs
  10-11  Power supply support, replacing acpi-sbs
  12-13  hwmon support for Intel Macs
  14     ioctl for userspace access to SMC keys


Tested-on: MacBookPro16,1 , iMac20,1 , MacBookAir4,2 , MacBookPro12,1 ,
MacBookPro15,1, MacBookPro9,2, MacBookAir5,2.

Atharva Tiwari (14):
  treewide: Add backend for macsmc
  platform/x86: add backend for macsmc in intel macs
  watchdog: add driver for apple smc
  iio/light: add new driver for macsmc
  iio/accel: add driver for apple SMS
  leds: add support for macsmc kbl
  rtc: add support for x86 macs in macsmc-rtc
  treewide: Add a flag to detect the Apple T2 chip
  treewide: disable other rtc's in t2 macs
  power/supply: add support for x86 macs in macsmc-power
  acpi: disable battery and adapter for x86 apple machines
  hwmon/macsmc: add more types
  hwmon: add support for x86 macs in macsmc-hwmon
  mfd/macsmc: add ioctl to access smc keys

 MAINTAINERS                                   |    2 +-
 arch/x86/kernel/quirks.c                      |   37 +
 arch/x86/kernel/rtc.c                         |    5 +
 drivers/acpi/acpi_tad.c                       |    5 +
 drivers/acpi/sbs.c                            |    5 +-
 drivers/acpi/x86/utils.c                      |    5 +
 drivers/gpio/Kconfig                          |    2 +-
 drivers/gpio/gpio-macsmc.c                    |   13 +-
 drivers/hwmon/Kconfig                         |    7 +-
 drivers/hwmon/macsmc-hwmon.c                  | 1152 ++++++++++++++++-
 drivers/iio/accel/Kconfig                     |   10 +
 drivers/iio/accel/Makefile                    |    1 +
 drivers/iio/accel/macsmc-accel.c              |  260 ++++
 drivers/iio/light/Kconfig                     |   11 +
 drivers/iio/light/Makefile                    |    1 +
 drivers/iio/light/macsmc-light.c              |  209 +++
 drivers/leds/Kconfig                          |   11 +
 drivers/leds/Makefile                         |    1 +
 drivers/leds/leds-macsmc.c                    |   91 ++
 drivers/mfd/Kconfig                           |   15 +-
 drivers/mfd/Makefile                          |    2 +-
 drivers/mfd/macsmc-core.c                     |  347 +++++
 drivers/platform/x86/Kconfig                  |   10 +
 drivers/platform/x86/Makefile                 |    1 +
 drivers/platform/x86/macsmc-acpi.c            |  695 ++++++++++
 drivers/power/reset/Kconfig                   |    2 +-
 drivers/power/supply/Kconfig                  |    2 +-
 drivers/power/supply/macsmc-power.c           |  803 +++++++++---
 drivers/rtc/Kconfig                           |    2 +-
 drivers/rtc/rtc-cmos.c                        |    5 +
 drivers/rtc/rtc-macsmc.c                      |  132 +-
 drivers/soc/apple/Kconfig                     |   14 +
 drivers/soc/apple/Makefile                    |    2 +
 .../macsmc.c => soc/apple/macsmc-rtkit.c}     |  185 ++-
 drivers/watchdog/Kconfig                      |   11 +
 drivers/watchdog/Makefile                     |    1 +
 drivers/watchdog/macsmc_wdt.c                 |  158 +++
 include/linux/mfd/macsmc.h                    |  153 +--
 include/linux/platform_data/x86/apple.h       |    5 +
 include/uapi/linux/macsmc.h                   |  119 ++
 .../platform_certs/keyring_handler.h          |    8 -
 security/integrity/platform_certs/load_uefi.c |   38 +-
 42 files changed, 4090 insertions(+), 448 deletions(-)
 create mode 100644 drivers/iio/accel/macsmc-accel.c
 create mode 100644 drivers/iio/light/macsmc-light.c
 create mode 100644 drivers/leds/leds-macsmc.c
 create mode 100644 drivers/mfd/macsmc-core.c
 create mode 100644 drivers/platform/x86/macsmc-acpi.c
 rename drivers/{mfd/macsmc.c => soc/apple/macsmc-rtkit.c} (70%)
 create mode 100644 drivers/watchdog/macsmc_wdt.c
 create mode 100644 include/uapi/linux/macsmc.h

-- 
2.55.0

