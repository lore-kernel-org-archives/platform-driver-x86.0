Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089239;
	b=0dmu+C8KbxGlIfcRNJ+rmccvKkLh5uKBCinFXEVKFYpW2B294TrPZ1nRJK6rvsvKl5cV
	 gctOlE5yNFwLKcv5yTbr8sxDquXhbyXuuZKVQpaM1Ns3mm2aPSyoMrZHcYjyt9zeexyo+
	 7xGoTIUO5IfUHCJTvQMGS6asahoJt153tkL3uAA7HcXPJjeyQcvKQZgcW1UcEcjr0FHtX
	 ciP16udg8GMCDAOGRsPSMwnxaG9B/V1rPTgv9SMqFyFL6jnlksLArPgkda+5zbHmfke4S
	 iAll+I1RgpVJqqzfItN6Bg1pV1Nbhb19w1IezJ4cklflO7uOZYmJinaEhUY6CLIIXZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ndE92jQZI0cBv0qbj5jgOO44FxVTfnhSDESw/za3XUg=;
	b=dBUifDlbbNkSDC3poyW3Eh9J9Czv4Yao4H/hzDOw2KkBKv2/8g6DbaarF5eUGINfwlVM
	 a6ITXp10MBOdo5enibvtnmEiHvs6wKRUnDVVRKlqa6txdcVqYBJ1GK5zoK2BXNbMaENK/
	 l3Ln6/qaH7HVDwPAZicRgvLkBcVcgkmvBpN6pYwfYU40WD9OqCdfPY8H5Hzg/C3tSqZ8M
	 3KDe/F5NmWD5ZKCmqQZWY102KYu4hXhg6InBRfS/E57Ys+Fysr/6C5MJFSoBLAVd6l4G1
	 uFEaUd870/uRGsaz7m2ZrCm7BZtwidivsGHlf/Fk58nYYmXPJdzWV85T+acYkJmBUFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJ8Hccqh;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4597C606A327
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 15:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4597C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJ8Hccqh
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1184049f8f.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 07:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089237; x=1797694037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ndE92jQZI0cBv0qbj5jgOO44FxVTfnhSDESw/za3XUg=;
        b=wJ8Hccqh9NyV8pj/cOm0yjpcHl5JbW/xZ2cA1GXkwxP5v+pgG6RTl1OqcOczvTFdAS
         UaoCU8VsKDd45r9WAZ8gzVu/kxSFXuy2DqFuC4eL1IL6hfg6XAi0BHUZ7bOL8W/hwVAJ
         jdDsbj7EG42+Irkn4A/TsqVXBMHNIRQznLqtht/NHWGtP1ymlBJHQHiwG6qylILczmfC
         RF6gQh1aT3sfmzidbdn5zbiRhpEl3pD52CS4rnyHxJx0AhBxhj18LVsz1V9jRNfIj1db
         O/Xgl2NM2x7mixQYZF5lxG/emwRfoc3ob892UCkeqHpVAh/yKL4rjYP7Rm8qLtzQBjJO
         an2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089237; x=1797694037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ndE92jQZI0cBv0qbj5jgOO44FxVTfnhSDESw/za3XUg=;
        b=FyYETzYusymCDy9MB4gioAO3IQ1ujLCl6kB6OkSfhPsE9S0KKv+9DJXDaZTHlHgDlE
         a/zy9nfxh4ry0lzg9ALN90UkgfRPAFnLnhEPKNN7yix/8sPxc29EGFA3pMddybfVl4dD
         a9ebKwD6mdhXSu65KvvlSoP5THWmnKT0nK0Ef8wIFZR+4m8NJJZQ/odyr5dxuPu4bsR+
         ZEi/2ZL1FkXCm/vosViiV3Itx/r4WGZVkTffuzrmbtOFofRoIrd8TY1jssGzjFyBb/Na
         c55wJBcOlzNp7U6Il+uC33KPBTo6VlKpoNqlqfb/y2gKCnt3h+kLFQ4nxyDBYaNFjC0L
         92tQ==
X-Forwarded-Encrypted: i=1; AL+hErGK1npGlJtCShLwgKzE/EYseSToz9L/SvN8DgDWTELbFT634dpA/ZJ/KXpBEAHcaYJaZgPhcg5qZ+fmSCpiRmEWQU3l@vger.kernel.org
X-Gm-Message-State: AB4q+uGlR9xpHbdlbwjJvpzwJAkZg+g4Vvx2GeYs1aOkQm5R5nnTg0LX
	l+Guno9PdQxGeiWQcWOqZbnh6zR7LKZ1JKFBql4x4UgyC4VLgHGBxcqR
