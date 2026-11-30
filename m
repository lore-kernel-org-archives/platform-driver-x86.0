Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079860;
	b=1JEUMuDhZcfMDlrVSiNRByoreRj2nPzEhfiAYYoeWqhbg7i3xALZdyQCNsEnCI1JaMSW
	 HKcD2bWSKDJaz9dKhsKAis6LnHhnnbnlfD1LwzL9NHR97nqh8IUWi9qAS6dcYJMsgnKJC
	 VeAVDGFLl7cs2iqVkmgzyZxoPY55bUutTVStOj+3ZH8fbxS8WsImKBbotUZZ8Ksl71YZU
	 /5ujqKdB2bj6ywg5y0XsEtKGpiZDCgDerfrTVMoHMBpq2wTleK8WVxbGYoz+qJ6MsM8rb
	 L6rcPCz+OO30fWgS0DLIiW/6f4Kobs5C0nfh38BlL8U/HSK2eWoR87ME4naxZ5goDoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TNRMavXsIvNVjleO3eo25Oa1xeODyoK5T72k8jriuIw=;
	b=and1yRZZoRJ57dPpQgS9/x264+lGqAZFeOfBT07pdmzmLFeAsQktE7L0cLk9dUZbGTTb
	 9IYx9dOW7sMWlJfG8TNQbWzBeEJIQDHyxX4AWoe8JSCHbsH28ko8RUuOxYGOh5R3jUx3O
	 qJ3u/FwJtZMpqacESieu7EZaSJcGTvBZOLdhCmHLIbRv9Kq5l+Ttd2X42bQ13mmfMowpe
	 8WaDHnhupO3+TKcYmd7t/xd/IcWZp3yNzMkfPTkwbl5LI4i1NKSPmgvQ3nxWAblxw9HX4
	 ud2Q9Cv1pybNzQfubYzWA35+s1vUOnp8dSF2cZY4skmZVeBsYybLGVpU+McAmoE1Kyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L3/6+iGi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CE7606A31A
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 23:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3/6+iGi
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae85add4ceso81290421fa.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 15:04:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796079858; cv=none;
        d=google.com; s=arc-20260327;
        b=F4WKs7M5VQiqgueryH56eaeccBWoKBYHi+b3FZw1LYEBS+rgU08w6AKYHneqbxVLRv
         mwBRBERTtqcUhKfX2Zo3ccZ0mS4anexocM5SHOAR83hQwwWX/WfMhGLbF2LD9NUBQW73
         /odAhz6CgIVvItYByUA1wrGk584qBuDmazx9nRMOlopol2k7VfeIxoYn6S4prsUu/RL2
         1d1F/NcFxh493yEy7qEF90D+IinQpr2067aMeR8bJy6DifMKQS2moks1GjoVhybhoTTk
         9QU98J0KYKZJjechN8Zfhj03hj0jYYOa5wMWUaqaRmNRqdwlp4I6LPuQUSbnGG+quzYF
         r6kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TNRMavXsIvNVjleO3eo25Oa1xeODyoK5T72k8jriuIw=;
        fh=9JscWysJWRhaKfvb37A89One2C6+cVXYvuH1/EyIBQ0=;
        b=Oi5JgiCfgDJcv5KmjisfactJb0TY8orpSFmUuFSLLQ75a3xLiHJv3FdANjezuX1I49
         rL8NYbf+fqRw3O6yx/uIQAMLtp9bX/GiPtJxhDiZ5/zRulyPBEMbhs0B4P+3k5o8BoTg
         ywFt/l24SaPZzrULAfD6bqOslZ1GDB3Kgg0ScLrrFylIsMJPfPHAe2tPdroKY4815SLs
         S8WhCGA3i0a1T5BMGM/wWSSgpeehTM0wRZQyjZ/56IBXh4bxBnNNO22oSS955imID2jL
         Djfy0uk/vCkMi+N7SVWDe/RNBlpkaI4QGVuUDpEfFvrurdgw0YXulg0qH+Tk2+sFrlu4
         wQPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796079858; x=1796684658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TNRMavXsIvNVjleO3eo25Oa1xeODyoK5T72k8jriuIw=;
        b=L3/6+iGiF1h7UwBy0xWuNGjdil9B48kGyqbhjZwgugAUw0PtE3by3fXR+LS9Yw4S51
         9iusA2gyOUNN4kN9p2UrgR+nUNLoXJ7uq2y9nvZqAG1jnbwm8/aPkOm8p2jD/RV1PrBR
         kOJKkNQz97ZZ8It7eX3uv0RxbmkCR0lQ+XvniqfaG0Uui89a967PViluLdxe6c3AgOxW
         eLEyzLwKABGuoGPJX3SPEBRTOiDuhHLA/KWYpiqeMKkFomIdw6vhpJgWYvGYUCtQ4Yw2
         w9tc8Mf7V32OZAaehbzH88nQuhkDGLAxTExtYRLzC8fRepdgG8yE+Duqa2tui7Gb4VWO
         7DLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079858; x=1796684658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNRMavXsIvNVjleO3eo25Oa1xeODyoK5T72k8jriuIw=;
        b=lXoG7qYxiCV3/sQhYZXgxffCfhRYBhfsKuVJnLgwuC5gvk7yuCFNfBcD3GI4GUSIK5
         kvt+jUT+miS9aRqYjTcO3PsgMzilrEb+j3peFmLFqIQ2AWBqzC1c2nnZ/nZ/+PGONuyI
         5iXEP3DIQEDOyrGUzsfV+1V7tCTy90baalkZ+7y1sYTRL1V+4DnmPP3ubHq2PJtE8uLo
         sPgjJJVfeUDVrN9kx0GFJFPtJ/lg+jIptdDrhrm9Pr28A+Eicpp4zxIZuldTCKGQW4ID
         uRZVBM7GGF7qz9LtWepMbXSch6MkKYnmALVhI08wUFSka896hJWIUfdaVbH8r0bi6uE+
         sQ0Q==
