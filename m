Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.255.244.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713180;
	b=iFaA0dWZq5OgRhiTiwogAPWjPMz+rmSruSw4TptxAaxBgCjuB64ry5GoeId4k/0MY3aU
	 AWxBYQiJzS0W6vGB0SEvJMFdocJ2DXpRx7nzmjNcqvdvJJoBMInrpNuaPM8fd+zC9C51l
	 k6KJab4ozS0dc7bo40ziYUJs+BePd7HAguijuVIonSfrEIlvzI9YzXuX1HbTha8oaCpU1
	 DU2NkRkhq8uRrJSgYCwsDMkM974QK6EcOYtVye7sLATl+/HVUzpiDpcKuJ9UH1YURgoH0
	 sc7HB4FbsfLKWY5PE/aI7O4u6cdqL/06fqCWge9oRHAxEf25IA9pF2mZ/P8dTpgKYww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713180;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Greylist:X-Virus-Scanned:X-Virus-Status;
	bh=PIq1/OAdxAXzX1vMpsB8qMRn2WoccBM6eE1ATv/Cn4k=;
	b=nut6pmbyE7SdZEpT9CcjS0xDgPHaaIr30VgFt/gHntHclRW+0sV0RLl4KcoVpM2Y6DiH
	 rs4zxEVl2EHupNQ0NrL2rDts3YTwJ2hvGoswnHHGf9Cy08nHEBgV+wxsIbUC/2MqbJix4
	 ip8/U1824sT/+ezUeUDGxf8i/yefQfZ5rFvidMbyOLihSsRXjkG+7h5O3egQ80KWdnJD3
	 1FVVRdpvTwz4Toyoen55mnfJwWmqMTHMG5FznXHG1eYokpA5CHjxWHtvxdJi+Zm9bxzpJ
	 qo69spTwS5PTFaX0KpfDRgHtIw2ZmhoHTq4oTG/BD7/kclvbQmYkuFU8nz/L2MPkNZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gzt.si;
	spf=pass smtp.mailfrom=gzt.si;
	dkim=pass header.d=gzt.si header.i=@gzt.si header.a=rsa-sha256 header.s=default header.b=fYS78162;
	arc=none smtp.remote-ip=84.255.244.189
Received: from mail.gzt.si (mail.gzt.si [84.255.244.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDA8606A31F
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 10:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EDA8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gzt.si
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gzt.si
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=gzt.si header.i=@gzt.si header.a=rsa-sha256 header.s=default header.b=fYS78162
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gzt.si; s=default;
	t=1798713170; bh=MsJOLu2GlgowtFV59q4uU4R/IUqvXTfefCUmFDWQhYc=;
	h=From:To:Cc:Subject:Date:From;
	b=fYS78162UIkfI8kOEO6Ty7uVbqwJ6E/q3MHJmYQfPRNz4ksLXkC6GjmNFQdErTYMi
	 F8jymJu8aBWYnhLUuRlS7jyGkZwoXZrC6W9nk9f2IAEp2YonB8FNgtOS9cO7DTn04r
	 BxAqYVJO7x8GT4Ziruz9l7RvhsXfF3pyohfG38p0=
Received: from MagicQ.lan (rtr.gzt.si [10.10.0.1])
	by mail.gzt.si (Postfix) with ESMTPSA id 241392C537D;
	Thu, 31 Dec 2026 11:32:50 +0100 (CET)
From: =?UTF-8?q?Ga=C5=A1per=20Doljak?= <gasper@gzt.si>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	regressions@lists.linux.dev,
	=?UTF-8?q?Ga=C5=A1per=20Doljak?= <gasper@gzt.si>
Subject: [RFC PATCH] platform/x86: hp-wmi: Restore tablet state on HP TouchSmart tm2
Date: Thu, 31 Dec 2026 11:32:43 +0100
Message-ID: <20261231103243.7968-1-gasper@gzt.si>
X-Mailer: git-send-email 2.43.0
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
X-Greylist: Sender succeeded SMTP AUTH, not delayed by milter-greylist-4.6.4 (mail.gzt.si [0.0.0.0]); Thu, 31 Dec 2026 11:32:50 +0100 (CET)
X-Virus-Scanned: clamav-milter 1.4.6 at Postar
X-Virus-Status: Clean

The HP TouchSmart tm2 Notebook PC with board 1486 reports SMBIOS
chassis type 10 (Notebook), despite being a convertible.

The current hp_wmi_get_tablet_mode() implementation rejects this
chassis type with -ENODEV. Consequently, userspace can no longer
read the tablet state from the hp-wmi sysfs attribute to determine
screen orientation.

Restore the legacy HPWMI_HARDWARE_QUERY bit 2 lookup for this
specific machine using a DMI quirk in tablet_show().

Restrict the fallback to the sysfs attribute to avoid changing
SW_TABLET_MODE input event reporting or behavior on other models.

Tested on HP TouchSmart tm2, board 1486, BIOS F.25:
- Ubuntu 5.15.0-217-generic: works without patch.
- Ubuntu 6.8.0-163-generic: fails without patch, works with patch.
- Ubuntu 7.0.0-56-generic: fails without patch, works with patch.

The patch applies cleanly to the platform-drivers-x86 for-next
tree at 47c288728, but has not been built or runtime-tested
against that tree.

ChatGPT was used to investigate the regression, compare driver
implementations, propose the DMI quirk and draft this changelog.
Testing was performed by the submitter on physical hardware.

Fixes: 520ee4ea1cc6 ("platform/x86: hp-wmi: Fix SW_TABLET_MODE detection method")
Signed-off-by: Gašper Doljak <gasper@gzt.si>
---
 drivers/platform/x86/hp/hp-wmi.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 2c242b121..c8b54ed01 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -1463,10 +1463,33 @@ static ssize_t dock_show(struct device *dev, struct device_attribute *attr,
 	return sysfs_emit(buf, "%d\n", value);
 }
 
+/*
+ * Older HP TouchSmart convertibles use the legacy hardware
+ * query and predate the convertible SMBIOS chassis type.
+ */
+static const struct dmi_system_id hp_wmi_legacy_tablet_quirks[] = {
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Hewlett-Packard"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP TouchSmart tm2 Notebook PC"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "1486"),
+		},
+	},
+	{ }
+};
+
 static ssize_t tablet_show(struct device *dev, struct device_attribute *attr,
 			   char *buf)
 {
-	int value = hp_wmi_get_tablet_mode();
+	int value;
+
+	if (dmi_check_system(hp_wmi_legacy_tablet_quirks)) {
+		value = hp_wmi_read_int(HPWMI_HARDWARE_QUERY);
+		if (value >= 0)
+			value = !!(value & BIT(2));
+	} else {
+		value = hp_wmi_get_tablet_mode();
+	}
 
 	if (value < 0)
 		return value;
-- 
2.43.0

