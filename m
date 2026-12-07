Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668287;
	b=XeFbmiCOCeu8+GBM2GhBkzDSMFAyANhaViqYsCChAm+bECqMLWlHckDHxeeNbGux90Z3
	 hhffG0ifvpQe4BkUkTPV/exyrLlg6XTqOjQFB29fV5abePt5jnv3WYQcpaMfRVrYqPoqf
	 /ufh+vyEHPcfyYna9NUsY94Lcyeaig14CupcjfL8f/4oQmV6buT+XX8vHf6KJ9QtMkZyx
	 uK9A3bBjhexPdL5N5K+OUEsmePo60jYU/09Qrb4ZMrN9gJOTSusSePxqVfG16ZfLFqd4x
	 MIbZdTe9aGedle2Zfrr56jnxhqCcUzGySLMQrMq2NpX7N6JKBslDQGJuh8LVQT+zOAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668287;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9esrReORDenbHq3wDJhc9oi5G9pmEW81pzhFh1EhB88=;
	b=qUOa2lL3ACtgQ+1KkaIT76/pk7cxuDJEEDOJuDQu0CEd1z6kpNccEQabGrWjUmPRweYg
	 9JiRCB0DMN333D/0elkbDpZsSJRyzQDq+OS9bGNnEB2Ip6fnczjYjYl3Xpm63EfJC3qLK
	 k4ICwjNt8kmKmo2yCLXWTXJfat/BUpLcns+cjdKyqX1ydnmHuwaxsoMDB8U6UAtw2Xt8A
	 xFDqEvVy2m4bOJjgGNMsdnmt0qiav/G9flV8GWs31D1XdjhvkZlSmHHh+Y7EDxL4Nd+Y+
	 ABM3oNuRr5Q50xOfMD3c8qEd2aRjeb8W9dKWdKo5QF/QNEPUCp1SYvevdSRFm2q3y0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0S9ACrw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A88C606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 18:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0S9ACrw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 685B11F00936;
	Mon,  7 Dec 2026 18:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668287;
	bh=9esrReORDenbHq3wDJhc9oi5G9pmEW81pzhFh1EhB88=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=c0S9ACrwieQ6eI6cGeLShUofjLE6yClv1rHUDtkbBb0vKgwlsZMTOrf60b0cxvSw5
	 ijCnt0F5cI8Ioqon3SNcvNPxL+lJfqQKClSCrD2nu91/8vupPdePZUTFkt+wtYTJjd
	 U3qxrgN3SDbiMs0fRCkHzDMHk/HwmCQ7b+1p9JXwELRxhp2V1ZRQcrLZRF33n5O5iu
	 n385HBnvIEMr1U9ummFILdqpr0tVVQ/dKvS1TMnbA3V1R1IV665Y44jjMgWOydKbmE
	 56Gehe0QAAS0eGqmnrSjtTzV0u9tMWJ4vJHb5wrUz55ark8MH7xHwafIAJ4aeDLcB4
	 ykBDRJzaAYsAQ==
Message-ID: <8aec786a-ac0d-4d76-9f1e-a1c1a1b18207@kernel.org>
Date: Mon, 7 Dec 2026 19:31:25 +0100
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] platform/x86: dell-smo8800: Don't include
 <linux/mod_devicetable.h>
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org
References: <20261207173255.1102803-2-u.kleine-koenig@baylibre.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261207173255.1102803-2-u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,

On 7-Dec-26 18:32, Uwe Kleine-K=C3=B6nig wrote:
> The consumers of drivers/platform/x86/dell/dell-smo8800-ids.h only need=

> two of the various *_device_id struct provided by
> <linux/mod_devicetable.h>:
>=20
> 	$ git grep -Eo "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|a=
uxiliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_de=
vice_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id=
|fsl_mc_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_devi=
ce_id|i3c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|is=
apnp_device_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device=
_id|mhi_device_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_d=
evice_id|pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_=
)?device_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|se=
rio_device_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|=
ssb_device_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_dev=
ice_id|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_d=
evice_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>" $(git grep -=
l dell-smo8800-ids.h) drivers/platform/x86/dell/dell-smo8800-ids.h | sort=
 -u
> 	drivers/platform/x86/dell/dell-lis3lv02d.c:dmi_system_id
> 	drivers/platform/x86/dell/dell-smo8800-ids.h:acpi_device_id
>=20
> The first file also includes <linux/dmi.h>, so it's enough to replace
> <linux/mod_devicetable.h> by <linux/device-id/acpi.h>.
>=20
> This changes brins us one step closer to the goal of removing
> <linux/mod_devicetable.h>.
>=20
> Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans


> ---
>  drivers/platform/x86/dell/dell-smo8800-ids.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/platform/x86/dell/dell-smo8800-ids.h b/drivers/pla=
tform/x86/dell/dell-smo8800-ids.h
> index ec58e229ba7a..b09f856b45c3 100644
> --- a/drivers/platform/x86/dell/dell-smo8800-ids.h
> +++ b/drivers/platform/x86/dell/dell-smo8800-ids.h
> @@ -8,7 +8,7 @@
>  #ifndef _DELL_SMO8800_IDS_H_
>  #define _DELL_SMO8800_IDS_H_
> =20
> -#include <linux/mod_devicetable.h>
> +#include <linux/device-id/acpi.h>
>  #include <linux/module.h>
> =20
>  static const struct acpi_device_id smo8800_ids[] =3D {
>=20
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9

