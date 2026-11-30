Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009865;
	b=YKfcq898rcKDfBVXXnBsW6qnOKJGt+QzaLrQI+YAXjJpffVbakGpq3GQS3lxpSZMa9PS
	 IalIHb5by9LdOOQC1Y2KKqPPG6gS4fxYnA7kllbjPdEKsJ7+AN9mncq0HNcB8gessGxKb
	 /i3NYfD+Ll8R9wfQuTd8qjx0pWrj5rHRSJmxPRQfP/1xkaZJy1oaX1z+tSeJgRfpSTPey
	 nXEB4j19YQTUq+UVVciIP/u+xZ+bATOzAFrQBjQp6YaO2zjzA0QSQsgZEa7Vi/H/32FP9
	 NadsK7smCX86MMSfCIim5AOjCt48fITf9HpTYRjHoORIesRI3Q5qlDRjDmwS+zC7frw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Ias4qiLcFGm506huRaFDW2fBv+LNZTG2b8x0xF0LvMY=;
	b=ncw3fJHT36vgM5q2DvjF1yFmFAL8TCnx7BADONl0DjQF53oVfa5lXOnCcGX26G286php
	 XwZifFRUkkLzTyLmgvafgjOKw98ECZ0lMntzDDdluuGoLp1Dbs6LIjKQ+GQ31fBq7nNpz
	 m97la9n/Y3b4x9xnumrU0a3/53UxFCCLhDalh9IiKQqKPW3DJxnkbxxqnBDRIZq9BSV/F
	 H/ESRnu2aLi4ej4jdg0zfrmkoDf5qNT1W22RmzI+3zidfOLZqMCKg6EScFGIbeENvX9ql
	 lReHsd0AUBrXDJ3tVKRqnJ67MV1cNDxQo3mkswWLHN1a3u58pPdGY++kXxEZISp8UqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gYHftdzZ;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4865E606A325
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 03:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4865E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gYHftdzZ
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id EFA7D3F46E
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 03:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796009856;
	bh=Ias4qiLcFGm506huRaFDW2fBv+LNZTG2b8x0xF0LvMY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=gYHftdzZ9cr8p4lLD8dp7ugHpaObrEd1sJJbBqdhJ58K9dngyUnSnhf95RjNMPVsf
	 uiol8ezfqwaaWmGyrhnmeniI0G0Z9OQfXAFig8bzmfZIVq1vm1RX89J2lFsb5AH6V5
	 7DSWGoixSFn5eMysJuAlFxew+wwkQSJxhtfDg1/9tqcHzrmMeXsVvOZFKtREh/bw5X
	 ZCVwZIpaOVQeKe1nJpNplQmWW9jZjdQzGhUfnNYGc5UU4McUDKO30/SZMTtwAlf1uv
	 r9Fne029hzBdAATx6P3+pQo0lNmghiNC4Kfg+0eQ0jBuCotE1JolPVLsFVDunS4bC/
	 YcZxUtD/XfLZsVKosqZO8237nJ8fyh1CvDZMKc3lW/QVOHuRf4/aG/hBjyrLqlOu2Z
	 yZzdbr9ndP6XsGSJ7aoFVGhsxz3uWHyNWWM1cR240Oww5a8NAZow2nKx1YQCDBhnvw
	 oDyBiThCx3LvadleKdymvc4NkzYz/6g4lGcTu0F1NIPBsUmtsr1oPEzlQ+2AQztPpT
	 gGH7kUxgb/oIQtK8AL8agtIRamFoIJ6k2soV5xseIaWLsAaI08m79yk1LMas6YSvPL
	 bd/RtAeqPgi/ZGYfhrftnoLArnNjESnMvfFdcJgsoRTN1ZmBc4mBomYBBvrmU9gVP7
	 t0Vg6qbUPzvFQDOEf+fB9890=
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38711d03e80so19377eec.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 19:37:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009855; x=1796614655;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ias4qiLcFGm506huRaFDW2fBv+LNZTG2b8x0xF0LvMY=;
        b=rGhiKPagwNsy3lM+4Hm0YSOj847TwXJq4brJNNIKR3N9acaABYe23DO9qtuZDRbzcI
         9zSMVsyuRiQB22JyP1EkozKHVl7yWJKm2yGaDZPHEcbjCGBFBXSQSY/nL6DWJrow83WR
         DW1ajnGklJrbPfGh2VlbOZ7eNlm5Mv0Ophaa6d89Wx9Rdv5A3GwRatXxy5EIQk/d8F1Y
         hg2rI2ocxc3IuSHeyHlhBKuMKCGCw24Nti/+hbZGarlTvNEuGXYeiqlKo+ZttlMGVqXf
         VsayR5JvAdpFneEey9ECvT159O3XqUBrj7Go1bNr2c1PxS6lIGP9kfeEjleANVKBArx+
         mwSw==
