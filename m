Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513122;
	b=VVsjXr5RRgeyjMTTVynW/9pLUr2yMebMn5i7CzsWVWykDO8ebqrBmw0MX6qX2G3EPDzx
	 /4C5u/kNSLP+V93pyqVf4RmX3sgJveVSfUaCFKIUBmJjNxj1Z3ZA92UfmQ8S/+6D3pvwu
	 puciAxfeFp1bQFbScgcOTFw3zePyT2ARFZZz/v/MxRgTx8a1RyEG2lINs6omArtwZ13kj
	 l4PgjQrFp1SBejEYxqwioKoct9DYsNZl+uAHxmVSCo8rC35HddaYzP+r+un9o2E6NkEnZ
	 xUEKqNtsKY4vEgJYkXAvYturyDAy/jj6bRpu3mcWQQ4ni0mA07zklDA+4qNlLGjS0oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513122;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=slxGUzVt2muQKVIB3/i9pFkquxF2kPp80X5cD1cM2co=;
	b=4T6606bBegF+JBCWAD/ufEFbA/WPa5wPNfWPowkMiBIeDU7ETy9jb0j0YjQDKpHk4ncC
	 CXKE++dnMc2Qe12JV5bdVpX5cB0tY94P9W3BDsOU+6IWrC/mSSy5DqHsVYIa6tKDRa0E2
	 1C88cZdS0XATiW6eqeFk+QjgHyz0O9zGp4A3q0eRfqMIg7z2/6ofA+FbH77+tRem3Irym
	 Bj6D3jvBZNn/KQq+fpRVJAqa+8GRKwvMHi/5/a3i9gNgauHwzZAPSclH493UnCgFB9gcJ
	 NsyJ94HioPV+eXxnHPEHIYSNQ5KvXmFiQGaOEAH8eSk/1rHvqG11h/K56EdzYMVDWHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=OfK6AXcf;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FEA606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 02:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58FEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=OfK6AXcf
DKIM2-Signature:  i=1; m=1; t=1798513119;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:MuDenIGP42OtJEvAmMg0scaTEB4X
   4Aurnu8OLZIpk1vXXWjb5MwgkOl1/pW0thUMX5zA/Th4ccoG5YCLCoxFPkqEvu7TIVlxm4uCFRw
   CzqtoSmnpe2L/OiRV1P53CujuBuxLd/oddVoVxN7DnAbxYAMTT6s3F/8ey+iouDmhVdKcAF6ba2
   OoV0xeTtXJoP0A0t965KPjcnVCtv2cvKhy2WsG8bo5QM3hgjubPsXwuXZ9utnphY0VMGGyPlcKQ
   Oly4k/sCaTUiw7dhxsKBHatxPge49Tx7vdho8DNPfyPa1c27DvF1bb/Z1r19unlsNyD5jXj9gOn
   8becyx5m+L54Hg==;