X-Forwarded-Encrypted: i=1; AL+hErFZQ3ox8z0rlNb92pzUD/J8OO8xXSDcfZamK6cx+5Lzd8UGTexGGX4Sl0QuLXUMVP3xq3o01ZdcCnvb9eeq0/zWXaiG@vger.kernel.org
X-Gm-Message-State: APuU4Z/BFcnVyYvR+YBX5mcrKukmF+4iI+AsY5ubZPxJk8XbAkgZNF0u
	yJ7RbITAvfQyaye3bx8Ovso2CwwYdi9XY4Cb+qB65JxiTlvelZxt1yJ4bT1r5JwxMFodwSPdssu
	qQnZEoMYi3d4uGypMJryaHVMCBPfbbSU=
X-Gm-Gg: AZFdTZe3Y8rHOazOMedZzqR+4agg6MwncnXMiD/3Pd3KUQvPi2g+sP8KUJslBrP+drn
	E2ABSSRA9nf3n4rbrNh5HssyMHnetc4VGnvtKfCoZDKyd+caMZJIlyxHSuwSkgkQ7FLqmLA+m0I
	Y+VW7r7votkjOvWO+L9XdByoE5DkW8bm0QrlW5YikGMqABQIoY/O4Pto3KuWeRO+i7jmMrcEHFD
	LWT6cvxpPe6SHuPExcjtHbOmOjSwgBbW2qCZSz1r02AgLMccRYwxg8t/WzC75cEI5OR/mDBwGFW
	cdwpc25L+p5HLD1VXFhiIAMEuoOueXEVLw2l7sXR4YhGMADF3j0Im/gAWj9ttUdu3yT0UbsgBtd
	rvRE9eyZyeOmLvdy/gtnzZJYtYvGdI09zHCcCDt20Ajs6T+misGjvh+cNiKAa2lNDs74h91PU0m
	jDT0v5NoNtT24dPt4qrSwsPhy1mE7V0x2zCNE/U0n9ps9NLJGPVEnLNYKfhYAM
