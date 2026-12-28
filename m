Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491537;
	b=WvBDP3iuunJ4OBFjt89B6bpR+dp612W9cizIYN+O58W1DKIj/O3IlX3kI1eaT/swQJIg
	 xnpyeaiFuBQEk2L71p/IRVZP1D2sAP40CiR/Oh5Fof9AGRM5kvcI5Yj8LjGM/43v42Zw9
	 AyP7s7dl2TIXNBrlRLYET9K2ma1lmosPAzAEW6CNrMFJHpe/J3Rse6Z+/ZrOuYBQHjZwK
	 bRG9WW9GfKfVZW70SZG5d7F8+/mU/B6bICAktsntLT7kRacSEUPBvQqROaWfD2/3JVgT6
	 Jpdz2c0XCzxR7gt5SWP9q+svpUMw+itNqDijMq2oUAAukshcgvsAsz4ToMYFDx6i/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491537;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=RdHNO/tniBHwjikHH2uobsfHXuWXS71LNfI2NU3bFJs=;
	b=0THxcRocENoNI5fCkXEfO1xYpTQinSsfndqFOwtypAtW9H7RCIGkNN1W+ynmOe98Fzbb
	 9hPN4rxTo1nN4vsx+ecR+HA8qCoyKMCDT3NQJTNL4TG1Vu8Vh/l9x+9zpojYD4Kfavdbx
	 Sj0FGAJmukioGvPrJgcy6gk2RP1j98RKMf0C6JfRVjk9DvlASfd9aO9+c69BO+EfNFbem
	 8D5zj1704KCurx9jEbMg+OoCQ3t7eXSqS8ZNKzG7AvuQAkpWHEaFzESCbBTYD7EJv0z4T
	 plS7fRYdnHhLXFkbFTslJv1cvZFUDYS1N0kDRqUHGbBXMTB4qRt0xJRQ0jAm/wkNu5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=CQZXXqa4;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DE3606A31F
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 20:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=CQZXXqa4
DKIM2-Signature:  i=1; m=1; t=1798491534;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:koCSTkpvq4XvjY/v+VfBYZrD80mY
   9Ms8BUK0mbwScug6ohuIG2Rgn0o5VeCU/zS8tpSmUNwFOd0eY4qfgzVRQtSWVbXUHlxXrKEsmxb
   2WbuPUI/fQuN56P5oGrZtBq8mqYQASPQ2kgGoZV2uijoCHr6B5SRlU/qi12WKObI5PPAgZOCS0W
   KXG0jHPS2kIc/7/smfI8nJfhbZiV0zpRvnECtc/6AIURt/l6Xi6CLm5T1f5X5po2A+zCxR3epGA
   E4JJpTHGYGOVeE/26/l5ExTDqZ90ZBGNhqgsk8yXo9aHS7oJqophIqESAU1J5nawjCSh8HUyotq
   Sm9EF06KKLHsAA==;
Message-Instance:  m=1;
 h=sha256:
   siQ1TaVoflP1fxrPheWErky0VVWiUEn46pOVaAKbgkM=:
   dKVJ7L5l8syItTWxRogQBaa9MZFasYBeuamcf/97Ajo=,
  sha512:
   NpghcZVqun3/foT32tV8fbND9jpe2URcgGMJmbqsu4jxsbztTUFlul9EOaKhS5gIXAuGgDbkRH6oaM8ha4R4kA==:
   V9D+BfvqTtpW2IO4kq6Gpd1NOuJx7Kyj0NwwVXedHdteCYF6hHLugxOLuo3CKIANCu0V6nErs2h6OSbeF7EnEQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798491526; x=1799096326; i=w_armin@gmx.de;
	bh=RdHNO/tniBHwjikHH2uobsfHXuWXS71LNfI2NU3bFJs=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=CQZXXqa44WDybUR/Q1okFMaF/THMp6O7TdZ4VlMh+SvldTi6zLDBLk4BoJ7H9rRj
	 SYiFzMZd1MDbikSC8yUuY2Bw3KTZBjd+YHIjMaWfdhbOe4f0fhtVWe/EtSXV3AcbJ
	 /VUrZwPhZx0zrpgzH0Bal+KuyKcbWi1fKMkG0/rjhIZrQeRGgtkvdDm4R4Fbe9mur
	 +0iMIRiZQdVq6zdBxI5OcNowjMimIHlsSfuyawj2kNkDxktElvIAAjbDlLSrehvV6
	 0OL8kmeAAMx2sfNWTUgW2EJ53a9NHIjTx7sBBg9GgtfupWYxdLX1lX2kmX6s7dXrr
	 UjWgJaThkJRI4oy6tg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MVNAr-1xrsCv0W3j-00IjTj; Mon, 28
 Dec 2026 21:58:46 +0100
Message-ID: <96ba3681-e5ba-4cd7-b410-e716dcfbdfec@gmx.de>
Date: Mon, 28 Dec 2026 21:58:44 +0100
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] platform/x86/tuxedo: Upgrade deprecated wmi
 methods
To: Aaron Erhardt <aer@tuxedocomputers.com>,
 Werner Sembach <wse@tuxedocomputers.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org
