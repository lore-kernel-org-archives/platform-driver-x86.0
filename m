Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.81.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459833;
	b=Wj0GbUfIFTTgdIMrfWXPadznMZyShGwc+hr0Quesf9CX9YHX2X8Nw0E0cL0NIrUhSZwi
	 i8SuR5VxNs00Lr7fyyGatCuZ+KNDXZ9QxUC9vc5Suqkp8eWCGPaSMR3+f8SVR5jyPPgmS
	 D9ZREmVyWtDCPkGoCdMdCk5cmmX7DdQ1K7cmDlWCOmz07oMx+oarsqFz2cPB2YItQ5bT/
	 1m1/HFOhfrWVKFOhJ1w4Lp9BSwEyFauu0AFsM/DS40n5LmbtaGI+bcl+g7k/wMpuw1nYF
	 t49C4MRJvqtNL+twzVadVorze2er88MdPAF6n4HJiYJ8JlozlO2oZpcKhGD501/Im7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459833;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=mvfyFZqTVHTnBO5sOrQrcO6RFC7FTiFr8d/YDRJqZ7g=;
	b=BWVrXs+zaAsabgBjJwVzWIst56P/R+6nkaeOl/yxnlMu6MQ+ynBCG/vX3sX0r8MLxsTY
	 dtyLt4n8Y78v7KwcrjVYKENw00ZnrtkjBBYUBzuRC46+nY0/hlPi+hjTe7YCDQW7LUnpB
	 9OPLO991UDbqy5SZ4afgnK7QAo0lzx2ImARCCGTdOq3XS4Kj9Q6mQ1kIzUFOyoMjnSQyx
	 B6/Fuofb/6I96vS5TIZNwKypDp5+C6fa+wxooMr0XI6nh79uXu6KZSeNmB830yFDziJom
	 staaqUy25lNB78TFomT9WS4cXq0nSzcI06s/gSfUf8h461CcpnbU4G3z3gTcwe7XSSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=piie.net;
	spf=pass smtp.mailfrom=piie.net;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=NYS4va75;
	dkim=pass header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b="sNd1/FAa";
	arc=none smtp.remote-ip=92.204.81.45