Message-Instance:  m=1;
 h=sha256:
   98AWylyXQx9vCw+cQK1r0mhS0X2WZ/AJ2R5Tr45p044=:
   WiRpJidJuOhDQCR1aHuxgQLjH53bt6qE+Q3f2MDkw1I=,
  sha512:
   7R0fhnJqHi5th+qHBHTEzPe2ACVLxUCY0nWts2cEeAKDgO80w2Ynaou2m5UOwaY/dZrPWoU0uL1f/Em6jFUBBQ==:
   Xv68+dbk0GcSlIVO/DtxONIzYrlniYSUBqGTCohkEoLvrIVWIUVU3d/kxMGqaxTBQeBeGFdn48usxVmGa5o8jw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798513100; x=1799117900; i=w_armin@gmx.de;
	bh=slxGUzVt2muQKVIB3/i9pFkquxF2kPp80X5cD1cM2co=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=OfK6AXcfsEa1lY80QBAzadgxT8389pH8NI0WSb2ThR5MHD/HgbDl5BOd7mKqoGen
	 3IhMII9AUceBcYKPCEzQbFMV0gNop/P79nDkWTcze6cXehDMwehjjbfvF31GgD1uu
	 7hZCEQ0uV0YKMgXV/iYLYEnYKBrCmHGUMvJLhTwYrE9WBRV2V1QtiEPMY190cmzYX
	 63Xw8jxyJKNZmb6mL/TQPD7WIhaRaCDwNhzTWuFVKbrV0Kt8sosau4VHaSP+f8D28
	 0GqxvPs/h/Se/rgOcTUQleB00SFIEYwtUcHbu1ergU+w+4qtL+Fi2blZR/6L933Fj
	 L5gPwCn5BfKwhhXCag==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MrhUE-1y5bE82pb2-00qeV0; Tue, 29
 Dec 2026 03:58:20 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: james@equiv.tech,
	sebastian.englbrecht@kabelmail.de
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	hansg@kernel.org
Subject: [RFC PATCH v2 1/2] platform/x86: hp-wmi: Rework event handling
Date: Tue, 29 Dec 2026 03:57:18 +0100
Message-ID: <20261229025814.443870-2-W_Armin@gmx.de>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229025814.443870-1-W_Armin@gmx.de>
References: <20261229025814.443870-1-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:m4CT3nxMO+6UOT27zbQuxZhXphIiuuLZBybKh/TeiKfz7qFAOos
 PGcRtsR+gNgt3prwXrZ3Mxplfis5dN7THT2SjtFLGq9G1DqsNiHLW3s+Rm19Sy53xRsFRGR
 Othxf7YgUvWrluFs1nzwE6GFOL3peHGfTKqwDDYMalVbVntKS6A267a1P/2hHFL4xqoND0A
 SRPxLrHirQtVua5DA4LpA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:AWciYBLDca8=;h5CSCooi7WaBq35pKUqiPBOasQq
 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

The hp-wmi-sensors and hp-wmi drivers both try to register a legacy
notify handler for the same event GUID, so only a single driver can
successfully probe. Introduce a third driver for multiplexing the
WMI events from said event GUID. This allows both driver to work
side-by-side.

Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 MAINTAINERS                                |  7 ++
 drivers/hwmon/Kconfig                      |  1 +
 drivers/hwmon/hp-wmi-sensors.c             | 66 +++++-----------
 drivers/platform/Kconfig                   |  2 +
 drivers/platform/Makefile                  |  1 +
 drivers/platform/hp/Kconfig                | 14 ++++
 drivers/platform/hp/Makefile               |  7 ++
 drivers/platform/hp/hp-wmi-event.c         | 87 ++++++++++++++++++++++
 drivers/platform/x86/hp/Kconfig            |  1 +
 drivers/platform/x86/hp/hp-wmi.c           | 39 +++++-----
 include/linux/platform_data/hp-wmi-event.h | 19 +++++
 11 files changed, 177 insertions(+), 67 deletions(-)
 create mode 100644 drivers/platform/hp/Kconfig
 create mode 100644 drivers/platform/hp/Makefile
 create mode 100644 drivers/platform/hp/hp-wmi-event.c
 create mode 100644 include/linux/platform_data/hp-wmi-event.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 13dfb6e45c77..aaf7e376ed88 100644
=2D-- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12335,6 +12335,13 @@ S:	Maintained
 F:	Documentation/hwmon/hp-wmi-sensors.rst
 F:	drivers/hwmon/hp-wmi-sensors.c
=20
+HP WMI EVENT MULTIPLEXER
+M:	Armin Wolf <W_Armin@gmx.de>
+L:	platform-driver-x86@vger.kernel.org
+S:	Odd fixes
+F:	drivers/platform/hp/hp-wmi-event.c
+F:	include/linux/platform_data/hp-wmi-event.h
+
 HPET:	High Precision Event Timers driver
 M:	Clemens Ladisch <clemens@ladisch.de>
 S:	Maintained
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 5d908c976ad6..73293eeb913b 100644
=2D-- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2985,6 +2985,7 @@ config SENSORS_HONOR_FMI
 config SENSORS_HP_WMI
 	tristate "HP WMI Sensors"
 	depends on ACPI_WMI
