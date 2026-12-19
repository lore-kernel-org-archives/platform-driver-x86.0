Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797713649;
	b=KV/dxsLTdwdENd7vGG3XsBXxhQx546Jq7Dx5gUqXv1s0e2t0e2JpuJaZ7YIr9XB1I8nY
	 AR08E2gWQEGHw4WczJPMZ2jqO0Q8kcCi2EuyL1BFhLchtb5aB8vlcqkr3lxzPHDL0xegX
	 m3f5l70oeO36J6ZseVl/4XvVulfuf93FXD3n8C+l9WR0Ok3L3QQBl2q+pnT5eNM2ss7z9
	 R3H12YCG3mObtiTpvqMUUJ1gpRx0myXJAU9K+2+xC9lj1svTbDZVyjczIKykeLrYeTLWB
	 G75jBD+HWK9NmjncfxliUeTV0ZXZHBg+mo+8x0/34eFO7Zyuste2PXuu560vqhNJrOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=LgDWhvHWsyBgF9+9oMnsjI41aFGy8bWOyPiDr4pQxYo=;
	b=b5ykr1U0RiApXiBWkvnfO5vElCP7e9zeS95Co3aySu/NF5TLz/nSPzyIIIGQynmyElG8
	 lQVKD9AeMqYtAE4/j++ILm2iu+Ry8msYGF2liZNRN/tlvBotr8J5hJleDauWQ4C5mDbta
	 YaznfQgYvDNQWKRJemA8P5+ykdlFAIFVA+R9TTZFhzwTbeISGenClAAmzkmbBavIGWKSY
	 TBdbow5eiyOwU3de7ag1bIbefC5uQaYf0z2bkgrOYvCV0a3H2mjoZLDyDrW8Yjoft0a9I
	 edFx6qtnEdAazCwxuHCsRRAvBwlREA0KHMrN+EPFAW+Je1ekNo4LRWCRjmGDkW0E0vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QeHGtwCK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AA2606A333;
	Sat, 19 Dec 2026 20:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0AA2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QeHGtwCK
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.4.pengutronix.de [10.17.1.19])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EC3892019BD;
	Sat, 19 Dec 2026 21:54:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797713645;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LgDWhvHWsyBgF9+9oMnsjI41aFGy8bWOyPiDr4pQxYo=;
	b=QeHGtwCKnQ2Dk5w7D2DbccQTSl8ZUGA7VbkBg3DaWEsIzOwNmVLRaSCEurQFL+YlUAD6yu
	i3tmf3gD1fnpGPfCtvmOISLBlbxVb+bR5VxBMdVryvcQNlMB/LSfLUqZHJSmofCg2TMY9J
	kfdqewz76ZIC5KN+2otpySxyhOIzT1Rc+U2dIdkYrEP2R2J+faFF9RYNbKtVyKIRKCMpJ6
	WHOEjcFWpgQr9N1y0S3j0Oo5n1YktUevl400/kXHxxNe2LbnBjrI7ZMBa5KDkovhH+xIUZ
	oLwyhPdTykwpBWrwuOY4QywUroDMj3sZs9y7G2YVGURYypQKnw7mQxNVgFB8ug==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797713645; a=rsa-sha256;
	cv=none;
	b=gCvyxCCnynShHv7pag8RrA0C0CCr1MACBB0b3DOp8ugE4HV0yDTvKIvzGl5sHuEW1z8+ss
	X+2yGk1ActzHwmxlqgnGKfcu1LCw4QnIRZ0/sE+EblxQnByu6VATHMH1DipIsPEwyCSHOu
	Quu1jCDZJtv8uCnyPvbKjL6lr7A7T6cdt8wixV/qUhPFafhJi6rLiUTcQIr/Vy5yUYWM2x
	b5Gzz+QF5fN10SyEuNLPwbFnRN1k/PyYzcAuCRmE8u7cSavO+HJ/eMK/2eXpa8M8dT/v9q
	cXUxSbY0LzUknI9+xDsYLPkNlCH4yInVlcJwRv3TlY0MsDjRyaIWuhmxmasy0w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=s.kerkmann@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797713645;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LgDWhvHWsyBgF9+9oMnsjI41aFGy8bWOyPiDr4pQxYo=;
	b=KzuVRTnqpA3BUIRTuHM87j/fupacyLSKn6mMH+FiTtcheR7QFQZk1W5lSKkcPb/emaGjDR
	Oj90p/98ldKyyMzLnYlVB4XAdh9PEhbyd5d8Bp3st8pVqS9zEHMqLpc5cYNb3HKvmn/XVq
	9UANmrZ8RZhitRUlWtBqRK5fwdCXJeuQ7CKPObVlxc6OHJ1Q1R7vBfWT/Udyr1HnwKiw1f
	NGhvZdINI64j3V3M7wK6ed0MkPBKXBmvrftCu6gbhGBSMYDJvJiB2xAqS6tugjMcSNQDDO
	MFTU1DwkL2r8DkV93HtcLA7Vv9O2Q4Qilr6ERMPqmDnCJjr1Xk3uECASkLXmzg==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id E07CA7425A5;
	Sat, 19 Dec 2026 21:54:05 +0100 (CET)
