Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988199;
	b=1twTaVj8V79Q+pC+MHMGpwb1YwmsdX5roLk+vLKoGxHLcerwmOLMtaMUnELmQX4mI2Qd
	 wky1elPLlkQiB2IHf7/0Jm46oPG6p3pf6yYwLf/NIT0c3DGanErWTve6BYptysWmvJB8Y
	 fBjlWx4Q8J10iZ9yI2woAlt79aaW0pHRUJbKQLNCsMig8YtSC1wZxxpFmTzGt5zM5sCz+
	 IGhtrSEB3+MrmQXOgTuJZHWaPpSa2p5q0Eya1wlXtLS4k9ji7uYlbSUR0OjsTg0P9mw/F
	 dFYiSrR8mDhMk+7RwgMxkJ8VSK8awexcQx/VqlAblQTjlDuM+7EhmjePbDeow7NLxcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988199;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=vZOHhuCrvRGmQ6chD68GGh6eCsrxQLT5ii8YEz57u4k=;
	b=u0he6bg4XBmNv5VgVFzWplMXLzc3QYqxGop0oxapL2F1RtTwbKgFXmFjFT8t2620A8OC
	 XkxQrUVXCF8ZqaFK+waT2DsUPy8h1RkJthN8ESO2m4606aiy8sdOtQjguAvBY2p3FT7iX
	 nA+B/di7MJdiwtwp4JCu6BKXXysfRK47a/OIM+vm18/feEsfFNu/exCqoJsn6//Q7pErg
	 1c5uhHfG6Z8/E8eRAiLEV4sGJWwvsxUNy05L+D+5+mD7PQLjMkvjgX/l9vEGM5XjPfEkQ
	 M/xBUybX1PhA+L3IZrrNoTpfmKyPsKFVJAPnOUDXPOoIdLrcs2TLUd2lQAwuVlES/eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=bMhbTlZ9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PUBoidlb;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D64606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 01:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=bMhbTlZ9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PUBoidlb
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A45411400225
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 20:09:57 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 20:09:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797988197;
	 x=1798074597; bh=vZOHhuCrvRGmQ6chD68GGh6eCsrxQLT5ii8YEz57u4k=; b=
	bMhbTlZ9wbGQL2chMLJL/nv/sR5tlI7tWmRWdWzbnlZh+Gtv0FvHr2PrAbQmIpo2
	D9kduAF2npGX+Zk5aBcsHDK5utOKWR/GZVYacAYudEKGgHV0TlZZt2h+mNXnQkMa
	iH7n+/CwKhmasetCpsWbHrZR3yyRz6At9WUBBJgm6c1UFqhgYrrlhCd81w3izm+w
	tf1olbFKYRGqwxWzvIVQ0vxiB1QlSKoxxU7MYGcT9nZ6wPhIfIs3FLRUSSDrXCRC
	05jK4lUBBINwfTfCOfj0gmIHJd1UVegP1bJLbXFvDLsWAOMMKvwGPvk7VoZsbec4
	JP7kiNA/pTmWErjcI3oMNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797988197; x=
	1798074597; bh=vZOHhuCrvRGmQ6chD68GGh6eCsrxQLT5ii8YEz57u4k=; b=P
	UBoidlbBp0BBL8ioQ4joA8nm3xbG3NkjYhs50vdAnwe9Snkp9JEhPdXjwgAKDx8V
	Ia4AxkF5Uz5EGc/Qejm1oovAna7O91bBPU905Gtm6ErE+5NzoavTPnG9lNJl8NSF
	ghXlw6ouQY9cS5MYHHgY2D4vaUXbkZ9GWaUpYNE9Jma4J1LA1s1HZnZciLfc0ic3
	EiCIlDA2m4a5zNtxTw1a2ZV2Akgi/GFt1SR0xOCI4gAZNfD8owkREpx3jLk1VnI2
	KBwPVttRXNlmd9uO9h3flp/wtzJoASq2Z/OkACM2gLOe4dkvFHNi4YlZgjQkaHEK
	UKEZ0LfGMMac7B823Mz7w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797988197; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:Uwa5AU6uIFXVC8mM8S0Gcxg4o/FFYv+qiCHt3c3Ec9q0rLP
	SgIQFy5CA/0gctfdNB9CG5fBDQ8tlE+YLRq5/wu4/LCCko2GUPxNbOhTUuIpXFmF
	cZxz3RtMairkxLovj6UgbBTIgMkrbdww8bIjF5v+fs54LyT+ncbpYelI+8AyMMhD
	dVnOePOBOXItAvB0CTheOzaoEV6SieF8B6E7QgEYmB0LoCGQGhJOcAAHZiyPYQBG
	n+J21BNG1wyOjbgTHiY7H5RIoIQrHdGqhBUi755zhyLLu/4xnBVNUfOKrxo18UAN
	xPGdEjSnQW3S1hAjHxc2b/Y08c9dB31sDO19RAA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:klCq/ABO7H52SEeSinhVapXXg+/L+XlBgOc7godKRDc=:WEiuLy3ZClm4Pgo6tbUu9egeczsk1xsSpQRQy0KtTy8=;
X-ME-Sender: <xms:ZB8ra-9YwZrFbZ89gPz59CirSbwCBLcaF6EIlWk8c9k0hB0CUHUcWg>
    <xme:ZB8ra5hrHLR29WFExg8ZZY-_AbREfXj-gvw0JihxUgC5Q4cfhqUMP8iFD8dq4kcV4
    kLR5QxmuU4iJ7OXo4e4IlJD2OCh-dVfHMgMtib49uJEG3kxAzQZ4vsF>
