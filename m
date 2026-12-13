Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797196947;
	b=bupg1eyE31Dph5sGCkY6DIxl2AWIb3NO6IFXL+eafkKkyjBcwi/YQ5+iYig8Fa3dNrSX
	 xH8Y9YziVidmficPGuACg4fhcIHez/C4/sT0IuYrrYFtu8gy4Nilp43TNpLmXx6QoAt7P
	 BKLjLFCSCy3jShu9Xf1ch270qOBz3/uPYeRkzhzIPKcxA6TGsx1QpebcC/JtlfRqfzQAj
	 wbjUTE1FQvMyEjIOn+0GCkbLD/1fPuiOa8XjYbHMkgDxT/dgI4tQStbQ/M4rjDtS1OjOG
	 GooFyvrocp5PwnVoFhsOJPUpXmQBG8fbpMeK+cKox+cHi11UA8aAL1za/NFQ/JXXfBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196947;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CthC73TJ+2amUGPkXcEivABcatXkUhft8xdgyEtGhVY=;
	b=O4FvmxMVnw0IIYVJY6K/7eFW6VrDJQSo9nM43jxpi9GpE5/bA84/a4VfKvQBi49lKhos
	 Wv4rPVWOgZlzPpdZ2kkOL4iCXHG/1LvJSH2RSIzOJYO7xy3SOr0UMTa6x81qcaUau7tut
	 7NtLsI2f+QTyeaShApoufoCf5STNAlv5DVeNBc0TV5qsE3b/5fVex8gr7U1ue7+oRTDsr
	 /xfL4e/+qTqXUOk8klxVvPZc9OdGfOSL/+wJkbzoGgf2U7yxVeCrH99vtU3lbf8N6hUCz
	 hKnmdjFg1Bc9PhUJ0kE2S6oe8+Nky3QdsApvTjizoO5NW8Id0yht3ZJN/+0dg/ZkypQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThjQuX8U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4BF606A31D;
	Sun, 13 Dec 2026 21:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThjQuX8U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797196947;
	b=0fDAXZB913JLEs5/SONzdc4P3uAiVPJT+E62yFq2kZrAJjTOMZgnELvcF54nWnumRXdi
	 ckcTI8xj0fB/2/CCTG8+r0pv0ghKufr5vR6RV0A1a6MMHeLAFFcRp64tkToi0NYwh1xAr
	 QKHW93x3X4H5QTEqq0vhiM7L8qc/zOro3bieiOe9aeE3AngiCWFoq7K67LdXhx37pom/D
	 GDPIAkjVjVd1Zf6PCdIXQyOZrRGSBkm/X2HA8fWwOSVU9IZeHkUzfCAleFc2KbcQzBsuA
	 jzXhl3b/bazv8gQmrdaIiv9TZhpYCXN1fD2F424LpFcZN1mrhjWVGee1rSOFGb8tihQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196947;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CthC73TJ+2amUGPkXcEivABcatXkUhft8xdgyEtGhVY=;
	b=t/CO3XZvPodnjpppu1JRohckKq0zC5MVGobSS2h/ir3lZk9y6livWAEJdM4LDdRL4mfY
	 Rl1sTeuMPdlevJ+fF3+FgPWmNizpv4kxbCddNKqgna/WRqQsIqvZFwmcXMPiAWwFHL9cA
	 OZ2HyqMgwEizsLZYkGbO43lfrOZEt26Fx5hSJBzFwRC1CUy57pX4IWyJBHXe1Z9LP+49I
	 isgUU0KJMwTZZ8BEOtVkuwODLyb+Reivg8iDisvKrBhmKbEgTgxsKd+w1SXfleos2VMQ4
	 wYNDgnyulIFBWll4KWCeNBs7iyg8YnmWd+gfrAbk6pDa88i35DrxV9szRKa0xJIzvWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A50C1F00936;
	Sun, 13 Dec 2026 21:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797196947;
	bh=CthC73TJ+2amUGPkXcEivABcatXkUhft8xdgyEtGhVY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ThjQuX8UI5RafSItESavIXLV7Ke9zIrYPx83honn5XAlZ4G3AjRVjVgjO4s0xJCuE
	 iwnmOYs7JdgQBxHiRXcp7owD4NwvV6AHf/OmyszvINI6eVT4llAU8e4AbJbFuEQ+qR
	 /+CpeZUMjCRhpERywnKsnF1JaBznLl9PlRJkc3NJgt9er+A5iFpWUlU7kaCVLZASp9
	 3XJCESYKzxAadpIMQNWbUcHeS3z9hvvE1HdnO/Ccka+K6PlUeOmKyOOZOfhw7/0ebx
	 Eh9Rv6Yf8Owb04vXSDIPp69272zr5u6DERtm4iRflzO9pZeGM6+uvAbL9Pb9iSm//c
	 QJKKNsIZo0rPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2EDB3536EF;
	Sun, 13 Dec 2026 21:22:26 +0000 (UTC)
From: Oscar Smith via B4 Relay <devnull+oscar.smith.juliahub.com@kernel.org>
Date: Sun, 13 Dec 2026 14:22:24 -0700
Subject: [PATCH] platform/x86: int3472: Fix probe failure after unbind or
 module reload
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
Message-Id: <20261213-os-int3472-reprobe-v1-1-324646831521@juliahub.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgNtahW8ijhUjZqllVREEO9uc
 XzD/w9kVuEMffWA8iVZUiywdQXzHuLGKEsxkKHWknWYMko8XdMRKh+aJkZPwXlDa7A8QQkP5VX
 ufzqM7/sBk1Uj2GQAAAA=
