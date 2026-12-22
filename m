Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940509;
	b=zzY9yF7e6HadBTOTE/wxNUFym4W2IuxjfJHapqiPiFmW0z4hAr8Y8cfUpfLkU/tJOXzF
	 1hHeedq5j6E/Mw70pkuqdZgea9NMRFYJH7QLMXIAi5AQvfEr0IqPFkqxRqbTJ516RQ3cz
	 iWazFdut9DI62CdljZXwLTkaqPkKf8QKJHuRDKeiRkniBQYfMpXCtVOm8LHAwnTz9Nhxq
	 ToU7RZ/2C3uNU4zZcMHN0Y96kDommx5SF+D4Tc7GINQr3LmtFXPoA+g+gPlbuxZWvOeMY
	 V4sXzMEnt9lrc7JxxxAWY9IC4mMh3SBw1b6l1qFDW9jAS1O45jLto7UsPj7H51fTnTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940509;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=F3gbMYfOsMqlo5uk1qscS4GFhowjBfpr0VU9Fndqh8E=;
	b=OO7IYJ6NACJ2m247pGYaBMX1iRGmVOlqGtbyGCGrqwxLGjH7++INEjWDda9+riohx/FQ
	 euJadbHLsJy4Yd0ZQdXKHMmceSQfHoc2ekQtrhkdE6UpebYVjD41VaC5yhw+r0/QH7qg0
	 egJ3K50UhMpVIwrF48tgb6VXh29xuhHRcHOOvNWE4Sg0fJT+GggPli4cQ+BecysVaCfN2
	 k7pdaDV5m+1OBepJ64/YAx5DnQUZe/W6kJFauQgOweGf2+g18pE4SKAeon1uRjZraccWc
	 0YmDH+3m5jt2QUNtbEwkbTSs49cuCLtxa4fdoOY7hnmOwXDX6OfoGTWIOll527EfNHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b="MtlRx/W5";
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788D4606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 11:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=MtlRx/W5
Received: from [127.0.1.1] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id 9B37F2FC004D;
	Tue, 22 Dec 2026 12:55:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1797940506;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=F3gbMYfOsMqlo5uk1qscS4GFhowjBfpr0VU9Fndqh8E=;
	b=MtlRx/W5BjDpWlNVH2t4daV46BAiqqvpemeMUwhXino5gMPc9+QaNEtjC8zSISezwY5HHM
	ObwIQZfwLWuRGK8ZXCMkAMezbQJGGgdaGQx+sXnZkNcFEI4FSMipP2qB6L5L/DUCKGDYrG
	liC2VGOJhD4KkNGIZtFUu7zN0n7IGDo=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
From: Aaron Erhardt <aer@tuxedocomputers.com>
Date: Tue, 22 Dec 2026 12:55:03 +0100
Subject: [PATCH] platform/x86/tuxedo: Fix out-of-bounds reads in report
 handler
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
Message-Id: <20261222-nb04-fix-uninit-v1-1-3030a787e6d9@tuxedocomputers.com>
X-B4-Tracking: v=1; b=H4sIABZlKmsC/yXMQQ5AQAyF4atI15rQILiKWDBT1KJkBpGIuxssv
 7y8/wLPTthDHV3g+BAviwakcQRm6nRkFBsMlFCREhFqn2Q4yIm7isqGnFfWcmdsSQThtToO61d
 s2t9+72c225uB+34AsFOPkHMAAAA=
X-Change-ID: 20261222-nb04-fix-uninit-e59ddeacd822
To: Werner Sembach <wse@tuxedocomputers.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, 
 sashiko-bot <sashiko-bot@kernel.org>, 
 Aaron Erhardt <aer@tuxedocomputers.com>
X-Mailer: b4 0.16.0

So far, handle_lamp_multi_update_report() does not check whether the
lamp_count of a report is within the bounds of the underlying data
structure. A malicious HID report using a large lamp_count can cause
array index accesses on rep->lamp_id and rep->update_channels to extend
past the allocated HID report buffer.

On top of that, the lamp_id field isn't sanitized correctly and can
reach values up to and including the array size, but is used to index
that array later.

Fix both issues by sanitizing the report data.

Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-33fd77ce-d33e-4a6c-a605-6eabd8c4deb5
Fixes: cfd84b3f419b ("platform/x86/tuxedo: Add virtual LampArray for TUXEDO NB04 devices")
Cc: stable@vger.kernel.org
Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
---
 drivers/platform/x86/tuxedo/nb04/wmi_ab.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
index 5c56c6b1a85e..3d1b20c97613 100644
--- a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
+++ b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
@@ -615,8 +615,13 @@ static int handle_lamp_multi_update_report(struct hid_device *hdev,
 	int ret;
 
 	// Catch bad reports and fail silently according to "HID Usage Tables v1.7"
+	if (rep->lamp_count > LAMP_MULTI_UPDATE_REPORT_LAMP_COUNT_MAX) {
+		hid_dbg(hdev, "Out of bounds lamp_count in lamp_multi_update_report. Skipping whole report!\n");
+		return sizeof(*rep);
+	}
+
 	for (unsigned int i = 0; i < rep->lamp_count; ++i) {
-		if (rep->lamp_id[i] > driver_data->lamp_count) {
+		if (rep->lamp_id[i] >= driver_data->lamp_count) {
 			hid_dbg(hdev, "Out of bounds lamp_id in lamp_multi_update_report. Skipping whole report!\n");
 			return sizeof(*rep);
 		}

---
base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
change-id: 20261222-nb04-fix-uninit-e59ddeacd822

Best regards,
--  
Aaron Erhardt <aer@tuxedocomputers.com>

