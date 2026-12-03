Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0B160A2601
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 19:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D0B160A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCMIsn4C
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67dabd38cdfso127802d50.2
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 11:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796325001; cv=none;
        d=google.com; s=arc-20260327;
        b=ZhR2W55zLpFZF7YlfY3oHhLUrH/cQ8NFY8tf4+c9yE9GTP1QVdPZJ/kFSYrYXW3TQ+
         Uy3W5Rmpf8GVLjrX3bfHgkyUEFQsteSbxBlAeRUzX42t9H9OfuYe5enXC1oGfpRQr6yt
         ZMK6HRYRcS88Puh8l8PXfvRlyIUZsot2PU0CM8yB+0IF5c51M5dpkCdsh9yvAl7Y8rKw
         oyZifnB3ZPF+xtkI+BH3L3EDI+7vUX69K9NtGji/f/0zJoQMQr0Q1xGk9+ozOcFbMDce
         ZQW/RG73MwZbTQKekUfdj8lb0r1Qk4whxMjoXzbj4cn8GOmQtkn+er3ILPD7YSqRpPXg
         pYKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=DXahDH+E+/H3g0jXaVafn4WLv0haJk8NDv3QZ+SWrtA=;
        fh=AY0d9vC/dBXc/6W7T4wN91VY9ckkTasc5qTSiLMTOj4=;
        b=fhz/5Asbq8TUwtLutgCWoFEk9p56FDIRjy/+zY/yMil179LRfN8M/eaU+Cy7xMYppR
         FEsvq+/uWBzuYCchbHtCprnyJswoIjcKePiZBQKkCEIfaIHI0PoTWW9wBrhxY+KUB4gE
         V5NbHEGOIFmkO8jNzNO7aK50I2GYIbZL9fNQTnitJIktNDjmiaydH4ZJUCA549+9B2fR
         ZuubqDDUc/fLqq1afdfwDcorGw4JKJkKe3ehuPWbVRkFabTHdEcPb+za6MeGmU1YEja8
         rcVoOyGsElOASrtAUu5eC1K0Ej8XI9eTz05FhKF7wucQqnamGQAVTY+OTYroWbDAeGdm
         bTXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796325001; x=1796929801; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DXahDH+E+/H3g0jXaVafn4WLv0haJk8NDv3QZ+SWrtA=;
        b=tCMIsn4Ca2NqfriowDgsRXTZGCcOhQpg8rSwcQBMrmLUh5uhDeeIIxgRquYGB9KIgy
         Q+hck0cj5VBo8R+bEZMZgQWCPTz3WIXkd9YA9d30yQNghl10+ofV5QsVsQAUaluA8onc
         BU1HsEKCeQIZLYc5v37fO2GIpSeWEpOIpYAYpGwHk3kY6UEot0L9eVrHeOepo5tiN+sF
         DVfa0pR4v5spZZZi8s2Bpic7eJjS1ta8NOUkp/KHTyEBDdOQufdHJHlELjDWFvuXmtEl
         SpSjZUWQ/KJC+o+c/KrBjFuqBgBaKjJQ0dE1TgXJ1/mRJOBPjtNMfXsoG7p62rtwNyXU
         HWgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325001; x=1796929801;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DXahDH+E+/H3g0jXaVafn4WLv0haJk8NDv3QZ+SWrtA=;
        b=ZJT4XISHjwxWLcuGhI9cIZ/i702o06Cgs5/lHM9kDxoZGVmIDVwZl+tZmtBVRNxUKS
         hfwh0ss9HDVJk1X/jCicVa4RTJw2AbJkV32Od1CS+fM3UvZIDUPsfKCw26asqcvw35Bm
         wBwZw+g4odE4Y3ffgCGbPKGTXkBHqSBVyEzr2oXhPmiXGKvNmwzjx3WRL3wkb0rjHVbF
         FghuS3gW5EUYApQNnnsZYoeQsvSDenjywezbHPevc1XD8RPd0vUSe7g4l1VPyrlt+jIb
         vMIcmGMsfqaIiCZkKb/OnlxT6g/EKtC7P+T3FHdNiZHF1h7CMtOsW4/1gsyCyxBZYOlB
         mSFA==
