Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330862;
	b=OgiS0M9xNOv3z3/N32wgM6chX48ncKYDLTXJWEFk/wcjc1f6+xSwMbXMhKPHcGJdX/qI
	 i3lGlRE69aHt+zkebO/w9QbA50Lunss0dQr0y5lgWuEcDLWue4I77Ze4s8QWt8AuAZnpH
	 TTGtph2KDfnMwvsIGjbn4CrgsTHxUYfyAqAL9OW1Q8m/badr8L3UrTIMdP4dUVTmdKgKC
	 QmaEKqOuM2C1uEpP7dyzxrbX78KC6msyfvJtomnKLkI2e/T8emlhldUfh0wBNWug7HJDW
	 g56e7LomI9ivhtOB3Hj1UB6Oer07RxiVnuHBEQh2Te0FFUOlLNk6tSlyg/UZN01hnlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330862;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Yzx2vXTOwk3amkux06I7NNYqHWdZlvfDCbQBhjgp3oM=;
	b=XWxh5cHyC2Dil48bcPjOVcnhy0WEbkotHk24jtUSYQrNHBZksXFKuNf9AhVIF+RUc8w6
	 B3A9HEP8ivcD0LV0+oMCLljPS2COiaFkreMKtZorMkGQmizUNcisEGh4LoXvQ/TUNOXYz
	 me6kSkcyxMC53CQrgUaFNoNhio8saCBJfuWVGi6Wc3rDswFWg1GloPlzvnrtCNlNk1R+7
	 x3HW/ILWXWuB9Djdxw53siOOuC+fttMdBpVGsBS9iG5EUiKB17WIhL5YobJry7z89AQ7x
	 4biMzWMUXTqL4xJ+0P1Zi7u78KZewiGEFX/b9pdmch+u+xdpcK6cCKbUWwdKaTvCBIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=HXPkXEL8;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8A4606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 20:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8A4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=HXPkXEL8
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id DA41F240104
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 21:47:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796330858;
	bh=Yzx2vXTOwk3amkux06I7NNYqHWdZlvfDCbQBhjgp3oM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=HXPkXEL8+EXI9tt8LRuQB8Ht42ivsjymshzPUNfNAGiRBYjK7xj/Aq9b6rqDRTk+/
	 gP78WwDxUH8T7N68yeUkoHRQr9EVxIPrqyzwumuj2X3laJj0ZrSL90qouhyzxP9iXD
	 UZ0iC2q+Od0MWKYOECVBykRlIeTHfd2LYBjeOcgoTvrss/rhyODvdeuDrJOLFOUyTv
	 40x6IHT+LzQl0j0q02JOp3IH8CchHS7mCnXZstApndL5EaOP9GLDEBt99TMd4ff9oe
	 E4snukq4/6ZG7GvW37uRai1uCJrYHJA0t2naon2k5Wjtquutfyr+9e/aDAJHiHpLbQ
	 dMqHkGGScTkNA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgRX85FM0z9rxK;
	Thu,  3 Dec 2026 21:47:36 +0100 (CET)
From: =?UTF-8?q?Moritz=20Fr=C3=B6hlich?= <moritz-froehlich@posteo.de>
To: ilpo.jarvinen@linux.intel.com,
	hansg@kernel.org
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	hmh@hmh.eng.br,
	vishnuocv@gmail.com,
	platform-driver-x86@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	inbox@maxbrandtner.com,
	=?UTF-8?q?Moritz=20Fr=C3=B6hlich?= <moritz-froehlich@posteo.de>
Subject: [PATCH] platform/x86: thinkpad_acpi: Fix missing input event for TrackPoint double-tap
Date: Thu, 03 Dec 2026 20:47:38 +0000
Message-ID: <20261203204725.14769-1-moritz-froehlich@posteo.de>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A previous commit dropped the tpacpi_input_send_key() call. Now,
with double-tap enabled (the default), no KEY_PROG4 is reported. The
event is only emitted as an ACPI netlink event, which is suppressed.

Call tpacpi_input_send_key() again when double-tap is enabled. This
also stops the netlink event. When double-tap is disabled, the event
is still dropped.

Tested on a ThinkPad E14 Gen 8

Fixes: 6227cc32fa01 ("platform/x86: thinkpad_acpi: Add sysfs control for TrackPoint double-tap")
Signed-off-by: Moritz Fröhlich <moritz-froehlich@posteo.de>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 4f81855ad721..923031ff1cfc 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -3913,7 +3913,9 @@ static bool hotkey_notify_8xxx(const u32 hkey, bool *send_acpi_ev)
 	switch (hkey) {
 	case TP_HKEY_EV_TRACK_DOUBLETAP:
 		/* Only send event if doubletap is enabled */
-		if (!tp_features.trackpoint_doubletap_enable)
+		if (tp_features.trackpoint_doubletap_enable)
+			tpacpi_input_send_key(hkey, send_acpi_ev);
+		else
 			*send_acpi_ev = false;
 		return true;
 	default:
-- 
2.56.1

