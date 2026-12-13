Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797161466;
	b=xNHU8EFFWXU3dF/oV3G2IRaEKCncmuq92Qbe373VK757iF++3BMEjPb09m1JcoyaoryV
	 MzROvfgrNbH2vd40A+vnsfnoxDDVnOdOHSycj38eCLWSXwuXa/V3WNauju4sdF1ZmR8Fr
	 MSZYPudUzlCX94t7xSl+iQThuotPC1PsN2c2zrIZadswlfvR+yC4Kuu7/ZHyYNXQXUBT8
	 CeNsfEH9lqN6BfeaEBKrAeSlJbs+S23dx9u5Bt5dEGDdOfm0M3Av6cI+SiEmuwe0lPRfp
	 Xkw7ZVtnsZvFuPz68a9SaaZma4ABLNVgZBUQ8SAacV8ACsVAGPkTqhf3XTX6qLhhOgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161466;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=pu644Tjhm37nYgyRUXdm6kVOi5BItBQ6Uk2meHFBrKo=;
	b=WkzktxRpzCQhLetefda0fxWXVaUF5Zp1c61cyXHwZynDkbiVF4h2B49zE+eTP0VC3HlZ
	 9DG22K108t9EP0LDPdEScwYMJ02K1oeEOC8tlHON+W/uXXXnYqqRMRiYCdEPgB7msVdcy
	 3n74qLsTWsSHw8L/uphdRErixahthD+eyuM7k1vFbdF6B+cYSakr0mLln5kX4c5FzMfS5
	 kcpKZx8PhwQGA62BKBq5Y8rFCvzLrrpFjlj4y1J+Bhe8jcLx/6wz9r5n1DVj2pG95Jx2I
	 nSXygcw4Rh43tbDNqkfbDLJyk0vx39KyUibzx9YEt7Ig635b53Zm+XzG6xeRSIdKYgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUlQpkge;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AF8606A31D;
	Sun, 13 Dec 2026 11:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUlQpkge
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797161465;
	b=3uhi6HVJqAoREb+NLOHvq3JdBxuqzDj2HZOxglK2LyfE4CnGp01jXTc78Pg8hyNSvcMv
	 BuCb/BgAH/DQkkzZqgTgMDMT2B4sPcYkBhwCvXctRezrd14HnhhSXeZ3uWg4FG9PgMw6k
	 S1GaC47npfqZ6JSk73Pe7zICAmA9EkQNKpol4d3qHJ5rkxNd3w7f0TClUXDhRvRV5wWcY
	 nRb6zZzUydv7U+kMc3DxR0uZFQ4Z054I55cuQ+KiqbLTf35vbam18uZwP2HOcCBUJCcby
	 0vQ4h0y5oadRp5bud8MHSFMx8sPr6wjRXIUfiHctgyQTz8y5RPe44QiKQZoUYTn8RDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797161465;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pu644Tjhm37nYgyRUXdm6kVOi5BItBQ6Uk2meHFBrKo=;
	b=oG/9H4qqL4OMw95U2XIugZ1b8KILvYNjQVawGR9h8Bo0Lhc0b02s0cxGjUJe+6F6WOQA
	 ql3MVQ3/jTC+xVHsfkMopc8krir1cIVbPdbZswislZahx4rhNyq2P8jpjphjP40Y5Y52d
	 6JxhuuSQAAGgzEbYtK/0d9IrF2RCXUpwLm8uvZzt3KxnFDo3QI355CLzILbfmP0vkFiKW
	 QpBfeugzm7paQOiAStHLQGEOhgfZK7K/umFN6D9liwecuBokUCEAJd/IcMTcR0MM1LqTm
	 F5tIeYXsyMsHKYqLBKVnSxl5Emrbfx2g41zkL5dqKEwNNZFLB0D37o71sb/thIRwCgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 54F811F01562;
	Sun, 13 Dec 2026 11:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161465;
	bh=pu644Tjhm37nYgyRUXdm6kVOi5BItBQ6Uk2meHFBrKo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LUlQpkgey1LnhOSzpExinmS2+dtXtSQLp7RGBwaz5AQD/y0pZd+J4FpuPthxEbokk
	 x5j9MT2bp9/P12gyMGhTdJ98YqFFWSr7eJHk4l1wrqe4urP7BwnB+Q3Yma6HfPw67r
	 17ue9iqMrru8Tkk1uvHRZTAck0eSzna7jJhSFhnzO+a6ph2ceyUpwo33Js3djt+CfU
	 hSA/gNS6EXt0frhjnUxK+NU1AmBs5/ugAxriEh58jhfJdfb+7ywKqqbP7ti5AhVrRh
	 UzNmOkgGs3fGqss/F6aXwoMuOfL5BQ7HhwMFYZuRR0Aa450Jg+iXkEeYjfruUkhm6c
	 SB2pNpv21+VxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A89765345E;
	Sun, 13 Dec 2026 11:31:04 +0000 (UTC)
