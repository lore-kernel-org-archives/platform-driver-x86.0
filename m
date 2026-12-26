Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798322925;
	b=0s6TmP5mDb1jK+7fhxTTM6UrLxXXOeLD/4hokrBTUl0hjIXTHmysClIWPKGs39ziEWk0
	 ucfGe9AnCi+Q1q2eUWIX3MRUPGIuNkwMyAeG/ZNRo064f05HcY/dY+F+lNLV6xIldzUXA
	 LdUehIUw1ffTmOlGLFRUTXiUlZI+d6oJvzfw9ruIX0z4P6p7+Ca9fEYFwmo6oZQXhNUR5
	 bwNiq4zCYz+hLDZ/KNmtXHfZbZThajwKrmGG2o/il9sdu98T5nNIIaCfhYXBC9hdMWRXc
	 opSHJvFhFB44bXzTv6LvaKZ7zLfn9cWUbE5Oe6EVwHFN+EYPT+cZy+o497WwJRTp51w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=+pdQXMA6KlNqJ06/lWeH0xC2Ib1yp7Ngcce6ytERwAc=;
	b=rOMEs3XFEEXjT4JsaniGUy+Tjt63eIbgAq/u+HXypQitGczZpCHlKHYq8Coi2ZAmGYqv
	 o0Pxnoik0UIvb4Nm75HlkONvK2+IpR+LOVReXgvhiVA3Vyqag8+RTEzIo9yuNiuBY2MGr
	 2fI0OrAp64TnV8A6sNlJgB4xvPdDc3XDpPuhk/yxOOSln+bq2Jqv1rzRjlqBUkKkF17jU
	 0OEhBkDP3ksaJH8nA2/wayejJIXEMqJNw0Xsm2IFaPnQ/YQXVxwvYy9e30KYCm3eQseGM
	 Zw7Rgie/I30Uo3CodwMjDgNVK/NtsBDn/NyVGH3tds7P53Y307byCFFzEvLCg1m+Ksg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DeABc7yf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8753606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 22:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8753606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DeABc7yf
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-681f81f3580so3158017d50.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 14:08:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798322924; cv=none;
        d=google.com; s=arc-20260327;
        b=WbxDtTtdKtzdPGzOzI+oXvkhsTO9s3ktVsDhcIYF1eSC+mU2JVaDltfZSp1ZmxaRFb
         gr+JOAoyJvNIRILgQN1NCK55mSL7YaWuperDz8t03cvX46961qiCYTU38Ot2iAEQ4qcC
         lc56Syy/IZHs1pWEVEMd0e5HzqGfzaPB02Vf/zMDeYS3vfP+O+kLeSOjcUJEoSOH13mC
         46N/NHHji93GlT/gK49hRgGjN4F2ZoStCV1u8yALKgwMFiB7TlBihkrSW7AUoNYroCav
         4O5hHha1ufRgayM2uTQxGQoXoJXoD1VIvHP+GZoeS4P/STRRXfprEnN8E+FLf29bf0OL
         L0BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+pdQXMA6KlNqJ06/lWeH0xC2Ib1yp7Ngcce6ytERwAc=;
        fh=a8qU9/7HjghexHB8bwhtXBl/mhH3tlZ6rUFImyaFJcw=;
        b=Mk1ESc8ptTPxJFuQzT3fwsMwGJObLsI04v/fCpIn510D8bPjN4U3DrfLZCzY6NgmgU
         /E5RsD+2wW/oXOZFVxU5imvBq9TvtMm2ImcWAm1QYOp3Gl1MHAXh13KBjoV5ltvXpPDx
         Iu5DB3AEm0M0kDpTz1JNjsmxlOUeT+SaPzak/Wnfgnurt1vdf3XGFRA8Bh4FYGCLfmLp
         nk+kbJLPXm++QDp6Ks4Q+jt6Wj6QkWBhJpLnu1l//EavyxElK0wmKjdelD2MN7eTf+xq
         XUF5dAWowaA2RIk/aTsnlMK6/jrY2z9gWdetgniGyBZPd9m6xTSoaWXlyVTvLvFi3puh
         V+7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322924; x=1798927724; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+pdQXMA6KlNqJ06/lWeH0xC2Ib1yp7Ngcce6ytERwAc=;
        b=DeABc7yf2ZjdsHxcF9J3HBYxJvW80gYrayUTe1DBQ6xO1i6BdlF58+sfCO8LO2YN6Q
         yatYWGokNKiWlHw+Fa9f8R/4PkHBc1BoaYZW51SqNHnGghj5j0tSLaTvafFYSF6TnX2S
         0bb888z+EY2dV1IFUtZZLbRWC6vIbMZKKlcULVHNogO+0ksSh342SY1eSWQ5S8H00HpP
         CfjCFlCzdii5GYp8Q678PjFhBYWdSHAXFZzXuLrMuZ6zhWcqmlOtoDloTlpBV7yfFaol
         9k7QV6s6hV4qqDcIckXEvOkB6j20KaH1R8+qpD8HZItPXA/X0DzBTZi3VQgvq/868vHV
         n35A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322924; x=1798927724;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+pdQXMA6KlNqJ06/lWeH0xC2Ib1yp7Ngcce6ytERwAc=;
        b=mfDiPB4xfv9lq8ta0zqFpMiAheMNg5yHedm+so78ZJLX2EHm6xkgPuGMICt+0HpO1+
         Ls9zhmq4xnO8j9ChjCJQrwJgEfGycKGinM6Pj1agKRrQHZ6F6WSO5S8uEDJDoQFCZcFp
         0Ly2S12G9c2/6nGdQA7dqQf7hyzSuLaHuYako4aY8EnMqdngiBk44OlRbBjFGDk1dFSx
         FmGUEV73RuXPF5ukrPqPPPV+3MMGk9P9/hYRrERroNxJ40o0y0Z9yaAoiRzlKIHxYX3X
         3yHFScj6+mV3PGbGvdgQS92KRzYX7m1KiXfP4VMVD38MH5qan0ps9TMUqrZKB0kM7X9U
         JOQA==
