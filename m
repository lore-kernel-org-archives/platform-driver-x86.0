Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310972;
	b=Qzswec3KV2J9JF/QMv/OIssQOFR19qfYaJuroNf07X4j48nGtu9hUuPiklKETgb/KvsR
	 fm9W20i7y5+ywrIFA3FN2cxpXnIuEAzT+ihY1/XlEooKm1feFSuNSiXWVqY2ecrUgk4XS
	 CqbXVW3oz+lIQcqrPylwbOSTC3/Srbi5hAYS2TtlN9AafckH1YRP88DMhygos+sEF2NPp
	 Z8EHc3ZM6CC6O1/WcsuuSFClfkFMzqWFyq0GURGoGTOQP/0/eDQFf3ZQY6nr4CM6g+ujt
	 zu+MrLZtgJsGDipryDFlxyOjOwOrhBAeXKVCskwELEVaJNzxfl2A5q63bXCkK+1CY0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310972;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=3UE/qjuiWMrCTzh3wd9V7FSwieKGfHCNJxMPz7gcJec=;
	b=hu8DjSwu5vUD/KgvWzMpHbN3bmazll+R3nZXyA1O/OEJ+VVVeJ1mx08YyJJbpzk/hq2u
	 vurcyVkBJM2jwdqd8TX0LSGrapUXRDNvc7TgbZChasCSsgtlpRSb1EHuAfz4KyWQ+JIZO
	 zNRGJNx6vxzZmiWLpwVfDMvfZNiJrYGqh/srGG4oNa0ffQ8z7EuTn20TIiJdGehrrGpDQ
	 A5SSNItvLDESgIzhIyft69mQIQvYp4n/BhmixN61dC2NdtAGapE411cyGpuzWyFb+FzBt
	 ymVrQoRa7be1ITWEAqmPiDyYJKjvF8qAv8uobQo+3RWo8c2sN7pDsaEOgpnYXws+rQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ckSD9yTc;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468E8606A681
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 15:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468E8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ckSD9yTc
DKIM2-Signature:  i=1; m=1; t=1796310969;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:TPJgomgP9eEAEjXIS/VE3jPxM9I1
   mnOBqEE0pSch5bo/8QREM1Fn6XS4IihHtdaLWLrVcm7IUEFiwwJOgcNHqeiZUCnlgrAoz7EV+Gq
   hrbHMaPwbwc/OIIuYte+LEdhu1RcuzIUR3luEJaUbdW9h/iatWTIc+1yZgBpXHAD2YEnyQ5RLs8
   2H3UIFaZguAXiWSjIeOorZfxQo78YVCqUW96aeSMng/L7DMvhvSq1fgZ/1pof9wyhT5sqRPJcGM
   r1w35ILRAqADSFqzRvKnE3ktD/9S6lEikBdFFo4UoTG7l9CDGJOJlrTXvcOUcs/RcAfBR/fTszZ
   y9+3ssWb+8Y48w==;
Message-Instance:  m=1;
 h=sha256:
   d5+064oAGuMtgKVGoZVr7f9OYsUAhNnevDntWQmld08=:
   kEE4FzTR2+ht/SikdDiqI7hNjn7JuiYBbH/Kp52SWE8=,
  sha512:
   oyNHyAR9pxKQsqpHwxbubJB6+HU5fk2OHeVjOCdYMdH5lznL1xubQISCCFZ+Dz8x/lC0txpAr0uC7WwwqwkTeQ==:
   R2bSPIZV6sYz3Hyjmh9VbCeBakDeNaRHWrQaL+E+GaojK17wkzx6JgcD9huViEI2knikkBz3EwFDrjUlWiBiCA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796310957; x=1796915757; i=w_armin@gmx.de;
	bh=3UE/qjuiWMrCTzh3wd9V7FSwieKGfHCNJxMPz7gcJec=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=ckSD9yTclgk4xHEx30vFzZ7+mXW2pcCKe8TrH7Rq6BDf6ty6tJojcCLL3U4QIT/o
	 nWVLu/DXGyWYs4JUILx3XETTaZ9TYKg1DfgT4zTpXPV+KI3sAb33E2aVzHmqKJdwA
	 eFX2Yw72SjlzuYuD4UbsI4ug14WIJdIgp9YkaX6HW/UZM+0T1djBA1sB2x9iorfXu
	 ufaZFcvL6bIt9ow4cbRCW1pDdUfexxZ+kRT29CDEAbkQgu2m+ViDt6kUBHoGaLDPw
	 IqGENAVWmcL9G1JcGw/pC03HGlsEB7xrp2IahiLH/Ibr9T5zem6ifRIVEmJTrWQVR
	 rHtPUFcmkpeciLo9Fw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MryXH-1yDT1k2pb3-00gDvU; Thu, 03
 Dec 2026 16:15:57 +0100
