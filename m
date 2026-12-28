Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798460729;
	b=iDfyDWnC37HGUfvmxyaKhv/pMI5jDDl19hLWDAHyhWbJpckUrbxs9rjkF2K4mze41w+K
	 nO/96cmSmfn4Odf8Xqemq7MO5T1IVgbcKpYB70/800Iqn6Mx01a4tcsUujFSHi/ukM1pA
	 nRYYLWRJ5HpwmyfcFJeO7kgADHXCLb3gqYThskpFQSqf7Ycz/s/+FEEs9I8d7QBN6k11A
	 VaAoPgvbIMradB5NqCpNOedsxMcO06rHV1KIPJdqdHylpI+abGpiR+sSj2j9y7ogFApR8
	 6oiYEHPKVvc/NCojXFbkHGQ81OScgqfu+A8RHXTvAoaD2YXWaI0Zeb+FG+V0T+nAaVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oZ5EJ1uoZgGPS/Vzzup9XP5fJBnyALlohw5LFUz07AA=;
	b=HNnoaiAS1uEeKleCJzkDriK/pZ7dF9+si2IuJPwOVW4DbXH7+eBTkR5lEReYDGQ+7wGV
	 CaLSsg4qOCEGj3BgaP+p5VHbiDtFZ8UwGSlYQmGMlZJIURU2dRtZOuy/GTdl2sKQ+H05f
	 Fsr4Verl5OlTHbuQHK1SzZgdE6dkf/sM+9nkCl2H0jpU4QuluTORYdDGl5HYaGv17lrpn
	 MSbZRthCBueplHRrBdNABmg4jqguIUT3qd6buF/6xLISDQ5bfRKG9fOYVYUwNAK1jyNWz
	 OG9TmEVv30J5I1kGUZMKUWsKALeXR8AvtTzHMoWeaUMP2kigQLUcTBY5vKKGyqW83AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6lY0OTj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D085B606A683
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 12:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D085B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6lY0OTj
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c559e9bf774so671212266b.2
        for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 04:25:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798460727; cv=none;
        d=google.com; s=arc-20260327;
        b=AIaQEfN9INWcKL0NT/FaK8WjoCxNFevXYIameVPDeegy7IWZXApwVPELvIAkViknct
         +hum8JocoJvuM3yz96/SHi2W5MEk9gw5uq55E8Tqg7Fo9rpjAcmTb560+4+w34nKkYaQ
         qIuXUpRkBpcd6TgrvtHIDpxbm7dJb+lPhYJJZJkVA+24Wt43hArPDsMKWBYXnc68ECgx
         GkySv7cPHg2Ewc8s7TNx229ZOL9HW0G4ONPdmMavknu8k2ShD0WQKk+Cxwdcdww7cSkx
         L8rfQbzjFOjtA2lXiiOe7DZJaOZ1Tl/BWT0kYdqg1BZECGsAaykaekPM0o0V2ZSQAqJo
         037g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oZ5EJ1uoZgGPS/Vzzup9XP5fJBnyALlohw5LFUz07AA=;
        fh=Uj4rGgW+v47Qi/4950ZQrbXQD0dVbNddDmRhzGgNh/U=;
        b=pnA49S4/Suge7hsXxTOSljVHHTWKbz3lGJr3cx9wqzNT6siiQr7xxWa74IG1PN/EMI
         AUIm8ExiqklcJ1IMxm06CS6i4d9Xohs0MsRo3blQ0I7e229Brsl2i7yMiMls6LVOQhpF
         D0yXaH9tBlrJ2Vzz24J4hSdCyAZxe88X4/ZGYVW1yvG2YDjrmQRhrmVad8xp15t2Ud1S
         P6OB/ABLXIGlRKy13DFwwFS/HWD03NCU+qZqf1PP2wznsrMwvcHKAtnW9ZgFI9oc7bYL
         vUuYoJO9KPH5WFmFs41lYaS/7abDXgJg6vv2VTMyVEFqYew5tk8rrgmTV+nYr7v9QEyb
         40Bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460727; x=1799065527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oZ5EJ1uoZgGPS/Vzzup9XP5fJBnyALlohw5LFUz07AA=;
        b=Q6lY0OTjkfgYBgBvMet3OfTjgKz2Gi32tnTlYHDQ9OOGip8PAAOqrd6guA/nysAZWb
         6pajaUZGtcfZHb27YzbP0D0d+v8V0rfBIbpbZ6s2rGPeissrJNr/wq7uAW8sLfazQnF6
         XLz8vKZohBP/hW40MKf/JYoUl9iKs5CjxG7LshPi3I+CBge4NAgqZ8wvRwB60eoyOZ3D
         oKBowezefgnihH8ny+W4WpXVvcVJkun6fp5bxyIWQMwpVur/vwA9FFy6Qz2si3wvtgQM
         sm+JiVI/afFtrHIx/Bi9W2owklW7eif+jZrn18obeU/66ecjcZ5P/5daHQYvjJwYmrrA
         Fdyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460727; x=1799065527;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oZ5EJ1uoZgGPS/Vzzup9XP5fJBnyALlohw5LFUz07AA=;
        b=PPYXu4xavclxlK2oIscD3TILQ868sEch5U38l4Vwfx4TQC0oRvTybwPWye95EWVbuR
         InWN4Zg4ITosjxrLKlNr0eAFOHEzNJwpyclC4fA0K11YPTmR9V1HvzjY0tIEZUURIvLZ
         1deRjkl7dyQKqLrxxEa0VRS9vuA+8pQm9hrwAxTUEmjCHVgXw2WfmziYfzTYPSuIsQdq
         R4iLs2YhangSiEFhUa/YY0AgBLKVRb5q3TiMcRjaSI6E6+TJKG3XrPAZSqhKAu4TLA1b
         Dm70RQGeZIo499IqjyutWz3iBY/k6vIS8PCOsxBplPNdh0sIulFh1z+kAk6MF7B63DOy
         my3w==