X-Forwarded-Encrypted: i=1; AL+hErFe5q7cdJgKd6bwwJm4BHCt+IjiJJxqq01B8Bsp4ITFX/9YaqKj8htYsLZjdhdaVnJg3/8PIbFDUgOdNZoOEm+IQih3@vger.kernel.org
X-Gm-Message-State: AB4q+uEgUylHbhMQGWSj0Ap8gHl1snIpp3l+gkMArBQB/ptHw1UkgRIn
	vDLLFLSiBBN5ahI5ckGK8+HYqTlNVP42TaSjjfuEin8ZM8jKM8bsR7gZNWvdUau+iRn066JyMth
	yvLRKuHxbiBLhPkfrjfWLC+jV3asb+I9Lv578FDUWWA==
X-Gm-Gg: AZFdTZdFiPbE6Nyh/lynOfeJhcfdShyBA6EZrK8v0qXSgz0us+ibSzRWVoU0GfVbbBn
	5bSPrbZMflhC7RDdIsXEASG7d8wmEAxnj1VwR6aMKuHkHGMSNzXRW7FAaZjDuDmTmt+srERjXUj
	NoL66ZShMl//x0EagpC0YXUszm8EGPRvv1L7lNw39jMIJ6uQNm9o+aijtPfcJzZ/ilG5E/Bruos
	R10Qe9h0DtuuXAK/4nl7uh9X5y0hCJKpehFCRWGlG05cNzRgYDXnmLUJfBImrajElCVIBIx116M
	wZZXAfZ4OtRbQeB285TbaYpmAuF307gHwP69Hn/v9eSobY8PQcLmyJff/0rxMn5/YgxGmWAVqMA
	XZ2YSDJAeoCo+DPeZrwvaPSb9sHKYi69lnofTMFCivHXFDilLUBnA562z5kPkv+Me/X5hwFW/ID
	gPKTTzIWv7jGNTwsY=
X-Received: by 2002:a05:690e:4145:b0:682:230b:de43 with SMTP id
 956f58d0204a3-682230be5d9mr3436557d50.74.1798322923696; Sat, 26 Dec 2026
 14:08:43 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Pranay Pawar <pranaypawarofficial@gmail.com>
Date: Sun, 27 Dec 2026 03:38:26 +0530
X-Gm-Features: Aa3M54o6JgXKemWdMBD4_BLpofY1uFYtm-j0K6K-t8saRgYZXfBkSdDp5OAtZiE
Message-ID: <CACy5qBZiR8DptHM+c2M+0nB8o+wRXZwNEJ2nKPv5SQ+4haRB8A@mail.gmail.com>
Subject: acer-wmi: Nitro AN515-58 fan control unresponsive after S4 resume
 until fan1_input is read
To: Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000000f26e6066390af96"

--0000000000000f26e6066390af96
Content-Type: text/plain; charset="UTF-8"

