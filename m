Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625975;
	b=iiw2AyX8VQ7cXzdSttqjRstR1MzOkN/uTcSZRF+kUoSa5oHz9PeefzGQ0RRy63GvhKI8
	 LOd7vVl/UTnEkfVcZRTxxsp/QMcEn1gTq2OhutMS/ctPdCQLrHVqtCQhk83yKwRlnNiS3
	 yEXdQpLMICiLjJY7lr9QeuhBitrnfTJ9I5QTg9KO6g7X3W73oM4pCMf0ze4vzh3rr9KSA
	 27+WM/vfWGnSlNGqDPPbjFPS97tfghjl2OXuu6aCTUNuZtFlWmIgGwC58bYWaeoR2MRyd
	 HLE08ewswwtHSPz/KBUwfWRm/X5bNHKHHXVUObgKLI0MB1Q+JiSF3DAw8bkEVFlQkYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MaSPrkigw4pxuiSXW+TkvxlVJX9Z4AWp+5tbXUHIW5E=;
	b=0OqaMGXlxG9uiXotVfd81jL8UqX27yxKoQRVQLdQwzWOgBEJ410HZEkZ36RK3bBQUr6H
	 7ExcVbq4LLq9t7KLc7QxZ31t/gYu6+nSlw1UP4osNUZX9o7s+VCbhaA4jkem3q+0zkWHm
	 WAz5v8LJMPWIAKY54uy9VVcP3APwXCPk8DgOsexo9DcBXE7DHeFliUPmVFyla/RI9FvPS
	 S8qH8nznZCQMx58JyTzrSt5S8syHypOB8AWjxq8pole3QDWITiQs3OEgqmESq960oZoH3
	 rFNySmYkrU1n3XdiMIlsv69gLYqREO/0kD07khHQhfTSPie+6uBopJKKOM1E6G8AdAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psRF4HXu;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19E2606A689
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 10:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F19E2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psRF4HXu
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so12022996eec.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 02:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625974; x=1799230774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MaSPrkigw4pxuiSXW+TkvxlVJX9Z4AWp+5tbXUHIW5E=;
        b=psRF4HXuYIG/XhGOvMiWgKegLmihGbm2zBTqWS4j62Lv6urXbh/26e3yMZB/nk6p26
         yui0SaxPorwvQK3rkvp7lxOBKrlU4l5jlHRFJUWaExkkZUeI0eNLLzxB2AhyU3t0/9Mn
         k1y6JyrH9I39HFFxJAF8BiEogOOG9QEaKg90nfiDKmTgujNFQXDS2UyJST6qJuU6HIrh
         Mlh078GcqsQ6OcFXRB0BPGvytYj74TUWsB5TYbc6swXba7QQfcCr6ER+cQbGQlYcxw1O
         qlieyBjHfGWtRQiui4Zlo6cirnN0rtM8SXMd/S/JX1fu1LCEx+rMiw6oVv9jZHAluToy
         aMOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625974; x=1799230774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MaSPrkigw4pxuiSXW+TkvxlVJX9Z4AWp+5tbXUHIW5E=;
        b=bwVPfwNt/LW8TD7+gRMDhHG2y0dewoh5wftYGQzl0OS5iSEpRwL8dbHrhZann/IoZp
         06Y1yfjHqF4e55Z+y+nXhdVs6JAXukU8nVdVtMBnbguP+BfczrbxuTettqCBWf27sauj
         AgsEApcrTh3/RfMhk7ucUuEDuyXWj2jn9LOuLGyUEovpOCOakIOUH97JB2zVpCEHHRVl
         tPxKwgX55gmhwp98YBMAdS50qZ/qSu8G4LuIcrY8z4ceh2WqDIi405KQTuSctOVksReh
         R1ZImhpAjHhQQZT1tCZ4yhc76NPZcXBW5RpbAMB9CbxCpZPBYDNigOMYDAUC/rBx1xmL
         cBtg==
X-Forwarded-Encrypted: i=1; AL+hErGyy9LiL+h/6m9wgTZsfxQjZDJAsfiyqunnmxBbfmaq2QVQjjcCKGbPaj+zg+vwBRUmn7j/wX2pRBvheag9QNW5WK4U@vger.kernel.org
X-Gm-Message-State: AB4q+uHn1AB6fCU8dawUskMPI7Cdu8pMPDh0La0QhM7B0UkrDQ0gqwza
	NZZOmlM8k3AbfZo5ZzguOaeOE/zPr39599VckV2euTr4JTPEjKB+hgW6
