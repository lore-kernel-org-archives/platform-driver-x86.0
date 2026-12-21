Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860945;
	b=xhduTnudaaMWePA0w79CqqNX9GSfbLYW35bZu9HEF0fKBWtAJ7SZNsz1iMiiyy0Pv3Tb
	 EgUilNWc4nq9cVjKtW8+awt5/OLyvStP03keAWvnxmxk1TS0gCNrgRAqBwuGDv80lDW6e
	 HGyHGFkWrcysHUjE8H8HDIeZk91eQb1Xxqcjf4+dpK6znOpyfpL3oPapm3cN2Od5oZTNk
	 9wRONXkJP/V1HvuYMT817eNQvXLQoIUGdoUDlepQMCXI7iTAJnAVosjeUO6rik2EW9U1i
	 9DYyyKOTh0mNteb9+BRBua4jxSghUiqdFQXDZlJ/7cOehQCqvafrm3v11rp0qIj3tvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860945;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=pNfvXiqOuJSfRiRtrkdLX5/MKB4TMwDK6Y9NVXgtCOk=;
	b=pWe+m+oh07sZoOkfS3lpx+PSlnOP6ACEnEhrHFz7exxxl7Yj45KWp6ogF2V84kNUl6Pe
	 aeijVRVYgZIw2aOjdeyVk9/0A0pRYfh88PZcyC4U1pFDlkc76ZQOGcyJq1CNyvbbBkvzP
	 oObXc/OOR7HCegz+c8eMFOAp7vtFoKwg6nGE9smm6d8VhN7ZQI0osTA0TATGOiFUjl2VR
	 fpjO1IY1+XZVFhHQ6/QB554OcJ1wC7lrNq6gWaLeKoDJtSoh62QRUaISauiHXg57ZNuHj
	 UxL/ZnEwnrWhKRMVdDArPePUkyrSAor69BK0zW4Wu/0mJ4yc9J4mxQi1WZKw4qri2NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=rIKXlCBb;
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A63606A333
	for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 13:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A63606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=rIKXlCBb
Received: from [127.0.1.1] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id C0E442FC0049;
	Mon, 21 Dec 2026 14:49:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1797860942;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=pNfvXiqOuJSfRiRtrkdLX5/MKB4TMwDK6Y9NVXgtCOk=;
	b=rIKXlCBb+mooVpHBbJopVdMOdisMBC8cEDVEfm4hLzM0GotnvVj287mtJeOnCBJsV8u31v
	Oxq4U09cOkUueYvVQZ8kD2OvPrkgRnAsDRERIy/OM8lsjiyK4BRLIoSnzF2nxHdPm7LWR6
	CsXtnkf8zVk/GGA3662EysuaEuNWHbg=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
From: Aaron Erhardt <aer@tuxedocomputers.com>
Date: Mon, 21 Dec 2026 14:48:49 +0100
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
Message-Id: <20261221-sashiko_nb04_fix-v1-1-c769bf09f2dd@tuxedocomputers.com>
X-B4-Tracking: v=1; b=H4sIAEEuKWsC/yXM4QpAMBSG4VvR+W1lI5NbkTSccajRDlJy74afz
 1ffewGjJ2Qoows8HsS0uAAZR9CNxg0oqA8GlahcKiUFGx5pXhrXJllj6RQ6NVIXfZppayHcVo9
 h/pJV/Zv3dsJueztw3w+oDPkDdAAAAA==
X-Change-ID: 20261221-sashiko_nb04_fix-73a178d347ff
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
change-id: 20261221-sashiko_nb04_fix-73a178d347ff

Best regards,
--  
Aaron Erhardt <aer@tuxedocomputers.com>

