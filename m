Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167919;
	b=02xAwNc4ROKeBLlyUC5ZXj5KBx0uqGuAbxkqfsy/0B7ueOfjD/ou0zxheJMx+gLANlnj
	 NsFxLM94Zeo2copcI2hD12EpraDqnTUKcmAdlmjQDSe7OObZ6XNZTTWPIf2+1cI8LAT/U
	 6KOwcc74bApNspCVHXtarfsgMD+2QLtpmQpZNFKHwCTYuOA+13bjWA135fbf7MtzOJelA
	 tH/Fkd8bI3i1Tf84owl9oN19tdcauWCroW+T78yVI00ppY19TUa31jqGH3fId+CcmVScQ
	 NFyHCN+6+PYp1RzIt3TTOeG17XY0PfBoS7iJh8Bf3bSZcaFmNSQdI1mdL16JAf2cvEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=KcDfA4DVNVIlSyyAfo12DDb9nZvNrgsqFpF/JN6UbRE=;
	b=NuRUcxqGCzna9NXobM9RPqyh2ALU3eqE//fYK3AluxpKFlNXbRG5lmRlkh00uLWGNxSu
	 Oi99VTFhMx9pJ9X5fFt5zxzzi7CGKHWP5jv/5MAc1Y1UWrIDnMFVz64hii6tAlqLO5UQL
	 0bxgvSiSUDagt2sR4hg91CVoFUGXr0EehFw4tp1q6h0YcfI9liikI9ugj51E2zuBFfIyz
	 NoquEv/PryTbeeHIAKY+51K9ZsbmSasdUutnX3BShGTmtuZbQ6rWUUlTljbFrqcheMzTQ
	 TXcYIFu+3/jP04Ker9nc4jx21a/p3+4hnsILrVDFGnlQ3dP4N3cDOJt1BdTrE/UaaIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSD2Tiru;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD80606A322
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 23:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD80606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSD2Tiru
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso118444285e9.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 15:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796167917; x=1796772717; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KcDfA4DVNVIlSyyAfo12DDb9nZvNrgsqFpF/JN6UbRE=;
        b=HSD2TiruI3ArKI5N2Y0JnGdUF570Gj3JSEp2dM18iHxFFcbs42ZheZ82sIDbaQo+QV
         D5HiKL/gOtJWqKVq2rAvu9EiucAfrLNFGn6yDxUbmNPggOYxVwqGN3VhmgwzuF4/7Z8h
         qfwNQyCo7PwMCakiWR4z3IbSdMU2ozJPZheGo0XyD8cNjB0sR2RYVtqj2F6Fq0mXHyxM
         rGEQA66yMNHghEYJ93Uy6cvsAYeU0dbhrEwxbtZe/myozTxjmH8f9/3RSNQ/h7jOGXSw
         //LHOgjoo/XqxCNtBXE7k9TVUrqXw2lttCfwlwlqweV2XIibxpahuaXQpCfXC9K1lB0I
         yh3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167917; x=1796772717;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcDfA4DVNVIlSyyAfo12DDb9nZvNrgsqFpF/JN6UbRE=;
        b=gWqFY2+2Qr6Zdp9WzB/iymyRyYpNWCka3mIKofvjY4IKQgA7nNbuOWvnlwA/zc3OaR
         NZcK/5DkXEDhuQZwYH8W2rKaTITgAPbgwIuJ4j303kjCKfEidilvxsVwyqaBcr412fAX
         BngRdEb6ryY8rniDztuuehVTr+coT6ITJ9W/pYYE7ZU18uhxCuf7WyahersMFOLaCQWK
         ERsOWsJ6CeQIZBhcDDx1q1NfUP4jluEApE7E+/0k43y9hqdmGiZ2EC3u+TxVaIaaWsN0
         LB+KGYO4xq5zJahQxdWHIDrJ9eaSFozmdIIkV/d2YLgbFKQevQfWPg/weqFcVH1PV/f+
         +zqQ==
X-Gm-Message-State: APuU4Z+auN+ec3ueZHNeH9lPEte9/PAk5+Zs6lK1cnpOE/FeVsCxwn8T
	RgPr8gjSG6/AyNRClkntCyPOWDH6d6WOwfQUGijxYf1T7XPv/hNs6NcRHE7ZZGQ7
X-Gm-Gg: AZFdTZdv3mN1inA5Dcr5gtZI00ltrOOLTyRl4IDzuhrCPnEr5DTCFkSFo/tfWVCkzL0
	o7Ga0xw6L5xKNIu/2mqNR/ISDsci6AVZSQCXwggzLGYkir0/Re6TnbU6z5SETm084EgfcAXgjaD
	3JqIYSp81LeHPTYol/v162JOyBL6yQ770c7Zjsrjfxal1F13n4V2EkIZ72VVxlqrfBBXsDJ7z5T
	J3o89PwnxQxzodLQ+eFSo20RmlHNtMTYvW+herAhqXA1yFLnr/1DpldgGVSR2U/aqnaEO1bYpQc
	H1vnxqVK9E+wsqyV49mwvddlXKo+KQrIzHkthGGRJZsRXVdZxPIjIfbiCLeyFIxP6dxEoP9u/LJ
	nfrVR96q4HgNxUvu+SF5+wcHBf319RLmqA3wKyxvJ8UE7okBCibtF6VdTuj3lEz8cKQFMxS9B7E
	RVvElj1Lj5vITJFWxNnyaUOxPqRL2XJopAzvj39YF0aagquLQi4+8ClTT/UDjadbEnTco5PCx1K
	z8H9MGoSjbRkcHOJGeCg4WhFFeWVZoC8SIlytXw9eV0yh8a9lsc93V249g7WveaZP3WVwdpbmHb
	VKHkomRGt9S0XBj88h2sngahapk=
