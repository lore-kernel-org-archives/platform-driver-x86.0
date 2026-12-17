Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496878;
	b=jTzS4PKvZrQbhgy0Nqm9jA6dfvVVN1it+CPFPilEJi4KRgv2Kja11qm3E8+kyxIy5bGM
	 LaWWTDrN7GeP/LNRG1D/5amwMQazuCZPLWX4PQLkogPhkGjrWInkdIMJFJyjeubYg2CEf
	 2R9Ar1SW2ajXZUkc777aGCWgp1X3xNzaKVyBY+yn9eg657TeG+GLX1n2SfGFd9/pIx9o0
	 7NFw52kW2k8OJ/JWU/YAwGvAMBS6BgJEENbrFCDuKMpCOfPtsWIPC2l/MYzQ73Czcuny5
	 F8Mp/VbaBKCNlyHucSS8mQmChyEdYN2vVYqzF8+3dRik1/HqIpsP43tC8BCub/4kRlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496878;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=PDhZnMVetH2c5xM4b2jBABj7iMPfQ10YLYbviXKjde0=;
	b=akaRA/ZumcQOzPB1BR7DwGODEO0XLNMQWdnOUUokkaGkCw32lgS5AQRfdLddtFIHTfqz
	 0hrgpqBuzSrhQVwxTUkxza/lmTD3rimLG3utAJBXldnc6ZN91CE5e2+dYlA+yVdheCDSt
	 FMoZPoD9S59PvNTcQ1/Lw5PgGVURTjf0PXv0lu7EXd29DGKLCf33Zci58t9eZrDdEX9sk
	 Q6mjbFXIZ4HqtC2fCE3Rgsq9PCa4V4iSlTJZLd02FVugcPu85ytBGdC0ZYbPzQZM/E92L
	 hWPrOTpmSHr7be1hAqNeOqFbGlEEY8M3WEkQUJPwlV709xBrujfXlNjjiujKfFain+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=JwqOxBmG;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50BD606A68E;
	Thu, 17 Dec 2026 08:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C50BD606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=JwqOxBmG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1797496804;
	bh=PDhZnMVetH2c5xM4b2jBABj7iMPfQ10YLYbviXKjde0=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=JwqOxBmGcE3HB1W//XyGUOpVkTWib8vbxQ7py+mKT6fc+m1Nsh1r1ajfqXxn/cG3G
	 tjV/FOPYrtDIh4mCAG8J4EP6XsHJLd8tZsiefhje8Y1TMzLHdASYbtPTXABtu0GiWi
	 iJ7PQsYFxR7fnL/Bxcj4yFdd3eEW3txKoDLO9hVI=
X-QQ-mid: esmtpgz10t1797496797tffa1341d
X-QQ-Originating-IP: I9TTYgExXNxbhmd+2FJ8px2MXaxh4tJ/BsQQ9EU/bW0=
Received: from sakura-NbF-XX.sustech.edu.cn ( [116.7.234.242])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 16:39:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9509580582287312189
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	Cian Ruane <cian.ruane1@gmail.com>,
	=?UTF-8?q?Ren=C3=A9=20Fritz?= <rf@colorcube.de>
