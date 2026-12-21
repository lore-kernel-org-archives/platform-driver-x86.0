Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891464;
	b=zw0K/kqM77n0V5lqnus6L/OylAooBYA720WeH5C+7BmXD7uYuHakXtrv8IifSSSKtyqJ
	 PzWT/XijcAsSjuXKjdsUqlQ7v7vmskt+YgcGEV2oQSvYwSSqPHEkjPKJkuRfqBfEmAioW
	 e+sfc+Q69P4CXY29EW68ffFKh3ttO+BeCLcyj3OSz1DzkfjYqiqdGsR5gMtHn0H1XVi2v
	 A9hBCzsvxP6qWc+zwn5nak0FvIWv9OMguplm4yqXGPrwdKpI4NDbo4RMnrMmpzPWmZC2l
	 4L9P/pbJ8r6PKzDciKd15HIE2wiDEdsHSlgb5PAYmwGu3jZRf6/6buxp3RcqWPnO9Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891464;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=RORuvigQe9N5ziLwpjj77poAnFd7UxrbEM5zJhRIThY=;
	b=InrAGmlbIOz9E0+oamaJl/zlBHOLpFZAg/TQKFzcGX0BHc61j8F05Mz80iAIeJRLqCHz
	 jGbhOvTXLZLyP8J57N77jEY2vqVcQWwop+pr26clWLqNpRT+4dNTx9vStl+sDsyfd4/mA
	 G2CS1zO8l9tTk0+JkilJ3QDORLsayAg/PHD4H11094OC0cWwx2bYVZb8vf3oqOpPkZu6p
	 vNlboz9w2BwrLHIsUJnAFnLHh6/TG0EQjG6ePMOkAfFdaog7c6+Yo5nr1Lw6KvTzqaXrv
	 yt24QNGoVpp8+b9JYf1kJmEDrZma6nbaLu6nZAkQ6hg4KUgo1k0047YsTM5Z70u5HIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QgzOmc2K;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B948A606A330;
	Mon, 21 Dec 2026 22:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B948A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QgzOmc2K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797891463; x=1829427463;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=RORuvigQe9N5ziLwpjj77poAnFd7UxrbEM5zJhRIThY=;
  b=QgzOmc2KtuBjf38zp+fd+0/NdYoLiyAZ+HPHqhMcY9/AiNQBDNqRj3Rf
   SgvQ+Lw62ZvsVnY6kiGGZ7MRVM6Na4xrbLlJ5tlWLjs5Y6Z6bOv1BpCdL
   vTnBTzIUCVFU06khzB8rUSlkAMbygggX+0CY/Hnz1ozCzMUJRmHQciPCu
   4J/6Q7/23ET7SHPW0C6QxlQAqXvmLZqyVBLNEF+YoyumkPWlem35kJoZh
   PZQE/dHpfhrS1i4Mf8Kcw64+1asp6YSXAbii65Na9dxCTQ3gqGC2uETjB
   t1F0c4mG/yM55s1aXbTDVuw4uWf5SZPpiRHGYUWM6E3LM6S/SpEKPg3ye
   w==;
X-CSE-ConnectionGUID: GYhwS/KXRhOj4R97F/VIXA==
X-CSE-MsgGUID: HIm5p6FARqi8nN44p2ocDw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6908318"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6908318"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 14:17:42 -0800
X-CSE-ConnectionGUID: E4EyWbJZQCyHbihY+AQm+A==
X-CSE-MsgGUID: HK66JO1yT76XHuC4UzOayw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19590541"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.217])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 14:17:37 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 22 Dec 2026 00:17:31 +0200 (EET)
To: =?ISO-8859-15?Q?Luis_Felipe_Dom=EDnguez_Vega?= <ldominguezvega@gmail.com>
cc: Hans de Goede <hansg@kernel.org>, 
    =?ISO-8859-15?Q?Ilpo_J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
    Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
    linux-hwmon@vger.kernel.org, 
    =?ISO-8859-15?Q?Uwe_Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>, 
    Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
    Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/2] platform/x86: bitland-ec: Add driver for Lenovo
 ThinkBook 16p Gen 2
In-Reply-To: <342f8ee044f9d48604e47749e4d79a9ac41d23eb.1797890969.git.ldominguezvega@gmail.com>
Message-ID: <4923ed64-592f-f11f-a0f9-2cb9430ad6f0@linux.intel.com>
References: <cover.1797215076.git.ldominguezvega@gmail.com> <cover.1797890969.git.ldominguezvega@gmail.com> <342f8ee044f9d48604e47749e4d79a9ac41d23eb.1797890969.git.ldominguezvega@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-1064226446-1797891451=:1191"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1064226446-1797891451=:1191
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 21 Dec 2026, Luis Felipe Dom=C3=ADnguez Vega wrote:

> The Lenovo ThinkBook 16p Gen 2 (AMD) uses an ITE embedded controller
> running Bitland firmware. Its fan and battery charge control state lives
> in EC RAM outside the ACPI EC address space: ACPI only exposes a fixed
> 60/55 conservation mode (through ideapad-laptop) and the platform
> profile, with no fan speed reporting and no way to choose a charge
> limit.
>=20
> The EC firmware implements two vendor commands on the ACPI EC ports
> that read (0x92) and write (0x93) a byte of EC RAM. Add inline helpers
> for them, built on ec_transaction(), in a header shared with the hwmon
> driver for the fans, and use them to provide:
>=20
>  - the power supply charge_control_{start,end}_threshold properties on
>    the ACPI battery, through the EC command mailbox (group 0x10;
>    sub-command 0x0D sets a limit, 0x0F clears it), which the firmware
>    also uses for its own charge limit presets. Values are rounded into
>    what the EC supports (end 50-100, start 40 to end - 5, the gap the
>    firmware presets use); end 100 removes the limit. A limit set this
>    way takes precedence over the conservation mode while it is set, and
>    stays in the EC after the driver is unloaded. The driver clears the
>    mailbox status byte before each command and confirms the result by
>    reading back the stored thresholds and the limit flags.
>  - an auxiliary device, bitland_ec.fan, for the fans. The hwmon driver
>    in the next patch binds to it.
>=20
> No ACPI table accesses the mailbox: AML reaches EC RAM only through the
> 0xFE00D400 and 0xFE00DA00 memory windows (EC RAM 0x8400 and 0x8A00
> onwards), while the mailbox is at 0x8150-0x8154. SMM code was not
> analysed. The fan driver does not use the mailbox: each of its EC
> accesses is a single ec_transaction(), which the ACPI EC driver
> serializes, so the two drivers share no state.
>=20
> The EC RAM addresses and the mailbox protocol were found by static
> analysis of the EC firmware contained in Lenovo's BIOS update GXCN50WW
> (the final BIOS release for this machine) and checked on hardware. The
> driver binds only to that BIOS and EC firmware release, and at probe
> checks read-only that the EC answers and reports plausible fan state.
>=20
> Tested on a ThinkBook 16p G2 ACH (20YM) with BIOS GXCN50WW: an 80/75
> limit starts charging from 60% and stops at 80%; threshold writes round
> into range, out-of-range values are rejected, and end 100 clears the
> limit, after which conservation mode applies its 60/55 again; the
> auxiliary device is created at probe and removed on unload. Built with
> W=3D1 and checked with sparse and checkpatch --strict.
>=20
> Tool use: the EC firmware analysis (radare2 disassembly of the 8051 EC
> image, cross-checked against the DSDT), the driver and this changelog
> were produced by an AI coding assistant, Claude Opus 5.5 through Claude
> Code, working interactively with the submitter, who directed the work,
> ran every hardware test above, reviewed the code and is responsible for
> it. The patch was then reviewed for correctness and for security by
> Claude Fable 5.2; its findings (a swallowed EC error in the mailbox
> poll, an unverified mailbox status, an unlocked threshold read-modify-
> write, threshold ABI range handling, the EC firmware release match and
> the probe check) are addressed, as are the valid findings of the
> Sashiko AI reviews of v1 to v4, including moving the hwmon support to
> drivers/hwmon/.
>=20
> Signed-off-by: Luis Felipe Dom=C3=ADnguez Vega <ldominguezvega@gmail.com>
> ---
>  .../admin-guide/laptops/bitland-ec.rst        |  54 +++
>  Documentation/admin-guide/laptops/index.rst   |   1 +
>  MAINTAINERS                                   |   8 +
>  drivers/platform/x86/Kconfig                  |  15 +
>  drivers/platform/x86/Makefile                 |   3 +
>  drivers/platform/x86/bitland-ec.c             | 427 ++++++++++++++++++
>  include/linux/platform_data/x86/bitland-ec.h  |  42 ++
>  7 files changed, 550 insertions(+)
>  create mode 100644 Documentation/admin-guide/laptops/bitland-ec.rst
>  create mode 100644 drivers/platform/x86/bitland-ec.c
>  create mode 100644 include/linux/platform_data/x86/bitland-ec.h
>=20
> diff --git a/Documentation/admin-guide/laptops/bitland-ec.rst b/Documenta=
tion/admin-guide/laptops/bitland-ec.rst
> new file mode 100644
> index 0000000000..868b7ab30d
> --- /dev/null
> +++ b/Documentation/admin-guide/laptops/bitland-ec.rst
> @@ -0,0 +1,54 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +Bitland embedded controller on the Lenovo ThinkBook 16p Gen 2
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The Lenovo ThinkBook 16p Gen 2 (AMD, "ThinkBook 16p G2 ACH") uses an
> +embedded controller running Bitland firmware. Its fan and charge control
> +state lives outside the ACPI EC address space, so neither ACPI nor the
> +``ideapad-laptop`` driver exposes it. The ``bitland-ec`` driver reaches =
it
> +through two vendor EC commands that read and write the controller's RAM.
> +
> +Module loading
> +--------------
> +
> +The driver loads automatically through a DMI table. It only binds to BIO=
S
> +version GXCN50WW (EC firmware release 1.50), the final BIOS release for
> +this machine, whose EC firmware was analysed. The EC firmware ships insi=
de
> +the BIOS update and other BIOS versions were not analysed. At load the
> +driver also checks, read-only, that the EC answers and reports plausible
> +fan state, and refuses to bind otherwise.
> +
> +Fans
> +----
> +
> +The driver creates an auxiliary device for the two fans. The
> +``bitland-ec-hwmon`` driver binds to it and registers a hwmon device nam=
ed
> +``bitland_ec`` that reports fan speed and duty and switches each fan
> +between the EC fan curve and full speed; see
> +Documentation/hwmon/bitland-ec-hwmon.rst.
> +
> +Battery charge limit
> +--------------------
> +
> +The driver adds the standard ``charge_control_start_threshold`` and
> +``charge_control_end_threshold`` attributes to the ACPI battery. The EC
> +stops charging at the end threshold and resumes below the start
> +threshold. Both attributes accept 0-100 and round into what the EC
> +supports: the end threshold to 50-100, the start threshold to 40 up to
> +end - 5. Writing only the end threshold keeps the current start threshol=
d
> +when that leaves a 5 point gap, otherwise it sets start to end - 5. When
> +raising both, write the end threshold first.
> +
> +Writing 100 to the end threshold removes the limit. Without an active
> +limit the attributes read 0 and 100, and writing only the start threshol=
d
> +changes nothing.
> +
> +A limit set here takes precedence over the conservation mode exposed by
> +``ideapad-laptop`` (the ``Long_Life`` charge type, a fixed 60/55 limit):
> +while it is set, conservation mode neither overrides nor clears it. Afte=
r
> +removing the limit, conservation mode applies again if it is enabled, an=
d
> +the attributes then show its 60/55 limit.
> +
> +The limit stays in the EC when the driver is unloaded. The EC may lose i=
t
> +when it loses power completely, so userspace should set it at every boot=
=2E
> diff --git a/Documentation/admin-guide/laptops/index.rst b/Documentation/=
admin-guide/laptops/index.rst
> index c0b911d05c..e6324db71a 100644
> --- a/Documentation/admin-guide/laptops/index.rst
> +++ b/Documentation/admin-guide/laptops/index.rst
> @@ -9,6 +9,7 @@ Laptop Drivers
> =20
>     alienware-wmi
>     asus-laptop
> +   bitland-ec
>     disk-shock-protection
>     lg-laptop
>     samsung-galaxybook
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ba7650cb86..b0692b9214 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4781,6 +4781,14 @@ S:=09Odd Fixes
>  F:=09Documentation/block/bfq-iosched.rst
>  F:=09block/bfq-*
> =20
> +BITLAND EC DRIVER
> +M:=09Luis Felipe Dom=C3=ADnguez Vega <ldominguezvega@gmail.com>
> +L:=09platform-driver-x86@vger.kernel.org
> +S:=09Maintained
> +F:=09Documentation/admin-guide/laptops/bitland-ec.rst
> +F:=09drivers/platform/x86/bitland-ec.c
> +F:=09include/linux/platform_data/x86/bitland-ec.h
> +
>  BITMAP API
>  M:=09Yury Norov <yury.norov@gmail.com>
>  R:=09Rasmus Villemoes <linux@rasmusvillemoes.dk>
> diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
> index 78e39cafea..15673fa64a 100644
> --- a/drivers/platform/x86/Kconfig
> +++ b/drivers/platform/x86/Kconfig
> @@ -129,6 +129,21 @@ config BITLAND_MIFS_WMI
>  =09  To compile this driver as a module, choose M here: the module will
>            be called bitland-mifs-wmi.
> =20
> +config BITLAND_EC
> +=09tristate "Bitland EC driver for Lenovo ThinkBook 16p Gen 2"
> +=09depends on DMI
> +=09depends on ACPI_EC
> +=09depends on ACPI_BATTERY
> +=09select AUXILIARY_BUS
> +=09help
> +=09  This driver supports the Bitland embedded controller of the
> +=09  Lenovo ThinkBook 16p Gen 2 (AMD). It sets the battery charge
> +=09  thresholds via the power supply class. Fan monitoring and
> +=09  control are provided by SENSORS_BITLAND_EC.
> +
> +=09  To compile this driver as a module, choose M here: the module will
> +=09  be called bitland-ec.
> +
>  config ACERHDF
>  =09tristate "Acer Aspire One temperature and fan driver"
>  =09depends on ACPI_EC && THERMAL
> diff --git a/drivers/platform/x86/Makefile b/drivers/platform/x86/Makefil=
e
> index 405e487a45..4ebbf581fe 100644
> --- a/drivers/platform/x86/Makefile
> +++ b/drivers/platform/x86/Makefile
> @@ -31,6 +31,9 @@ obj-$(CONFIG_APPLE_GMUX)=09+=3D apple-gmux.o
>  # Ayaneo
>  obj-$(CONFIG_AYANEO_EC)=09=09+=3D ayaneo-ec.o
> =20
> +# Bitland
> +obj-$(CONFIG_BITLAND_EC)=09=09+=3D bitland-ec.o
> +
>  # Cisco/Meraki
>  obj-$(CONFIG_MERAKI_MX100)=09+=3D meraki-mx100.o
> =20
> diff --git a/drivers/platform/x86/bitland-ec.c b/drivers/platform/x86/bit=
land-ec.c
> new file mode 100644
> index 0000000000..e2bf061eef
> --- /dev/null
> +++ b/drivers/platform/x86/bitland-ec.c
> @@ -0,0 +1,427 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Bitland embedded controller driver for the Lenovo ThinkBook 16p Gen 2
> + *
> + * The embedded controller (ITE, Bitland firmware) keeps its fan and cha=
rge
> + * control state in internal RAM outside the ACPI EC address space, reac=
hed
> + * through two vendor EC commands (see <linux/platform_data/x86/bitland-=
ec.h>).
> + * This driver sets the battery charge thresholds and creates an auxilia=
ry
> + * device for the fans, handled by the bitland-ec-hwmon driver.
> + *
> + * Battery charge thresholds go through a command mailbox polled by the =
EC
> + * main loop: group 0x8150, sub-command 0x8151, status 0x8152 (0x55 =3D =
done),
> + * arguments 0x8153-0x8154. Group 0x10 sub-command 0x0D stores stop/star=
t
> + * percentages at 0x83A9/0x83AB and sets the "limit active" (0x83C0 bit =
3)
> + * and "user limit" (bit 6) flags; sub-command 0x0F clears the flags. Wh=
ile
> + * the user limit flag is set, the fixed 60/55 Lenovo conservation mode =
does
> + * not override it. No ACPI table accesses the mailbox: AML reaches EC R=
AM
> + * only through the 0xFE00D400 and 0xFE00DA00 memory windows (EC RAM 0x8=
400
> + * and 0x8A00 onwards). The fan driver does not use the mailbox.
> + *
> + * The addresses were found by static analysis of the EC firmware contai=
ned
> + * in Lenovo's BIOS update GXCN50WW, the last release for this machine, =
and
> + * verified on hardware. The driver only binds to that BIOS version.
> + */
> +
> +#include <acpi/battery.h>
> +#include <linux/acpi.h>
> +#include <linux/array_size.h>
> +#include <linux/auxiliary_bus.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/container_of.h>
> +#include <linux/device.h>
> +#include <linux/dmi.h>
> +#include <linux/err.h>
> +#include <linux/errno.h>
> +#include <linux/init.h>
> +#include <linux/iopoll.h>
> +#include <linux/lockdep.h>
> +#include <linux/minmax.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/platform_data/x86/bitland-ec.h>
> +#include <linux/platform_device.h>
> +#include <linux/power_supply.h>
> +#include <linux/types.h>
> +
> +#define BITLAND_EC_PWM_CYCLE=09=090x1841
> +#define BITLAND_EC_FAN1_RPM_HI=09=090x8830
> +#define BITLAND_EC_FAN2_RPM_HI=09=090x8832
> +#define BITLAND_EC_RPM_HI_MAX=09=090x0F=09/* the firmware clamps at 4000=
 RPM */
