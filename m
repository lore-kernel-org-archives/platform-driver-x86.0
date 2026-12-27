Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798386267;
	b=NfsFe7bA7bvi53VKwY95OV059ZVXGBcGnzkYMR1Tbqo7FcduRh1iz+2R5BnLsDtvWESS
	 zpUMNDh4I5HuFbCUfMEsBxIXLtmuAI12XsD8Kcxgis6bV3qYb55+idHk1O46dZ1rvUyws
	 fogYZP7K46eGXzAbvGnEIHAs9a98rd4vuW7SfJyAedJ9pf1+019TpZhRmw/lzm3fe0Mb2
	 Kdi5xLDCG7UNRVoDKqXEi66+KIp9QlrtTcLX5QSoU7EiyC0ZHqHbR5X0C7/51eTda4cPn
	 Wm5EJOGWMA9oyswOunBvWU1741gmmT3cPNhwnb7RtlsNRsh5E3a7M6BXDd2u3PdrM6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798386267;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=YlRLwjr7vrt8dt5S6cUzdhiXLiID0pI8OeI73HsePQ0=;
	b=wnmmxf1UFui4cgD2Plw+2OAnjguuhL4Jg4IDzPm/E2UwIIyvsoCx4a3GQJOa2ER13IPj
	 AGHQxB5/GyBcsnaGVLZp7chEHNOhEJub3uwFvtsLU6A26XnhsTO8oSlNuP05R6UkUpT9L
	 N/kzjaSKc+QAbqNEDd37X4n2jqxMgVq3OXjFTtyFz3Qe8x5qhsX3eAeUVLyJARxspMpU+
	 kQieR2nVoWg2IYq1anA+gIAzxHSi81H7UvLlYQrZhTt3ZrReQCDQlA4OPMsiasHeVQAvt
	 DWjy40AYe6M4E1lUJvnkvtpmiMPv5YHEMMnXt5blLsiX8sVjIiu9YLLAoFTizwlJ9tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=E2MdnhwI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C36606A31A;
	Sun, 27 Dec 2026 15:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=E2MdnhwI
ARC-Seal: i=1; a=rsa-sha256; t=1798386194; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=AhEDH5erLKfNsqe+9Ki6mcHuZMOPEqQFdXQUYvgc2MEkMwqEJZOD7ooSI+vP5dOgYX3CYrYVY8AK+fxOe0NQymvJOBsMIFRrESwfyzhcJ7+0KoE5Jw1rHcFd3u+HSfDbuo0FwPtHNnCuUg+0PFzt10lUCI/YbwOXXFqND5LVxqM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798386194; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=YlRLwjr7vrt8dt5S6cUzdhiXLiID0pI8OeI73HsePQ0=; 
	b=j8Oi09uqZ+i92uWmMnkTL49Lt9c1VrOihiPSO35jco92Y/Lb6sLXmU+6dLuyvrRJWVcpWgAQFdD+vXMYwe3OkYzNymXNrQmxzEJxTvrISYgytdh8cKco9eOpbb4/ZCgAsGJ3hgaDOLPHazhethKR46jEVjnQtYtaGjH+34WQZFE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=E2MdnhwII+79jKE3ItLrOGjBukT7i+cw1fmJooJAUc6wHjdAu0BCzGILTTAcW/Bkxrw6D1KzP6Z78KoskgkqOLtX5Cp79BAP/fHWEGM0rj29O6xW3KRBPhufyf1BMwVu23kber4OlTZ4e2p88uFr2HjDuJPxeTXesZJ+5yi6z3oNH2m0WIs715J5ZWs1+3MBmXvLOrdOf/1WhtkFVvxCGFSw3REN73YQe+0F5uVx+QJpet6mwk8IAqTJfxmmHF4tB80BYvSlrsbFdMeC4hD1/sjp1YpQ6oWo2pKDhLSOGQhxdrY4i80o7ibBPgtawzQof3zOuSmsUM1QQcnYETYbww==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=YlRLwjr7vrt8dt5S6cUzdhiXLiID0pI8OeI73HsePQ0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798386189512401.0888295594392;
	Sun, 27 Dec 2026 07:43:09 -0800 (PST)
Message-ID: <d4750cdb7bb18ab4b03266fc48e4f723a6c1fb79.camel@rong.moe>
Subject: Re: [PATCH 0/6] platform/lenovo: Enable ARM64 builds and Lenovo
 Yoga Pro 9 15N1X11 (83SR)
From: Rong Zhang <i@rong.moe>
To: linux@how.dk, Sergio Melas <sergiomelas@gmail.com>, Guenter Roeck	
 <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan	
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Mark
 Pearson	 <mpearson-lenovo@squebb.ca>, "Derek J. Clark"
 <derekjohn.clark@gmail.com>,  Hans de Goede <hansg@kernel.org>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, Ike Panhc	
 <ikepanhc@gmail.com>, Henrique de Moraes Holschuh <hmh@hmh.eng.br>, Jackie
 Dong	 <xy-jackie@139.com>, Dave Carey <carvsdriver@gmail.com>
Cc: David Cemin <dcemin@nvidia.com>, Vladyslav Karpenko
	 <karpenkovladyslav227@gmail.com>, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org, ibm-acpi-devel@lists.sourceforge.net
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sun, 27 Dec 2026 23:37:56 +0800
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

Hi Peter,