Message-ID: <e0e7ee44-4dc2-4bdb-98a2-c9d13aa26022@gmx.de>
Date: Thu, 3 Dec 2026 16:15:56 +0100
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
Subject: Re: [PATCH v3] platform/x86: uniwill-laptop: Remove cTGP control from
 unsupported devices
To: Werner Sembach <wse@tuxedocomputers.com>, Hans de Goede
 <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261124165230.680864-1-wse@tuxedocomputers.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261124165230.680864-1-wse@tuxedocomputers.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:it6P2GhL04gwCkhDER/PdXIlqmA0kyM5S4lKUu95fGYhXzcyd0H
 vHchzrVpv6Ye4WjAC3O3FygQF3z2rtouITyehuYgcrEalf5bnTPg8ssjI2Vqk10IEyYJ5K9
 KJTrWW7sBQpyypIj/gLXmiMD/Ebe149E2tGDtIqySx4WgmjExt7lTHHZorE80rHcqY5B+Jy
 1fexQVnsP9sGVDogTQeRg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:jP3OZusmIuw=;NzurPgCKY0F1nR4tc1FqmaIwQc+
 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
 CGbmsn

Am 24.11.26 um 17:39 schrieb Werner Sembach:
> Some devices like the InfinityBook Pro series have Dynamic Boost support=
,
> but the cTGP setting is actually ignored.
>=20
> This commit adds the ability to still initialize DB, but hide the noop c=
TGP
> sysfs attribute and applies this to the respective devices.
>=20
> Currently there is no functional difference between setting only
> UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL and UNIWILL_FEATURE_NVIDIA_DB_SUPPOR=
T +
> UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL. In both cases the initialization
> procedure is still the same and UNIWILL_FEATURE_NVIDIA_DB_SUPPORT has no
> sysfs attributes to show or hide. However for the possibillity of this t=
o
> change in the future and semantical reasons, the bits should still be se=
t
> accordingly.

Hi,

this is much better, but i think without support for cTGP control, the
EC_ADDR_CTGP_DB_CTGP_OFFSET register should not be touched at all during
initialization. Also setting CTGP_DB_CTGP_ENABLE inside=20
EC_ADDR_CTGP_DB_CTRL should be skipped in such cases, so the EC knows=20
that we do not intent to take control of the cTGP setting.

Do you know if EC_ADDR_CTGP_DB_TPP_OFFSET has some meaning with dynamic=20
boost?

Thanks,
Armin Wolf

