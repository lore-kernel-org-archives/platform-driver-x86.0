Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491287;
	b=IWYD3Cos6XH+epfG0H3ZMEKD9fed4ZFbMkqu6ACmClfcV8cMc+76xykp+K8V1Eo5l34B
	 P31mZWD2mCPuaJ5VJaLqNbTp1LuMb8xWp3rh9icJ4oeNfm++rkWWeoDLEx3DGt0BZH8XD
	 rbXn5j76JT3QeiIp9uzBFLsxRQEbuZ+OocJhtSfsFfCGvYmZWCY1BO7DTcM1CwzPb/+jx
	 3s89J7E+Xn+jXHJ0vj04hE6fhQBtsoY2WeEQ8FfGnQ2TG1XzYpHRsAYEyT0XbMFHQXaWp
	 O8D/NXMUJmfr8Z01PrxxvHOvMkv9XcXeMgOiop4r04DSft5b6CTzeWLqQAJ2Hqryq8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491287;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=hKgm48Ag97/xa6eehR4+mlew+A8AGtWYLNpo61yMwT8=;
	b=uoT6a6/X6vwzHaG4kx5CK/Y8oDcm3av8Q3cCgSyClqBVIEX09cYhv2EeX29asfYJ7f+R
	 qzf/gotTu+XnJZNLMgmMyuyFgeyK9VJRg/69vnJsudkRbRKiqWIe0nAKuOmekkPvH0iYx
	 PLqqwMKnhJeC4YsDzXGH9j5OLbqraAPP7GAjVc4CEeMzesyQJQEkv3YJ6QpRmbdpPi/rQ
	 AVDi/uFWRldwwKBGGaJHJ1Ec71LnfInwJbWDXzqJGqo0p/kNWk/OLRxx7LxjopIX3snn8
	 xbdiee+kT3Vf5gLdRr4DRruN9TmziArJDDz+AQZ1tNTZcl+4o+esmA3t6wqBtVWVSuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=KLucOu9b;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D759606A683
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 20:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D759606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=KLucOu9b
DKIM2-Signature:  i=1; m=1; t=1798491284;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:oVjROJIdl0zGEoJEIZsuKrdr6VPp
   N6SD2xt2WhKLb0UbExsIXOw1Vu6mbMEDgTeVzYKKa3ch9KnEJT7aqm5kn6cdrfbHrSDspuU6OAK
   ffQlTtc6IYHljXlvp68cCqRDMw110p4vutyvacSjMQW5O1n9TvbYMkefgNxwVQhbniY9yhxOxeT
   CG78qf7s4rSpaFjPqyx19epDsy07c9XyvoyUkaSYeUpNqC4C7ORkcBuOnrKn77cuo+0YTgWWjC9
   tyy//xmwPKo1m4qXQkE5kz+l56WH99W0697YKOaT8qSSridKbR2JxaYe0JVzJHzBocJVzZYZc3j
   FurGokF4g+na9w==;
Message-Instance:  m=1;
 h=sha256:
   bYD2ikj9MECMJhFV6yvCYeI/4URZ29ilM441ow7YWfM=:
   Dm5mE74hl5Vu/40Kgvh204klOnnj5eWEc2S4mLFJT98=,
  sha512:
   XLEcQUh5UUsMh9tBeO3m172q76fDeeDDHRHk527aweMqoc+Ac0kcK4mthTvfuHP2coAooERSzCJp0hoauiTr/Q==:
   ln023tLdDbhXwjmUt1GNuR53bYIpiHUSdijzgHasGbKRD7BwYUh+1mZDErbKnJVnZcVt85MPMgbPVOHKSNmqbg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798491263; x=1799096063; i=w_armin@gmx.de;
	bh=hKgm48Ag97/xa6eehR4+mlew+A8AGtWYLNpo61yMwT8=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=KLucOu9b7jEdpTOnk+mfM9RIGoipLC2phlYOL4CIp7ZXeqi7D5uOp77r7o7x3TD9
	 F3TjNmFuza6yz7SyFlE0FauPHwQubaBNn+mU49Liy0LSmX8a7cj0ne0R8q0rDfCDz
	 o0foDtCSYODpOUq5HT4y0Zrqa8NRfioIPh+4LtSGj7NTkr7ooZQJT8oSYp1JkkwnU
	 ok7GQd38shPrKZpl3BjVJK5kPbYgmEcN6SO81A8i0j7HHwgaMZDuObIAL2LwJYI2q
	 VD7HWOUY7f4noMe16cBklq1FCzUsUZbDIYWrR592MOeZed7FsoopPG6C2BFN8lVMV
	 fi5+37iRLw8VzzQvVQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mwfai-1yW8Wa3Jhy-00vUc3; Mon, 28
 Dec 2026 21:54:22 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: james@equiv.tech,
	sebastian.englbrecht@kabelmail.de
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	hansg@kernel.org
Subject: [RFC PATCH 0/2] Support autoloading for hp-wmi-sensors
Date: Mon, 28 Dec 2026 21:52:13 +0100
Message-ID: <20261228205418.10433-1-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:8PTetKmQPYcicnviV/z7f1UX4vmpnByBw8Pg5h8eNEKl7i783o7
 hTMVkJe6MxV8ByIbiqCAN2AmD5y0bshKtSy9wUFJ3f290Yygd+ZNG8Q4ShiHxfjx93xj6iy
 2C1z6khCHhIm3QuhxQL3aJy62T4gi507YqcxFL3CMUQS4G7fbGDe/IYvsYsJS24/5hcbvrD
 R/bZfB0s/bWNiSrfm1IXQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:X9Czhe/LE+c=;kNhJHfJlZUitpIeM7uPqI6IVwe7
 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

hp-wmi-sensors currently cannot be loaded automatically on supported
machines due to the fact that it might conflict with hp-wmi. This
patch series fixes the underlying conflict.

Compile-tested only, i still want to verify that this actually works
on real hardware before sending it as a v1.

Armin Wolf (2):
  platform/x86: hp-wmi: Rework event handling
  hwmon: (hp-wmi-sensors) Enable support for autoloading

 MAINTAINERS                                |  7 +++
 drivers/hwmon/Kconfig                      |  1 +
 drivers/hwmon/hp-wmi-sensors.c             | 68 ++++++--------------
 drivers/platform/x86/hp/Kconfig            | 11 ++++
 drivers/platform/x86/hp/Makefile           |  1 +
 drivers/platform/x86/hp/hp-wmi-event.c     | 72 ++++++++++++++++++++++
 drivers/platform/x86/hp/hp-wmi.c           | 39 ++++++------
 include/linux/platform_data/hp-wmi-event.h | 20 ++++++
 8 files changed, 150 insertions(+), 69 deletions(-)
 create mode 100644 drivers/platform/x86/hp/hp-wmi-event.c
 create mode 100644 include/linux/platform_data/hp-wmi-event.h

=2D-=20
2.98.0