Subject: [PATCH v6 1/6] platform/x86: huawei-wmi: Bind hotkeys and key data on the WMI bus
Date: Thu, 17 Dec 2026 16:39:48 +0800
Message-ID: <07F9B4BCF1FF1008+20261217083953.231837-1-12313607@mail.sustech.edu.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
References: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:mail.sustech.edu.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OQgoiEcO2S8C6tiXYPIG/6Te3Bgs6Eboy112OPzKb3lgZoK9ywaZ5P9K
	+50Rb/RifldnQ5kyiIVmfnCHz6wySB4nAh87t2OIikWHkKXQvj5psf7S9IfD2XmYCSmJ3vi
	ei7RQTvC99v+6sypEg1hVy0ivRBe/CkwYmFew7uBzCMaAKKfMXAXQdmnpZsL88DjQnatQkZ
	kDbdw34oVciZgF61ypbyAFhiBiyqrk4ayAZFXRA8ddwHZiLV5OoJ9yeGCq5u44h+sCB49I3
	FhlWISN01e9TW7RB+oLgxU2z6EwuJwfiDPI8iGFhTnOqVvAWKq07sMYX23gOWD49eJBrRnn
	1sCjaJlGg59JldvXtnpJZNSDKmFaeTIJo39jJ/hPVVXlLsNCOkJc271lrYKLeAkYoLsymgy
	0d2tktOm5Pb7V5Gn8zvk/17Y5boxk+eUY4E94d6QVFVxcR0SdDM0+mspnbsxDrtVaGU7nC6
	L443W+NlSrRHdW1OwpEdJVxsLpA59wStGmyi7bxEu8W/fkJgpdrGS/B7DB6tDiQOg5H22/9
	fquXyCQZsDtyQX5wWuRxkdFGRy3XXk7eDZrGgXoIxuUiejxuTq34lZD2qP6i1dHIdE2i23B
	vW/zugLvdKXqrItyhMZ+IOvJutRiuI1bVnJ6r5O1ZK2jD9C/82beaj14UYHXpFMgrMPlqF0
	zPfQBKWoOCeB8DlwN88VRRrKzi9Wybf0lkeLcEn29zRNpoFPPx4PtjvIp1JWfsYyOOiNU6p
	4tLKkLmsGdRgXIHhd1cg1XaRfhbBDPU7YgJzFnEldIuiO51061S+pjRo/fPPFAecvhxzfbb
	P6OMtiyyl01zUVva0HTPlKVW6+2DAxKC4o1zXLcpjLsEIGcnxfiCNY8JtAUHm9jH0GN6W4g
	A2Uok+WlEYSzlFBIZTcmuYEOhonCguq4bVoM1DNEEP4HC/gvvZyvbDrmrcePyuVexwZjB+A
	ah4DvBjQSV3IhRF4HZdcUiUAKw6Ph0qEyL3oY8RMlMbKD/pU2L+PonuOaLZp68d37CXc1/r
	e8K/tjojTCtHXke04HHrOAYDqGh5hlUXKwG29dsCqUeABiQQUTqPZKCJYEuko=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

Some Huawei machines have only the event interface. Others report
0x80 and require a separate WMI query to identify the key. Bind the
two event GUIDs and the optional key data block independently. Match
the data provider to the event device by WMI mapper so that a query
cannot pick up a scancode from another mapper.

Register the platform device before its driver so that every input
device has the same parent, including during synchronous probe.
Register the key data driver first and unwind it if event driver
registration fails. Keep the existing platform sysfs paths.

OpenAI Codex helped with the code, changelog and QEMU tests.

Signed-off-by: Fuwei Xie <12313607@mail.sustech.edu.cn>
---
 drivers/platform/x86/huawei-wmi.c | 215 ++++++++++++++++++------------
 1 file changed, 132 insertions(+), 83 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index b1be08c94..984790204 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -15,6 +15,7 @@
 #include <linux/leds.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/notifier.h>
 #include <linux/platform_device.h>
 #include <linux/power_supply.h>
 #include <linux/sysfs.h>
@@ -28,8 +29,8 @@
 #define HWMI_EVENT_GUID "ABBC0F5C-8EA1-11D1-A000-C90629100000"
 
 /* Legacy GUIDs */
-#define WMI0_EXPENSIVE_GUID "39142400-C6A3-40fa-BADB-8A2652834100"
-#define WMI0_EVENT_GUID "59142400-C6A3-40fa-BADB-8A2652834100"
+#define WMI0_EXPENSIVE_GUID "39142400-C6A3-40FA-BADB-8A2652834100"
+#define WMI0_EVENT_GUID "59142400-C6A3-40FA-BADB-8A2652834100"
 
 /* Size of the buffer returned by HWMI, byte 0 is the return status */
 #define HWMI_BUF_SIZE			0x100
