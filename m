Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496886;
	b=VOZIHA3NSlkPSraiRzopfFm0YU8kAdwzeSq6p3oN4srtvB75XXbC331JNbVgyCNPNg9W
	 qkR/qo5P7scZn0i176V38rrRdrmzlNsOmZlXwbkq76aCfls26Stbxy3t0c0e9fhozJ3J8
	 2JFatmMeVSGmAwZ9hO66H6xvgQja7lewAiIaOKY6SI1we3pBtbIi51IgwYoL75RpmODzu
	 Nq0YJWlIJJf8RTsdH53yo4GQ4WU152JAcSMBcNZRz8Nx3TRAjbPYO/1M5afdLAJAZBgFb
	 PBll4X2lTQKGRc4EYrH8Xun+r5v+c4Dbb7b1H/hTpAm8F8Gf7zMRhMY0oIwrvyUkIHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496886;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=kMLKIpd+nf68aUc20I8foP0R2qu2q1O2UwN/IcX2vak=;
	b=j30g+wYgH2zY8MKK7Ujtj+t8OgqjOzRTpJDVW97aGt+2NUdmwuxHDQG6UJRwXopYyym0
	 fVxZTxngQdHe3GHfDqoO4HXNw1K619QNa6mh33FT4gb181YvLrkmwCyp5bPYK+yX1sfID
	 XA/IQwSXYJPv7ti/oiwG8NlLmOsWI20NYzi82SuL2USExRMiNxg0edxc9aaSD09d2xo7+
	 TULo7OHjnIlvxuq+Y6Ar86qqOaAnuwcNV9iO8i/aNN7eVaUt0cNG9AYG77/GusQgUDcri
	 UnZSoTldkTHePK+fuP4a3qaiD7uSEx8nN93QwGw+FiOc3+1DXYsTesy2TsAqWL1mFAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=dxJrxzxR;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388D0606A6A0;
	Thu, 17 Dec 2026 08:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 388D0606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=dxJrxzxR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1797496818;
	bh=kMLKIpd+nf68aUc20I8foP0R2qu2q1O2UwN/IcX2vak=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=dxJrxzxRKccfYF45vU+cxn7mWRPBihybsusbhh+ti2rslPEEVcDotRhM/0QsCIAfB
	 rLH2bU5zfGIC1QLOILYofNBrnci23Yu5YdZTPq/wf5OnbFn4kmIgobfCENMXMcsTQ3
	 5/26pR1HP3dVZFN0RhoxqaCrgQBDs4ClKFn5xLMo=
X-QQ-mid: esmtpgz10t1797496810t851effdf
X-QQ-Originating-IP: jRxdskCoptgkJkFVPVmnB1JdpfkntvqGNW+M2h4bwas=
Received: from sakura-NbF-XX.sustech.edu.cn ( [116.7.234.242])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 16:40:08 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13884376344579060766
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	Cian Ruane <cian.ruane1@gmail.com>,
	=?UTF-8?q?Ren=C3=A9=20Fritz?= <rf@colorcube.de>
Subject: [PATCH v6 5/6] platform/x86: huawei-wmi: Use the bound device for debugfs calls
Date: Thu, 17 Dec 2026 16:39:52 +0800
Message-ID: <A86B32B757D29A0A+20261217083953.231837-5-12313607@mail.sustech.edu.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
References: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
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
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:mail.sustech.edu.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: M93jbOqWfIzQgueasLHCc6TsIjUCR7q/iS0nzc60h+WzBRMoOH+yiNVy
	3r6o0mhEnj/mAXfx58NmdXNibWDryj3q6XpoP/euFWqHj9oNFrKdD+O2bu1LYmuvm+M3MSo
	s923X9PY0ifm2KxJrIt6rXKMqf/+h9sO+xwmtnmIL3mUV3mRsrCE+ueg7vhW/dntfcSUlQC
	VojxXGXlCDmAsFSGoy1GKnMkwPeMcT5WgXMSBPSX4QXZLRetze17I2FlJUxE4TJphEUMozH
	6x/ScCL5JkIP/P3K/agqDgbIVG6wkEq2SM0Tsqgm7wLaoBMRSrxKYehBkqoZtouZt2jHqb3
	XcEVeWmooaF19hmeKgWlVavY9CwZKtRvVFmtIyrA89rtuNSAVV+g/SnhvD82EGdWWsO3aVN
	ocrdPioXFratvJEFNKFTHFWaOLWzB4/oBDh5UoS8aYkAv8eFCS3wZsOvYb8rmmFhIpDQXgd
	r4ZI0f26dJBr06zJvEeh28UFI+rUokqWSkZ6+yS3tizoZ4gmn5Cstk92Y1kfCpWm3cbHWrL
	gAWCRUyz8yL6FU/Y6D/Lf7UK5qZxvRVzUhyynrmOcbPf5v8zZERHTs7lg41X4SG2bITyMTL
	Qe8GAc5LylRTou+XGqSkO/vwF1TlOx/WmGMQ8FCEAdmUbhvdWMYDfeJQXrbQXO3qpWyne2u
	+d70GHf113GqjKVTIcM5GzxYfQt2aeX2hSs8ouHNFtuSG/oDlukIxdAhm5yx96L33ikSn7v
	4xEuvHDzoAl0cA9ckv+/rnoRZuiEFDmUgGMhqjaNHTAq0ffVbZwERMcoFpJqw8HkTNhlP/i
	w5/GSbDxsJV8HEpkVv61edph5MH8hmf/l0DNuDRxd2n6pPuD5Pl5V9MHAnrbquezOWOoPST
	zatX0PCQ6ODhqRrGpgrJUflvsjzDyP6Ag1RHAsL4pGgEhVqhesORgqZqPzXpiN4RtwmHL5T
	gXnN4pwcccOz3BnBINpNa+YpkSxqmYDTlBzEepHPt30ClEdNRk2YdX1kynMT4e0DcJCRodJ
	216dZUADtGg53XwRjxCeo34IcBNjILay14DtGX+9jLXs+Cmauf89/abMLWBZUoOIyrMromX
	nTR+gTMe20B
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

