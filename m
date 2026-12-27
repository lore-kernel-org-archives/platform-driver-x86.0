Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384881;
	b=iYkiF9LuvGT3RXivWXoH6QHUm01gnykO5WLSLB2QCfXH3DH6K/qzyoysiyxPREb9IIcG
	 qQ45ogsX2EIitPSJuKwyE4qvUCF4z1BsIIJVEud+FMsv5QPhwe9MboN5pkQwJwgQaP3FW
	 r+Lkz9y8+I7P1Jm8JymC0fj/c1lf+Ws26IoP62zB5G00Mvzb9D3wFQ3WMvJJCTYYDI32Q
	 9Nd++RTttqBYPVFH2h/GdvoZbIox+UTVrRzlOYkjE5asAKayFG6u0BigzXxmDfn/RvrZ9
	 v3XPTeIKFBALiZO2jJu0cbicSKfggwpVpMTFCk/f6i9EOVe59S0eQOe1XhYzone4sZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384881;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iCFPJh8j7ygxNy0enn2UxwXC4P/yJhCo6cspaF4Myq0=;
	b=hOlNvfaF1DslcDhA+3WLbEtprkTTxF6ERn6Rzag72QTb9k6tLExQQgAOT8xp1bysCsSa
	 d2wLgEJoaYv8v7gqRHglzdwo0K03scDq+RlRIdhw0ydqu04phx7Z/NBPUYSBXn/UUGXsR
	 Fd+YVD9CB4LYGtQtacJykuzjtXyulJe1vz51k1ckldm++OW+qHcGq5D2kp25G5WIqEfpz
	 NjtXuiQbUmKJ6/gri5+fAw9+osSPNkoWj3pFGt3GM8ZV/6spkpVOToiui4rTTs38K2ZkQ
	 4+J/nlusAK/JMZT7YKqXrkqaNtt+rqMairE3lmnyOQfat8lRPuxuZhwbXymBn7Q+xhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0uxuQ4q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C1A606A68C;
	Sun, 27 Dec 2026 15:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0uxuQ4q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798384881;
	b=s25YOQFVFJKfaZnZdBLEDP0qwuhGzj5q3xa4AXkH+tfXL9vmgxXcZ2J7Lpb6Rwt7fVzA
	 +KisFJz4WZBYGF/l/GuZeR/I2uD62kQV9AxYnuSF6wbmmffTpDzMfbtbHRxDSBp/xxZne
	 TTB1ZeA0du+MCvHtbYb/i+gzC3XF84GyRVCPpHLKuWxzczaFHl0q4iqx6wtzoB3djRPr5
	 BLogrOmVW7YT9fdow9kTnqidEMKFTO8ieAQVHc3Wf1RW4O84tR6gtyj6WyO8Ihxa4EmMy
	 RC7nP8nkGA4SirsBdyv4cxpfqkS4+7VfGfxtW7DqnK+x4pnbMpjGk5CD3ixijK0ZGvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798384881;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iCFPJh8j7ygxNy0enn2UxwXC4P/yJhCo6cspaF4Myq0=;
	b=cWRvW/sEJcw/QrHdHhkyMx6DuVQIdIuFZu40C/oLhdotBBp1xxg7Os8HQsjWZ8yOeKci
	 5V3LXOOqOdxU68qKRumL+OcGITIvb3Bmfy/ssn5utq0qkj++xSmJlCQ8O9NkxYY3bMRLW
	 gV1CiCac/WKjVFMPAnOSCFR7kiNLNjjAswaceTq4QJXeybjvJpvoTH3dPOmAiABbfaRiC
	 br7QgdS2lpkUXATzdtCXYuY4ufx4QuihUS4u/XOHYSoTmPGgBGaJ5qvEnBxCbPVI+KQ/h
	 PT2AMKAyGLTibJzZwHYvQtVoDALcPbKtBR3jeYdgiQpEgrQJ7DEmasyH11AFj84nNPA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 54BFB1F000DC;
	Sun, 27 Dec 2026 15:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384881;
	bh=iCFPJh8j7ygxNy0enn2UxwXC4P/yJhCo6cspaF4Myq0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I0uxuQ4qZskP+0VYfXk6rF38ZuJWWrolbekLcFIgaVplQxuANxgIRhFoFbq7a0yVk
	 GSl23jADTbDhSUv+712fuRZRujfCUoCxfWo5ZgS/BI+tlc86zGwN/JrNpdz3282dX7
	 mMjAqdSbg+qQCkPeVsvwRYN1MtyUSs7bpmTG5fRfFrafZksQPRDPdDyLTKQckoc8Vf
	 7WfLnt++DaHga+JJjXuNufAJzfGjbijAPEigGEutUt1/xi+vK4RNGLLaJnanC11ZNS
	 YnRgLBh24q5F+wXQSUhKunfy8mLL+YjZGuTjK7ir71nOmU/75Ih7/YKLUjz98mN+eF
	 CK+fhd9qBrHcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D3B6A58104;
	Sun, 27 Dec 2026 15:21:18 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Sun, 27 Dec 2026 16:21:17 +0100
