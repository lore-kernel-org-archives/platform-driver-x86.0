Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427130;
	b=WvTrCzRPEb6eDw9PJO9bI773HVsLhIyaZWrDQMgo5hX7tQUIBzVKFOq6TwswDcmUTMYA
	 G3lk9fN3Puf0UJH0EQYnXM+pS1Po6fGPUyBzHT6+WCTyAIBO9sryWxPHnf5zE/wce8bJB
	 gdX0j+x7biP5MH9wVbH0eVurj3ok8SV740f7foiVPtvgWJsqYrjY+LMpDyfAxz7nyfT5G
	 dgEdwf+x/g2J+eNSUorXFJNPCGmVsdPSDgf/tZMyUpuWdk2hil5y87Old/AE9Z/qrWIyo
	 Ik+NaFRbrFam6VsWsQNgdH291bGjEUdTcBEleBSgVxuoAXM6jH7pMJNynegxzE8CW+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427130;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=P+xtJ4DpcIKpUA4GJTLoE6kjyMbXxt4pwSR7grL0NYY=;
	b=EPUAuuindPRrxzuU8+wo2chm/Ti2j/JYVEX04aC5T6KUahCi2m6NvMR3KgtuIP9xGU+3
	 aK1CRp286JUMGd7nHA8rJJjEyhq5DRZB2M7b7WM7D1mH1Go0O2y/OtfDRfgfnjFznRsd0
	 T1fv4yAv7E3CD9/BwiWPUyYE+fJ5PT544Hyw2HacjmFuDPNL92SAiPpSA9NZ+xcx33eEf
	 F4bYRFS2/CQ+jZ5RogR11IEnYQ1PH2ea4TEYFAu+ewZjnzLBnD8jfpKwBkDEY0xPCZGUG
	 NcjYdu6+ef9NTvRqckx76XnBodc39CG8nFJaRByuAWHbHhoM/Uy/Z19FbgU5vEEA72Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=LLRmhh3q;
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75919606A322;
	Wed, 16 Dec 2026 13:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75919606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=LLRmhh3q
Received: from [127.0.1.1] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id 8255B2FC0063;
	Wed, 16 Dec 2026 14:18:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1797427127;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=P+xtJ4DpcIKpUA4GJTLoE6kjyMbXxt4pwSR7grL0NYY=;
	b=LLRmhh3qjhAM/njiQo0OuBVtBXhJ8YfGz+UzoMdqniNPZLF6VZDXQjpHV7T1vVw6xQpGvv
	avtQtFsH9MNUuOPU35UeDUyfTNraITUWV1HKZ1Lwik4S8tuKWZqAIjeYObfBJh2EuyUn6a
	T3JEP042Mk2EPAc0bSFJgg0Lm+dVHsw=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
From: Aaron Erhardt <aer@tuxedocomputers.com>
Date: Wed, 16 Dec 2026 14:18:38 +0100
Subject: [PATCH] platform/x86/tuxedo: Implement hotkeys on TUXEDO NB04
 devices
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-nb04-v1-1-b94975c298d6@tuxedocomputers.com>
X-B4-Tracking: v=1; b=H4sIAK2PImsC/yXMQQ5AMBSE4avIW2vSNkW4ilgog2dR0iIScXfF8
 kv+mYsCPCNQlVzkcXDgxUWoNKFuat0IwX00aalzpVUmnJVGWKCUA4wsjKGYrh4Dn99N3fwOu53
 Rbe+W7vsBg7Blo2gAAAA=
X-Change-ID: 20261215-nb04-bee90fe40744
To: Werner Sembach <wse@tuxedocomputers.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 Christoffer Sandberg <cs@tuxedo.de>, 
 Aaron Erhardt <aer@tuxedocomputers.com>
X-Mailer: b4 0.16.0

Add support for hotkeys of TUXEDO NB04 devices that produce only WMI
events upon being pressed. In particular, add support for the TUXEDO
Sirius 16 Gen1 and Gen2.

This driver maps these to key events so that userspace can react
accordingly.

