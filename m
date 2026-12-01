Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796139893;
	b=p9oW475eaeEeoJQggeE1kora2keYid7jdSTH0+073uPF3E+rQZjw1ysyWG+CEof+0Hax
	 R1c270oZt/SrsXqFrJqJyEvlSrmMK6iHQc/m5dHUXa/+0K+0ix4xAF2Y24+ThTgKwFTyf
	 s87xtewUyX/aLPK2pww9sppvJjJZtE4bbx5v90PaETgDPrJeCFZoxjVddUM3UkNenAHZo
	 9buozjifAADdrXgPA7Y5H3Z1P2KouAOhDd4fnKr5Ob16GSraAgBwuGg7umrqpJjhloLqu
	 Wyl5BGaxtusDyAi5/09Atn73+ybLqRpqFP51t35RFTrlxJS/1CVX9qHU6LNKeLwv2jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=xQW7OYBtsiHi5ZmmdvAVxbYrarR/WNoPKR1OilItStg=;
	b=i55reLtH5IJbczy4q9BNtAyihtD1t3aOXW4Trk3jBUDDFPUXUBZ/wnouWZ3v8/7vs4e5
	 zKiFeTmaM3XY3jIIG5NB7fwdYRJdIgvekqXM2JaxyLQsjYrkeITZ6hQ8rThiLaGh4pGcv
	 FCiDV1pyFoLgQ2Ro8eQFRE0m3HbuiH9epmiIG0VuXwz1wKsTezKYBYUYkZCiiZG6f4Vep
	 HyXG0eLcKMb+yqn92qZNGQdRtb6euFf9p1gvEjUdiXet2+J0ZNBZ+RM5g01H/nD/muBYi
	 n4dVycR3NLnRM2mJ9sB1uL42trkEB5V1M7b85odopmJP/qpWG6YnKiNNAajIWkCqEZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNbtzhsF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D54606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 15:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNbtzhsF
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92130d3ee15so105734756d6.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 07:44:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796139892; cv=none;
        d=google.com; s=arc-20260327;
        b=I7S9o4KX0fL6FDIY6611AIBc9U9GovC+R563TyvB4pUUfQASvXLupbvjAuN/QUAdYP
         iZhOYkm52gAsmKR9IzoFXQnOL7CpOFbNKFWT9AUJDQnSVU7bG8XyY/jk5D3Xrcl/VNdD
         ldPQ5B3IVNujOlrAykjRSCICIW182Yrq45H5l4McljBZfWzQPioqJLi8iy0yTHuxj3oF
         v3DwqUQ1zrHPJTieTQw/lAEvvFNLn7Yps6w/GG2+lJvk3vM71u9RKLU2nj6V0CYChTdD
         fmEpB3VASCY+3bJWxdn3yiFngaFW7fD5UZQTm9x1O2au4oZ/653nwzGuhprCgcPNkkPK
         4GQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xQW7OYBtsiHi5ZmmdvAVxbYrarR/WNoPKR1OilItStg=;
        fh=n3fLQDsw1sUyEA2HP7EyCQkyPqDvJWdvxWu39b2V9VQ=;
        b=To65PguWBTbcXOshrlVi08IZgoNfW/CWe8uVk6498Iki5nMD/OFjbjGbQenGcKFe/R
         QlesIdc1ghmqPYjhbdvNaEdhIljndIcqqzkuXGblJ/MBNvIffp/8bXm14GURhpgV5YTR
         mM9pJqauQCmEmAVaxCmI+EGk7hgFvThbwHBVOu0RNK45OtKfWnvt9cP8GeFxdqB5lp2C
         UzrwzdPcrlpxVy1pTdEmpcCPrsW+2ZV3TOacH5v2dnp3TMt789QvOSVzw4TsRV4UGRg7
         Dt35GolB4oiXMV0UUEnqDHE5QWESQLrP/ITAxGLpBghVnBFQOGA5QmSKBjQoCpnuUJal
         o1kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796139892; x=1796744692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xQW7OYBtsiHi5ZmmdvAVxbYrarR/WNoPKR1OilItStg=;
        b=wNbtzhsFoJ7gNC9orv5ArC/mQfiJIzToPwIQj3XEkrcxX3LPhxLuHZIM9FLrGDqCPe
         VxRN005cd/8N02AkUbe6/ygZKqPgSffXpXQuKjhgPS7S7ypCQxfTWDDI8Kz3uShH+FkI
         H/f+2nxAma07ix5L0I1lKtAtVb0ex5i20n3dMZvb0h88saRyODqSJSLzqTLF8DmWqkl8
         l2pG75/72vpEhRqiCyWMknYLAoFJlz5snfK8Lr61KgAy/nGODehixnIPZ7+gXYWxqw0H
         Mg8ZpuOKArubNpyBBoxJkzf1ayGFP4rToyC38ELTGcllel3CVbWs+N/u1zVZpQQtbUAv
         yneg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139892; x=1796744692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xQW7OYBtsiHi5ZmmdvAVxbYrarR/WNoPKR1OilItStg=;
        b=h2iahD2x/eX2y/mRlE2lpqQtyHOEeFE1wjQRJZpWLRcFwTJmo8pLPWu0xsetU2OKlv
         GwPfGXTPjz+vWru07HI5SHu2Ojzjk/fJjPOoQggjGfEzCnqx9rDt4pdvOMhgqLLEZ60L
         nsW3ugsCPuILxZExzT3cXKmC0cnV+iAN0jjSpnW5cfgeRIjtSmT21OT3ZRtd7Unz+Mh+
         eGe23AGp+AycNyHqusJZrdhYdQixmjmVx1BuWOGjD492T5dBRtXIjY7paXMOqaopdmi0
         93Oa+rt8750hzyGnKYThQZcGK3iJGMSEU3bPO8ObTL2xXctmjEykN5XgsPSfrxbCiFsZ
         AoUg==