Subject: [PATCH 1/6] platform/lenovo: Move Lenovo platform drivers out of
 drivers/platform/x86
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
Message-Id: <20261227-lenovo-arm64-83sr-v1-1-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
To: Sergio Melas <sergiomelas@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Ike Panhc <ikepanhc@gmail.com>, 
 Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
 Jackie Dong <xy-jackie@139.com>, Dave Carey <carvsdriver@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 ibm-acpi-devel@lists.sourceforge.net, Peter Favrholdt <linux@how.dk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798384877; l=12999;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=R4/NaIPm5Q16m3uvllbb0byt1iJwgrOft07yCPr2Gp0=;
 b=CuP9C+q7io7Iycbw9+PExHgWK/LNmKgsokxy1nH/9V0no2imPYUAw9/XZxkuuVPHCpOCZkIL4
 FgrSVaYgZhHCV+8LZHc8BpkB8Ja5fcEY1P2lxa1beUsGwjdWMnNPnsU
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit

From: Peter Favrholdt <linux@how.dk>

Following the same layout as drivers/platform/asus, move the Lenovo
platform drivers out of drivers/platform/x86/ into
drivers/platform/lenovo/ so the architecture-independent ACPI and
ACPI-WMI drivers (ideapad-laptop and the lenovo-wmi-* drivers) can be
built on arm64 laptops as well as x86.

Keep the x86-specific drivers (THINKPAD_ACPI, THINKPAD_LMI, YOGABOOK,
and YT2_1380) gated behind X86_PLATFORM_DEVICES, and update MAINTAINERS
entries accordingly.

Signed-off-by: Peter Favrholdt <linux@how.dk>
---
 Documentation/hwmon/yogafan.rst                             |  2 +-
 MAINTAINERS                                                 | 13 +++++++------
 drivers/platform/Kconfig                                    |  2 ++
 drivers/platform/Makefile                                   |  1 +
 drivers/platform/{x86 => }/lenovo/Kconfig                   |  6 +++++-
 drivers/platform/{x86 => }/lenovo/Makefile                  |  2 +-
 drivers/platform/{x86 => }/lenovo/ideapad-laptop.c          |  0
 drivers/platform/{x86 => }/lenovo/ideapad-laptop.h          |  0
 drivers/platform/{x86 => }/lenovo/think-lmi.c               |  0
 drivers/platform/{x86 => }/lenovo/think-lmi.h               |  0
 drivers/platform/{x86 => }/lenovo/thinkpad_acpi.c           |  0
 drivers/platform/{x86 => }/lenovo/wmi-camera.c              |  0
 drivers/platform/{x86 => }/lenovo/wmi-capdata.c             |  0
 drivers/platform/{x86 => }/lenovo/wmi-capdata.h             |  0
 drivers/platform/{x86 => }/lenovo/wmi-events.c              |  0
 drivers/platform/{x86 => }/lenovo/wmi-events.h              |  0
 drivers/platform/{x86 => }/lenovo/wmi-gamezone.c            |  0
 drivers/platform/{x86 => }/lenovo/wmi-helpers.c             |  0
 drivers/platform/{x86 => }/lenovo/wmi-helpers.h             |  0
 drivers/platform/{x86 => }/lenovo/wmi-hotkey-utilities.c    |  0
 drivers/platform/{x86 => }/lenovo/wmi-other.c               |  0
 drivers/platform/{x86 => }/lenovo/yb9-kbdock.c              |  0
 drivers/platform/{x86 => }/lenovo/ymc.c                     |  0
 .../{x86 => }/lenovo/yoga-tab2-pro-1380-fastcharger.c       |  0
 drivers/platform/{x86 => }/lenovo/yogabook.c                |  0
 drivers/platform/x86/Kconfig                                |  1 -
 drivers/platform/x86/Makefile                               |  3 ---
 27 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/Documentation/hwmon/yogafan.rst b/Documentation/hwmon/yogafan.rst
