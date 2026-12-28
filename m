Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491286;
	b=jFvO335bt0n89SPNzYXCKNKh47JhxqG3ZbQRJmYYqEV+12lpILsPpatNMJ2dRGK8xTa0
	 hLOM+Zkp9bEluU30oK1IQEpjtiyIIliFkIyZy5eoto5N7VYBH91srqlX63sysHSwBK+g8
	 E7eepzXeLMq0/gXvju+oiiMAHRdk/smkJID2Zqt5FsA9o8jCEgevWYA21ctpkpAPVgR5P
	 fY5pw+dCrnzwih6AZ4ioKNcijQduVVFBWn6c9LrpMw+Mdm2An6n7+VtwiwoEl9+rao8ew
	 ytfgY7VjX2t1ItApolQi8P94wy8BdulltzNedUrgV3wqxtJRlod/I/zEhnRqxoqYFQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491286;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=sEHWKB5008m6+VKxzASCl62fR3oowTcG8Gh+k2D67RE=;
	b=Qi2iB2vbv+iLSMJ5n0Aimm+HJQ19KnYsnvrVvr0SEMEv6S2XMX4EUw/QT59LwMuG9S+m
	 2UxXIByZBqu07pa4u3AXfFQYoIS/r7/IvbKjeTBvM/LuqWSWmSQCzXKxJIMAFZ3W5yshF
	 2obUGfvNdU3PX0om+YGB+TmtaR8le3/AryA/EEkV/8UrQB0L/04e3/U/5KAzNnsHZ7ORK
	 jVBRPoV5eILS7Wr3Z0ocQAzkdYTNHjfka31+l/jxmJ29x02RTRBjeZ0CcUyA5qvwc1jUW
	 alQ+JJdChgMrijuY0fV7vSqUhSafxUjdv+k0trb7APQB1oEICQKvOIBw93ufB6TIbFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=iwsOH+eM;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E19A606A682
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 20:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E19A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=iwsOH+eM
DKIM2-Signature:  i=1; m=1; t=1798491283;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:Unoej0+XkKFW2T04bYHsJwBooa3O
   j8SbST0rNvE+jBAJhclrivDLhxf7ydr5KsADffYM+JS82AymegvZ+JhDPR222fYFFXtLPhGON5S
   9e97/IIXhqx+EzvoqTYzG2DA2WZiP4oWyyG7TXz/XjImmMNeYm/oRxG1AVTLjYLl0cwyt6EivCY
   Azoe6ZQatcD9G6uR7oFzZEHrBsaHR2yqdHJVnQlJIw7uI0LLr1VNcYf88ItxkMCmR+r2dMs2DtR
   pEDNO5v2pkk0mLo1N9oQglUJ1iWOXkeENbmLzpCsLhUVDisKGzQK+KNTHpHVdKAq8O+pt01cPB2
   Tvr9CiGGsCcnsg==;
