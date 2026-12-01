Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167912;
	b=TereA8C55MjuW63cD59htgQkifea8gRKjH8rEZu70WwWnHeqpulbvAyPC8XqyXku1VN3
	 6MIZh/wyzR1mbiDz4gNAggp/IJZbFl8Oeib4Gn9P2Fkz3mqfk+XYJ9QuDlYiVMD87Jsrs
	 Nq04bW5jBid2glz9Of3RkwKWuYPH9hspvfXOhHzY8oe0mKV8McJ7fOGzkuvZ26DnzmIwA
	 aeCjHnRC/Tx8vCyiMxAwRTWVlDZWaKD4kSJRHt8em5rMi8mKMK/gKPwM7Y12CnMwTYnEX
	 ehSG/xVE653dVVrmATzj1GqQSwetmf3R4kK5E8pOFKmatVTQhqBXcQUM0BogtUEVsPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0UNocoDATYpBH01i05aPSIACY5FSekPrxbbnptHEjn4=;
	b=PlU3W5LXU2fSjr/TFebJmJyltOCmb89uBWJQVCO6qIcX29yYUzhz8X7GgpL877xsqJqp
	 VQJlhfRnWBX3S3XWOD+CgDtJBITPqrN1cnE0Czf1QD/7PJxar8gkQAoon1oSHFk13U771
	 i0Eg7r7b+fApzin4oVh1VMNLGuh1GI+zTF6imdkdHnRs0+fhPxUAWcyBy7ZryIk38OdRf
	 32XEhJ3gUBrvNxpJvY0xDNXAA6OkMTtSLk6nhe3Noeb1p8uo89Gd7Cv415WCma6Bxj2x3
	 czRLEsKpnbK9QNb1+/jJ8ktVZYvcTcldovHSDCXFLhe+/NwiBRPojdS1e/ZpMsOnqcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpyKfSKB;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B174606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 23:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B174606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpyKfSKB
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so7883387f8f.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 15:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796167911; x=1796772711; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0UNocoDATYpBH01i05aPSIACY5FSekPrxbbnptHEjn4=;
        b=BpyKfSKBuDGIn4HGyll1tnyH7R9uSrPAU6xn8cNO829VlMPV7/wfL2b3o9kV1LsQvi
         850nC9DyExbWHdvdBOXakF4i5RKSMpCI/w+iuWMFtywwwbiuWWWpDd8oPOXx5p586quh
         3quBr4Bh6I3EZirXNVay97YDR7uqTLcliisyr5Xi+c4wE5VVz3Av9ii4LDrLg8LEkIBx
         eaJQl5AsYY6b1h0h5AzPyTuxHcGBNPwcNa0PtZG4koXgDUCRohbw26BR51548X+lKa4K
         /VmTdCBUdWw49wKqR6e+uQ1LDasWkRbepHS7RdTg+4ruv1yxVw4ad6yQlptebJv+ij9C
         +d/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167911; x=1796772711;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0UNocoDATYpBH01i05aPSIACY5FSekPrxbbnptHEjn4=;
        b=qs5XVNkvBGge1xJsV9rM6hNeMAqEkn4W1998MnvVQM7BvE8cbOgrzPYTCAyzhWLeTi
         RRYZeV227mM2UMhHy89Y735FoFXI4yeaU+g+8o8v0JXf1k5q8hcv87ylbjDmeJmAlg86
         uIczL6FVZH+FiUFc3els+YQWmOidoC7bunwH/VuZBzGknwK5hpgZyJRtMb+KJS0fGHov
         e/TdZjeRJi/G+fkfDD43+HRKUAtdSm5WcFfRGwYwJ5RJwnm+hN4H6R9FksmzwgFuyEiI
         bpwOF4UpuU0EQmimlwTacHy2gPEWC500L7X+yrf5lhOfI5Og1XVAR2WoDk9bw+29XgqM
         Wi9A==
X-Gm-Message-State: APuU4Z8p+0AJJogdJFtiWH3u1DhaiZQ50h5aZGzpscM1Kdx3b3ZvcP3r
	MtbarBC1gK4dWIvx5ZcV/S0cBi7B17oTGXKAJ0Q85zrvyt+iN0PO3Y/C
