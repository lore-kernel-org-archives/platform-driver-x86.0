Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621675;
	b=obgtTBShniSlKPd3v+WLGjdVX6zMqA5Wjt33WsNNylwKbvQ4DQrxlcbRl4DEzmiRkLLO
	 fOL7/sFuFWK7jRxhpoCRdbLSjRSqhyzUyZzGJLSGD4op2uv4cE/4oy+/XqKh6fvDAgkir
	 1crPF0Rib25ZLkHNW/iNc3R00f0A4qH3IVddauH/6z5dLtS46Zhcr05EFKJqETFkHnIb0
	 Fyp9uOogiNzm0WkgtiVlnY/I/dWZ06GCwx3IEh6+AH+yPMWC+LtrsoRL/uBWJYATPfC/9
	 iBMVvdmOW9hep2CLQGWDnzGUSipMYxwh69jR2WpZdjA2LyLMoTABdQfRnw938GOvw1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621675;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=BS1z6lLPlPt9UySvwm/T6ylFekCSrPAY+Q2V9tMrsn4=;
	b=n75E36395R7G7UTLpSDzSrH0KzD9m6KCSXpRzAa9K6/D0JPUwz5DaJq8+BUqbPoHQs/Y
	 iKE8GTCGJksVfOBFkGCu+cnjg0mWMPicIH4QvkDMl0qaghWgaaKmY9w48MfSO/26DiaeU
	 nTIjW5P2UbNuRdPxp3gp4XbkPLvkAZTPsFhuU4kNI+1FtahOZ/HuWq//lNc6y6yzKAwzt
	 JhVLpNTRIyt6U7nw8we+4yM8MbMpo7ZhYsgqZV7Na65lZ5Nb0UczGJ2GuWovvQX5NS8LF
	 0oLRmNtClBJdoz2RW3qfJezff0h+TcWxPwWI4v3J1f9gG4Ie+IPjrfa0jQJPA0fgBCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=YPTDG0HA;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DA5606B9C8
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 19:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5DA5606B9C8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=YPTDG0HA
DKIM2-Signature:  i=1; m=1; t=1797621672;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:tGt8S2OqD1px0sDo1nJWpUplGYk+
   Ec86BUGO08o02799siagp9esXiPsc5EzTA8huYRJRvaE5Ir+xIuO9Uzjll9VCL4D09OAfvbkkh4
   Mt3kv9A3xPdB+lTWFznzVoXhJIRi3TjOSGgDtZ0mQAE9YaFhYrPHKnfiScyTv6xy24fjGI/ETCZ
   d8rTtw7HB2FJCTylU90EIGWzFfFxDybJ2OS2PHAOkaK3t7Dzk4hMJqR5EWm+F9oZjn0n5YU2ZwJ
   M3H1mTftw50LHGYE7EzsPefTf9QEcK93kT8H+9jBxBbHTcKNCmKPQ1FF/8c/EbZ7uLktQzIRkhW
   zwyvWyDySV0C5A==;
Message-Instance:  m=1;
 h=sha256:
   yCjK/8/pYc94EndU2tGeyClVXgDARvege5dv6MGcJzw=:
   iQvXI1krV2k7V1fXz41ht1wS9exjTH0dusxtFA4MCT0=,
  sha512:
   bYHKOx9D1Dg4+Uvs8ZVncVowr5X1C2ajhwZnWBFLOsF/BoKDDA39dh+TykHvq+F83qNGPgV2R5TlCNdwiaV7lw==:
   ay6uZzW09kWIM+XiU3IRRH3fGfK6ZJinQIIqihMWiUbw/vgCeAmxTt8S80S+L12rwVhi0441NM3tdv5fuIPelQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797621663; x=1798226463; i=w_armin@gmx.de;
	bh=BS1z6lLPlPt9UySvwm/T6ylFekCSrPAY+Q2V9tMrsn4=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=YPTDG0HAmVUkqZWbROmaKyW9ZDRN3/UuQfyrBtFNGjnzum6DKPnLTgh8lz5g79p7
	 7bIvAE//VdBEv3SfqWPm0yDv0DRzET5++Vz/fy7L7uL4Ve8uLwZkiKdwL0Y59JQcw
	 rrJnktgsOMWle+wjzZSOk1jaPqqX412wcZ2u3yGDj+eSMcDEAE0B5TEb4VxQGkGTu
	 v4FOGtmWRzQD3GbTGQ9yC9+8sCvZ16LVC+uHOoVyFxh4RU7bzQcFF2vXSnB4JLFhj
	 A19HRiLj98eWg1hS6SaXI9/4x5RTO+zHaGYKVPdUOX1VyopUkH321Wai1JcrNh8fT
	 vJT6DpWtevX9K0qJvg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MiacH-1yHHRZ3S9H-00ngA7; Fri, 18
 Dec 2026 20:21:02 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: teolyub@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] platform/x86: dell: Add new dell-wmi-pega driver
