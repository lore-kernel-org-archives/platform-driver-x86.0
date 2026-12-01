Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136141;
	b=IgX2wUhFf0GNdx0HxU2ukfrLAbh00qZ6KNbLh3RbccAtZjS9xVyQXn6f/tF4VNvW//u5
	 tqr/nAb6dCszVAUKQvLfDtwVofxaNGCEDZLGOFCt+474QoXv1QsVMD8OgrsBMQCnUOr8H
	 OjhkwY4ys1Pa0fCXRSq4ra65uOk71N0l/BLfkanuZNGn17ftuzbJ794/WSd8esr2wUlCV
	 qa2IiOaNZ3SpFkZOXyDo59gPuyTgG+Zfz+jh6yg1WFWajX5/pGwbbVs01JkSrP7a90Xjh
	 KrF9d8F43WNUCiOPR46CzhVt8eqFnqQRKMlMockd1IGHOkfQA7IDhQ8EjA58H/K3dag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136141;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=nvnKepeUoWOKoP89HXdgqUaR6riH6i1EWneSILGpc1Q=;
	b=FFV+9zhxfnPfCUDcU5YSvZMc4BCVfo22KjPXMApQ4sVu3QecwsTGd2hbjjgR3sdMX6Ei
	 4VkkIIScz5ph0pl3pcDctWupDEJiftkd71gkg9AMj36vHNL0GgfOFWKHdNcPRutfpml6r
	 /B0VKKU1+1MeNxMuVUeN8neGaoDPP5a21a0rSE55PWfg5TfKqi6aK8aUsi9erdrZrDAhG
	 VqEmbXnSTwGvnCi+N7bG821XZjXTA921PJSea1NgBU+nf5+ZtQ2a339utMQPX7jSWT8Sj
	 bAPnPsvVM0zOlmJIlQAztpmAE9GEuapRE+51LkuEkPy+44Q6xmsDwj9RSW+6hpjmhdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=iHLQCI3B;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D420A606A31A;
	Tue,  1 Dec 2026 14:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D420A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=iHLQCI3B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1796136085;
	bh=nvnKepeUoWOKoP89HXdgqUaR6riH6i1EWneSILGpc1Q=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=iHLQCI3BMikS9HKAcG3+YMfdyfF57o7kRscUJxwolivwyACfyy1G73MzCbAHAGTsZ
	 YEI/jj/QOyvlcLRhHC12iCP2NI/pNJMgXtu2j+rx7H86w+bs8yrUfg7us7QV6TAQTH
	 jy05/zO8H6pv05p0BlVXwPHbNV3oHxpytg1svSAY=