X-Received: by 2002:a05:651c:144c:b0:3ae:5c75:89e0 with SMTP id
 38308e7fff4ca-3ae7fa0812cmr95704291fa.15.1796079858131; Mon, 30 Nov 2026
 15:04:18 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126085937.53711-1-vishnuocv@gmail.com> <20261127070150.3655628-1-huangwei@kylinos.cn>
In-Reply-To: <20261127070150.3655628-1-huangwei@kylinos.cn>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Tue, 1 Dec 2026 08:03:41 +0900
X-Gm-Features: Aa3M54oT0-m4HlyhLlI6D6o15d-DApp9S-pNoTmhLcPcYhFrlJhCP9mhJdzNad0
Message-ID: <CABxCQKtECpcti+Hos+o5GUNQv2AqAZE1Pyf_DrR7aMzX=3WF=g@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: thinkpad acpi: Fix fan speed reporting on
 X9 Gen 1
To: Huang Wei <huangwei@kylinos.cn>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J . Clark" <derekjohn.clark@gmail.com>, 
	Rong Zhang <i@rong.moe>, Henrique de Moraes Holschuch <hmh@hmh.eng.br>, platform-driver-x86@vger.kernel.org, 
	ibm-acpi-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
	klorico2@lenovo.com, vsankar@lenovo.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Huang Wei,

Thanks for the review.

On Fri, Nov 27, 2026 at 4:02=E2=80=AFPM Huang Wei <huangwei@kylinos.cn> wro=
te:
>
> On Thu, Nov 26, 2026 at 08:59:37AM +0000, Vishnu Sankar wrote:
> > On the ThinkPad X9-14 Gen 1 and X9-15 Gen 1, the EC reports fan1 RPM
> > in registers 0x84/0x85 and fan2 RPM in 0x82/0x83, and does not use
> > bit 0 of 0x31 as a fan select. As a result fan2 reports fan1's speed,
> > and every fan read overwrites an EC-owned bit.
>
> For context from the other side of this history: we ran into the X9-14
> Gen 1 EC layout back in August from the thermal side (bug 221228),
> tried to reuse the non-standard quirk-table offsets at the time, and
> reverted after the EC data showed the X9 has its own register layout -
> so it's good to see the fan side done right this time, based on what
> the EC actually implements.
>
> Verified against the current source:
>
> - The new quirk bits (TPACPI_FAN_2REG 0x0100, TPACPI_FAN_UNLATCH 0x0200)
>   don't collide with the existing fan quirk flags (0x0002/0x0004).
> - With 2REG, fan_select_fan1()/fan_select_fan2() become no-ops, which
>   removes both problems in one go: fan2 no longer aliases fan1's
>   registers, and the 0x31 writes that clobbered an EC-owned bit are
>   gone.
> - The UNLATCH re-read (MSB, LSB, MSB again until stable) is the right
>   guard for a non-latching register pair.
>
> One thing worth a line in the commit message, maybe: the unlatched
> path reads the MSB first, while the latched path keeps the "read 0x84
> before 0x85" ordering that older EC firmware requires. Your testing
> shows the X9 EC doesn't have that old quirk, but a note that the read
> order is intentionally different would save the next person some
> archaeology.
>
Thanks for the review, and for the background from the thermal side.

Yes. The X9 EC does not latch, so the LSB-first rule doesn't
apply there, but that isn't obvious from the code.

Hans, Ilpo, I can either send a v2 adding a short comment in
fan_read_rpm(), or a small
follow-up patch on top if you'd rather take this one as is. Whichever
is easier for you.
> Either way, that's a nit, not an objection:
>
> Reviewed-by: Huang Wei <huangwei@kylinos.cn>



--=20

Regards,

      Vishnu Sankar
