Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122358;
	b=uY1kMJmPVQVytc0HGh0xVEfQVOg6kOuxMtq1qmI/U/ti3VOENwufcRaB9E1FU71NQQ7A
	 K+vhzZLi+PGmMNEOu0iLh5ri0C1uDAhqY4Cw0j4qghH1IerjGrPFqDxfGXxi++NQNDwI6
	 OyuuA5VVUvSPflJndQvA1rbR01tSb7snpn6067WTaM3CaU/F+yxe9wY+7IAg3jFx8yANp
	 ODd1zJ9LAGY8J6PaGdNXBEuoVJBgEZToOnCdsHYAy+gizIXRlWJKsQjdaENFcgwfi28Su
	 Z550lSyIzzJD7ptRDo5JrWinH518ZWMV8nVNbFI7EzNyZMersn1KoN5irkLaSYgbQhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=erqLXmzZAMcCPqAkV2bx+exQ4IPkBtvm5WAzS8N5F90=;
	b=poxQurRBteqBbAk8ujJLEJ8RXfkW+8eIb4BC55G+oQLGp6QXWSjOyIXYhkadklt3uioE
	 0WmYu3DAQHFoY5oxH4P1AK+3FDt3HW1Nv3TrozSL3vTxlH85TMhGrHzyzuLI3PAlV0Wpr
	 trv2cXEm6RXLuOl3naiwksyLYsCZUuSLdPnJnl7oWiCxbF083SIt/4G/T5GYT/A8ZbNoH
	 MhJmJJT3f5MX2AEybO4zsGhJamUVgZA1mki+8n4ERzgKKig6JvD1UO7W2EHoH/qUYAek1
	 PDA4zMGwkBTqy7m2Q4KuD4IQN6cG+ng32yhAMO9JpEGldy8z5A7E5ZDGWYzXRrhK3eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J2/u9Oo/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DDE606A327
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 10:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51DDE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J2/u9Oo/
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-702dedeb70dso6703790eaf.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 02:52:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122357; cv=none;
        d=google.com; s=arc-20260327;
        b=JzAs2LFf7xOs7Y//8jPv2EmnuCb7OHoFzFteJj2oSdPjq+q2761Kd/XuNqIi8+Y5KB
         YsrRqA8ia6gJeaAsU7qHvWuPpVKdixLe9kT9na4gRt7Nsah8aizfcFuYoqT7/zj/yCJP
         7PujJSDTgHCuxAeHjwMLDAL5pOeYjmeRl0WbitCB33zSqQFBos3aBpHTukR4Z4fmcPVQ
         ia3t3yijakO+LBjWU0azhp17SJwQlLZCJEBpYNfNMs+YRP0sM5JdnfrjJmDbr4nn1vQw
         M0bXJ9wCn+6z1axwXUkGGXprgkERTfeJEX2cC8pp8FkPiIv3tKwmhKVpiN8r5NddV7ro
         ywAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=erqLXmzZAMcCPqAkV2bx+exQ4IPkBtvm5WAzS8N5F90=;
        fh=R5ew8DA59uys9V3DRLIRPOmHVuK7nQ9sM/3cXRO2qp8=;
        b=p5v2f0nCb2leNmdtPQwfXVlVkb6ClXHsUlQVgp4DVfcyAY+DwS1D6Y38LGukSROn/r
         cUXmBwqMiWReaTnbqdksdEVJmGgUv390XB94cKWpxVX74kZ3cT2Z7seY1XvFmLT4Hw+C
         4UO87jSeVfaE6tB+pa8ZP9f42tit9ZAVUH9uNJ27dWNbTs3F0vDnndFgYaX6/nFkDunQ
         V5fdRBQOvHkLq951cvD+CIsrjnFn2iF2u+96jQXDM6Ykwm43q4bKBPRACH+YIcsB9mzl
         ioNKeLk4IiWuUsZfbP75NH5qXh1ZJiQpVlj4Zwb+h6P/kaNmtPbwZSh6Fn2metcEn9XL
         QhMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122357; x=1796727157; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=erqLXmzZAMcCPqAkV2bx+exQ4IPkBtvm5WAzS8N5F90=;
        b=J2/u9Oo/bYlRguSiZXb4O9AEd7A3rmHrG7lS71XaSZmSxbpEA/KFT3+KththiyYiD8
         Y2nQLhu4qy4K+wdVoxZNUhHGud0KQFfgKbm5sST6X526m0HaXGPBkVUHIlbPZtLCwgIg
         K3jTdL32lpnibypYZamliNmSJ5Da8PGMbKYNuRqpbzcQ2dBk4ZKz7sqNESfejTDhBell
         ooAV8kdnTI0Ctn3i+TLQTWqjFe2VW0iMfTNgDvwzS4Ke/P4QjvaYJKE6XKhpfV1HbVFO
         BvUWD0M2Z4WgdrU5zvfjzAPVmya1cnP36x3ZzFKp2RQxKI3RjHYHFjck1bl1wNEFBdo4
         rtzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122357; x=1796727157;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=erqLXmzZAMcCPqAkV2bx+exQ4IPkBtvm5WAzS8N5F90=;
        b=IMBjA2tTokHXVZOqFTMZDZL2gtftPIDGh3PLvXKETOtz+RRYTrgOoHPFCRq3Us89ij
         uEvyIB2O+QXd0oQKRaogIqRZlWoNIl8C/Cc8OEw49uKK/wrU2wGcqZPu/VXX8RwogG86
         P3/uU8aDQaxWM1Shox7B0SsEA3JVlntcodAX0UKJuepMYzK1YG9DP0XLfJANGv+y3LAq
         wfALgSeagd6riHbTHpfcUwUVDzEu59P+JY6sQs8XteJVFdR0Wh8OAVLJJmUyMmTSMkvZ
         6teJLNeLH3cvzTNlsayugHT2u4qKJ0dPxNYNmHH8lhAjoDGfSFYOQkfZblJRjPIm7ZTz
         HaZA==
