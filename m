Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796363316;
	b=r+w99/TZqsunsJH3cwubKoEgXRu368Lzl9+uuvyHqw/eem7XDIFNSW1xcCsDu6ice+GY
	 XMfGozeZ6CnQUo8HMiwFOXEwu6VCMg6XRe97LLR69b3TyfzZrNxraTtEdzBGfF3yPzsAO
	 iV18kpatE/R4W5KdTuvv1nq6jlkj+qi5c3RrzfnOM4AiFDdHz9o+z3j4rywuKijTHOAHk
	 gCuUjkCbcqu92Y9qs6XxX5PKsBgWwnUuh/bixuQB/8DvFh0MA2Y3AFqxgXhQ24Oq5jDPf
	 wauPOCQj5oPpZcVyN/jBFMHgU00Mw+N0r8y5Qx9kbVg0CSmqReRn1QILdlXTK7GBrMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1BGW03oqob/7QFfDonTg0PG/ket7RaD0TH/L/ncvF4M=;
	b=GASs/sHvZCwig6OVyR0spDWwyktx18oTXCFyvAwB6YvAPeWWPT8AJozG/Fce71au3l2K
	 yM+nGg6L/YjGIR7/h22FB2lUqhIJf1f2iP1DXjMt9CAPbESmdXD1v1BvnmZlq17IBq9Nj
	 /mCmEi86Bv9zMtmVXowkUTSBODMOD7CYxZsUSg7g/aHWE0XFVuHFw6EB+pMYlHfh1F3qa
	 r3fKHsf1WC7zLWOqo29sAnVMBQK12/aEXeutMF4QS/3P+XiIwrMNRshaNs/804Iwu5uBr
	 yTf5HqCMrHU5FPoubgjPqs73Hf1Tnolc+kjQ5jWgfSCAsk36804wPo1+IcgOhw8fPaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWj0OQNW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8E6606A322
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 05:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E8E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWj0OQNW
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3aff917a861so5176001fa.2
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 21:48:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796363314; cv=none;
        d=google.com; s=arc-20260327;
        b=f0I+j5v4AZ63pWtxiwwELEhPQcBMoDJCFhzvLYw7hL/2MOMsYh6zEtQuDJ6QlPzRrz
         ybDwUKPPcSOKEW6s82Ty4ohQOYVLVS88JVlpQbre4RmYcg3ejuRu6hFik8smjTE5lO5x
         Q/I/dT1VPaTG2x2iOZx3kXfoERfhfuNFs1plvur5kP5L14OaEZRJ/MgF94CcObU4CeR8
         FpGKfd5YWpz4MEPyy5GuTbxqF5GGdsiaeZTjt1cS7/r6F66P+Twl+jnJEQCd7dolON6v
         +dScfTRXGl0Enx8V20GvN2Dhk0qks6vn7RRaY7BUwBkcD7qujsRBrsJDqvjOBS9es+Do
         Y9iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1BGW03oqob/7QFfDonTg0PG/ket7RaD0TH/L/ncvF4M=;
        fh=3i9wXgncBfjhJcC/LadEtX3oL3O+1OzgdoBx+2Jsc0U=;
        b=eTnhCRn2Elr89dlOcEw62QDgcQ2Voan2dQU7cnpCN27NFWpFtZcOexdFmsXNGI6+Ci
         eGHTaM1wNl9YZMJHDzpQI2maggGuw/KMqyN5cPSQiNMsTpNpMxf8um+u9/P+yQ+bt2Ns
         QN5f+2HLMfK/82jmRAKSbNCZuTxTkXeAoy6Jr3C3j3vTGKSP2rA3bKcv/qKRvEmOxOtw
         /efqH33m9RCt2ycZHS9zXEYzcgusu5NsTbUuPyoD6uRDv0dlFmbfYpGSfhru2HkZUbOR
         uC6RgikJoNhY3c6sE/xlSZZdHF/jDlLc0f8Am8m6SETUdlQ6dy7aBvRmrdtXXlRedzdB
         nmOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363314; x=1796968114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1BGW03oqob/7QFfDonTg0PG/ket7RaD0TH/L/ncvF4M=;
        b=OWj0OQNW/VH9kdQ8JRl7zytM9BPxWvKybUGLb1eIvhOZtPBBel++whT1gRWhmOqhBV
         /S/FBANtFX9/+dM+v/Uz88KZpgl0+S5z44ulmI85MfhEBBqqWmqL+aBdRJeJIyx3jkGl
         wwtEI3eJWA4PIaHjWBvRyKWJRc2yTHAbbet7aoZPqBvHekbndkypOjTWiMZJ1MijCgEQ
         HAJ6LSjHB7PX0ukM8JwlJikYUvawFxlrz3cGXfSlTo/2nFhxj3oheDx/e28LiMlVx0UI
         laPPqihgigKLJSPeW136pqvLg0+mSkgJnaYT9H/T9yAEjkwFgKWbyiPSireesD76x7Ds
         Cd3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363314; x=1796968114;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1BGW03oqob/7QFfDonTg0PG/ket7RaD0TH/L/ncvF4M=;
        b=hK7tXS5WpHVVvLFP8SLTiqi5GF+oX1P3XSl7pAg/VsMnFkfsfxZMRUK97nIDb7RGA6
         OcMO2JW6J9Bls5XASVgG69O0QUUrMkGKDGs8LEort3UyIVjLgNy/YS6SBUjxS7F0w2LN
         j19zW7j5nk2HrjQqBavR/lZ8BJcFQW0fuVgvhPQLbv759L6NWcNgyK/DM5HiaXJuUxE3
         obidwgUFuuc9Hub956zEx5mciqEPSwMU0C/Fz7/Gc6f67KgKcw8k9NTVg+gxda+8Rme5
         v/2dBQL9AYHWMSWwE2YezPYiV0v8LmD6DUcom88NiYUaIX5TYfvX7jlLjJhqWXe7aeXa
         cHHA==
