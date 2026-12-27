Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384880;
	b=o9EogX+brsnGPstfxmelZsAo6/l6vSfn9SmYrt2QlNC9YCwM6bQsTRHzNnaKp0G8Oe2B
	 TKydMnCLLjmWqEpNZzAvIoCvNgn99PIihhiF6TyovAJzs9QJlLG1NVcCxJH2Davsy2T7b
	 xGhLrFc5zoxXouefjE6fofJQObACcwhc+iLcSsZiJZLswGnhKTLfQ/Z/WBTJdjfIi6Sa9
	 jMatPYsldHcBZSUWvEODe7CiZc6S8307x4cvw8KI5kPzTLewG72brXuVhAaHziLgbkU5z
	 ELZOdkOW267QS2Y9srRd/ip9m4k5+4FF1WSt92dK9hKiVvb2PpRCm9WG0o+3K7dp4lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384880;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=VfD/E/qXmV8qbbukuCqomtao9YHilddRyyHrxBAkBsI=;
	b=SLuvlgV1NjyQ35NvztfT7CyjAiWdjhg9hiPFDsisKiZlmNK4oj+o7hi/KeVxWSBdkcJ4
	 Xjvvr8I/D0AKk/DPYiJxAzNn85QhGicczh53GicJXwWL9bNR4cqP4aDofwOz8FY18Qc4z
	 BLbpo9KIYQw9XNYD83XnSaDpxi2sIWv+IST3YWd6fe+Dhl4LxTB8XMZfmxE3LHIb4eBl9
	 z+X1przEiTgmE4PCpQnASO7T2aY4JoDr8Hxd1Jx2oYMAbP3eDr2oroQbURvICakjp4NVw
	 t2hHzH4mKmQehYuE4ch7xZtENxYtFVr5VMXb2Is+KmTIZe0SNn+m9WyYR9Sna4Fq7Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cglKsEWb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337CA606A31A;
	Sun, 27 Dec 2026 15:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cglKsEWb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798384880;
	b=wpVx3JBDZ/ZD0jICyoV2oBEGhKG4OBpe3NB94F5Dz+v6gk2b4HFSO8mvLfol6tDCK2u5
	 yW2H5t1V0JSiE8bcDTku0I5RCedSnM4juwJWTAJ7VDqASEfYetgvdxI30D0GPUq2psCOA
	 LSK8u7VedmJb/+F1sc917rx2/XFYj92ZKv7UUSMD5WlHhcj1tGsT93U+S5T90Sck/pono
	 esT85KjJilzJv+YBiM7kIBqsB0x98jwLnbJlLeIt6rlq9XJE74UT+eaW8j4/gXfUnrb1I
	 nLtHfWJEriWsbME0MePceDj6WRcyMzjoc+EJRTS9ceIEPtQZzUOFQRV34Lir/uH+roA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798384880;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=VfD/E/qXmV8qbbukuCqomtao9YHilddRyyHrxBAkBsI=;
	b=PMwzzIxW8iNID77VJqxq8FAMK/XFRTrc665thp9ZewWerpJYCn/4OyealcofpFuLuc2N
	 ilPVyUNMYeEDHF1im/0NqlROtDiyYl/NhT4Cgr++sC+UBiuSWXwSlpjwnhRgT4BTEn+C/
	 3XNIQbVEzW2bAWBEciStWzccNLWqMGci09rOEAlRztCj41yr30J1Zax3uQURTSzWW8j6G
	 QNHPdktg1N9vOE8+NS3HNoUxxgRv+ND5H/LUA4aw1E8o/ikzwXeNPaNLpSTL4WD1Gd45j
	 mDCg766VUt9+5RmDmazNw0bt7lA50TlvJhs4fsZbwILOrRJSkk2085ofyYqD0fe8jlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C9841F000DB;
	Sun, 27 Dec 2026 15:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384880;
	bh=VfD/E/qXmV8qbbukuCqomtao9YHilddRyyHrxBAkBsI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=cglKsEWbaYOqMb9FpLaSZ5Zv+ofLjJgVBEpsiir3Vn5N5UtBU0i8GsiI1Txj55LV5
	 80pocI2/MpS3ILwTjL349OXySkBvrW31ygY/bK1WUt4g9N/NrDx14NBE2oMXbzad09
	 XUEuDNz/RnNVCuJ16sdXtn6SzcQKrq4AcWAGSnh7COVe8eCy4BjSVkeUmBvS0HQEIJ
	 htLyiWRZamDRolVpQko5nL5fMrcVcLAVHQAHJ2zrlimUj4oVD3WqLuADfgkchWraBw
	 z0c5qoZOFe5x+1Cqphw/RjWxa1ohnniRYnxmBSQxi0S8I47FC8u0/AWELfmqDP98fN
	 aDbnizLQna9Vw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F55658106;
	Sun, 27 Dec 2026 15:21:18 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Subject: [PATCH 0/6] platform/lenovo: Enable ARM64 builds and Lenovo Yoga
 Pro 9 15N1X11 (83SR)
Date: Sun, 27 Dec 2026 16:21:16 +0100
Message-Id: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2OQU7DMBBFrxJ5zSB77MZOhFDvgboY21NqIHFqp
 wGp6t1JWsTySX/em6uoXBJX0TdXUXhJNeVxBfXUiHCi8Z0hxZUFSmwVooUvHvOSgcrQGnC6FkC
 rA+04YieNWO+mwsf0c3e+HR5cL/6Dw7yJ/haFz5c1Nj9mYuBa6R7rm5f/VopME0WIJU+wPZohO
 WkQFgUKvDNoUFreYdif8vdz/Hzd7J4qQ8jDkOa+MTagcxYdtYa9MqzIHa3ufPCtll0MXiqr2Yr
 D7fYLC4tn5w0BAAA=