Received: from sxplsmtpa04-04.prod.sxb1.secureserver.net (sxplsmtpa04-04.prod.sxb1.secureserver.net [92.204.81.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87932606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 22:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87932606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=piie.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=piie.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=NYS4va75;
	dkim=pass (2048-bit key, unprotected) header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=sNd1/FAa
Received: from localhost ([109.90.180.58])
	by :SMTPAUTH: with ESMTPSA
	id dxPJxuVpzzOHydxPMxYyDA; Wed, 16 Dec 2026 22:23:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver1; t=1797459818;
	bh=mvfyFZqTVHTnBO5sOrQrcO6RFC7FTiFr8d/YDRJqZ7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NYS4va755aOqJGn9XLfX02pxI+ee4LuBnQNIpG4CQjL1kyqz9WgizttVcjK28kCyI
	 8a9bR8Xo21wzYqorBL4AEMvPiPEZ728M5QUm1vW+du+r7CW6ckKjUgNTZp3SnCEn5q
	 MsdNdqgb6vs5xzl8SXUm5axyoLVS0tjUOEaQb29IIrhaArCwLdCDwYIdZeUImDxB9c
	 vD6ExHffGQyFoRAr2B6F5N54C/ozR8SMYDxzmig/oPrgxj1HCsrJe6urhi/y+hB9nm
	 K5g9+9xlSA/khevith7tqYbAPCTrzdN8j2D8PtRNQ0Y5xlqLhBJMDDHK676LnLBsSf
	 obi04tcxU/gzQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=piie.net;
	s=secureserver1; t=1797459818;
	bh=mvfyFZqTVHTnBO5sOrQrcO6RFC7FTiFr8d/YDRJqZ7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sNd1/FAaKOt+nv0SuHnwHtVrzqywMz/+AwBgcLXYuiNB87Q+Fl+V2Tw91i0NJCnDE
	 bIUtvC270dgpe8uAtwepJ8WiKnJ6eCVRg6yxBp67rs44/mdVZrDHbbPgY7WInUU/0o
	 MlPk+uNDvASh9ee4Jd3uImu2adjN/uWWA9F3t+Y6WPxbyl8qFwnoW9W38U+nYsCPwn
	 b2sfub8lCA/1r2BvrRf1Bd9oeWLOS5Mt1rNyKkp5wX3t6aZgfgZ6jrVgrAe5NTEfBO
	 vGSih6Vyrw9CKmBEWFR62/WQN9n83i/qoW44Xtusj2CbWluE9Y4+yQN7jjDORlvGK/
	 VXIoD0NvTSUfQ==
X-CMAE-Analysis: v=2.4 cv=avsnmiZV c=1 sm=1 tr=0 ts=6b230f69
 a=ujCVow8R4Y5jPCx6COW8WA==:117 a=ujCVow8R4Y5jPCx6COW8WA==:17 a=t3YNmgBSAAAA:8
 a=a2ZSgOErw5ENmdnQHwQA:9 a=ctH_qozkpUrkr3SVbfwb:22
Feedback-ID: 74058cf8b74c567cc2994dd63cb37b33:piie.net:ssnet
X-SECURESERVER-ACCT: peter@piie.net
From: Peter Kaestle <peter@piie.net>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	rafael@rcpassos.me
Subject: [PATCH 7/7] platform/x86: acerhdf: Return -ENODEV silently on non-matching hardware
Date: Wed, 16 Dec 2026 23:22:36 +0100
Message-ID: <20261216222238.58175-8-peter@piie.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216222238.58175-1-peter@piie.net>
References: <20261216222238.58175-1-peter@piie.net>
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
X-CMAE-Envelope: MS4xfPlPK+GLjW4C35IriwQek1yOe7CkNuDVtxQcDV1RmSWZ4JW2y2bm1JI6+7mqFR+BIugOcA23RxJf7+cUzPJurKL91IHWo6BlznTBmDQrzGiO8zDQHcgK
 cN1+Q/JBp/C8rGx9sUF9sZIoEImXsWIS3jeArkr6+YpF+088I6TTXJeG9P5Qg+xHfpvjv1ThNkNLFRU6X24B80BMiHlVOeRItyLnzuEqgPKCUNrD9ae2xCjZ
 wyDna1uSrBONEnFuP2rk2G4KxOHCrpTWId/gR//4+iMJGpiZbzTSM+LFes5CFjVn

From: Rafael Passos <rafael@rcpassos.me>

When acerhdf is built in (CONFIG_ACERHDF=y), its initcall runs on every
x86 machine, not only on Acer netbooks.
The MODULE_ALIAS("dmi:...") entries limit only udev autoloading of
the module, so they give a built-in driver no protection.
acerhdf_check_hardware() prints the driver banner and then
rejects the machine with an error that asks the user to report it:

 acerhdf: Acer Aspire One Fan driver, v.0.7.0
 acerhdf: unknown (unsupported) BIOS version Dell Inc./Dell \
             Pro 14 Plus PB14250/2.18.1, please report, aborting!

On a machine from another vendor nothing should be reported.
The message is a false positive: it shows up in error-level
log scans and invites bug reports that cannot be acted on.

Fix this by splitting the bios_tbl lookup into two steps.
The first checks whether the vendor and product match
a table entry; the second also checks the BIOS version.
If the vendor and product do not match, the machine is not one this
driver handles, so return -ENODEV without printing anything.
-ENODEV is the error code the driver core and modprobe treat
as "hardware not present".
The previous -EINVAL implied the user had passed a bad argument.

The banner and the "forcing ..." and "BIOS info" messages move after
the lookup so that they appear only when the driver is actually
considering the machine.

Keep the "unknown (unsupported) BIOS version ... please report" error
for a supported model running a BIOS version that is not in the table.
That report is still useful to find BIOS versions missing from the tbl.
It now returns -ENODEV as well, since the hardware is also unusable.

Do not take the silent path when
force_bios, force_product or verbose is set.
The user asked for the driver explicitly in those cases and
needs to see why it refused to load.
Users of an Acer model missing from bios_tbl who want the
"please report" message can now get it by loading with verbose=1.

Handle list_supported before reading DMI.
Listing the table does not depend on the running machine,
so it should not fail when DMI data is missing.

When the DMI strings are missing, the driver cannot identify the
machine, which might not be error worth logging.
Return -ENODEV and log the error only when verbose is set.

Add "depends on DMI" to Kconfig.
Without DMI, dmi_get_system_info() always returns NULL,
so the driver can never bind.
The dependency avoids offering a driver that cannot work.

Signed-off-by: Rafael Passos <rafael@rcpassos.me>
Signed-off-by: Peter Kaestle <peter@piie.net>
---
 drivers/platform/x86/Kconfig   |  2 +-
 drivers/platform/x86/acerhdf.c | 62 ++++++++++++++++++++--------------
 2 files changed, 38 insertions(+), 26 deletions(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 9ce384e0475e..58b764bf6320 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -122,7 +122,7 @@ config BITLAND_MIFS_WMI
 
 config ACERHDF
 	tristate "Acer Aspire One temperature and fan driver"
-	depends on ACPI_EC && THERMAL
+	depends on ACPI_EC && DMI && THERMAL
 	select THERMAL_GOV_BANG_BANG
 	help
 	  This is a driver for Acer Aspire One netbooks. It allows to access
diff --git a/drivers/platform/x86/acerhdf.c b/drivers/platform/x86/acerhdf.c
index 67a347dea707..33953d195bb1 100644
--- a/drivers/platform/x86/acerhdf.c
+++ b/drivers/platform/x86/acerhdf.c
@@ -37,7 +37,7 @@
  */
 #undef START_IN_KERNEL_MODE
 
-#define DRV_VER "1.0.3"
+#define DRV_VER "1.1.0"
 
 /*
  * According to the Atom N270 datasheet,
@@ -542,21 +542,11 @@ static int __init acerhdf_check_hardware(void)
 {
 	char const *vendor, *version, *product;
 	const struct bios_settings *bt = NULL;
-	int found = 0;
-
-	/* get BIOS data */
-	vendor  = dmi_get_system_info(DMI_SYS_VENDOR);
-	version = dmi_get_system_info(DMI_BIOS_VERSION);
-	product = dmi_get_system_info(DMI_PRODUCT_NAME);
-
-	if (!vendor || !version || !product) {
-		pr_err("error getting hardware information\n");
-		return -EINVAL;
-	}
-
-	pr_info("Acer Aspire One Fan driver, v.%s\n", DRV_VER);
+	bool product_found = false;
+	bool found = false;
 
 	if (list_supported) {
+		pr_info("Acer Aspire One Fan driver, v.%s\n", DRV_VER);
 		pr_info("List of supported Manufacturer/Model/BIOS:\n");
 		pr_info("---------------------------------------------------\n");
 		for (bt = bios_tbl; bt->vendor[0]; bt++) {
@@ -567,22 +557,27 @@ static int __init acerhdf_check_hardware(void)
 		return -ECANCELED;
 	}
 
+	/* get BIOS data */
+	vendor  = dmi_get_system_info(DMI_SYS_VENDOR);
+	version = dmi_get_system_info(DMI_BIOS_VERSION);
+	product = dmi_get_system_info(DMI_PRODUCT_NAME);
+
+	if (!vendor || !version || !product) {
+		if (verbose)
+			pr_err("error getting hardware information\n");
+		return -ENODEV;
+	}
+
 	if (force_bios[0]) {
 		version = force_bios;
-		pr_info("forcing BIOS version: %s\n", version);
 		kernelmode = 0;
 	}
 
 	if (force_product[0]) {
 		product = force_product;
-		pr_info("forcing BIOS product: %s\n", product);
 		kernelmode = 0;
 	}
 
-	if (verbose)
-		pr_info("BIOS info: %s %s, product: %s\n",
-			vendor, version, product);
-
 	/* search BIOS version and vendor in BIOS settings table */
 	for (bt = bios_tbl; bt->vendor[0]; bt++) {
 		/*
@@ -590,17 +585,34 @@ static int __init acerhdf_check_hardware(void)
 		 * IDs start with the strings of BIOS table entry
 		 */
 		if (strstarts(vendor, bt->vendor) &&
-		    strstarts(product, bt->product) &&
-		    strstarts(version, bt->version)) {
-			found = 1;
-			break;
+		    strstarts(product, bt->product)) {
+			product_found = true;
+			if (strstarts(version, bt->version)) {
+				found = true;
+				break;
+			}
 		}
 	}
 
+	if (!product_found && !force_bios[0] && !force_product[0] && !verbose)
+		return -ENODEV;
+
+	pr_info("Acer Aspire One Fan driver, v.%s\n", DRV_VER);
+
+	if (force_bios[0])
+		pr_info("forcing BIOS version: %s\n", version);
+
+	if (force_product[0])
+		pr_info("forcing BIOS product: %s\n", product);
+
+	if (verbose)
+		pr_info("BIOS info: %s %s, product: %s\n",
+			vendor, version, product);
+
 	if (!found) {
 		pr_err("unknown (unsupported) BIOS version %s/%s/%s, please report, aborting!\n",
 		       vendor, product, version);
-		return -EINVAL;
+		return -ENODEV;
 	}
 
 	/* Copy control settings from BIOS table before we free it. */
