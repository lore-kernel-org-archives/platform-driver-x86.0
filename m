Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339514;
	b=CDONlFibw6HiUXRJFC613b3cC9dFYJBDvKkxPagXRGBD5JJcn10bLOZWZ4ghagEcPz38
	 iT29RcKgljUztwWfXnApvSsfy1T1e6YVryl6g3eZOV/2wAteTWTR+1/8r1H9odIOlaPqK
	 S3B0MxDoixi16ZXLKhG/p/i7biMBbeZmILmWbLPqEBAeDKu+kyuipOVivM4tIOwbj6w84
	 T8pAr53FHliKFUn1deK6ykSnyKC7R3S9WLDYxY1Y5C1oDEvVYAbebvICs6vRy4Kh0VHKT
	 DA25JT0fz64gNKSNpTXR+juRu4ZoA0CjRRYi2siFgppBSnd818TpyY2OvEaZpb6NWEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339514;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/2qTuQCYfMgbxrDqFoPa4uSkWMKOykg3f7HlRRQ4Kkg=;
	b=Gp4cN4rUEjcw58Rfb/V5SG/6yEZStur+qgb5fVYwZ+EMbZkMUGjTTK9czK2DXdI4RonJ
	 5tQx+3I5oY/F7Em29mQpDPi8e/se2DeDprVZtwafLu1BQmBfTvwxd2RLNDrsOS4tOPbmV
	 0UU4KK1dkl4c0c8tDCMnOsSr8ryu1CPRvBgnd5AwhYZxY0QoKEmf+r6ev6d6yLz+lKXhW
	 +QfR/1nOzFmOeKo7tHH4oktH8WSatmI5CYYT5JLDqTFGqOB6QX8c1gbocM6h4CB0pzOij
	 EzO2MvQBN8nJc0nZfkQb5j6Jya7niYbEiiF4e8HgUG0z0KVTHGdQcAHRbvGHxf91Mpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9o82ZSH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E058C606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 12:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9o82ZSH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A96891F01566
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 12:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339513;
	bh=/2qTuQCYfMgbxrDqFoPa4uSkWMKOykg3f7HlRRQ4Kkg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Q9o82ZSHXpF7bX5MjiRCMZdw4/K3aE/Qul4udSmEgHsbqkBvjEjqtZuW9PhWpn9GL
	 qmFFyOn8LcAjbCTYnR53JpF3idStZ0m3uGDyeR12r4DH2hpTE9QfSQn/R8F/gKXB0c
	 pi2cr0HZKf0mDDWxjd456gctTpid/Ht+nA9L01Btz1IoN0jxwxGhiMm3VOCHCGc9mu
	 atjuiOlf0Z9IYy3cm3lPDDiuCodzcjxpJbZVfGPqlfM++LbZKDZ00RnmJHC7p4yL9q
	 N5PtATlqKCKb94Gcf8529VSKNH6yb5kJ/rjO4rFT0Fm08ovynJx1unicgqmVMzfX8l
	 ZXF3nxb3IvD4g==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso560290e87.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 04:58:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEmFs6+K0z0LfgEvXebL0mrEYntQWNrIIo2Mj8G89IxKz8F5zccSymzoxa9OSIrxdciJt/hGre1iaJPXyMTsX+q85sm@vger.kernel.org
X-Gm-Message-State: AB4q+uGtwTm7nBR1kGUu1d6oNFhQ8Z8UciKSQsB5biB0DW97AUJYGnrG
	ThhXqqovdO3aCC6fvnRvLGficSbXxo3YwVEaiojUbaALF8ydyC+Y9kVRGamL1Q6Rf4M+zutdUht
	jLkunSiuQALP8Lqf8+pmmzQOSEthmCCY=
X-Received: by 2002:a05:6512:159d:b0:5be:414b:a848 with SMTP id
 2adb3069b0e04-5c5189b33e5mr2363658e87.65.1797339511977; Tue, 15 Dec 2026
 04:58:31 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayCFbrEPUpbkrXNj@ddadap-lakeline.nvidia.com> <20261215002052.212854-1-ddadap@nvidia.com>