X-Received: by 2002:a05:600c:e558:10b0:4bb:c9f8:aeb with SMTP id 5b1f17b1804b1-4bbc9f80cb1mr83114025e9.1.1796167917084;
        Tue, 01 Dec 2026 15:31:57 -0800 (PST)
Received: from [127.0.1.1] ([85.105.252.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680483sm73983323f8f.28.2026.12.01.15.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:31:55 -0800 (PST)
From: Bartu Alev <bartualev@gmail.com>
Date: Wed, 02 Dec 2026 02:31:42 +0300
Subject: [PATCH 1/3] platform/asus: asus-wmi: Fix NULL deref and integer
 handling in asus_wmi_evaluate_method_buf()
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
Message-Id: <20261202-asus-wmi-eval-buf-v1-1-640c12d437dc@gmail.com>
References: <20261202-asus-wmi-eval-buf-v1-0-640c12d437dc@gmail.com>
In-Reply-To: <20261202-asus-wmi-eval-buf-v1-0-640c12d437dc@gmail.com>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Bartu Alev <bartualev@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2

acpi_evaluate_object() reports AE_OK and leaves output.pointer NULL when
the evaluated WMI method returns no object at all, but
asus_wmi_evaluate_method_buf() dereferenced the pointer in
switch (obj->type) unconditionally, causing an oops during probe via
asus_wmi_custom_fan_curve_init() -> fan_curve_check_present() and on
writes to pwmN_enable via fan_curve_enable_store().

The ACPI_TYPE_INTEGER case also stored the firmware's u32 reply in the
signed int err. A value with bit 31 set therefore aliased a negative
errno (0xffffffff became -EPERM) and any other value leaked out as a
positive number: a DSTS reply carrying only ASUS_WMI_DSTS_UNKNOWN_BIT
(0x2), seen on ASUS hardware for unsupported device IDs, was returned as
+2 through fan_curve_enable_store() on writes of 2 and 3 to pwmN_enable,
which sysfs treats as a successful write. fan_curve_check_present()
swallows the error at probe, so only the NULL dereference is fatal
there.

Treat a missing object as -ENODATA, decode integer replies via u32 and
map ASUS_WMI_UNSUPPORTED_METHOD and 0xffffffff to -ENODEV, matching
asus_wmi_get_devstate(), and any other integer to -ENODATA. A survey of
102 ASUS DSDTs and the SMM path of a recent model found unsupported
methods answering 0xfffffffe or 0 rather than no object or 0xffffffff,
so both defects are latent rather than observed in the field.

Fixes: 0f0ac158d28ff ("platform/x86: asus-wmi: Add support for custom fan curves")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/228df241-da5e-49cb-b29f-6b9158557f55@gmail.com/
Signed-off-by: Bartu Alev <bartualev@gmail.com>
---
 drivers/platform/asus/asus-wmi.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 552080ff5be25..4f74fdfd7a0c2 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -478,6 +478,7 @@ static int asus_wmi_evaluate_method_buf(u32 method_id,
 	struct acpi_buffer output = { ACPI_ALLOCATE_BUFFER, NULL };
 	acpi_status status;
 	union acpi_object *obj;
+	u32 retval;
 	int err = 0;
 
 	status = asus_wmi_evaluate_method_locked(method_id, &input, &output);
@@ -492,6 +493,15 @@ static int asus_wmi_evaluate_method_buf(u32 method_id,
 
 	obj = (union acpi_object *)output.pointer;
 
+	/*
+	 * acpi_evaluate_object() reports AE_OK with a NULL buffer when the
+	 * method returned no object at all.
+	 */
+	if (!obj) {
+		err = -ENODATA;
+		goto out_free;
+	}
+
 	switch (obj->type) {
 	case ACPI_TYPE_BUFFER:
 		if (obj->buffer.length > size) {
@@ -506,15 +516,16 @@ static int asus_wmi_evaluate_method_buf(u32 method_id,
 		memcpy(ret_buffer, obj->buffer.pointer, obj->buffer.length);
 		break;
 	case ACPI_TYPE_INTEGER:
-		err = (u32)obj->integer.value;
-
-		if (err == ASUS_WMI_UNSUPPORTED_METHOD)
-			err = -ENODEV;
+		retval = (u32)obj->integer.value;
 		/*
-		 * At least one method returns a 0 with no buffer if no arg
-		 * is provided, such as ASUS_WMI_DEVID_CPU_FAN_CURVE
+		 * ASUS_WMI_UNSUPPORTED_METHOD (0xfffffffe) and 0xffffffff
+		 * mean the device or method is not implemented. Any other
+		 * integer, such as the 0 some methods return when called
+		 * without an argument, is not usable data either.
 		 */
-		if (err == 0)
+		if (retval == ASUS_WMI_UNSUPPORTED_METHOD || retval == ~0U)
+			err = -ENODEV;
+		else
 			err = -ENODATA;
 		break;
 	default:
@@ -522,6 +533,7 @@ static int asus_wmi_evaluate_method_buf(u32 method_id,
 		break;
 	}
 
+out_free:
 	kfree(obj);
 
 	if (err) {

-- 
2.56.1

