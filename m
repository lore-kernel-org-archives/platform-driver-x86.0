Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795975555;
	b=0qWBdntjba5+/T7H6hWvgbzFnu7HSWIkKFPqenF3FBDSr4IPdu9iyF4Bed8AmbcP4YHR
	 NXqTLVh4kTZ+zGMxsvDg+sU39Xs2ngUQp3l2Jmvd+UGrR4BK2J/CSmKNgXi52QI38jPjg
	 rLETQNJFzxOylVLbpQq85U86CtzjL4di4yoZPxhSTGOEFGZItY2LyUvDPAtCblh/uj0Op
	 MCnMYCe3MZlwoF2V1VW6LXWerLks12wrQ/L33UqytLfhv5cWcCKsvOE7A8JpnX7aZfZCA
	 zBhoNppSvdrxkTxNiCcfzLBldwxrBZ4VrEcbuHRmnxRNlFWga7PIJP9p2nNvsxoZg+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975555;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=D7erM/L/p2h/Vz2w9y3K+x4IQOvXj+bN59yJgAIeUj4=;
	b=YUrbok7b8bdy/RY6If/pAt1So5tbV4W7aHiwLiWWq5PMcjWySLo1zn2zPVAWctIiEKeu
	 Cr8ExSRvHrbmC5xRjdBfYe+x2+brfYMpIVy6DOBTkTEsiLbkwPdofn5hH9AYtlVliBoXo
	 h2AqMZzXbJklFWbmKl8yZf4H4Uazn1qhnGWll26lWjTE/sBW0RlvY0h1DH+/QOqeJ68Wa
	 UNJpIVbAqLm3dQMO3Y//V9ilv2lw2AaBhwRxz/3DnC7JeU9enIq4HuWpGpvGXazkdhRPb
	 4xYmHBYcuEUqCbzApr3dSFEwwqjusGaxttckIuaz9ao496AE+JN9ZO2s7660i6rzV4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=cGfM5aT9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542D6606A33A;
	Sun, 29 Nov 2026 18:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 542D6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=cGfM5aT9
ARC-Seal: i=1; a=rsa-sha256; t=1795975537; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=c2hyYlLt3jg45VE11ivPhjd7WFvTnrO/jh2wvb2uEpTyVmpEyKc3g6CxDnGf+yyDnjB139NsZOVa9cKIo67lNdz9WTZ1d4ty/4huFvRjScXhAjm7dl37nHNhms1eVP0kfehAbt27MuQ198S3HKumGwIg596WKge3YxgHiAtGx68=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795975537; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=D7erM/L/p2h/Vz2w9y3K+x4IQOvXj+bN59yJgAIeUj4=; 
	b=J1qsokYHqVsq2GjruJuXOavWUoFz0eLvV5zZu7A+1mqd+uG6gWzI/xifWo5C/BMHGUugdlPK1/1T16kIL7NPxjGO9prn7CX2HJ4/j1FiXwxj6yeicdm7N6v2sf31EQ4SuXraBwPZn+UCG2Sd1Cf+2fuvoX7keWDyh/EB/4iQuaQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=cGfM5aT9r+vHOEeMmZlK3ZLXMh3WM2FokSNKw8PaJYLKegawdoXnXb283xgf0DtriHCs/V6nEcND+8God7/qZRaqtIU8yANXkf3SN1215dHbzZxpXsfsD2Nb2LotHw+2l28j4XJFgMThEqIuA1rRSJjMEpHE4kzXo49yLTgV/d8VfM0ed5mgO4k0nFjhXmbJGYwSw8IwrEuufIKXdofIrvsS0/ODV762bOxizMriAXeL4iVYoDlYbu+MAiOVYe3vgudQsPDQMo7FopzpJHFtnnd9z+zohZXYGlbM/UkoPFX2pW+dKR/CE2ByDwHf+JfJsg/1evoBWKkoAPQWeFyErw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=D7erM/L/p2h/Vz2w9y3K+x4IQOvXj+bN59yJgAIeUj4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795975535574225.71624223204617;
	Sun, 29 Nov 2026 10:05:35 -0800 (PST)
