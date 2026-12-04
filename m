Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393667;
	b=a3Ik9iVwi9bDsnfgBi8QKCvW1xU9Rm+dMB1eidBcCCzV9Dof+j0VEUAUUj/cmNl0q4fy
	 cGh2nxf79dlj7Aie7PB6KcLL9V64a9CbRCOhnidM8M+rSeegNX7ZCh80RqzFSJH5qrO5C
	 QWVK6qxaRYwcvJcvxQs2ABJtzU6V0NetuSF84DMYEIhUSpcyMqmfYT9S/hGIQVrhQcxYx
	 O8QVBgmRbYyCzUqcpXAOSkzxP12BoOoDZMNQzCKGXb9H4P2cDmX4LrNuamNvYwJgwz0L+
	 wE8tOSEReWTuxPEbCn0bdD6UWtFszqlD/VCpC87iKUKME+81aboX5U9buy1fUb3IrqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393667;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bQQwR5Jx3pLVti7YW/6VslPWHajq7ZaTknnBoMKWyk4=;
	b=JwGZZ1bfAScric/2Fad3xHDjLG6ThKJKE6u28NpCORtpKFdQO5+0MG8eCTwUXDsIuDT5
	 qLCu1XJrRSjh17QXwK5MM0Rc/EzGi7oQDRa9mYSJtIR+S1R6ed+pXdMy5REzDPPUNl6eM
	 cem1w5/6zFQIpenUyT1Gut4KC11byvSFmMSrFgNsvhRoPVxZLmwLuCx/KYoWoynPkwtwD
	 ClQ0zfD4W+qacm61AVoMbRAc8VIUwYfjzGugylxIhpGUfRulcglFr+jf6O98oJHfGVOJN
	 8P7XeGANKc85Z5qK6qNyAX+YQG6o/fhXd4fNGtJohnAnf+vcb7KUeRqmvgEZUCWb6IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=BgKuI4co;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD24606A322
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 14:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD24606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=BgKuI4co
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 5DEB9240103
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 15:14:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796393664;
	bh=bQQwR5Jx3pLVti7YW/6VslPWHajq7ZaTknnBoMKWyk4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=BgKuI4cowW/zKcmz61qH3cpR1HVXbL6OqoTU4XtaR4ZfXTIVg3gbyjgDt3E8IJbMo
	 G2iS4P6aXQYOKlGITAMzPA5UwbfuTrRSx/PGstx4hh0iBWY/5ktWSyUydjtJauweaL
	 zNQuAoMhnASpb44kxZ4FZFDnrtSRhbbGYhFDXDb96r/71SCjOlEOuIctr8tQkSqVN3
	 xa1AcX0u1tC4h5Q805YU+p1IOQt7pa4f4A4K7pq6+stWLeokPR7J9HaIR7k/e+uLSh
	 S0fwj507b+CMf9o9dXO9VaQPVfZMWj90GRqcrl09BAh9UndZqxHVi3+V5naIIagWOB
	 8AhwsrQF7yp4g==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgtly3bjgz6tsb;
	Fri,  4 Dec 2026 15:14:22 +0100 (CET)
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
	inbox@maxbrandtner.com
Subject: [PATCH v2] platform/x86: thinkpad_acpi: Fix missing input event for TrackPoint double-tap
Date: Fri, 04 Dec 2026 14:14:24 +0000
Message-ID: <20261204141402.8884-1-moritz-froehlich@posteo.de>
In-Reply-To: <20261203204725.14769-1-moritz-froehlich@posteo.de>
References: <20261203204725.14769-1-moritz-froehlich@posteo.de>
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

TrackPoint double-tap events should be reported as KEY_PROG4 when
double-tap is enabled. However, commit 6227cc32fa01 ("platform/x86:
thinkpad_acpi: Add sysfs control for TrackPoint double-tap") removed
the call to tpacpi_input_send_key() from hotkey_notify_8xxx().
Because send_acpi_ev then remains set, hotkey_notify() emits the
event as an ACPI netlink notification, and no KEY_PROG4 input event
is reported.

Call tpacpi_input_send_key() when double-tap is enabled to report
KEY_PROG4 and clear send_acpi_ev, preventing the ACPI netlink
notification. When double-tap is disabled, continue clearing
send_acpi_ev so the event is dropped.

Tested on a ThinkPad E14 Gen 8

Fixes: 6227cc32fa01 ("platform/x86: thinkpad_acpi: Add sysfs control for TrackPoint double-tap")
Signed-off-by: Moritz Fröhlich <moritz-froehlich@posteo.de>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Reviewed-by: Vishnu Sankar <vishnuocv@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
---
Changes in v2:
- Rework the commit message to explain why TrackPoint double-tap
  does not produce KEY_PROG4 and clarify the enabled/disabled paths.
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