X-Forwarded-Encrypted: i=1; AL+hErG8WhI8V9WqFAmgt3Mxnmjemq8JOeMzGlzaQmizCa5FDEQjbeaTChOc3vQHRCklpNTfhTNUNVXpC1PNCGZvceUOofpC@vger.kernel.org
X-Gm-Message-State: APuU4Z/JdGGV6dM950XAz9Iw5EvXGn/YKg87qCwcFbs332IkJBrqa7DH
	g+QrWZGrqZZt52JrcsmZAjB7ICSvUK4VoESpwV0OoyOA5eHrZjh2Obui7hc9H2OBhNdfCWaN4NU
	2Q+Q4h3zC6qNn9SxAXJaPS5cAifN8tpg=
X-Gm-Gg: AZFdTZfEHyZSrjddX4KpUhC4A5zbAp49IEZaV9D11l5b+I6kX/z0ryAy7SjBb0aLUvI
	77BGVG7YicnDMXmeu4HY/nYemlTQ8rsnFQlODcqjB/SqugI9GGWR/FKBUWD8Zb9qqXmDhnwufb6
	AWatDLkjZyfVmlNRViw/s3zYJWBAjUGqEgPw1iihp/1wryQztMJzkKZVvHc9+J4v/TCZjyTSqrx
	xhK5ElY/w9VmpJL85rCmfXNbJMyYKfQGZCpfH84gSrf6SXuyN4KLVRJDIz4L5bVmLmfw/niWDpm
	Q7DJ4bGu458ntxtuTSdTX8BLP3MfWWYxmoG2Zc/vPPKJMhtk2nF6E5347WcyUfulPrf2rQpeX5a
	coNuI2uBeHmPzsAg3X7pE9spIpeBr0XuKhtYFKxjLaua98zFK6m23DDy3ToSrJDDwvWIwJ0cR3K
	ChZQ7anSx6ebw=
X-Received: by 2002:a05:6820:7083:10b0:70d:7aa9:8618 with SMTP id
 006d021491bc7-71b395250fdmr22672885eaf.63.1796122357237; Tue, 01 Dec 2026
 02:52:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 04:52:36 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 02:52:20 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 1 Dec 2026 04:52:08 -0600