> Signed-off-by: Werner Sembach <wse@tuxedocomputers.com>
> ---
> V2: Fix "force" mode not respecting mutual exclusivity of new feature bi=
t.
> V3: Change semantics from "DB only" to "DB support" undoing V2 changes i=
n
>      the process.
>=20
>   drivers/platform/x86/uniwill/uniwill-acpi.c | 39 +++++++++++++++------
>   1 file changed, 29 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platf=
orm/x86/uniwill/uniwill-acpi.c
> index e2a6a704e942e..3d8f40239708c 100644
> --- a/drivers/platform/x86/uniwill/uniwill-acpi.c
> +++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
> @@ -365,11 +365,12 @@
>   #define UNIWILL_FEATURE_GPU_TEMP		BIT(7)
>   #define UNIWILL_FEATURE_PRIMARY_FAN		BIT(8)
>   #define UNIWILL_FEATURE_SECONDARY_FAN		BIT(9)
> -#define UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL	BIT(10)
> -#define UNIWILL_FEATURE_USB_C_POWER_PRIORITY	BIT(11)
> -#define UNIWILL_FEATURE_KEYBOARD_BACKLIGHT	BIT(12)
> -#define UNIWILL_FEATURE_AC_AUTO_BOOT		BIT(13)
> -#define UNIWILL_FEATURE_USB_POWERSHARE		BIT(14)
> +#define UNIWILL_FEATURE_NVIDIA_DB_SUPPORT	BIT(10)
> +#define UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL	BIT(11)
> +#define UNIWILL_FEATURE_USB_C_POWER_PRIORITY	BIT(12)
> +#define UNIWILL_FEATURE_KEYBOARD_BACKLIGHT	BIT(13)
> +#define UNIWILL_FEATURE_AC_AUTO_BOOT		BIT(14)
> +#define UNIWILL_FEATURE_USB_POWERSHARE		BIT(15)
>   UNIWILL_FEATURE_NVIDIA_DB_SUPPORT
>   enum usb_c_power_priority_options {
>   	USB_C_POWER_PRIORITY_CHARGING =3D 0,
> @@ -1004,7 +1005,9 @@ static int uniwill_nvidia_ctgp_init(struct uniwill=
_data *data)
>   {
>   	int ret;
>  =20
> -	if (!uniwill_device_supports(data, UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL=
))
> +	if (!uniwill_device_supports_any(data,
> +					 UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
> +					 UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL))
>   		return 0;
>  =20
>   	ret =3D regmap_write(data->regmap, EC_ADDR_CTGP_DB_CTGP_OFFSET, 0);
> @@ -2577,7 +2580,9 @@ static int uniwill_suspend_usb_powershare(struct u=
niwill_data *data)
>  =20
>   static int uniwill_suspend_nvidia_ctgp(struct uniwill_data *data)
>   {
> -	if (!uniwill_device_supports(data, UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL=
))
> +	if (!uniwill_device_supports_any(data,
> +					 UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
> +					 UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL))
>   		return 0;
>  =20
>   	return regmap_clear_bits(data->regmap, EC_ADDR_CTGP_DB_CTRL,
> @@ -2686,7 +2691,9 @@ static int uniwill_resume_usb_powershare(struct un=
iwill_data *data)
>  =20
>   static int uniwill_resume_nvidia_ctgp(struct uniwill_data *data)
>   {
> -	if (!uniwill_device_supports(data, UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL=
))
> +	if (!uniwill_device_supports_any(data,
> +					 UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
> +					 UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL))
>   		return 0;
>  =20
>   	return regmap_set_bits(data->regmap, EC_ADDR_CTGP_DB_CTRL,
> @@ -2773,6 +2780,7 @@ static struct uniwill_device_descriptor machenike_=
l16p_descriptor __initdata =3D {
>   		    UNIWILL_FEATURE_GPU_TEMP |
>   		    UNIWILL_FEATURE_PRIMARY_FAN |
>   		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>   		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>   		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
>   		    UNIWILL_FEATURE_AC_AUTO_BOOT |
> @@ -2789,6 +2797,7 @@ static struct uniwill_device_descriptor mechrevo_y=
ilong15pro_descriptor __initda
>   		    UNIWILL_FEATURE_GPU_TEMP |
>   		    UNIWILL_FEATURE_PRIMARY_FAN |
>   		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>   		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>   		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
>   		    UNIWILL_FEATURE_AC_AUTO_BOOT |
> @@ -2805,6 +2814,7 @@ static struct uniwill_device_descriptor mechrevo_j=
iaolong_series_x6xr55xk __init
>   		    UNIWILL_FEATURE_GPU_TEMP |
>   		    UNIWILL_FEATURE_PRIMARY_FAN |
>   		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>   		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>   		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
>   		    UNIWILL_FEATURE_AC_AUTO_BOOT |
> @@ -2845,6 +2855,7 @@ static struct uniwill_device_descriptor lapkc71e_d=
escriptor __initdata =3D {
>   		    UNIWILL_FEATURE_GPU_TEMP |
>   		    UNIWILL_FEATURE_PRIMARY_FAN |
>   		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>   		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL,
>   	.lightbar_max_intensity =3D 200,
>   };
> @@ -2910,7 +2921,7 @@ static struct uniwill_device_descriptor phxtqxx_ph=
xagxx_phxaqxx_phxpgxx_descript
>   		    UNIWILL_FEATURE_GPU_TEMP |
>   		    UNIWILL_FEATURE_PRIMARY_FAN |
>   		    UNIWILL_FEATURE_SECONDARY_FAN |
> -		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
> +		    UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>   		    UNIWILL_FEATURE_USB_C_POWER_PRIORITY |
>   		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT,
>   	.kbd_led_single_color =3D true,
> @@ -2925,6 +2936,7 @@ static struct uniwill_device_descriptor gmxmgxx_gm=
xngxx_gmxxgxx_descriptor __ini
>   		    UNIWILL_FEATURE_GPU_TEMP |
>   		    UNIWILL_FEATURE_PRIMARY_FAN |
>   		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>   		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>   		    UNIWILL_FEATURE_USB_C_POWER_PRIORITY |
>   		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT,
> @@ -2940,6 +2952,7 @@ static struct uniwill_device_descriptor gmxzgxx_gm=
xtgxx_pol_descriptor __initdat
>   		    UNIWILL_FEATURE_GPU_TEMP |
>   		    UNIWILL_FEATURE_PRIMARY_FAN |
>   		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>   		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>   		    UNIWILL_FEATURE_USB_C_POWER_PRIORITY |
>   		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT,
> @@ -2956,6 +2969,7 @@ static struct uniwill_device_descriptor gmxzgxx_gm=
xtgxx_ste_descriptor __initdat
>   		    UNIWILL_FEATURE_GPU_TEMP |
>   		    UNIWILL_FEATURE_PRIMARY_FAN |
>   		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>   		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>   		    UNIWILL_FEATURE_USB_C_POWER_PRIORITY,
>   	.lightbar_max_intensity =3D 36,
> @@ -2996,6 +3010,7 @@ static struct uniwill_device_descriptor gmxrgxx_de=
scriptor __initdata =3D {
>   		    UNIWILL_FEATURE_GPU_TEMP |
>   		    UNIWILL_FEATURE_PRIMARY_FAN |
>   		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>   		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL,
>   	.probe =3D gmxrgxx_probe,
>   };
> @@ -3009,6 +3024,7 @@ static struct uniwill_device_descriptor gmxagxx_de=
scriptor __initdata =3D {
>   		    UNIWILL_FEATURE_GPU_TEMP |
>   		    UNIWILL_FEATURE_PRIMARY_FAN |
>   		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>   		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL,
>   	.lightbar_max_intensity =3D 36,
>   };
> @@ -3021,6 +3037,7 @@ static struct uniwill_device_descriptor gmxxgxx_gm=
xpxxx_descriptor __initdata =3D
>   		    UNIWILL_FEATURE_GPU_TEMP |
>   		    UNIWILL_FEATURE_PRIMARY_FAN |
>   		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>   		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL,
>   };
>  =20
> @@ -3046,6 +3063,7 @@ static struct uniwill_device_descriptor gmxhgxx_de=
scriptor __initdata =3D {
>   		    UNIWILL_FEATURE_GPU_TEMP |
>   		    UNIWILL_FEATURE_PRIMARY_FAN |
>   		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>   		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>   		    UNIWILL_FEATURE_AC_AUTO_BOOT |
>   		    UNIWILL_FEATURE_USB_POWERSHARE |
> @@ -3062,6 +3080,7 @@ static struct uniwill_device_descriptor gmxixxx_xx=
xx45xx_xxxx55xx_xxxx57xx_descr
>   		    UNIWILL_FEATURE_GPU_TEMP |
>   		    UNIWILL_FEATURE_PRIMARY_FAN |
>   		    UNIWILL_FEATURE_SECONDARY_FAN |
> +		    UNIWILL_FEATURE_NVIDIA_DB_SUPPORT |
>   		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
>   		    UNIWILL_FEATURE_AC_AUTO_BOOT |
>   		    UNIWILL_FEATURE_USB_POWERSHARE,
> @@ -3106,7 +3125,7 @@ static int phxarxx_phxaqxx_probe(struct uniwill_da=
ta *data)
>  =20
>   	if (value & HAS_GPU)
>   		data->features |=3D UNIWILL_FEATURE_GPU_TEMP |
> -				  UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL;
> +				  UNIWILL_FEATURE_NVIDIA_DB_SUPPORT;
>  =20
>   	return 0;
>   };

