Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796513507;
	b=dFRBp0oY+E2QN61vQVl3BxtnLCQ39YX/lL/+RZk8euVDVlftb4NBXopzBqfIjmuihz/X
	 jCfNhMx+8W/wB54HXI5Gv/MvjrSrRSBrouR22+oPbOoO6E6bwlyp4/OHuX2pSMOe/x0Fz
	 ZlpllmpSFEfQoBIqOziG7C7/CocLXIS++tNjV4v4BlDqMiBwg+m+JcQDHXz5AbxEIzI0A
	 vY1VlYxqDxu7Ux+5/dt2GF1hLA0K1eDnAA8D8eXKZZWaX0xDcOwhOXIncfnlWvEFqt2Yb
	 fTNIL4sX0J7pYPLTdUD4fmMFFGDhg6OKh5l9Wyb3V8eIz5KDcHX40towAuMwgSGEyng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BHrW8+vRwsHYQAlvmobcJ0sU1XU8/SyWfNnaeUuk8hU=;
	b=hZdTY8jv7J7jCLsEbCcDtviNhaiHBQZJiAQwJpPQMXk/kx8cRddjyFhHmjGHhzqx1abx
	 P1O3Q+GWJfBJOpRDlx6DE4bgYb2PACcLTIo7TOgonAPkNEyRYLXCqodxT2TiZU9RwDD51
	 DY3HnnI4jNuTV3YLIr6RL0tCHj5cRcPXaZ6SDSpf+oFHCKtg9j/J8xfJpgH2NS5AFXn9y
	 nhzVh/MsSRyuSeZ009/Z7NJp9kZMqkUveO0d9hgiNQD+4jkoHyrvDVwIAKYOMngBPsagz
	 4okX51G4xMP+eYRb53Q+x21WwKADAeVgrc3thVlAbACriOS33SkYJ0NdhPriK16seAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIqHkqBb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7818F606A322
	for <platform-driver-x86@vger.kernel.org>; Sat,  5 Dec 2026 23:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7818F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIqHkqBb
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38747f42472so3488404eec.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 05 Dec 2026 15:31:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796513506; cv=none;
        d=google.com; s=arc-20260327;
        b=D/Rh/lm0EtmQS7kkhe2Gz4qdISZZO9HG9rTbf48b9gdap9MrMWYU7yqdzTKgvxglKN
         UMbAeVywr+ezhF5NeGvg6yEOHnSjPd333O7abpNfXvdHeL41T4bOQoqM2r5MoCNDLg69
         e6nRmB4lDpzL0IhhSECJ0zalNO/TGnyXMcjVOukg/jJOmFkfpN8H2acST6Ks6sZ0ZgLH
         S2l98LMdt7xq6wLAihIaw/m9QaiytDaIbInyFzwRd2Liw2b1MAdRyG4kChu/Ru8cG4CR
         kh/SHehf8m3dPsAPZo02JreusDus90E43DLdvW7xmhkKN/2StUfoWFq0lHhlpVdo2r2z
         p8vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BHrW8+vRwsHYQAlvmobcJ0sU1XU8/SyWfNnaeUuk8hU=;
        fh=/BHwfTOlyOQ9kaeneE3ExZ9vJK4RGLvafZsEbEigIow=;
        b=TOlaI3iSIEwg9mJT4UCJsvAch2mwwfFgV7+S0stPo33NctQt+/BQ1fhIFu9gfc3uIi
         Bt+wci2mTbfBjpWcW1cDKeJSEuFE9ds+1srRCJddBqu9TFg2hcyK5ZLrViVxbxbHx1mZ
         4buf7IFpV6aiqs5zoxMoXP17aM4GcmMjoVM7343BUFSFsu5f/pIO3aKVn7nSXemLphS/
         M35tNaqQCd3rSBNzITvmNtcN3II554+UcYnJg7L6pm3P5ZY/K4kISHxJEa/b0YtFkLxy
         WGnTHRcwRH8ZUB2WvrzY6ka8yBwiMWHRa6MCq08qhVGtBb27oNRAiJutNL2xQmWMqK+5
         5J7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513506; x=1797118306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BHrW8+vRwsHYQAlvmobcJ0sU1XU8/SyWfNnaeUuk8hU=;
        b=QIqHkqBb7H1OUI12tBJNn8ddBG8xw6M0pWeaygnApkwYWPmz73AZMj88iHPO0LkhSq
         bKR1D4PVwAW1cimoupkkMFTPmtAuO6UcF0YEKQOCWnSiNAVB5j4meWPfvQP+t0h6Exxt
         mL4yo0gHbCeTn2WC05UQ0JT2TOotUC/rHh6wQqOIp3ssGzD7lmaYkIaZ93VPB1KWsUx4
         sQ0yzORagn2loXWfB8FODgeiwAlRzvCqI7IDMGbxYjt7gfNcciz3g5oGc3d2RKApddwX
         fDbNbC/pMgJh1ilXNPp9PfqXtywdcu8tzJXHBrhDYWk1WBftDOUz4YqpA02ctzKL/9iu
         AIoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513506; x=1797118306;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BHrW8+vRwsHYQAlvmobcJ0sU1XU8/SyWfNnaeUuk8hU=;
        b=OVsoQOrw3INBpo1HvacFlYFIbhba7rLbV0wSXJOrSe4w3VVOLK66IQoEr1HcfRQaHq
         1VIia0I+oHa9tJVkOq8W9lePR0dJyNJSQYV+WBM54IFumuIlLe2f3ACh68ySR4olRFaX
         705llV0b1ffLgSFGIYd4rSIwvKxlpoTAvb4AI1ulP4RR2SZoXRh7xYIbB7dMD+xY7QBd
         D+eaCTOxRmhio5R3ce8CzEIf37uOmYl1SuMWBhAqIwm53MNTQLeXwfZZVxkUdtOqZmKx
         V8fzoluwqwhW5i8bU0dChP0O/HnZF+8iWMOeDOAPBCESdOSA/tfBEGxAF/cGqECvj71R
         d6kg==
