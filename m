Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230503;
	b=f9nl8f5ISL6qD2KI1xUhRZNJHNDoBPuW+eCVBTiOeEq0+EV96wOlQ61w19Ulsl9GG9py
	 KDoJ4xbMJF2d1TcKEKBtQMg81EW6DQut8l0fKEmlKFh7wo5H5d2d8aqlVNc7+EqnPO4Bu
	 zO0ovAA21P0ycrSDzVBZD+MwRQ5w/i7JOFw66fuKSSxTKtlstFAturk0zSXPOT4eU2cCS
	 HRmYaLeaKN9ea7lqQudqQBRenqmALmwxkqFkYWc/lY2/34thJZk98yc40YFGSSi82bh2J
	 30i32CYxgJSwgPri2SHMLS2TpIHCVwOJu+tj2R1Pw3qw5xLZN1VhV4INcRIXQOF7GEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230503;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J84X0aUK4moH0ZAexioShORa63kz3Hf329yNIM0z+3k=;
	b=NdunsWLCKGuChm+1APuMyLGIHzndBEoxBtMU3T3tQFNFCNpZikostEWtHVpY/V17dJd/
	 8fu47aWCtS7IHkEYgBDMXfpmVBofMbvDMNSospRD27oJPRW0IJIDKkW6gnkEuRvKfY165
	 NS4+M5ET7aFUXReVQ5Lz0fGwsFgMvUrhPvTyEgCnPXkKskRFaoofJHC0as6HCNct6QWFw
	 4Y//WVq1xp49d1WcSRbIYyJ90eQDznHpbSkA6cuQJHY+o5zCN/+ZKbDO2DGJ2h9KJijoY
	 i62u+RodToK/aimLyoWpc7npw/AhMgCrQL7eq3QUJSiC0kaMBu38uaxSmf1Yj5hg0QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0VEZr3W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D9C606A327
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 16:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0VEZr3W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E87441F0089A
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 16:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230502;
	bh=J84X0aUK4moH0ZAexioShORa63kz3Hf329yNIM0z+3k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Y0VEZr3WtK4CqllTf3Dn2Lcufgaup0j2IiGubO9VoA604XM4keSN74qA3kQNbBBzy
	 4XdrS7lYOcGhzf7K7Y2ZVmFde52YleUBPFM9Iifl+atzYspaoD9cb13OOAwr+9FiZM
	 xeqzhAI0dk65vwMeOtQyOxpi56zJC1zY38443AgMnXG1CwtHtMLl7D3qWN3m69iQjZ
	 4W8K205LTvn0rbolgwVLWF1wZIrOU24bjpm2xBS86BACPLDgljonY5KQb8jfLSZRmK
	 YyBnBzsC+Sn07hBSHga9vBOx5paTHYjmK2OhcZCq9zzncxPJKkWS5xin7Vjqp/7cvm
	 VT/yM7hyYjyYA==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so10911468e87.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 02 Dec 2026 08:55:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH1nKqDFjbkHzmw073QMJDBXhu3J6aVSW7SqzlwUL5+CnY7HHsaK5WZyI160g67DmxXZBeY4GVSU2KcRXjtJZFnd3CH@vger.kernel.org
X-Gm-Message-State: APuU4Z9CgObKDXb1cwdnUz8eQSHfAcHhjL+RO9jezOjMwCsPgT4sz/Ls
	AAgvb7Ft+DHKGAS4IQUJpCN0VszOvryQ3owTespe9R6PDhCPcrlBJJ3rR2TgRJGk4lYxX4+wW/N
	Hi2a3qqxeKZd1YZqQgC3J1m5RFpkULIA=
X-Received: by 2002:ac2:568b:0:b0:5c1:57dd:513e with SMTP id
 2adb3069b0e04-5c357b250bfmr3588242e87.42.1796230501337; Wed, 02 Dec 2026
 08:55:01 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202031233.171555-1-linux@slensky.com> <20261202031233.171555-3-linux@slensky.com>
In-Reply-To: <20261202031233.171555-3-linux@slensky.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 17:54:48 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hUT4r6ccCDLEkeB8EUw+L3duTPynex0OZ-t4R4gqLzRg@mail.gmail.com>
X-Gm-Features: Aa3M54ohpHH27MI-gm9PB2bBfubRfBtMjY2Ny1CQFsddvCeODwA7__hW6NNLkvM
Message-ID: <CAJZ5v0hUT4r6ccCDLEkeB8EUw+L3duTPynex0OZ-t4R4gqLzRg@mail.gmail.com>
Subject: Re: [PATCH 2/4] ACPI/platform: Add MAX98390 to serial-multi-instantiate
To: Stephan Lensky <linux@slensky.com>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, Mark Brown <broonie@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Len Brown <lenb@kernel.org>, 
	Kevin Cuperus <cuperus.kevin@hotmail.com>, linux-sound@vger.kernel.org, 
	linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:13=E2=80=AFAM Stephan Lensky <linux@slensky.com> w=
