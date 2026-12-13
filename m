Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797188776;
	b=0dSI8rL3qaVA80PymGpWxn49xF+JmJTew00jCYejHjl8U5BqxfvkohGxagatebFQA+io
	 i66RGxb5E94XrZbN8UGWcdxmmt1DVr+MDa7Q11TGHv1plaGzDqdM07Pew1gkrXTLakMSr
	 UTCpEbPzzYFTEnFUmYG03t+cXBMNUcAZ+hsEJ3FAQ0OWkyy5bNsb2ehNyhnUAbzpc4Q4D
	 dHLlS3BJyB4ac4mqmIvDZBmiVHsa8twyCdW5IGPxugij1GWs6v7PvTO3XYi4XogMjOelo
	 BO6bzCVcdkE0NCw7VNtVtzZnuKTxl91U8ssB3qezi0bjlIMGfbOUc82Cg/FQXd3EJLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D3uqv/MYMTzd/KKkPxuUGXo6dkx0vMjiSjjw5NIq6ZM=;
	b=45H166ypT5AmDwtHjNyTN0kmPWyWRK1FKOJpTlIGBvNJu2gRPXZBq1tiEr4YmBxUo3mM
	 k2AgPg/fnISX2bDvIu+LTsW18SwPlcP01HSIp+m0rA6h/vhLdxdF/3sIy8iNq5MzI8BBI
	 juDatKyISb4DFxoW6iojlg9CouPolv64ETSR+YFshCIGvzLT7CYvHJQ/7RVk1TlfQ3a4p
	 rcWF4IzUuUW4Q8/TZdIu+vwXUjINFBQiSgDEKSmTy93CnXfMdg0OWib2WdQfRaLTUvRK6
	 HQ+OiGrQn8nJ/MqiNJI/OOpWZomcw3KXSEhZeNoegZ7P9L/Y8qv+KbZSkLNFaSKI6ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQ94AzGY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED4D606A329
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 19:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED4D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQ94AzGY
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55ca0025c1so482554066b.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 11:06:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797188774; cv=none;
        d=google.com; s=arc-20260327;
        b=ohWKCOW38GfKGSO4ZKG9CDFp7uLXLgzvG+spvzkYwHnWTvhFf+omEu6TqwA6RFTwai
         VLsfufbtZ8WTFAirFJHfqqm+1tofkry1wIh/0RkP091eNY9AbULHSkep+9sc1ORQbyK9
         RIuzHw4kPxVHoWejXq0B27FPr3ilN+C1TAMOLqWITHJfaIocNIwwK84XuXz8PzHvczrZ
         5PnquWCfy5TLlX8L6W+GcSlvm3KywEb1oJYARp8PYMX/54hwfUZhOdNgt18oYHbEIT49
         Qoe38BBlPJzHJkzIl2tz5/KNYfHIyIQCSYtIjDdcVra210X7Is/ebmbdVpvUwxfDenzY
         sbhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D3uqv/MYMTzd/KKkPxuUGXo6dkx0vMjiSjjw5NIq6ZM=;
        fh=Y37D8+nuXVmXIoSrj3XVHTxTxmjmBw60yAMfHlEl0zU=;
        b=Kk/Vv1B+nPZS3/wUGbM81MU0tlJXyommYD9KCuiVB6wt788Q4uiRuMCtCZH5HUMha2
         470QVuEwPhL/F7BXEpod1uIMhpTuCwJ4kEcZHuLK+iyhEzAeqBtPidLGww8wMYuYbnwk
         zgHfpzhJggBUDyyc86Kvu9tgL7ICBN/EeUt7ezzuaAXaEqN5+AgJShYaCLOVUAeFOKLR
         o5+k4PyJl6q/dPPo/ckiUXVNnD02+/2pMu1zZ9UK8YTZtLj3yEAX7984BnXR+jcWa5j1
         1E+DOTEy1jCPtdGa6Ntf7VSAPaHxBsf9g+flqKp+JIjzZ0mXcf8kO21U/r4BR0AytGtv
         YF/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188774; x=1797793574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D3uqv/MYMTzd/KKkPxuUGXo6dkx0vMjiSjjw5NIq6ZM=;
        b=yQ94AzGY/ZxrpXB0bbA9T7RaoicHw8Ztr4UvEU3Gmoi/8q+ASoM3oB4OG6MMxfu3RH
         /BYtomLYA0rbVVttTKbM/0uBJJqM0ht7nq2gll236eC0briLKSKZCYSY0RCtQQo0kHpk
         I6biaskrhEafnBhQTapF90rUq7016EmQEfJ41AvjKqDxPA+yqikZUdiXPYlEI4bnRkai
         6jDppf0xutyX14JivrgVGxKzRd36jVDiuOHI4IbIFfxoPER5KVtQS1ZPD+WczUTu8K1L
         f+Giu8PI3FHBqpkxt9bI8STMvg4snwk7WJGK3FlnPgQBv8NtiYiBd2oh8CsGZNlZjiTR
         ZFpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188774; x=1797793574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3uqv/MYMTzd/KKkPxuUGXo6dkx0vMjiSjjw5NIq6ZM=;
        b=ffRAaA6JWOY90p5UPqSLOZuW9dkQ3mImj12DxtHbX/t1enx+0oowqloImZdGbuF8Yt
         oQ+o20ZEL0Lk7py3TzfWrFrHPvI9Hce95ussGter0M5LH42AnTnRlTXIuVixVx9rshuV
         f8PjW35GDTmVSC87lnpwdbIYnLP+imPApcEnCXnV+hU3F9kBy7RtuOhKDQX1J5ReOjVx
         at4nqkB5SQCGdKaGyN/+SyCZDDkQYZ4f9Ci8yHSzqjpM5FW069bOoa0CUxZXU1aOIUTv
         OBdtYnTotCQZdEFZJLztdTtFq+7B8RzWcMruaYvlqw3rk3eaI/Jn3WyBYsVOhyMG2Sq0
         9SHg==