@@ -89,6 +90,11 @@ struct huawei_wmi {
 
 static struct huawei_wmi *huawei_wmi;
 
+/* The existing platform device owns the system-wide userspace paths. */
+static struct platform_device *huawei_pdev;
+
+static BLOCKING_NOTIFIER_HEAD(huawei_wmi_keycode_chain);
+
 static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_KEY,    0x281, { KEY_BRIGHTNESSDOWN } },
 	{ KE_KEY,    0x282, { KEY_BRIGHTNESSUP } },
@@ -972,29 +978,84 @@ static void huawei_wmi_debugfs_exit(struct device *dev)
 
 /* Input */
 
-static void huawei_wmi_process_key(struct input_dev *idev, int code)
+/* WMI0 reports 0x80 and provides the actual scancode in a sibling data block. */
+struct huawei_wmi_keycode {
+	struct wmi_device *event;
+	u32 code;
+};
+
+struct huawei_wmi_keyblock {
+	struct wmi_device *wdev;
+	struct notifier_block notifier;
+};
+
+static int huawei_wmi_query_keycode(struct notifier_block *nb, unsigned long action, void *data)
+{
+	struct huawei_wmi_keyblock *block = container_of(nb, struct huawei_wmi_keyblock, notifier);
+	struct huawei_wmi_keycode *key = data;
+	struct wmi_buffer out;
+
+	if (block->wdev->dev.parent != key->event->dev.parent)
+		return NOTIFY_DONE;
+
+	if (wmidev_query_block(block->wdev, 0, &out, sizeof(__le32)))
+		return NOTIFY_BAD;
+
+	u8 *buf __free(kfree) = out.data;
+
+	key->code = le32_to_cpup((const __le32 *)buf);
+	return NOTIFY_STOP;
+}
+
+static int huawei_wmi_keyblock_probe(struct wmi_device *wdev, const void *context)
+{
+	struct huawei_wmi_keyblock *block;
+
+	block = devm_kzalloc(&wdev->dev, sizeof(*block), GFP_KERNEL);
+	if (!block)
+		return -ENOMEM;
+
+	block->wdev = wdev;
+	block->notifier.notifier_call = huawei_wmi_query_keycode;
+	dev_set_drvdata(&wdev->dev, block);
+
+	return blocking_notifier_chain_register(&huawei_wmi_keycode_chain, &block->notifier);
+}
+
+static void huawei_wmi_keyblock_remove(struct wmi_device *wdev)
+{
+	struct huawei_wmi_keyblock *block = dev_get_drvdata(&wdev->dev);
+
+	blocking_notifier_chain_unregister(&huawei_wmi_keycode_chain, &block->notifier);
+}
+
+static const struct wmi_device_id huawei_wmi_keyblock_ids[] = {
+	{ WMI0_EXPENSIVE_GUID },
+	{}
+};
+MODULE_DEVICE_TABLE(wmi, huawei_wmi_keyblock_ids);
+
+static struct wmi_driver huawei_wmi_keyblock_driver = {
+	.driver.name = "huawei-wmi-keyblock",
+	.id_table = huawei_wmi_keyblock_ids,
+	.probe = huawei_wmi_keyblock_probe,
+	.remove = huawei_wmi_keyblock_remove,
+	.no_singleton = true,
+};
+
+static void huawei_wmi_input_notify(struct wmi_device *wdev, const struct wmi_buffer *data)
 {
+	struct input_dev *idev = dev_get_drvdata(&wdev->dev);
+	u32 code = le32_to_cpup(data->data);
 	const struct key_entry *key;
 
-	/*
-	 * WMI0 uses code 0x80 to indicate a hotkey event.
-	 * The actual key is fetched from the method WQ00
-	 * using WMI0_EXPENSIVE_GUID.
-	 */
 	if (code == 0x80) {
-		struct acpi_buffer response = { ACPI_ALLOCATE_BUFFER, NULL };
-		union acpi_object *obj;
-		acpi_status status;
+		struct huawei_wmi_keycode keycode = { .event = wdev };
 
-		status = wmi_query_block(WMI0_EXPENSIVE_GUID, 0, &response);
-		if (ACPI_FAILURE(status))
+		if (blocking_notifier_call_chain(&huawei_wmi_keycode_chain, 0, &keycode) !=
+		    NOTIFY_STOP)
 			return;
-
-		obj = (union acpi_object *)response.pointer;
-		if (obj && obj->type == ACPI_TYPE_INTEGER)
-			code = obj->integer.value;
-
-		kfree(response.pointer);
+		code = keycode.code;
 	}
 
 	key = sparse_keymap_entry_from_scancode(idev, code);
@@ -1004,85 +1065,77 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 	}
 
 	if (quirks && !quirks->report_brightness &&
-			(key->sw.code == KEY_BRIGHTNESSDOWN ||
-			key->sw.code == KEY_BRIGHTNESSUP))
+	    (key->sw.code == KEY_BRIGHTNESSDOWN || key->sw.code == KEY_BRIGHTNESSUP))
 		return;
 
 	sparse_keymap_report_entry(idev, key, 1, true);
 }
 
