Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556653;
	b=aTZw0nBn0/sP5h6JXmHq4xZS5klzW6ylaO8YpDFSMY8ZunoiWsRISIMyFzjU8Sgtk3aL
	 fVBF5HUZDNDc2hEsDJnLoQOmpXCTo6evgjLiPBTBSdBa75ZWT2RjEHTRrbYs8T9YO0vsz
	 WX5RDY8OOrguTZkIuD4SaIKddiq3eEgm/1FFFTsK9wwgzhBMiINC2CqKkg6Kb4ks35UOG
	 b8o7X9ix4O4dAWqbU0p9wP0ySlcO5sFxBw75Gs2X1OpRlVgs6fF25wYbV5aGtzcZAAIvE
	 wLAw30pUh06haBz/tYbgGGWBJvwtJ30UlTeXR3PsRBKzhHrweUYxXp4MzEKcH4IKzLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556653;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=ZKcyJce5ZS13TP/pj+UJnSO8IrSuwajQlrk/GrKkANI=;
	b=uBFZ6AFslUpF3JWsu+SbxkDkNxXmBCmjcJJSx9Z35Zvfw3yR17241I0xaWmwL6vjtaEx
	 eVo4WO1p5I9CIkbLAD0y92fMVSsvslTTY3AMBaBB3DPsuzG9xjYrjtnXkwQK46kleYJAP
	 peOJkGoDT97kfTzblyndumOls15WMZEdFqIMe8Pxc8OZD9dGy+oeBX1Qf7MVqxOufTEJl
	 3oZi+5zdc5EH756A6+0iwnb0pi8WZkFUsJmIFKda5pgaAKLvDrKosu2UhDu0wAoxVWSxA
	 PAfr8ZOi7wP+VbepggHAKhPjm4/mluekZBsUrTaUwUKWBnZ34Ojzw6lZgP83ZWki//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=in+bxWeh;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41375606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 15:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41375606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=in+bxWeh
DKIM2-Signature:  i=1; m=1; t=1798556650;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:lmwUr7qHhQe97tMrkgWVoMhDlJC/
   6FHfoPs8nOqoiH4eTS0F31zoS+gS6qRPM6o4lO4PPJLWR07nH6mHUQ8BH5RD7G2LlrL0Jf/q2Ht
   Oxi9/Ln9k4MxYKvjrJoG2o/JGuWoCCxQkLnoomQHyeQ50ShDUUov+Kv0Qp+yN8K0Lp22191XIKj
   6Bqt+KaIsCUQznXyeOWjEObCHomEfTwY584Tq5ftceA1XWSW4ADMct5CovQ7VIMj/BiT47GOHHz
   Ds6L+BsjPjcNeG9IdYqY7/nlMFHVA2L6ElaKI+DVJw7iVuHI2HpXFFw0pnS92VFK/CAs6U7FHDM
   R7Cqb59ew5hJxg==;
Message-Instance:  m=1;
 h=sha256:
   f14WPJSo9FmecOAhF1G2WyXLgyoHog+EyS1p3MikNTQ=:
   17Dp9O0lWxKg63lEtdgHkHp17cCwoc42d88n82Zf4zE=,
  sha512:
   VqV/RH/wpwOoYPs/4h6pPXZjnolvTJnGDilPKkqUpb93nDFMK7w9Pb5l7F4grKmJvjkvgAbfNFaEYhf8CE3h9w==:
   Xi1vAYsfLhhlt9nFkVVVMPM+K8SSe1eqC+C9iB18IwerauMKMnFyV/tzuZIyH02bGQTmZE3zZ4cg/cBBoF9PUA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798556623; x=1799161423; i=w_armin@gmx.de;
	bh=ZKcyJce5ZS13TP/pj+UJnSO8IrSuwajQlrk/GrKkANI=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=in+bxWehKes11rttJ+186y8uGYnmOaeg2tDD50BM8bZ0V04e0RNPDYAhbiebeNvv
	 w5yaY7vUN+bQ9OIS7wFnmgp6+jHOkiRq89/hIM4IzvUs6v2MEHHmGEdetqsApN0Ar
	 fYttILn0OZFb4+LzfOQZ4wG6rzCvPviiZ5i5FBT7DH9iLyiCebvYUUOF7l2IQmupV
	 cE850A6ZdxH61g5EyAsewXqjRbIHLFOX0JxyikcHm+3pI1RD9dNEbXHJnXgDutwia
	 WcjfG846q8CyT+qO3P0gQggtRM4JAUETKmH8pIIV2XVMlXP+XYvZ+nywsPQmTiZBF
	 5ztqinARHQghtM3KSg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MMofW-1y1C383hye-00Ls6J; Tue, 29
 Dec 2026 16:03:42 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: james@equiv.tech,
	sebastian.englbrecht@kabelmail.de
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	hansg@kernel.org
Subject: [RFC PATCH v3 1/2] platform/x86: hp-wmi: Rework event handling
Date: Tue, 29 Dec 2026 16:02:16 +0100
Message-ID: <20261229150337.21311-2-W_Armin@gmx.de>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229150337.21311-1-W_Armin@gmx.de>
References: <20261229150337.21311-1-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:1h7J5sGN2KCi/eF9lyVBc0+FW2p7hH83CkYIzmM4SaWdQP9U0R8
 pqGHgdu/uR4xfzqi3fsSTCw7LSI8dzmM0wnpzVH5KC0cc08ECQfAYBmwYNq1xXIjd2ZDoDa
 1mGManrPqX3cUvkdCzoAPzOk59mveEbYqG602SuWUDe8szIHqMw/j1suB7aSW3Ytkhz6b9t
 jg/wFo6m/CiyAWrTW/pjQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:YuMEYATMKoA=;+qthX6yHsMaWpVZYy2jd8gw3zeJ
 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
 CKS2rEbN1p2H1MMgEHtj52htz3WPu1t5QKoWg==