Co-developed-by: Christoffer Sandberg <cs@tuxedo.de>
Signed-off-by: Christoffer Sandberg <cs@tuxedo.de>
Co-developed-by: Werner Sembach <wse@tuxedocomputers.com>
Signed-off-by: Werner Sembach <wse@tuxedocomputers.com>
Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
---
 drivers/platform/x86/tuxedo/nb04/Kconfig      |  12 +++
 drivers/platform/x86/tuxedo/nb04/Makefile     |   3 +
 drivers/platform/x86/tuxedo/nb04/wmi_notify.c | 144 ++++++++++++++++++++++++++
 3 files changed, 159 insertions(+)

diff --git a/drivers/platform/x86/tuxedo/nb04/Kconfig b/drivers/platform/x86/tuxedo/nb04/Kconfig
index 9e7a9f9230d1..b6153d1a7cf6 100644
--- a/drivers/platform/x86/tuxedo/nb04/Kconfig
+++ b/drivers/platform/x86/tuxedo/nb04/Kconfig
@@ -15,3 +15,15 @@ config TUXEDO_NB04_WMI_AB
 	  virtual HID LampArray device.
 
 	  When compiled as a module it will be called tuxedo_nb04_wmi_ab.
+
+config TUXEDO_NB04_WMI_NOTIFY
+	tristate "TUXEDO NB04 WMI Notify Platform Driver"
+	depends on ACPI_WMI
+	depends on INPUT
+	select INPUT_SPARSEKMAP
+	help
+	  This driver implements the WMI notify events found on TUXEDO
+	  notebooks with board vendor NB04. This is necessary to support
+	  all hotkeys available on the keyboard.
+
+	  When compiled as a module it will be called tuxedo_nb04_wmi_notify.
diff --git a/drivers/platform/x86/tuxedo/nb04/Makefile b/drivers/platform/x86/tuxedo/nb04/Makefile
index c963e0d60505..7999dc7e5343 100644
--- a/drivers/platform/x86/tuxedo/nb04/Makefile
+++ b/drivers/platform/x86/tuxedo/nb04/Makefile
@@ -8,3 +8,6 @@
 tuxedo_nb04_wmi_ab-y			:= wmi_ab.o
 tuxedo_nb04_wmi_ab-y			+= wmi_util.o
 obj-$(CONFIG_TUXEDO_NB04_WMI_AB)	+= tuxedo_nb04_wmi_ab.o
