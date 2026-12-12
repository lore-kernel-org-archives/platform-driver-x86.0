Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106153;
	b=HiODVG2uSE3BuXxEHjDUdNKFaXaFF+XAZr2WwS28gL3XxmdVh3bEOboYg5L72vDvKQ8t
	 DTwzflizmbIPGqpcq4tJWhr3IGGYoP+YzJjY4XT4kYzEBeMJ83xtMcuHU5GdfZIwpLxy2
	 JFEhMN/Y3UbQSmDq8P7fJSzw/fhKQ9TRIm6FsOyHlH9Dbru3+KqlrhRBxXRU6REa8TSQB
	 +6nOfVCK81ycz0VL8dv0JldbmKL/4K56kIqLCenTD8hbxOYATg4pinjVWqs0yo7Qfl1Gr
	 FxTLDk9H1CmbU9dAykUkfy+Tgvp+QTdh3Pv3jPQnz7VvhjTOqD8gi8bVW4z4lpsXAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106153;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2pAzV5otPYXR6suaSEY+qDeEKESAi8bSF4TWoB5Y/1U=;
	b=zfNoEO7u8YYmvMTwFSm16BeCnN/pAOmw9cU7Hp04ApWU/wY0vwyWDqVBiWXVkXUK8/hK
	 bF+5bVDMCar/K0CV8HttVkEpkLFAayb0UsTTNxUcJ+UIesbZ2cug0PHXGPWSVapYooDo9
	 wHRAvmNRIbIJmohV1/Y81dG2X5A2VFQcza1pJi8HKlcOiK3r+v0kheUVHoYTm/gRNan3N
	 59U+F2gpY7hZy/yuLrF2C/Lg13tGfinrqb198WIvJgVLsbysO+XdpwlWyYj1yCiOQn5/Y
	 pyChFpiSBMmU8SEFdysbYmbvRMjtH8fEnoopUdU6ZoKqlRpElv0ytqlff6nlJK9viwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=vdwaa.nl;
	spf=fail smtp.mailfrom=vdwaa.nl;
	dkim=pass header.d=kpnmail.nl header.i=@kpnmail.nl header.a=rsa-sha256 header.s=kpnmail01 header.b=JVmfXIN9;
	arc=none smtp.remote-ip=195.121.94.184
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008D3606A325
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 20:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 008D3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kpnmail.nl header.i=@kpnmail.nl header.a=rsa-sha256 header.s=kpnmail01 header.b=JVmfXIN9
X-KPN-MessageId: e0c5e874-f667-11f1-98aa-005056994fde
Received: from smtp.kpnmail.nl (unknown [10.31.155.5])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id e0c5e874-f667-11f1-98aa-005056994fde;
	Sat, 12 Dec 2026 21:09:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=kpnmail.nl; s=kpnmail01;
	h=mime-version:message-id:date:subject:to:from;
	bh=2pAzV5otPYXR6suaSEY+qDeEKESAi8bSF4TWoB5Y/1U=;
	b=JVmfXIN9OByMksPwwBXjXlLtZEruAH6zUkt8bXvXVwaypL9mVr5lLBOyXKe3XKJXkLOMwt4okhmW7
	 B4bdAUIjoOefsEthYoIptgUHF079aPMFBFw1b8AtKnYItk6PYbr1rQ49kwgSr+Ut9JKuIqu9jR5qEp
	 oa+7B94pYD3hfDQQ=
X-KPN-MID: 33|hhEtaen3ug7M0il0NikQagwLnD9qgcHtty01vx3+MsrQZiMD5Ms1N+ZBnHxpIzq
 +oKBk8bD978E1lMchQC7r0IFB395Q1W2+DKhWAaL1YkQ=
X-KPN-VerifiedSender: No
X-CMASSUN: 33|4qxnAEtUCOIYAFTROjFoYKzaXdX+WKGwYsxHrES2lMdYVRuiRg6NhG9KlLGtgXI
 K+//8EbAwXgtWqw0+kVaKew==
Received: from natrium (77-171-66-179.fixed.kpn.net [77.171.66.179])
	by smtp.kpnmail.nl (Halon) with ESMTPSA
	id e0c188f4-f667-11f1-a96a-00505699b758;
	Sat, 12 Dec 2026 21:09:03 +0100 (CET)
From: Jelle van der Waa <jelle@vdwaa.nl>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	Jelle van der Waa <jelle@vdwaa.nl>
Subject: [PATCH 2/2] platform/x86: acer-wmi-battery: Enable health mode on more models
Date: Sat, 12 Dec 2026 21:08:59 +0100
Message-ID: <20261212200859.1240297-2-jelle@vdwaa.nl>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212200859.1240297-1-jelle@vdwaa.nl>
References: <20261212200859.1240297-1-jelle@vdwaa.nl>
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

[1] https://github.com/frederik-h/acer-wmi-battery/blob/main/MODELS.md
[2] https://github.com/frederik-h/acer-wmi-battery/issues/
[3] https://github.com/linuxhw/DMI

Signed-off-by: Jelle van der Waa <jelle@vdwaa.nl>
---
 drivers/platform/x86/acer-wmi-battery.c | 60 +++++++++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
index cced9fd95e59..a1c8841731d9 100644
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
@@ -327,6 +333,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-44P"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-58"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
@@ -339,18 +351,42 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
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
@@ -369,6 +405,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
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
@@ -393,12 +435,30 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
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

