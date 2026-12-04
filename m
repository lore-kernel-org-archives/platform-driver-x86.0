Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390687;
	b=pCWQ0rUuS2VYma9E2BUyFjpXIKNBEeKTbqXx2sEs2SWJq98QJ501xoS7x0mfTwoLFhrN
	 bbho4MY8PlnFMk1ffqDPv1GohZf20VGd+f6Nj3EUPShg5FrzOIPgn35E0hxArIWpRHmwg
	 3xIO+HmMsgP2J2gS2MfaRzZ0NJ7TMCocFI6/p+lJBuFwZ1D1qoZGoufcngs4926+NdYVW
	 BTujPcqm1Qwd/yxz7Gr0h+baIgnbwTpUAnRIK3QWxysq1QujCyZpGrhbXVWpPmFLfhbkS
	 fErTOsLNPCb2SbW6h0Cfw/7vvd8YlO7td5EgltSZjIL88B9QejWmFYP/vEozEqYvPTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390687;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=jifg1mnviNuKbcUy1QYmbPnyMRABvytim2k7+40iTC8=;
	b=sRrPQDhui/8SnhEFq4w3U3Jco2O2rBJcpWrGk/qB/5pXlwUPNWbintPSCAyXJbGr0pQ0
	 zuEewZU4BgxTvewaIIXXaVz2C478X55wsuuVQm8unzN2D0MobwSYFqq/VV98bZ9ogvVTq
	 fxKrIuKcBDcW0WVGcR+tOSk/995vtD5K3rFBImHznAdwH7uqQifAMdaY/Tq8iOk0GdYMx
	 7p9c0fHyHkG4ARU5EM/rq0aZuBJIKDWqiEKkjSkyRrLNeh+tjF6Se2TRmLeX8SZoF5EVV
	 W/s0flv5tQASq7d+7fvPAeCq+np1zovHIcQ2HUW6vgtT02hvjihubrgLO9SMJeq+FmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=LDKwX4Ws;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD30C606A32D
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 13:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD30C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=LDKwX4Ws
ARC-Seal: i=1; a=rsa-sha256; t=1796390646; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=VItXlyu2TMegExAklJJ/rExZP1nhDBE9kEb+3lElLJqKrDgvnrS68KAivwUm+7aW73prRgu/tx2AgAoG2MgP02fFS3xHyE3PiqYMxb8xD8JfvGmV1nIQHdjnfcpo/RYHVfVWvAMsPcq7Or4tU813uCCIj4740CQdfZOaoqyCeow=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796390646; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=jifg1mnviNuKbcUy1QYmbPnyMRABvytim2k7+40iTC8=; 
	b=bca3APpbQBZt7OcsH970c5XMmXSzICV1gv6HaW0N2sZeH689dGEDDvG+UzrVL3NZ8QOkrz6BDu/Gr9dhQLCCJfmhXMkAbFTmbPKN+tRqLr6UmPgbBtevMw1n2OV8N1TXVJcLm9zhVdT+/LdhgUiqb+qcQ+v7vWZvZ+0lyV2X7jU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=LDKwX4Wswwf/Xfwj4gK2UUgrF84ev5lxtPKCGYorw9WU1AiJAxuXhUvTnUtQ0vc1H82VRmzgbXa1G69P5+dfebi2nopp5OcxlJQV4cbnH6FineuhXHNYqTQWjL61kXFnHGYvRZprUACEHGOY/JiBL0J/r2yow/SB7Ak7oYDGeSkAYGkem6eqxhN+oS8WLOA7uZAlzLtKkwB57UcH39jo8Ix9KKtc0u2J17dpqO+F5ipNLteOaOfTCfw2Pg5wilE0sM1f+dVy/nMzn8vA5fOwkVn+RJYdx9gke3C2fAx6IkT6R7CY+9WUpUZSi3kWf8Qo7XM2PrIs32Cc448o2gNxjQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=jifg1mnviNuKbcUy1QYmbPnyMRABvytim2k7+40iTC8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796390643419816.4142567063587;
	Fri, 4 Dec 2026 05:24:03 -0800 (PST)
Message-ID: <ba162873f2b1ec002893019c18955e7d728f8d33.camel@rong.moe>
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Fix missing input event
 for TrackPoint double-tap
From: Rong Zhang <i@rong.moe>
To: Moritz =?ISO-8859-1?Q?Fr=F6hlich?= <moritz-froehlich@posteo.de>, 
	ilpo.jarvinen@linux.intel.com, hansg@kernel.org
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, hmh@hmh.eng.br, 
	vishnuocv@gmail.com, platform-driver-x86@vger.kernel.org, 
	ibm-acpi-devel@lists.sourceforge.net, inbox@maxbrandtner.com
In-Reply-To: <20261203204725.14769-1-moritz-froehlich@posteo.de>
References: <20261203204725.14769-1-moritz-froehlich@posteo.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:18:56 +0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Moritz,

Thanks for working on this.

On Thu, 2026-12-03 at 20:47 +0000, Moritz Fr=C3=B6hlich wrote:
> A previous commit dropped the tpacpi_input_send_key() call. Now,
> with double-tap enabled (the default), no KEY_PROG4 is reported. The
> event is only emitted as an ACPI netlink event, which is suppressed.
>=20
> Call tpacpi_input_send_key() again when double-tap is enabled. This
> also stops the netlink event. When double-tap is disabled, the event
> is still dropped.
>=20
> Tested on a ThinkPad E14 Gen 8
>=20
> Fixes: 6227cc32fa01 ("platform/x86: thinkpad_acpi: Add sysfs control for =
TrackPoint double-tap")
> Signed-off-by: Moritz Fr=C3=B6hlich <moritz-froehlich@posteo.de>

For the code:

Reviewed-by: Rong Zhang <i@rong.moe>

The commit message also looks confusing to me, so please rephrase it.

Thanks,
Rong

> ---
>  drivers/platform/x86/lenovo/thinkpad_acpi.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platfo=
rm/x86/lenovo/thinkpad_acpi.c
> index 4f81855ad721..923031ff1cfc 100644
> --- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
> +++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> @@ -3913,7 +3913,9 @@ static bool hotkey_notify_8xxx(const u32 hkey, bool=
 *send_acpi_ev)
>  =09switch (hkey) {
>  =09case TP_HKEY_EV_TRACK_DOUBLETAP:
>  =09=09/* Only send event if doubletap is enabled */
> -=09=09if (!tp_features.trackpoint_doubletap_enable)
> +=09=09if (tp_features.trackpoint_doubletap_enable)
> +=09=09=09tpacpi_input_send_key(hkey, send_acpi_ev);
> +=09=09else
>  =09=09=09*send_acpi_ev =3D false;
>  =09=09return true;
>  =09default:
