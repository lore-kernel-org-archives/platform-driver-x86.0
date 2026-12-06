Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796519637;
	b=RrV8itiF9OvsgZ/SdC7bLRqy+K5IZR0X5WtcP3veE6N9H9gigzq1LQTeGg2fdG6OAiWl
	 cSizuMsdi8+dzC7kKRKvdxb8nljDxMpuqw70fQByx6iERKX3o4vd0ZLT7GPaWOZachjxL
	 ZTprjCUWyo+lePUbRC7WvboD2wst6Mp1qOtVm8WAlgjE0ZNyHJv2ndPsmG00nMj626WOZ
	 W7V9Y5gPDSCwloNQDv2+ozsbZDq37DP3FjQlzsrC3WRbD+dooMTswjgkb+OntTz4aHx64
	 9S7WLVLyRRkHklz5xG73YAPk7L6u9uv67z+ly0Vhx317HCHdurdq3dx8LgadsxKqCWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519637;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=Um2O9SCa1KYgZWWRUo1C18wp91IAgs/AFJ/bRDO11fs=;
	b=PjSGLAVdouxuWOqEFcOutxh4QJDyTELBw2dngQ2YyL8TZeWXEBtWSl1nw+RfouqMMZ5t
	 rorPGC+yMpSd513OsH4Ypn1vwYE+mANMytxEvFBb2pYGf4RyTHQRPiis6xxGfvhd9KBMV
	 C57IrxpoR+ZTB5VstsoCzEqWZvc3FazNMxIq9Jo1L84QtYRjJJUh4Tm7ZS2dCfj8t0EjZ
	 kGmWhRJZHBXrU8zns4odLwhKp04wJhb8PXUDFJfPpRh9ou+0iE8fPE0SqotZisieAO203
	 eeEwD84CFwvj45mXDH2O/O/jxHea8ttneO47YUrpBR6EPgcSR5DpITYRF3+cLXkPTXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rcpassos.me;
	spf=pass smtp.mailfrom=rcpassos.me;
	dkim=pass header.d=rcpassos.me header.i=@rcpassos.me header.a=rsa-sha256 header.s=purelymail1 header.b=FlkUEUpz;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=fK+BKK2S;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8F9606A31F
	for <platform-driver-x86@vger.kernel.org>; Sun,  6 Dec 2026 01:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rcpassos.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rcpassos.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rcpassos.me header.i=@rcpassos.me header.a=rsa-sha256 header.s=purelymail1 header.b=FlkUEUpz;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=fK+BKK2S
DKIM-Signature: a=rsa-sha256; b=FlkUEUpzHvxc1sEgax4juVkoHaGtYWE1xKwPWay3uTpC3uag5u+nW+A0YSaZaXlJD1cPA+FtZBkZmjfCVMb8aDbUl/OF5jbfArsi3HG8z/uSnfhKaW5OJz8A0ssMz1zcVfTHbWOZsqcsgfZQWQhsFQQALAI6XUUR0si/5ANEwbutnOKgZk5/umtxVqzRVU8iVUuvhsGMYxEyOtbUoYP3bY2a3IEkbi9gda54yv2o2bhZ0k+kMm9HheyuXuEgrDGMiCWeyIDPt7XXRP9Jys4+mUMEOT7gO72kzOWth3os6tUPMY1vqwv/SIvuQKDZJWh42xsnyWr0eovBQFFbHnSnag==; s=purelymail1; d=rcpassos.me; v=1; bh=mi0g2BbIFxC5PIPijY0wBrAGTTMHcc61rjkcG7gP6mI=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=fK+BKK2S+U3YjMa7Luxi6VEcMrgJrGhpppbPYF5w/fb6E89rpmcel0TzKiMbM8yyKU26o17a/v3WCHo1ZyGc+TpUMLyyuOAHwT+ygFT+YToqH05ORVit5OHin22Dx5O/masvxEuGOqPW7xDw+n5zUwQs8s77Lq06DUbqdo57MgaIFBKvgBBYSOjqgGTXqVtZuB6dBqmUG/qKxUmWOXcLcZjE3az2FcXqhyJH8AcoW+K2UMoXxZcSIDOYL6WxxyTUJbQQdSU3wJ8XpfH6O5j7WxYxo6L5xSY1zLWC9GhYYAvZrvVy/G2VQ6KTPQ8n0ihkAKq+EiLwE4Qdcofbnp83oQ==; s=purelymail1; d=purelymail.com; v=1; bh=mi0g2BbIFxC5PIPijY0wBrAGTTMHcc61rjkcG7gP6mI=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 45355:7809:null:purelymail
X-Pm-Original-To: platform-driver-x86@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 69155985;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 06 Dec 2026 01:13:43 +0000 (UTC)
From: Rafael Passos <rafael@rcpassos.me>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	peter@piie.net
Cc: Guilherme Ivo Bozi <guilherme.bozi@usp.br>,
	Rafael Passos <rafael@rcpassos.me>,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: acerhdf: Return -ENODEV silently on non-matching hardware
Date: Sat,  5 Dec 2026 22:13:48 -0300
Message-ID: <20261206011404.595867-1-rafael@rcpassos.me>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

When acerhdf is built in (CONFIG_ACERHDF=3Dy), its initcall runs on every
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
"please report" message can now get it by loading with verbose=3D1.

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
---

Hi!

I tested this on a Dell Pro 14 PB14250,
a HP ProBook x360 435 G7,
and a B850M (AsRock) desktop PC.

