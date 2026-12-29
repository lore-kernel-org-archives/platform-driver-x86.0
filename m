Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532882;
	b=GLgCpuo+S/oCDbeN/jCl78szfo5UJnQch8ObP0M9bxF0NnmRPwZZGgFXUDbsm+ADOyb2
	 +knixfEcl/HicN6DkU1EHwPRXpNlkPsp9lZXXEw1do1cCxrV9a7zKVZLeMrNHsl0kIvBO
	 BppR5qj3K8hYmPxTtBCd9mTRf863KAYWTWTmnxAhCvpBgo7NM5WWDr3peisFgjd8REhee
	 HeXJiWMOVvzj6cm1K0hNMxzWHnoNUzPBsSJBwfKVmDArVKvljnhpa1Ofhk9zhVw0QtS3g
	 7oMl7Uh1AVylcBNe1JJuVbNylDuxYmm4mwiHjU73sVBROsDl8Ecvmtfy4mwcnUrlLQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532882;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=qlbcxNt56KNi/bQe0QtjV3pZCGp+7IXEKemhjthPC6s=;
	b=xONsEKyUSeLflDf17c/HFVBfA1xYDOL21UYaxTNNwJrMR2CBXVkUp7NGY7aPC2Brh1Xo
	 a1RTi5ArtWKHOp4VT9jjoFFxIrDP/RmStW45YG2nu+sHKi0XNa5T4wAmNZIq+FmgQiiU4
	 oW1dO7NAFwhViVnBkhmy0yIp3/nJWKMYYqldXnG3aOInHK13nYvyp6XaRNJY3nvCHoK2m
	 L69d4VVqTS8PLGMayYqlyh5Kj9PGorCmfPQq+weniGFwRy2/3FGzu1xpFtoF+uVdYCKf2
	 rG3kdbv8U5sS1psPpbI0C87QI8QEpI+F/6/wgh4IqZKD3eYIfs+nMFiiUr+D42f0XkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=YAtnpSgy;
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA301606A683
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 08:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA301606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=YAtnpSgy
Received: from [127.0.1.1] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id 652032FC019B;
	Tue, 29 Dec 2026 09:27:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1798532879;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qlbcxNt56KNi/bQe0QtjV3pZCGp+7IXEKemhjthPC6s=;
	b=YAtnpSgyXsslNlTb7DCg5ywHFlErUtc9SQ61iUaPiGGljAru2Tpf9rP10kmUlOfkny2nUi
	+cxQ4qkOhCqUXghywLDAFZAOkXYq2IcxoZtZPZl2lofqnk4cXjG5SGecY2/gTua4KBYer2
	OF0LAAHwJRgdABe0feRGRJuSwOfpl1w=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
From: Aaron Erhardt <aer@tuxedocomputers.com>
Date: Tue, 29 Dec 2026 09:27:25 +0100
Subject: [PATCH v3 4/4] platform/x86/tuxedo: Upgrade deprecated wmi methods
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
Message-Id: <20261229-nb04-fix-uninit-v3-4-9ab3027b368a@tuxedocomputers.com>
References: <20261229-nb04-fix-uninit-v3-0-9ab3027b368a@tuxedocomputers.com>
In-Reply-To: <20261229-nb04-fix-uninit-v3-0-9ab3027b368a@tuxedocomputers.com>
To: Werner Sembach <wse@tuxedocomputers.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, 
 Aaron Erhardt <aer@tuxedocomputers.com>
X-Mailer: b4 0.16.0

Use wmidev_invoke_method() instead of the deprecated
wmidev_evaluate_method() and simplify the code around it.

Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
---
 drivers/platform/x86/tuxedo/nb04/wmi_util.c | 67 ++++++++---------------------
 1 file changed, 17 insertions(+), 50 deletions(-)

diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_util.c b/drivers/platform/x86/tuxedo/nb04/wmi_util.c
index 79b404eb0d24..acd59cb345bf 100644
--- a/drivers/platform/x86/tuxedo/nb04/wmi_util.c
+++ b/drivers/platform/x86/tuxedo/nb04/wmi_util.c
@@ -13,63 +13,30 @@
 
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
 
-	union acpi_object *acpi_object_out __free(kfree) = NULL;
-
-	ret = __wmi_method_acpi_object_out(wdev, wmi_method_id,
-					   in, in_len,
-					   &acpi_object_out);
-	if (ret)
+	ret = wmidev_invoke_method(wdev, 0, method_id, &in_buf, &out_buf, out_len);
+	if (ret) {
+		dev_err(&wdev->dev, "WMI method %u failed: %d.\n", method_id, ret);
 		return ret;
-
-	if (acpi_object_out->type != ACPI_TYPE_BUFFER) {
-		dev_err(&wdev->dev, "Unexpected out buffer type. Expected: %u Got: %u\n",
-			ACPI_TYPE_BUFFER, acpi_object_out->type);
-		return -EIO;
-	}
-	if (acpi_object_out->buffer.length < out_len) {
-		dev_err(&wdev->dev, "Unexpected out buffer length.\n");
-		return -EIO;
 	}
 
-	memcpy(out, acpi_object_out->buffer.pointer, out_len);
+	u8 *out_buf_data __free(kfree) = out_buf.data;
+
+	/* wmidev_invoke_method makes sure out_buf is at least out_len long. */
+	memcpy(ret_data, out_buf_data, out_len);
 
 	return 0;
 }

-- 
2.43.0