X-Forwarded-Encrypted: i=1; AL+hErHqo5btxzgf1nUjSvyUxEXipsBayCYhzM6jSVg7ewuoTmKY3+Y/5m5T9JNDj/3pkv+FlRC9z97mZHuZ8CpOVPY8NiQu@vger.kernel.org
X-Gm-Message-State: AB4q+uEy2cPnsNZ81INGkVTI48sYUPvCP3RHtpfpSX5tDUnrif3kyk0a
	hHiLfgC3Is0HzA66mQq5aUZM7ZBCS6eyGtcRq2CJaEMzShOkca6gnvVDA13Ye5aEUryQM0kboME
	sqfe0hl6kNQrKvXy3/+raAhHwJoXLuMo=
X-Gm-Gg: AZFdTZdmu81vJsOEUW9XgETnnILFs7CymIuskbo46ae0IrgLEl1wj0sCkVkw9EPm5EY
	EqtqhGlMRfbyrQN5AlKgBufUMHYQlzQ4ee+jyaHIDAt99hrfN9bOnlaiegNOjGZtGFdh0ClKKx7
	EsYNvRJqmXf29/SonJBoijDormPacDpP1/yTLSf7Kk+T9KyZrewr4jk35lhh4v7i+VswH9OxRXP
	t5DHK5XlyFqfrJYG6+DCPbkXpj7d+T4iSuiPKqVCML5LUFuyUBkPbZxvRV0aqWMzNuHtQ00yoKD
	Rq5SVXGUNVJ+lGEx101JYoBtELsUxYihYsBAYEhy6BylMtf4SXGplIV71sGlueicHPrkbgSOlFG
	Fo/VnNCgbVKMahHlivQEaJlapZF3XxeSpSwRyPot80eEBqG9eEEdKggn6+Pu9eKZwNMThU4S0Sy
	+o8nHrBcravchTGhta4N4=
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id
 5a478bee46e88-387702af275mr1440205eec.18.1796513506336; Sat, 05 Dec 2026
 15:31:46 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123210554.3357528-1-renan.biegel@gmail.com> <11d93fba-fa2a-4526-ab57-c2af38917235@gmx.de>