I also tried loading this module on a colleagues [1]
"acer nitro" laptop, and it kept returning
"bad argument", and it took us a while to figure out why.

I do not own an acer device.
It would be nice to have someone test this too :)

Thanks,

[1] and thanks Gui Ivo <guilherme.bozi@usp.br> :)


 drivers/platform/x86/Kconfig   |  2 +-
 drivers/platform/x86/acerhdf.c | 60 ++++++++++++++++++++--------------
 2 files changed, 37 insertions(+), 25 deletions(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 9ce384e0475ea..58b764bf63205 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -122,7 +122,7 @@ config BITLAND_MIFS_WMI
=20
 config ACERHDF
 =09tristate "Acer Aspire One temperature and fan driver"
-=09depends on ACPI_EC && THERMAL
+=09depends on ACPI_EC && DMI && THERMAL
 =09select THERMAL_GOV_BANG_BANG
 =09help
 =09  This is a driver for Acer Aspire One netbooks. It allows to access
diff --git a/drivers/platform/x86/acerhdf.c b/drivers/platform/x86/acerhdf.=
c
index 5ce5ad3efe694..ca62d0c589fd1 100644
--- a/drivers/platform/x86/acerhdf.c
+++ b/drivers/platform/x86/acerhdf.c
@@ -535,21 +535,11 @@ static int __init acerhdf_check_hardware(void)
 {
 =09char const *vendor, *version, *product;
 =09const struct bios_settings *bt =3D NULL;
-=09int found =3D 0;
-
-=09/* get BIOS data */
-=09vendor  =3D dmi_get_system_info(DMI_SYS_VENDOR);
-=09version =3D dmi_get_system_info(DMI_BIOS_VERSION);
-=09product =3D dmi_get_system_info(DMI_PRODUCT_NAME);
-
-=09if (!vendor || !version || !product) {
-=09=09pr_err("error getting hardware information\n");
-=09=09return -EINVAL;
-=09}
-
-=09pr_info("Acer Aspire One Fan driver, v.%s\n", DRV_VER);
+=09bool product_found =3D false;
+=09bool found =3D false;
=20
 =09if (list_supported) {
+=09=09pr_info("Acer Aspire One Fan driver, v.%s\n", DRV_VER);
 =09=09pr_info("List of supported Manufacturer/Model/BIOS:\n");
 =09=09pr_info("---------------------------------------------------\n");
 =09=09for (bt =3D bios_tbl; bt->vendor[0]; bt++) {
@@ -560,22 +550,27 @@ static int __init acerhdf_check_hardware(void)
 =09=09return -ECANCELED;
 =09}
=20
+=09/* get BIOS data */
+=09vendor  =3D dmi_get_system_info(DMI_SYS_VENDOR);
+=09version =3D dmi_get_system_info(DMI_BIOS_VERSION);
+=09product =3D dmi_get_system_info(DMI_PRODUCT_NAME);
+
+=09if (!vendor || !version || !product) {
+=09=09if (verbose)
+=09=09=09pr_err("error getting hardware information\n");
+=09=09return -ENODEV;
+=09}
+
 =09if (force_bios[0]) {
 =09=09version =3D force_bios;
-=09=09pr_info("forcing BIOS version: %s\n", version);
 =09=09kernelmode =3D 0;
 =09}
=20
 =09if (force_product[0]) {
 =09=09product =3D force_product;
-=09=09pr_info("forcing BIOS product: %s\n", product);
 =09=09kernelmode =3D 0;
 =09}
=20
-=09if (verbose)
-=09=09pr_info("BIOS info: %s %s, product: %s\n",
-=09=09=09vendor, version, product);
-
 =09/* search BIOS version and vendor in BIOS settings table */
 =09for (bt =3D bios_tbl; bt->vendor[0]; bt++) {
 =09=09/*
@@ -583,17 +578,34 @@ static int __init acerhdf_check_hardware(void)
 =09=09 * IDs start with the strings of BIOS table entry
 =09=09 */
 =09=09if (strstarts(vendor, bt->vendor) &&
-=09=09    strstarts(product, bt->product) &&
-=09=09    strstarts(version, bt->version)) {
-=09=09=09found =3D 1;
-=09=09=09break;
+=09=09    strstarts(product, bt->product)) {
+=09=09=09product_found =3D true;
+=09=09=09if (strstarts(version, bt->version)) {
+=09=09=09=09found =3D true;
+=09=09=09=09break;
+=09=09=09}
 =09=09}
 =09}
=20
+=09if (!product_found && !force_bios[0] && !force_product[0] && !verbose)
+=09=09return -ENODEV;
+
+=09pr_info("Acer Aspire One Fan driver, v.%s\n", DRV_VER);
+
+=09if (force_bios[0])
+=09=09pr_info("forcing BIOS version: %s\n", version);
+
+=09if (force_product[0])
+=09=09pr_info("forcing BIOS product: %s\n", product);
+
+=09if (verbose)
+=09=09pr_info("BIOS info: %s %s, product: %s\n",
+=09=09=09vendor, version, product);
+
 =09if (!found) {
 =09=09pr_err("unknown (unsupported) BIOS version %s/%s/%s, please report, =
aborting!\n",
 =09=09       vendor, product, version);
-=09=09return -EINVAL;
+=09=09return -ENODEV;
 =09}
=20
 =09/* Copy control settings from BIOS table before we free it. */
--=20
2.55.0