rote:
>
> From: Kevin Cuperus <cuperus.kevin@hotmail.com>
>
> The Samsung Galaxy Book4 Pro 360 (NP960QGK) describes its four MAX98390
> speaker amplifiers with a single ACPI device, _HID "MAX98390"
> (\_SB.PC00.I2C2.MX98), which has one I2cSerialBusV2 resource per
> amplifier at addresses 0x38, 0x39, 0x3c and 0x3d. "MAX98390" is not a
> valid ACPI or PNP ID, but it ships in the laptop's firmware, so list it
> with the other non-conforming IDs.
>
> Register the "MAX98390" hardware ID with the serial-multi-instantiate
> driver and add it to the ACPI scan ignore list so that the ACPI core
> creates a platform device for serial-multi-instantiate, which
> instantiates one I2C client named "max98390-hda" per amplifier, instead
> of a single I2C client for the first resource. The amplifiers have no
> interrupt lines, so the instances use IRQ_RESOURCE_NONE.
>
> The ASoC max98390 driver matches the "MX98390" ID used on Chromebooks
> and is not affected.
>
> Signed-off-by: Kevin Cuperus <cuperus.kevin@hotmail.com>
> [stephan: moved the ID to a non-conforming _HID section]
> Signed-off-by: Stephan Lensky <linux@slensky.com>
> ---
> The scan.c hunk conflicts with commit 7a3eb8c45ff1 ("ACPI: Use named
> initializers for acpi_device_id arrays") in linux-pm's linux-next
> branch. The resolution is to add the entry as { .id =3D "MAX98390" }.

The change in scan.c is generally fine with me, so with the above
taken into account

Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>

> ---
>  drivers/acpi/scan.c                             |  2 ++
>  drivers/platform/x86/serial-multi-instantiate.c | 13 +++++++++++++
>  2 files changed, 15 insertions(+)
>
> diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
> index 9218264f8da1..88fc8de61690 100644
> --- a/drivers/acpi/scan.c
> +++ b/drivers/acpi/scan.c
> @@ -1835,6 +1835,8 @@ static bool acpi_device_enumeration_by_parent(struc=
t acpi_device *device)
>                 {"CLSA0100", },
>                 {"CLSA0101", },
>                 {"CLSA0102", },
> +               /* Non-conforming _HID for MAX98390 already released by S=
amsung */
> +               {"MAX98390", },
>         /*
>          * Some ACPI devs contain SerialBus resources even though they ar=
e not
>          * attached to a serial bus at all.
> diff --git a/drivers/platform/x86/serial-multi-instantiate.c b/drivers/pl=
atform/x86/serial-multi-instantiate.c
> index ffec4f0a4992..f958136beb16 100644
> --- a/drivers/platform/x86/serial-multi-instantiate.c
> +++ b/drivers/platform/x86/serial-multi-instantiate.c
> @@ -409,6 +409,17 @@ static const struct smi_node tas2781_hda =3D {
>         .bus_type =3D SMI_AUTO_DETECT,
>  };
>
> +static const struct smi_node max98390_hda =3D {
> +       .instances =3D {
> +               { "max98390-hda", IRQ_RESOURCE_NONE, 0 },
> +               { "max98390-hda", IRQ_RESOURCE_NONE, 0 },
> +               { "max98390-hda", IRQ_RESOURCE_NONE, 0 },
> +               { "max98390-hda", IRQ_RESOURCE_NONE, 0 },
> +               {}
> +       },
> +       .bus_type =3D SMI_I2C,
> +};
> +
>  /*
>   * Note new device-ids must also be added to ignore_serial_bus_ids in
>   * drivers/acpi/scan.c: acpi_device_enumeration_by_parent().
> @@ -427,6 +438,8 @@ static const struct acpi_device_id smi_acpi_ids[] =3D=
 {
>         { "CLSA0100", (unsigned long)&cs35l41_hda },
>         { "CLSA0101", (unsigned long)&cs35l41_hda },
>         { "CLSA0102", (unsigned long)&cs35l41_hda },
> +       /* Non-conforming _HID for MAX98390 already released by Samsung *=
/
> +       { "MAX98390", (unsigned long)&max98390_hda },
>         { }
>  };
>  MODULE_DEVICE_TABLE(acpi, smi_acpi_ids);
> --
> 2.55.0
>