+	select HP_WMI_EVENT
 	help
 	  If you say yes here you get support for the ACPI hardware monitoring
 	  interface found in HP (and some HP Compaq) business-class computers.
diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sensors=
.c
index 54550b2ae9c6..3a97b054994f 100644
=2D-- a/drivers/hwmon/hp-wmi-sensors.c
+++ b/drivers/hwmon/hp-wmi-sensors.c
@@ -22,17 +22,19 @@
  */
=20
 #include <linux/acpi.h>
+#include <linux/container_of.h>
 #include <linux/debugfs.h>
 #include <linux/hwmon.h>
 #include <linux/jiffies.h>
 #include <linux/mutex.h>
 #include <linux/nls.h>
+#include <linux/notifier.h>
+#include <linux/platform_data/hp-wmi-event.h>
 #include <linux/units.h>
 #include <linux/wmi.h>
=20
 #define HP_WMI_EVENT_NAMESPACE		"root\\WMI"
 #define HP_WMI_EVENT_CLASS		"HPBIOS_BIOSEvent"
-#define HP_WMI_EVENT_GUID		"95F24279-4D7B-4334-9387-ACCDC67EF61C"
 #define HP_WMI_NUMERIC_SENSOR_GUID	"8F1F6435-9F42-42C8-BADC-0E9424F20C9A"
 #define HP_WMI_PLATFORM_EVENTS_GUID	"41227C2D-80E1-423F-8B8E-87E32755A0EB=
"
=20
@@ -397,6 +399,7 @@ struct hp_wmi_sensors {
 	bool intrusion;
=20
 	struct mutex lock;	/* Lock polling WMI and driver state changes. */
+	struct notifier_block nb;
 };
=20
 static bool is_raw_wmi_string(const u8 *pointer, u32 length)
@@ -1609,54 +1612,25 @@ static u8 match_temp_events(struct hp_wmi_sensors =
*state,
 	return count;
 }
=20
-/* hp_wmi_devm_debugfs_remove - devm callback for WMI event handler remov=
al */
-static void hp_wmi_devm_notify_remove(void *ignored)
-{
-	wmi_remove_notify_handler(HP_WMI_EVENT_GUID);
-}
-
-/* hp_wmi_notify - WMI event notification handler */
-static void hp_wmi_notify(union acpi_object *wobj, void *context)
+/* hp_wmi_sensors_notify - WMI event notification handler */
+static int hp_wmi_sensors_notify(struct notifier_block *nb, unsigned long=
 action, void *data)
 {
+	struct hp_wmi_sensors *state =3D container_of_const(nb, struct hp_wmi_se=
nsors, nb);
 	struct hp_wmi_info *temp_info[HP_WMI_MAX_INSTANCES] =3D {};
-	struct hp_wmi_sensors *state =3D context;
 	struct device *dev =3D &state->wdev->dev;
 	struct hp_wmi_event event =3D {};
+	union acpi_object *wobj =3D data;
 	struct hp_wmi_info *fan_info;
+	int ret =3D NOTIFY_DONE;
 	acpi_status err;
 	int event_type;
 	u8 count;
=20
-	/*
-	 * The following warning may occur in the kernel log:
-	 *
-	 *   ACPI Warning: \_SB.WMID._WED: Return type mismatch -
-	 *     found Package, expected Integer/String/Buffer
-	 *
-	 * After using [4] to decode BMOF blobs found in [3], careless copying
-	 * of BIOS code seems the most likely explanation for this warning.
-	 * HP_WMI_EVENT_GUID refers to \\.\root\WMI\HPBIOS_BIOSEvent on
-	 * business-class systems, but it refers to \\.\root\WMI\hpqBEvnt on
-	 * non-business-class systems. Per the existing hp-wmi driver, it
-	 * looks like an instance of hpqBEvnt delivered as event data may
-	 * indeed take the form of a raw ACPI_BUFFER on non-business-class
-	 * systems ("may" because ASL shows some BIOSes do strange things).
-	 *
-	 * In any case, we can ignore this warning, because we always validate
-	 * the event data to ensure it is an ACPI_PACKAGE containing a
-	 * HPBIOS_BIOSEvent instance.
-	 */
-
-	if (!wobj)
-		return;
-
 	mutex_lock(&state->lock);
=20
 	err =3D populate_event_from_wobj(dev, &event, wobj);
-	if (err) {
-		dev_warn(dev, "Bad event data (ACPI type %d)\n", wobj->type);
+	if (err)
 		goto out_free;
-	}
=20
 	event_type =3D classify_event(event.name, event.category);
 	switch (event_type) {
@@ -1680,11 +1654,15 @@ static void hp_wmi_notify(union acpi_object *wobj,=
 void *context)
 		break;
 	}
=20
+	ret =3D NOTIFY_OK;
+
 out_free:
 	devm_kfree(dev, event.name);
 	devm_kfree(dev, event.description);
=20
 	mutex_unlock(&state->lock);
+
+	return ret;
 }