X-Gm-Message-State: APuU4Z8BkuQsP22Cd301kS/H8EKH4ngTf81DfboALg6hxRwcO4RAPTmj
	sAcMfX0gwXujmKjqEfWnXoCIS/yMWLL9XKF0naFOE/wYBcWGZZLVxNi38PCN+EOEhe+s42GabVS
	vQWC2AfijuEra2bL72RPfFXfwnPqqmPXb+bOv
X-Gm-Gg: AZFdTZdR+SAsrISGl/EWo3aMxS8zXA/0kxqbG12/lUx5b5Bro/qVYHDIcA2ijZful5v
	cGjHekVpkqclNSjzJDmWhF9Yi60TLU6dqaksFyTKPDEzxkziSIyG3+lVTn33cwfsWXPeK5r+SbY
	NlB8cI0RZstVPXW6bqi34PrU+xaLaW/yj3mYpTpwXvo13ebIwF6mCi1tf22h3Mh0VmRHkDIW0S2
	iDAv4yNphOGjKxR2E88KzRI1VqC84N1VD9kSmQeZwaj0wyKNxvVPTh4Cg2CV50Qk2R1d+M9f6kd
	7m8nxmHfwswdINTYzSsfuMgXZlMQ7cYtws79rurl8nP/HVJNa5izp+97i/rX+FZ6rcd1VGkzFmJ
	jFfo8dGuRX6Ta6jSa07iqoOpunsztFRqnYw==
X-Received: by 2002:a05:6214:6118:b0:921:2fb5:2fde with SMTP id
 6a1803df08f44-92134b69811mr567173576d6.41.1796139891430; Tue, 01 Dec 2026
 07:44:51 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125223322.3720-1-martiya.ar@gmail.com> <179613665421.15932.12496701861394858320.b4-ty@b4>
 <CAM-sYPo2Anvt1=6FSTBrYHJyUu6EK68ebvniGD986NFROShO9w@mail.gmail.com>
In-Reply-To: <CAM-sYPo2Anvt1=6FSTBrYHJyUu6EK68ebvniGD986NFROShO9w@mail.gmail.com>
From: Martiya Aryan Mehr <martiya.ar@gmail.com>
Date: Tue, 1 Dec 2026 19:14:37 +0330
X-Gm-Features: Aa3M54ou1jzXdHVnIRUd_bjP_dZeQGFS7khH2M3OPqALmLW896H8pCzKsL14lJ4
Message-ID: <CAM-sYPrjXW7L-a24LeHHWnm=+nLHwQFgCsLhNNbqcA-b-EtUGw@mail.gmail.com>
Subject: Re: [PATCH v2 1/1] platform/x86: bitland-mifs-wmi: add profile
 support for Xiaomi TM2309
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, qby140326@gmail.com, 
	ilya.gladyshev@linux.dev, hansg@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ilpo,
Thank you for reviewing and applying my patch. I really appreciate
your time and feedback.
Best regards,
Martiya Aryan Mehr


On Tue, Dec 1, 2026 at 6:28=E2=80=AFPM Martiya Aryan Mehr <martiya.ar@gmail=
.com> wrote:
>
> Hi Ilpo,
> Thank you for reviewing and applying my patch. I really appreciate your t=
ime and feedback.
> Best regards,
> Martiya Aryan Mehr
>
> On Tue, Dec 1, 2026, 6:21=E2=80=AFPM Ilpo J=C3=A4rvinen <ilpo.jarvinen@li=
nux.intel.com> wrote:
>>
>> On Thu, 26 Nov 2026 02:03:22 +0330, Martiya Aryan Mehr wrote:
>>
>> > Add platform profile support for Xiaomi Redmi Book Pro 16 2024
>> > (TM2309), using firmware QFAN values 2, 1, 3 and 4 for low-power,
>> > balanced, performance and max-power, respectively.
>> >
>> > The firmware can report QFAN 0 as a stale balanced state after
>> > resume. Map it to balanced for readback, but mark it non-settable
>> > so selecting balanced writes QFAN 1.
>> >
>> > [...]
>>
>> Thank you for your contribution, it has been applied to my local
>> review-ilpo-next branch. Note it will show up in the public
>> platform-drivers-x86/review-ilpo-next branch only once I've pushed my
>> local branch there, which might take a while.
>>
>> FYI [if applicable to your patch], as per Linus' policy change, also
>> fixes are mostly routed through for-next unless the fix is for a
>> commit introduced in the most recent cycle or is clearly a regression
>> fix.
>>
>> The list of commits applied:
>> [1/1] platform/x86: bitland-mifs-wmi: add profile support for Xiaomi TM2=
309
>>       commit: 82fcec964621184cb84f5bd5eb91793fd47ad1c4
>>
>> --
>>  i.
>>