Message-ID: <03e0b9c1bb8605695173539e35be25a7d49230a1.camel@rong.moe>
Subject: Re: [PATCH] platform/x86: ideapad-laptop: don't warn about
 keyboard backlight type 0
From: Rong Zhang <i@rong.moe>
To: Arnav Kapoor <kapoorarnav43@gmail.com>, Hans de Goede
 <hansg@kernel.org>,  Ilpo =?ISO-8859-1?Q?J=E4rvinen?=	
 <ilpo.jarvinen@linux.intel.com>
Cc: Ike Panhc <ikepanhc@gmail.com>, Mark Pearson
 <mpearson-lenovo@squebb.ca>,  "Derek J . Clark"
 <derekjohn.clark@gmail.com>, Stuart Hayhurst <stuart.a.hayhurst@gmail.com>,
 	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261126073107.765676-1-kapoorarnav43@gmail.com>
References: <20261126073107.765676-1-kapoorarnav43@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 02:00:30 +0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.1-4 
X-ZohoMailClient: External

Hi Arnav,

Thanks for working on this.

On Thu, 2026-11-26 at 13:01 +0530, Arnav Kapoor wrote:
> On the Lenovo V14 G2 ITL (82KA), which has no keyboard backlight, every
> boot logs:
>=20
>   ideapad_acpi VPC2004:00: Unknown keyboard type: 0
>=20
> followed by "Keyboard backlight control not available". The KBLC type
> query (Arg0 =3D=3D 1) in this machine's DSDT reads KBGC from the EC but
> always returns Zero, and KBLC also returns Zero whenever the EC is not
> available or LFCM cannot be acquired. So 0 is not an unknown backlight
> type but the value for "no KBLC keyboard backlight", which the driver
> already handles by leaving features.kbd_bl unset.
>=20
> Only warn for non-zero values, and add the missing newline to the
> message.
>=20
> Fixes: ecaa1867b524 ("platform/x86: ideapad-laptop: Add support for keybo=
ard backlights using KBLC ACPI symbol")
> Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>

Reviewed-by: Rong Zhang <i@rong.moe>

Thanks,
Rong

> ---
> Tested on a V14 G2 ITL (BIOS GGCN55WW) with the 7.0.14-based
> kernel: reloading the stock ideapad-laptop logs the warning, the same
> module with this patch applied doesn't, and the rest of the probe output
> and the sysfs state (platform profiles, fn_lock, camera_power,
> usb_charging, charge_types) are unchanged. Build-tested (W=3D1) on pdx86
> for-next.
>=20
>  drivers/platform/x86/lenovo/ideapad-laptop.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platf=
orm/x86/lenovo/ideapad-laptop.c
> index d2344dcd6945..d5679ff2e8ab 100644
> --- a/drivers/platform/x86/lenovo/ideapad-laptop.c
> +++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
> @@ -2627,9 +2627,9 @@ static int ideapad_check_features(struct ideapad_pr=
ivate *priv)
>  =09=09=09} else if (val =3D=3D KBD_BL_TRISTATE_AUTO_TYPE) {
>  =09=09=09=09priv->features.kbd_bl =3D true;
>  =09=09=09=09priv->kbd_bl.type =3D KBD_BL_TRISTATE_AUTO;
> -=09=09=09} else {
> +=09=09=09} else if (val) {
>  =09=09=09=09dev_warn(&priv->platform_device->dev,
> -=09=09=09=09=09 "Unknown keyboard type: %lu",
> +=09=09=09=09=09 "Unknown keyboard type: %lu\n",
>  =09=09=09=09=09 val);
>  =09=09=09}
>  =09=09}
>=20
> base-commit: 61c0dac952b9308884936d05cce97565a5c89af4