X-Forwarded-Encrypted: i=1; AL+hErHvqmZ9bpZq2knj4OG4aHsloygzVYXa0yVczVojUvrjDCwNmTDsX7v7Vh+mo4JpxUxputi2oR4giy7HLWTHLdbJbL4g@vger.kernel.org
X-Gm-Message-State: AB4q+uE4zUyik1xLRVoakI9yz1o4P1JEhdXNhXnAgsSTP6+RWQY6HU2J
	WCXxU7DFsr6r9EybQdCS6UCGd4I30itLpdz8kJ/MISgJd8E5APUPZuigQwPdSiaPd8zL9/m4R3W
	yQpOPZB8q/8ZT/4SNtIjgMVBDEmNThCs=
X-Gm-Gg: AZFdTZfzhSfgH5EVegj+cjwFqSpR2uGSoysgAIRTGjWuBR4w9UreVOZP5AcaQLnPdjA
	wFRpMSusLvPFsfxwCeD0ZFVG1DdR5lJF49+IRwNcWgWz197ce02XhXznjR4UCW+9znAYh9rAHcX
	k8gjrTt/Fh8owcwqkFRmwyOShbkE0hagp0aJoIPRBD2gn68ekL3G+DIqI8e1u/KjqnQK6qN03Bb
	amL53DiTLjAK7M85Z3WixPzHTCgFmzWyfWSYfdtIHAw8KGqJeC9Ex+heGHtc/ZP++YZ0nhKPSfL
	V4QnYH1+p3YCYwIr6DSeLekGjq70qoR9aMBU0zOuyVSYTADItdY4uYc8t5qJ1xjkCGFlWR6kkch
	rJWolzUvmwneZn12dOuKlbBLyYwI9K/glE6CyR3HUDUVlZ38IpWxDwKb7WGInyHtF0vFRJ3Y/uc
	dYNVtGF5IckH/QHLOpFX1uKg==
X-Received: by 2002:a17:907:b41e:b0:c50:576f:b3a8 with SMTP id
 a640c23a62f3a-c55f39d6337mr241437166b.48.1797188774119; Sun, 13 Dec 2026
 11:06:14 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213161447.3225155-1-lee@kernel.org> <20261213161447.3225155-7-lee@kernel.org>
In-Reply-To: <20261213161447.3225155-7-lee@kernel.org>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Mon, 14 Dec 2026 00:06:01 +0500
X-Gm-Features: Aa3M54rPFihCcPMRkO-3AuAEk2-LBKdzX169KMtU_M_0-ONH68IrwMsM6evo9UA
Message-ID: <CADqcGBnGRg4dPT3nKKG0H4vKwKGGj4bUS2WxRLfuGKg0V6WYFg@mail.gmail.com>
Subject: Re: [PATCH v2 06/10] platform/x86: hp-bioscfg: Account for alignment
 padding in hp_get_integer_from_buffer()
To: Lee Jones <lee@kernel.org>
Cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 9:15=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> hp_get_integer_from_buffer() aligns *buffer up to sizeof(int) with
> PTR_ALIGN(), but checks and subtracts only sizeof(int) from
> *buffer_size.  When *buffer is not 4-byte aligned, the skipped padding
> bytes are not accounted for, allowing out-of-bounds reads past the end
> of the ACPI buffer.
>
> Include the alignment padding in both the remaining-size check and the
> *buffer_size subtraction.
>
> Fixes: a34fc329b189 ("platform/x86: hp-bioscfg: bioscfg")
> Closes: https://sashiko.dev/#/bug/linux-b411fc99-dc9e-4a5e-a19f-b8833f861=
cca
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>
> v1 =3D> v2:
>  - Rebase onto latest linux-next (no functional change)
>
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platf=
orm/x86/hp/hp-bioscfg/bioscfg.c
> index e6b5489aa5ed..40f00e6159a2 100644
> --- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> +++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
> @@ -38,15 +38,17 @@ struct kobj_attribute common_display_langcode =3D
>
>  int hp_get_integer_from_buffer(u8 **buffer, u32 *buffer_size, u32 *integ=
er)
>  {
> -       int *ptr =3D PTR_ALIGN((int *)*buffer, sizeof(int));
> +       u8 *aligned =3D PTR_ALIGN(*buffer, sizeof(int));
> +       size_t pad =3D aligned - *buffer;
> +       int *ptr =3D (int *)aligned;
>

The padding-aware bounds check addresses the out-of-bounds read.
Suggestion: express the alignment and read width in terms of the
parsed u32 field using sizeof(*integer) and a matching pointer type
rather than int/sizeof(int).
They have the same size on supported architectures, but tying the
calculation to the field type makes the buffer format explicit.
This also addresses the earlier review feedback on this helper.

Muhammad