X-Forwarded-Encrypted: i=1; AL+hErFxUkd+B4b8xuHcONITSOTwZv/QxGA4H3MHexWg8BQRTh7EDGemg+7m2L1/9ufE02xues+lIpJKVg/dUAMSSr2o7npd@vger.kernel.org
X-Gm-Message-State: APuU4Z/4k1Unz0T6Ga2KK0BY6QCoKiXoBmGeaM6FRRJG0X4EOMFOUUKj
	shf+F9+B5cPVxezF8D/g2X887S1smjvl381+kSTwEo1mKHfhlGn4DJ/gKXNKCDlDE/JF4jKnprJ
	9ACKkzI5GasVOhs8g84fd6Bvzrc/UBh4=
X-Gm-Gg: AZFdTZfZJmaeIk91vPfPuqd0fGcILjs0sJKCMEYr3AMazUMl1hqKfioah5PO6l8l9sx
	2GCVDmOcxtM/5+w/xesM05Hgpjh49XVPMUZ9lvhnXKK0JQyNl6RCroanZ5dm5PSqBJ/NUglhSua
	tVs754bXU8X21Dv56iIDEiXAoeq4g1F6n1eeNWuR1HveBedbzIPhjU/efaa0VJBjvVwE3/zmLDh
	dnw/Uys1/jzBXNKgn8AtMm5tAHzWMgWRLq3UTjr69vwW/8NWsZsX0sUQlicmvunnPvtiBzpuVvB
	VNv2W3DL941Vla8CBj/sEfEj1rltN2Xv4Xf6cB7IWc3oYCsvPQsliUvIdKofQTTTv/X0+uSDmHj
	ZjKjDxOHpg97iPXbbhYv2CKiKJqfp7lJm8VHVtiGE93WkMmyTm/NRXdfxvD2tG2RFqQ==
X-Received: by 2002:a05:690e:14c7:b0:675:617e:6c2d with SMTP id
 956f58d0204a3-67ec06959b5mr3575556d50.25.1796325000963; Thu, 03 Dec 2026
 11:10:00 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:09:58 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:09:31 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:07:53 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:07:50 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 13:04:22 -0600
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CA+m4KrD==FhrmtZtu+U9bjRX2ySxCVu3C43eRbHQ2a=5RC0vTg@mail.gmail.com>
References: <CA+m4KrD==FhrmtZtu+U9bjRX2ySxCVu3C43eRbHQ2a=5RC0vTg@mail.gmail.com>
From: Lee Youngjoon <getfeus@gmail.com>
Date: Thu, 3 Dec 2026 11:09:58 -0800
X-Gm-Features: Aa3M54qcG3GGbGu4rfoo2FM3MKCqMNcxe-hX9JhBs6xlQM27x1bnDeEWAQEph_g
Message-ID: <CA+m4KrA_6eCz2PbPzSby=DoEGj8Fyw+d5JTeGwkjMqSw-H4avw@mail.gmail.com>
Subject: [PATCH v4 1/2] usb: typec: ucsi: gaokun: Distinguish empty updates
 from EC errors
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The EC UCSI_REG_READ (0xd3) response contains a port count, an update
mask and per-port state. A failed read currently looks like an empty
update, so the USB event handler sends a zero PAN acknowledgment without
having read a valid response.

Keep read errors separate from an empty mask. Send a zero acknowledgment
only when a USB event's successful read reports no update. A connector
timeout with no matching update sends no acknowledgment. Bound the port
array at probe by the space available for per-port state in the response,
and select only a port within that array.

