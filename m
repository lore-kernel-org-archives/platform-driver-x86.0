Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033595;
	b=iZ2N6Dy7fkf0iK/QiSu4/2PbA/hX9CfP/qzxn7/MozOJSmeRZf3dvX+bPLQJamdT6G25
	 l4NQ9C1a5PkiWlxonGCGOEvEfAAZI6WSMwFnf2wGxqQFWDhqlSK9We3xrAMJk7kg1owz2
	 zNlbhBSoDb5qBGH5CAe3GALEeCOcn2GymWxPFrHh0xZnYLPHRV4hIYFCoKsdiGNqU5Hw/
	 DdDjady/M+65uUEj59SET7i0U0DN0pameNRHvz4P11g1KtWHEA79gUkeDKO7mH5A03nQq
	 gBYLBF11XTOV/hD9HvUiKDZMGBqxiMFTnZI5FUkX4Z5yBz5JA8k3m6RP6nWpzVn8sDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033595;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=XDPue297Z7phT3YK13k7pD563oe2avvfX9y7NzMqnKY=;
	b=25SgiPmfoX4qnKUv0lYLCWUoUv858zN+qMTwHVRd3gOWW3FF5FsUUsCAaWSAcXwh7OV6
	 6Wz9NvDfrah/K4RgqA3AvlGnyr4xWULZZvITUuk1T79PwIlVRGOxXj1Z5eCi21Ke/9JqR
	 G8i/H4KZRslH2vPxFFIKxYmmrv0/NImxGCH9VifEzA3vFwGNUdHVfjZD86C2xUwtM3U95
	 DVZ1mxZ1md3iG7olrZzyTFAufYi5079hoqlUBu8zZNsZwnx9OJz+ZcDnieYQTGbELDfOx
	 OO8ihAhcg5yH8hGYDaCGDBlh5biL59amLHq6Op9998Xz61oVcmfrj+szCnPLFVqSDeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=VMhFQFos;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5C6606A332;
	Mon, 30 Nov 2026 10:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD5C6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=VMhFQFos
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1796033556;
	bh=XDPue297Z7phT3YK13k7pD563oe2avvfX9y7NzMqnKY=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=VMhFQFosqHB2GGWtKW5h4O4cU2BHeOvY74F4BylUrLOCyvsr5N7nvxMcmXu3vh2FA
	 ajsc40JTkW8qqrhLJdn7aPD8DJrDog4uF2iry3pVgqx6Jb085joQltyrL+O8RAoi5u
	 mwgVoqoAa/IPa4ZynINH/EpaxpTt0nkg8y68eEnA=
X-QQ-mid: zesmtpgz5t1796033550t351b6eab
X-QQ-Originating-IP: blPojn5hc3GadxqqIj8ioL61r+qeFV+cNQO7SHv+u5s=
Received: from sakura-NbF-XX.sustech.edu.cn ( [116.7.234.244])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 18:12:29 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9418289566632260844
EX-QQ-RecipientCnt: 7
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>
Subject: [PATCH v4 3/5] platform/x86: huawei-wmi: use the sized WMI method interface
Date: Mon, 30 Nov 2026 18:12:12 +0800
Message-ID: <067B78B9700CD975+20261130101218.243426-4-12313607@mail.sustech.edu.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130101218.243426-1-12313607@mail.sustech.edu.cn>
References: <20261130101218.243426-1-12313607@mail.sustech.edu.cn>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mail.sustech.edu.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NVrD5uPzBHuhtOSMwF45pxrgHKghCJoqbb90qsi7gXMNpZFrW3RRuWLI
	IQ0fgZcp76IDHqGbubJG1ACfkcV9fxse8EZx3CuCODur2DejM9J2kmTTLWpOFH4iIBrJZOk
	zzrKFbna20GHFDUYucyMzk+CTUmEcFOz3h53vT8eb6C9iWMPxtT9LiANj/RbxWEkLsnZYB8
	Q+5kLq54CXeKQ4IUDEMQ78Zjl7TirP8ZipgHKt0WHJ0DmIzqSvJ705h/YBEV+XaxhMJJu82
	P+zSDbQN1Wlt/e6i279R8dNA7VbpJ7EiTJoppMdSF5VFcf8ap4mWLC1+rTHYw1U/aKbqjp6
	Z7S71ljE1N1bezntNjp2o6T6RIdF6230QMx4tJkKBxpSzVkwm/twQXgpQ1BsNmLjMNY/Yal
	KBS7mjVbNGalQWfnJBoICovBxhzTa2t08tv7uGvGipuiEZWBjR1mINBYsLNNtyqRkaIPwbm
	oSIzZvIwm/k73DW2YY6K7g3mv1kAn3SnGTVM5U2wPVhSaQQl06WopqCydoXVfpgeunZ2g37
	yT+HHhoLNtXBqeyiClGJHGHbcH8IgKvzLZTo0k2PBMcpa68LlgiD4yFnewa53J7uf82Y0nQ
	McYst6IAvqYGyAcROwpv1knykjjj87bXAQWtqrwnNfwEyaEdrGJ0evwcwz5l88/iCH8hSl5
	utc/9O4AMjDaYI9gdov1J67EoPBO6cJrEKjWDxxM08CydSob6l/zGMfW7Ii/rD+x7zyQLkn
	zEXxnB8Uz1ttlpHrF4TG8saXE4PoivLEP+RTjY7cQ8k9kS7qPGxxHSl1eaWdlhXU99SLbHb
	ulTs0H5Niv5qlQmQaTVyP4TAeZqamMlbBE0pkjhJDJ9JiQKxbwBSO9NDqN7Jm9cYLD3ZPHz
	Ovqm6vEzh+sNVecaNHp6+iGXuWgJRPgOguSmguLiBaipLgOPsH0m2XnSE9WYBUPZ3exyzTs
	uXzadQ0dVKH2UyVvhJQmxWDXhg2M4ChzK7FvAc21Jso3yWjuGiggt2JOTlzXGmEBlwuXrJB
	+o+MUpRSb5DvnTQJavBinPyoc9wUyqpLdHiPqbC0h+sOQDsRWKMJ1XHiXM+UKWblVY1X3T4
	F7qO3jZoyBQ1Hxp6Oxa5Ws=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

