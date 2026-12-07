Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663052;
	b=yF/5I5cS/9RFunlSzkRsF5kXQTYsPHhyDXPMVfWUpuNUibSzjsZART5qanwG1LfLFrrf
	 87YqrxGZNyo8+gbbFktMjWbNHXQmRnE63BllHJ8r8oOwGJ0dDAerbKmFqglas0JhEJ2Fj
	 Mp6sQyU+mjqzp9Z3JqIV+8Gtv4KVoZlnNONHUuSF4BZ+/EcS/xCRUpvMS+BBjoMKM4pXs
	 qGRwmKjUsGqeSEXE5CfeU/ehwkxuCgINTzePTPWvKMeWjAW2eRYxthEDoxG6lpx2gsGqf
	 fgvRPrHWWp9PpTW0KWbrWLUILGwkucBIV3ePWlIP2X9OYQP4KA6MCQ3mfq61i59Qsig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663052;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Q7O70wdjik1f3XbaV2UlfRvR56p+iw9mE468troD5Xw=;
	b=wGSzh5MoME1wv6K0J8J7U/3Ceh5HY2DzO8GskvdzRq3l/dbsa/O/V+bMC3EJk514HI0N
	 rbN28nh7RnWAdWzzRnSXnwCTocjn5MmD6zVay1W7qfhE3X9RzsdJj4TrP/FuiVGEq5T4O
	 h6dLGYoaWMLWdnf4XmcGFvy0PCviKBVEyq7ZpdZjc4qLQNOGwjLIum33wafXdFWEEeo3q
	 tIPpXa16ii+KT7kFckByulfWghgQRZP0C7NGkTXcbePkvnNSsfzHJfIDz4vOx+AsZRZD8
	 wbRtWZ2YFBZdmQbF7nRdZ1ehThZS8Gvz7dhCnoQgwzLgNFdccER/z4i2bW0D8evpYmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=SAmKQyAC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=d7sWJiVt;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F01606A326
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 17:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F01606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=SAmKQyAC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=d7sWJiVt
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 739477A02DF
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 12:04:10 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 12:04:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796663049; x=
	1796749449; bh=Q7O70wdjik1f3XbaV2UlfRvR56p+iw9mE468troD5Xw=; b=S
	AmKQyACVlylIjv9FzZ2+38eyOpcuUNp6VAW9jL5jy4LSmK1+vuTmv9bVi7KaEXD1
	YsT/pSaLMxY8AJx9UfSR409X7CHgfYQBaSbzt/+PM/rMsxuc9NlWMo2PqsOne6RL
	SZXLS8P6W/oNpr57WwzC9w18rDTYmVhapTh4QSujPVtchFxcmDzllgyDrn4xavPq
	cktPCVar7LaCzIPDgdvEQvG/kBxMC5PfusDsODFqVfdlWso4Znxt0Z2zRyu+C9dk
	vGfzCyOexV8i7VH+kZJseF+esZheSBklH8d1wm0c31sLF7vnufRiUy0FnOO8RQqM
	S72KEtn0qWaht8hYNy1mw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796663049; x=1796749449; bh=Q
	7O70wdjik1f3XbaV2UlfRvR56p+iw9mE468troD5Xw=; b=d7sWJiVt9CocEIjGW
	deLRC/BNMUx7ig2AZjQZEXm3MEka1Q9z024CkUoNWQkOEESJ/6dNgQMNWRSkYutj
	L3WrX2DLiEObhKsKTO7cdRk+0sRhz38LbzlNXtSM7sHWb/0FxLE7R4XhtOFRMCtz
	KAyh4Vb4awmP0zNt5LOXrG9IReeKdHbYsFS3VQzhXnMoqayTPDyntBjPDqWl9lef
	PwJsJ1P+GLVVc7u35gZCJbzcq+0HRN77igZymfdq6xBE4I3Ja8lZSBw5a/h2q+Ej
	iWG7Q90ANVzlCfHuygtGhRkzQOs9GIDYdsIkZP8wNWpF7OaT6Hp1IGsRsTPD7dL7
	wR1pw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796663049; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:Dze9ZYQxh1SMnkxUCJxQiWpkFDtCn59yd4DiBD24RDl3+CC
	hW4vgUNXE/I7IVGlCjQ3B0ZBzRNWNuJfscGDgo/XozugutH7BVMwhNYuzd5l77uG
	VnQ8oVZVxUTIb99UNQIsh+AxpjlZ3S87mnNQX+BQKsCamVR89VEdEBqFk5ClyF8l
	A5aYtoGD/KgxzZbIvFLWXjMT2BcWJtKNbrpbe9ICnE6Ka/P7oRURvFt4ZB1pBso4
	/RlSlerggW30jmeBLWbFiYHXsmVTsgHIkvu31cQD16rCdH5cXtiV+AYZpTpAVs8o
	tZKJs+jioSc8QOd1SuwPQkD9QNS2RKBh60klfRg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pxXZveU9oBaOfFydjSEcjqq/RzlkHoxhXaOJqsJZ8WE=:bKFm7WjHs6aZ7gpuGgd0ejxY7dheU3OUj0Z4QJRIVXA=;