Construct the acknowledgment mask in the UCSI driver after selecting a
port and pass the mask to the EC writer. This also avoids shifting by
the negative no-update sentinel in the EC driver.

Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi driver")
Fixes: 7636f090d02e ("platform: arm64: add Huawei Matebook E Go EC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
---
 drivers/platform/arm64/huawei-gaokun-ec.c     | 16 ++----
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c   | 52 ++++++++++++-------
 .../linux/platform_data/huawei-gaokun-ec.h    |  4 +-
 3 files changed, 39 insertions(+), 33 deletions(-)

diff --git a/drivers/platform/arm64/huawei-gaokun-ec.c
b/drivers/platform/arm64/huawei-gaokun-ec.c
index ac21f732d..ed9a1deee 100644
--- a/drivers/platform/arm64/huawei-gaokun-ec.c
+++ b/drivers/platform/arm64/huawei-gaokun-ec.c
@@ -445,27 +445,21 @@ int gaokun_ec_ucsi_get_reg(struct gaokun_ec *ec,
struct gaokun_ucsi_reg *ureg)
 EXPORT_SYMBOL_GPL(gaokun_ec_ucsi_get_reg);

 /**
- * gaokun_ec_ucsi_pan_ack - Ack pin assignment notifications from EC
+ * gaokun_ec_ucsi_write_pan_ack - Ack pin assignment notifications from EC
  * @ec: The gaokun_ec structure
- * @port_id: The port id receiving and handling the notifications
+ * @mask: Bit of the port being acknowledged, or zero for an empty update
  *
  * Ack pin assignment notifications (used by UCSI subdriver).
  *
  * Return: 0 on success or negative error code.
  */
-int gaokun_ec_ucsi_pan_ack(struct gaokun_ec *ec, int port_id)
+int gaokun_ec_ucsi_write_pan_ack(struct gaokun_ec *ec, u8 mask)
 {
-	u8 ec_req[] = MKREQ(0x03, UCSI_REG_WRITE, 1);
-	u8 data = 1 << port_id;
-
-	if (port_id == GAOKUN_UCSI_NO_PORT_UPDATE)
-		data = 0;
-
-	refill_req_byte(ec_req, &data);
+	u8 ec_req[] = MKREQ(0x03, UCSI_REG_WRITE, 1, mask);

 	return gaokun_ec_write(ec, ec_req);
 }
-EXPORT_SYMBOL_GPL(gaokun_ec_ucsi_pan_ack);
+EXPORT_SYMBOL_GPL(gaokun_ec_ucsi_write_pan_ack);

 /* --------------------------------------------------------------------------
*/
 /* EC Sysfs */
diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
index 56f8bbab9..22ffc13c4 100644
--- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
+++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
@@ -33,6 +33,9 @@
 #define GAOKUN_HPD_STATE_MASK	BIT(4)
 #define GAOKUN_HPD_IRQ_MASK	BIT(5)

+#define GAOKUN_UCSI_PORT_DATA_SIZE	2 /* DCC and DDI bytes per port */
+#define GAOKUN_UCSI_ANY_PORT		(-1)
+
 #define GET_IDX(updt) (ffs(updt) - 1)

 #define CCX_TO_ORI(ccx) (++(ccx) % 3) /* convert ccx to enum
typec_orientation */
@@ -217,7 +220,7 @@ static void gaokun_ucsi_port_update(struct
gaokun_ucsi_port *port,
 				    const u8 *port_data)
 {
 	struct gaokun_ucsi *uec = port->ucsi;
-	int offset = port->idx * 2; /* every port has 2 Bytes data */
+	int offset = port->idx * GAOKUN_UCSI_PORT_DATA_SIZE;
 	unsigned long flags;
 	u8 dcc, ddi;

@@ -273,23 +276,25 @@ static void gaokun_ucsi_port_update(struct
gaokun_ucsi_port *port,
 	spin_unlock_irqrestore(&port->lock, flags);
 }

-static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec)
+/* Return a one-based connector number, zero for an empty mask, or an errno. */
+static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec, int expected)
 {
 	struct gaokun_ucsi_reg ureg;
 	int ret, idx;

 	ret = gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
 	if (ret)
-		return GAOKUN_UCSI_NO_PORT_UPDATE;
+		return ret < 0 ? ret : -EIO;

-	uec->num_ports = ureg.num_ports;
-	idx = GET_IDX(ureg.port_updt);
+	if (!ureg.port_updt)
+		return 0;

-	if (idx < 0 || idx >= ureg.num_ports)
-		return GAOKUN_UCSI_NO_PORT_UPDATE;
+	idx = expected >= 0 ? expected : GET_IDX(ureg.port_updt);
+	if (idx >= uec->num_ports || !(ureg.port_updt & BIT(idx)))
+		return -ENODATA;

 	gaokun_ucsi_port_update(&uec->ports[idx], ureg.port_data);
-	return idx;
+	return idx + 1;
 }

 static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
@@ -321,23 +326,23 @@ static void gaokun_ucsi_handle_usb_mode(struct
gaokun_ucsi_port *port)
 					  connector_status_connected :
 					  connector_status_disconnected);