From: Stefan Kerkmann <s.kerkmann@pengutronix.de>
Subject: [PATCH 0/2] platform/x86: add it5570 hwmon and platform_profile
 drivers
Date: Sat, 19 Dec 2026 21:53:46 +0100
Message-Id: <20261219-v7-4-topic-it5570-v1-0-0a70e8a9b234@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIANvuJmsC/yXMQQ6DIBBA0auYWTsJQ0WiVzFdFBzsdKEGqGliv
 HtRl2/x/w6Jo3CCvtoh8iZJlrmA6gr8+zVPjDIWg1a6JU0dbhYbzMsqHiUbYxWqR+O0dxQCMZR
 ujRzkdz2H5+30dR/2+RzBcfwBR8ZH53UAAAA=
X-Change-ID: 20261219-v7-4-topic-it5570-034b2cb1ff1e
To: kernel@pengutronix.de, Armin Wolf <W_Armin@gmx.de>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: platform-driver-x86@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 Stefan Kerkmann <s.kerkmann@pengutronix.de>
X-Mailer: b4 0.16.0

This series adds support for hwmon sensors and platform_profile
selection for a subset of ITE IT5570 embedded controller implementations
found on several x86 boards.

As the EC/WMI interface used is defined by the EC firmware and BIOS
combo these are not universal drivers. The _ami_ec and _ami_wmi suffix
was chosen to reflect the access pattern and the AMI-based BIOS
firmware.

Signed-off-by: Stefan Kerkmann <s.kerkmann@pengutronix.de>
---
Stefan Kerkmann (2):
      platform/x86: it5570_ami_wmi: add support for power profiles
      hwmon: it5570_ami_ec: add support for ite it5570 sensors

 Documentation/hwmon/index.rst                |    1 +
 Documentation/hwmon/it5570_ami_ec.rst        |  119 +++
 Documentation/wmi/devices/it5570_ami_wmi.rst |   70 ++
 MAINTAINERS                                  |   16 +
 drivers/hwmon/Kconfig                        |   15 +
 drivers/hwmon/Makefile                       |    1 +
 drivers/hwmon/it5570_ami_ec.c                | 1066 ++++++++++++++++++++++++++
 drivers/platform/x86/Kconfig                 |   19 +
 drivers/platform/x86/Makefile                |    3 +
 drivers/platform/x86/it5570_ami_wmi.c        |  315 ++++++++
 10 files changed, 1625 insertions(+)
---
base-commit: a7074f67f842e58e67310f62c9c6cf7f575798ec
change-id: 20261219-v7-4-topic-it5570-034b2cb1ff1e

Best regards,
--  
Stefan Kerkmann <s.kerkmann@pengutronix.de>