The hp-wmi-sensors and hp-wmi drivers both try to register a legacy
notify handler for the same event GUID, so only a single driver can
successfully probe. Introduce a third driver for multiplexing the
WMI events from said event GUID. This allows both driver to work
side-by-side.

Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 Documentation/hwmon/hp-wmi-sensors.rst     |   4 -
 MAINTAINERS                                |   7 ++
 drivers/hwmon/Kconfig                      |   1 +
 drivers/hwmon/hp-wmi-sensors.c             |  66 ++++--------
 drivers/platform/Kconfig                   |   2 +
 drivers/platform/Makefile                  |   1 +
 drivers/platform/hp/Kconfig                |  14 +++
 drivers/platform/hp/Makefile               |   7 ++
 drivers/platform/hp/hp-wmi-event.c         | 116 +++++++++++++++++++++
 drivers/platform/x86/hp/Kconfig            |   1 +
 drivers/platform/x86/hp/hp-wmi.c           |  49 +++++----
 include/linux/platform_data/hp-wmi-event.h |  23 ++++
 12 files changed, 218 insertions(+), 73 deletions(-)
 create mode 100644 drivers/platform/hp/Kconfig
 create mode 100644 drivers/platform/hp/Makefile
 create mode 100644 drivers/platform/hp/hp-wmi-event.c
 create mode 100644 include/linux/platform_data/hp-wmi-event.h

diff --git a/Documentation/hwmon/hp-wmi-sensors.rst b/Documentation/hwmon/=
hp-wmi-sensors.rst
index a6bca9aecdde..833983682dbd 100644
=2D-- a/Documentation/hwmon/hp-wmi-sensors.rst
+++ b/Documentation/hwmon/hp-wmi-sensors.rst
@@ -119,10 +119,6 @@ See [#]_ for more details and Managed Object Format (=
MOF) definitions.
 Known issues and limitations
 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
=20
=2D- If the existing hp-wmi driver for non-business-class HP systems is al=
ready
-  loaded, ``alarm`` attributes will be unavailable even on systems that
-  support them. This is because the same WMI event GUID used by this driv=
er
-  for ``alarm`` attributes is used on those systems for e.g. laptop hotke=
ys.
 - Dubious sensor hardware and inconsistent BIOS WMI implementations have =
been
   observed to cause inaccurate readings and peculiar behavior, such as al=
arms
   failing to occur or occurring only once per boot.
diff --git a/MAINTAINERS b/MAINTAINERS
index 13dfb6e45c77..2538585ae170 100644
=2D-- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12328,6 +12328,13 @@ L:	platform-driver-x86@vger.kernel.org
 S:	Orphan
 F:	drivers/platform/x86/hp/tc1100-wmi.c
