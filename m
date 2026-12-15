Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302379;
	b=PkCCAFKhWIDnwmkIrFbUhjyJqGDYWCAerPjMvnUJ2TjIezY6B1MECsKq78C+NaCGGopg
	 iRnA9VdYcgQ2X/ofIIcNJLnirVxIdjnP034eMd9Mzlj/tM91Pamxm9JWXSkGgKVsl+o0k
	 R4zeXDg1We2iF3J/Gh0WjeBiK6NlVeQ07ctiqOH5CuQIXvaND95CUBWsEiBw4Dg45syyR
	 ck/MH+mQxtI+OC/QAmKKxWXnzSVYK5N97u00fpDEei5kBioDJa9KSf9TO8da7day+Wopo
	 TMB7emsogkI2XOOZvIW7zTez5a6uPuW7xnUIifwcJldmOalGLbTlbFlCdeIK+iqPjHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302379;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MLDiyyOcmvQ55Ncj172jlxTy8gxu4wCo2bIfoIQRaLI=;
	b=RrPcG5DQdpx/OdDeNWtm8IKE/UWV1xIBjao+20zeoMpxZoZbsdspjC8t3cxXhKD+XKAp
	 pwmrRdHDF1DkbI24stFQm2NIhLg5BsvdqA3N0Z+cELeyMnwbkvwXE8HoF6U+WT+DD8oT4
	 HyYmonF2/lSplU+2ysg/Z//GkF0FFL+T7LIIkIy9xhW+G77dVTwBIoUNwXmTbCXnfTiQ3
	 99ij6BPdZ/NkUhE7tODBKvV5kETHWkAqAYdslBXESOXOW0vqeIrxMIzjMteCfQLOpbSBA
	 3Hrt/ojP4XBRP6m1q6WJQ7LR8u/dQ/p220bsaya8FayjEsVVILJeEpuHXyDkwXexHdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J53wUNoE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E86606A321;
	Tue, 15 Dec 2026 02:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J53wUNoE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797302379;
	b=Jve6mBFV7kGc7ynDLUumxsqpH1cwnIuK7qrJWOfGDbRpmushgzKraa3g68kpizdzW9fM
	 BrTJRumfaNB3jlt+oPnSPVsqiOWbdYgYZg69ZLgK/1VWif8/rGmf3J2bXFme5AH0LRAwO
	 U+e4UFrmZxsMGRyOlLgSmu7PH1jdAjoxF00Q2GE1h9ts5L+TtbDL7rOyrThpMbIJqrGqh
	 Bpodflid7Vs0FRuj6WNNo17IzPqgBMqHwFU8C46uA1+HBrJMYhlbopJgqhmtRcIYMdrXi
	 Os7lWbPtfaNE/DO+S9wTE9QtnNXFm1Nlg3/wF9ihQOYU06eDQQDA9nK4aoBrD1lSPsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797302379;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=MLDiyyOcmvQ55Ncj172jlxTy8gxu4wCo2bIfoIQRaLI=;
	b=uW8Kr0JQOP/Ddf7G1gjsVd8xFEBYPkPenPd1w+i5wW34iyUi87Fn9p4yLs8WJsdInMEK
	 i8cYwnQY0q1Zeiys7DzVSaF9y0HoEpL5UqlIqJci97Ng5BvQjyyR3l54oZr0qu2B3bt7R
	 3ZEZlLQvd3mOqO/xLVvr1G38P+n84l9LNbD1ljoRILhErgpkIGiZr1zNEuxEGE10H6DCT
	 8vlsrfMYubggVGXzsYaKssm6MQn/sRpefJehGocKSOvna8L4i/a2oWjlScWWUFZpwj6aw
	 JrIL0Xr8nbfQZecJ2hSwK+Y5GRGDnH6iR8j17gSZ7QB8LyL/ZmZX1PRGOsI/ndcK9hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 973E41F00936;
	Tue, 15 Dec 2026 02:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302379;
	bh=MLDiyyOcmvQ55Ncj172jlxTy8gxu4wCo2bIfoIQRaLI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=J53wUNoEI2ox8gv0h4fD5ziIVsw64WOoSGvmidhlxGd+mVyl+QR68LTd9d92Oc3pv
	 CXRPgI7hCKksHkK81PxsriakUKHPlHOpcjv+phN9HUV1r0OXm/2C0nJYv3Hs61fEvg
	 Wb6ihFsRzMjxpgFbBmgv+vh7MJ4qZHbCLTeBoVDsU8Cx0ggqNovxg3l8SIogf7GSQN
	 lUkzU/gaUeyu9ez7u+XBdJlJ7nC/mWPa3hdxTFzme+Owb6tc3sGm3Ku65sxH0y7aYj
	 IsIQcqQtyKedG89hippeaBSB/pWpxApaBMexoH0YvauFQcAr1v+ebeUlb8R2FQqQ4v
	 sIe1QEaKXrL+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EC2B553F2A;
	Tue, 15 Dec 2026 02:39:37 +0000 (UTC)
From: Miqi Zhang via B4 Relay <devnull+tsubakui39.gmail.com@kernel.org>
Subject: [PATCH v3 0/4] platform/x86: Support platform profiles on TIMI
 A29R (TM2127)
