Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635080;
	b=gTFKm8lmmnoQfmj8SHpXFMvqnSsWVcqRuOcqGtGoUenyyF+5nanAhg/5bPoRipEHm/sm
	 gBhIJGUwgwq1zIH8QC9l2Rwv7CBLzrGbvetwaF5tfjGeZBFsaL4nT3bOTnl25WZRztaY/
	 u2sQb1Ycmh2fR5d7dJ/y19M+LBszU2fGtHWWqdPsU8v97MXGY1ROTGPpXdNZDRXfYNcEH
	 taehWJ/gJIKB3lXwaPoXPwVWUVNfvJ2uEAlwml0zHyCfndo/pnJw/KqyhKpcLPoz3x2QN
	 lI2MQRzsd/0xGlR33WXD3H2XcKWT8I6oDFtniFIhDJwglI2PW5yFdYFlX2YFBb1o6Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=w3ed+AdHfpVWZ+FM/eIcC91wqXHQ4SK+EeZ16H7F0NA=;
	b=kNCCcYsyzmihGc4OhnIDPcCIEf+H46xdHoeyEF+ODZO271FWuFzAYdwvFFaAmZUnYbSb
	 ujvkwhQyfvbFONWip9PFPYELr9thrI3zMwSIcepZPfD7Zlqn3W7/SxlO27aG/b/8zrmBb
	 VlwvCrwbajHY2xrCmeqTavGI65zb6/gjRaGVpjCsMEYJyR/AH+r8aBPL8haL7cKkzJHii
	 DNemunFWvvPU4tJc5oLj9mJ9NXLUW284pW2OBNqBApPtnxwleotovFoYkFN41bG0jtG4J
	 jRL4t83r+GGq5lCTrRdDviuE2uDbhvAfokXsP42pqFVCNrm+DuF2oiT7hHw9mT6E7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MvKQsDQr;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76A7606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 12:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E76A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MvKQsDQr
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so52071705e9.2
        for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 04:51:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635078; x=1799239878; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w3ed+AdHfpVWZ+FM/eIcC91wqXHQ4SK+EeZ16H7F0NA=;
        b=MvKQsDQrArdQkdfOJub/ttMCsxp1jYEnisq0hjaido0vLPlYlK8y77vRUkNVhRCMMk
         LPhEK5KyZzkCVKeZsBWi66/eGqjeFWLNDrCV/tfInvxQxVNY+6+KR5MabsMFKdu+y2bv
         YDc2CTOrHqrAHjVJf+m7hXJZjn9hC9e87/o/AedULj269Fj2Px/6caZvMF9/JFK9cDFn
         oqZE52Qi/l+vtUKOqGqNLqFouzb9KP/lD3CL4nd/joJDPiwgqsbZaSmA0RtSsgw2afEK
         8cLWyXcVxHLyliSsOAnIVkHprWvTczIeqO5Q93YVcQHLpS94WXS6KNe/aCq5Bsy029Du
         xMAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635078; x=1799239878;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3ed+AdHfpVWZ+FM/eIcC91wqXHQ4SK+EeZ16H7F0NA=;
        b=xpi2iy5Q+2dEWZplYGjk3F3x5Cv9c96IW6KujuSUoey5I71L3hwMvmPYdCVeLx/TRm
         tvB7PHdYfehy507LwrQJ7vQioM+NzbTJxQWyfNQzpoUGS3MmYf+e7cIgGUZvyGfc1VMg
         KZepwqTczTkmf/vcDwDnpxZ5MBrhOPpXILMWVyof54p917+Hz0stQQQU4Wu4AMy8TyrO
         lvT6c+uMaG/kYvOBVN2JRpjjmC5Ut+JKiwtetSmx1P/g2MRF9d2aODx05hsptDLcuBZK
         Kgzu9Rx2FvmI/pyEWDAinN0bGg402XByjTHlCfUJ4vJJ/T+pZYwj6ue+BSdcx0CV0h+g
         Wg8g==