-	gaokun_ec_ucsi_pan_ack(uec->ec, port->idx);
+	gaokun_ec_ucsi_write_pan_ack(uec->ec, BIT(idx));
 }

-static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
+static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec, int expected)
 {
-	int idx;
+	int num;

 	if (!uec->ucsi->connector) { /* slow to register */
 		dev_err_ratelimited(uec->dev, "ucsi connector is not initialized yet\n");
 		return;
 	}

-	idx = gaokun_ucsi_refresh(uec);
-	if (idx == GAOKUN_UCSI_NO_PORT_UPDATE)
-		gaokun_ec_ucsi_pan_ack(uec->ec, idx); /* ack directly if no update */
-	else
-		gaokun_ucsi_handle_usb_mode(&uec->ports[idx]);
+	num = gaokun_ucsi_refresh(uec, expected);
+	if (!num && expected == GAOKUN_UCSI_ANY_PORT)
+		gaokun_ec_ucsi_write_pan_ack(uec->ec, 0);
+	else if (num > 0)
+		gaokun_ucsi_handle_usb_mode(&uec->ports[num - 1]);
 }

 /*
@@ -366,10 +371,13 @@ static void
gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
 {
 	struct gaokun_ucsi_port *port;

+	if (idx < 0 || idx >= uec->num_ports)
+		return;
+
 	port = &uec->ports[idx];
 	if (!wait_for_completion_timeout(&port->usb_ack, 2 * HZ)) {
 		dev_warn(uec->dev, "No USB EVENT, triggered by UCSI EVENT");
-		gaokun_ucsi_usb_notify_ind(uec);
+		gaokun_ucsi_usb_notify_ind(uec, idx);
 	}
 }

@@ -383,7 +391,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,
 	switch (action) {
 	case EC_EVENT_USB:
 		gaokun_ucsi_complete_usb_ack(uec);
-		gaokun_ucsi_usb_notify_ind(uec);
+		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_ANY_PORT);
 		return NOTIFY_OK;

 	case EC_EVENT_UCSI:
@@ -411,8 +419,14 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
 	int i, ret, num_ports;
 	u32 port;

-	gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
+	ret = gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
+	if (ret)
+		return ret < 0 ? ret : -EIO;
 	num_ports = ureg.num_ports;
+	if (!num_ports || num_ports > ARRAY_SIZE(ureg.port_data) /
GAOKUN_UCSI_PORT_DATA_SIZE)
+		return -EINVAL;
+	uec->num_ports = num_ports;
+
 	uec->ports = devm_kzalloc_objs(dev, *uec->ports, num_ports);
 	if (!uec->ports)
 		return -ENOMEM;
diff --git a/include/linux/platform_data/huawei-gaokun-ec.h
b/include/linux/platform_data/huawei-gaokun-ec.h
index faa15d315..9e7b8ab93 100644
--- a/include/linux/platform_data/huawei-gaokun-ec.h
+++ b/include/linux/platform_data/huawei-gaokun-ec.h
@@ -13,8 +13,6 @@
 #define GAOKUN_UCSI_READ_SIZE	(GAOKUN_UCSI_CCI_SIZE + GAOKUN_UCSI_MSGI_SIZE)
 #define GAOKUN_UCSI_WRITE_SIZE	24 /* 8B CTRL, 16B MSGO */

-#define GAOKUN_UCSI_NO_PORT_UPDATE	(-1)
-
 #define GAOKUN_SMART_CHARGE_DATA_SIZE	4 /* mode, delay, start, end */

 /* --------------------------------------------------------------------------
*/
@@ -74,6 +72,6 @@ int gaokun_ec_ucsi_write(struct gaokun_ec *ec,
 			 const u8 req[GAOKUN_UCSI_WRITE_SIZE]);

 int gaokun_ec_ucsi_get_reg(struct gaokun_ec *ec, struct gaokun_ucsi_reg *ureg);
-int gaokun_ec_ucsi_pan_ack(struct gaokun_ec *ec, int port_id);
+int gaokun_ec_ucsi_write_pan_ack(struct gaokun_ec *ec, u8 mask);

 #endif /* __HUAWEI_GAOKUN_EC_H__ */
-- 
2.53.0