Hi Armin,

I ran into an acer-wmi issue on an Acer Nitro AN515-58 (BIOS V2.21,
Arch Linux, kernel 7.3.11-arch1-2) after resuming from S4 hibernation
(I haven't tested S3 yet).

Right after wake:
- Writing 0 (Turbo) to
/sys/devices/platform/acer-wmi/hwmon/hwmon4/pwm{1,2}_enable succeeds
(rc=0) with no kernel errors, but the fans do not spin up max.
- Reading pwm1_enable returns 0, yet writing 0 again still has no effect.
- After reading fan1_input once (2777 RPM), writing 0 immediately
spins the fans up (8000 / 7500 RPM).
- The keyboard backlight also wakes up as red (default) instead of the
yellow set in Windows NitroSense, and went back to yellow during the
test (after reading fan1_input).

I used an AI assistant to help debug this and draft the attached patch
(uncompiled and untested), which calls WMID_gaming_get_sys_info() for
ACER_WMID_SENSOR_CPU_FAN_SPEED in acer_resume(). Could you let me know
if that's the right approach or if I should test anything else?

Thanks,
Pranay Pawar (Bugburnr)

--0000000000000f26e6066390af96
Content-Type: text/x-patch; charset="US-ASCII"; name="acer-wmi-wake-ec-on-resume.patch"
Content-Disposition: attachment; filename="acer-wmi-wake-ec-on-resume.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_my4z0ce40>
X-Attachment-Id: f_my4z0ce40

LS0tIGEvZHJpdmVycy9wbGF0Zm9ybS94ODYvYWNlci13bWkuYworKysgYi9kcml2ZXJzL3BsYXRm
b3JtL3g4Ni9hY2VyLXdtaS5jCkBAIC0yOTExLDYgKzI5MTEsMjUgQEAKIAlpZiAoYWNlcl93bWlf
YWNjZWxfZGV2KQogCQlhY2VyX2dzZW5zb3JfaW5pdCgpOwogCisJLyoKKwkgKiBPbiBzb21lIE5p
dHJvIG1vZGVscyAoZS5nLiBBTjUxNS01OCksIGFmdGVyIFM0IGhpYmVybmF0aW9uIHRoZSBFQwor
CSAqIGdhbWluZyBzdWJzeXN0ZW0gc3RheXMgZG9ybWFudCB1bnRpbCBhIHNlbnNvciByZWFkaW5n
IHF1ZXJ5IHJ1bnM6CisJICogZmFuIGJlaGF2aW9yIHdyaXRlcyBzdWNjZWVkIHdpdGhvdXQgZWZm
ZWN0IGFuZCBrZXlib2FyZCBSR0Igc3RheXMgYXQKKwkgKiBpdHMgZGVmYXVsdCBjb2xvciB1bnRp
bCBXTUlEX2dhbWluZ19nZXRfc3lzX2luZm8oKSBpcyBjYWxsZWQuCisJICovCisJaWYgKGhhc19j
YXAoQUNFUl9DQVBfSFdNT04pICYmCisJICAgIChzdXBwb3J0ZWRfc2Vuc29ycyAmIEJJVChBQ0VS
X1dNSURfU0VOU09SX0NQVV9GQU5fU1BFRUQgLSAxKSkpIHsKKwkJdTY0IGNvbW1hbmQgPSBBQ0VS
X1dNSURfQ01EX0dFVF9QUkVEQVRPUl9WNF9TRU5TT1JfUkVBRElORyB8CisJCQkgICAgICBGSUVM
RF9QUkVQKEFDRVJfUFJFREFUT1JfVjRfU0VOU09SX0lOREVYX0JJVF9NQVNLLAorCQkJCQkgQUNF
Ul9XTUlEX1NFTlNPUl9DUFVfRkFOX1NQRUVEKTsKKwkJdTY0IHJlc3VsdDsKKwkJaW50IHJldDsK
KworCQlyZXQgPSBXTUlEX2dhbWluZ19nZXRfc3lzX2luZm8oY29tbWFuZCwgJnJlc3VsdCk7CisJ
CWlmIChyZXQgPCAwKQorCQkJZGV2X3dhcm4oZGV2LCAiRmFpbGVkIHRvIHJlZnJlc2ggQ1BVIGZh
biBzZW5zb3Igb24gcmVzdW1lOiAlZFxuIiwgcmV0KTsKKwl9CisKIAlyZXR1cm4gMDsKIH0KICNl
bHNlCg==
--0000000000000f26e6066390af96--
