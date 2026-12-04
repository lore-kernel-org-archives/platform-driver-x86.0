Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351070;
	b=CKornJuyJYdZP5cVAfXiaFPq1K79tXEjSF/ayT2Ffuc0h4wMt+4dWe4LI79lfBluk3QY
	 tSAA3OWQvDKZkgPl+MU3u8VL5BZihNlreAKMipV9FMErycD5G2JgaGHSVaPhmhgoTrMCQ
	 z72KENOntTT2CwOyyTwv95o7KH3xO6o34GskXJ9Ia79SUdfchBw12N4+LlwOOfxVABDPJ
	 UiPlp9+nle/hKQCQKjjm5IKk+pK1oMy2a7EBYXROtB9/CApoflTCFArahN1LRX6trRW6y
	 i0V7WwCcRpXiC9PQOfBCcP0s2GgmyXmjWkYszb4KGoPd3w8zRgD0ySyXuYBayQEmcuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351070;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=+gz3dGFs597FfgYfpeuTEQN3WroflrIt7jShH3Mf33w=;
	b=vqVcDkOj+nuDVYPHzETYCECNPMDUWjScL+/zXSqghhacVrpQRzix/2KoRsHk9HDY1ici
	 h6rkV11SZ39us2F4vpIr5FND++1/27w+gnoPYQ5R9QYNwOlV/iIF61hFOC1x9Q6d0/jCC
	 ZDXvYIivDJelp9w5zHNd+rdhPCQd+d96aETWfwbKJGcEBZPdicPI3AiGiJQoKw7CBbQ7U
	 E7DVPLMuBWUw2YpkZ5d2Un38X2EC5PDViqQVsJE1phYa/sit1v0P545DubBhR9E8GmmnY
	 EBBc4CEJX4b6S9dkeuHMfAJgzGNCRaIasYikLMDrVZsULTPZfBuRN2VbGvt4qvp00Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=VvCoXWGy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=tlrCMH4i;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3B7606A338
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 02:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E3B7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=VvCoXWGy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=tlrCMH4i
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 840141400166
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 21:24:28 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 21:24:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796351066;
	 x=1796437466; bh=+gz3dGFs597FfgYfpeuTEQN3WroflrIt7jShH3Mf33w=; b=
	VvCoXWGy9fG70+I6QmzT/kSLcIzRSPoY1PogvnZThY0qhPW59lhPbn+JsyjNiZM2
	EwT68hj9bJSJmzlAfDlw9C4I5UhMtQZ3NaDAKjnjcjrhivAoXaayhywgVUcUxo6+
	hLWTRtVeU+RXkiMg2cBMF1e/bJMxoiueOVKyHj79AhgzNA1O45zoiJAiftkV4PmY
	bmOf4OvrtvvQ9mfBlm6jldqM9thMw1CGYXMULzn03GS9u5wYMm6yPHZtBk2oTtaR
	8QYEEPvRraWHA9opNU+8+K6iyNplm9BmzB9IUp5/77E56D1e+3Rnl6R7MT+weJfH
	srxniuQUTwcqtCGkACnucA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796351066; x=
	1796437466; bh=+gz3dGFs597FfgYfpeuTEQN3WroflrIt7jShH3Mf33w=; b=t
	lrCMH4i9ZCcNR3UbhMEyVL+1K+WkGYTYIODK4EEI3GG42KXN4JSly2uk3SeSUm96
	gzfU0fZWeUb839MxUE5XNhmzJdS3p1ZKVGc733qOJ4l9AhSFGVTBsoIkPx90veza
	/ka3z9A1eCHDarx64/A26fyzx7ZCVIfV8VSF7fnrF3zQOM9Xp3Eyy838fpf9mmaT
	iNSV0wfP/cGjHXENBRFdgOuX3inBsC5k/P/IJZjTo6XGoxD1apcHczEooksT3e2a
	l9zwK+kooCLggZ/ciFVvJpK1yFtQ19kOzY/lNHm+/2s2bRGDxRj55WKEUXAI+nF/
	nakbYryxcVuQXJ5CTHOow==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796351066; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:NYf+wBgqBdV8HhK5iJlDV0TRrRXihy4NI1CaaePLTgR2Fww
	i5zZilm4SGZGKbesOH/ojoYtY/fPbHfcVZQHULPkXBV3P/SrjCEa3OJxYEpDDeV3
	NYsPL+W1Ztr1MmNF7d/DfzQQOfYT8Qb8TP6xfDkAPgDHX4RtgDaUNRtvfaVOpDrO
	CHPRi+T+gcmxfQKY3FuW5gceZH+8+7X6BBIyfH0e/CP2fk557nwU1gJeZqV3s3Gm
	YiyUiRnb9/b+T3vNuBDQIqDaI5Pg29qxjWubv6x3/XaEqxrkZORiHEcJGqyYdITy
	LVQ4ovTzMhrIRmhuXZ728rmDv766cRcIPxLPpcw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vr2SAkChMe82JjrX5NZHyyXABH9aHTNBFWDA41ZbjUU=:1dsA9TXlt8tRDs2UanoVERKf9dBWYXBQ/km4L/Bg+Cs=;