X-Gm-Gg: AZFdTZcYu5VYzq1u5IhQ8Qf/JHiLsyeMPi+WfjEH1MkwXBfCiLuhuOQ0D9SoSmJhrCZ
	cVwUeJIhbcyC+zr6rfu4C4H9jaY97U/zKCoLplV+lbPPMCHcBdE3cRUcenHGJBemstVfCoRctTI
	+ZjjfzN5mK0aS6n1gBaJCuI/o1pQpZ+xrDa1nLW0JXMa4s5LqbflZ6F8k7eCTQc2qspHRkG7U7a
	4n/k52asQGLbpiZivkvgYgA75ihg/H25fwPL4s9uXnldhEqLWL0UGl5+LthNjK2mA9tWt4HC9p/
	U35jLtkuta1kc+7kYjwbF/u0lcCvc+GImU0W8wmqdH/MoVHvpjmTPIZRhgXZXXa+lXRqLFo6f5O
	NWla3nFz11mJ7+ENrh1glUV+PDPsBaDMmLAlR1uqvMsgeblZRX2dvZAaerpzNPUtRYEexmxWI7z
	a08LqNlIMg+4jTlxio3rWX7Ta4r3e/FNRNGbYNRROBIQGd5kd2YCPRPyYXBLIMSNtWL7S0Ntc55
	bPd9qUYOZuibaXmoAa3yj+o8ZkMKRviYTpP4Ow3+O6sum1hviC4rktm4/QOdEF+AH+S5kG0u6O4
	NhS7em8QNJkv3S2SOP5zSr8CA2u1TQsEW1YRllMQSI7fz180kaPp/UAqF1/gelmpod+xRXtCyxX
	TlxhADu+kiF7F9LSlTc7E6ICV04FN2bYFyvV1+EiihII/F9qGbcU=
X-Received: by 2002:a05:7300:80c2:b0:38d:1580:d24c with SMTP id 5a478bee46e88-38d15813734mr33376153eec.21.1798625973904;
        Wed, 30 Dec 2026 02:19:33 -0800 (PST)
Received: from usa.lan ([2407:8700:0:53bd:e4dc:a0df:7a61:4333])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm60526041eec.27.2026.12.30.02.19.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:19:33 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: teackot@gmail.com
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	Alan Almeida <alan241093@gmail.com>
Subject: [PATCH] platform/x86: msi-ec: Add MSI GF63 Thin 9SCXR EC firmware
Date: Wed, 30 Dec 2026 15:49:04 +0530
Message-ID: <20261230101904.54513-1-alan241093@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The MSI GF63 Thin 9SCXR (board MS-16R4) uses EC firmware 16R4EMS2.102,
which the driver does not recognize, so battery charge thresholds are
not available on this laptop.

Add the firmware version to CONF1. Its charge control settings, the only
part of the configuration the driver currently uses, match those the
out-of-tree msi-ec driver uses for this firmware.

Tested on this laptop by building the patched driver for a 7.0 kernel,
with the battery hook function names adapted to that version. The driver
loads, and setting the end threshold to 80 reads back as 70/80.

The missing entry was found, and this patch and changelog were written,
with the help of Claude Code (claude-opus-5-6).

Link: https://github.com/MControlSuite/msi-ec/issues/511
Signed-off-by: Alan Almeida <alan241093@gmail.com>
---
 drivers/platform/x86/msi-ec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/msi-ec.c b/drivers/platform/x86/msi-ec.c
index aad2fbdda..1b2901dd7 100644
--- a/drivers/platform/x86/msi-ec.c
+++ b/drivers/platform/x86/msi-ec.c
@@ -123,6 +123,7 @@ static const char * const ALLOWED_FW_1[] __initconst = {
 	"17F2EMS1.106",
 	"17F2EMS1.107",
 	"16U8EMS2.100", // MSI GL65 Leopard 9SCXK
+	"16R4EMS2.102", // MSI GF63 Thin 9SCXR
 	NULL
 };
 
-- 
2.43.0