X-QQ-mid: zesmtpip3t1796136082t0dbae5c6
X-QQ-Originating-IP: 3DKlkKVrfqXC+yDCbp7tCP6G0CQzKFHYdqE9JYwswxc=
Received: from sakura-NbF-XX.sustech.edu.cn ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 22:41:21 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8218056822395395973
EX-QQ-RecipientCnt: 8
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>
Subject: [PATCH v5 1/3] platform/x86: huawei-wmi: bind hotkeys and key data on the WMI bus
Date: Tue,  1 Dec 2026 22:41:12 +0800
Message-ID: <E4E0F351D1F1A8DC+20261201144116.357623-2-12313607@mail.sustech.edu.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201144116.357623-1-12313607@mail.sustech.edu.cn>
References: <20261201144116.357623-1-12313607@mail.sustech.edu.cn>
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
Feedback-ID: zesmtpip:mail.sustech.edu.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OPdvjVtisQSKAu/zKGj8EN0wsSGbvaHS18FMUli/5PKTc2+7QxqqMwup
	+rIKjE/UsqK7DZ9zdkCKk6Mup6uBx+1eWkoWPin/sXOu7TDyuBp8K1BwdnkHgyLsYG+sqMg
	vjmiIQbZXIYCUszubJOd+dXdQphFdrkf/zXqCy3E+9e6XKPai8eS0cQ5spx79UxatMQuyOP
	3li/4F+xwtsEfcot49zG3foq6VcKVfHcK+iEZ+4NUdq4ohfJ3qjbXQVCTbnXUZpYTOOkPJx
	CAdLGxyrVPS56i5ylZYsIs6J2E1pKtbbvcKI7jg1VJclwjzo/XJ4pE3x2bJLt5HPPsEVNN5
	ooZ88RskkefF8eIBFWwMnHDLiSMq+sDZ4BOWNrDsgJ1amSk7Ud+U99l7D81A6pfxXkLcv5l
	j7qXjGGmFzNwWsheTyMVrDcOx/c4KlugAYzx25hCoJ/oHNPhd+/wOihBC1oYYkaUj84bI5V
	L4/TuttmqDzmQE5qoA2LYV7RzzW34OXSGo7g7dioKPbrZOYJ6qma2IhcA28D6WvCGLI6g/x
	/FeeJFin41DatwhVVcP81+ofPHXZObAH3nMQwjrWmA/R4Ql5nJUCaXKmEe4n4FHIjmmq+ma
	An/b6UPr6q3J5NK9P7j0AGg2gMVS5eIfdZTuSlw9oBbQPkXDurEvajXMlxjrNy50s9cKYMU
	ud1qyiXw+pWSNJpF9YhfNVMkph09sfgGJP8D2WIKrzmANpvIDly9vwNPcYzEto750sHAXm0
	gjT1KSYbeW8FCRKeIeu8Tlx+P61bOcp/UgkfW+7Q/G8zikVrZ7bUdHbexQeDx66t95FeY6p
	e/CM8e/JlEAxBDvomhU17n0cRQaVwHkg/n8bC3uwayAjJxyOvie7zjPcK/odYUlNVuGJgKC
	s2w9TsmfLNPCwZZ+ZBm0IGVJEuzxiMthlBMQMCnr4GXC/3pFUIEWRUndzj7XKhHEq9pT0ds
	Vk9eLbCDKjboAUkqVYmRSOIp3g/USNuSYrV4OCDbscyyr1qXb05PQ8cZQNOHIB1raaQ7pvq
	Bak6ZBI+0PvObuHxwEgMY4wNmt1Eiv4cUs9fNQyg==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

Bind the event GUIDs and the optional legacy data block independently.
For a 0x80 notification, query the data block on the same WMI mapper
as the event. This keeps scancodes from two mappers separate.

Keep the input devices under the existing platform device. Register the
data driver before the event driver and unwind registration on error.

Tested-by: Eren Özen <erenozen@protonmail.com> # MateBook 16 CREM-WXX9
Signed-off-by: Fuwei Xie <12313607@mail.sustech.edu.cn>
---
 drivers/platform/x86/huawei-wmi.c | 188 ++++++++++++++++++------------
 1 file changed, 116 insertions(+), 72 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 96ee9a97c..94e3f34b3 100644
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
 
 /* HWMI commands */
 
@@ -72,6 +73,8 @@ struct huawei_wmi {
 
 static struct huawei_wmi *huawei_wmi;
 
+static BLOCKING_NOTIFIER_HEAD(huawei_wmi_keycode_chain);
+
 static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_KEY,    0x281, { KEY_BRIGHTNESSDOWN } },
 	{ KE_KEY,    0x282, { KEY_BRIGHTNESSUP } },
@@ -799,29 +802,84 @@ static void huawei_wmi_debugfs_exit(struct device *dev)
 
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
 {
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
+{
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
@@ -831,85 +889,74 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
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
+	idev->dev.parent = huawei_wmi->dev;
 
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
@@ -921,18 +968,16 @@ static int huawei_wmi_probe(struct platform_device *pdev)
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
@@ -998,7 +1043,6 @@ module_init(huawei_wmi_init);
 module_exit(huawei_wmi_exit);
 
 MODULE_ALIAS("wmi:"HWMI_METHOD_GUID);
-MODULE_DEVICE_TABLE(wmi, huawei_wmi_events_id_table);
 MODULE_AUTHOR("Ayman Bagabas <ayman.bagabas@gmail.com>");
 MODULE_DESCRIPTION("Huawei WMI laptop extras driver");
 MODULE_LICENSE("GPL v2");
-- 
2.55.0

