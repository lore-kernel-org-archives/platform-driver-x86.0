Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529019;
	b=D69icv+tPrEDn7DP+DL2WLnqlTMqqMod5lfWcDi4UX+2Nbme2EnFPVE9HBVa1zBNpKLj
	 iUdLjA2NqkdFoE8zIOs10gNsGuC4jer5hpjEU3BDIjo+W+44ii+LJcmjwVYhrVJuM7jaX
	 nsamJ4+CcyLWUAUBKO+ZBAie8kHVDiotwKiaN0OOEaV8wnd1AqtnpvvKujIl3+hwBYM7E
	 O5m/5KNgnU6a7EUs83mctFG4b2IH2JJzcvBoXCxA2vvbaiij7ibni/rUlQfXn5ICqlb+c
	 vFkLPwkO8mpUPYCrWXdaZ6veMLmPd9cu2XNhMP0ZXh/0acCXsdaZBh7MJnfwkmVonMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529019;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=yq6+JOUsfhv49fy1G3vV0Ef/VyIt5+G9dJHH1HMLLqA=;
	b=uGzKmoClDuvufrHhqJ7u0NbIVA306VPvOxn850ipfOkQOF8V64ikB6V9np+o5YXNy4hi
	 R47c7V/+WmIYLEmArs9ZNwPpY99Tp1Z6To4jzl8Lmbr7t/SO2rDG2zgjHmk9D+3BvT+vM
	 loLpMFcswybKX5YYeeYnrfbNbtVPpmQpCywuwqqbaDOI7AkwhDFNoNO8pC3c4vq/20x7m
	 ofHmnfoilZ2eQ25l6CoTPHvOKmOVZfZh5lS7yB8TtnCV4VWuEh0QteD1vprdEqBoLg7dr
	 nRp8O66VY3nsHbyGyLyiER0oXn/sDx+v6MJ+K93+ckE/6qgmf5GEWrsWhd3YUStau6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=e1fdFmaX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1734F606A33E;
	Thu, 17 Dec 2026 17:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1734F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=e1fdFmaX
ARC-Seal: i=1; a=rsa-sha256; t=1797528989; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GPUzxUQ9BtJYDX/GKfPI7ohb37u2BrTI+U8m5L1VKUvZAR6+UT/lYheWgET3RTD69H1KFT3f8jvU6QYVFjxqk+3AhBzO5NCHlG0RoAwyyZZZapJXeWy7FMPuME1ZuDcieiZTvMsreEyD2zFdAelMaxBldSNKICNV5MFjEr+3LY8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797528989; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=yq6+JOUsfhv49fy1G3vV0Ef/VyIt5+G9dJHH1HMLLqA=; 
	b=IiIKp0jhyiLnR/igsCk5YpgBTHyUH5V/wMAXdF0WuWry7RdAp5oDIii3L+mdeg+EgK4mRc1AfX58LnoB8BfHL2/qgSug4rkndlebHbNlhOgXH3DEBc4hJMITZI6nFae9ipZgMwCgQtwklsci0xVH1FzZ1JWGgQxEzwRkN2vrNO0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=e1fdFmaXXgnoJvZR9qi+DXtS7e/souMoUn1434tzOR2aR0k4JwjJqH4agPM8Sg7vxC74sw6XpFiGTWD16DaWVZue64TgUsy7E/Yzqt0aEmdsOKWJQjBFSUbHq97AY/cmVub6UJmgVnRV+1r6f3KgFJRuQHW0gzeqJdFthWFaAIcBUq4qW6UYq9SVLTPJEx5H1vJSeaQxNyty+DbGqLwWn1PeFbYBmEIZ+xTRv3qbe2IlASeXF7joX98tvpG0H792QNqGZXi4770erpBYunLn+smf8OgI2OzDkKuJowDHrP8h+zliWMc7Pbeufpenev/oBt8VuZ3b/cBlgrv1rpIjQg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=yq6+JOUsfhv49fy1G3vV0Ef/VyIt5+G9dJHH1HMLLqA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797528987282873.1885408705854;
	Thu, 17 Dec 2026 09:36:27 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 18 Dec 2026 01:35:34 +0800
Subject: [PATCH v3 2/6] platform/x86: ideapad-laptop: Initialize ACPI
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
Message-Id: <20261218-ideapad-battery-temp-v3-2-b6f5feef30da@rong.moe>
References: <20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe>
In-Reply-To: <20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe>
To: Ike Panhc <ikepanhc@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Sourajyoti Basak <wiz28@protonmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-106ec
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