The debugfs call file is the last user of the GUID-based evaluator.
Invoke the bound method once under the command mutex and dump the
entire marshalled reply, including the reserved and status bytes.

A firmware package previously appeared as a nested list of buffers.
The WMI core combines the buffers, so call now prints a single byte
list for both firmware formats. Keep the argument and file names
unchanged. Remove the raw ACPI object dumper and evaluator.

OpenAI Codex helped with the code, changelog and QEMU tests.

Signed-off-by: Fuwei Xie <12313607@mail.sustech.edu.cn>
---
 drivers/platform/x86/huawei-wmi.c | 82 +++++--------------------------
 1 file changed, 12 insertions(+), 70 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 27614dfa5..07aef9370 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -182,22 +182,6 @@ static const struct dmi_system_id huawei_quirks[] = {
 
 /* Utils */
 
-static int huawei_wmi_call(struct huawei_wmi *huawei,
-			   struct acpi_buffer *in, struct acpi_buffer *out)
-{
-	acpi_status status;
-
-	mutex_lock(&huawei->wmi_lock);
-	status = wmi_evaluate_method(HWMI_METHOD_GUID, 0, 1, in, out);
-	mutex_unlock(&huawei->wmi_lock);
-	if (ACPI_FAILURE(status)) {
-		dev_err(huawei->dev, "Failed to evaluate wmi method\n");
-		return -ENODEV;
-	}
-
-	return 0;
-}
-
 /* Both HWMI reply formats start with four reserved bytes and a status. */
 struct hwmi_reply {
 	u8 reserved[4];
@@ -887,69 +871,27 @@ static void huawei_wmi_fn_lock_exit(struct device *dev)
 
 /* debugfs */
 
-static void huawei_wmi_debugfs_call_dump(struct seq_file *m, void *data,
-		union acpi_object *obj)
-{
-	struct huawei_wmi *huawei = m->private;
-	int i;
-
-	switch (obj->type) {
-	case ACPI_TYPE_INTEGER:
-		seq_printf(m, "0x%llx", obj->integer.value);
-		break;
-	case ACPI_TYPE_STRING:
-		seq_printf(m, "\"%.*s\"", obj->string.length, obj->string.pointer);
-		break;
-	case ACPI_TYPE_BUFFER:
-		seq_puts(m, "{");
-		for (i = 0; i < obj->buffer.length; i++) {
-			seq_printf(m, "0x%02x", obj->buffer.pointer[i]);
-			if (i < obj->buffer.length - 1)
-				seq_puts(m, ",");
-		}
-		seq_puts(m, "}");
-		break;
-	case ACPI_TYPE_PACKAGE:
-		seq_puts(m, "[");
-		for (i = 0; i < obj->package.count; i++) {
-			huawei_wmi_debugfs_call_dump(m, huawei, &obj->package.elements[i]);
-			if (i < obj->package.count - 1)
-				seq_puts(m, ",");
-		}
-		seq_puts(m, "]");
-		break;
-	default:
-		dev_err(huawei->dev, "Unexpected obj type, got %d\n", obj->type);
-		return;
-	}
-}
-
 static int huawei_wmi_debugfs_call_show(struct seq_file *m, void *data)
 {
 	struct huawei_wmi *huawei = m->private;
-	struct acpi_buffer out = { ACPI_ALLOCATE_BUFFER, NULL };
-	struct acpi_buffer in;
-	union acpi_object *obj;
+	u64 arg = READ_ONCE(huawei->debug.arg);
+	struct wmi_buffer in = { .length = sizeof(arg), .data = &arg };
+	struct wmi_buffer out;
 	int err;
 
-	in.length = sizeof(u64);
-	in.pointer = &huawei->debug.arg;
-
-	err = huawei_wmi_call(huawei, &in, &out);
+	scoped_guard(mutex, &huawei->wmi_lock)
+		err = wmidev_invoke_method(huawei->wdev, 0, 1, &in, &out, 0);
 	if (err)
 		return err;
 
-	obj = out.pointer;
-	if (!obj) {
-		err = -EIO;
-		goto fail_debugfs_call;
-	}
+	u8 *bytes __free(kfree) = out.data;
 
-	huawei_wmi_debugfs_call_dump(m, huawei, obj);
+	seq_putc(m, '{');
+	for (size_t i = 0; i < out.length; i++)
+		seq_printf(m, "%s0x%02x", i ? "," : "", bytes[i]);
+	seq_putc(m, '}');
 
-fail_debugfs_call:
-	kfree(out.pointer);
-	return err;
+	return 0;
 }
 
 DEFINE_SHOW_ATTRIBUTE(huawei_wmi_debugfs_call);
@@ -970,7 +912,7 @@ static void huawei_wmi_debugfs_exit(struct device *dev)
 {
 	struct huawei_wmi *huawei = dev_get_drvdata(dev);
 
-	debugfs_remove_recursive(huawei->debug.root);
+	debugfs_remove(huawei->debug.root);
 }
 
 /* Input */
-- 
2.55.0