Let the WMI core unpack method replies and require enough bytes for
the common header. Hold the mutex across both attempts. A retry status
may arrive without any command data, so validate each successful query
against the fields its caller needs. Scan only bytes actually returned.

Keep the raw debugfs dump on the device-based ACPI interface so it can
display the original object types.

Signed-off-by: Fuwei Xie <12313607@mail.sustech.edu.cn>
---
 drivers/platform/x86/huawei-wmi.c | 170 +++++++++++-------------------
 1 file changed, 59 insertions(+), 111 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 690bd0abc..209066260 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -151,101 +151,42 @@ static const struct dmi_system_id huawei_quirks[] = {
 
 /* Utils */
 
-static int huawei_wmi_call(struct huawei_wmi *huawei,
-			   struct acpi_buffer *in, struct acpi_buffer *out)
-{
-	acpi_status status;
-
-	mutex_lock(&huawei->wmi_lock);
-	status = wmidev_evaluate_method(huawei->wdev, 0, 1, in, out);
-	mutex_unlock(&huawei->wmi_lock);
-	if (ACPI_FAILURE(status)) {
-		dev_err(huawei->dev, "Failed to evaluate wmi method\n");
-		return -ENODEV;
-	}
-
-	return 0;
-}
+/* Both HWMI reply formats start with four reserved bytes and a status. */
+struct hwmi_reply {
+	u8 reserved[4];
+	u8 status;
+	u8 data[];
+};
 
-/* HWMI takes a 64 bit input and returns either a package with 2 buffers, one of
- * 4 bytes and the other of 256 bytes, or one buffer of size 0x104 (260) bytes.
- * The first 4 bytes are ignored, we ignore the first 4 bytes buffer if we got a
- * package, or skip the first 4 if a buffer of 0x104 is used. The first byte of
- * the remaining 0x100 sized buffer has the return status of every call. In case
- * the return status is non-zero, we return -ENODEV but still copy the returned
- * buffer to the given buffer parameter (buf).
- */
+/* Return the number of command data bytes copied, or a negative errno. */
 static int huawei_wmi_cmd(u64 arg, u8 *buf, size_t buflen)
 {
 	struct huawei_wmi *huawei = huawei_wmi;
-	struct acpi_buffer in;
-	size_t len;
-	int err, i;
-
-	in.length = sizeof(arg);
-	in.pointer = &arg;
+	struct wmi_buffer in = { .length = sizeof(arg), .data = &arg };
+	int i;
 
-	/* Some models require calling HWMI twice to execute a command. We evaluate
-	 * HWMI and if we get a non-zero return status we evaluate it again.
-	 */
+	guard(mutex)(&huawei->wmi_lock);
 	for (i = 0; i < 2; i++) {
-		struct acpi_buffer out = { ACPI_ALLOCATE_BUFFER, NULL };
+		struct wmi_buffer out;
+		size_t len;
+		int err;
 
-		err = huawei_wmi_call(huawei, &in, &out);
+		err = wmidev_invoke_method(huawei->wdev, 0, 1, &in, &out,
+					   sizeof(struct hwmi_reply));
 		if (err)
 			return err;
 
-		union acpi_object *allocation __free(kfree) = out.pointer;
-		union acpi_object *obj = allocation;
-
-		if (!obj)
-			return -EIO;
-
-		switch (obj->type) {
-		/* Models that implement both "legacy" and HWMI tend to return a 0x104
-		 * sized buffer instead of a package of 0x4 and 0x100 buffers.
-		 */
-		case ACPI_TYPE_BUFFER:
-			if (obj->buffer.length == 0x104) {
-				// Skip the first 4 bytes.
-				obj->buffer.pointer += 4;
-				len = 0x100;
-			} else {
-				dev_err(huawei->dev, "Bad buffer length, got %d\n", obj->buffer.length);
-				return -EIO;
-			}
-
-			break;
-		/* HWMI returns a package with 2 buffer elements, one of 4 bytes and the
-		 * other is 256 bytes.
-		 */
-		case ACPI_TYPE_PACKAGE:
-			if (obj->package.count != 2) {
-				dev_err(huawei->dev, "Bad package count, got %d\n", obj->package.count);
-				return -EIO;
-			}
-
-			obj = &obj->package.elements[1];
-			if (obj->type != ACPI_TYPE_BUFFER) {
-				dev_err(huawei->dev, "Bad package element type, got %d\n", obj->type);
-				return -EIO;
-			}
-			len = obj->buffer.length;
-
-			break;
-		/* Shouldn't get here! */
-		default:
-			dev_err(huawei->dev, "Unexpected obj type, got: %d\n", obj->type);
-			return -EIO;
-		}
+		struct hwmi_reply *reply __free(kfree) = out.data;
 
-		if (*obj->buffer.pointer && !i)
+		/* Some machines require a second call after a nonzero status. */
+		if (reply->status)
 			continue;
 
-		if (buf)
-			memcpy(buf, obj->buffer.pointer, min(buflen, len));
+		len = min(buflen, out.length - sizeof(*reply));
+		if (len)
+			memcpy(buf, reply->data, len);
 
-		return *obj->buffer.pointer ? -ENODEV : 0;
+		return len;
 	}
 
 	return -ENODEV;
@@ -319,21 +260,22 @@ static void huawei_wmi_leds_setup(struct device *dev)
 
 static int huawei_wmi_battery_get(int *start, int *end)
 {
-	u8 ret[0x100];
-	int err, i;
+	u8 data[0xff];
+	int len;
 
-	err = huawei_wmi_cmd(BATTERY_THRESH_GET, ret, sizeof(ret));
-	if (err)
-		return err;
+	len = huawei_wmi_cmd(BATTERY_THRESH_GET, data, sizeof(data));
+	if (len < 0)
+		return len;
+	if (len < 2)
+		return -ENODATA;
 
-	/* Find the last two non-zero values. Return status is ignored. */
-	i = ARRAY_SIZE(ret) - 1;
-	do {
-		if (start)
-			*start = ret[i-1];
-		if (end)
-			*end = ret[i];
-	} while (i > 2 && !ret[i--]);
+	/* The threshold pair can be followed by zero padding. */
+	while (len > 2 && !data[len - 1])
+		len--;
+	if (start)
+		*start = data[len - 2];
+	if (end)
+		*end = data[len - 1];
 
 	return 0;
 }
@@ -612,24 +554,24 @@ static int huawei_acpi_fn_lock_set(int on)
 
 static int huawei_wmi_fn_lock_get(int *on)
 {
-	u8 ret[0x100] = { 0 };
-	int err, i;
+	u8 data[0xff];
+	int len;
 
-	/* Newer models: use direct ACPI \GFRS method */
 	if (acpi_has_method(NULL, "\\GFRS"))
 		return huawei_acpi_fn_lock_get(on);
 
-	/* WMI fallback */
-	err = huawei_wmi_cmd(FN_LOCK_GET, ret, 0x100);
-	if (err)
-		return err;
+	len = huawei_wmi_cmd(FN_LOCK_GET, data, sizeof(data));
+	if (len < 0)
+		return len;
+	if (!len)
+		return -ENODATA;
 
-	/* Find the first non-zero value. Return status is ignored. */
-	i = 1;
-	do {
-		if (on)
-			*on = ret[i] - 1; // -1 undefined, 0 off, 1 on.
-	} while (i < 0xff && !ret[i++]);
+	if (on) {
+		const u8 *state = memchr_inv(data, 0, len);
+
+		/* -1 undefined, 0 off, 1 on. */
+		*on = state ? *state - 1 : -1;
+	}
 
 	return 0;
 }
@@ -741,19 +683,25 @@ static void huawei_wmi_debugfs_call_dump(struct seq_file *m, void *data,
 	}
 }
 
+/* The raw debugfs dump also prints the original ACPI object types. */
+static acpi_status huawei_wmi_debugfs_call(struct huawei_wmi *huawei,
+					   struct acpi_buffer *in, struct acpi_buffer *out)
+{
+	guard(mutex)(&huawei->wmi_lock);
+	return wmidev_evaluate_method(huawei->wdev, 0, 1, in, out);
+}
+
 static int huawei_wmi_debugfs_call_show(struct seq_file *m, void *data)
 {
 	struct huawei_wmi *huawei = m->private;
 	struct acpi_buffer out = { ACPI_ALLOCATE_BUFFER, NULL };
 	struct acpi_buffer in;
-	int err;
 
 	in.length = sizeof(u64);
 	in.pointer = &huawei->debug.arg;
 
-	err = huawei_wmi_call(huawei, &in, &out);
-	if (err)
-		return err;
+	if (ACPI_FAILURE(huawei_wmi_debugfs_call(huawei, &in, &out)))
+		return -ENODEV;
 
 	union acpi_object *obj __free(kfree) = out.pointer;
 
-- 
2.55.0