From: Lee Youngjoon <getfeus@gmail.com>
In-Reply-To: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
References: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
Date: Tue, 1 Dec 2026 04:52:36 -0600
X-Gm-Features: Aa3M54or5HV99_6bosDxp_LVtPOPx0eY9nR7fwRlo2Ynl742f0TPPyDFOt1CrbA
Message-ID: <CA+m4KrANgBTDgyKsnNHw-DKsqASBi6o=rBLJhXtCGyPa+tPr9Q@mail.gmail.com>
Subject: [PATCH v3 1/2] usb: typec: ucsi: gaokun: Distinguish empty updates
 from EC errors
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A failed port-register read returns the same sentinel as an empty update
mask. The USB notification handler then acknowledges an update without
valid register contents. Refresh also overwrites the port count used to
bound the array allocated at probe.

Validate the port count reported by the EC against the space for port
records in the D3 reply. Use that count for the lifetime of the device.
Reject inconsistent counts and out-of-range update bits before using a
port. On a connector timeout, consume only an update for that connector.

Build the PAN acknowledgment mask in the UCSI driver after selecting a
valid port. Write zero for a genuinely empty USB event. This also avoids
shifting by the negative no-update sentinel in the EC driver. Passing
the mask to the EC driver leaves it with no need for a second port count
or another D3 read.

Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi driver")
Fixes: 7636f090d02e ("platform: arm64: add Huawei Matebook E Go EC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
---
 drivers/platform/arm64/huawei-gaokun-ec.c     | 16 ++---
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c   | 64 ++++++++++++-------
 .../linux/platform_data/huawei-gaokun-ec.h    |  4 +-
 3 files changed, 47 insertions(+), 37 deletions(-)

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
index 56f8bbab9..ebb58d4f4 100644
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

@@ -273,23 +276,29 @@ static void gaokun_ucsi_port_update(struct
gaokun_ucsi_port *port,
 	spin_unlock_irqrestore(&port->lock, flags);
 }

-static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec)
+/* Return a one-based connector number, zero for an empty mask, or an errno. */
+static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec, int expected)
 {
-	struct gaokun_ucsi_reg ureg;
+	struct gaokun_ucsi_reg reg;
 	int ret, idx;

-	ret = gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
+	ret = gaokun_ec_ucsi_get_reg(uec->ec, &reg);
 	if (ret)
-		return GAOKUN_UCSI_NO_PORT_UPDATE;
+		return ret < 0 ? ret : -EIO;
+	if (reg.num_ports != uec->num_ports)
+		return -EIO;

-	uec->num_ports = ureg.num_ports;
-	idx = GET_IDX(ureg.port_updt);
+	if (!reg.port_updt)
+		return 0;
+	if (reg.port_updt & ~(BIT(reg.num_ports) - 1))
+		return -EPROTO;

-	if (idx < 0 || idx >= ureg.num_ports)
-		return GAOKUN_UCSI_NO_PORT_UPDATE;
+	idx = expected >= 0 ? expected : GET_IDX(reg.port_updt);
+	if (idx < 0 || idx >= uec->num_ports || !(reg.port_updt & BIT(idx)))
+		return -ENODATA;

-	gaokun_ucsi_port_update(&uec->ports[idx], ureg.port_data);
-	return idx;
+	gaokun_ucsi_port_update(&uec->ports[idx], reg.port_data);
+	return idx + 1;
 }

 static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
@@ -305,7 +314,7 @@ static void gaokun_ucsi_handle_usb_mode(struct
gaokun_ucsi_port *port)
 	port->state.mode = port->mode;
 	port->state.alt = &port->dp_alt;

-	if (idx >= uec->num_ports) {
+	if (idx < 0 || idx >= uec->num_ports) {
 		dev_warn(uec->dev, "altmode port out of range: %d\n", idx);
 		return;
 	}
@@ -321,23 +330,23 @@ static void gaokun_ucsi_handle_usb_mode(struct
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
@@ -366,10 +375,13 @@ static void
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

@@ -383,7 +395,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,
 	switch (action) {
 	case EC_EVENT_USB:
 		gaokun_ucsi_complete_usb_ack(uec);
-		gaokun_ucsi_usb_notify_ind(uec);
+		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_ANY_PORT);
 		return NOTIFY_OK;

 	case EC_EVENT_UCSI:
@@ -411,8 +423,14 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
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
