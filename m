Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470720;
	b=ZZX2QbELzD4mzl39FvA9rJ1bxpoMqVQoYsx0gSLzHnQgHYrvxqSgfizbvNx7wlli/uJX
	 v3Y0fLhi2otry7uQjRhjZKvvAGVwns2XI80eUWKe7cLKYwETYajKWiLiDkAMwtjstxvJB
	 yhZeLK99VVEd00EbbkRovK2mlZKPEaV1oOXUxQpCTd5YEnvEPnFs2dpbFD6joC/cO4HsN
	 OdQLdFTK8K/4zUiDCuUDZ5KAG9ZhBty8/b4tzdl36J2wfAWbH9Kh88jX7TRsM/5ZsqzWd
	 okdEff0LIjIWA2pxvFjyzDZBOiIAEuVDGodBhoKi1VFw8ZZf0eFNTrJYF0OW2kzzvcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470720;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=JlPGeCNJT25sfSZkM97RmWeS05/9npoAB96m6Er1EgY=;
	b=kqc0GIDlBWy4LpTYxeRwEC8k+amSzAUIIoVYNZOjlOXTKYLckl85pVkcGsnx1fcFgSPy
	 uPs9Cd7B2ao5Bs4dz7RIBIQNOFSx6L6VgO5EgdizodsOOCAYGSGVwRxKSY19plJlA5Wpr
	 7d0m4rgEtqs/kbMeHKMeQOQhawQXjvy6X8J+He/pWEAUTxDbx+o/Z8Nk7FN7if8shuzkb
	 aFLhYSulWlKQvAZFwSMnY3dRVt5RXIj6adHkwAiWI0hyehUUMTIlxdpsbJY3ADnOWDFUU
	 E8U0Q5Rg92SlCXUWp2Gxa5Pp7ll8++jZNM30YYHilmu3Xk4BRsgUgqBdse8BszqnfjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b="uJb/Df9n";
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE43606A683
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 15:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE43606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=uJb/Df9n
Received: from [127.0.1.1] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id 65CF62FC019E;
	Mon, 28 Dec 2026 16:11:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1798470712;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JlPGeCNJT25sfSZkM97RmWeS05/9npoAB96m6Er1EgY=;
	b=uJb/Df9nCIyZHNoagR3NT1IIVAhtGgZ5IwqCJ6IEYFf3VacL9apy3JDY6zsHUEv5Q/+/1O
	d0csyZ6h9OFnVrIrYso+qf6vivt8cv1mrv5PPikW2sEQxKGH4YNpHv34XEFtY3TkTtXYUL
	u5Jhvu7RUq3wYifw6Lfl0ePi1Xv9Qwc=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
From: Aaron Erhardt <aer@tuxedocomputers.com>
Date: Mon, 28 Dec 2026 16:10:44 +0100
Subject: [PATCH v2 4/4] platform/x86/tuxedo: Upgrade deprecated wmi methods
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-nb04-fix-uninit-v2-4-c409c8105449@tuxedocomputers.com>
References: <20261228-nb04-fix-uninit-v2-0-c409c8105449@tuxedocomputers.com>
In-Reply-To: <20261228-nb04-fix-uninit-v2-0-c409c8105449@tuxedocomputers.com>
To: Werner Sembach <wse@tuxedocomputers.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, 
 Aaron Erhardt <aer@tuxedocomputers.com>
X-Mailer: b4 0.16.0

Use wmi_invoke_method() instead of the deprecated wmi_evaluate_method()
and simplify the code around it.

Also, require the message size to be exactly what is expected and return
-EIO on mismatches.

Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
---
 drivers/platform/x86/tuxedo/nb04/wmi_util.c | 69 +++++++++--------------------
 1 file changed, 21 insertions(+), 48 deletions(-)

diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_util.c b/drivers/platform/x86/tuxedo/nb04/wmi_util.c
index 79b404eb0d24..02d196cccb55 100644
--- a/drivers/platform/x86/tuxedo/nb04/wmi_util.c
+++ b/drivers/platform/x86/tuxedo/nb04/wmi_util.c
@@ -13,63 +13,36 @@
 
 #include "wmi_util.h"
 
-static int __wmi_method_acpi_object_out(struct wmi_device *wdev,
-					u32 wmi_method_id,
-					u8 *in,
-					acpi_size in_len,
-					union acpi_object **out)
-{
-	struct acpi_buffer acpi_buffer_in = { in_len, in };
-	struct acpi_buffer acpi_buffer_out = { ACPI_ALLOCATE_BUFFER, NULL };
-
-	dev_dbg(&wdev->dev, "Evaluate WMI method: %u in:\n", wmi_method_id);
-	print_hex_dump_bytes("", DUMP_PREFIX_OFFSET, in, in_len);
-
-	acpi_status status = wmidev_evaluate_method(wdev, 0, wmi_method_id,
-						    &acpi_buffer_in,
-						    &acpi_buffer_out);
-	if (ACPI_FAILURE(status)) {
-		dev_err(&wdev->dev, "Failed to evaluate WMI method.\n");
-		return -EIO;
-	}
-	if (!acpi_buffer_out.pointer) {
-		dev_err(&wdev->dev, "Unexpected empty out buffer.\n");
-		return -ENODATA;
-	}
-
-	*out = acpi_buffer_out.pointer;
-
-	return 0;
-}
-
 static int __wmi_method_buffer_out(struct wmi_device *wdev,
-				   u32 wmi_method_id,
-				   u8 *in,
-				   acpi_size in_len,
-				   u8 *out,
-				   acpi_size out_len)
+				   u32 method_id,
+				   u8 *in_data,
+				   u32 in_size,
+				   u8 *ret_data,
+				   size_t out_len)
 {
+	struct wmi_buffer in_buf = {
+		.data = in_data,
+		.length = in_size,
+	};
+	struct wmi_buffer out_buf;
 	int ret;
+	u8 *out_buf_data __free(kfree) = NULL;
 
-	union acpi_object *acpi_object_out __free(kfree) = NULL;
-
-	ret = __wmi_method_acpi_object_out(wdev, wmi_method_id,
-					   in, in_len,
-					   &acpi_object_out);
-	if (ret)
+	ret = wmidev_invoke_method(wdev, 0, method_id, &in_buf, &out_buf, out_len);
+	if (ret) {
+		dev_err(&wdev->dev, "Failed to evaluate WMI method.\n");
 		return ret;
-
-	if (acpi_object_out->type != ACPI_TYPE_BUFFER) {
-		dev_err(&wdev->dev, "Unexpected out buffer type. Expected: %u Got: %u\n",
-			ACPI_TYPE_BUFFER, acpi_object_out->type);
-		return -EIO;
 	}
-	if (acpi_object_out->buffer.length < out_len) {
-		dev_err(&wdev->dev, "Unexpected out buffer length.\n");
+
+	out_buf_data = out_buf.data;
+
+	if (out_buf.length != out_len) {
+		dev_err(&wdev->dev, "Unexpected out buffer length (%zu != %zu).\n",
+			out_buf.length, out_len);
 		return -EIO;
 	}
 
-	memcpy(out, acpi_object_out->buffer.pointer, out_len);
+	memcpy(ret_data, out_buf_data, out_len);
 
 	return 0;
 }

-- 
2.43.0