X-ME-Proxy-Cause: dmFkZTFeZbKqpWqzi7/ZEwf6X7gh9x0A/FH5HrAZvA0rlPSn4Vybc/nnEF3nWh/k5dgBuV
    C656AXQ08GkzTg4AjD0eYqwcRyTie6yv02dAhoUol0wlw9+zkSsvmAl0ilo5YglTj+qHWo
    nccSGTGsjx1HoDYfMtCdFdILxmn5DnErS8BLC42HOZMHJz6OoXJPRUHxVHWYR62PH7S918
    mE2rP11KsQr7JBzRlGY2BalcotTISqYpbEk1LFGprGhZYE1rI9eeG4pTEzI0dYYd0lrMcL
    xwGPpFypwhG59qeZWhpXlTtzq4pq1673zm3/jSzG3q5knI4iwhuQJ1APlUxC0niuaWeUEY
    WTq1joBei09J4UjmJhu/chODcz3VdA17HutNekmFnhovLyRbSZ6wmMqlXSi84h3B1D8xzk
    cad3MavO6Z2e+YgsUDNXx0GmxXrHOGinOUPEYAlMpBUP1OqfvKekApsO/VgkFg46V+Sa6E
    Nf7BT3oR2U7ZB0QRGxqrg3FqRctgClTVF470fvfMmmLEWG8P9r3z3jJrezLTnmafihnAVD
    I4ypLpc10M+pIvNQhLbMsOyFLFb+5N/8m5ew6zElYibjtm7YzWRcjxn58K+X4b64UpPtj+
    PQbCnk9Uom1u9m1TYQ6zrZZY1Y6hTDyvZ6omS9B7fdq8XEQLKS1A0YCi4Bkg
X-ME-Proxy: <xmx:ZB8ra9rZX7WhqiOqKgZOtzLTHPrEjgTKVfpM_Ydxi9ER15h9l5qNYQ>
    <xmx:ZB8ra9nmW2BlFNtiaykidVTKj7Zyhirfk-u-Kplhv_gerpMaVpbEuw>
    <xmx:ZB8raxy-WoDEy4BDQKilDkOgeqC1MxbUkcw3eXPMY0VeHJSL_pT79A>
    <xmx:ZB8ra1kF2FRxvh779OlrYUbtdTZe7wIvyen8cI496t1bnNZqkJnDYw>
    <xmx:ZR8ra_DSaj5kM6oXlYM2siq8qnKVjKoDjqp8Pc3j4LRdLtIeP5CXBP9J>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 7B3F02C00085; Tue, 22 Dec 2026 20:09:56 -0500 (EST)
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
X-ThreadId: ANjdaoDE5Gk3
Date: Tue, 22 Dec 2026 20:09:35 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Matthias B." <matthias.b@posteo.de>
Cc: 
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>
Message-Id: <03dfc571-4089-419e-9bd8-47fa2f5b89ee@app.fastmail.com>
In-Reply-To: <e4080429-f857-4811-b16d-089f4fb9edd9@posteo.de>
References: <e4080429-f857-4811-b16d-089f4fb9edd9@posteo.de>
Subject: Re: ThinkPad E14 Gen 7 (21SX, Arrow Lake-H): hard freezes in core C6, bugzilla
 221923
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026, at 3:57 PM, Matthias B. wrote:
> Hi Mark,
>
> I have a ThinkPad E14 Gen 7 with a Core Ultra 7 255H (21SX004SGE, BIOS
> 1.59, microcode 0x122). It froze hard 9 times in about 51 h of uptime.
> With intel_idle.max_cstate=3D1 it has run for more than 1275 h without
> such a freeze. max_cstate=3D2, which still allows core C6, froze after
> 63 s.
>
> I know from your comment in fwupd/firmware-lenovo#603 that the Arrow
> Lake version of the E14 is probably not Linux certified. But this does
> not look Linux specific, and other machines are affected:
>
> - Owners of several ASUS models and a Lenovo Yoga Pro 9 16IAH10 report
>  =C2=A0 the same freeze in https://bugzilla.kernel.org/show_bug.cgi?id=
=3D221923
> - Another Yoga Pro 9 16IAH10 hangs on its factory Windows 11, with a
>  =C2=A0 similar crashlog: https://github.com/intel/crashlog/issues/122
> - The crashlogs decode to an internal Punit/Pcode error, MCA code 0x96
>  =C2=A0 on the 285H and 0x80 on a 225H.
>
> It resembles Intel errata ARL036 and ARL037 (C6 entry/exit), where Int=
el
> says the BIOS may contain a workaround.
>
> Could you ask the firmware team, or Intel through Lenovo's channel:
>
> 1. Does the R30 BIOS (1.59 or 1.60) contain the ARL036/ARL037
>  =C2=A0 =C2=A0workaround?
> 2. Is this Pcode error known, and is a fix planned?
>
> The cap costs a lot of battery life: suspend drains about 8 % per hour.
> I can test BIOS versions or patches on this machine.
>

I know it's a pain - but can you raise this on our forums (forums.lenovo=
.com/linux) or maybe fwupd lenovo issues (https://github.com/fwupd/firmw=
are-lenovo/issues) please. You can tag me on either (mrhpearson).
(You can ping me directly to point at the issue - with the understanding=
 that it's Christmas holidays)

I would rather not use kernel mailing lists for FW bug reports. Doesn't =
seem fair on the poor kernel maintainers who have enough email traffic a=
s it is without dealing with Lenovo FW issues.


Thanks
Mark
