Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513114;
	b=PHYVTsQtaQLqcIvMA9FlApDCPX5QbqnMcIhMTZECfE5olP/E1T+ZRKb3lsOahbGu/kkq
	 1KhYZklesOMnxGSyhLCL4cOAxildxE3zswl2LWQwksm8sD57PeghZu7J4lhWjbMHM4+7z
	 8x/S+0uGrfC/LUKZIdJxrEIlXEHMfod+hChV2++8Fzk06yi/SpTiuwAIobDtMOF4/ClMZ
	 mosdtgOy7IT8eNVZBGCO7bEJQR9sQ68uje8FZCx7Ir5DVJ3odFX0Vy0MyLMhnrbBfmZHQ
	 J+gEV4xQgghvVsum0B6GaNPUkJuWMNBi6TiIoLyRAwDtu3CYFxKHlvf85Glj1cddgfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513114;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=gzepqU8V2rOxeBw5M/9nGm9t+9fkvDZ4evcW84Ojts4=;
	b=WCkv/T7AT773feW7XXyGpgT0VwLB1Z1yEFjzQl+tCDyArqrpaHYqCaV33GBuY3hF5y53
	 F98F00N85jpYBOfbGPVqomJLXpK9//PkAdR1rG+OyP8ecm8JGiuWVTTxv5mvKiowVOc5s
	 PijJuB+u9JtHpaQ5MW3xkuaLvG2tu700rjeYT76SZpSRwSyqVSR5JwYWionayUkJLF/hb
	 FgLDrdlOykJAQYbgHhSbfQp5TbxheQfJ1ocar1y+vKEBOY3uG5MWQlI5TWZuOJLCFT1af
	 QN2ijP0AfQfByhkmoQC1+3eDA5cEwhY8gy9GI1AYLh4oJ4jKcNF4pd++zuTC3qX43ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="Gp+/91jG";
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0957606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 02:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0957606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Gp+/91jG
DKIM2-Signature:  i=1; m=1; t=1798513112;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:W+t0IWTIrvgJT2XqUD3vr9WnES9y
   bLL+Qxm70AZDi6e4/AlAtPSFJnY6jglhdw2qhsxBd74Ooy97Lqh2MPHaS41cf3+yIo7Q0eRSGiB
   Jc26/gLfmdQyRaRca89X6kGigfOZQOwL91LsjUOBKJFlJyvF95AEtq13wVgNgXWrFuoZHON0bi0
   XCDL+DbZDP4sNYaahYmFhqy74Aij8RKq4r4ygvTyr/1goGC1ZmbCDuX8KantNOCLb9PwRGMg0/1
   Q56g6YmEd5wJnw/gQaecveAfiUn8NmKjeZaaknqBUE3b4J9Jg7Dst2nSA42g0TM0ytQgovVDVnT
   ZURcRPLk97D+mw==;
Message-Instance:  m=1;
 h=sha256:
   N6ERScIc2hQWgNZcOFahMRyDpgfxEL9M1keJdIfaZkk=:
   +rS9KdHXxFVUCpvpBWRxlNodDEtYJ/mxki3dFZieHN8=,
  sha512:
   8TQaAz/CfRpUapFP+IjVnQwJrokcIDuZIL7az0wMIQhPas49jt7ToS/mmiATwpshgE4yC5KIkwDr0dLJT20p0A==:
   /ilaOVmK2XZpaxay8lQINR6ywZ/5CIoEDMj0gvQXXux9eUVOWDFdZR6/N1tMFR+mBHrtzL511giFOuOSIkkN1g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798513100; x=1799117900; i=w_armin@gmx.de;
	bh=gzepqU8V2rOxeBw5M/9nGm9t+9fkvDZ4evcW84Ojts4=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Gp+/91jGR2h2uJCCRADWXf+pgNhjJc272mYBHYTMbih67+2sYWbbIZLLfH/behe2
	 eXpBBUNH0CF0u8IRx5+XB5G7bpMkAIqjYgeGSwdbcKjlriUHlJWPkETWpbSTKxFXy
	 EzIvGmbFZVsu+lbhocbaBy0b6L8nXSfm4H/OrW9NbUDllx1OLQZrkc6rN+aeEOYI/
	 OxCoFl1Rrt5Sm8ZTh642hn7GkQtRmosC3KoVDfs8TyNVuxzH3Ik+aAtT8sA6mK3Mk
	 MJITFF7cNhN/2//yvDfC2735im/Ke99AAQ1GOkJCwQ4W731Hb8WKj1TjecNwhvdBh
	 v/bYM2aofjHPtikjgQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M59GA-1xjTsO0dYi-004Lw0; Tue, 29
 Dec 2026 03:58:20 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: james@equiv.tech,
	sebastian.englbrecht@kabelmail.de
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	hansg@kernel.org
Subject: [RFC PATCH v2 0/2] Support autoloading for hp-wmi-sensors
Date: Tue, 29 Dec 2026 03:57:17 +0100
Message-ID: <20261229025814.443870-1-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:jwaM6T8Y/N8KZraHqcjfCynfBAohKksScsPfcrTnCRwsvcq10fq
 JbIV8GVOPVNBT49tAYVNdN8oFZu94N6VXMJZXb0H6jc0rMsC5+QOSJ2Zko3GpzHyml0lhiR
 0tWlXr55TkLKP6W7otA0YQeBJQw1fvaXic27SE2wZ36Vx/Ib03J4yRev3Tm75Yb8Fm6zhPD
 6RMRjXefdXHeJRayTIm1Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:avQxmsC/Q3M=;Rp9hrCmdC7KbMNPn+wtXDZuqGDB
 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
 NPZq4+cZkJqTgkOeQ9Z6c=

hp-wmi-sensors currently cannot be loaded automatically on supported
machines due to the fact that it might conflict with hp-wmi. This
patch series fixes the underlying conflict.

Compile-tested only, i still want to verify that this actually works
on real hardware before sending it as a official patch series.

Changes since v2:
- fix issues found by Sashiko

Armin Wolf (2):
  platform/x86: hp-wmi: Rework event handling
  hwmon: (hp-wmi-sensors) Enable support for autoloading

 MAINTAINERS                                |  7 ++
 drivers/hwmon/Kconfig                      |  1 +
 drivers/hwmon/hp-wmi-sensors.c             | 67 +++++------------
 drivers/platform/Kconfig                   |  2 +
 drivers/platform/Makefile                  |  1 +
 drivers/platform/hp/Kconfig                | 14 ++++
 drivers/platform/hp/Makefile               |  7 ++
 drivers/platform/hp/hp-wmi-event.c         | 87 ++++++++++++++++++++++
 drivers/platform/x86/hp/Kconfig            |  1 +
 drivers/platform/x86/hp/hp-wmi.c           | 39 +++++-----
 include/linux/platform_data/hp-wmi-event.h | 19 +++++
 11 files changed, 178 insertions(+), 67 deletions(-)
 create mode 100644 drivers/platform/hp/Kconfig
 create mode 100644 drivers/platform/hp/Makefile
 create mode 100644 drivers/platform/hp/hp-wmi-event.c
 create mode 100644 include/linux/platform_data/hp-wmi-event.h

=2D-=20
2.98.0