X-ME-Sender: <xms:COcWa7lsRRiHvrdUKN37YjMcHrBKmNRTgRJylLVc7b4p0H-KzQLkmw>
    <xme:COcWaxZhfZCSTgiu_vDibTWM1Bl8iuUBPQbb3xUOKT7mfhG1ppXXUtnkQCeK6F9hD
    eNdytKXKi6hHuLZtOdnoaobV6uGqcLRJMznjoxcUBmoVwdu_XrdyNjk>
X-ME-Received: <xmr:COcWa1TvAUYunxuhFnSGuMww0eqc2v4N7-6U-G-C_GxtD84R07GnKMOhhydPpebVXRTrY0FpitdlUqzUTP6CDEiiyRcmP-aU>
X-ME-Proxy-Cause: dmFkZTENotiBJGZL6Q2futZvg8Rz7P0rRyidA39Diya5WUn9w0Y3j6fMWOKzxMOYt2/5ez
    yYwzVGw5AHkcQmMEqfkz7EClzgPTI6h9jPv/bFsOp9xkgF4stC76ORF04XX2ZzYSc9bdGQ
    GMvFwWaGYQNuXC3ezmmSMo20bDX11MYz7Wgc60ICBOSM6N5M3xSSn4AVMsBP5CWiEKzRmn
    2ZLIBVwEegtxihbMEO3bchDE4ImYWOR03YHgZKD/pO0MfQ9nyxGuD0nSAiv5KsL56RtZ1n
    uIcNDAaL0+jjqU9kelHXhym1b4i+KB8FB/8Md2EiL/Li/oQNppywWJV1tBiSteekzhnXYa
    orjNsUuHo8fyKMu735LFVKa5G2lWFf/XhDTjCbqn1jjLxzXwtrtBk0Vw2RAtUDFzWzTV+h
    gw5I+rjEtnbHen8RZs9hVj8jVlRcTlhwc7iZv0r8lvBLWOfaxbBelhVWnw47ueEC3Hzjqp
    +CvoOXD2bO6Acc2N+qsEKNJ4e0RaJcy639q+Gdwa4rcU4v86kGoKDiXFcDrtrNnzxuUMUv
    2WGnLlyrjQRlHchF3hklH4wdEy9DEWhb5pbBmvcbfSYCt32iNUGXctJqesOmY0Q1M3KCO/
    mrQfufKWTBhl4qXwMFigADqgYISp4RaS2+olnVK4DmT2ZjdUK04m7uXvOppA
X-ME-Proxy: <xmx:COcWazsU1RLACHVq60ZR-c4nfpAKJFRWUPoS_kt8o7K0TqyYWW1O4Q>
    <xmx:COcWa_HOysauQU4io4oPSM7oQJejg-U0ms-VOBUroNgIP5lCa3FPdg>
    <xmx:COcWa8xYFLC300YwxeSkE8EAzMGLhjfYPLvYqjQhEkxaOsdGegRhAg>
    <xmx:COcWax0TiM1T-60WWW6WomsqPtiGpTlImLXVHi-PiAl4h7i4pX4LPA>
    <xmx:CecWa_fON9Y9PNRS8oGwaTQzqFaydUOog8E6OEMQsVrsAfFCMYM2okES>
Feedback-ID: ibe194615:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 12:04:07 -0500 (EST)
From: Mark Pearson <mpearson-lenovo@squebb.ca>
To: mpearson-lenovo@squebb.ca
Cc: derekjohn.clark@gmail.com,
	hmh@hmh.eng.br,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	corbet@lwn.net,
	linux-doc@vger.kernel.org
Subject: [PATCH 1/2] platform/x86: lenovo: thinkpad_acpi: Remove bluetooth rfkill by default
Date: Mon,  7 Dec 2026 12:03:48 -0500
Message-ID: <20261207170402.1110871-1-mpearson-lenovo@squebb.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <mpearson-lenovo@squebb.ca>
References: <mpearson-lenovo@squebb.ca>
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

The thinkpad SBDC ACPI method used for rfkill is increasingly causing
issues with suspend and resume for bluetooth controllers, with them not
coming out of resume correctly.

It is not used by Windows, except for testing circumstances. It can leave
devices in the wrong power state.

After investigation and discussion with the FW team it was determined that
it was better to rely on the systemd rfkill methods and avoid the SBDC
call.

I have tested a large number of devices - old and new, and not seen any
side effects. Unfortunately it's impossible to get complete coverage.

Because the default now becomes to remove this method, the have_bt_fwbug
and fwbug_list quirks become useless. Remove those and the pieces of code
that used them.

Potentially we may need to add quirks back to enable the feature, if
there are any impacted platforms. This should be done on a platform basis
rather than by BT device (hopefully none will be needed).

In case there are issues, add a bluetooth_rfkill module parameter to be
able to re-enable the old behaviour.

Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 94 ++-------------------
 1 file changed, 5 insertions(+), 89 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 1661f070c571..80ea760c8f39 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -341,15 +341,6 @@ struct ibm_init_struct {
 	struct ibm_struct *data;
 };
 