X-Gm-Gg: AZFdTZc9TqJVXQWleMUDGIOINu6t521lzXW0vkdYHaDNrOqdaBVEy5ElSFd7SgkmRYT
	JgCQ5HoPe9v/KhF87JsKhRSM0dUHVBZGV+Xqv05o+Zfk1262TUo5CvJCAoAeeL9G3fhLQdUHYMJ
	FEqHeZlWElJnJZ2gzbted0/CPWPw4sLaxqmJepLWsCNvdnmQVDsxn+yhpkGpWcFi58OOs2vzky6
	iC4BAeE4A3dWTB9RUCIAyhFWuqbdjPOKMH+IGg1I2I7QZPznDWTw3OL/A7BdNbxq45O1fXCu9h6
	J/vnVz2KApf/M5/OQ6ZxnMIJwKF7bKHk0N3HrTL5lbEXoSnx5fXY/v4KmwdqamJ6T3TXG0CX+W3
	4P4V0lzu6PSFnWO5VJdKFz9x3o671HWrKVoZhGHvaXZ+p4DyPOkUTOlZKp2hZueEGFmxRjbRxub
	yq+iigUKZsxhTn4h0vEkmEbGaPG215/JgZp24ZGfizEOWxPl5HollWY5Snn4q1x3zgSI+f6HgRV
	7Vg3qfIuZyeERVMPevrcr44AHfCWwhUrylq2xqSfsCcQVr+jcDXv4tdpadq0oSAsYWwEGGlW61H
	KtPnEkcbcYJ35DdzAN5Pr5mOrY0=
X-Received: by 2002:a05:6000:4283:b0:492:ea10:b073 with SMTP id ffacd0b85a97d-4abaf74016emr76984213f8f.18.1796167910556;
        Tue, 01 Dec 2026 15:31:50 -0800 (PST)
Received: from [127.0.1.1] ([85.105.252.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680483sm73983323f8f.28.2026.12.01.15.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:31:49 -0800 (PST)
From: Bartu Alev <bartualev@gmail.com>
Subject: [PATCH 0/3] platform/asus: asus-wmi: harden
 asus_wmi_evaluate_method_buf()
Date: Wed, 02 Dec 2026 02:31:41 +0300
Message-Id: <20261202-asus-wmi-eval-buf-v1-0-640c12d437dc@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbWFxarFuem6mbWpaYo5tUmqabYmmemmRpaJRslmKkBNRXUJSallk
 BNjM6FsIvLk3KSk0uARmkVFsLAJHQMrV1AAAA
X-Change-ID: 20261202-asus-wmi-eval-buf-d97eb912c6d2
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Bartu Alev <bartualev@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2

During review of the TUF keyboard RGB readback series [1] (and earlier
noted in the fan floor series [2]), two defects and follow-up cleanup
opportunities were identified in asus_wmi_evaluate_method_buf():

1. It dereferences output.pointer in switch (obj->type) without checking
   for NULL, even though acpi_evaluate_object() returns AE_OK with
   output.pointer == NULL when a method returns no object.
2. In the ACPI_TYPE_INTEGER case, it assigns the u32 firmware value
   directly to signed int err. Values with bit 31 set alias negative
   errnos (e.g., 0xffffffff becomes -EPERM), while positive integers
   (such as ASUS_WMI_DSTS_UNKNOWN_BIT, 0x2, seen on ASUS hardware)
   can propagate to sysfs/kernfs via fan_curve_enable_store() as a
   positive byte count instead of an error.

This series separates those fixes from the TUF RGB readback feature and
splits the changes into three logical patches:

1. Fix the NULL dereference and integer decoding in plain C, using
   manual kfree() and top-of-block declarations without touching the
   asus_wmi_evaluate_method_locked() call site. Keeping this patch
   free of cleanup.h (__free) dependencies allows it to apply cleanly
   to active -stable trees down to 6.1 LTS.
2. Convert the helper to __free(kfree) and take ownership of
   output.pointer immediately after asus_wmi_evaluate_method_locked().
   This removes the out_free goto and also frees return_buffer->pointer
   if ACPICA fails in acpi_ut_copy_iobject_to_eobject() after
   acpi_ut_initialize_buffer() has already allocated it.
3. Add kernel-doc for asus_wmi_evaluate_method_buf(), documenting its
   parameters, partial-copy behavior when replies are shorter than
   @size, and all error returns as a ReST list.

[1] https://lore.kernel.org/all/20261029-asus-tuf-rgb-v4-v4-0-0d3b877d2c30@gmail.com/
[2] https://lore.kernel.org/all/20261101-asus-fan-floors-v4-v1-0-b8d1c31a99a9@gmail.com/

Signed-off-by: Bartu Alev <bartualev@gmail.com>
---
Bartu Alev (3):
      platform/asus: asus-wmi: Fix NULL deref and integer handling in asus_wmi_evaluate_method_buf()
      platform/asus: asus-wmi: Use __free(kfree) in asus_wmi_evaluate_method_buf()
      platform/asus: asus-wmi: Document asus_wmi_evaluate_method_buf()

 drivers/platform/asus/asus-wmi.c | 63 +++++++++++++++++++++++++++++++---------
 1 file changed, 49 insertions(+), 14 deletions(-)
---
base-commit: f09fec5a32d43dd3f9e32d531d05422a9f6191d0
change-id: 20261202-asus-wmi-eval-buf-d97eb912c6d2

Best regards,
--  
Bartu Alev <bartualev@gmail.com>