X-Change-ID: 20261227-lenovo-arm64-83sr-273ca5ed2904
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798384877; l=3769;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=fVEdCYgy+RnTe0pE/a/36+1dLeMa3dPegzC8i/fn6ts=;
 b=cf5Qg93YxYNkyosttyds4jd6StU4X5/wocBqMhEzOtFSrZ+WjOaclgao9V3n1mZEfzQIQm333
 HJ//Eo/5/ZzB5/OrncALDJwiqfc+778nAWGkzxtHt4FMkdhWp0jJ/QG
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk

Now that ACPI_WMI is architecture-independent and ARM64 FFixedHW FF-A
Direct Req2 (offset 0x2) is in mainline, move the architecture-independent
Lenovo ACPI and WMI laptop drivers out of drivers/platform/x86/lenovo/
into drivers/platform/lenovo/ (mirroring drivers/platform/asus/) and
enable platform features on ARM64 Lenovo laptops such as the Lenovo Yoga
Pro 9 15N1X11 (83SR):

  1. Move drivers/platform/x86/lenovo/ to drivers/platform/lenovo/,
     keeping x86-specific drivers behind X86_PLATFORM_DEVICES.
  2. Support the IDEA4003 ACPI VPC in ideapad-laptop (80% battery
     conservation mode via GBMD/SBMC and WMI input switch events
     including SW_CAMERA_LENS_COVER).
  3. Add IDEA4003 to lenovo-wmi-other's battery hook deconfliction list.
  4. Add an 83SR DMI quirk in lenovo-wmi-other to expose read-only fan1
     and fan2 RPM reporting where LENOVO_FAN_TEST_DATA is omitted.
  5. Probe current thermal mode in lenovo-wmi-gamezone when SMARTFAN_SUP
     (0x2B) returns 0, enabling low-power/balanced/performance profiles.
  6. Support EC-managed tristate/auto WMI keyboard backlight OSD events
     (0x40..0x43) in ideapad-laptop on 83SR.

Signed-off-by: Peter Favrholdt <linux@how.dk>
---
Peter Favrholdt (6):
      platform/lenovo: Move Lenovo platform drivers out of drivers/platform/x86
      platform/lenovo: ideapad-laptop: Add support for IDEA4003 ACPI VPC
      platform/lenovo: wmi-other: Add IDEA4003 to battery hook deconfliction list
      platform/lenovo: wmi-other: Expose read-only fan RPM on Yoga Pro 9 15N1X11
      platform/lenovo: wmi-gamezone: Probe thermal mode when SmartFan version query returns 0
      platform/lenovo: ideapad-laptop: Support WMI keyboard backlight OSD events

 Documentation/hwmon/yogafan.rst                    |   2 +-
 MAINTAINERS                                        |  13 +-
 drivers/platform/Kconfig                           |   2 +
 drivers/platform/Makefile                          |   1 +
 drivers/platform/{x86 => }/lenovo/Kconfig          |   6 +-
 drivers/platform/{x86 => }/lenovo/Makefile         |   2 +-
 drivers/platform/{x86 => }/lenovo/ideapad-laptop.c | 131 ++++++++++++++++-----
 drivers/platform/{x86 => }/lenovo/ideapad-laptop.h |   0
 drivers/platform/{x86 => }/lenovo/think-lmi.c      |   0
 drivers/platform/{x86 => }/lenovo/think-lmi.h      |   0
 drivers/platform/{x86 => }/lenovo/thinkpad_acpi.c  |   0
 drivers/platform/{x86 => }/lenovo/wmi-camera.c     |   0
 drivers/platform/{x86 => }/lenovo/wmi-capdata.c    |   0
 drivers/platform/{x86 => }/lenovo/wmi-capdata.h    |   0
 drivers/platform/{x86 => }/lenovo/wmi-events.c     |   0
 drivers/platform/{x86 => }/lenovo/wmi-events.h     |   0
 drivers/platform/{x86 => }/lenovo/wmi-gamezone.c   |  14 ++-
 drivers/platform/{x86 => }/lenovo/wmi-helpers.c    |   0
 drivers/platform/{x86 => }/lenovo/wmi-helpers.h    |   0
 .../{x86 => }/lenovo/wmi-hotkey-utilities.c        |   0
 drivers/platform/{x86 => }/lenovo/wmi-other.c      |  29 ++++-
 drivers/platform/{x86 => }/lenovo/yb9-kbdock.c     |   0
 drivers/platform/{x86 => }/lenovo/ymc.c            |   0
 .../lenovo/yoga-tab2-pro-1380-fastcharger.c        |   0
 drivers/platform/{x86 => }/lenovo/yogabook.c       |   0
 drivers/platform/x86/Kconfig                       |   1 -
 drivers/platform/x86/Makefile                      |   3 -
 27 files changed, 154 insertions(+), 50 deletions(-)
---
base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
change-id: 20261227-lenovo-arm64-83sr-273ca5ed2904
prerequisite-message-id: <20261227-ideapad-drop-serio-i8042-v1-1-b8424207e52c@how.dk>
prerequisite-patch-id: 881c7e446cbfb8424951b20bec1c080c20b716c4

Best regards,
--  
Peter Favrholdt <linux@how.dk>