+
+tuxedo_nb04_wmi_notify-y		:= wmi_notify.o
+obj-$(CONFIG_TUXEDO_NB04_WMI_NOTIFY)	+= tuxedo_nb04_wmi_notify.o
diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_notify.c b/drivers/platform/x86/tuxedo/nb04/wmi_notify.c
new file mode 100644
index 000000000000..56e4ed2bf36f
--- /dev/null
+++ b/drivers/platform/x86/tuxedo/nb04/wmi_notify.c
@@ -0,0 +1,144 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * This driver implements keyboard hotkeys found on TUXEDO notebooks with
+ * board vendor NB04.
+ *
+ * Copyright (C) 2023-2024 Christoffer Sandberg <cs@tuxedo.de>
+ * Copyright (C) 2024-2025 Werner Sembach <wse@tuxedocomputers.com>
+ * Copyright (C) 2026 Aaron Erhardt <aer@tuxedocomputers.com>
+ */
+
+#include <linux/device.h>
+#include <linux/device/devres.h>
+#include <linux/dmi.h>
+#include <linux/input.h>
+#include <linux/input/sparse-keymap.h>
+#include <linux/module.h>
+#include <linux/wmi.h>
+
+static const struct wmi_device_id tux_device_ids[] = {
+	{ .guid_string = "96A786FA-690C-48FB-9EB3-FA9BC3D92300" },
+	{ }
+};
+MODULE_DEVICE_TABLE(wmi, tux_device_ids);
+
+struct tux_drv_data {
+	struct input_dev *idev;
+};
+
+enum tux_wmi_notify_event {
+	TUX_WMI_NOTIFY_EVENT_TOUCHPAD			= 0x06,
+	TUX_WMI_NOTIFY_EVENT_MICROPHONE_MICMUTE		= 0x07,
+	TUX_WMI_NOTIFY_EVENT_KB_BRIGHTNESS_UP		= 0x08,
+	TUX_WMI_NOTIFY_EVENT_KB_BRIGHTNESS_DOWN		= 0x09,
+};
+
+static const struct key_entry tux_key_map[] = {
+	{ KE_KEY, TUX_WMI_NOTIFY_EVENT_MICROPHONE_MICMUTE,	{ KEY_MICMUTE } },
+	{ KE_KEY, TUX_WMI_NOTIFY_EVENT_TOUCHPAD,		{ KEY_TOUCHPAD_TOGGLE } },
+	{ KE_KEY, TUX_WMI_NOTIFY_EVENT_KB_BRIGHTNESS_DOWN,	{ KEY_KBDILLUMDOWN } },
+	{ KE_KEY, TUX_WMI_NOTIFY_EVENT_KB_BRIGHTNESS_UP,	{ KEY_KBDILLUMUP } },
+	{ KE_END, 0 }
+};
+
+static int tux_probe(struct wmi_device *wdev, const void *context __always_unused)
+{
+	struct tux_drv_data *drv_data;
+	struct input_dev *idev;
+	int ret;
+
+	drv_data = devm_kzalloc_obj(&wdev->dev, *drv_data);
+	if (!drv_data)
+		return -ENOMEM;
+
+	dev_set_drvdata(&wdev->dev, drv_data);
+
+	idev = devm_input_allocate_device(&wdev->dev);
+	if (!idev)
+		return -ENOMEM;
+
+	drv_data->idev = idev;
+	idev->name = "TUXEDO NB04 WMI notify";
+	idev->phys = "tuxedo_nb04_wmi_notify/input0";
+	idev->id.bustype = BUS_HOST;
+
+	ret = sparse_keymap_setup(idev, tux_key_map, NULL);
+	if (ret)
+		return ret;
+
+	return input_register_device(idev);
+}
+
+static void tux_notify(struct wmi_device *wdev, const struct wmi_buffer *data)
+{
+	struct tux_drv_data *drv_data = dev_get_drvdata(&wdev->dev);
+	const u8 *payload = data->data;
+	struct key_entry *entry;
+	/* min_event_size = 2 prevents invalid access. payload[0] is not relevant. */
+	u8 code = payload[1];
+
+	entry = sparse_keymap_entry_from_scancode(drv_data->idev, code);
+
+	if (!entry) {
+		dev_dbg(&wdev->dev, "Unknown event: %x\n", code);
+		return;
+	}
+
+	sparse_keymap_report_entry(drv_data->idev, entry, 1, true);
+}
+
+static struct wmi_driver tuxedo_nb04_wmi_notify_driver = {
+	.driver = {
+		.name = "tuxedo_nb04_wmi_notify",
+		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+	},
+	.id_table = tux_device_ids,
+	.probe = tux_probe,
+	.min_event_size = 2,
+	.notify_new = tux_notify,
+	.no_singleton = true,
+};
+
+/*
+ * We don't know if the WMI API is stable and how unique the GUID is for this
+ * ODM. To be on the safe side we only run this driver on tested devices defined
+ * by this list.
+ */
+static const struct dmi_system_id tux_tested_devices_dmi_table[] __initconst = {
+	{
+		/* TUXEDO Sirius 16 Gen1 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "TUXEDO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "APX958"),
+		},
+	},
+	{
+		/* TUXEDO Sirius 16 Gen2 */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "TUXEDO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "AHP958"),
+		},
+	},
+	{ }
+};
+
+static int __init tuxedo_nb04_wmi_notify_init(void)
+{
+	if (!dmi_check_system(tux_tested_devices_dmi_table))
+		return -ENODEV;
+
+	return wmi_driver_register(&tuxedo_nb04_wmi_notify_driver);
+}
+module_init(tuxedo_nb04_wmi_notify_init);
+
+static void __exit tuxedo_nb04_wmi_notify_exit(void)
+{
+	wmi_driver_unregister(&tuxedo_nb04_wmi_notify_driver);
+}
+module_exit(tuxedo_nb04_wmi_notify_exit);
+
+MODULE_DESCRIPTION("Virtual keyboard for hotkeys of TUXEDO NB04 devices");
+MODULE_AUTHOR("Christoffer Sandberg <cs@tuxedo.de>");
+MODULE_AUTHOR("Werner Sembach <wse@tuxedocomputers.com>");
+MODULE_AUTHOR("Aaron Erhardt <aer@tuxedocomputers.com>");
+MODULE_LICENSE("GPL");

---
base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
change-id: 20261215-nb04-bee90fe40744

Best regards,
--  
Aaron Erhardt <aer@tuxedocomputers.com>