index b49dbb3ad1..ab622c9007 100644
--- a/Documentation/hwmon/yogafan.rst
+++ b/Documentation/hwmon/yogafan.rst
@@ -155,7 +155,7 @@ References
 
 4. **Lenovo IdeaPad Laptop Driver:** Reference for DMI-based hardware
    feature gating in Lenovo laptops.
-   https://github.com/torvalds/linux/blob/master/drivers/platform/x86/lenovo/ideapad-laptop.c
+   https://github.com/torvalds/linux/blob/master/drivers/platform/lenovo/ideapad-laptop.c
 
 5. **Lenovo Product Specifications Reference (PSREF):** Official hardware layout index
    and spec sheets for active and withdrawn Lenovo laptop models.
diff --git a/MAINTAINERS b/MAINTAINERS
index 13dfb6e45c..5e4d0c1f6f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12944,7 +12944,7 @@ M:	Ike Panhc <ikepanhc@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 W:	http://launchpad.net/ideapad-laptop
-F:	drivers/platform/x86/lenovo/ideapad-laptop.c
+F:	drivers/platform/lenovo/ideapad-laptop.?
 
 IDEAPAD LAPTOP SLIDEBAR DRIVER
 M:	Andrey Moiseev <o2g.org.ru@gmail.com>
@@ -15329,13 +15329,13 @@ L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 F:	Documentation/wmi/devices/lenovo-wmi-gamezone.rst
 F:	Documentation/wmi/devices/lenovo-wmi-other.rst
