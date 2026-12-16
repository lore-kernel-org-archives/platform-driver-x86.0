Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443690;
	b=FQPqBs3IHUhpNxuLCdEChYRFWEXE0r+4F+r+PrhXi1rIgf1654fBEfLiNI1c+i4Z2JXP
	 QDSC9DEmfoBWklxkGHyMLjAd0ulUA08QDJRM4L18d+nIQM2jRMaI5tXxzHSEE3mlkLs7f
	 L719D+1JyvRhuqr/FzFNW94XO3IDACXn0YOpE+serzPP3eNvLJD8DIsDEJMuRxzYkpvCB
	 HtzQwo0Bqzp1C55kgM05X6jcL0nwu7RdKdqcAtyjjZHLeMcFBiu/S9VdENjEhe9kznUQ1
	 OLrVhgHaIk2bEsu8TMnY4ORnuW61Ym1nssF5Eqdrr2U307l16vMLrSAt5WJqocFeJ1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443690;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=yq6+JOUsfhv49fy1G3vV0Ef/VyIt5+G9dJHH1HMLLqA=;
	b=5alxmgMKNQyHWZv77O1LO1th+tWcXpoTUMqBUg5qp+kwnOTqtiwff5MI+ZYCJ+5SRqZf
	 gvNcsLrvudULQyaExc1KMyV9lGLbo2v3GLv+3ARI9uptblcsGC4YdOCKVeYzl0aInPQBn
	 qvo4U1JMLrcpLCN35tdHQHj3KmlJ8mBK1DS52HK1pHNpqg+IuFUi9ooaVT/KJ1A7MnAPv
	 9hyRTXCplRIAaqVd+PLDz3g+f087dCEbdrwU9yGspqOZjQDZ3C6uW9oZYjXbzlhIlZG3S
	 jeMAX1HbiDs2vmwIDAqwuVCNRjCoIq0OZYjN9JssphfXqQJ6KMI8FEalzaFxY9woXxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=chKVQaBt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CA3606A320;
	Wed, 16 Dec 2026 17:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6CA3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=chKVQaBt
ARC-Seal: i=1; a=rsa-sha256; t=1797443662; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=PKgWgW/TB8kOSeB79fT5ODV7Ya2pDiTr4Rd4O/G+v/NHXjDu30+HHBkt+eIsfxJAG/xkg/cnodyhnrK0/SZROyAdxkZx6X5h0kCAUMRRWFzimAMAI9ESif4i0Ti/w1bw7cZS2kOJF+1WL7Y5y2YTLJfuVwrjNM5iPFNj1ibjrwg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797443662; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=yq6+JOUsfhv49fy1G3vV0Ef/VyIt5+G9dJHH1HMLLqA=; 
	b=G/MXfLYeuHBVM86gR/CTMe86NiZS62Q8anUJw5w0WXhuYeVqx4v9GJrw1M7Cozp1tZW3mst7KxFLT8nMJEou4Cc4rxPSH+6c/CvcKZoHsyQAKwGsIs88K6GcLNUeG22eKua+Wk1FyOx3fVmaG0TshKlwFcFjdhChrIdQDLA/goM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=chKVQaBtSBRiL/YvGyEBXS89MzOLo7E27wJ6PZTWxR8Y2AUM8T4cMaGqOLjnVx8+w4/hXtHbrb+nzO/HBV7idxP/DBj809iUjZv7QHHYMFfNAQQ5Vk7qhsmnxqKCGBtBpPqdJfnYavkZet0hgMdnEcaeg36sOzpeao8WfOF+zWEIf9Uv4x7ui061Oe7tvVyCg0tUeqDCq2DHSa8J9ncspWObw3jFHpCy3cip0cazAckLLflkkdyLGhJ0r+LJb8u4UQPFCCvBvuz5EqXkvG4bTc5atnKuC2IIgJD8foAgAVcwT6BHzVIR0gN3NgZaC6lh+OtIEyuIa11tEWkLej4xFg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=yq6+JOUsfhv49fy1G3vV0Ef/VyIt5+G9dJHH1HMLLqA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797443657735698.9206971587209;
	Wed, 16 Dec 2026 09:54:17 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 17 Dec 2026 01:53:42 +0800
Subject: [PATCH v2 2/6] platform/x86: ideapad-laptop: Initialize ACPI
 method arguments during declaration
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
Message-Id: <20261217-ideapad-battery-temp-v2-2-c7378a8f3574@rong.moe>
References: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe>
In-Reply-To: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe>
To: Ike Panhc <ikepanhc@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Sourajyoti Basak <wiz28@protonmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-a1972
X-ZohoMailClient: External

Currently, the two helpers eval_int_with_arg() and eval_vpcw()
initialize ACPI method arguments after declaration. This is not very
readable.

Initialize ACPI method arguments during declaration for better
readability.

Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v2:
- New patch.
---
 drivers/platform/x86/lenovo/ideapad-laptop.c | 32 ++++++++++++++--------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index a01241e6c23b..a038fe12391e 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -9,6 +9,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/acpi.h>
+#include <linux/array_size.h>
 #include <linux/backlight.h>
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
@@ -369,16 +370,16 @@ static int eval_int(acpi_handle handle, const char *name, unsigned long *res)
 static int eval_int_with_arg(acpi_handle handle, const char *name, unsigned long arg,
 			     unsigned long *res)
 {
-	struct acpi_object_list params;
+	union acpi_object in_obj[] = {
+		[0].integer = { ACPI_TYPE_INTEGER, arg },
+	};
+	struct acpi_object_list params = {
+		.count = ARRAY_SIZE(in_obj),
+		.pointer = in_obj,
+	};
 	unsigned long long result;
-	union acpi_object in_obj;
 	acpi_status status;
 
-	params.count = 1;
-	params.pointer = &in_obj;
-	in_obj.type = ACPI_TYPE_INTEGER;
-	in_obj.integer.value = arg;
-
 	status = acpi_evaluate_integer_exclusive(handle, (char *)name, &params, &result);
 	if (ACPI_FAILURE(status))
 		return -EIO;
@@ -433,17 +434,16 @@ static int eval_vpcr(acpi_handle handle, unsigned long cmd, unsigned long *res)
 
 static int eval_vpcw(acpi_handle handle, unsigned long cmd, unsigned long data)
 {
-	struct acpi_object_list params;
-	union acpi_object in_obj[2];
+	union acpi_object in_obj[] = {
+		[0].integer = { ACPI_TYPE_INTEGER, cmd },
+		[1].integer = { ACPI_TYPE_INTEGER, data },
+	};
+	struct acpi_object_list params = {
+		.count = ARRAY_SIZE(in_obj),
+		.pointer = in_obj,
+	};
 	acpi_status status;
 
-	params.count = 2;
-	params.pointer = in_obj;
-	in_obj[0].type = ACPI_TYPE_INTEGER;
-	in_obj[0].integer.value = cmd;
-	in_obj[1].type = ACPI_TYPE_INTEGER;
-	in_obj[1].integer.value = data;
-
 	status = acpi_evaluate_object_exclusive(handle, "VPCW", &params, NULL);
 	if (ACPI_FAILURE(status))
 		return -EIO;

-- 
2.55.0

