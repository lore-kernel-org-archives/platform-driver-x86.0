Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296026;
	b=VSCla32r+wYs82FZ8DsyPEpbDIwwfoHq9Z87t/y9JDcrlkbOYbYCkYMEgUMKozIqsXg0
	 B6YJIoK6S3WakEILJ31GfCmjzsdmm8UFYSf9Mvs9B2Uc5N/+642Y1XlDp7/BI7OM7z0Ze
	 ziLqSG+arhAR98/whOJVweN08fR5Fxo/Kk72y6X3G4kWz5STOIUpn5P1d5sITLD/WmEy4
	 nx7SXAGzM5ElPi9C1N9jH7WIPP3TtaO8qWDngJNXyCKvFzQNYiP15MgUEv/K4+GwvBS8z
	 NolwKioCSpZHIIS10a4r//pMmQQ45Gi+oQvBOWxOYMAGmuZv55TcJJEc8Q7te6/wuiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vNS7Zppsb8Dh/Z1VZy0NTC0gfwhu0kK4RoezdBIztNs=;
	b=KIfKzN/TLC20VGKQZM8jSmaGqMJGF9BABvpTYfrZiQJXISgB5u5IVolFgqsGbk0du6s1
	 FAwZOavDnqEe4HBrB3a45fp4jQ1O2S5fPTvc9pxWJ5mauvCbbgXCCpwnvCjWcUNsIJHOs
	 itHpnQRauca7MBx53z4nBgjBaWqujzcFWA4P3z1CHSLk5iJPRKOWIMKlHEDEBEqWX26C9
	 02ll0GaHCB9coMGX48+8bWt2q9Tf4WwH8Yuepx8XhNM+3NaHTNaLFj93J+5+UybdmmKPU
	 xyKD47/qq/jBKal+4ISIWkaYSjN0xPK0ef3QgaPaHhaNVGutvduP36nGi3pzMIK051Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XilGKStD;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3882606A32C
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 11:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3882606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XilGKStD
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a32576da88so8225944f8f.3
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 03:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296024; x=1796900824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vNS7Zppsb8Dh/Z1VZy0NTC0gfwhu0kK4RoezdBIztNs=;
        b=XilGKStDpIx9vgCaSqzuSGLgrC9coRTTu5IDHNuPqNLaUIu5eQMGS9RJmUUvSlee/2
         Yj4ipTPlAvecvlkjLl24e6TqRUckcS8dvBAJaC1HDOH4tVTcQdyVSJXPSzNqNOoIPFzI
         Oo81/pe0QVl+Hpe99xyiXlZ/UXxpLA5lIRuSpGLYE3/vAsbaVmK3oH722fQImNu7Dc0o
         A2YnJUIssUvp2mXS5FU2W5QjI1VlQGeNksCVFoqbPmrN1DYJdEJGtrj6R+b3TmgVAn25
         KILOvgn39kERktLTheQE77x42yf2WK9N42JBVfMOF3OEr4WaQGM2VQVN/IYtmFF0hwaW
         X3Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296024; x=1796900824;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNS7Zppsb8Dh/Z1VZy0NTC0gfwhu0kK4RoezdBIztNs=;
        b=aOarZGm3AbLt0+FIxUPlm/oZeIX06Vwz6T4xWinKfxJxHn1iALl82nCAyOsXGJWdO1
         WNlNirTzNDI2gf9PlnkGJC/BeTAhHqUb86mvO9GS6IVtE5JP2qxnxQgn2BuLYEyoKz3i
         rZh95HoHIlarf2jpLv3NlTnw+O13PCx/DJhPVa5OMehvVou7sU8hrWkGbBQ9xB8rnN/i
         S57FEOeOSPIob8uOC/dAvWDfatm59upAIA7sKyNbyUliczhXwtmmnFk0sDv5WQtQQSJ+
         pU1+yaPETHspLeYVxIE9tcXuJfuzg0LwLoVCF5vrr57Womrc7opuNlMDHRBF4wnVGG8v
         3ehQ==
X-Gm-Message-State: APuU4Z9DzvpW7k4jkibb3Bq5FLP8+SxOlU8RFULJy110VHcCljnLx1pd
	Nkm8kobAEAJIMuA21yhPxPaGuqr6bQI/c5TSrYuUDo19Eti8nl4MVI4sbwT10dhJGm4=