X-Forwarded-Encrypted: i=1; AL+hErGlDCvhhQaCTycdZe3o0luWzOUo4e3Y0lwcF5aBUawoZBaN48Twgemnj0Gw387vw3jUbUpYr+JOF0GG3f0ad1eQWhzl@vger.kernel.org
X-Gm-Message-State: AB4q+uHKYUbjttyQYQEySmArRVMDQW2vZ0qNcEMED1svZ0jJNniJyyZI
	P0R4u/nC5W2GwjhiXXim2d5Sc+s1qV+ViRTENPXPbccVarUJZ71xJ3fEqy+ZWKS+xQc=
X-Gm-Gg: AZFdTZelqdJI5cGROg2b8+KDxlF3D3se/MZPDHYCpmWgAoHMnHTKlz0MOjFFsDI3WbO
	q6xKclBZ7minlxdeMMglqo0pjXQ+R60OUnVB38taCbLKbXGpVljocZfvtz0fTHlXZzTpGLyqdqD
	0tj7dsI+nEBLK6I5TRwX6v3/k0FXfcSuJojItWoWaZXhsEcZuWWym+tjXemdp/fo3VO7M/etZHQ
	i4j+STH3P8DOR9t/TBxbBSHDOl5Jfs5cE7pKCaCkck83CdOFcW2opB7SYzuM7gyjZSrciHF7UXU
	g/lVuVTYyMKRTFzirWVAy7+7FYsrJQcI5iOebgeyHASjYv7UAJeo2oleCabB1sd9GkPv+cjNQYg
	Bef1bhb/sJKh4tWLIAYeIie/JjP4+AG4GHuo6FO7H8k6L08NDBfvXs84EiqG+z1Daihtia4Ni6k
	iaAY4Wua/9Xh/WYYqXOEesjI8rGnlY/JFS7kLnZHfU741PyeoLMKRBN1rQwjiXwtitdfKiugq19
	9cMF6i4zvCZ93cj+/e+jpORH4f1tnudaD703UcOQGR8/z+DDcFvFwaYQYp/yEOQESBd2EhK6HQz
	Q37l1XHBIaSwnGx21MRTdiXadAquDnMuwPj9wtYt
X-Received: by 2002:a05:600c:3ba6:b0:4bd:c0f3:c058 with SMTP id 5b1f17b1804b1-4bdcf8a3aa7mr386383195e9.18.1798635078302;
        Wed, 30 Dec 2026 04:51:18 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm814690545e9.4.2026.12.30.04.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:51:17 -0800 (PST)
Date: Wed, 30 Dec 2026 15:51:14 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Werner Sembach <wse@tuxedocomputers.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Kees Cook <kees+treewide@kernel.org>,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86/tuxedo: fix out of bounds reads in multi update
 report
Message-ID: <azT-Qr8Ji1RAER3J@stanley.mountain>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

There are two problems with the bounds checking:

1) The rep->lamp_count comes from the user and it isn't checked.  It
   can be up to 255, but the ->lamp_id[] and ->update_channels[] arrays
   have LAMP_MULTI_UPDATE_REPORT_LAMP_COUNT_MAX (8) elements.
2) The driver_data->lamp_count is the number of elements in the
   ->kbl_map[] array so the > should be >= to prevent reading one
   element beyond the end of the array.

Fixes: cfd84b3f419b ("platform/x86/tuxedo: Add virtual LampArray for TUXEDO NB04 devices")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/platform/x86/tuxedo/nb04/wmi_ab.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
index 5bb9f992f6e30..56eebf47d0685 100644
--- a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
+++ b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
@@ -615,8 +615,13 @@ static int handle_lamp_multi_update_report(struct hid_device *hdev,
 	int ret;
 
 	// Catch bad reports and fail silently according to "HID Usage Tables v1.7"
+	if (rep->lamp_count > LAMP_MULTI_UPDATE_REPORT_LAMP_COUNT_MAX) {
+		hid_dbg(hdev, "Too many lamps in lamp_multi_update_report. Skipping whole report!\n");
+		return sizeof(*rep);
+	}
+
 	for (unsigned int i = 0; i < rep->lamp_count; ++i) {
-		if (rep->lamp_id[i] > driver_data->lamp_count) {
+		if (rep->lamp_id[i] >= driver_data->lamp_count) {
 			hid_dbg(hdev, "Out of bounds lamp_id in lamp_multi_update_report. Skipping whole report!\n");
 			return sizeof(*rep);
 		}
-- 
2.55.0