-/* DMI Quirks */
-struct quirk_entry {
-	bool btusb_bug;
-};
-
-static struct quirk_entry quirk_btusb_bug = {
-	.btusb_bug = true,
-};
-
 static struct {
 	u32 bluetooth:1;
 	u32 hotkey:1;
@@ -4235,80 +4226,7 @@ static void bluetooth_exit(void)
 	bluetooth_shutdown();
 }
 
-static const struct dmi_system_id fwbug_list[] __initconst = {
-	{
-		.ident = "ThinkPad E485",
-		.driver_data = &quirk_btusb_bug,
-		.matches = {
-			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
-			DMI_MATCH(DMI_BOARD_NAME, "20KU"),
-		},
-	},
-	{
-		.ident = "ThinkPad E585",
-		.driver_data = &quirk_btusb_bug,
-		.matches = {
-			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
-			DMI_MATCH(DMI_BOARD_NAME, "20KV"),
-		},
-	},
-	{
-		.ident = "ThinkPad A285 - 20MW",
-		.driver_data = &quirk_btusb_bug,
-		.matches = {
-			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
-			DMI_MATCH(DMI_BOARD_NAME, "20MW"),
-		},
-	},
-	{
-		.ident = "ThinkPad A285 - 20MX",
-		.driver_data = &quirk_btusb_bug,
-		.matches = {
-			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
-			DMI_MATCH(DMI_BOARD_NAME, "20MX"),
-		},
-	},
-	{
-		.ident = "ThinkPad A485 - 20MU",
-		.driver_data = &quirk_btusb_bug,
-		.matches = {
-			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
-			DMI_MATCH(DMI_BOARD_NAME, "20MU"),
-		},
-	},
-	{
-		.ident = "ThinkPad A485 - 20MV",
-		.driver_data = &quirk_btusb_bug,
-		.matches = {
-			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
-			DMI_MATCH(DMI_BOARD_NAME, "20MV"),
-		},
-	},
-	{}
-};
-
-static const struct pci_device_id fwbug_cards_ids[] __initconst = {
-	{ PCI_DEVICE(PCI_VENDOR_ID_INTEL, 0x24F3) },
-	{ PCI_DEVICE(PCI_VENDOR_ID_INTEL, 0x24FD) },
-	{ PCI_DEVICE(PCI_VENDOR_ID_INTEL, 0x2526) },
-	{}
-};
-
-
-static int __init have_bt_fwbug(void)
-{
-	/*
-	 * Some AMD based ThinkPads have a firmware bug that calling
-	 * "GBDC" will cause bluetooth on Intel wireless cards blocked
-	 */
-	if (tp_features.quirks && tp_features.quirks->btusb_bug &&
-	    pci_dev_present(fwbug_cards_ids)) {
-		vdbg_printk(TPACPI_DBG_INIT | TPACPI_DBG_RFKILL,
-			FW_BUG "disable bluetooth subdriver for Intel cards\n");
-		return 1;
-	} else
-		return 0;
-}
+static bool bluetooth_rfkill; /* Module parameter - default off */
 
 static int __init bluetooth_init(struct ibm_init_struct *iibm)
 {
@@ -4322,7 +4240,7 @@ static int __init bluetooth_init(struct ibm_init_struct *iibm)
 
 	/* bluetooth not supported on 570, 600e/x, 770e, 770x, A21e, A2xm/p,
 	   G4x, R30, R31, R40e, R50e, T20-22, X20-21 */
-	tp_features.bluetooth = !have_bt_fwbug() && hkey_handle &&
+	tp_features.bluetooth = bluetooth_rfkill && hkey_handle &&
 	    acpi_evalf(hkey_handle, &status, "GBDC", "qd");
 
 	vdbg_printk(TPACPI_DBG_INIT | TPACPI_DBG_RFKILL,
@@ -12202,6 +12120,9 @@ MODULE_PARM_DESC(uwb_state,
 		 "Initial state of the emulated UWB switch");
 #endif
 
+module_param(bluetooth_rfkill, bool, 0444);
+MODULE_PARM_DESC(bluetooth_rfkill, "Force bluetooth rfkill support. 0=disabled (default) 1=enabled");
+
 module_param(profile_force, int, 0444);
 MODULE_PARM_DESC(profile_force, "Force profile mode. -1=off, 1=MMC, 2=PSC");
 
@@ -12299,7 +12220,6 @@ static int __init tpacpi_hwmon_pdriver_probe(struct platform_device *pdev)
 
 static int __init thinkpad_acpi_module_init(void)
 {
-	const struct dmi_system_id *dmi_id;
 	int ret;
 	acpi_object_type obj_type;
 
@@ -12357,10 +12277,6 @@ static int __init thinkpad_acpi_module_init(void)
 
 	tpacpi_debugfs_init();
 
-	dmi_id = dmi_first_match(fwbug_list);
-	if (dmi_id)
-		tp_features.quirks = dmi_id->driver_data;
-
 	/* Device initialization */
 	tpacpi_pdev = platform_device_register_simple(TPACPI_DRVR_NAME, PLATFORM_DEVID_NONE,
 						      NULL, 0);
-- 
2.43.0