X-ME-Sender: <xms:WiQSa5bodnoElnerkz2R3A5SLVV37iu9JPdTFu4buUVxF06S3jbawg>
    <xme:WiQSa7OfblM669FF2aNZqqLKo8IR_ODm25jrOth389MpS-qdoqvk3SGAZ3IV3ZpvB
    qcPYOgWRqq3H5yCVezpCyjSkp0XS_45CYgy6s0RrRKFMwn459QM1LSd>
X-ME-Proxy-Cause: dmFkZTFz6luDGvO5GmLGEgfp3OHJCynMN9tZcdUgsEmYziq/EJHs3h5h31jrFINAkQ5gOm
    Y2KNVK3z05mjc87Gr1nSRC4WcnAb6E74/WTQum1PxXf2pE5F4RZg8hE31GUiMPCuAdyhY6
    BM/2XCSUkS9W54i6884PlkJr83FVgV3vDNTWqGjPjZWfSL/wRSG9fLrYz5GzavKZUHLL5p
    BRvIYxkvtyBSmV+JU/wEzr3NoPXaQyEjDqgNDoyR1MDsaFvEYjB5bfEZdmaqcB8BFQx3/i
    AETP859IZPFwILMZrrUsJAuMlx9x/E4+dmNEV8bM4QOYk7jcMusEU3aVtmBDqemWeiNUB0
    4uLOnrszv5dwcKY49HTxOORawmecL6OmovqB7zsEylZ8ukEmfu4F62HRokh3eFoIps196Z
    CCJwTVsb4Rp1twoy54ES2gOvIdOuGZ2ru5a8JtMuCLsO4UshIdjjtRS7BjZxhZ23MZBRGf
    cjsBegChdpwvGGfwFsSpMZDj5raBy28NF/N+lQ5oLPjx6JxbuDCWNYCghJGAx89yt3oX6V
    pYV1wDjKPqJzdHC8APKYUUhlI70NRIZ3o7Odx0eoV9IkuD6jnCNBvqzUXT4LsJDATK5r6m
    Ks2lCY+Canv90U8FZsX+V/PVFHFIklJ5sdYsKSBC4G3OUknQXLmbQB/4UVSw
X-ME-Proxy: <xmx:WiQSazn4Y4U-tkPdzmFA-1YmQk_rwaT984aTs4K_rTQk5x-YqvbbWw>
    <xmx:WiQSa1FsmEHLbo68UxNGgvWPyP4p3NpeUHl1-NPdsvRaUcwfMFAsCg>
    <xmx:WiQSay8oMe9zM8BCt4zEf5I3gyzFIaM4fzAINSZiwuBe2Q570e7vWw>
    <xmx:WiQSa-koQcY8owlnqIiHe0JUgc9IEKFsD2u5ikagctG50csGuckAJQ>
    <xmx:WiQSa5VL0miizK3cDGzPsUpkg309s0_qvDG3G7b2N18HmlwZKNSnihxy>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 2A2512C00085; Thu,  3 Dec 2026 21:24:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ApNBBFcYuhKJ
Date: Thu, 03 Dec 2026 21:24:05 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: =?UTF-8?Q?Moritz_Fr=C3=B6hlich?= <moritz-froehlich@posteo.de>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Hans de Goede" <hansg@kernel.org>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>, "Rong Zhang" <i@rong.moe>,
 "Henrique de Moraes Holschuh" <hmh@hmh.eng.br>,
 "Vishnu Sankar" <vishnuocv@gmail.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 ibm-acpi-devel@lists.sourceforge.net, inbox@maxbrandtner.com
Message-Id: <d8d1acb4-78fc-45c8-877d-1609301bc426@app.fastmail.com>
In-Reply-To: <20261203204725.14769-1-moritz-froehlich@posteo.de>
References: <20261203204725.14769-1-moritz-froehlich@posteo.de>
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Fix missing input event for
 TrackPoint double-tap
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026, at 3:47 PM, Moritz Fr=C3=B6hlich wrote:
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
> Fixes: 6227cc32fa01 ("platform/x86: thinkpad_acpi: Add sysfs control=20
> for TrackPoint double-tap")
> Signed-off-by: Moritz Fr=C3=B6hlich <moritz-froehlich@posteo.de>
> ---
>  drivers/platform/x86/lenovo/thinkpad_acpi.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c=20
> b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> index 4f81855ad721..923031ff1cfc 100644
> --- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
> +++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> @@ -3913,7 +3913,9 @@ static bool hotkey_notify_8xxx(const u32 hkey,=20
> bool *send_acpi_ev)
>  	switch (hkey) {
>  	case TP_HKEY_EV_TRACK_DOUBLETAP:
>  		/* Only send event if doubletap is enabled */
> -		if (!tp_features.trackpoint_doubletap_enable)
> +		if (tp_features.trackpoint_doubletap_enable)
> +			tpacpi_input_send_key(hkey, send_acpi_ev);
> +		else
>  			*send_acpi_ev =3D false;
>  		return true;
>  	default:
> --=20
> 2.56.1

Thanks for fixing this. Looks good to me

Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Mark