From: tsubaki39 via B4 Relay <devnull+tsubakui39.gmail.com@kernel.org>
Subject: [PATCH 0/4] platform/x86: Support platform profiles on TIMI A29R
 (TM2127)
Date: Sun, 13 Dec 2026 19:30:36 +0800
Message-Id: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTMJHQSRqxgXtQx0TCjQ8pcQ7
 m6V5bd474DAXjhAnRzgeZUgg4tQaQLGatcxShMNlFGpSOVoFz2JQzttgnNPiu5Y3B4mKxqujGa
 I4ei5lf0/fb4uh+X9YTP/TnCeXwQ2mW92AAAA
X-Change-ID: 20261213-huaqin-hqwi-tm2127-549c05de8cae
To: Mingyou Chen <qby140326@gmail.com>, 
 Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, tsubaki39 <tsubakui39@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797161464; l=2154;
 i=tsubakui39@gmail.com; s=20261212; h=from:subject:message-id;
 bh=796YkXGQXQjirhPDmL7gAHFDYy+PCmhboWjyUFml2N4=;
 b=mhv4kvxYfzPZhJZPRiuOy1/VAh+c2gd25US5vIljj6y/HmSfli18j2QdtkqZoRuXiSkNn5/7u
 JgIFpilbEDcAvRLY8/xFP8RxGeHnd+aMYfqc3UTdihWkpIVuMx9JirQ
X-Developer-Key: i=tsubakui39@gmail.com; a=ed25519;
 pk=7zM5m4NvzHr0rwn6qxLwkStlbQSHVjPH3QS34kFPSQ4=
X-Endpoint-Received: by B4 Relay for tsubakui39@gmail.com/20261212 with
 auth_id=1857
X-Original-From: tsubaki39 <tsubakui39@gmail.com>
Reply-To: tsubakui39@gmail.com

On the TIMI A29R (board TM2127, BIOS RMATG5B2P0606), bitland-mifs-wmi
registers a broken platform_profile provider and non-working hwmon
sensors because the firmware echoes unsupported MIFS GET queries back
unchanged. Profile switching is handled instead by the Huaqin HQWI WMI
interface (method 9) and EC method FUNR(0x16), while Fn+K notifications
still come through the shared MIFS event device.

This series skips echoed profile and hwmon queries in bitland-mifs-wmi,
splits the shared MIFS event handler out into mifs-wmi-events, and adds
a huaqin-hqwi-wmi driver for the platform profile interface.

Tested on this laptop on both AC and battery, including profile reads
and writes, Fn+K notifications, Fn+Esc hotkeys, unloading
bitland-mifs-wmi independently, and s2idle suspend/resume (the EC keeps
the selected profile across suspend, so no PM callbacks are needed).

Parts of the initial analysis and drafting were done with AI tools;
everything was reviewed and tested on hardware.

Signed-off-by: tsubaki39 <tsubakui39@gmail.com>
---
tsubaki39 (4):
      platform/x86: bitland-mifs-wmi: Skip platform profile on echoed GET
      platform/x86: bitland-mifs-wmi: Skip echoed hwmon queries
      platform/x86: bitland-mifs-wmi: Split out MIFS WMI events driver
      platform/x86: Add Huaqin HQWI platform profile driver

 Documentation/wmi/devices/bitland-mifs-wmi.rst |   7 +-
 Documentation/wmi/devices/huaqin-hqwi-wmi.rst  |  76 +++++
 MAINTAINERS                                    |   8 +
 drivers/platform/x86/Kconfig                   |  23 +-
 drivers/platform/x86/Makefile                  |   2 +
 drivers/platform/x86/bitland-mifs-wmi.c        | 424 +++++++------------------
 drivers/platform/x86/huaqin-hqwi-wmi.c         | 208 ++++++++++++
 drivers/platform/x86/mifs-wmi-events.c         | 303 ++++++++++++++++++
 drivers/platform/x86/mifs-wmi-events.h         |  24 ++
 9 files changed, 766 insertions(+), 309 deletions(-)
---
base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
change-id: 20261213-huaqin-hqwi-tm2127-549c05de8cae

Best regards,
--  
tsubaki39 <tsubakui39@gmail.com>