-static void huawei_wmi_input_notify(union acpi_object *obj, void *context)
-{
-	struct input_dev *idev = (struct input_dev *)context;
-
-	if (obj && obj->type == ACPI_TYPE_INTEGER)
-		huawei_wmi_process_key(idev, obj->integer.value);
-	else
-		dev_err(&idev->dev, "Bad response type\n");
-}
-
-static int huawei_wmi_input_setup(struct device *dev, const char *guid)
+static int huawei_wmi_input_probe(struct wmi_device *wdev, const void *context)
 {
 	struct input_dev *idev;
-	acpi_status status;
 	int err;
 
-	idev = devm_input_allocate_device(dev);
+	idev = input_allocate_device();
 	if (!idev)
 		return -ENOMEM;
 
 	idev->name = "Huawei WMI hotkeys";
 	idev->phys = "wmi/input0";
 	idev->id.bustype = BUS_HOST;
-	idev->dev.parent = dev;
+	idev->dev.parent = &huawei_pdev->dev;
 
 	err = sparse_keymap_setup(idev, huawei_wmi_keymap, NULL);
-	if (err)
+	if (!err)
+		err = input_register_device(idev);
+	if (err) {
+		input_free_device(idev);
 		return err;
+	}
 
-	err = input_register_device(idev);
-	if (err)
-		return err;
-
-	status = wmi_install_notify_handler(guid, huawei_wmi_input_notify, idev);
-	if (ACPI_FAILURE(status))
-		return -EIO;
-
+	dev_set_drvdata(&wdev->dev, idev);
 	return 0;
 }
 
-static void huawei_wmi_input_exit(struct device *dev, const char *guid)
+static void huawei_wmi_input_remove(struct wmi_device *wdev)
 {
-	wmi_remove_notify_handler(guid);
+	input_unregister_device(dev_get_drvdata(&wdev->dev));
 }
 
