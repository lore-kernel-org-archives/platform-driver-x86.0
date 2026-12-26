Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.168.98.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301692;
	b=ME9pYZMpoKHmPHP492GBvIO2tNCEvn3cL4iwqagCFezfgTAI/+zuAfKufLDnj2vlCF3L
	 398PhKO6t+WL5oW6ZomxiQMqmg4Z+esWk8Z8l9dSK1Bab13QDB7etrIBs72ACAV5sScua
	 9s5uZ2UwWR4YAfbB56WhUlnrBQGzeVWeH/RufV5kGEDJ0gjgvtXuq8tQhxt3K868eMrm1
	 cJZa4MUM17A03OJBi6m8w9NLq6fl4LBFfpMQGuQRzDCGrhTId7B3WoKZI4SuGJHeezq5H
	 LlqgBAzaJ9tg9o/BCq8vTJdXA+EexHSKDlYlxeq8XC2yVgKkEwum2p3loX415Y88UNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301692;
	h=DMARC-Filter:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Bar:X-Spam-Level;
	bh=b7agzE2mJ/Y6KJfxIdVKpJISrJLVfMwnEmtMQgUGzDU=;
	b=SQ0ZbAzTPjB3x9ujLgrM/y23baz/HYVqQAOSuyFoVrkfiYQlnlLoFbysVWE4AunUkE0K
	 qwkkXunWnBwtllRX7ljxIvSE8sd8CUgjE6WG7UKKkuJOb++gJyOKvGJaFfgWmM2BsOtkd
	 UWSbrG79htZHJRxJpYLAALNuCblkhES/5IAzLOdnzCKZObUCmWAerqUE1DTwMYA64mU07
	 SrEGTN3rZd3OTXiivSJ/oH9oCx1VAufPO5h7H+c/b2/LH9vym715aLaCWVP9bCFrN+jPs
	 3GXslK2i98+1IOVX/O9ncU/3YFt7BPOO8rmN6yZsrmxBT+smLSSTRKbmufPHucgO+OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eton142.org;
	spf=pass smtp.mailfrom=eton142.org;
	arc=none smtp.remote-ip=104.168.98.186
Received: from mail.eton142.org (mail.eton142.org [104.168.98.186])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB98606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 16:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eton142.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eton142.org
From: Eton142 <eton@eton142.org>
Authentication-Results: mail.eton142.org;
	auth=pass smtp.mailfrom=eton@eton142.org
To: Alex Hung <alexhung@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	Eton142 <eton@eton142.org>
Subject: [PATCH] platform/x86: intel-hid: Handle release-only power button on MSI Crosshair 17 HX
Date: Sat, 26 Dec 2026 16:09:48 +0000
Message-ID: <20261226161150.555240-1-eton@eton142.org>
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
X-Spamd-Bar: +
X-Spam-Level: *

On the MSI Crosshair 17 HX D14VGKG (BIOS E17T2IMS.110, EC firmware
17T2EMS1.110) the power button is routed through the Intel HID event
filter (INTC1078, \_SB.HIDD). The DSDT forwards EC queries to it:

  _QCE -> PWPR -> Notify (HIDD, 0xCE)   /* press */
  _QCF -> PWRR -> Notify (HIDD, 0xCF)   /* release */

However, the EC never issues query 0xCE. Tracing ec.c with dynamic debug
shows exactly one query per button press, always 0xCF, with SCI_EVT
cleared after each query, so no press event is being lost. Since 0xCF
is KE_IGNORE in the 5 button array keymap, short power button presses
are never reported to userspace on this machine.

Add a DMI quirk for platforms that only send the release event, and
report a full KEY_POWER press and release when 0xCF arrives. Also treat
0xCF as a wakeup event in wakeup mode on these platforms.

Signed-off-by: Eton142 <eton@eton142.org>
---
Tested on the affected machine: a short power button press now triggers
the configured action (tested with hibernate and sleep), and the power
button wakes the system from s2idle with keyboard wakeup disabled.

 drivers/platform/x86/intel/hid.c | 38 +++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/intel/hid.c b/drivers/platform/x86/intel/hid.c
index 38f5ef0a90..ee33bf9bf3 100644
--- a/drivers/platform/x86/intel/hid.c
+++ b/drivers/platform/x86/intel/hid.c
@@ -258,12 +258,29 @@ static const struct dmi_system_id dmi_auto_add_switch[] = {
 	{} /* Array terminator */
 };
 
+/*
+ * On some MSI laptops the EC only sends the power button release event (0xcf)
+ * and never the press event (0xce), so without this quirk short power button
+ * presses are never reported.
+ */
+static const struct dmi_system_id power_button_release_only_list[] = {
+	{
+		.ident = "MSI Crosshair 17 HX D14VGKG",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair 17 HX D14VGKG"),
+		},
+	},
+	{ }
+};
+
 struct intel_hid_priv {
 	struct mutex mutex; /* Avoid notify_handler() racing with itself */
 	struct input_dev *input_dev;
 	struct input_dev *array;
 	struct input_dev *switches;
 	bool wakeup_mode;
+	bool power_button_release_only;
 };
 
 #define HID_EVENT_FILTER_UUID	"eeec56b3-4442-408f-a792-4edd4d758054"
@@ -617,7 +634,8 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
 		 * send notifies with the power button event code to this
 		 * device object on power button actions while suspended.
 		 */
-		if (event == 0xce)
+		if (event == 0xce ||
+		    (priv->power_button_release_only && event == 0xcf))
 			goto wakeup;
 
 		/*
@@ -651,6 +669,22 @@ static void notify_handler(acpi_handle handle, u32 event, void *context)
 		return;
 	}
 
+	/*
+	 * Platforms that only send the release event: report a full power
+	 * button press and release when it arrives.
+	 */
+	if (priv->power_button_release_only && event == 0xcf) {
+		if (priv->array) {
+			sparse_keymap_report_event(priv->array, 0xce, 1, true);
+		} else {
+			input_report_key(priv->input_dev, KEY_POWER, 1);
+			input_sync(priv->input_dev);
+			input_report_key(priv->input_dev, KEY_POWER, 0);
+			input_sync(priv->input_dev);
+		}
+		return;
+	}
+
 	/*
 	 * Needed for suspend to work on some platforms that don't expose
 	 * the 5-button array, but still send notifies with power button
@@ -752,6 +786,8 @@ static int intel_hid_probe(struct platform_device *device)
 		return -ENOMEM;
 	dev_set_drvdata(&device->dev, priv);
 
+	priv->power_button_release_only = dmi_check_system(power_button_release_only_list);
+
 	err = devm_mutex_init(&device->dev, &priv->mutex);
 	if (err)
 		return err;
-- 
2.98.0
