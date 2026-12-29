Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553062;
	b=oAqAZImDVGXa+Ilu21bMZbGFh8CCjCbEkO8biAnNnkHgaDOF3NRIQS/tACWZ0rFpQuQ+
	 eDv10RIEtoG06TC0UxY/8KCve5i6pdWhX6w6VaxWVPR1/Kp6dGQxII7T9zpj/DF7epm75
	 2V0PswaEuQbuwZi8opTUw3YIw7RkwOqSoDnsqONui0a9VeGmnrdwSs41vyKbAxr5u3uwC
	 hajgS7OA/oyuYUZF5iWWIijs+poVJVtV5f06wiDt9lSEYUk4VywjkzGNbcxwC1EdNwHsc
	 kTB6tTT19yT9+WYnsD6Rc9IDBKhyPPlUMEQCOWWT3eRHDk/ziEIOhxh9zliV63v6zew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553062;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=62i7zFqM+hw20Pe/uTXO1hG3KROJbXrZZqOJk2rdK/Q=;
	b=0YG9VIf8kDao/McJPVmNQ4ous9LhKyXjcgh4dbIpQ57HgZTaMvHpi85XAU6XrgxCsvX6
	 CnV46y7JArAkR78Bce2x90Ny9iuZEeKxywGT9AffdcXdyju5SAhg83CNL+aKf/fidLbIS
	 zhswhujOo282l0oapVY9nEUE1nNwtirPRuQJH2CZbQ7+VRdISlkbzL98a7fthQJQTElH0
	 XM5ODppoGQCFZpwoDdqzcK6dP+TbzPybdVJ2CFBxsBR7YdFuHSSD4t0nzkerMg0anSzTU
	 7EMqrts3A5/zgQDaTclHOG7EDTHIY/AJYasb2G9Kw56xBaPcnSwfv6xSspUin7Bxe2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=NuIXnF8C;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C32606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 14:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=NuIXnF8C
DKIM2-Signature:  i=1; m=1; t=1798553059;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:UXjQQVLuiK7c9EeJGBAm3Cr3IWTS
   Nj2T/FUbD6ohdeNHb7qXWKGwz/6zEji8V6a0qd5tPzYjrqzVdncXv6lqv2NpK8/KKbf6l/zGi9W
   ysMdOpTWKNgXOzjTPYgO246RCh7rx5w02tlEMSh3YvwyIwoLx8U7xvUD8GazG/Sgq0mgCt318in
   5fbzw48oqedtoYkXK3O+U0wRBk326shEQES6dcnJUPuSpGKy+tY9mWuoxH2IApg1JT4hmC6JjSU
   6BXFiSHB20Bu82DiJRnzeERNFmyMFNNZUqrUN7/6s30A+Og35OT3vrY4ky7x56vFlO8JFQK7LDI
   mpHhBkauDAIY8g==;
Message-Instance:  m=1;
 h=sha256:
   ZP7zyHhPVZ7ABu3FH60oSM4iLpEVQ1iFuB01KWIFzOw=:
   yP9GZM1r3TA2/83VbZhaQvEciY3NunBmiVeDpq8oBC4=,
  sha512:
   S0OrlmIvlBn7aoOq7z4xqKUdNC/OWyQRbe5J92XguqM+T6FDqG+RE+270VQe+2dxgLWhXgKd3SnSOOMor1n6HQ==:
   cHlBUkMVZiEGldvi+fAjWAz7DKUmerY6h5S6BySI3ruOHpC4LY4rntt3s62RulGYajyLThTIMnx3E/BEpm38dg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798553059; x=1799157859; i=w_armin@gmx.de;
	bh=62i7zFqM+hw20Pe/uTXO1hG3KROJbXrZZqOJk2rdK/Q=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=NuIXnF8CtpnjhvhGAMJUZD4rDO5QD270fA7T0Y7uNZSupcMijurJ3erqCx8Javbd
	 Urhkp17KKoYfw7fRRVyQUNdFzDShC1xQcpIVLCEv7G8w22nVdoQrypBPhAYHSEP3M
	 37bfgxjAT6K5+yd04kPLzngxv4IKdeasr/gjySYOZrnr4icmIPpvbve1GnzpEX+KQ
	 hMlPFot9GVhyqzDqfmbxH5x8MOXZ8tCLUYAy08z8CbbVCGIJt1Q33CISfF8AagJ4L
	 dBzaYAhGt+9xvd6jEworUS0xfZR66WeibqTpabsAg2dcHHQQszqTe7X+rBCVfsDoH
	 hIaj3dfcyKd9WZUSgw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MJVDM-1y2P2x0fNI-00Ue6p; Tue, 29
 Dec 2026 15:04:19 +0100