X-Gm-Gg: AZFdTZcKmq7dGo+uoZXlpmh/mJrUdnzTD5QbP0ErpAyfHF2W24EdvO9oqebcv3DW9Aj
	qLkrgBTmU4WxdMAJ0mDA5TvBnFC8YgkCdNzzrXo3Avx6Sx0sMEq28v8eE8nIGsnQuhN3YMrH5tr
	DKf3dSYZAdincDllfIncfGxqw8vCdi+vVrRKfVyrxhFZ16AN4jnwxoNynnJ8kzQMY2uKrnQPyoo
	06JfQ+qaOBN5gcQOPABgvPYVU2ky7QK0tYbWrPro25DxXK3i/eFmD2tE86GeILavfoDxKGA6cw4
	EAWCU6g6jladChWkHGGH8UPpkqfhq3COhPc5FCaRVvbcHWl9Y2O3Nk9f35l8zy2dSdwAw4fhY5I
	REZcPPmSXbrUTj4BN81+s7Cx9d865xEJYGYqmNrU4DLW9zHfAFApo325NNEL3ShfSnmhkhHOiXY
	VjX4k5aPjfzN6DHzSeUqDwmcDLCoiJf7VDLdvPc9yU/4sJeYt2ihSZUEdDGaVuITcP/H/F53hiS
	uxgiBjWJ/WG7s7wDmpjMTZ1dctnw9af2CxGxFNq90EqyJawe6ArY3L+/YAVHx5bCZHOHBwcpYtL
	7gGWh8TMtLonzc3nQCWZv4POeHYW4mztwDHvi3ldN3gXQ6uzmdfyIs1f9uoEXoFPV4+7IbZ7jbk
	YRfPl92pJ9AtyDrqwyEULgweWnZABDvTc7yUJ5oD4QxTkagU=
X-Received: by 2002:a05:6000:420a:b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4e55814ad22mr2104429f8f.21.1797089236406;
        Sat, 12 Dec 2026 07:27:16 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e79951sm13172913f8f.21.2026.12.12.07.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:27:16 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Mario Limonciello <superm1@kernel.org>,
	linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] HID: acer-ec: Add Acer Predator Atlas 8 EC driver
Date: Sat, 12 Dec 2026 15:27:02 +0000
Message-ID: <20261212152702.12135-1-mezigore@gmail.com>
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
Content-Transfer-Encoding: 8bit

The Acer Predator Atlas 8 handheld (PA08-I51) has an embedded controller
connected as an I2C HID device (ACPI 1025174B). Acer's Windows software
selects the firmware performance modes (Turbo, Balanced, Quiet) through
vendor feature report 0xa0: the host sets the report with a request and
gets it back with the reply. Each mode makes the firmware program its own
CPU package power limits.

Add a HID driver that exposes these modes as a platform profile with the
choices quiet, balanced and performance. low-power is accepted as a
hidden choice, so the legacy platform_profile interface still offers it
next to the Intel SoC power slider, whose choices are low-power, balanced
and performance. The firmware's manual mode, used only by the Windows
software, is reported as custom.

After boot, the EC does not run its fan control until the host selects
a mode, which the Windows software does at startup. Under full CPU load
at 100 C, one fan stayed at about 2350 rpm and the other off for two and
a half minutes; once the current mode was selected again, both ran at
about 4450 rpm. Select the current mode again on probe.

hidraw stays available: the EC also answers other queries over the same
report, such as its temperature and fan speed sensors.

Tested on a PA08-I51 (BIOS V1.05): each profile reaches the EC and the
firmware sets PL1/PL2 to 30/45 W (quiet), 35/65 W (balanced) and
40/65 W (performance); low-power set through the legacy interface reads
back as low-power for both handlers; the mode is kept across s2idle.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5); I reviewed it and tested it on the device.

Signed-off-by: David Melikidze <mezigore@gmail.com>
---
 MAINTAINERS               |   6 +
 drivers/hid/Kconfig       |  12 ++
 drivers/hid/Makefile      |   1 +
 drivers/hid/hid-acer-ec.c | 289 ++++++++++++++++++++++++++++++++++++++
 drivers/hid/hid-ids.h     |   3 +
 5 files changed, 311 insertions(+)
 create mode 100644 drivers/hid/hid-acer-ec.c