References: <20261228-nb04-fix-uninit-v2-0-c409c8105449@tuxedocomputers.com>
 <20261228-nb04-fix-uninit-v2-4-c409c8105449@tuxedocomputers.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261228-nb04-fix-uninit-v2-4-c409c8105449@tuxedocomputers.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:2+8BvlB7GgRpY2VWSmfxS6+PSBIOUT+rY8V6mC3QJJ4XkwOcUV1
 SjBDLlfCvNXsCv+PPwsif1NlBM1JmxQ61kKQRnUn/GEDAYdCqOq1wm9CAyC37/5suFQj/33
 9Q017LsWCRRJQN5MdzXsnBCQ2R6HLs2jV37XtW4Pz81/Au7drKsQaojIMfm+ercglNaJTov
 AA1d8MFaMyxgsBa+Ehg2Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:lgg/2AWVWCA=;yoZ99fO6EWIX0IC5bAMktZf4/6d
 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

Am 28.12.26 um 16:10 schrieb Aaron Erhardt:

> Use wmi_invoke_method() instead of the deprecated wmi_evaluate_method()
> and simplify the code around it.
>
> Also, require the message size to be exactly what is expected and return
> -EIO on mismatches.
>
> Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
> ---
>   drivers/platform/x86/tuxedo/nb04/wmi_util.c | 69 +++++++++------------=
=2D-------
>   1 file changed, 21 insertions(+), 48 deletions(-)
>
> diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_util.c b/drivers/platf=
orm/x86/tuxedo/nb04/wmi_util.c
> index 79b404eb0d24..02d196cccb55 100644
> --- a/drivers/platform/x86/tuxedo/nb04/wmi_util.c
> +++ b/drivers/platform/x86/tuxedo/nb04/wmi_util.c
> @@ -13,63 +13,36 @@
>  =20
>   #include "wmi_util.h"
>  =20
> -static int __wmi_method_acpi_object_out(struct wmi_device *wdev,
> -					u32 wmi_method_id,
> -					u8 *in,
> -					acpi_size in_len,
> -					union acpi_object **out)
> -{
> -	struct acpi_buffer acpi_buffer_in =3D { in_len, in };
> -	struct acpi_buffer acpi_buffer_out =3D { ACPI_ALLOCATE_BUFFER, NULL };
> -
> -	dev_dbg(&wdev->dev, "Evaluate WMI method: %u in:\n", wmi_method_id);
> -	print_hex_dump_bytes("", DUMP_PREFIX_OFFSET, in, in_len);
> -
> -	acpi_status status =3D wmidev_evaluate_method(wdev, 0, wmi_method_id,
> -						    &acpi_buffer_in,
> -						    &acpi_buffer_out);
> -	if (ACPI_FAILURE(status)) {
> -		dev_err(&wdev->dev, "Failed to evaluate WMI method.\n");
> -		return -EIO;
> -	}
> -	if (!acpi_buffer_out.pointer) {
> -		dev_err(&wdev->dev, "Unexpected empty out buffer.\n");
> -		return -ENODATA;
> -	}
> -
> -	*out =3D acpi_buffer_out.pointer;
> -
> -	return 0;
> -}
> -
>   static int __wmi_method_buffer_out(struct wmi_device *wdev,
> -				   u32 wmi_method_id,
> -				   u8 *in,
> -				   acpi_size in_len,
> -				   u8 *out,
> -				   acpi_size out_len)
> +				   u32 method_id,
> +				   u8 *in_data,
> +				   u32 in_size,
> +				   u8 *ret_data,
> +				   size_t out_len)
>   {
> +	struct wmi_buffer in_buf =3D {
> +		.data =3D in_data,
> +		.length =3D in_size,
> +	};
> +	struct wmi_buffer out_buf;
>   	int ret;
> +	u8 *out_buf_data __free(kfree) =3D NULL;
>  =20
> -	union acpi_object *acpi_object_out __free(kfree) =3D NULL;
> -
> -	ret =3D __wmi_method_acpi_object_out(wdev, wmi_method_id,
> -					   in, in_len,
> -					   &acpi_object_out);
> -	if (ret)
> +	ret =3D wmidev_invoke_method(wdev, 0, method_id, &in_buf, &out_buf, ou=
t_len);
> +	if (ret) {
> +		dev_err(&wdev->dev, "Failed to evaluate WMI method.\n");
>   		return ret;
> -
> -	if (acpi_object_out->type !=3D ACPI_TYPE_BUFFER) {
> -		dev_err(&wdev->dev, "Unexpected out buffer type. Expected: %u Got: %u=
\n",
> -			ACPI_TYPE_BUFFER, acpi_object_out->type);
> -		return -EIO;
>   	}
> -	if (acpi_object_out->buffer.length < out_len) {
> -		dev_err(&wdev->dev, "Unexpected out buffer length.\n");
> +
> +	out_buf_data =3D out_buf.data;
> +
> +	if (out_buf.length !=3D out_len) {
> +		dev_err(&wdev->dev, "Unexpected out buffer length (%zu !=3D %zu).\n",
> +			out_buf.length, out_len);
>   		return -EIO;
>   	}

Please keep accepting oversized WMI buffers in order to mimic the behavior=
 of Windows.

With this being fixed:
Reviewed-by: Armin Wolf <W_Armin@gmx.de>

>  =20
> -	memcpy(out, acpi_object_out->buffer.pointer, out_len);
> +	memcpy(ret_data, out_buf_data, out_len);
>  =20
>   	return 0;
>   }
>