Message-Instance:  m=1;
 h=sha256:
   JjQwlGIir9nI9xa82tYzyFvjkQnoj3uM43JxevO0r/w=:
   vMsxorsBDpDeo6hddth5gbYg4lnBx/c3udfxowVsXJw=,
  sha512:
   sM+lfPvhOz6DxnDluBuv71TH/MtC9YAq4ksr9M9M/+ON67Ey0ehjxXRn7Z1Pe2UAvP73R3Z4QIAFSuwIdTXSCw==:
   B0aQY80KOuEGvWW/+bN037+Rg8sRIEKjixpCVSuq7GPoP34hin/viBatC6S7F0QI4PWS3dVsW0fBdQFrnTqyIg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798491264; x=1799096064; i=w_armin@gmx.de;
	bh=sEHWKB5008m6+VKxzASCl62fR3oowTcG8Gh+k2D67RE=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=iwsOH+eMzDqV8MGhj10b9PvWg17sVpF+DAnh71MiNzBchlvYC7vlYLsc0ggTU6GT
	 386TbrGJJ9MFycpJnPyyF9iu9jXQ5IBHDrhDOXI0bPcd/H2AGFdToWGJLliYGIHax
	 480B8jtgPhM1sNg2x/NJJXmeiHunWkHU4ZBNy1OawhTTtYZaiiYjhmRH6JsnJlZ+A
	 SOWnUOM9RmJ5VGZ7QaNCbUuVh9jjrv8X4I5iFJi1OO7+pMuOeFsLvMPUjN9WE/mPF
	 fFskOYLxDXx7/sQ9FfuBHIPqGj/u88QLNe063XAOZ8m9vlh7vkhIJsRNPCMoc5MrU
	 9FgsOHgE8h4QKoLjJQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MEFvj-1xatKs2dZV-00Cu9E; Mon, 28
 Dec 2026 21:54:23 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: james@equiv.tech,
	sebastian.englbrecht@kabelmail.de
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	hansg@kernel.org
Subject: [RFC PATCH 1/2] platform/x86: hp-wmi: Rework event handling
Date: Mon, 28 Dec 2026 21:52:14 +0100
Message-ID: <20261228205418.10433-2-W_Armin@gmx.de>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228205418.10433-1-W_Armin@gmx.de>
References: <20261228205418.10433-1-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:ok0K25yP30DRCkCzGHIoesG7NT6xdyuHi/mxwiiC1xAQyCyDxFh
 zj51t8HhT7x1nWG1yc0rjbKfaJIb/3RQr/nkqziJFHI/zcq2q4SBWMzkdJ3+4E+keftHRvG
 Fzsw2D6D/6S4re8WM5LDV/MBRBjnvm0xrAhGT2kvWySvYi5Mba8MW5hlRG2PyyhhT5HJZoU
 enErsTx15ui5tL0Em55Cg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:cAbSnh/h3UA=;LI2K7Ko1BXri+CFabUklwBUYKPb
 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
 G7Bwc3

The hp-wmi-sensors and hp-wmi drivers both try to register a legacy
notify handler for the same event GUID, so only a single driver can
successfully probe. Introduce a third driver for multiplexing the
WMI events from said event GUID. This allows both driver to work
side-by-side.

Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 MAINTAINERS                                |  7 +++
 drivers/hwmon/Kconfig                      |  1 +
 drivers/hwmon/hp-wmi-sensors.c             | 67 +++++---------------
 drivers/platform/x86/hp/Kconfig            | 11 ++++
 drivers/platform/x86/hp/Makefile           |  1 +
 drivers/platform/x86/hp/hp-wmi-event.c     | 72 ++++++++++++++++++++++
 drivers/platform/x86/hp/hp-wmi.c           | 39 ++++++------
 include/linux/platform_data/hp-wmi-event.h | 20 ++++++
 8 files changed, 149 insertions(+), 69 deletions(-)
 create mode 100644 drivers/platform/x86/hp/hp-wmi-event.c
 create mode 100644 include/linux/platform_data/hp-wmi-event.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 13dfb6e45c77..7e699b63cd69 100644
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
+F:	drivers/platform/x86/hp/hp-wmi-event.c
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
index 54550b2ae9c6..7e0fe4e52ed4 100644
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
@@ -1997,21 +1975,9 @@ static int make_chip_info(struct hp_wmi_sensors *st=
ate, bool has_events)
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
-		return false;
-	}
-
-	err =3D devm_add_action_or_reset(dev, hp_wmi_devm_notify_remove, NULL);
-	if (err)
-		return false;
+	state->nb.notifier_call =3D hp_wmi_sensors_notify;
=20
-	return true;
+	return devm_hp_wmi_event_register_notifier(&state->wdev->dev, &state->nb=
);
 }
=20
 static int hp_wmi_sensors_init(struct hp_wmi_sensors *state)
@@ -2092,3 +2058,4 @@ module_wmi_driver(hp_wmi_sensors_driver);
 MODULE_AUTHOR("James Seo <james@equiv.tech>");
 MODULE_DESCRIPTION("HP WMI Sensors driver");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("HP_WMI_EVENT");