On Sun, 2026-12-27 at 16:21 +0100, Peter Favrholdt via B4 Relay wrote:
> Now that ACPI_WMI is architecture-independent and ARM64 FFixedHW FF-A
> Direct Req2 (offset 0x2) is in mainline, move the architecture-independen=
t
> Lenovo ACPI and WMI laptop drivers out of drivers/platform/x86/lenovo/
> into drivers/platform/lenovo/ (mirroring drivers/platform/asus/) and
> enable platform features on ARM64 Lenovo laptops such as the Lenovo Yoga
> Pro 9 15N1X11 (83SR):
>=20
>   1. Move drivers/platform/x86/lenovo/ to drivers/platform/lenovo/,
>      keeping x86-specific drivers behind X86_PLATFORM_DEVICES.

+CC David

Please see https://msgid.link/20261218211519.1993558-1-dcemin@nvidia.com
which moved some lenovo drivers to drivers/platform.

>   2. Support the IDEA4003 ACPI VPC in ideapad-laptop (80% battery
>      conservation mode via GBMD/SBMC=C2=A0
>=20

> and WMI input switch events
>      including SW_CAMERA_LENS_COVER).

Ditto.

>   3. Add IDEA4003 to lenovo-wmi-other's battery hook deconfliction list.
>   4. Add an 83SR DMI quirk in lenovo-wmi-other to expose read-only fan1
>      and fan2 RPM reporting where LENOVO_FAN_TEST_DATA is omitted.

+CC Vladyslav

Please see
https://msgid.link/20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe which
did the same thing in a generic and robust manner.

>   5. Probe current thermal mode in lenovo-wmi-gamezone when SMARTFAN_SUP
>      (0x2B) returns 0, enabling low-power/balanced/performance profiles.
>   6. Support EC-managed tristate/auto WMI keyboard backlight OSD events
>      (0x40..0x43) in ideapad-laptop on 83SR.

See David's series.

>=20
> Signed-off-by: Peter Favrholdt <linux@how.dk>

Given the mid-air collisions, it's hard for the maintainers to track too
many correlated series. I'd suggest you wait until the mentioned series
enter Ilpo's tree and rebase your series then.

Thanks,
Rong

> ---
> Peter Favrholdt (6):
>       platform/lenovo: Move Lenovo platform drivers out of drivers/platfo=
rm/x86
>       platform/lenovo: ideapad-laptop: Add support for IDEA4003 ACPI VPC
>       platform/lenovo: wmi-other: Add IDEA4003 to battery hook deconflict=
ion list
>       platform/lenovo: wmi-other: Expose read-only fan RPM on Yoga Pro 9 =
15N1X11
>       platform/lenovo: wmi-gamezone: Probe thermal mode when SmartFan ver=
sion query returns 0
>       platform/lenovo: ideapad-laptop: Support WMI keyboard backlight OSD=
 events
>=20
>  Documentation/hwmon/yogafan.rst                    |   2 +-
>  MAINTAINERS                                        |  13 +-
>  drivers/platform/Kconfig                           |   2 +
>  drivers/platform/Makefile                          |   1 +
>  drivers/platform/{x86 =3D> }/lenovo/Kconfig          |   6 +-
>  drivers/platform/{x86 =3D> }/lenovo/Makefile         |   2 +-
>  drivers/platform/{x86 =3D> }/lenovo/ideapad-laptop.c | 131 +++++++++++++=
+++-----
>  drivers/platform/{x86 =3D> }/lenovo/ideapad-laptop.h |   0
>  drivers/platform/{x86 =3D> }/lenovo/think-lmi.c      |   0
>  drivers/platform/{x86 =3D> }/lenovo/think-lmi.h      |   0
>  drivers/platform/{x86 =3D> }/lenovo/thinkpad_acpi.c  |   0
>  drivers/platform/{x86 =3D> }/lenovo/wmi-camera.c     |   0
>  drivers/platform/{x86 =3D> }/lenovo/wmi-capdata.c    |   0
>  drivers/platform/{x86 =3D> }/lenovo/wmi-capdata.h    |   0
>  drivers/platform/{x86 =3D> }/lenovo/wmi-events.c     |   0
>  drivers/platform/{x86 =3D> }/lenovo/wmi-events.h     |   0
>  drivers/platform/{x86 =3D> }/lenovo/wmi-gamezone.c   |  14 ++-
>  drivers/platform/{x86 =3D> }/lenovo/wmi-helpers.c    |   0
>  drivers/platform/{x86 =3D> }/lenovo/wmi-helpers.h    |   0
>  .../{x86 =3D> }/lenovo/wmi-hotkey-utilities.c        |   0
>  drivers/platform/{x86 =3D> }/lenovo/wmi-other.c      |  29 ++++-
>  drivers/platform/{x86 =3D> }/lenovo/yb9-kbdock.c     |   0
>  drivers/platform/{x86 =3D> }/lenovo/ymc.c            |   0
>  .../lenovo/yoga-tab2-pro-1380-fastcharger.c        |   0
>  drivers/platform/{x86 =3D> }/lenovo/yogabook.c       |   0
>  drivers/platform/x86/Kconfig                       |   1 -
>  drivers/platform/x86/Makefile                      |   3 -
>  27 files changed, 154 insertions(+), 50 deletions(-)
> ---
> base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
> change-id: 20261227-lenovo-arm64-83sr-273ca5ed2904
> prerequisite-message-id: <20261227-ideapad-drop-serio-i8042-v1-1-b8424207=
e52c@how.dk>
> prerequisite-patch-id: 881c7e446cbfb8424951b20bec1c080c20b716c4
>=20
> Best regards,
> -- =20
> Peter Favrholdt <linux@how.dk>
>=20