> +
> +#define BITLAND_EC_MB_GROUP=09=090x8150
> +#define BITLAND_EC_MB_SUB=09=090x8151
> +#define BITLAND_EC_MB_STATUS=09=090x8152
> +#define BITLAND_EC_MB_ARG0=09=090x8153
> +#define BITLAND_EC_MB_ARG1=09=090x8154
> +#define BITLAND_EC_MB_GROUP_BATTERY=090x10
> +#define BITLAND_EC_MB_SUB_SET_LIMIT=090x0D
> +#define BITLAND_EC_MB_SUB_CLEAR_LIMIT=090x0F
> +#define BITLAND_EC_MB_STATUS_OK=09=090x55
> +#define BITLAND_EC_MB_POLL_US=09=0920000
> +#define BITLAND_EC_MB_TIMEOUT_US=092000000
> +
> +#define BITLAND_EC_LIMIT_FLAGS=09=090x83C0
> +#define BITLAND_EC_LIMIT_ACTIVE=09=09BIT(3)
> +#define BITLAND_EC_LIMIT_USER=09=09BIT(6)
> +#define BITLAND_EC_LIMIT_STOP=09=090x83A9
> +#define BITLAND_EC_LIMIT_START=09=090x83AB
> +
> +#define BITLAND_EC_CHARGE_END_MIN=0950
> +#define BITLAND_EC_CHARGE_START_MIN=0940
> +#define BITLAND_EC_CHARGE_HYSTERESIS=095=09/* as in the firmware's own p=
resets */
> +
> +struct bitland_ec {
> +=09struct device *dev;
> +=09struct mutex mb_lock;=09/* serializes the EC command mailbox */
> +=09struct acpi_battery_hook hook;
> +};
> +
> +/* Run one EC mailbox command. Caller holds mb_lock. */
> +static int bitland_ec_mb_command(struct bitland_ec *ec, u8 sub, u8 arg0,=
 u8 arg1)