Date: Fri, 18 Dec 2026 20:19:29 +0100
Message-ID: <20261218192053.26426-1-W_Armin@gmx.de>
X-Mailer: git-send-email 2.56.1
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
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:K/8tB9quL4LbX4kDehdBgVsTznbSJdQ4aoq7lez1/h97Mfhou8F
 Dgs6LWLDkcQutlu6pj/aKrCDmDEqduwVaxszKF/uPCx7dkv1XB0sfei/LqrY8PfRlNpjvNw
 8Tbvj8RYzK8/hRmxavBAK9pyc2D1aA2wgjODbc8/vFGNxfzB5XxN1GJ4x/lbBvw88IhhD3j
 QI7EXX3p0cKyYyMnD9ePg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:6WTjY/g22Pk=;Usx/V6vH2A6mb9saUjRNdAKIvU4
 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

Many Dell All-In-One machines contain a second WMI device called
"AcpiOSD_WMBC_method" that seems to be connected to the WMI event
device used by the dell-wmi-aio driver. Usually said WMI event device
works by default, except on the Dell OptiPlex 7400 All-in-One where
the HDMI Input key only works after calling a special WMI method
on the "AcpiOSD_WMBC_method" WMI device.

Add a small driver for handling the "AcpiOSD_WMBC_method" WMI device.

Reported-by: Teodora <teolyub@gmail.com>
Closes: https://lore.kernel.org/platform-driver-x86/0TZENT.54P2IBFQRED22@g=
mail.com
Tested-by: Teodora <teolyub@gmail.com>
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
Changes since v2:
- fix error in WMI interface documentation

Changes since v1:
- drop unnecessary includes (linux/byteorder/generic.h does not work?!)
- fix coding style issues
- reword commit message
=2D--
 Documentation/wmi/devices/dell-wmi-pega.rst | 83 +++++++++++++++++++
 MAINTAINERS                                 |  6 ++
 drivers/platform/x86/dell/Kconfig           | 13 +++
 drivers/platform/x86/dell/Makefile          |  1 +
 drivers/platform/x86/dell/dell-wmi-pega.c   | 92 +++++++++++++++++++++
 5 files changed, 195 insertions(+)
 create mode 100644 Documentation/wmi/devices/dell-wmi-pega.rst
 create mode 100644 drivers/platform/x86/dell/dell-wmi-pega.c

diff --git a/Documentation/wmi/devices/dell-wmi-pega.rst b/Documentation/w=
mi/devices/dell-wmi-pega.rst
new file mode 100644
index 000000000000..408a47c3a944
=2D-- /dev/null
+++ b/Documentation/wmi/devices/dell-wmi-pega.rst
@@ -0,0 +1,83 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+Dell All-In-One Series Platform Integration (dell-wmi-pega)
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+Introduction
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+Many Dell All-In-One devices contain a WMI device for notifying the under=
lying
+platform of various OS-specific events like power up, shutdown and backli=
ght
+brightness control.
+
+Not implementing support for this WMI device might prevent hotkeys expose=
d over
+WMI from working on some models.
+
+WMI interface description
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
+
+The WMI interface description can be decoded from the embedded binary MOF=
 (bmof)
