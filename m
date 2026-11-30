Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033604;
	b=IstTa9tnVYjaDSIGDHfS8rJWzJTCx05Cb2z8AP3CyxM6TW93oi7/UKK6MK0MlLHwRxZt
	 eNikxgQQElVsobMFidDdymUsiMEpHP8iQ2va8n6cyQ1nelSEk1mcR3oudKmoiTrtrG5/3
	 Wijye7QYw6KV3E9jJRqC0VCaaW2DHYtvjwtkaCmLHDIoOCmQlYhdX5mZDYBTsMa7ldikl
	 ftycCueCYY8cdgdaC/ER22ip/1pZpJ11UVBQB4w91LrTxNEI7lHSNdyDMhXrQ79+jU5gQ
	 6qh8djsKHlqKkt2f5QcpchUEUXUPWH+g7DccxT556dhULJA8jVehtVCLqcvbvu0s0HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033604;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=tZM1u14LTPc/UonuLehf8zS0uVlSz1+MtBNWVvOUSC0=;
	b=z8q1nW55iAlrFFIMvbxJ5DoDZrCDvChcAt84CKIJUTp0VXILXUrHGaO5CCE11qtg9jUw
	 1L3/3QecRfUmWVJkKrFjhhlp+a8PKTTYRsGvazjM1Ixwtt8hfFxTigERsu0+uJRPSYhQS
	 IpXFYOZSBMgPD7i49OWlxkFbYogjbE0/zsVu39a53SZ+OQAB9WdBcwJ3EqjI6AvGdQ85h
	 i+BqdVPZegDDqmm2KrBHZjmZQFLJtihQ+iOzuHE5Cmi9m3+5ZCKV7BZBKNNfsaxBUL08l
	 +2XuwJrEwe+APqb9zj6oux+13c7Q8Rgi+Q5mdG5so/qJq23mcMpeSfWTlFgApVJPhkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b="y/DjVQ7l";
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D195E606A327;
	Mon, 30 Nov 2026 10:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D195E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=y/DjVQ7l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1796033551;
	bh=tZM1u14LTPc/UonuLehf8zS0uVlSz1+MtBNWVvOUSC0=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=y/DjVQ7lvNlRyqUOjktkRIuIwhLk4C/oswL+tztFP/5IqzAa/s90aQVS2U0y4F+Dx
	 H1RxzI3YYsZi5hC7be4QJMGj30l63ncZickBIjRO+uYOSh2B9GuVmnQMoApazfjwRO
	 0foRGhS6gDB7Ko41YMFylGNsgRpl7/L2wXpRLVw8=
X-QQ-mid: zesmtpgz5t1796033545td2ca30c3
X-QQ-Originating-IP: o0mInokQKWZAD+dmWMXmh8Z53RNv+yfjLsDTa2wV8as=
Received: from sakura-NbF-XX.sustech.edu.cn ( [116.7.234.244])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 18:12:24 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 886393971371793046
EX-QQ-RecipientCnt: 7
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>
Subject: [PATCH v4 1/5] platform/x86: huawei-wmi: scope method responses to each call
Date: Mon, 30 Nov 2026 18:12:10 +0800
Message-ID: <DCA4A3FB5F5C7115+20261130101218.243426-2-12313607@mail.sustech.edu.cn>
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
X-QQ-XMAILINFO: NDtUtlvFer7vQqwvUwq7K0Ykn7H6IW381EHAfHI7BLQblnZLvN+EFslJ
	6Vjfshpfimv3dSs2ahe37pOqohtKLNKh1YU+vIJtEJkjBBMWA8BE52O4puacSZszot3K1Tz
	Ip98wjnpyMzjbAe8zpSSK+cPw+sJkB2ymTxeEVqZ4XVnU4Y+bdDVe+g+Z5QJ7ju/cSi4N9P
	nqypdGlFHtCdgFBTaWCsVMKPH9ARYCjrkZiOD+Mpm6abH5oYPHZer0nlSwZF3LuJmAbW2vB
	fTynV660pISZRziXdZwjXGkwLzOUBO5p298jlADlLZC7iRVjAx4Cp6AYqW4EIHAqSPDQl2I
	0aGAYFCS8objX/mexTQppHHGlhjLJh1Ua5wuOeRj5oxB8tj+u+W6sP6eQAgkauBJIfoj9YN
	jRkScOMEal9DKZWOvY4/cNI1zOLRAM4KrdQGRQOkDP3EB/ePalILcaidt4ExwQz2saeXC+i
	TJXkNhqcfg9MR5Yj+KSCuZBli+L0Dg+0MbNbvP3CR/966APNpO1PDH3BywgsJ/+7WzTEaTY
	offnGjbIEJw/0AapKZfRqT7tG8BO/ygRCyWwSJJHQmnKHGg0LekEWIWTBsOMxONk88g2SDp
	S4v0J/52gGA+yG5vsY+l6FPeS2Vt08MCiYoFzy2o4ffYkOoSwbI1L3MvR6Jtip3UdAdjscz
	ITkEi34YZlaURRJiSwSVLWxpOPr3JeP3IMQy1XDsZ25H+OVfQyv3XtHl0r0tx+oiLj3R7Lw
	5hKssp7ANh61tId+YaujJkoRSj691jRFzec8CeCnEFKI6wH+2cNCjapCHy69pjkWBIhJV1W
	Z++WvrMcqLI7UN9MvP5FSrEu6qG90x5EB1Z/VqohCWXtCKXh3jis6o49LxG6BgPjdoqsl/c
	DMb8JqiPf39bTewegb5OVLrtnYEHmCB1pAt6r7Xbqdg3RQntP2rL2fP7KyNNmNEUpyx5HM7
	tne1V8tW11LgQoCUs0iDyCr04wJSpT89DrfMtY1XPg1WIxnBNTlpGBpEtfW4Qzx4m+WOL7I
	4YojutyrjSCqB0OOpIM7Lrc4oQmIEUAc+7PKKAMaSvufXaIk5E
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