diff --git a/MAINTAINERS b/MAINTAINERS
index a5b2219bf..42624e1eb 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -269,6 +269,12 @@ S:	Maintained
 W:	http://piie.net/?section=acerhdf
 F:	drivers/platform/x86/acerhdf.c
 
+ACER PREDATOR ATLAS 8 EC DRIVER
+M:	David Melikidze <mezigore@gmail.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	drivers/hid/hid-acer-ec.c
+
 ACER WMI LAPTOP EXTRAS
 M:	"Lee, Chun-Yi" <jlee@suse.com>
 L:	platform-driver-x86@vger.kernel.org
diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 51d313681..5cef71d1a 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -122,6 +122,18 @@ config HID_ACCUTOUCH
 
 	  Say Y here if you have a Accutouch 2216 touch controller.
 
+config HID_ACER_EC
+	tristate "Acer Predator Atlas 8 embedded controller"
+	depends on ACPI
+	select ACPI_PLATFORM_PROFILE
+	help
+	  Support for the embedded controller of the Acer Predator Atlas 8
+	  handheld, connected as an I2C HID device. It exposes the firmware's
+	  performance modes as a platform profile.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called hid-acer-ec.
+
 config HID_ACRUX
 	tristate "ACRUX game controller support"
 	help
diff --git a/drivers/hid/Makefile b/drivers/hid/Makefile
index 2257eb2ee..88caeda59 100644
--- a/drivers/hid/Makefile
+++ b/drivers/hid/Makefile
@@ -26,6 +26,7 @@ hid-wiimote-$(CONFIG_DEBUG_FS)	+= hid-wiimote-debug.o
 
 obj-$(CONFIG_HID_A4TECH)	+= hid-a4tech.o
 obj-$(CONFIG_HID_ACCUTOUCH)	+= hid-accutouch.o
+obj-$(CONFIG_HID_ACER_EC)	+= hid-acer-ec.o
 obj-$(CONFIG_HID_ALPS)		+= hid-alps.o
 obj-$(CONFIG_HID_ACRUX)		+= hid-axff.o
 obj-$(CONFIG_HID_APPLE)		+= hid-apple.o