Date: Tue, 15 Dec 2026 10:37:49 +0800
Message-Id: <20261215-huaqin-hqwi-tm2127-v3-0-f24c0525c877@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBQFf4V0bU0fgMWV/2FclN5KrxGQFlBD+
 HcLblgYl5OcMzORYD3aQI7JRLwdMWDbRJC7hBinm8pShMhEMJFzwSV1g+6woa57Iu1rwcWBZml
 hWAZWGW1JPD68veJrlZ4vXw5DebOmX0zLwmHoW/9eqyNfdn8DI6eM8lLyDBRACuWpqjXe96aty
 RIYxVaR/lSIqMjSMgdQhVaSbRXzPH8APwZauQkBAAA=
X-Change-ID: 20261213-huaqin-hqwi-tm2127-549c05de8cae
To: Mingyou Chen <qby140326@gmail.com>, 
 Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>, Armin Wolf <W_Armin@gmx.de>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
 Miqi Zhang <tsubakui39@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797302377; l=2880;
 i=tsubakui39@gmail.com; s=20261212; h=from:subject:message-id;
 bh=Y8IGWb49mouo1wFjbImBndyP3tWNO+DUTKv5vU7WyB4=;
 b=znz8dUhP1xbpA4YlD8ra6Bu3i5RVbEfV7I2rzVFUMST4voltZ//fHoMUaf7gZiN77j2wMlh4V
 iUj0KDgdo+TDWdnMc4oyrRhju95dHIzAwDCuRjPl7E2mrGogJw2URAq
X-Developer-Key: i=tsubakui39@gmail.com; a=ed25519;
 pk=7zM5m4NvzHr0rwn6qxLwkStlbQSHVjPH3QS34kFPSQ4=
X-Endpoint-Received: by B4 Relay for tsubakui39@gmail.com/20261212 with
 auth_id=1857
X-Original-From: Miqi Zhang <tsubakui39@gmail.com>
Reply-To: tsubakui39@gmail.com

On the TIMI A29R (board TM2127, BIOS RMATG5B2P0606), bitland-mifs-wmi
registers a broken platform_profile provider and non-working hwmon
sensors because the firmware echoes unsupported MIFS GET queries back
unchanged. Profile switching is handled instead by the Huaqin HQWI WMI
interface (method 9) and EC method FUNR(0x16), while Fn+K notifications
still come through the shared MIFS event device.

This series skips echoed profile and hwmon queries in bitland-mifs-wmi,
exports its event notifier chain, and adds a huaqin-hqwi-wmi driver for
the platform profile interface.

Tested on this laptop on both AC and battery, including profile reads
and writes, Fn+K notifications, Fn+Esc hotkeys, and s2idle
suspend/resume (the EC keeps the selected profile across suspend, so no
PM callbacks are needed).

Parts of the initial analysis and drafting were done with AI tools;
everything was reviewed and tested on hardware.

---
Changes in v3:
- Split the length check and memcmp() in bitland_mifs_query_echoed()
  (Ilpo Järvinen).
- Add an IS_REACHABLE(CONFIG_BITLAND_MIFS_WMI) stub for
  devm_bitland_mifs_register_notifier() in bitland-mifs-wmi.h
  (Mingyou Chen).
- Move the hqwi_get_mode() call out of the declaration in
  hqwi_profile_get() (Ilpo Järvinen).
- Store dev_get_drvdata() in a local variable in hqwi_profile_get() and
  hqwi_profile_set() (Ilpo Järvinen).
- Link to v2: https://patch.msgid.link/20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com

Changes in v2:
- Use real name for author, MAINTAINERS, and Signed-off-by tags.
- Drop the separate mifs-wmi-events module and export
  devm_bitland_mifs_register_notifier() directly from bitland-mifs-wmi
  instead, as suggested by Mingyou Chen.
- Add Mingyou Chen's Reviewed-by tags to patches 1 and 2.
- Link to v1: https://patch.msgid.link/20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com

---
Miqi Zhang (4):
      platform/x86: bitland-mifs-wmi: Skip platform profile on echoed GET
      platform/x86: bitland-mifs-wmi: Skip echoed hwmon queries
      platform/x86: bitland-mifs-wmi: Export notifier registration
      platform/x86: Add Huaqin HQWI platform profile driver

 Documentation/wmi/devices/huaqin-hqwi-wmi.rst |  76 ++++++++++
 MAINTAINERS                                   |   9 +-
 drivers/platform/x86/Kconfig                  |  14 ++
 drivers/platform/x86/Makefile                 |   1 +
 drivers/platform/x86/bitland-mifs-wmi.c       | 184 +++++++++++++++-------
 drivers/platform/x86/bitland-mifs-wmi.h       |  33 ++++
 drivers/platform/x86/huaqin-hqwi-wmi.c        | 211 ++++++++++++++++++++++++++
 7 files changed, 474 insertions(+), 54 deletions(-)
---
base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
change-id: 20261213-huaqin-hqwi-tm2127-549c05de8cae

Best regards,
--  
Miqi Zhang <tsubakui39@gmail.com>