=20
 static int init_platform_events(struct device *dev,
@@ -1997,21 +1975,12 @@ static int make_chip_info(struct hp_wmi_sensors *s=
tate, bool has_events)
=20
 static bool add_event_handler(struct hp_wmi_sensors *state)
 {
-	struct device *dev =3D &state->wdev->dev;
-	int err;
-
-	err =3D wmi_install_notify_handler(HP_WMI_EVENT_GUID,
-					 hp_wmi_notify, state);
-	if (err) {
-		dev_info(dev, "Failed to subscribe to WMI event\n");
+	if (!hp_wmi_event_device_exists())
 		return false;
-	}
=20
-	err =3D devm_add_action_or_reset(dev, hp_wmi_devm_notify_remove, NULL);
-	if (err)
-		return false;
+	state->nb.notifier_call =3D hp_wmi_sensors_notify;
=20
-	return true;
+	return devm_hp_wmi_event_register_notifier(&state->wdev->dev, &state->nb=
) >=3D 0;
 }
=20
 static int hp_wmi_sensors_init(struct hp_wmi_sensors *state)
@@ -2092,3 +2061,4 @@ module_wmi_driver(hp_wmi_sensors_driver);
 MODULE_AUTHOR("James Seo <james@equiv.tech>");
 MODULE_DESCRIPTION("HP WMI Sensors driver");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("HP_WMI_EVENT");
diff --git a/drivers/platform/Kconfig b/drivers/platform/Kconfig
index 952aaac6b9f3..876a3d9e8f0c 100644
=2D-- a/drivers/platform/Kconfig
+++ b/drivers/platform/Kconfig
@@ -59,3 +59,5 @@ source "drivers/platform/raspberrypi/Kconfig"
 source "drivers/platform/wmi/Kconfig"
=20
 source "drivers/platform/asus/Kconfig"
+
+source "drivers/platform/hp/Kconfig"
diff --git a/drivers/platform/Makefile b/drivers/platform/Makefile
index 24454f0cc92b..fd737d167917 100644
=2D-- a/drivers/platform/Makefile
+++ b/drivers/platform/Makefile
@@ -18,3 +18,4 @@ obj-$(CONFIG_ARM64_PLATFORM_DEVICES)	+=3D arm64/
 obj-$(CONFIG_BCM2835_VCHIQ)	+=3D raspberrypi/
 obj-$(CONFIG_ACPI_WMI)		+=3D wmi/
 obj-y				+=3D asus/
+obj-y				+=3D hp/
diff --git a/drivers/platform/hp/Kconfig b/drivers/platform/hp/Kconfig
new file mode 100644
index 000000000000..a297c7483cae
=2D-- /dev/null
+++ b/drivers/platform/hp/Kconfig
@@ -0,0 +1,14 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+#
+# HP Platform-Specific Drivers
+#
+
+config HP_WMI_EVENT
+	tristate "HP WMI Event Multiplexer"
+	depends on ACPI_WMI
+	help
+	  This driver allows multiple consumers to receive HP WMI events, like
+	  hotkey presses or sensor updates.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called hp-wmi-event.
diff --git a/drivers/platform/hp/Makefile b/drivers/platform/hp/Makefile
new file mode 100644
index 000000000000..e96da5f9bfe6
=2D-- /dev/null
+++ b/drivers/platform/hp/Makefile
@@ -0,0 +1,7 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+#
+# Makefile for linux/drivers/platform/hp
+# HP Platform-Specific Drivers
+#
+
+obj-$(CONFIG_HP_WMI_EVENT)	+=3D hp-wmi-event.o
diff --git a/drivers/platform/hp/hp-wmi-event.c b/drivers/platform/hp/hp-w=
mi-event.c
new file mode 100644
index 000000000000..7c2ae0246d20
=2D-- /dev/null
+++ b/drivers/platform/hp/hp-wmi-event.c
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * HP WMI event multiplexer.
+ *
+ * Copyright (C) 2026 Armin Wolf <W_Armin@gmx.de>
+ */
+
+#include <linux/acpi.h>
+#include <linux/bug.h>
+#include <linux/device.h>
+#include <linux/export.h>
+#include <linux/module.h>
+#include <linux/notifier.h>
+#include <linux/platform_data/hp-wmi-event.h>
+#include <linux/types.h>
+#include <linux/uuid.h>
+#include <linux/wmi.h>
+
+#define HP_WMI_EVENT_GUID "95F24279-4D7B-4334-9387-ACCDC67EF61C"
+
+static BLOCKING_NOTIFIER_HEAD(hp_wmi_event_chain_head);
+
+bool hp_wmi_event_device_exists(void)
+{
+	guid_t guid;
+
+	if (WARN_ON(guid_parse(HP_WMI_EVENT_GUID, &guid)))
+		return false;
+
+	return wmidev_exists(&guid);
+}
+EXPORT_SYMBOL_NS_GPL(hp_wmi_event_device_exists, "HP_WMI_EVENT");
+
+int hp_wmi_event_register_notifier(struct notifier_block *nb)
+{
+	return blocking_notifier_chain_register(&hp_wmi_event_chain_head, nb);
+}
+EXPORT_SYMBOL_NS_GPL(hp_wmi_event_register_notifier, "HP_WMI_EVENT");
+
+void hp_wmi_event_unregister_notifier(struct notifier_block *nb)
+{
+	blocking_notifier_chain_unregister(&hp_wmi_event_chain_head, nb);
+}
+EXPORT_SYMBOL_NS_GPL(hp_wmi_event_unregister_notifier, "HP_WMI_EVENT");
+
+int devm_hp_wmi_event_register_notifier(struct device *dev, struct notifi=
er_block *nb)
+{
+	return devm_blocking_notifier_chain_register(dev, &hp_wmi_event_chain_he=
ad, nb);
+}
+EXPORT_SYMBOL_NS_GPL(devm_hp_wmi_event_register_notifier, "HP_WMI_EVENT")=
;
+
+static void hp_wmi_event_notify(struct wmi_device *wdev, union acpi_objec=
t *obj)
+{
+	blocking_notifier_call_chain(&hp_wmi_event_chain_head, 0, obj);
+}
+
+/*
+ * GUID 95F24279-4D7B-4334-9387-ACCDC67EF61C usually refers to the hpqBEv=
nt WMI event
+ * used by the hp-wmi driver, but on many business-class systems the same=
 GUID refers
+ * to the HPBIOS_BIOSEvent WMI event used by the hp-wmi-sensors driver.
+ * Both WMI event classes can be distinguished by their ACPI payload, wit=
h hpqBEvnt
+ * usually containing a ACPI buffer and HPBIOS_BIOSEvent usually containi=
ng a ACPI package.
+ *
+ * TODO: Rework this once we have proper support for parsing binary MOF d=
ata inside the kernel.
+ */
+static const struct wmi_device_id hp_wmi_event_id_table[] =3D {
+	{ HP_WMI_EVENT_GUID, NULL },
+	{ }
+};
+MODULE_DEVICE_TABLE(wmi, hp_wmi_event_id_table);
+
+static struct wmi_driver hp_wmi_event_driver =3D {
+	.driver =3D {
+		.name =3D "hp-wmi-event",
+		.probe_type =3D PROBE_PREFER_ASYNCHRONOUS,
+	},
+	.id_table =3D hp_wmi_event_id_table,
+	.min_event_size =3D 8,
+	.notify =3D hp_wmi_event_notify,
+	.no_singleton =3D true,
+};
+
+module_wmi_driver(hp_wmi_event_driver);
+
+MODULE_AUTHOR("Armin Wolf <W_Armin@gmx.de>");
+MODULE_DESCRIPTION("HP WMI Event Multiplexer");
+MODULE_LICENSE("GPL");
diff --git a/drivers/platform/x86/hp/Kconfig b/drivers/platform/x86/hp/Kco=
nfig
index 81a52194ff42..cde607afea7f 100644
=2D-- a/drivers/platform/x86/hp/Kconfig
+++ b/drivers/platform/x86/hp/Kconfig
@@ -45,6 +45,7 @@ config HP_WMI
 	select INPUT_SPARSEKMAP
 	select PLATFORM_PROFILE
 	select HWMON
+	select HP_WMI_EVENT
 	help
 	  Say Y here if you want to support WMI-based hotkeys on HP laptops and
 	  to read data from WMI such as docking or ambient light sensor state.
diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp=
-wmi.c
index 2c242b121036..47b828514a7c 100644
=2D-- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -32,6 +32,8 @@
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/notifier.h>
+#include <linux/platform_data/hp-wmi-event.h>
 #include <linux/platform_device.h>
 #include <linux/platform_profile.h>
 #include <linux/power_supply.h>
@@ -46,11 +48,10 @@
 MODULE_AUTHOR("Matthew Garrett <mjg59@srcf.ucam.org>");
 MODULE_DESCRIPTION("HP laptop WMI driver");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("HP_WMI_EVENT");
=20
-MODULE_ALIAS("wmi:95F24279-4D7B-4334-9387-ACCDC67EF61C");
 MODULE_ALIAS("wmi:5FB7F034-2C63-45E9-BE91-3D44E2C707E4");
=20
-#define HPWMI_EVENT_GUID "95F24279-4D7B-4334-9387-ACCDC67EF61C"
 #define HPWMI_BIOS_GUID "5FB7F034-2C63-45E9-BE91-3D44E2C707E4"
=20
 enum hp_ec_offsets {
@@ -1693,18 +1694,15 @@ static struct attribute *hp_wmi_attrs[] =3D {
 };
 ATTRIBUTE_GROUPS(hp_wmi);
=20
-static void hp_wmi_notify(union acpi_object *obj, void *context)
+static int hp_wmi_notify(struct notifier_block *nb, unsigned long action,=
 void *data)
 {
+	union acpi_object *obj =3D data;
 	u32 event_id, event_data;
 	u32 *location;
 	int key_code;
=20
-	if (!obj)
-		return;
-	if (obj->type !=3D ACPI_TYPE_BUFFER) {
-		pr_info("Unknown response received %d\n", obj->type);
-		return;
-	}
+	if (obj->type !=3D ACPI_TYPE_BUFFER)
+		return NOTIFY_DONE;
=20
 	/*
 	 * Depending on ACPI version the concatenation of id and event data
@@ -1719,7 +1717,7 @@ static void hp_wmi_notify(union acpi_object *obj, vo=
id *context)
 		event_data =3D *(location + 2);
 	} else {
 		pr_info("Unknown buffer length %d\n", obj->buffer.length);
-		return;
+		return NOTIFY_OK;
 	}
=20
 	switch (event_id) {
@@ -1822,11 +1820,16 @@ static void hp_wmi_notify(union acpi_object *obj, =
void *context)
 		pr_info("Unknown event_id - %d - 0x%x\n", event_id, event_data);
 		break;
 	}
+
+	return NOTIFY_OK;
 }
=20
+static struct notifier_block hp_wmi_notifier =3D {
+	.notifier_call =3D hp_wmi_notify,
+};
+
 static int __init hp_wmi_input_setup(void)
 {
-	acpi_status status;
 	int err, val;
=20
 	hp_wmi_input_dev =3D input_allocate_device();
@@ -1863,11 +1866,9 @@ static int __init hp_wmi_input_setup(void)
 	if (!hp_wmi_bios_2009_later() && hp_wmi_bios_2008_later())
 		hp_wmi_enable_hotkeys();
=20
-	status =3D wmi_install_notify_handler(HPWMI_EVENT_GUID, hp_wmi_notify, N=
ULL);
-	if (ACPI_FAILURE(status)) {
-		err =3D -EIO;
+	err =3D hp_wmi_event_register_notifier(&hp_wmi_notifier);
+	if (err)
 		goto err_free_dev;
-	}
=20
 	err =3D input_register_device(hp_wmi_input_dev);
 	if (err)
@@ -1876,7 +1877,7 @@ static int __init hp_wmi_input_setup(void)
 	return 0;
=20
  err_uninstall_notifier:
-	wmi_remove_notify_handler(HPWMI_EVENT_GUID);
+	hp_wmi_event_unregister_notifier(&hp_wmi_notifier);
  err_free_dev:
 	input_free_device(hp_wmi_input_dev);
 	return err;
@@ -1884,7 +1885,7 @@ static int __init hp_wmi_input_setup(void)
=20
 static void hp_wmi_input_destroy(void)
 {
-	wmi_remove_notify_handler(HPWMI_EVENT_GUID);
+	hp_wmi_event_unregister_notifier(&hp_wmi_notifier);
 	input_unregister_device(hp_wmi_input_dev);
 }
=20
@@ -3393,7 +3394,7 @@ static void __init setup_active_board_params(void)
=20
 static int __init hp_wmi_init(void)
 {
-	int event_capable =3D wmi_has_guid(HPWMI_EVENT_GUID);
+	int event_capable =3D hp_wmi_event_device_exists();
 	int bios_capable =3D wmi_has_guid(HPWMI_BIOS_GUID);
 	int err, tmp =3D 0;
=20
@@ -3458,7 +3459,7 @@ static void __exit hp_wmi_exit(void)
 	if (is_victus_s_thermal_profile())
 		victus_s_unregister_powersource_event_handler();
=20
-	if (wmi_has_guid(HPWMI_EVENT_GUID))
+	if (hp_wmi_input_dev)
 		hp_wmi_input_destroy();
=20
 	if (camera_shutter_input_dev)
diff --git a/include/linux/platform_data/hp-wmi-event.h b/include/linux/pl=
atform_data/hp-wmi-event.h
new file mode 100644
index 000000000000..c6c1857995ae
=2D-- /dev/null
+++ b/include/linux/platform_data/hp-wmi-event.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * HP WMI event multiplexer.
+ *
+ * Copyright (C) 2026 Armin Wolf <W_Armin@gmx.de>
+ */
+
+#ifndef __HP_WMI_EVENT_H__
+#define __HP_WMI_EVENT_H__
+
+struct device;
+struct notifier_block;
+
+bool hp_wmi_event_device_exists(void);
+int hp_wmi_event_register_notifier(struct notifier_block *nb);
+void hp_wmi_event_unregister_notifier(struct notifier_block *nb);
+int devm_hp_wmi_event_register_notifier(struct device *dev, struct notifi=
er_block *nb);
+
+#endif
=2D-=20
2.98.0