+data using the `bmfdec <https://github.com/pali/bmfdec>`_ utility:
+
+::
+
+ [WMI, Dynamic, Provider("WmiProv"), Locale("MS\\0x409"),
+  Description("Class used to operate method - WMBC"),
+  guid("{2D703EE8-36AC-4F88-BDB5-7556CE6B2946}") : ToInstance]
+ class AcpiOSD_WMBC_method : WMIMethod {
+
+   [key, read]
+   string InstanceName;
+
+   [read]
+   boolean Active;
+
+   [WmiMethodId(1), Implemented, read, write,
+    Description("Invoked by AP when system up.")]
+   void PegaOemNotificationStartUp([out, Description("Return Value")] uin=
t32 RetVal);
+
+   [WmiMethodId(2), Implemented, read, write,
+    Description("Invoked by AP when system is going to off state.")]
+   void PegaOemNotificationStop([out, Description("Return Value")] uint32=
 RetVal);
+
+   [WmiMethodId(3), Implemented, read, write,
+    Description("Invoked by Application to tune up brightness.")]
+   void PegaOemNotificationBrightnessUP([out, Description("Return Value")=
] uint32 RetVal);
+
+   [WmiMethodId(4), Implemented, read, write,
+    Description("Invoked by Application to tune down brightness.")]
+   void PegaOemNotificationBrightnessDown([out, Description("Return Value=
")] uint32 RetVal);
+
+   [WmiMethodId(5), Implemented, read, write, Description("Reserved.")]
+   void PegaOemNotificationRSVD1([out, Description("Return Value")] uint3=
2 RetVal);
+
+   [WmiMethodId(6), Implemented, read, write, Description("Reserved.")]
+   void PegaOemNotificationRSVD2([out, Description("Return Value")] uint3=
2 RetVal);
+ };
+
+The return value of each WMI method should be equal to the WMI method ID.
+
+WMI method PegaOemNotificationStartUp()
+---------------------------------------
+
+Notifies the platform that the OS is operational. On some models this WMI=
 method
+also enables reporting of hotkey events over WMI.
+
+WMI method PegaOemNotificationStop()
+------------------------------------
+
+Notifies the platform that the OS is shutting down.
+
+WMI method PegaOemNotificationBrightnessUP()
+--------------------------------------------
+
+Notifies the platform that the user wants to increase the backlight brigh=
tness.
+This WMI method usually only forwards this request to the acpi-video driv=
er, so
+the dell-wmi-pega driver does not use it.
+
+WMI method PegaOemNotificationBrightnessDown()
+----------------------------------------------
+
+Notifies the platform that the user wants to decrease the backlight brigh=
tness.
+See ``PegaOemNotificationBrightnessUP()`` for details.
diff --git a/MAINTAINERS b/MAINTAINERS
index 7f2897d6ec30..27cc493a3087 100644
=2D-- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7534,6 +7534,12 @@ M:	Pali Roh=C3=A1r <pali@kernel.org>
 S:	Maintained
 F:	drivers/platform/x86/dell/dell-wmi-base.c
=20
+DELL WMI PEGA DRIVER
+M:	Armin Wolf <W_Armin@gmx.de>
+S:	Odd Fixes
+F:	Documentation/wmi/devices/dell-wmi-pega.rst
+F:	drivers/platform/x86/dell/dell-wmi-pega.c
+
 DELL WMI SYSMAN DRIVER
 M:	Prasanth Ksr <prasanth.ksr@dell.com>
 L:	Dell.Client.Kernel@dell.com
diff --git a/drivers/platform/x86/dell/Kconfig b/drivers/platform/x86/dell=
/Kconfig
index 9f0016056d7e..289379383ccb 100644
=2D-- a/drivers/platform/x86/dell/Kconfig
+++ b/drivers/platform/x86/dell/Kconfig
@@ -228,6 +228,7 @@ config DELL_WMI_AIO
 	depends on ACPI_WMI
 	depends on INPUT
 	select INPUT_SPARSEKMAP
+	imply DELL_WMI_PEGA
 	help
 	  Say Y here if you want to support WMI-based hotkeys on Dell
 	  All-In-One machines.
@@ -262,6 +263,18 @@ config DELL_WMI_LED
 	  This adds support for the Latitude 2100 and similar
 	  notebooks that have an external LED.
=20
+config DELL_WMI_PEGA
+	tristate "Dell WMI AIO Platform Support"
+	default m
+	depends on ACPI_WMI
+	help
+	  This option adds support for WMI-based platform integration on Dell Al=
l-In-One machines.
+	  This driver is necessary for enabling the delivery of hotkey events to=
 the dell-wmi-aio
+	  driver on some machines.
+
+	  To compile this drivers as a module, choose M here: the module will be=
 called
+	  dell-wmi-pega.
+
 config DELL_WMI_SYSMAN
 	tristate "Dell WMI-based Systems management driver"
 	default m
diff --git a/drivers/platform/x86/dell/Makefile b/drivers/platform/x86/del=
l/Makefile
index 470874c6e6e6..46c91c240a2c 100644
=2D-- a/drivers/platform/x86/dell/Makefile
+++ b/drivers/platform/x86/dell/Makefile
@@ -27,5 +27,6 @@ obj-$(CONFIG_DELL_WMI_AIO)			+=3D dell-wmi-aio.o
 obj-$(CONFIG_DELL_WMI_DESCRIPTOR)		+=3D dell-wmi-descriptor.o
 obj-$(CONFIG_DELL_WMI_DDV)			+=3D dell-wmi-ddv.o
 obj-$(CONFIG_DELL_WMI_LED)			+=3D dell-wmi-led.o
+obj-$(CONFIG_DELL_WMI_PEGA)			+=3D dell-wmi-pega.o
 obj-$(CONFIG_DELL_WMI_SYSMAN)			+=3D dell-wmi-sysman/
 obj-$(CONFIG_DELL_DW5826E_RESET)		+=3D dell-dw5826e-reset.o
diff --git a/drivers/platform/x86/dell/dell-wmi-pega.c b/drivers/platform/=
x86/dell/dell-wmi-pega.c
new file mode 100644
index 000000000000..930212697d77
=2D-- /dev/null
+++ b/drivers/platform/x86/dell/dell-wmi-pega.c
@@ -0,0 +1,92 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * WMI platform integration for Dell All-In-One series.
+ *
+ * Copyright (C) 2026 Armin Wolf <W_Armin@gmx.de>
+ *
+ * Based on earlier work by Teodora <teolyub@gmail.com>.
+ */
+
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+
+#include <linux/cleanup.h>
+#include <linux/device/driver.h>
+#include <linux/dev_printk.h>
+#include <linux/module.h>
+#include <linux/slab.h>
+#include <linux/types.h>
+#include <linux/wmi.h>
+
+#define PEGA_GUID	"2D703EE8-36AC-4F88-BDB5-7556CE6B2946"
+
+enum dell_pega_method {
+	DELL_PEGA_NOTIFICATION_STARTUP		=3D 0x01,
+	DELL_PEGA_NOTIFICATION_STOP		=3D 0x02,
+	DELL_PEGA_NOTIFICATION_BRIGHTNESS_UP	=3D 0x03,
+	DELL_PEGA_NOTIFICATION_BRIGHTNESS_DOWN	=3D 0x04,
+	DELL_PEGA_NOTIFICATION_RESERVED_1	=3D 0x05,
+	DELL_PEGA_NOTIFICATION_RESERVED_2	=3D 0x06,
+};
+
+static int dell_wmi_pega_invoke(struct wmi_device *wdev, enum dell_pega_m=
ethod method)
+{
+	struct wmi_buffer input =3D { };
+	struct wmi_buffer output;
+	int ret;
+
+	ret =3D wmidev_invoke_method(wdev, 0x0, method, &input, &output, sizeof(=
__le32));
+	if (ret < 0)
+		return ret;
+
+	__le32 *result __free(kfree) =3D output.data;
+	/* The return value should always be equal to the WMI method ID */
+	if (le32_to_cpu(*result) !=3D method)
+		return -EIO;
+
+	return 0;
+}
+
+static int dell_wmi_pega_probe(struct wmi_device *wdev, const void *conte=
xt)
+{
+	int ret;
+
+	ret =3D dell_wmi_pega_invoke(wdev, DELL_PEGA_NOTIFICATION_STARTUP);
+	if (ret < 0) {
+		dev_err(&wdev->dev,
+			"Failed to notify platform of startup, some hotkeys might not work\n")=
;
+	}
+
+	return ret;
+}
+
+static void dell_wmi_pega_shutdown(struct wmi_device *wdev)
+{
+	int ret;
+
+	ret =3D dell_wmi_pega_invoke(wdev, DELL_PEGA_NOTIFICATION_STOP);
+	if (ret < 0)
+		dev_warn(&wdev->dev, "Failed to notify platform of shutdown\n");
+}
+
+static const struct wmi_device_id dell_wmi_pega_id_table[] =3D {
+	{ PEGA_GUID, NULL },
+	{ }
+};
+MODULE_DEVICE_TABLE(wmi, dell_wmi_pega_id_table);
+
+static struct wmi_driver dell_wmi_pega_driver =3D {
+	.driver =3D {
+		.name =3D "dell-wmi-pega",
+		.probe_type =3D PROBE_PREFER_ASYNCHRONOUS,
+	},
+	.id_table =3D dell_wmi_pega_id_table,
+	.probe =3D dell_wmi_pega_probe,
+	.remove =3D dell_wmi_pega_shutdown,
+	.shutdown =3D dell_wmi_pega_shutdown,
+	.no_singleton =3D true,
+};
+module_wmi_driver(dell_wmi_pega_driver);
+
+MODULE_AUTHOR("Armin Wolf <W_Armin@gmx.de>");
+MODULE_DESCRIPTION("Dell All-In-One series platform integration");
+MODULE_LICENSE("GPL");
=2D-=20
2.56.1