X-Forwarded-Encrypted: i=1; AL+hErGjSjLNjr71UTmiJPLdUjqtgtpxAxP0bu5zJzFtY+gFaoQQ41OFgPEJ4xvho06sZ9YJC6bDf/pTkJBW5cMM64h5dfFU@vger.kernel.org
X-Gm-Message-State: APuU4Z8alDQZ4d5jojNjNkz0BhQqfVYyRRnO7vPcn62zhBJhmN1jzuXu
	56RvnLjXn4tA6hYAn5vteXxjEZinhnZ3Kxi3mNBh/lO2TVCC+ygMpiRtdCoTzSwz391OgzLw2tV
	B/aFeSK1/J976t2wVvxeFHS/9clw0BxZtJTbWyRteCGBIr7X93A0/UxHBvB7ixjqYNMv7BKHz/k
	0yjwVqOkbnzxmmLWU=
X-Gm-Gg: AZFdTZekKjwHkxbDZsiBHwMUHdxGcIl5SkQdz395h/mWQ6kM3HGAXaIgFJq+b90PDkZ
	Ghcvxg4AOenl5YDj96TNjUfGjr0NvV8DDkctLcTmZwoGmhbSQiacOmoH8/D6xF5oUZcCOK/qEHj
	yN2PNHdkgpXDqqm9sEHBRAPviWOWhDhE6Nqz+U0GfCnXdYgis+UUoAkxcsHbcCnXr6S8ZEg22TX
	h0TWzdlKEliyVji3znguiojEMIq34jiudVbXM2EZEgxhQ0t8H1qJFlrVhTruycj0Y4sVAI4zwhx
	cPJqbRK9iUeQHvrSKeCOs+gFadf1xx+kDzKLugEdpHmx53dCp3Zrpw4IftiTniD2DWSzrc6zCvT
	rZ++IW6JwSafEOJBfVBa+j49d1IKGITDFDJbc5oJpJqHeFKC2HYXkDlj3nsqRJJMYstq5p1m+4j
	8pVPQtGEkrhArEwmYTCWzFL956xCJOVOGq2fk2rgw8LabOs1YSjOiBDXDFOF5iIfWY2DIN8jnCh
	ZmT3DZgo0skpyre9/lX+3BTrQuGoxgbi4yx4zr5vdM3coW2ORVrpkr2IPolzbJLAXU+LH4vT3c8
X-Received: by 2002:a05:7023:a5b:10b0:147:d430:7322 with SMTP id a92af1059eb24-1b556850746mr44671831c88.1.1796009855203;
        Sun, 29 Nov 2026 19:37:35 -0800 (PST)
X-Received: by 2002:a05:7023:a5b:10b0:147:d430:7322 with SMTP id a92af1059eb24-1b556850746mr44671801c88.1.1796009854657;
        Sun, 29 Nov 2026 19:37:34 -0800 (PST)
Received: from localhost (2001-b011-2008-63d2-c51c-5f26-7cff-775c.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:c51c:5f26:7cff:775c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm68133562c88.4.2026.11.29.19.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:37:34 -0800 (PST)
Date: Mon, 30 Nov 2026 11:37:33 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: Markus Probst <markus.probst@posteo.de>, gregkh@linuxfoundation.org,
	jirislaby@kernel.org, hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com, mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com, Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>, cocci@inria.fr
Cc: linux-serial@vger.kernel.org, platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH v6 0/3] serdev: handle devices without an ACPI or device
 tree node
Message-ID: <awzvHQA6JltwVYQ4@an-XPS-15-9520>
References: <cover.1792856688.git.an.wu@canonical.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1792856688.git.an.wu@canonical.com>