Keep each ACPI allocation alive while decoding its response and release
it on every exit with __free(kfree). Give each handshake attempt a
fresh output descriptor so retrying cannot reuse the first allocation.

Signed-off-by: Fuwei Xie <12313607@mail.sustech.edu.cn>
---
 drivers/platform/x86/huawei-wmi.c | 59 ++++++++++++-------------------
 1 file changed, 23 insertions(+), 36 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 96ee9a97c..559731d15 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -177,9 +177,7 @@ static int huawei_wmi_call(struct huawei_wmi *huawei,
 static int huawei_wmi_cmd(u64 arg, u8 *buf, size_t buflen)
 {
 	struct huawei_wmi *huawei = huawei_wmi;
-	struct acpi_buffer out = { ACPI_ALLOCATE_BUFFER, NULL };
 	struct acpi_buffer in;
-	union acpi_object *obj;
 	size_t len;
 	int err, i;
 
@@ -190,15 +188,17 @@ static int huawei_wmi_cmd(u64 arg, u8 *buf, size_t buflen)
 	 * HWMI and if we get a non-zero return status we evaluate it again.
 	 */
 	for (i = 0; i < 2; i++) {
+		struct acpi_buffer out = { ACPI_ALLOCATE_BUFFER, NULL };
+
 		err = huawei_wmi_call(huawei, &in, &out);
 		if (err)
-			goto fail_cmd;
+			return err;
 
-		obj = out.pointer;
-		if (!obj) {
-			err = -EIO;
-			goto fail_cmd;
-		}
+		union acpi_object *allocation __free(kfree) = out.pointer;
+		union acpi_object *obj = allocation;
+
+		if (!obj)
+			return -EIO;
 
 		switch (obj->type) {
 		/* Models that implement both "legacy" and HWMI tend to return a 0x104
@@ -211,8 +211,7 @@ static int huawei_wmi_cmd(u64 arg, u8 *buf, size_t buflen)
 				len = 0x100;
 			} else {
 				dev_err(huawei->dev, "Bad buffer length, got %d\n", obj->buffer.length);
-				err = -EIO;
-				goto fail_cmd;
+				return -EIO;
 			}
 
 			break;
@@ -222,15 +221,13 @@ static int huawei_wmi_cmd(u64 arg, u8 *buf, size_t buflen)
 		case ACPI_TYPE_PACKAGE:
 			if (obj->package.count != 2) {
 				dev_err(huawei->dev, "Bad package count, got %d\n", obj->package.count);
-				err = -EIO;
-				goto fail_cmd;
+				return -EIO;
 			}
 
 			obj = &obj->package.elements[1];
 			if (obj->type != ACPI_TYPE_BUFFER) {
 				dev_err(huawei->dev, "Bad package element type, got %d\n", obj->type);
-				err = -EIO;
-				goto fail_cmd;
+				return -EIO;
 			}
 			len = obj->buffer.length;
 
@@ -238,24 +235,19 @@ static int huawei_wmi_cmd(u64 arg, u8 *buf, size_t buflen)
 		/* Shouldn't get here! */
 		default:
 			dev_err(huawei->dev, "Unexpected obj type, got: %d\n", obj->type);
-			err = -EIO;
-			goto fail_cmd;
+			return -EIO;
 		}
 
-		if (!*obj->buffer.pointer)
-			break;
-	}
+		if (*obj->buffer.pointer && !i)
+			continue;
 
-	err = (*obj->buffer.pointer) ? -ENODEV : 0;
+		if (buf)
+			memcpy(buf, obj->buffer.pointer, min(buflen, len));
 
-	if (buf) {
-		len = min(buflen, len);
-		memcpy(buf, obj->buffer.pointer, len);
+		return *obj->buffer.pointer ? -ENODEV : 0;
 	}
 
-fail_cmd:
-	kfree(out.pointer);
-	return err;
+	return -ENODEV;
 }
 
 /* LEDs */
@@ -753,7 +745,6 @@ static int huawei_wmi_debugfs_call_show(struct seq_file *m, void *data)
 	struct huawei_wmi *huawei = m->private;
 	struct acpi_buffer out = { ACPI_ALLOCATE_BUFFER, NULL };
 	struct acpi_buffer in;
-	union acpi_object *obj;
 	int err;
 
 	in.length = sizeof(u64);
@@ -763,17 +754,13 @@ static int huawei_wmi_debugfs_call_show(struct seq_file *m, void *data)
 	if (err)
 		return err;
 
-	obj = out.pointer;
-	if (!obj) {
-		err = -EIO;
-		goto fail_debugfs_call;
-	}
+	union acpi_object *obj __free(kfree) = out.pointer;
 
-	huawei_wmi_debugfs_call_dump(m, huawei, obj);
+	if (!obj)
+		return -EIO;
 
-fail_debugfs_call:
-	kfree(out.pointer);
-	return err;
+	huawei_wmi_debugfs_call_dump(m, huawei, obj);
+	return 0;
 }
 
 DEFINE_SHOW_ATTRIBUTE(huawei_wmi_debugfs_call);
-- 
2.55.0