-F:	drivers/platform/x86/lenovo/*
+F:	drivers/platform/lenovo/*
 
 LENOVO WMI HOTKEY UTILITIES DRIVER
 M:	Jackie Dong <xy-jackie@139.com>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
-F:	drivers/platform/x86/lenovo/wmi-hotkey-utilities.c
+F:	drivers/platform/lenovo/wmi-hotkey-utilities.c
 
 LENOVO HID drivers
 M:	Derek J. Clark <derekjohn.clark@gmail.com>
@@ -15353,7 +15353,7 @@ M:	Dave Carey <carvsdriver@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-driver-lenovo-yb9-kbdock
-F:	drivers/platform/x86/lenovo/yb9-kbdock.c
+F:	drivers/platform/lenovo/yb9-kbdock.c
 
 LENOVO YOGA SLIM 7X GEN 11 EMBEDDED CONTROLLER DRIVER
 M:	Oleg Keri <okerixx@gmail.com>
@@ -28281,7 +28281,7 @@ S:	Maintained
 W:	http://ibm-acpi.sourceforge.net
 W:	http://thinkwiki.org/wiki/Ibm-acpi
 T:	git git://repo.or.cz/linux-2.6/linux-acpi-2.6/ibm-acpi-2.6.git
-F:	drivers/platform/x86/lenovo/thinkpad_acpi.c
+F:	drivers/platform/lenovo/thinkpad_acpi.c
 
 THINKPAD T14S EMBEDDED CONTROLLER DRIVER
 M:	Sebastian Reichel <sre@kernel.org>
@@ -28294,7 +28294,7 @@ M:	Mark Pearson <mpearson-lenovo@squebb.ca>
 L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 F:	Documentation/ABI/testing/sysfs-class-firmware-attributes
-F:	drivers/platform/x86/lenovo/think-lmi.?
+F:	drivers/platform/lenovo/think-lmi.?
 
 THP7312 ISP DRIVER
 M:	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
@@ -30870,6 +30870,7 @@ S:	Maintained
 Q:	https://patchwork.kernel.org/project/platform-driver-x86/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86.git
 F:	drivers/platform/asus/
+F:	drivers/platform/lenovo/
 F:	drivers/platform/olpc/
 F:	drivers/platform/x86/
 F:	include/linux/platform_data/x86/
diff --git a/drivers/platform/Kconfig b/drivers/platform/Kconfig
index 952aaac6b9..6b544af554 100644
--- a/drivers/platform/Kconfig
+++ b/drivers/platform/Kconfig
@@ -59,3 +59,5 @@ source "drivers/platform/raspberrypi/Kconfig"
 source "drivers/platform/wmi/Kconfig"
 
 source "drivers/platform/asus/Kconfig"
+
+source "drivers/platform/lenovo/Kconfig"
diff --git a/drivers/platform/Makefile b/drivers/platform/Makefile
index 24454f0cc9..9ee4730aec 100644
--- a/drivers/platform/Makefile
+++ b/drivers/platform/Makefile
@@ -18,3 +18,4 @@ obj-$(CONFIG_ARM64_PLATFORM_DEVICES)	+= arm64/
 obj-$(CONFIG_BCM2835_VCHIQ)	+= raspberrypi/
 obj-$(CONFIG_ACPI_WMI)		+= wmi/
 obj-y				+= asus/
+obj-y				+= lenovo/
diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/lenovo/Kconfig
similarity index 99%
rename from drivers/platform/x86/lenovo/Kconfig
rename to drivers/platform/lenovo/Kconfig
index fd0daef830..7aa706aed7 100644
--- a/drivers/platform/x86/lenovo/Kconfig
+++ b/drivers/platform/lenovo/Kconfig
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 #
-# Lenovo X86 Platform Specific Drivers
+# Lenovo Platform Specific Drivers
 #
 
 config IDEAPAD_LAPTOP
@@ -69,6 +69,8 @@ config LENOVO_YMC
 	  This driver maps the Tablet Mode Control switch to SW_TABLET_MODE input
 	  events for Lenovo Yoga notebooks.
 
+if X86_PLATFORM_DEVICES
+
 config THINKPAD_ACPI
 	tristate "ThinkPad ACPI Laptop Extras"
 	depends on ACPI_EC
@@ -253,6 +255,8 @@ config YT2_1380
 	  To compile this driver as a module, choose M here: the module will
 	  be called lenovo-yogabook.
 
+endif # X86_PLATFORM_DEVICES
+
 config LENOVO_WMI_CAPDATA
 	tristate
 	depends on ACPI_WMI
diff --git a/drivers/platform/x86/lenovo/Makefile b/drivers/platform/lenovo/Makefile
similarity index 96%
rename from drivers/platform/x86/lenovo/Makefile
rename to drivers/platform/lenovo/Makefile
index 12816d8d5e..6c34c2938b 100644
--- a/drivers/platform/x86/lenovo/Makefile
+++ b/drivers/platform/lenovo/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 #
-# Makefile for linux/drivers/platform/x86/lenovo
+# Makefile for linux/drivers/platform/lenovo
 # Lenovo x86 Platform Specific Drivers
 #
 obj-$(CONFIG_IDEAPAD_LAPTOP)	+= ideapad-laptop.o
diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/lenovo/ideapad-laptop.c
similarity index 100%
rename from drivers/platform/x86/lenovo/ideapad-laptop.c
rename to drivers/platform/lenovo/ideapad-laptop.c
diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.h b/drivers/platform/lenovo/ideapad-laptop.h
similarity index 100%
rename from drivers/platform/x86/lenovo/ideapad-laptop.h
rename to drivers/platform/lenovo/ideapad-laptop.h
diff --git a/drivers/platform/x86/lenovo/think-lmi.c b/drivers/platform/lenovo/think-lmi.c
similarity index 100%
rename from drivers/platform/x86/lenovo/think-lmi.c
rename to drivers/platform/lenovo/think-lmi.c
diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/lenovo/think-lmi.h
similarity index 100%
rename from drivers/platform/x86/lenovo/think-lmi.h
rename to drivers/platform/lenovo/think-lmi.h
diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/lenovo/thinkpad_acpi.c
similarity index 100%
rename from drivers/platform/x86/lenovo/thinkpad_acpi.c
rename to drivers/platform/lenovo/thinkpad_acpi.c
diff --git a/drivers/platform/x86/lenovo/wmi-camera.c b/drivers/platform/lenovo/wmi-camera.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-camera.c
rename to drivers/platform/lenovo/wmi-camera.c
diff --git a/drivers/platform/x86/lenovo/wmi-capdata.c b/drivers/platform/lenovo/wmi-capdata.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-capdata.c
rename to drivers/platform/lenovo/wmi-capdata.c
diff --git a/drivers/platform/x86/lenovo/wmi-capdata.h b/drivers/platform/lenovo/wmi-capdata.h
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-capdata.h
rename to drivers/platform/lenovo/wmi-capdata.h
diff --git a/drivers/platform/x86/lenovo/wmi-events.c b/drivers/platform/lenovo/wmi-events.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-events.c
rename to drivers/platform/lenovo/wmi-events.c
diff --git a/drivers/platform/x86/lenovo/wmi-events.h b/drivers/platform/lenovo/wmi-events.h
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-events.h
rename to drivers/platform/lenovo/wmi-events.h
diff --git a/drivers/platform/x86/lenovo/wmi-gamezone.c b/drivers/platform/lenovo/wmi-gamezone.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-gamezone.c
rename to drivers/platform/lenovo/wmi-gamezone.c
diff --git a/drivers/platform/x86/lenovo/wmi-helpers.c b/drivers/platform/lenovo/wmi-helpers.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-helpers.c
rename to drivers/platform/lenovo/wmi-helpers.c
diff --git a/drivers/platform/x86/lenovo/wmi-helpers.h b/drivers/platform/lenovo/wmi-helpers.h
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-helpers.h
rename to drivers/platform/lenovo/wmi-helpers.h
diff --git a/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c b/drivers/platform/lenovo/wmi-hotkey-utilities.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-hotkey-utilities.c
rename to drivers/platform/lenovo/wmi-hotkey-utilities.c
diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/lenovo/wmi-other.c
similarity index 100%
rename from drivers/platform/x86/lenovo/wmi-other.c
rename to drivers/platform/lenovo/wmi-other.c
diff --git a/drivers/platform/x86/lenovo/yb9-kbdock.c b/drivers/platform/lenovo/yb9-kbdock.c
similarity index 100%
rename from drivers/platform/x86/lenovo/yb9-kbdock.c
rename to drivers/platform/lenovo/yb9-kbdock.c
diff --git a/drivers/platform/x86/lenovo/ymc.c b/drivers/platform/lenovo/ymc.c
similarity index 100%
rename from drivers/platform/x86/lenovo/ymc.c
rename to drivers/platform/lenovo/ymc.c
diff --git a/drivers/platform/x86/lenovo/yoga-tab2-pro-1380-fastcharger.c b/drivers/platform/lenovo/yoga-tab2-pro-1380-fastcharger.c
similarity index 100%
rename from drivers/platform/x86/lenovo/yoga-tab2-pro-1380-fastcharger.c
rename to drivers/platform/lenovo/yoga-tab2-pro-1380-fastcharger.c
diff --git a/drivers/platform/x86/lenovo/yogabook.c b/drivers/platform/lenovo/yogabook.c
similarity index 100%
rename from drivers/platform/x86/lenovo/yogabook.c
rename to drivers/platform/lenovo/yogabook.c
diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 8097f51be1..394a6b6a37 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -375,7 +375,6 @@ config SENSORS_HDAPS
 	  the awesome power of hdaps.
 
 source "drivers/platform/x86/intel/Kconfig"
-source "drivers/platform/x86/lenovo/Kconfig"
 
 config ACPI_QUICKSTART
 	tristate "ACPI Quickstart button driver"
diff --git a/drivers/platform/x86/Makefile b/drivers/platform/x86/Makefile
index fb4bc23e09..cc6e9d1bee 100644
--- a/drivers/platform/x86/Makefile
+++ b/drivers/platform/x86/Makefile
@@ -56,9 +56,6 @@ obj-$(CONFIG_UV_SYSFS)       += uv_sysfs.o
 obj-$(CONFIG_IBM_RTL)		+= ibm_rtl.o
 obj-$(CONFIG_SENSORS_HDAPS)	+= hdaps.o
 
-# Lenovo
-obj-y				+= lenovo/
-
 # Intel
 obj-y				+= intel/
 

-- 
2.55.0