diff --git a/drivers/hid/hid-acer-ec.c b/drivers/hid/hid-acer-ec.c
new file mode 100644
index 000000000..2049257b0
--- /dev/null
+++ b/drivers/hid/hid-acer-ec.c
@@ -0,0 +1,289 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * HID driver for the embedded controller of the Acer Predator Atlas 8
+ *
+ * The EC is an I2C HID device that takes commands through feature report 0xa0:
+ * the host sets the report with a request and gets it back with the reply.
+ * This driver exposes the firmware's performance modes as a platform profile.
+ *
+ * After boot, the EC does not run its fan control until the host selects a
+ * mode (the Windows software does this at startup), so the driver selects the
+ * current mode again on probe.
+ *
+ * Copyright (c) 2026 David Melikidze <mezigore@gmail.com>
+ */
+
+#include <linux/cleanup.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/hid.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_profile.h>
+#include <linux/slab.h>
+
+#include "hid-ids.h"
+
+#define ACER_EC_REPORT_ID	0xa0
+#define ACER_EC_REPORT_SIZE	65
+#define ACER_EC_REQUEST		0xa0
+#define ACER_EC_REPLY		0xe0
+#define ACER_EC_RETRIES		3
+
+#define ACER_EC_CMD_MODE	0x01
+#define ACER_EC_MODE_SET	0x01
+#define ACER_EC_MODE_GET	0x02
+
+enum acer_ec_mode {
+	ACER_EC_MODE_TURBO	= 0,
+	ACER_EC_MODE_BALANCED	= 1,
+	ACER_EC_MODE_QUIET	= 2,
+	ACER_EC_MODE_MANUAL	= 3,
+};
+
+struct acer_ec {
+	struct hid_device *hdev;
+	struct device *ppdev;
+	struct mutex lock;	/* serialises request/reply pairs */
+	u8 *buf;
+	enum platform_profile_option profile;	/* last profile requested */
+};
+
+/*
+ * Request: <id> 00 a0 <cmd> <args...>, reply: <id> 00 e0 <cmd> <data...>.
+ * The EC may need a moment before the reply is ready; it then still returns an
+ * old report, so check the reply and retry.
+ */
+static int acer_ec_query(struct acer_ec *ec, const u8 *req, size_t len)
+{
+	int ret, i;
+
+	lockdep_assert_held(&ec->lock);
+
+	for (i = 0; i < ACER_EC_RETRIES; i++) {
+		memset(ec->buf, 0, ACER_EC_REPORT_SIZE);
+		ec->buf[0] = ACER_EC_REPORT_ID;
+		ec->buf[2] = ACER_EC_REQUEST;
+		memcpy(&ec->buf[3], req, len);
+		ret = hid_hw_raw_request(ec->hdev, ACER_EC_REPORT_ID, ec->buf,
+					 ACER_EC_REPORT_SIZE, HID_FEATURE_REPORT,
+					 HID_REQ_SET_REPORT);
+		if (ret < 0)
+			return ret;
+
+		msleep(30);
+
+		memset(ec->buf, 0, ACER_EC_REPORT_SIZE);
+		ec->buf[0] = ACER_EC_REPORT_ID;
+		ret = hid_hw_raw_request(ec->hdev, ACER_EC_REPORT_ID, ec->buf,
+					 ACER_EC_REPORT_SIZE, HID_FEATURE_REPORT,
+					 HID_REQ_GET_REPORT);
+		if (ret < 0)
+			return ret;
+
+		if (ret >= 6 && ec->buf[2] == ACER_EC_REPLY && ec->buf[3] == req[0])
+			return 0;
+
+		msleep(100);
+	}
+
+	return -EIO;
+}
+
+static int acer_ec_get_mode(struct acer_ec *ec, u8 *mode)
+{
+	static const u8 req[] = { ACER_EC_CMD_MODE, 0x00, ACER_EC_MODE_GET };
+	int ret;
+
+	ret = acer_ec_query(ec, req, sizeof(req));
+	if (ret)
+		return ret;
+
+	*mode = ec->buf[5];
+	return 0;
+}
+
+static int acer_ec_set_mode(struct acer_ec *ec, u8 mode)
+{
+	const u8 req[] = { ACER_EC_CMD_MODE, 0x00, ACER_EC_MODE_SET, mode };
+
+	return acer_ec_query(ec, req, sizeof(req));
+}
+
+static int acer_ec_profile_to_mode(enum platform_profile_option profile)
+{
+	switch (profile) {
+	case PLATFORM_PROFILE_LOW_POWER:
+	case PLATFORM_PROFILE_QUIET:
+		return ACER_EC_MODE_QUIET;
+	case PLATFORM_PROFILE_BALANCED:
+		return ACER_EC_MODE_BALANCED;
+	case PLATFORM_PROFILE_PERFORMANCE:
+		return ACER_EC_MODE_TURBO;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static int acer_ec_profile_probe(void *drvdata, unsigned long *choices)
+{
+	set_bit(PLATFORM_PROFILE_QUIET, choices);
+	set_bit(PLATFORM_PROFILE_BALANCED, choices);
+	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
+
+	return 0;
+}
+
+/* Keep "low-power" available when combined with the Intel SoC power slider */
+static int acer_ec_profile_hidden_choices(void *drvdata, unsigned long *choices)
+{
+	set_bit(PLATFORM_PROFILE_LOW_POWER, choices);
+
+	return 0;
+}
+
+static int acer_ec_profile_get(struct device *dev,
+			       enum platform_profile_option *profile)
+{
+	struct acer_ec *ec = dev_get_drvdata(dev);
+	u8 mode;
+	int ret;
+
+	scoped_guard(mutex, &ec->lock) {
+		ret = acer_ec_get_mode(ec, &mode);
+		if (ret)
+			return ret;
+	}
+
+	/* Report a hidden choice back as long as the EC is still in its mode */
+	if (acer_ec_profile_to_mode(ec->profile) == mode) {
+		*profile = ec->profile;
+		return 0;
+	}
+
+	switch (mode) {
+	case ACER_EC_MODE_TURBO:
+		*profile = PLATFORM_PROFILE_PERFORMANCE;
+		break;
+	case ACER_EC_MODE_BALANCED:
+		*profile = PLATFORM_PROFILE_BALANCED;
+		break;
+	case ACER_EC_MODE_QUIET:
+		*profile = PLATFORM_PROFILE_QUIET;
+		break;
+	case ACER_EC_MODE_MANUAL:
+		*profile = PLATFORM_PROFILE_CUSTOM;
+		break;
+	default:
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int acer_ec_profile_set(struct device *dev,
+			       enum platform_profile_option profile)
+{
+	struct acer_ec *ec = dev_get_drvdata(dev);
+	int mode, ret;
+
+	mode = acer_ec_profile_to_mode(profile);
+	if (mode < 0)
+		return mode;
+
+	guard(mutex)(&ec->lock);
+	ret = acer_ec_set_mode(ec, mode);
+	if (ret)
+		return ret;
+
+	ec->profile = profile;
+	return 0;
+}
+
+static const struct platform_profile_ops acer_ec_profile_ops = {
+	.probe = acer_ec_profile_probe,
+	.hidden_choices = acer_ec_profile_hidden_choices,
+	.profile_get = acer_ec_profile_get,
+	.profile_set = acer_ec_profile_set,
+};
+
+static int acer_ec_probe(struct hid_device *hdev, const struct hid_device_id *id)
+{
+	struct acer_ec *ec;
+	u8 mode;
+	int ret;
+
+	ec = devm_kzalloc(&hdev->dev, sizeof(*ec), GFP_KERNEL);
+	if (!ec)
+		return -ENOMEM;
+
+	ec->buf = devm_kzalloc(&hdev->dev, ACER_EC_REPORT_SIZE, GFP_KERNEL);
+	if (!ec->buf)
+		return -ENOMEM;
+
+	ret = devm_mutex_init(&hdev->dev, &ec->lock);
+	if (ret)
+		return ret;
+
+	ec->hdev = hdev;
+	ec->profile = PLATFORM_PROFILE_LAST;
+	hid_set_drvdata(hdev, ec);
+
+	ret = hid_parse(hdev);
+	if (ret)
+		return ret;
+
+	ret = hid_hw_start(hdev, HID_CONNECT_HIDRAW);
+	if (ret)
+		return ret;
+
+	scoped_guard(mutex, &ec->lock) {
+		ret = acer_ec_get_mode(ec, &mode);
+		if (!ret)
+			ret = acer_ec_set_mode(ec, mode <= ACER_EC_MODE_MANUAL ?
+					       mode : ACER_EC_MODE_BALANCED);
+	}
+	if (ret) {
+		hid_err(hdev, "failed to set the performance mode: %d\n", ret);
+		goto err_stop;
+	}
+
+	ec->ppdev = platform_profile_register(&hdev->dev, "acer-ec", ec,
+					      &acer_ec_profile_ops);
+	if (IS_ERR(ec->ppdev)) {
+		ret = PTR_ERR(ec->ppdev);
+		goto err_stop;
+	}
+
+	return 0;
+
+err_stop:
+	hid_hw_stop(hdev);
+	return ret;
+}
+
+static void acer_ec_remove(struct hid_device *hdev)
+{
+	struct acer_ec *ec = hid_get_drvdata(hdev);
+
+	platform_profile_remove(ec->ppdev);
+	hid_hw_stop(hdev);
+}
+
+static const struct hid_device_id acer_ec_devices[] = {
+	{ HID_I2C_DEVICE(I2C_VENDOR_ID_ACER, I2C_DEVICE_ID_ACER_ATLAS_8_EC) },
+	{ }
+};
+MODULE_DEVICE_TABLE(hid, acer_ec_devices);
+
+static struct hid_driver acer_ec_driver = {
+	.name = "acer-ec",
+	.id_table = acer_ec_devices,
+	.probe = acer_ec_probe,
+	.remove = acer_ec_remove,
+};
+module_hid_driver(acer_ec_driver);
+
+MODULE_AUTHOR("David Melikidze <mezigore@gmail.com>");
+MODULE_DESCRIPTION("HID driver for the Acer Predator Atlas 8 embedded controller");
+MODULE_LICENSE("GPL");
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index f84166707..feff36c62 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -39,6 +39,9 @@
 #define USB_DEVICE_ID_ACECAD_FLAIR	0x0004
 #define USB_DEVICE_ID_ACECAD_302	0x0008
 
+#define I2C_VENDOR_ID_ACER		0x1025
+#define I2C_DEVICE_ID_ACER_ATLAS_8_EC	0x174b
+
 #define USB_VENDOR_ID_ACRUX		0x1a34
 
 #define USB_VENDOR_ID_ACTIONSTAR	0x2101
-- 
2.56.1

