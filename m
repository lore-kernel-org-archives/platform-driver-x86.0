Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281731;
	b=AsfE1EEZ5HllZNLrXkTAssaUj2usu5KouWTXKKLBiVIGuvW9oQ9PE8VVw7TghswrP0sJ
	 OiHYU15S4ugeKq/F6LEiAVOwd2FBD/bv/Rde5SndzRuNtgqZH0XLHVY57+LbR5BcKoRTY
	 R7gprPQ2QLYECHt5E6Kf2UgBt+A2LRHu4PN61bHPIOWRrfKL0zBR2yYTPyb8d8NiKYEy1
	 BXjvGOtY6njiAn8G5m+X9noSf8scmPRuoFNWdENPoJlsGytzcm/iGg2HpWlpnsyVkETuh
	 sIER6kdtQtsbuv8COy164NtFNdV02L8lMrLGsiCsHjEK5RBzDUsPbXEVhm8E20ymFLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281731;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P8MfLWD1QXHcuYG+YWwCaIWWKkJp8svhgPASinYgR8U=;
	b=ByD9S74p0l9Z+Bz205lJbm8cvO32agzsno3X+pAxiFHkONPDf0LoZH4WaBLX86qULV59
	 tM1VHNt6K1Ibi8ApyBZct7kIFU6EYfeHJS2nndgWjygDU6fr5f254XbeZNWfX7+ZqEWtk
	 VbfEOOHWCltP4+rcFkNVu4Bd111dbzIy7AEW0arTH9LqLdyFuEv85VpGL56QY77QQtDra
	 dBDFa0ZH2TyTp+BhvghAN4ErEhJSpsOSWbupkCbxjZFCEeAO+2EtGvUww0Bsnn6GoNlFL
	 UbG1MWoTM1EWdS+HOhgqC3IOpDEZt8tDMVspcZIMLXZ4urAFnZl7WJvLtzZ4zzrdKsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=vdwaa.nl;
	spf=fail smtp.mailfrom=vdwaa.nl;
	dkim=pass header.d=kpnmail.nl header.i=@kpnmail.nl header.a=rsa-sha256 header.s=kpnmail01 header.b=QHSzHOrA;
	arc=none smtp.remote-ip=195.121.94.183
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70747606A332
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 20:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70747606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kpnmail.nl header.i=@kpnmail.nl header.a=rsa-sha256 header.s=kpnmail01 header.b=QHSzHOrA
X-KPN-MessageId: b0bf8689-f800-11f1-8e60-005056992ed3
Received: from smtp.kpnmail.nl (unknown [10.31.155.6])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id b0bf8689-f800-11f1-8e60-005056992ed3;
	Mon, 14 Dec 2026 21:55:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=kpnmail.nl; s=kpnmail01;
	h=mime-version:message-id:date:subject:to:from;
	bh=P8MfLWD1QXHcuYG+YWwCaIWWKkJp8svhgPASinYgR8U=;
	b=QHSzHOrArx6fb67AYkbZikkjFeL3HlmhzVuozEl4rvF0vGe4622fV3TwmGdeizYluaA9zhbj+bpIY
	 qr8meZeBTMelcsVb7LUkPe0zEzRNYosCFis35paTDh51JydX+OiLm6pv/Tn3u7yG1Udwh5ugoKtbjM
	 mJBySzPBzGYrF5BM=
X-KPN-MID: 33|E5K2zOnWucD8Tutm7ktDO95Vh0obJTwjejWpdTpKp7+qHR6TsFS6JbUs3Z6HISj
 n5LdOY7fO4ZsCASK9SSKdbhb+9fciY7wJzYQTy6S5jWY=
X-KPN-VerifiedSender: No
X-CMASSUN: 33|TwS2VRFj5xyBiiVf2Aj1pD7TciC+IcC2FUuvU1zCVOKksyGuweIK9xIVeQ4A0rF
 k9npIKwr2pF4snYerbhSVsg==
Received: from natrium (77-171-66-179.fixed.kpn.net [77.171.66.179])
	by smtp.kpnmail.nl (Halon) with ESMTPSA
	id b09f2c6e-f800-11f1-b1f1-00505699772e;
	Mon, 14 Dec 2026 21:55:27 +0100 (CET)
From: Jelle van der Waa <jelle@vdwaa.nl>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	Jelle van der Waa <jelle@vdwaa.nl>
Subject: [PATCH v2] platform/x86: acer-wmi-battery: Enable health mode on more models
Date: Mon, 14 Dec 2026 21:55:21 +0100
Message-ID: <20261214205521.1107451-1-jelle@vdwaa.nl>
X-Mailer: git-send-email 2.56.1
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

The health mode allowlist was based on the list of working models in the
out-of-tree driver's MODELS.md [1], while its GitHub issue tracker [2]
has many more reports of charge limits working on other models.

Add the models for which at least two separate issue reports exist. The
product names were checked against the DMI data collected by the Linux
Hardware Project [3].

The existing "Aspire A315-58G" entry is relaxed to "Aspire A315-58" to
support both variants.

[1] https://github.com/frederik-h/acer-wmi-battery/blob/main/MODELS.md
[2] https://github.com/frederik-h/acer-wmi-battery/issues/
[3] https://github.com/linuxhw/DMI

Signed-off-by: Jelle van der Waa <jelle@vdwaa.nl>

---
v2:
- Relax existing "Aspire A315-58G" DMI match
---
 drivers/platform/x86/acer-wmi-battery.c | 56 ++++++++++++++++++++++++-
 1 file changed, 55 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
index cced9fd95e59..7cf93816aa0b 100644
--- a/drivers/platform/x86/acer-wmi-battery.c
+++ b/drivers/platform/x86/acer-wmi-battery.c
@@ -315,6 +315,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-510P"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-23"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
@@ -330,7 +336,7 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
-			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-58G"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-58"),
 		},
 	},
 	{
@@ -339,18 +345,42 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-59"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A515-45"),
+		},
+	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A515-47"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A715-42G"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A715-51G"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro ANV15-51"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN515-44"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
@@ -369,6 +399,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN517-54"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PH315-53"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
@@ -393,12 +429,30 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 			DMI_MATCH(DMI_PRODUCT_NAME, "Swift SFE16-44"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Swift SFG14-71"),
+		},
+	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Swift SFG14-73"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "Swift SFG16-72"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Swift SFX14-41G"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
-- 
2.56.1