X-Forwarded-Encrypted: i=1; AL+hErGmGaLDk0mszyzXqym0bYhMTgEyzzeGlttez5x7jI9vLaD2ZoO3YPZtALOn3fTBb1QCqyzKa9zHSB0iKCwoppx+RTBp@vger.kernel.org
X-Gm-Message-State: APuU4Z+ToOw69vTCIYOp2fhwSPnguURTmHz+HXswndaF/1LFP4FccL8D
	cex7Zoq/Vq46JNJTIX2lck0WVEIdPqT22fDS3gEY0nctDlZjlAeKc0oDQhQqT8NCE3nKWMLomvE
	IZQmkS7z9rPJ1n+6FLNiwKeMP+RADj1Y=
X-Gm-Gg: AZFdTZf8geuKN3MEvvkEYjVkqZME1FO45KDRUMwW1JIa1GX2YrpSnmr2Heegls2DE+i
	4blKQoVQgQf7bRWMlkCgkyYQthj63043iK5En7fvEeiNXyQLee8TC/MnKsIcbml8j6LTlJ6P58w
	Te0QKEFRFDwpQV70yK1wkUHnsMl7wgyO8OLEvVG3yiiQhS0zBeD2BW4lYSvOBx33Vrgm3mMoYdU
	pmIpY2eq+YRPuq69eeJ7K94SdW81w6nhl59EhSLR1nJ0sJu1o5QLGC85eYAPLiKzRJXjvyZw5ac
	i+1oA8GBBafz1i6Lzs9PHApSjvVkMcSqVPFUIRzS5EqxMcQVbxIMlOUlj7+VJJOpddEYnHdcw0f
	InsFnUoYBKrJmufllDz4z2bHZHSNbwLO59BcdCJtkWAWCdnd1rUfdsEUCo6oW3V0g9r6ZgBfczz
	yXrvCXxkg50l2Am+x2l4sM060gosYWxzjS8cBsKibvu5yPuYY0
X-Received: by 2002:a05:6512:1106:b0:5bf:ce24:b1a with SMTP id
 2adb3069b0e04-5c386161ae3mr193645e87.12.1796363314101; Thu, 03 Dec 2026
 21:48:34 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203204725.14769-1-moritz-froehlich@posteo.de>
In-Reply-To: <20261203204725.14769-1-moritz-froehlich@posteo.de>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Fri, 4 Dec 2026 14:47:42 +0900
X-Gm-Features: Aa3M54oD7YwPLmCoHfR6RU6fiXQY8IkVE7zLSp86fDa5hQQdJtnBNKKWERbzDyw
Message-ID: <CABxCQKt29_HTocea6b8RSjno49TyP=QmwcmcvZ-X4CJad+Ezmg@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Fix missing input event for
 TrackPoint double-tap
To: =?UTF-8?Q?Moritz_Fr=C3=B6hlich?= <moritz-froehlich@posteo.de>
Cc: ilpo.jarvinen@linux.intel.com, hansg@kernel.org, mpearson-lenovo@squebb.ca, 
	derekjohn.clark@gmail.com, i@rong.moe, hmh@hmh.eng.br, 
	platform-driver-x86@vger.kernel.org, ibm-acpi-devel@lists.sourceforge.net, 
	inbox@maxbrandtner.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 5:47=E2=80=AFAM Moritz Fr=C3=B6hlich
<moritz-froehlich@posteo.de> wrote:
>
> A previous commit dropped the tpacpi_input_send_key() call. Now,
> with double-tap enabled (the default), no KEY_PROG4 is reported. The
> event is only emitted as an ACPI netlink event, which is suppressed.
>
> Call tpacpi_input_send_key() again when double-tap is enabled. This
> also stops the netlink event. When double-tap is disabled, the event
> is still dropped.
>
> Tested on a ThinkPad E14 Gen 8
>
> Fixes: 6227cc32fa01 ("platform/x86: thinkpad_acpi: Add sysfs control for =
TrackPoint double-tap")
> Signed-off-by: Moritz Fr=C3=B6hlich <moritz-froehlich@posteo.de>
> ---
>  drivers/platform/x86/lenovo/thinkpad_acpi.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platfo=
rm/x86/lenovo/thinkpad_acpi.c
> index 4f81855ad721..923031ff1cfc 100644
> --- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
> +++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> @@ -3913,7 +3913,9 @@ static bool hotkey_notify_8xxx(const u32 hkey, bool=
 *send_acpi_ev)
>         switch (hkey) {
>         case TP_HKEY_EV_TRACK_DOUBLETAP:
>                 /* Only send event if doubletap is enabled */
> -               if (!tp_features.trackpoint_doubletap_enable)
> +               if (tp_features.trackpoint_doubletap_enable)
> +                       tpacpi_input_send_key(hkey, send_acpi_ev);
> +               else
>                         *send_acpi_ev =3D false;
>                 return true;
>         default:
> --
> 2.56.1
>
Thanks for catching this, the enabled path should have kept the
tpacpi_input_send_key() call.

Reviewed-by: Vishnu Sankar <vishnuocv@gmail.com>

--=20

Regards,

      Vishnu Sankar