X-Forwarded-Encrypted: i=1; AL+hErH+dxnfeM258dFHj9jei5Afx7mGuDvB/tJx2bPa++9LXnrMmbarn+7K5QOozEffORy5MkuXnuaO/5UCemxk2GkMEajL@vger.kernel.org
X-Gm-Message-State: AB4q+uEWpxSzmK4/pfDWKjGM13DN4ecW2qiyWVBmSUagdASGRO842keS
	TyIY73O3Fw0iCpBBNdxBCz1CoURuSB8OqhN7eQqLiCeBKllaUUfiIHx6Xx/S/Uj0+F3x1KCSgmB
	tT/YYlQ3fLXot9q9fjobfpmk6/10LsqY=
X-Gm-Gg: AZFdTZfz8bHczNyKn+E9UgRpio9ESAjEzTIpkqrgiPfpwFw4ZUHpA0XDMbdgKnGuzus
	ZWXspbnmfBJz0TaX6dFGhnIgc7ZEQGpNwk2UvPXBuBurgcl9q0jcHASsplK0FIFUTLpSUr1xalR
	Jd/iQ0VqF92ubC83OE1DlStNFNbZCILZQ29TOqF5ZcGsk6FKIhvjgL45j1TG6EE/98EFzGGS1JP
	eDo3FgOz7ohFTyVE1Va24o5AxWvoPkR6o+7DNlwCwjtiSJy3avWICgSdYTiFK4mpiWpi0//3XV+
	0AUtDDQEftIARGcyieOnb0jmxaYbkoZ2oXztu32dqC5d536AG++82IgQU+QZs+FTbx0lHL5Q01C
	wlxBSkPfwth0iELXuWmnZ78r2TANulSNMfwObJ9vMuRD5hvYK3ptA9VwqKG1MtmZLlQPeSflqqx
	//S1iyAsMoWjGZWFjur1TfzlzlD2bLrDEY13auJdcV0tyB
X-Received: by 2002:a17:907:3f8d:b0:c4c:eb16:4014 with SMTP id
 a640c23a62f3a-c59ea5e3064mr1088621666b.1.1798460726691; Mon, 28 Dec 2026
 04:25:26 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222165040.276740-1-punnaysharma805@gmail.com>
In-Reply-To: <20261222165040.276740-1-punnaysharma805@gmail.com>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Mon, 28 Dec 2026 17:25:14 +0500
X-Gm-Features: Aa3M54qRfBoOU6QPMq-aBZAspHg0czD4io86vynTp-UNKmuWmct3Ez9a_KlkhKo
Message-ID: <CADqcGBntLeruJHDwDOSoZ02VTeSQgW9Z0ToqCuopkVmU=Zd7_g@mail.gmail.com>
Subject: Re: [PATCH 0/4] platform/x86: hp-bioscfg: Fix memory bugs and a hang
 on unload
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, endrigo.pinheiro@hp.com, 
	filipe.rodrigues@hp.com, zhenwenliang@google.com, linux@weissschuh.net, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 10:20:36PM +0530, Punnay Sharma wrote:
> It was not tested on HP hardware.

Tested on HP Laptop 15-fd0xxx with the driver built for 7.3.11. The
auth_token leak is gone, and unloading during writes does not hang.
Password, sk and kek writes were not tested.

For the series:

Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Tested-by: Muhammad Bilal <meatuni001@gmail.com>

Adding Jorge to Cc, please include him next time.

Muhammad

On Tue, Dec 22, 2026 at 9:51=E2=80=AFPM Punnay Sharma <punnaysharma805@gmai=
l.com> wrote:
>
> There are three memory bugs in the Secure Platform Management and passwor=
d
> attributes of hp-bioscfg. The auth token can leak or be used after it is
> freed, the password can overflow a buffer, and the sk and kek keys can be
> used after they are freed. Most of this happens when two writes run at th=
e
> same time. Module unload can also hang if a current_value file is being
> written. Only root can write these files.
>
> Patch 1 fixes the hang. It has to come first, because patch 2 takes the
> same mutex in more places.
>
> Patch 2 fixes the races on the auth token and the password.
>
> Patch 3 fixes the auth token leak.
>
> Patch 4 fixes sk and kek, which Zhenwen Liang reported.
>
> All of this was tested in QEMU with a fake ACPI device, KASAN, kmemleak
> and lockdep. Without the patches, the tests show every bug that they fix.
> With the patches, those bugs are gone. It was not tested on HP hardware.
>
> Report: https://lore.kernel.org/20261126023542.4161884-1-zhenwenliang@goo=
gle.com
>
> Punnay Sharma (4):
>   platform/x86: hp-bioscfg: Fix deadlock on module unload
>   platform/x86: hp-bioscfg: Fix races on auth token and password
>   platform/x86: hp-bioscfg: Fix auth token leak
>   platform/x86: hp-bioscfg: Fix use-after-free in sk_store() and
>     kek_store()
>
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  3 -
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  2 -
>  .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  6 ++
>  .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 61 +++++++------------
>  4 files changed, 28 insertions(+), 44 deletions(-)
>
>
> base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
> --
> 2.56.1
>