Message-ID: <eb541fd7-9bc1-4052-a268-0e549f531f43@gmx.de>
Date: Tue, 29 Dec 2026 15:04:18 +0100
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
Subject: Re: [PATCH v3 4/4] platform/x86/tuxedo: Upgrade deprecated wmi
 methods
To: Aaron Erhardt <aer@tuxedocomputers.com>,
 Werner Sembach <wse@tuxedocomputers.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org
References: <20261229-nb04-fix-uninit-v3-0-9ab3027b368a@tuxedocomputers.com>
 <20261229-nb04-fix-uninit-v3-4-9ab3027b368a@tuxedocomputers.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261229-nb04-fix-uninit-v3-4-9ab3027b368a@tuxedocomputers.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:UWQMTJh8NLioyckDi1oGc5wmlpgTD5b6X15J85xOcgx975aRz9/
 S2ax25aCDZZJQcjVGV9BPfumBkUUZQQcZKXa0daIMUBlVVGGI8BTCB8CaBoIgVu/HaOj1XV
 Ffyoq7NvvkGc++XydGidOSd/6q4ebslG6cPBtK8i15fkREsQKNxVAjpqKmEc/nDPaNSpU5R
 /S7IdlRCMXvqergt/kJsQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:eu8t6rkecJ0=;gBPNBoSXf8hMoDTbVRFWWRXSEdC
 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
 WcBw/BllOZ0gcMRYzQhz9ma7v/xx/BlUYJENg==

Am 29.12.26 um 09:27 schrieb Aaron Erhardt:
> Use wmidev_invoke_method() instead of the deprecated
> wmidev_evaluate_method() and simplify the code around it.

Reviewed-by: Armin Wolf <W_Armin@gmx.de>

> Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
> ---
>   drivers/platform/x86/tuxedo/nb04/wmi_util.c | 67 ++++++++-------------=
=2D-------
>   1 file changed, 17 insertions(+), 50 deletions(-)
>=20
> diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_util.c b/drivers/platf=
orm/x86/tuxedo/nb04/wmi_util.c
> index 79b404eb0d24..acd59cb345bf 100644
> --- a/drivers/platform/x86/tuxedo/nb04/wmi_util.c
> +++ b/drivers/platform/x86/tuxedo/nb04/wmi_util.c
> @@ -13,63 +13,30 @@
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
> +		dev_err(&wdev->dev, "WMI method %u failed: %d.\n", method_id, ret);
>   		return ret;
> -
> -	if (acpi_object_out->type !=3D ACPI_TYPE_BUFFER) {
> -		dev_err(&wdev->dev, "Unexpected out buffer type. Expected: %u Got: %u=
\n",
> -			ACPI_TYPE_BUFFER, acpi_object_out->type);
> -		return -EIO;
> -	}
> -	if (acpi_object_out->buffer.length < out_len) {
> -		dev_err(&wdev->dev, "Unexpected out buffer length.\n");
> -		return -EIO;
>   	}
>  =20
> -	memcpy(out, acpi_object_out->buffer.pointer, out_len);
> +	u8 *out_buf_data __free(kfree) =3D out_buf.data;
> +
> +	/* wmidev_invoke_method makes sure out_buf is at least out_len long. *=
/
> +	memcpy(ret_data, out_buf_data, out_len);
>  =20
>   	return 0;
>   }
>=20