In-Reply-To: <20261215002052.212854-1-ddadap@nvidia.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 15 Dec 2026 13:58:19 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iN=r0v-T_OGnZaiNtXTzqwgumgZ+rbEyZ+eu87=S0OrQ@mail.gmail.com>
X-Gm-Features: Aa3M54qFLGsxb0EpNFf-t0t2NHwFHRB0_NFH_Dlx09mxdr2d0YlFVd8qrlc1Jik
Message-ID: <CAJZ5v0iN=r0v-T_OGnZaiNtXTzqwgumgZ+rbEyZ+eu87=S0OrQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ACPI: video: Add shared header between
 constituents of video.o
To: Daniel Dadap <ddadap@nvidia.com>
Cc: "rafael@kernel.org" <rafael@kernel.org>, "hansg@kernel.org" <hansg@kernel.org>, 
	"ilpo.jarvinen@linux.intel.com" <ilpo.jarvinen@linux.intel.com>, 
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>, 
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, 
	"denis.benato@linux.dev" <denis.benato@linux.dev>, "W_Armin@gmx.de" <W_Armin@gmx.de>, 
	"luke@ljones.dev" <luke@ljones.dev>, "riccardo.z.dev@gmail.com" <riccardo.z.dev@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 1:21=E2=80=AFAM Daniel Dadap <ddadap@nvidia.com> wr=
ote:
>
> The ACPI 'video' driver (CONFIG_ACPI_VIDEO) is linked from two objects,
> see below line from drivers/acpi/Makefile:
>
> video-objs                      +=3D acpi_video.o video_detect.o
>
> The corresponding source files are:
>
> drivers/acpi/acpi_video.c
> drivers/acpi/video_detect.c
>
> Add a header file which can be included by both files, for anything that
> may need to be shared between them. Initially populate it with a macro
> definition for pr_fmt(), and include it before all other headers (due to
> the pr_fmt() definition).
>
> Signed-off-by: Daniel Dadap <ddadap@nvidia.com>
> ---
>  drivers/acpi/acpi_video.c     |  2 +-
>  drivers/acpi/video_detect.c   |  2 ++
>  drivers/acpi/video_internal.h | 14 ++++++++++++++
>  3 files changed, 17 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/acpi/video_internal.h
>
> diff --git a/drivers/acpi/acpi_video.c b/drivers/acpi/acpi_video.c
> index 2a2822516665..2cd1f031bd28 100644
> --- a/drivers/acpi/acpi_video.c
> +++ b/drivers/acpi/acpi_video.c
> @@ -7,7 +7,7 @@
>   *  Copyright (C) 2006 Thomas Tuttle <linux-kernel@ttuttle.net>
>   */
>
> -#define pr_fmt(fmt) "ACPI: video: " fmt
> +#include "video_internal.h"

This is not a usual place for a local header inclusion.

There is a reason for defining pr_fmt() before all of the header
inclusions, so why don't you follow the rules and define it in both .c
files in the same way?

>  #include <linux/auxiliary_bus.h>
>  #include <linux/kernel.h>
> diff --git a/drivers/acpi/video_detect.c b/drivers/acpi/video_detect.c
> index 2050b8ff5384..7fd8cab06b05 100644
> --- a/drivers/acpi/video_detect.c
> +++ b/drivers/acpi/video_detect.c
> @@ -26,6 +26,8 @@
>   * always return acpi_backlight_vendor.
>   */
>
> +#include "video_internal.h"
> +
>  #include <linux/export.h>
>  #include <linux/acpi.h>
>  #include <linux/apple-gmux.h>
> diff --git a/drivers/acpi/video_internal.h b/drivers/acpi/video_internal.=
h
> new file mode 100644
> index 000000000000..7968ee4f6a23
> --- /dev/null
> +++ b/drivers/acpi/video_internal.h
> @@ -0,0 +1,14 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Shared header between acpi/acpi_video.c and acpi/video_detect.c, whic=
h both
> + * get compiled into video.o/ko
> + *
> + * Copyright (c) 2026, NVIDIA CORPORATION.  All rights reserved.
> + */
> +
> +#ifndef _ACPI_VIDEO_INTERNAL_H_
> +#define _ACPI_VIDEO_INTERNAL_H_
> +
> +#define pr_fmt(fmt) "ACPI: video: " fmt
> +
> +#endif
> --
> 2.55.0
>
>