=20
+HP WMI EVENT MULTIPLEXER
+M:	Armin Wolf <W_Armin@gmx.de>
+L:	platform-driver-x86@vger.kernel.org
+S:	Odd fixes
+F:	drivers/platform/hp/hp-wmi-event.c
+F:	include/linux/platform_data/hp-wmi-event.h
+
 HP WMI HARDWARE MONITOR DRIVER
 M:	James Seo <james@equiv.tech>
 L:	linux-hwmon@vger.kernel.org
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
index 000000000000..3e6d435c5ab5
=2D-- /dev/null
+++ b/drivers/platform/hp/hp-wmi-event.c
@@ -0,0 +1,116 @@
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
+static BLOCKING_NOTIFIER_HEAD(hp_wmi_event_chain_head);
+
+/**
+ * hp_wmi_event_device_exists - Check if a compatible WMI event device ex=
ists
+ *
+ * Check if a compatible WMI event device has been detected by the WMI dr=
iver core.
+ *
+ * Return: True if a compatible device exists or false if not.
+ */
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
+/**
+ * hp_wmi_event_register_notifier - Register a notifier for WMI events
+ * @nb: Notifier for receiving WMI events
+ *
+ * Register a notifier for WMI events. The ACPI object payload of the WMI=
 event
+ * will be passed as the data pointer to the notifier callback.
+ *
+ * Return: 0 if successful or negative errno on error.
+ */
+int hp_wmi_event_register_notifier(struct notifier_block *nb)
+{
+	return blocking_notifier_chain_register(&hp_wmi_event_chain_head, nb);
+}
+EXPORT_SYMBOL_NS_GPL(hp_wmi_event_register_notifier, "HP_WMI_EVENT");
+
+/**
+ * hp_wmi_event_unregister_notifier - Unregister a notifier for WMI event=
s
+ * @nb: Notifier to unregister
+ *
+ * Unregister a notifier previously registered using hp_wmi_event_registe=
r_notifier().
+ */
+void hp_wmi_event_unregister_notifier(struct notifier_block *nb)
+{
+	blocking_notifier_chain_unregister(&hp_wmi_event_chain_head, nb);
+}
+EXPORT_SYMBOL_NS_GPL(hp_wmi_event_unregister_notifier, "HP_WMI_EVENT");
+
+/**
+ * devm_hp_wmi_event_register_notifier - Register a device-managed notifi=
er for WMI events
+ * @dev: Device for managing the lifetime of the notifier
+ * @nb: Notifier for receiving WMI events
+ *
+ * Device-managed variant of hp_wmi_event_register_notifier().
+ *
+ * Return: 0 if successful or negative errno on error.
+ */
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
index 2c242b121036..20c8b4295098 100644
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
@@ -39,6 +41,7 @@
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/types.h>
+#include <linux/wmi.h>
 #include <linux/workqueue.h>
=20
 #include <acpi/battery.h>
@@ -46,13 +49,17 @@
 MODULE_AUTHOR("Matthew Garrett <mjg59@srcf.ucam.org>");
 MODULE_DESCRIPTION("HP laptop WMI driver");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("HP_WMI_EVENT");
=20
-MODULE_ALIAS("wmi:95F24279-4D7B-4334-9387-ACCDC67EF61C");
-MODULE_ALIAS("wmi:5FB7F034-2C63-45E9-BE91-3D44E2C707E4");
-
-#define HPWMI_EVENT_GUID "95F24279-4D7B-4334-9387-ACCDC67EF61C"
 #define HPWMI_BIOS_GUID "5FB7F034-2C63-45E9-BE91-3D44E2C707E4"
=20
+static const struct wmi_device_id hp_wmi_id_table[] =3D {
+	{ HPWMI_BIOS_GUID, NULL},
+	{ HP_WMI_EVENT_GUID, NULL },
+	{ }
+};
+MODULE_DEVICE_TABLE(wmi, hp_wmi_id_table);
+
 enum hp_ec_offsets {
 	HP_EC_OFFSET_UNKNOWN				=3D 0x00,
 	HP_NO_THERMAL_PROFILE_OFFSET			=3D 0x01,
@@ -1693,18 +1700,15 @@ static struct attribute *hp_wmi_attrs[] =3D {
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
@@ -1719,7 +1723,7 @@ static void hp_wmi_notify(union acpi_object *obj, vo=
id *context)
 		event_data =3D *(location + 2);
 	} else {
 		pr_info("Unknown buffer length %d\n", obj->buffer.length);
-		return;
+		return NOTIFY_OK;
 	}
=20
 	switch (event_id) {
@@ -1822,11 +1826,16 @@ static void hp_wmi_notify(union acpi_object *obj, =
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
@@ -1863,11 +1872,9 @@ static int __init hp_wmi_input_setup(void)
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
@@ -1876,7 +1883,7 @@ static int __init hp_wmi_input_setup(void)
 	return 0;
=20
  err_uninstall_notifier:
-	wmi_remove_notify_handler(HPWMI_EVENT_GUID);
+	hp_wmi_event_unregister_notifier(&hp_wmi_notifier);
  err_free_dev:
 	input_free_device(hp_wmi_input_dev);
 	return err;
@@ -1884,7 +1891,7 @@ static int __init hp_wmi_input_setup(void)
=20
 static void hp_wmi_input_destroy(void)
 {
-	wmi_remove_notify_handler(HPWMI_EVENT_GUID);
+	hp_wmi_event_unregister_notifier(&hp_wmi_notifier);
 	input_unregister_device(hp_wmi_input_dev);
 }
=20
@@ -3393,7 +3400,7 @@ static void __init setup_active_board_params(void)
=20
 static int __init hp_wmi_init(void)
 {
-	int event_capable =3D wmi_has_guid(HPWMI_EVENT_GUID);
+	int event_capable =3D hp_wmi_event_device_exists();
 	int bios_capable =3D wmi_has_guid(HPWMI_BIOS_GUID);
 	int err, tmp =3D 0;
=20
@@ -3458,7 +3465,7 @@ static void __exit hp_wmi_exit(void)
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
index 000000000000..2fc9051c0cd3
=2D-- /dev/null
+++ b/include/linux/platform_data/hp-wmi-event.h
@@ -0,0 +1,23 @@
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
+#include <linux/types.h>
+
+#define HP_WMI_EVENT_GUID "95F24279-4D7B-4334-9387-ACCDC67EF61C"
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