> +{
> +=09int ret, err;
> +=09u8 val;
> +
> +=09lockdep_assert_held(&ec->mb_lock);
> +
> +=09ret =3D bitland_ec_read(BITLAND_EC_MB_GROUP, &val);
> +=09if (ret)
> +=09=09return ret;
> +=09if (val)
> +=09=09return -EBUSY;
> +
> +=09/* The EC sets the status on completion; clear any earlier result. */
> +=09ret =3D bitland_ec_write(BITLAND_EC_MB_STATUS, 0);
> +=09if (ret)
> +=09=09return ret;
> +=09ret =3D bitland_ec_write(BITLAND_EC_MB_SUB, sub);
> +=09if (ret)
> +=09=09return ret;
> +=09ret =3D bitland_ec_write(BITLAND_EC_MB_ARG0, arg0);
> +=09if (ret)
> +=09=09return ret;
> +=09ret =3D bitland_ec_write(BITLAND_EC_MB_ARG1, arg1);
> +=09if (ret)
> +=09=09return ret;
> +=09/* Written last: the EC acts on a non-zero group. */
> +=09ret =3D bitland_ec_write(BITLAND_EC_MB_GROUP, BITLAND_EC_MB_GROUP_BAT=
TERY);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09err =3D read_poll_timeout(bitland_ec_read, ret, ret || !val,
> +=09=09=09=09BITLAND_EC_MB_POLL_US, BITLAND_EC_MB_TIMEOUT_US,
> +=09=09=09=09true, BITLAND_EC_MB_GROUP, &val);
> +=09if (ret)
> +=09=09return ret;
> +=09if (err) {
> +=09=09dev_warn(ec->dev, "EC mailbox command %#x timed out\n", sub);
> +=09=09return err;
> +=09}
> +
> +=09ret =3D bitland_ec_read(BITLAND_EC_MB_STATUS, &val);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09return val =3D=3D BITLAND_EC_MB_STATUS_OK ? 0 : -EIO;
> +}
> +
> +/* Without an active limit the battery charges to 100%, reported as 0/10=
0. */
> +static int bitland_ec_get_charge_limit(u8 *flags, int *start, int *end)
> +{
> +=09u8 stop, resume;
> +=09int ret;
> +
> +=09ret =3D bitland_ec_read(BITLAND_EC_LIMIT_FLAGS, flags);
> +=09if (ret)
> +=09=09return ret;
> +=09if (!(*flags & BITLAND_EC_LIMIT_ACTIVE)) {
> +=09=09*start =3D 0;
> +=09=09*end =3D 100;
> +=09=09return 0;
> +=09}
> +
> +=09ret =3D bitland_ec_read(BITLAND_EC_LIMIT_START, &resume);
> +=09if (ret)
> +=09=09return ret;
> +=09ret =3D bitland_ec_read(BITLAND_EC_LIMIT_STOP, &stop);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09*start =3D resume;
> +=09*end =3D stop;
> +=09return 0;
> +}
> +
> +/* Caller holds mb_lock and passes a validated pair. */
> +static int bitland_ec_set_charge_limit(struct bitland_ec *ec, int start,=
 int end)
