Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032126;
	b=JE/+GQNN3jt0Toa0s2VU+QfGbdgOK+9HoJXB5O+Ek1RKOuuV22TrnrDejJNcAk4tE9X8
	 zQtQyCU49REqHvxaB6Ff5VaI6FUjxH0kBEdLZVtgM7dbcK8rWUBoMK9jW87b95gihFxdH
	 0syiOc268rUEmeK6sMsdHRXe6E+a40JkO519y/DkbAbWw9mMyqzgX0YIZM/vu58P6F/vM
	 z2dEMUfOT9qux0dtWdfB6wTDHyJf6Q2YcRgSv6kePY2/r46Uq605/2nvrwFtHIbZ0fiWP
	 XRtyEho1dtgRmRKPWe9mwHZEJxjHRn8C5KqNURU7Sjd3Wxlublu8KhmmE2TaP7pwfCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032126;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=k/VxUEkN+iWqjPJWB/lIqVDoS4p4shLNxLWJU8kdvaw=;
	b=Lxb0dERhJXX70dYfRe5+QXFT3EFLxarv9k+sIgsHQqs1LCVXzzOShg1LFCkCmQxy8bTO
	 MjaueTps4n07ghBDHGzmJ9OuvIA5ecC0CyN2lDeH6p9iiUMJfVj4qd/Gu0muTFzCXXfXd
	 EFxDgehqJJpZWG1LZ96d2cHmi3HzrUJTdu1i99T7Idbilwix+rcEgLsDpVniaPhO6eEmb
	 z3d0dwE4+ss5ysdyAkv6nticv45vcUPVXxAtoNYXscpXZ4IDh0+0BtrbLPEA/E4UtWwns
	 ZMR3CeJ7guqSuEfXqzaa5wMtC/+8lEU7PG4Z8gx3tlzHI3VTlBluLMOfWqvYq5yr8GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=qTbVaupd;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BADD606A33B
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 23:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BADD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=qTbVaupd
DKIM2-Signature:  i=1; m=1; t=1797032123;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:q9UzzSPjZdSOuU3Tluu/PwfEsX6L
   N9N9GPJE5ro5Wp1tU0RaOBs0ZTtuPRQLrTtLAXe6Kts54jw8qDrBv/CeJ4MWu4uRtfT29X+K3dl
   Gkip3Ds3ou/NsY1vgrs6KuKDZt3OIByKSFAZXWPrLqlq0kHxUwCLDa9OAf5rOn3evgGAYpUybB1
   asWP0RZSzFFl/Pf4ABXw2KVykwzO2PQwAS0vFMLdq0/UAr0VdhcdV/z7/ek8X2SLpqySxoOwDR2
   Hg+hnurnEfTKQpH8M16pZu6FX66CMRU/uG+DGO6t1UQXBvqFKWNeByrBaXVTLhYIBYxlGBHfSmH
   659uBE4cpByCWg==;
Message-Instance:  m=1;
 h=sha256:
   10KrtJqWz+ArS/MPvlu6kP1Rs9cfEk/dSiv69sklSts=:
   0Pw48KX2Qps6oiF5dU6O6o45RwMzI+2OFzXGjgZMNoU=,
  sha512:
   B52pT1ya+dfqBBUxWGhsdZuN+LwuMyIsndaqeeAtyM3Kb8hzzG8FRrH6nxB7+CKJ/AuISsFFtafx1N5/evBVPw==:
   6PvTcJVXvyqZ+QLk4R+I7HLsSa9eBRAkF6VHWk9aKFnNeQys8E/+pjK5yzTaO3fv/6OK+7wsIgFdcF80WQVDZw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797032119; x=1797636919; i=w_armin@gmx.de;
	bh=k/VxUEkN+iWqjPJWB/lIqVDoS4p4shLNxLWJU8kdvaw=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=qTbVaupdDqZYXDYu/WC6Nfkx1PJr+TMtVQJLqQWMrrUFbqIgh9Rq5p3Y3YnMqLgy
	 bzClf5MYnWcQMd47L60oKQj18gq9ekg7Be3up9K9VksbUgURNU8w35HKNRNnYqTQw
	 vw2HYmDN4MCUJtSq8AbCbEd7A7W8As2/H4xwTGCwCRAg2WbviuBTptH1xy4Sv4DZR
	 /d/TXHrL8GmCJaEHoOv50vD2LtjTWgLbKPVw4X71HHcIpvry+9utTlPcLNsUlF+ZL
	 Zuhh7jy6CqHHcGsolDp4+qmklCDuzlQADkaRTQVt34Gy/mydQT083radbjG6cNi8G
	 VMM6eVH59WDwSi0hdg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MUowb-1y2wMA1BTt-00Qmvd; Sat, 12
 Dec 2026 00:35:19 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: teolyub@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] platform/x86: dell: Add new dell-wmi-pega driver
Date: Sat, 12 Dec 2026 00:33:27 +0100
Message-ID: <20261211233511.988410-1-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:HKMTGBUgghuOySBddHxMqT8x1KA/UHMUVyeQTUgwyo8IyuSVnK6
 wSqNAN3NFbGNxyam6wei4he/VN8u7yrT18AJhaUpx3+1CIysKglavXecGsKL3ppqFBa8INY
 kWdZT8XuHQAbLJmIvchyAYXPGeJVMAf56bWt9SWs2JoOZZanZUxo8ahh+GMIZO8tIPg8hoB
 EY+y5marjnE254usdcscQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:3spH7n4TarI=;luZTmlMTTloonKWJVXUnRT7eyA6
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
index 000000000000..f0d7139f36fd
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
+------------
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
index ba7650cb86b0..de1471e0f5c0 100644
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

