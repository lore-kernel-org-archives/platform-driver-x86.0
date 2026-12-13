Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797183128;
	b=bE/7WwRTVVWXrFTuYlCQXU+JU6V6Rn4O2CGDltyWiJs6eHrWvGrPkcZU3r0F9UNZtCbB
	 B8aX7jjSuLHCK+X6EMi7weiYRVOXtgmMBn1q105qrIXjobSSnxJCSXvcRZQyOH1XI4Zzl
	 UaotUzAASmsPMT0S5P8riUwLRvT59PtQiJz8IC0ewdtPyO3ozH2wz48W3aPe1ebRp4iQO
	 iSneJkgdnVvLqM6H26gTKe0O4ZoIfqpF/NM2CPT9e8kAWHh1UaW9SSPitxWIkuzQDGu9m
	 IxfkkJyf414r4ePfxQvzR1GMtR6HJsH7/13ETgc9ATFczua8hvlWE0IYMBR0551xxTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183128;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=yWTF4wA3OFYTByRCS+iBomtYgmIj/J3o9evZPosYc7s=;
	b=ivJscNfyIkYNncfauNGN57GiruEM/zeECRHZvDQbS3uk1WtNaG91QlU4QplQEV4LwP4i
	 bxLLIbZEoyqJDc4RNxqlOSiBG9AwGBGaRvKSHzG/kLW3ZGDTuTDeVp97s2Q1Nvcxi4r5x
	 Qkqu16Xuq1AnHv6DOy69jDb7hlaU/5gmBEZIhgyEQ1AOguND/yUPkhBI8YBvD8V3i1Xmn
	 ieDLzWwYIshe4JNsNy1sgsWg1PhdiP93GrgA4RIqp5r0qVo6/7xEGzfftcnow2/e0O1/3
	 Bh9IpWQ72GwqvtjNC/pjuR78i3FVLXT3orf/jddN9Jl88rOK79vfzqO1jrBpm8rfhLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZcLmIFm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D2C606A31D;
	Sun, 13 Dec 2026 17:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZcLmIFm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797183127;
	b=wyi/+qOWtfkGTQ5sr15ftlfQEc/m8dVGjvIInLqd+nfJn0BSnaaB9L64amjfBr+YemHn
	 7gKgKhgKQsKhKdF1nmHrgkGYTNEdOV6NsL3JcOsS4R+qwXXCcZw0/ROJMA4h5JaZIsjl7
	 ksKu3tUlHEvUC5ENRJWtEZ6ikkls6aXtBRPlLBbR+a2gVzaCSIkM9Auh5xDJl/Lr2+NyG
	 tntVYskT879e3O1KVBwBBjvAdCZBMOFqHXNzpFAw5F/WhFSr01uTdxY8CpdZZQDzk/E33
	 XsYCQ+fo2W9U0dVuHy1fUDkyOZZ7POwJpD2KasgqwA4okru32GSNhTvcn1BRBTV4Oyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797183127;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=yWTF4wA3OFYTByRCS+iBomtYgmIj/J3o9evZPosYc7s=;
	b=YVdgmv5a5thkhExPborQXxniYB9h3ORVhrv69maJ3dBEE9YjpB0W03KFXWwEvksHwtBl
	 i3KMo6GtcRm6z15Cp9WFTEFU/ycYVKfnvsxZ8CSyIfql8tixIxT1C1dYSlJqqrJSP2C9l
	 r0znHN/+E/SalDM898bzhb4/WuJG0XCVY92nIn68BFeojjRz76c5LNQG093tZYqzEsUSG
	 iAZfyXZLWOhfNI7fEx4nKxm4AfE00Obb6yUIb81mnZRU/Zg4IkIY8b25j9SWAMB4QLcB/
	 7yCOdKHTrOcYoDvQ2es0w0Z0cJ9GX0zX4+oES8uFvlUfHfKLOLVQplTpYvlXB2IGXSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 05D7D1F00936;
	Sun, 13 Dec 2026 17:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183127;
	bh=yWTF4wA3OFYTByRCS+iBomtYgmIj/J3o9evZPosYc7s=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FZcLmIFmRGagMRvvAAsagx2yy0H4T0FmghlHXQSYGSbRNr1om8vyvqA6AYOJvmA0+
	 y8kmCKWU8MYIy7HGycg9VplYHZcOUiRVSNHqKMBikl6Jf7A1OrlDN79j9W1YozZPI9
	 iDS6ZgrH4a7iYwAeh8N6Hxm/62fRdPt3uh1jdyzvyrKxNqTnHOHZwxz0Or0FXRmD4u
	 YySVNRfZ9aFjWzIJFkiNbKY5303mLwaTnJ/maKcw0CH3ZsdJit53Q2qQtGaIBGK442
	 4jpBTQ9d1rMP1+5WyitJmN8pLs26ABGEt72iHeUW9bcVEV7S41syZwq7PxfNsUgACq
	 YHu2QUL/uffYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 77785535EF;
	Sun, 13 Dec 2026 17:32:06 +0000 (UTC)
From: Miqi Zhang via B4 Relay <devnull+tsubakui39.gmail.com@kernel.org>
Subject: [PATCH v2 0/4] platform/x86: Support platform profiles on TIMI
 A29R (TM2127)
Date: Mon, 14 Dec 2026 01:31:54 +0800
Message-Id: <20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0Jm7RimgKIr72FYlHakYwSkBdQQ7
 i7g3uVL3n9/gsBeOMA5msDzKEHaZgG1i8A43VSMYhcGFasDKUrQDbqTBl33EuxrReqIWXoycWY
 5N5phGT493+S9Ra/Fj8NQ3tn0a2k1nIS+9Z/tdaTV+3swEsZIZUKZza1NbXmpai2PvWlrKOZ5/
 gIdg0X5xgAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797183126; l=2323;
 i=tsubakui39@gmail.com; s=20261212; h=from:subject:message-id;
 bh=M3PaLoCPZ56+LO7RaF3pl8I1FjMtQA0jVg0/h4SKfoM=;
 b=tO/rzvK3DdABIpUJcS4dH25BS9t9K2w+ikNbpvcFAoRfOs93lqWOWKgn3+go1qFSQNV9bgy3Q
 h/thsDzJprLBnOc0/IyTUAWwuxD3gwfmjynzYjFfvMadRzVJeu7R7Pj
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
 drivers/platform/x86/bitland-mifs-wmi.c       | 181 +++++++++++++++-------
 drivers/platform/x86/bitland-mifs-wmi.h       |  24 +++
 drivers/platform/x86/huaqin-hqwi-wmi.c        | 208 ++++++++++++++++++++++++++
 7 files changed, 459 insertions(+), 54 deletions(-)
---
base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
change-id: 20261213-huaqin-hqwi-tm2127-549c05de8cae

Best regards,
--  
Miqi Zhang <tsubakui39@gmail.com>