> +{
> +=09const u8 want =3D BITLAND_EC_LIMIT_ACTIVE | BITLAND_EC_LIMIT_USER;
> +=09u8 flags, stop, resume;
> +=09int ret;
> +
> +=09ret =3D bitland_ec_mb_command(ec, BITLAND_EC_MB_SUB_SET_LIMIT, end, s=
tart);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09/* Confirm the EC stored the pair and enabled the limit. */
> +=09ret =3D bitland_ec_read(BITLAND_EC_LIMIT_FLAGS, &flags);
> +=09if (ret)
> +=09=09return ret;
> +=09ret =3D bitland_ec_read(BITLAND_EC_LIMIT_STOP, &stop);
> +=09if (ret)
> +=09=09return ret;
> +=09ret =3D bitland_ec_read(BITLAND_EC_LIMIT_START, &resume);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09if ((flags & want) !=3D want || stop !=3D end || resume !=3D start)
> +=09=09return -EIO;
> +
> +=09return 0;
> +}
> +
> +/*
> + * Caller holds mb_lock. Only a user limit is cleared; conservation mode=
,
> + * when enabled, re-applies its own limit afterwards.
> + */
> +static int bitland_ec_clear_charge_limit(struct bitland_ec *ec, u8 flags=
)
> +{
> +=09int ret;
> +
> +=09if (!(flags & BITLAND_EC_LIMIT_USER))
> +=09=09return 0;
> +
> +=09ret =3D bitland_ec_mb_command(ec, BITLAND_EC_MB_SUB_CLEAR_LIMIT, 0, 0=
);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09ret =3D bitland_ec_read(BITLAND_EC_LIMIT_FLAGS, &flags);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09return flags & BITLAND_EC_LIMIT_USER ? -EIO : 0;
> +}
> +
> +static const enum power_supply_property bitland_ec_battery_props[] =3D {
> +=09POWER_SUPPLY_PROP_CHARGE_CONTROL_START_THRESHOLD,
> +=09POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD,
> +};
> +
> +static int bitland_ec_battery_get(struct power_supply *psy,
> +=09=09=09=09  const struct power_supply_ext *ext,
> +=09=09=09=09  void *data, enum power_supply_property psp,
> +=09=09=09=09  union power_supply_propval *val)
> +{
> +=09struct bitland_ec *ec =3D data;
> +=09int start, end, ret;
> +=09u8 flags;
> +
> +=09guard(mutex)(&ec->mb_lock);
> +
> +=09ret =3D bitland_ec_get_charge_limit(&flags, &start, &end);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09switch (psp) {
> +=09case POWER_SUPPLY_PROP_CHARGE_CONTROL_START_THRESHOLD:
> +=09=09val->intval =3D start;
> +=09=09return 0;
> +=09case POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD:
> +=09=09val->intval =3D end;
> +=09=09return 0;
> +=09default:
> +=09=09return -EINVAL;
> +=09}
> +}
> +
> +/*
> + * The EC takes both thresholds at once, so the other one is kept. Value=
s are
> + * rounded into what the EC supports: end 50-100, start 40 to end - 5. E=
nd 100
> + * removes the limit; while no limit is active, start alone changes noth=
ing.
> + */
> +static int bitland_ec_battery_set(struct power_supply *psy,
> +=09=09=09=09  const struct power_supply_ext *ext,
> +=09=09=09=09  void *data, enum power_supply_property psp,
> +=09=09=09=09  const union power_supply_propval *val)
> +{
> +=09struct bitland_ec *ec =3D data;
> +=09int start, end, ret;
> +=09u8 flags;
> +
> +=09if (val->intval < 0 || val->intval > 100)
> +=09=09return -EINVAL;
> +
> +=09guard(mutex)(&ec->mb_lock);
> +
> +=09ret =3D bitland_ec_get_charge_limit(&flags, &start, &end);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09switch (psp) {
> +=09case POWER_SUPPLY_PROP_CHARGE_CONTROL_START_THRESHOLD:
> +=09=09if (end =3D=3D 100)
> +=09=09=09return 0;=09/* no active limit: nothing to adjust */
> +=09=09/* end was read back from the EC: do not build on a bad value. */
> +=09=09if (end < BITLAND_EC_CHARGE_END_MIN || end > 99)
> +=09=09=09return -EIO;
> +=09=09start =3D val->intval;
> +=09=09break;
> +=09case POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD:
> +=09=09if (val->intval =3D=3D 100)
> +=09=09=09return bitland_ec_clear_charge_limit(ec, flags);
> +=09=09end =3D max(val->intval, BITLAND_EC_CHARGE_END_MIN);
> +=09=09if (!start || start > end - BITLAND_EC_CHARGE_HYSTERESIS)
> +=09=09=09start =3D end - BITLAND_EC_CHARGE_HYSTERESIS;
> +=09=09break;
> +=09default:
> +=09=09return -EINVAL;
> +=09}
> +
> +=09start =3D clamp(start, BITLAND_EC_CHARGE_START_MIN,
> +=09=09      end - BITLAND_EC_CHARGE_HYSTERESIS);
> +
> +=09return bitland_ec_set_charge_limit(ec, start, end);
> +}
> +
> +static int bitland_ec_battery_writeable(struct power_supply *psy,
> +=09=09=09=09=09const struct power_supply_ext *ext,
> +=09=09=09=09=09void *data, enum power_supply_property psp)
> +{
> +=09return true;
> +}
> +
> +static const struct power_supply_ext bitland_ec_battery_ext =3D {
> +=09.name =3D "bitland_ec",
> +=09.properties =3D bitland_ec_battery_props,
> +=09.num_properties =3D ARRAY_SIZE(bitland_ec_battery_props),
> +=09.get_property =3D bitland_ec_battery_get,
> +=09.set_property =3D bitland_ec_battery_set,
> +=09.property_is_writeable =3D bitland_ec_battery_writeable,
> +};
> +
> +static int bitland_ec_battery_add(struct power_supply *battery,
> +=09=09=09=09  struct acpi_battery_hook *hook)
> +{
> +=09struct bitland_ec *ec =3D container_of(hook, struct bitland_ec, hook)=
;
> +
> +=09return power_supply_register_extension(battery, &bitland_ec_battery_e=
xt,
> +=09=09=09=09=09       ec->dev, ec);
> +}
> +
> +static int bitland_ec_battery_remove(struct power_supply *battery,
> +=09=09=09=09     struct acpi_battery_hook *hook)
> +{
> +=09power_supply_unregister_extension(battery, &bitland_ec_battery_ext);
> +=09return 0;
> +}
> +
> +/*
> + * Read-only check that the EC answers and its fan state looks as expect=
ed.
> + * Only the RPM high bytes are checked, so a reading the EC is updating =
cannot
> + * fail it.
> + */
> +static int __init bitland_ec_check(void)
> +{
> +=09static const u16 rpm_hi[] =3D { BITLAND_EC_FAN1_RPM_HI, BITLAND_EC_FA=
N2_RPM_HI };
> +=09unsigned int i;
> +=09u8 val;
> +=09int ret;
> +
> +=09ret =3D bitland_ec_read(BITLAND_EC_PWM_CYCLE, &val);
> +=09if (ret)
> +=09=09return ret;
> +=09if (!val)
> +=09=09return -ENODEV;
> +
> +=09for (i =3D 0; i < ARRAY_SIZE(rpm_hi); i++) {
> +=09=09ret =3D bitland_ec_read(rpm_hi[i], &val);
> +=09=09if (ret)
> +=09=09=09return ret;
> +=09=09if (val > BITLAND_EC_RPM_HI_MAX)
> +=09=09=09return -ENODEV;
> +=09}
> +
> +=09return 0;
> +}
> +
> +static int __init bitland_ec_probe(struct platform_device *pdev)
> +{
> +=09struct device *dev =3D &pdev->dev;
> +=09struct auxiliary_device *adev;
> +=09struct bitland_ec *ec;
> +=09int ret;
> +
> +=09ret =3D bitland_ec_check();
> +=09if (ret)
> +=09=09return dev_err_probe(dev, ret, "unexpected EC state\n");
> +
> +=09ec =3D devm_kzalloc_obj(dev, *ec);
> +=09if (!ec)
> +=09=09return -ENOMEM;
> +
> +=09ec->dev =3D dev;
> +=09ret =3D devm_mutex_init(dev, &ec->mb_lock);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09adev =3D devm_auxiliary_device_create(dev, BITLAND_EC_AUX_FAN, NULL);
> +=09if (!adev)
> +=09=09return dev_err_probe(dev, -ENODEV, "failed to create fan device\n"=
);
> +
> +=09ec->hook.name =3D "bitland_ec";
> +=09ec->hook.add_battery =3D bitland_ec_battery_add;
> +=09ec->hook.remove_battery =3D bitland_ec_battery_remove;
> +
> +=09return devm_battery_hook_register(dev, &ec->hook);
> +}
> +
> +/*
> + * Only the firmware whose EC was analysed; GXCN50WW is the final releas=
e.
> + * The EC firmware ships inside the BIOS update and SMBIOS reports its
> + * release separately.
> + */
> +static const struct dmi_system_id bitland_ec_dmi_table[] __initconst =3D=
 {
> +=09{
> +=09=09.matches =3D {
> +=09=09=09DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
> +=09=09=09DMI_EXACT_MATCH(DMI_PRODUCT_FAMILY, "ThinkBook 16p G2 ACH"),
> +=09=09=09DMI_EXACT_MATCH(DMI_BIOS_VERSION, "GXCN50WW"),
> +=09=09=09DMI_EXACT_MATCH(DMI_EC_FIRMWARE_RELEASE, "1.50"),
> +=09=09},
> +=09},
> +=09{ }
> +};
> +MODULE_DEVICE_TABLE(dmi, bitland_ec_dmi_table);
> +
> +static struct platform_driver bitland_ec_driver =3D {
> +=09.driver =3D {
> +=09=09.name =3D "bitland_ec",
> +=09},
> +};
> +
> +static struct platform_device *bitland_ec_pdev;
> +
> +static int __init bitland_ec_init(void)
> +{
> +=09if (!dmi_check_system(bitland_ec_dmi_table))
> +=09=09return -ENODEV;
> +
> +=09bitland_ec_pdev =3D platform_create_bundle(&bitland_ec_driver, bitlan=
d_ec_probe,
> +=09=09=09=09=09=09 NULL, 0, NULL, 0);
> +
> +=09return PTR_ERR_OR_ZERO(bitland_ec_pdev);
> +}
> +module_init(bitland_ec_init);
> +
> +static void __exit bitland_ec_exit(void)
> +{
> +=09platform_device_unregister(bitland_ec_pdev);
> +=09platform_driver_unregister(&bitland_ec_driver);
> +}
> +module_exit(bitland_ec_exit);
> +
> +MODULE_AUTHOR("Luis Felipe Dom=C3=ADnguez Vega <ldominguezvega@gmail.com=
>");
> +MODULE_DESCRIPTION("Bitland EC driver for the Lenovo ThinkBook 16p Gen 2=
");
> +MODULE_LICENSE("GPL");
> diff --git a/include/linux/platform_data/x86/bitland-ec.h b/include/linux=
/platform_data/x86/bitland-ec.h
> new file mode 100644
> index 0000000000..c7ca45e94f
> --- /dev/null
> +++ b/include/linux/platform_data/x86/bitland-ec.h
> @@ -0,0 +1,42 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Bitland embedded controller RAM access, shared by the bitland-ec plat=
form
> + * driver and its hwmon auxiliary driver.
> + *
> + * The EC's ports 0x62/0x66 command handler implements two vendor comman=
ds
> + * that reach its internal RAM outside the ACPI EC address space:
> + *
> + *   0x92 hi lo       -> returns the EC RAM byte at hi:lo
> + *   0x93 hi lo data  -> writes data to EC RAM hi:lo
> + *
> + * Each access is a single ec_transaction(), which the ACPI EC driver
> + * serializes; multi-step sequences need their own locking.
> + */
> +
> +#ifndef __PLATFORM_DATA_X86_BITLAND_EC_H
> +#define __PLATFORM_DATA_X86_BITLAND_EC_H
> +
> +#include <linux/acpi.h>
> +#include <linux/types.h>
> +
> +#define BITLAND_EC_CMD_RAM_READ=09=090x92
> +#define BITLAND_EC_CMD_RAM_WRITE=090x93
> +
> +/* Auxiliary device created by bitland-ec for its fans: "bitland_ec.fan"=
 */
> +#define BITLAND_EC_AUX_FAN=09=09"fan"
> +
> +static inline int bitland_ec_read(u16 addr, u8 *val)
> +{
> +=09const u8 wdata[] =3D { addr >> 8, addr & 0xff };
> +
> +=09return ec_transaction(BITLAND_EC_CMD_RAM_READ, wdata, sizeof(wdata), =
val, 1);

sizeof(*val) ?

> +}
> +
> +static inline int bitland_ec_write(u16 addr, u8 val)
> +{
> +=09const u8 wdata[] =3D { addr >> 8, addr & 0xff, val };

Are these doing endianness without proper endianness types and conversion=
=20
funcs? Perhaps add a struct and use correct type for its member?

I didn't review rest of the code, just came here to check how much you put=
=20
into the header (seems fine by amount), and noticed these small things.

> +=09return ec_transaction(BITLAND_EC_CMD_RAM_WRITE, wdata, sizeof(wdata),=
 NULL, 0);
> +}
> +
> +#endif /* __PLATFORM_DATA_X86_BITLAND_EC_H */
>=20

--=20
 i.

--8323328-1064226446-1797891451=:1191--