-/* Huawei driver */
-
-static const struct wmi_device_id huawei_wmi_events_id_table[] = {
-	{ .guid_string = WMI0_EVENT_GUID },
-	{ .guid_string = HWMI_EVENT_GUID },
-	{  }
+static const struct wmi_device_id huawei_wmi_event_ids[] = {
+	{ WMI0_EVENT_GUID },
+	{ HWMI_EVENT_GUID },
+	{}
+};
+MODULE_DEVICE_TABLE(wmi, huawei_wmi_event_ids);
+
+static struct wmi_driver huawei_wmi_event_driver = {
+	.driver.name = "huawei-wmi-events",
+	.id_table = huawei_wmi_event_ids,
+	.probe = huawei_wmi_input_probe,
+	.remove = huawei_wmi_input_remove,
+	.notify_new = huawei_wmi_input_notify,
+	.min_event_size = sizeof(__le32),
+	.no_singleton = true,
 };
 
 static int huawei_wmi_probe(struct platform_device *pdev)
 {
-	const struct wmi_device_id *guid = huawei_wmi_events_id_table;
 	int err;
 
+	if (pdev != huawei_pdev)
+		return -ENODEV;
+
 	platform_set_drvdata(pdev, huawei_wmi);
 	huawei_wmi->dev = &pdev->dev;
 
-	while (*guid->guid_string) {
-		if (wmi_has_guid(guid->guid_string)) {
-			err = huawei_wmi_input_setup(&pdev->dev, guid->guid_string);
-			if (err) {
-				dev_err(&pdev->dev, "Failed to setup input on %s\n", guid->guid_string);
-				return err;
-			}
-		}
+	err = wmi_driver_register(&huawei_wmi_keyblock_driver);
+	if (err)
+		return err;
 
-		guid++;
-	}
+	err = wmi_driver_register(&huawei_wmi_event_driver);
+	if (err)
+		goto err_unregister_keyblock;
 
 	if (wmi_has_guid(HWMI_METHOD_GUID)) {
 		mutex_init(&huawei_wmi->wmi_lock);
@@ -1095,18 +1148,16 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 	}
 
 	return 0;
+
+err_unregister_keyblock:
+	wmi_driver_unregister(&huawei_wmi_keyblock_driver);
+	return err;
 }
 
 static void huawei_wmi_remove(struct platform_device *pdev)
 {
-	const struct wmi_device_id *guid = huawei_wmi_events_id_table;
-
-	while (*guid->guid_string) {
-		if (wmi_has_guid(guid->guid_string))
-			huawei_wmi_input_exit(&pdev->dev, guid->guid_string);
-
-		guid++;
-	}
+	wmi_driver_unregister(&huawei_wmi_event_driver);
+	wmi_driver_unregister(&huawei_wmi_keyblock_driver);
 
 	if (wmi_has_guid(HWMI_METHOD_GUID)) {
 		huawei_wmi_debugfs_exit(&pdev->dev);
@@ -1139,32 +1190,31 @@ static __init int huawei_wmi_init(void)
 	if (report_brightness != -1)
 		quirks->report_brightness = report_brightness;
 
-	err = platform_driver_register(&huawei_wmi_driver);
-	if (err)
-		goto pdrv_err;
-
 	pdev = platform_device_register_simple("huawei-wmi", PLATFORM_DEVID_NONE, NULL, 0);
 	if (IS_ERR(pdev)) {
 		err = PTR_ERR(pdev);
 		goto pdev_err;
 	}
 
+	huawei_pdev = pdev;
+
+	err = platform_driver_register(&huawei_wmi_driver);
+	if (err)
+		goto err_unregister_pdev;
+
 	return 0;
 
+err_unregister_pdev:
+	platform_device_unregister(huawei_pdev);
 pdev_err:
-	platform_driver_unregister(&huawei_wmi_driver);
-pdrv_err:
 	kfree(huawei_wmi);
 	return err;
 }
 
-static __exit void huawei_wmi_exit(void)
+static void __exit huawei_wmi_exit(void)
 {
-	struct platform_device *pdev = to_platform_device(huawei_wmi->dev);
-
-	platform_device_unregister(pdev);
 	platform_driver_unregister(&huawei_wmi_driver);
-
+	platform_device_unregister(huawei_pdev);
 	kfree(huawei_wmi);
 }
 
@@ -1172,7 +1222,6 @@ module_init(huawei_wmi_init);
 module_exit(huawei_wmi_exit);
 
 MODULE_ALIAS("wmi:"HWMI_METHOD_GUID);
-MODULE_DEVICE_TABLE(wmi, huawei_wmi_events_id_table);
 MODULE_AUTHOR("Ayman Bagabas <ayman.bagabas@gmail.com>");
 MODULE_DESCRIPTION("Huawei WMI laptop extras driver");
 MODULE_LICENSE("GPL v2");
-- 
2.55.0