diff --git a/drivers/platform/x86/hp/Kconfig b/drivers/platform/x86/hp/Kco=
nfig
index 81a52194ff42..005ddccd355a 100644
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
@@ -52,6 +53,16 @@ config HP_WMI
 	  To compile this driver as a module, choose M here: the module will
 	  be called hp-wmi.
=20
+config HP_WMI_EVENT
+	tristate "HP WMI Event Multiplexer"
+	depends on ACPI_WMI
+	help
+	  This driver allows multiple consumers to receive HP WMI events, like
+	  hotkey presses or sensor updates.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called hp-wmi-event.
+
 config TC1100_WMI
 	tristate "HP Compaq TC1100 Tablet WMI Extras"
 	default m
diff --git a/drivers/platform/x86/hp/Makefile b/drivers/platform/x86/hp/Ma=
kefile
index e4f908a61acf..f91bee5f2af0 100644
=2D-- a/drivers/platform/x86/hp/Makefile
+++ b/drivers/platform/x86/hp/Makefile
@@ -7,5 +7,6 @@
 # Hewlett Packard
 obj-$(CONFIG_HP_ACCEL)		+=3D hp_accel.o
 obj-$(CONFIG_HP_WMI)		+=3D hp-wmi.o
+obj-$(CONFIG_HP_WMI_EVENT)	+=3D hp-wmi-event.o
 obj-$(CONFIG_TC1100_WMI)	+=3D tc1100-wmi.o
 obj-$(CONFIG_HP_BIOSCFG)	+=3D hp-bioscfg/
diff --git a/drivers/platform/x86/hp/hp-wmi-event.c b/drivers/platform/x86=
/hp/hp-wmi-event.c
new file mode 100644
index 000000000000..6f0796969186
=2D-- /dev/null
+++ b/drivers/platform/x86/hp/hp-wmi-event.c
@@ -0,0 +1,72 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * HP WMI event multiplexer.
+ *
+ * Copyright (C) 2026 Armin Wolf <W_Armin@gmx.de>
+ */
+
+#include <linux/acpi.h>
+#include <linux/device.h>
+#include <linux/export.h>
+#include <linux/module.h>
+#include <linux/notifier.h>
+#include <linux/platform_data/hp-wmi-event.h>
+#include <linux/types.h>
+#include <linux/wmi.h>
+
+static BLOCKING_NOTIFIER_HEAD(hp_wmi_event_chain_head);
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
diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp=
-wmi.c
index 2c242b121036..e94a93574094 100644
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
+	int event_capable =3D wmi_has_guid(HP_WMI_EVENT_GUID);
 	int bios_capable =3D wmi_has_guid(HPWMI_BIOS_GUID);
 	int err, tmp =3D 0;
=20
@@ -3458,7 +3459,7 @@ static void __exit hp_wmi_exit(void)
 	if (is_victus_s_thermal_profile())
 		victus_s_unregister_powersource_event_handler();
=20
-	if (wmi_has_guid(HPWMI_EVENT_GUID))
+	if (wmi_has_guid(HP_WMI_EVENT_GUID))
 		hp_wmi_input_destroy();
=20
 	if (camera_shutter_input_dev)
diff --git a/include/linux/platform_data/hp-wmi-event.h b/include/linux/pl=
atform_data/hp-wmi-event.h
new file mode 100644
index 000000000000..2177eb98bf52
=2D-- /dev/null
+++ b/include/linux/platform_data/hp-wmi-event.h
@@ -0,0 +1,20 @@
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
+#define HP_WMI_EVENT_GUID "95F24279-4D7B-4334-9387-ACCDC67EF61C"
+
+struct device;
+struct notifier_block;
+
+int hp_wmi_event_register_notifier(struct notifier_block *nb);
+void hp_wmi_event_unregister_notifier(struct notifier_block *nb);
+int devm_hp_wmi_event_register_notifier(struct device *dev, struct notifi=
er_block *nb);
+
+#endif
=2D-=20
2.98.0