X-Gm-Gg: AZFdTZcx4gloCnSX+ruFOq64aw3ELj3OZyuZYTIFFRzqvYZGmVRg/S0hoG16PyWNU9J
	/4lpidUJg6G6KS8BZyUdZuPgH+UwN6DFz3xOlX17bHwTbN1LU7Hlqposi530Osoi/fFC4FziCpG
	V2ek+rmE8CMYtnhW2ZuEAQHd3P5c1+Hts+XD9kfNRBiSMyEBHG7Mn+znZhDxUAIS9oC0Tkoo/pw
	+IaeGnwrREx4KBuN+L9dzQOAQxSeHGzhPAMWooaM+ac8JwyJ6/VLqa0QlArukLL4M6SHwf8lj/S
	bVBxAdEMP9DR2QFu3pL+rD3CiTq14lEt7SoImgd5/boer61WOI5cvR+O3p7qx/cxxbuAOLY+AF6
	jMx8eOFDS/rh2c/XP5rR1KFIcjJJJ16vUP89fUG0VtNCAC3o0pROYRoigIsEuEzPDuY7dp2h8vn
	uQWzYZWALI7KtZOfPjvLuWJW5hmQksziWKFVoXpbGv4U6zLJX7djqk588n8SZ6Cy+WKFve/4rEJ
	wKyOHRMf4oZtMQ+kIh1UIxokEC3qgmCVnUq3IcWnDQkFKsUXcjAwzFF/BU78eN2n77wvjo2LS1g
	l/5dhq+aFYWcERHvXxQNeMNoLUF7nR6OraamLl04NxOY3MF8RXeYzKu+fJUK5aQ7/7oUBUbOb3I
	=
X-Received: by 2002:a05:6000:26c1:b0:4b3:b495:d5ad with SMTP id ffacd0b85a97d-4b3b495d6efmr67884777f8f.23.1796296024112;
        Thu, 03 Dec 2026 03:07:04 -0800 (PST)
Received: from Pulse-GL76-11UEK (62.57.99.147.dyn.user.ono.com. [62.57.99.147])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm85730801f8f.8.2026.12.03.03.07.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:07:03 -0800 (PST)
From: Javier <javier.devega.ruiz@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: Nikita Kravets <teackot@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	linux-kernel@vger.kernel.org,
	Javier de Vega Ruiz <javier.devega.ruiz@gmail.com>
Subject: [PATCH] platform/x86: msi-ec: Add MSI Pulse GL76 11UEK EC firmware
Date: Thu,  3 Dec 2026 12:06:58 +0100
Message-ID: <20261203110658.1673720-1-javier.devega.ruiz@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Javier de Vega Ruiz <javier.devega.ruiz@gmail.com>

Add the firmware string '17L1EMS1.103' to the ALLOWED_FW_13 array.

The MSI Pulse GL76 11UEK uses the same MS-17L1 board as the Katana
GF76 11UEK, whose 17L1EMS1.107 firmware is already handled by CONF13.
An EC dump of 17L1EMS1.103 matches the CONF13 layout: charge control
at 0xd7 (0x80 while unset), shift mode at 0xd2 (0xc1, comfort), fan
mode at 0xd4 (0x0d, auto), keyboard backlight state at 0xd3 (0x83) and
CPU temperature at 0x68. The out-of-tree msi-ec driver already handles
this firmware with the same layout.

This enables Embedded Controller support, including battery charge
thresholds, for this laptop.

Tested on an MSI Pulse GL76 11UEK with EC firmware 17L1EMS1.103 and
BIOS E17L1IMS.30A, with this driver built against 7.0: the module
loads, and with an end threshold of 80 charging stops at 80% and
resumes below 70%.

The EC dump comparison, this change and its commit message were
prepared with the help of an AI assistant (Claude Opus 5.5). The
testing above was done on the hardware by the submitter.

Signed-off-by: Javier de Vega Ruiz <javier.devega.ruiz@gmail.com>
---
 drivers/platform/x86/msi-ec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/msi-ec.c b/drivers/platform/x86/msi-ec.c
index 5247c25fc..a6ff57851 100644
--- a/drivers/platform/x86/msi-ec.c
+++ b/drivers/platform/x86/msi-ec.c
@@ -1058,6 +1058,7 @@ static struct msi_ec_conf CONF12 __initdata = {
 static const char * const ALLOWED_FW_13[] __initconst = {
 	"1594EMS1.109", // MSI Prestige 16 Studio A13VE
 	"17L1EMS1.107", // MSI Katana GF76 11UEK
+	"17L1EMS1.103", // MSI Pulse GL76 11UEK
 	NULL
 };
 
-- 
2.53.0

