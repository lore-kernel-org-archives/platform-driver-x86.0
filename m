Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556646;
	b=B10+5nkXCJRqlLtMqTJEeKB7xYxOaHKRJw41cdKXC602gelsUWn4Wc6lQ1zbyKxAxSGv
	 0nVi6tJuhX69OhIAz/U/p1SjNqIShJRPlDh/k4/Wqgo9hKtk+CuvBbHsANHIC9Ja+ipyS
	 3826RRvTByV2rH4I17YkPkN2279Qth+vpsYBoPxlR7ceoc6ON86mm+lmPkkUsPDzvEH5v
	 delY0D6dG6Pa57LLLCcpsnP4KHQMc28Un/MqOg1h4+bQhI20XLPuWDT/c36Zjp+zVyKIY
	 k3v1kxEVlAY76WlA6VBwE0+x7uaiU1jFGrPrgZPvw6B7uHGIQBR5F8Nqy9eCcr0eEBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556646;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=k0v2Yvs2BJa/fNq9xG0Pygn7UANBEQo7aK0AQD0FSiA=;
	b=SPuCfnGk3Whl2J3G6Enb3cuUTdul9U437JS+HKOvKzKTH9dYFssy2yntFvUiGCCzed6e
	 bV7tuBIa7KAJBxIZnHlq05cJPs3QpCDFjfU48DJtJpqrMPiJcmwa0UpeaZ+iuX6XkOl4L
	 6wcGglKaNoEB+fQTEQJC/jn3//y2B434KbNgovUk4kIPmmMjMab6oEweVLqgRvzEDEyu7
	 5bDrxA/Z+KBinF+t7LTcB00M1RuMVD7Zvy54DVkfXfwhS9prOj2ME938SUnFY1SDMT6Q9
	 Tt3eyRyiyaKO9PAIwzaU50UpZV2Ds3rUnxYv8vcL+9of+dWWEydBCXs1J1ysTKikRYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="l/gyMKDa";
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AABE606A335
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 15:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AABE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=l/gyMKDa
DKIM2-Signature:  i=1; m=1; t=1798556643;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:loc/rHoKQNQ6juReehVd4n45klhV
   aJk01egggu0LKkVi8LMcKliqjCdq/wkt/CZcJjQiTm+Ci5psmAHVheWGkjtQuMhs+WZln+tiULR
   O1oGzUVvPMD3rY6sTUgzFLXVrRc5A+2E7iHSTQROixbQ5Deb4zn1SKQ2AdR32fglFh1TPeoXnRr
   sLpVmiYo6KKZ4xKr+9rX8URjvGWErujQwM2pAtqqkt5uChjf+PAyI21BtSTiV/YHbP5pXzqkOEE
   ZXD2MZsNHdz9DM0r6+hb6AHYaocv71EG8DdBhyGZxPgr3IdTsOJiZowaUcsb1OP3Fex7IrTHs4M
   F6IALHBfwdBLDA==;
Message-Instance:  m=1;
 h=sha256:
   PXOvtq1AQWobtzWxJ5fi4wuMPpHGXmQtH1X1KZJmtfU=:
   vlVLs9bdLABgBlhzIv7H0bHr4U9oikvxvhP1uV0nkcA=,
  sha512:
   Sn66AYoJm6awE2SgkpJ2m4vCnhBQSacGAVF34/w0v/Tzhg6vKAIuNSM8kWDeqG8YV1fq9BcVlPn4bhIe+7Fy1A==:
   8ls7HOwxRdMmUulDRA+FCcdToubKZb4AlPuUvvJud1lH3wt0uurb5ZR2k9wUMDgoYbU+j2cS2Y44GthAS5QjGQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798556622; x=1799161422; i=w_armin@gmx.de;
	bh=k0v2Yvs2BJa/fNq9xG0Pygn7UANBEQo7aK0AQD0FSiA=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=l/gyMKDabopCypy0M/3rbwsnILRz9/IGdJ64r/APBmv1put68Xl1f0iSe3pGkxha
	 h+1RUQisX9f67bR1b/waDShCGZWEom/BmzQP8z8NvSzJGoL5YNeCiLFamjc9dpdTg
	 w+NDL2CHKN0v+KbHFp3O4GCZsrmPbNni9JChoD0WuyuFeDthB0dQfXWPwRVc+6XjU
	 /rLDPRhGK+BJ5OhgoQwXkJYSYqvMk/0lavPccTa2NHD4UleUeEKpWQD9Ltmc0G3Db
	 o1+RSb0fkMYeFfDQNTO6q84Htp7Mm/fC5OOQBIFsUMTjgtlw3XO/Wui1ZPv3g7B3Q
	 OWWsZ218LZu44lMY/g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MxDkw-1yWxR01IAi-017BPj; Tue, 29
 Dec 2026 16:03:42 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: james@equiv.tech,
	sebastian.englbrecht@kabelmail.de
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	hansg@kernel.org
Subject: [RFC PATCH v3 0/2] Support autoloading for hp-wmi-sensors
Date: Tue, 29 Dec 2026 16:02:15 +0100
Message-ID: <20261229150337.21311-1-W_Armin@gmx.de>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:LmMWJva5hn4ZbYkfwEi+U4K8dayC4mQ3VePZXbcKsYg2/q/5Oif
 dNnBm1E5+4CYhiuRfJz+3S+KCkaB/U2ULPZO5QtzVB6EXmVcmwSt383+zYBF+ILavBO/N0D
 CsVP50Chf3dYB+jl7Gk+Lsvt/aHg4KXTBtmKJ68JSvJYni7vx9Ktv/xrtiHRT1GTg9Mohrc
 S5UFfxD+AB38dwxZkJbPg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:XcS0ORW6VL8=;34A6ecfrrKZGUDSWF+8UJsaOQm6
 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

hp-wmi-sensors currently cannot be loaded automatically on supported
machines due to the fact that it might conflict with hp-wmi. This
patch series fixes the underlying conflict.

Compile-tested only, i still want to verify that this actually works
on real hardware before sending it as a official patch series.

Changes since v3:
- fix issues found by Sashiko

Changes since v2:
- fix issues found by Sashiko

Armin Wolf (2):
  platform/x86: hp-wmi: Rework event handling
  hwmon: (hp-wmi-sensors) Enable support for autoloading

 Documentation/hwmon/hp-wmi-sensors.rst     |   4 -
 MAINTAINERS                                |   7 ++
 drivers/hwmon/Kconfig                      |   1 +
 drivers/hwmon/hp-wmi-sensors.c             |  67 ++++--------
 drivers/platform/Kconfig                   |   2 +
 drivers/platform/Makefile                  |   1 +
 drivers/platform/hp/Kconfig                |  14 +++
 drivers/platform/hp/Makefile               |   7 ++
 drivers/platform/hp/hp-wmi-event.c         | 116 +++++++++++++++++++++
 drivers/platform/x86/hp/Kconfig            |   1 +
 drivers/platform/x86/hp/hp-wmi.c           |  49 +++++----
 include/linux/platform_data/hp-wmi-event.h |  23 ++++
 12 files changed, 219 insertions(+), 73 deletions(-)
 create mode 100644 drivers/platform/hp/Kconfig
 create mode 100644 drivers/platform/hp/Makefile
 create mode 100644 drivers/platform/hp/hp-wmi-event.c
 create mode 100644 include/linux/platform_data/hp-wmi-event.h

=2D-=20
2.98.0