On Sun, Oct 25, 2026 at 10:03:14AM +0800, ChunAn Wu wrote:
> Driver-created serdev clients without an ACPI companion or device tree
> node currently have no modalias and cannot be matched to a driver:
> their modalias sysfs read returns -ENODEV and their creators force a
> bind with device_driver_attach().
> 
> Backlight function on dell-uart-backlight is not affected: that class
> device is registered independently and gets its own add uevent. The
> user-visible breakage is the failing modalias read on an existing
> serdev child -- Checkbox dkms_info_attachment aborts with
> "OSError: [Errno 19] No such device".
> 
> Resolve the two long-standing serdev-core TODOs by letting the creator
> pass a modalias to serdev_device_add() and giving the serdev driver an
> id_table, modelled on the SPI bus. ACPI and OF match first and are
> unchanged. Convert dell-uart-backlight and the Lenovo Yoga Tab 2 Pro
> fastcharger to this path and drop their force-attach workarounds.
> 
> Changes in v6:
> - Patch 1: switch dell-uart-backlight and yoga-tab2-pro-1380
>   fastcharger over to the new serdev_device_add() signature with
>   modalias=NULL so the tree keeps building through patch 1; patches
>   2/3 then switch them to a real modalias. Fixes the bisect break
>   that sashiko-bot flagged (true positive, Markus Probst confirmed).
> - Patch 1: wire up struct serdev_device_id in modpost, modelled on
>   the SPI bus: new DEVID() + DEVID_FIELD() entries in
>   scripts/mod/devicetable-offsets.c, do_serdev_entry() and devtable[]
>   entry in scripts/mod/file2alias.c, and the device-id/serdev.h
>   include in include/linux/mod_devicetable.h. Also add
>   serdev_device_id to scripts/coccinelle/misc/of_table.cocci.
>   Reported by sashiko-bot; the two in-tree firmware-less clients do
>   not need MODULE_DEVICE_TABLE(serdev, ...) because the same module
>   creates and drives their serdev child, but the plumbing matches
>   the other buses in case out-of-tree users want it. Markus Probst
>   confirmed as true positive.
> - Patch 1: drop the unused `#include <linux/string.h>` from
>   include/linux/serdev.h. strscpy() is used only in core.c, which
>   already pulls string.h transitively. Reported by Markus Probst.
> - Patch 1: drop Markus's v5 Reviewed-by. The modpost wiring and the
>   dell/yoga NULL-stub bisect fix are new code he has not seen; the
>   tag belongs on code that was actually reviewed.
> - Patch 3: drop the "serdev driver MUST be registered first" comment
>   in yt2_1380_fc_module_init(). With id_table matching the order of
>   driver_register vs device_add no longer matters. Reported by
>   Markus Probst.
> 
> Changes in v5:
> - Patch 1: restore is_serdev_device() guard at the top of
>   serdev_device_match(). Dropping it was correct when match only
>   called acpi/of helpers, but Patch 1 also adds
>   serdev_match_id(sdrv->id_table, serdev->modalias), which
>   dereferences serdev_device-only memory. Since serdev_controller
>   shares serdev_bus_type, the driver core calls .match on controllers
>   too; without the guard, serdev->modalias on a controller reads bytes
>   from inside host/nr/serdev/ops, and strcmp() can walk past the end of
>   the controller struct. Reported by sashiko-bot on 2/3 and 3/3.
> 
> Changes in v4:
> - Patch 1: drop the dead is_serdev_device() guard from the match
>   callback, and dereference serdev once at the top
> - Patch 1: drop the "large enough" comment on SERDEV_NAME_SIZE
> - Patch 1: in struct serdev_device_driver, place id_table right under
>   driver, next to driver->of_match_table and driver->acpi_match_table
> - Patch 1: merge serdev_device_set_modalias() into serdev_device_add()
>   so the modalias is set at the only point where forgetting it would
>   matter; internal firmware callers pass NULL
> - All three patches: tightened commit messages and moved the v2/v3
>   changelog narrative out of Patch 1 into this cover letter
> 
> Changes in v3:
> - Rename struct serdev_device::name to ::modalias; dev_name() is
>   unchanged
> - Model matching on the SPI bus: add struct serdev_device_id and
>   id_table; drop driver->name matching
> - Add serdev_device_set_modalias() helper and SERDEV_MODULE_PREFIX
> - No MODULE_DEVICE_TABLE(serdev, ...) support: both in-tree
>   firmware-less clients are created by the same module that provides
>   their driver, so udev has nothing to autoload
> 
> Changes in v2:
> - Instead of silently returning success with no modalias, use a
>   creator-supplied name as a "serial:<name>" modalias fallback and as
>   the matching key, so clients can bind through normal serdev matching
> 
> v5: https://lore.kernel.org/lkml/cover.1792831564.git.an.wu@canonical.com/
> v4: https://lore.kernel.org/lkml/20261024022930.2704030-1-an.wu@canonical.com/
> v3: https://lore.kernel.org/lkml/20261023052717.2577234-1-an.wu@canonical.com/
> v2: https://lore.kernel.org/lkml/20261022032842.2492572-1-an.wu@canonical.com/
> v1: https://lore.kernel.org/lkml/20261021092124.2306053-1-an.wu@canonical.com/
> 
> ChunAn Wu (3):
>   serdev: handle devices without an ACPI or device tree node
>   platform/x86: dell-uart-backlight: Bind through normal serdev matching
>   platform/x86: lenovo-yoga-tab2-pro-1380-fastcharger: Bind through
>     normal serdev matching
> 
>  MAINTAINERS                                   |  1 +
>  .../platform/x86/dell/dell-uart-backlight.c   | 18 +++---
>  .../lenovo/yoga-tab2-pro-1380-fastcharger.c   | 25 +++-----
>  .../platform/x86/x86-android-tablets/core.c   |  2 +-
>  drivers/power/sequencing/pwrseq-pcie-m2.c     |  2 +-
>  drivers/tty/serdev/core.c                     | 62 ++++++++++++++++---
>  include/linux/device-id/serdev.h              | 19 ++++++
>  include/linux/mod_devicetable.h               |  1 +
>  include/linux/serdev.h                        | 11 +++-
>  scripts/coccinelle/misc/of_table.cocci        | 16 ++---
>  scripts/mod/devicetable-offsets.c             |  3 +
>  scripts/mod/file2alias.c                      |  9 +++
>  12 files changed, 120 insertions(+), 49 deletions(-)
>  create mode 100644 include/linux/device-id/serdev.h
> 
> 
> base-commit: 9e947d96915af63e28896caae85a81b74855621b
> -- 
> 2.34.1
> 

gentle ping