X-Change-ID: 20261213-os-int3472-reprobe-52a3502fa1eb
To: Daniel Scally <dan.scally@ideasonboard.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-media@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Oscar Smith <oscar.smith@juliahub.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797196945; l=3631;
 i=oscar.smith@juliahub.com; s=20261213; h=from:subject:message-id;
 bh=EgwwgAlg+xdac0GzUmeu2k07APSiczjITMJkqKBm8z8=;
 b=gteSYU10DJ2/GWwijSOk2KwrXiirWWcTI2PVfYfgmWRK863aC+zKpGRxG8H5CoGpJSM3zIoEu
 KF2iUOti+T2Cnz32r1uPFmbWE/cn8a0OB/DlPuZ/X9phA2BbASTYmwX
X-Developer-Key: i=oscar.smith@juliahub.com; a=ed25519;
 pk=JogIqI8quZIakpCx2B3xaXB9p2IA9is1mnENqZxpegk=
X-Endpoint-Received: by B4 Relay for oscar.smith@juliahub.com/20261213 with
 auth_id=1864
X-Original-From: Oscar Smith <oscar.smith@juliahub.com>
Reply-To: oscar.smith@juliahub.com
Content-Transfer-Encoding: 7bit

From: Oscar Smith <oscar.smith@juliahub.com>

skl_int3472_get_sensor_adev_and_name() finds the sensor with
acpi_dev_get_next_consumer_dev(), which only searches acpi_dep_list.
int3472-discrete's first probe calls acpi_dev_clear_dependencies(),
which frees the sensor's acpi_dep_list entry. Every later probe of the
same INT3472 device therefore fails with "INT3472 seems to have no
dependents." until the next reboot.

Besides unbind/bind and module reload, this breaks the camera on the
Dell XPS 14 DA14260 (Panther Lake). The sensor's power GPIO is on a USB
bridge (usbio) that sometimes re-enumerates, and INT3472 then has to be
probed again to pick up the new GPIO chip.

Instead, find the sensor by walking the namespace for the first device
whose _DEP lists the INT3472, which is the same device the first probe
used to get from acpi_dep_list.

Tested on that laptop with this change applied to 7.2.15. Reloading the
unpatched int3472-discrete module leaves INT3472:00 and INT3472:01
unbound with "seems to have no dependents." With this change both bind,
and the ov08x40 sensor binds and powers up again. Recovering the camera
after a usbio re-enumeration also needs ipu-bridge's software nodes to
be restored, which is a separate issue.

The patch was written with the help of an AI coding assistant (Claude,
claude-opus-5-5) and reviewed and tested by me.

Signed-off-by: Oscar Smith <oscar.smith@juliahub.com>
---
skl_int3472_fill_clk_pdata() in tps68470.c also uses
for_each_acpi_consumer_dev() and has the same problem when probing
again. I have no TPS68470 hardware to test a fix on, so this patch
leaves it alone.
---
 drivers/platform/x86/intel/int3472/common.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/intel/int3472/common.c b/drivers/platform/x86/intel/int3472/common.c
index 6dc38d5cbd0b..aa664938a1c4 100644
--- a/drivers/platform/x86/intel/int3472/common.c
+++ b/drivers/platform/x86/intel/int3472/common.c
@@ -54,16 +54,40 @@ int skl_int3472_fill_cldb(struct acpi_device *adev, struct int3472_cldb *cldb)
 }
 EXPORT_SYMBOL_NS_GPL(skl_int3472_fill_cldb, "INTEL_INT3472");
 
+struct skl_int3472_dep_ctx {
+	acpi_handle supplier;
+	struct acpi_device *consumer;
+};
+
+static acpi_status skl_int3472_find_consumer(acpi_handle handle, u32 level,
+					     void *data, void **ret)
+{
+	struct skl_int3472_dep_ctx *ctx = data;
+
+	if (!acpi_device_dep(handle, ctx->supplier))
+		return AE_OK;
+
+	ctx->consumer = acpi_get_acpi_dev(handle);
+	return ctx->consumer ? AE_CTRL_TERMINATE : AE_OK;
+}
+
 /* sensor_adev_ret may be NULL, name_ret must not be NULL */
 int skl_int3472_get_sensor_adev_and_name(struct device *dev,
 					 struct acpi_device **sensor_adev_ret,
 					 const char **name_ret)
 {
 	struct acpi_device *adev = ACPI_COMPANION(dev);
+	struct skl_int3472_dep_ctx ctx = { .supplier = adev->handle };
 	struct acpi_device *sensor;
 	int ret = 0;
 
-	sensor = acpi_dev_get_next_consumer_dev(adev, NULL);
+	/*
+	 * acpi_dev_get_next_consumer_dev() would find nothing when probing again,
+	 * because our first probe meets the dependency and the entry is freed.
+	 */
+	acpi_walk_namespace(ACPI_TYPE_DEVICE, ACPI_ROOT_OBJECT, ACPI_UINT32_MAX,
+			    skl_int3472_find_consumer, NULL, &ctx, NULL);
+	sensor = ctx.consumer;
 	if (!sensor) {
 		dev_err(dev, "INT3472 seems to have no dependents.\n");
 		return -ENODEV;

---
base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
change-id: 20261213-os-int3472-reprobe-52a3502fa1eb

Best regards,
-- 
Oscar Smith <oscar.smith@juliahub.com>