In-Reply-To: <11d93fba-fa2a-4526-ab57-c2af38917235@gmx.de>
From: Renan <renan.biegel@gmail.com>
Date: Sat, 5 Dec 2026 20:31:35 -0300
X-Gm-Features: Aa3M54oKL1wdFJ7a7_f-PJeVs0nWR3caTcF0yAkKqk02QQtnNCFG-RV3AtIybn0
Message-ID: <CAEg6t6fg=PrcVvOyzd+L0pS3ei=CaHNqkgSn1XdM+f1anG7qbg@mail.gmail.com>
Subject: Re: [PATCH 0/2] platform/x86: uniwill: add read-only WMI EC backend
To: Armin Wolf <W_Armin@gmx.de>
Cc: linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
	Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Armin,
Understood =E2=80=94 dropping the series, I'll mark both patches as superse=
ded
on Patchwork.
One thing that may be useful for Werner: my A62 LIV has no INOU0000
ACPI device, the EC is only reachable through the AcpiTest_MULong WMI
interface. If his series targets that path, I can test it and send
back the readings. I also have a working read-only regmap over that
interface plus the DSDT/SSDT details =E2=80=94 happy to hand them over as
reference if it saves time.
I'll keep an eye on the list.
Thanks,
Renan


On Fri, Dec 4, 2026 at 5:40=E2=80=AFPM Armin Wolf <W_Armin@gmx.de> wrote:
>
> Am 23.11.26 um 22:05 schrieb Renan Biegelmeyer:
> > Some Uniwill-based devices do not expose the INOU0000 ACPI device, so t=
he
> > in-tree driver cannot bind even though the EC is still reachable throug=
h the
> > AcpiTest_MULong WMI interface. This is the case on the Avell A62 LIV us=
ed for
> > testing.
> >
> > Patch 1 adds a read-only regmap backend over that WMI interface, makes =
the WMI
> > driver instantiate the platform device when INOU0000 is absent and the =
EC
> > answers a test read, and restricts the WMI path to the hwmon sensors (C=
PU/GPU
> > temperature, fan speed and PWM). All write-oriented features are skippe=
d; the
> > WMI backend intentionally has no write callback.
> >
> > Patch 2 documents the fallback.
> >
> > The series is based on platform-drivers-x86/for-next at 2268d837d and i=
s
> > compile-tested with W=3D1 and checkpatch --strict. Runtime-tested on an=
 Avell
> > A62 LIV (i7-10750H, BIOS N.1.02) with the same change backported to 7.3=
.5:
> > the driver exposes fan1/fan2, temp1/temp2 and pwm1/pwm2, with values ma=
tching
> > coretemp/nvidia-smi (3157/3084 RPM, 60/56 =C2=B0C, PWM 102).
> >
> > Tested-by: Renan Biegelmeyer <renan.biegel@gmail.com>
>
> Hi,
>
> Werner Sembach from Tuxedo is already working for full support for the
> WMI EC backend, so i suggest you drop this series and instead wait till
> Werners series appears on the mailing list. This way we can enable full
> support for your device.
>
> Thanks,
> Armin Wolf
>
> > Renan Biegelmeyer (2):
> >    platform/x86: uniwill: add read-only WMI EC backend
> >    platform/x86: uniwill: document the WMI EC fallback
> >
> >   Documentation/wmi/devices/uniwill-laptop.rst |   8 ++
> >   drivers/platform/x86/uniwill/uniwill-acpi.c  | 138 +++++++++++++++++-=
-
> >   drivers/platform/x86/uniwill/uniwill-wmi.c   |  76 ++++++++++
> >   drivers/platform/x86/uniwill/uniwill-wmi.h   |  12 ++
> >   4 files changed, 225 insertions(+), 9 deletions(-)
> >
> >
> > base-commit: 2268d837dea13a78639fa3dad60472bb67478709
>
