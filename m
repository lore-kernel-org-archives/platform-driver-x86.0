Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544553;
	b=xU3LUnN10cq86a9M/F+uQSZB5l3G1Y5GyG3S3wgHLK5sijpI7MnvaZFtMXm67OaGCsvd
	 gazVuQwTThBE9HU+YylX+d8RZwMe2EIdJusjTDjEkWDq2M6hIREYakf+FIhqd+EvLbeYp
	 a+CEX0TkFuaImXaotngLGnHsbbQJ+odY+cZPy0JXX5hbMEuuRDRMO8QP2eRUN7dGBgC5V
	 /Y57dTez11DaUOgGpdr9f1N6zXO3yWx+AArxSlheIYh/doIdnx5kjtC+IVFNie4MZgZVS
	 zOD0EVvLm9FyoqT+gsxMFsmoOKuW4ILNKlKpBNXg46ILdSpFhfrVpp0CKW0U+08++EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544553;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=VtU5Ilmsfi6f7Nzi0ffufBoXg1sb9PLEfaC32KWZqMU=;
	b=5qy23+ycNeQNhT9nYVTr2zdF8ZG8ouAHINfO+MQR/vjGX7Rx9MoGn3NZwbSbsj/cDyST
	 UglUvdDluMGeAr5KQp8JetqIzr/m7+5FjQ1xT0+uCgTuduN/pyA7vBLj1U1NGhI1LgQ6W
	 J0w6SCXqcFeEBSytb81p57wsmmF6p8rmY5y/a9/uBEAAHNV4AqSI37qSs9rONX+MCbZ3o
	 Ks+g2NSHeRj5y/MbDIUbg7iFJgQyvVUQgMVC1f83Q20X/FKv+JGnkXnUR+4ZR+DpMs+Kj
	 W0KICz/X8P+XCMIOccyl+OdCOf6/kT8T1qTXNYUymmq4vfuu+BNGGC4u3H22L85Vb2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="CxZt/Vp3";
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46997606A33C
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 21:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46997606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=CxZt/Vp3
DKIM2-Signature:  i=1; m=1; t=1797544550;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:VY/b74RnE1PfTVa20gimxqDnRrxs
   4O+KaL1LaCsntW8eLZRuqUIk3gxHJZzWPkI8uRFMieMC3JQZXNFxhfuXzavepAeTPoNOG35Q1LV
   HlnQFRFYtbucGJOSaHMpuv5fyJM9ImKaHR/SMbqOD7cgxrZwnoaO4jLnApcahs/e/CJrXS2UHcr
   IPHVcRoGp4wSuHq05I0rGU/Vw4iz+9uNl4iiWT69HTR1I6D9PBd42s2Plclk8VuGTakQ2WvDK1U
   0/D0LdiGP48HELT485n4faVVQHqlOCe5EcbgisRL6Un4XFJxaN5D2dcXR5ckU5khpPbDDtEa0k6
   t8pipjr2gmrn6g==;
Message-Instance:  m=1;
 h=sha256:
   o9bX13vkyGrstay/C6y9Ck0CC4vqK+dyr9315+d70Mk=:
   yoJzWIPXVyBDqSDamUyW5qdLEzU/ANfIz0vF0II1Thc=,
  sha512:
   eKZc7XfCFRpW/7JCQi9tHvaPlBjcGQrCfhvMUoyTjabuiNeOEkJQKg1Y+QamgJX5wp8uQRtCHNlluJO70SJUWQ==:
   tbzSuudHfc+UQaXu63Ix/xcWxFzzrVT9YDiMFmM7w4YLW9qzaXghLGp9U7YOtCHGUryfEF6GFzrkn7/kwM9a9w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797544472; x=1798149272; i=w_armin@gmx.de;
	bh=VtU5Ilmsfi6f7Nzi0ffufBoXg1sb9PLEfaC32KWZqMU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=CxZt/Vp3kZTz3A6ARLV222F36KgG+vsJ/cy7twjZuRTsRzaHxmMl0FbRZgMnDy78
	 tEsx/IqfRkaSc218LeoVhwwbCNxpSMVTTDxxlH36dvqehf453bg678NP1ZFP+37QW
	 3AMouUadrMk07NVWKVFZUmTJNWM4/8Ali2KxIfPoS1dhfJ34rKOat5eln3zvfpKTL
	 fYjJLMPYufk4qXgu9v2eqd99PunSMBVAQabuMzO3GycXpayGKkMz9G61d5DikkAtu
	 lrtoRdXByffnW/OcMwvi3V+AmYYGW3XZNe0luNoaqZrI+q+tUljIVwyPLAM1Z1AXw
	 /gtFKPZV7GP2nBCYCw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MZTmY-1xqudV45xu-00MM7Y; Thu, 17
 Dec 2026 22:54:32 +0100
Message-ID: <4013c42f-2be3-4d9a-8e43-bdbf9f8c4b78@gmx.de>
Date: Thu, 17 Dec 2026 22:54:30 +0100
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
Subject: Re: [PATCH v3 3/9] platform: dell: Move out of x86 directory
To: Brian Mak <bmak@nvidia.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: David Cemin <dcemin@nvidia.com>, Lucas De Marchi <ldemarchi@nvidia.com>,
 Kurt Borja <kuurtb@gmail.com>, Stuart Hayes <stuart.w.hayes@gmail.com>,
 Matthew Garrett <mjg59@srcf.ucam.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, Lyndon Sanche <lsanche@lyndeno.ca>,
 Prasanth Ksr <prasanth.ksr@dell.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, platform-driver-x86@vger.kernel.org,
 Dell.Client.Kernel@dell.com, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207221954.74225-1-bmak@nvidia.com>
 <20261207221954.74225-4-bmak@nvidia.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261207221954.74225-4-bmak@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:9Tg33n9UCi/oII7CNX5tX2TnATlP/K5wK8ha1uAGOFLq4ie3YQv
 ADn7wVaaFsiO6sxrSWA1G/g8ZsV71RfEhoPrX+95qdC9zVMPGhhfINjv2mjtKLmCVgjmGAe
 O14MUg6LAQlkZ+0sOKBv8oFrFl++06Ssgp0icEz/6VkQUSFUkTvTAZQMfoLYn48F/BGhGdx
 8/yENKku0LLwadd02G6+g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:nSKxpyaSNyk=;C0ZH203IPRSdNnsybbLxGtw6nCk
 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

Am 07.12.26 um 23:19 schrieb Brian Mak:
> With the introduction of the Dell XPS 16 Creator Edition, Dell platform
> drivers are no longer just applicable to x86, but also ARM64. Move Dell
> platform drivers out of the x86 directory, so they can be reused for
> ARM64.
>=20
> Rename CONFIG_X86_PLATFORM_DRIVERS_DELL to CONFIG_DELL_PLATFORMS, and
> add a transitional config.

Looks good to me, but please drop the transitional config. Having a=20
dangling Kconfig symbol might otherwise create confusion in the future.

Thanks,
Armin Wolf

>=20
> Signed-off-by: Brian Mak <bmak@nvidia.com>
> ---
>   .../admin-guide/laptops/alienware-wmi.rst     |  4 +--
>   MAINTAINERS                                   | 30 +++++++++----------
>   drivers/platform/Kconfig                      |  2 ++
>   drivers/platform/Makefile                     |  1 +
>   drivers/platform/{x86 =3D> }/dell/Kconfig       | 18 +++++++----
>   drivers/platform/{x86 =3D> }/dell/Makefile      |  4 +--
>   .../{x86 =3D> }/dell/alienware-wmi-base.c       |  0
>   .../{x86 =3D> }/dell/alienware-wmi-legacy.c     |  0
>   .../{x86 =3D> }/dell/alienware-wmi-wmax.c       |  0
>   .../platform/{x86 =3D> }/dell/alienware-wmi.h   |  0
>   drivers/platform/{x86 =3D> }/dell/dcdbas.c      |  0
>   drivers/platform/{x86 =3D> }/dell/dcdbas.h      |  0
>   .../{x86 =3D> }/dell/dell-dw5826e-reset.c       |  0
>   drivers/platform/{x86 =3D> }/dell/dell-laptop.c |  0
>   .../platform/{x86 =3D> }/dell/dell-lis3lv02d.c  |  0
>   drivers/platform/{x86 =3D> }/dell/dell-pc.c     |  0
>   drivers/platform/{x86 =3D> }/dell/dell-rbtn.c   |  0
>   drivers/platform/{x86 =3D> }/dell/dell-rbtn.h   |  0
>   .../{x86 =3D> }/dell/dell-smbios-base.c         |  0
>   .../platform/{x86 =3D> }/dell/dell-smbios-smm.c |  0
>   .../platform/{x86 =3D> }/dell/dell-smbios-wmi.c |  0
>   drivers/platform/{x86 =3D> }/dell/dell-smbios.h |  0
>   .../{x86 =3D> }/dell/dell-smo8800-ids.h         |  0
>   .../platform/{x86 =3D> }/dell/dell-smo8800.c    |  0
>   .../{x86 =3D> }/dell/dell-uart-backlight.c      |  2 +-
>   .../platform/{x86 =3D> }/dell/dell-wmi-aio.c    |  0
>   .../platform/{x86 =3D> }/dell/dell-wmi-base.c   |  0
>   .../platform/{x86 =3D> }/dell/dell-wmi-ddv.c    |  0
>   .../{x86 =3D> }/dell/dell-wmi-descriptor.c      |  0
>   .../{x86 =3D> }/dell/dell-wmi-descriptor.h      |  0
>   .../platform/{x86 =3D> }/dell/dell-wmi-led.c    |  0
>   .../{x86 =3D> }/dell/dell-wmi-privacy.c         |  0
>   .../{x86 =3D> }/dell/dell-wmi-privacy.h         |  0
>   .../{x86 =3D> }/dell/dell-wmi-sysman/Makefile   |  0
>   .../dell/dell-wmi-sysman/biosattr-interface.c |  0
>   .../dell/dell-wmi-sysman/dell-wmi-sysman.h    |  0
>   .../dell/dell-wmi-sysman/enum-attributes.c    |  0
>   .../dell/dell-wmi-sysman/int-attributes.c     |  0
>   .../dell/dell-wmi-sysman/passobj-attributes.c |  0
>   .../dell-wmi-sysman/passwordattr-interface.c  |  0
>   .../dell/dell-wmi-sysman/string-attributes.c  |  0
>   .../{x86 =3D> }/dell/dell-wmi-sysman/sysman.c   |  0
>   drivers/platform/{x86 =3D> }/dell/dell_rbu.c    |  0
>   drivers/platform/x86/Kconfig                  |  2 --
>   drivers/platform/x86/Makefile                 |  3 --
>   .../x86/dell-uart-backlight-emulator/README   |  4 +--
>   46 files changed, 37 insertions(+), 33 deletions(-)
>   rename drivers/platform/{x86 =3D> }/dell/Kconfig (96%)
>   rename drivers/platform/{x86 =3D> }/dell/Makefile (93%)
>   rename drivers/platform/{x86 =3D> }/dell/alienware-wmi-base.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/alienware-wmi-legacy.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/alienware-wmi-wmax.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/alienware-wmi.h (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dcdbas.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dcdbas.h (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-dw5826e-reset.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-laptop.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-lis3lv02d.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-pc.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-rbtn.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-rbtn.h (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-smbios-base.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-smbios-smm.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-smbios-wmi.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-smbios.h (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-smo8800-ids.h (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-smo8800.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-uart-backlight.c (99%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-aio.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-base.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-ddv.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-descriptor.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-descriptor.h (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-led.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-privacy.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-privacy.h (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-sysman/Makefile (100=
%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-sysman/biosattr-inte=
rface.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-sysman/dell-wmi-sysm=
an.h (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-sysman/enum-attribut=
es.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-sysman/int-attribute=
s.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-sysman/passobj-attri=
butes.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-sysman/passwordattr-=
interface.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-sysman/string-attrib=
utes.c (100%)
>   rename drivers/platform/{x86 =3D> }/dell/dell-wmi-sysman/sysman.c (100=
%)
>   rename drivers/platform/{x86 =3D> }/dell/dell_rbu.c (100%)
>=20
> diff --git a/Documentation/admin-guide/laptops/alienware-wmi.rst b/Docum=
entation/admin-guide/laptops/alienware-wmi.rst
> index e532c60db8e2..2156d46e4b74 100644
> --- a/Documentation/admin-guide/laptops/alienware-wmi.rst
> +++ b/Documentation/admin-guide/laptops/alienware-wmi.rst
> @@ -40,8 +40,8 @@ parameters:
>  =20
>   If the module loads successfully with these parameters, consider submi=
tting a
>   patch adding your model to the ``awcc_dmi_table`` located in
> -``drivers/platform/x86/dell/alienware-wmi-wmax.c`` or contacting the ma=
intainer
> -for further guidance.
> +``drivers/platform/dell/alienware-wmi-wmax.c`` or contacting the mainta=
iner for
> +further guidance.
>  =20
>   Status
>   ------
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 2f49dfb82fa2..2cdb876fd2f4 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -868,7 +868,7 @@ F:	Documentation/ABI/testing/debugfs-alienware-wmi
>   F:	Documentation/ABI/testing/sysfs-platform-alienware-wmi
>   F:	Documentation/admin-guide/laptops/alienware-wmi.rst
>   F:	Documentation/wmi/devices/alienware-wmi.rst
> -F:	drivers/platform/x86/dell/alienware-wmi*
> +F:	drivers/platform/dell/alienware-wmi*
>  =20
>   ALLEGRO DVT VIDEO IP CORE DRIVER
>   M:	Michael Tretter <m.tretter@pengutronix.de>
> @@ -7452,17 +7452,17 @@ M:	Matthew Garrett <mjg59@srcf.ucam.org>
>   M:	Pali Roh=C3=A1r <pali@kernel.org>
>   L:	platform-driver-x86@vger.kernel.org
>   S:	Maintained
> -F:	drivers/platform/x86/dell/dell-laptop.c
> +F:	drivers/platform/dell/dell-laptop.c
>  =20
>   DELL LAPTOP FREEFALL DRIVER
>   M:	Pali Roh=C3=A1r <pali@kernel.org>
>   S:	Maintained
> -F:	drivers/platform/x86/dell/dell-smo8800.c
> +F:	drivers/platform/dell/dell-smo8800.c
>  =20
>   DELL LAPTOP RBTN DRIVER
>   M:	Pali Roh=C3=A1r <pali@kernel.org>
>   S:	Maintained
> -F:	drivers/platform/x86/dell/dell-rbtn.*
> +F:	drivers/platform/dell/dell-rbtn.*
>  =20
>   DELL LAPTOP SMM DRIVER
>   M:	Pali Roh=C3=A1r <pali@kernel.org>
> @@ -7475,32 +7475,32 @@ DELL PC DRIVER
>   M:	Lyndon Sanche <lsanche@lyndeno.ca>
>   L:	platform-driver-x86@vger.kernel.org
>   S:	Maintained
> -F:	drivers/platform/x86/dell/dell-pc.c
> +F:	drivers/platform/dell/dell-pc.c
>  =20
>   DELL REMOTE BIOS UPDATE DRIVER
>   M:	Stuart Hayes <stuart.w.hayes@gmail.com>
>   L:	platform-driver-x86@vger.kernel.org
>   S:	Maintained
> -F:	drivers/platform/x86/dell/dell_rbu.c
> +F:	drivers/platform/dell/dell_rbu.c
>  =20
>   DELL SMBIOS DRIVER
>   M:	Pali Roh=C3=A1r <pali@kernel.org>
>   L:	Dell.Client.Kernel@dell.com
>   L:	platform-driver-x86@vger.kernel.org
>   S:	Maintained
> -F:	drivers/platform/x86/dell/dell-smbios.*
> +F:	drivers/platform/dell/dell-smbios.*
>  =20
>   DELL SMBIOS SMM DRIVER
>   L:	Dell.Client.Kernel@dell.com
>   L:	platform-driver-x86@vger.kernel.org
>   S:	Maintained
> -F:	drivers/platform/x86/dell/dell-smbios-smm.c
> +F:	drivers/platform/dell/dell-smbios-smm.c
>  =20
>   DELL SMBIOS WMI DRIVER
>   L:	Dell.Client.Kernel@dell.com
>   L:	platform-driver-x86@vger.kernel.org
>   S:	Maintained
> -F:	drivers/platform/x86/dell/dell-smbios-wmi.c
> +F:	drivers/platform/dell/dell-smbios-wmi.c
>   F:	tools/wmi/dell-smbios-example.c
>  =20
>   DELL SYSTEMS MANAGEMENT BASE DRIVER (dcdbas)
> @@ -7508,7 +7508,7 @@ M:	Stuart Hayes <stuart.w.hayes@gmail.com>
>   L:	platform-driver-x86@vger.kernel.org
>   S:	Maintained
>   F:	Documentation/userspace-api/dcdbas.rst
> -F:	drivers/platform/x86/dell/dcdbas.*
> +F:	drivers/platform/dell/dcdbas.*
>  =20
>   DELL WMI DDV DRIVER
>   M:	Armin Wolf <W_Armin@gmx.de>
> @@ -7516,24 +7516,24 @@ S:	Maintained
>   F:	Documentation/ABI/testing/debugfs-dell-wmi-ddv
>   F:	Documentation/ABI/testing/sysfs-platform-dell-wmi-ddv
>   F:	Documentation/wmi/devices/dell-wmi-ddv.rst
> -F:	drivers/platform/x86/dell/dell-wmi-ddv.c
> +F:	drivers/platform/dell/dell-wmi-ddv.c
>  =20
>   DELL WMI DESCRIPTOR DRIVER
>   L:	Dell.Client.Kernel@dell.com
>   S:	Maintained
> -F:	drivers/platform/x86/dell/dell-wmi-descriptor.c
> +F:	drivers/platform/dell/dell-wmi-descriptor.c
>  =20
>   DELL WMI HARDWARE PRIVACY SUPPORT
>   L:	Dell.Client.Kernel@dell.com
>   L:	platform-driver-x86@vger.kernel.org
>   S:	Maintained
> -F:	drivers/platform/x86/dell/dell-wmi-privacy.c
> +F:	drivers/platform/dell/dell-wmi-privacy.c
>  =20
>   DELL WMI NOTIFICATIONS DRIVER
>   M:	Matthew Garrett <mjg59@srcf.ucam.org>
>   M:	Pali Roh=C3=A1r <pali@kernel.org>
>   S:	Maintained
> -F:	drivers/platform/x86/dell/dell-wmi-base.c
> +F:	drivers/platform/dell/dell-wmi-base.c
>  =20
>   DELL WMI SYSMAN DRIVER
>   M:	Prasanth Ksr <prasanth.ksr@dell.com>
> @@ -7541,7 +7541,7 @@ L:	Dell.Client.Kernel@dell.com
>   L:	platform-driver-x86@vger.kernel.org
>   S:	Maintained
>   F:	Documentation/ABI/testing/sysfs-class-firmware-attributes
> -F:	drivers/platform/x86/dell/dell-wmi-sysman/
> +F:	drivers/platform/dell/dell-wmi-sysman/
>  =20
>   DELTA AHE-50DC FAN CONTROL MODULE DRIVER
>   M:	Zev Weiss <zev@bewilderbeest.net>
> diff --git a/drivers/platform/Kconfig b/drivers/platform/Kconfig
> index 312788f249c9..92a395bbd9ab 100644
> --- a/drivers/platform/Kconfig
> +++ b/drivers/platform/Kconfig
> @@ -15,6 +15,8 @@ source "drivers/platform/olpc/Kconfig"
>  =20
>   source "drivers/platform/surface/Kconfig"
>  =20
> +source "drivers/platform/dell/Kconfig"
> +
>   source "drivers/platform/x86/Kconfig"
>  =20
>   source "drivers/platform/arm64/Kconfig"
> diff --git a/drivers/platform/Makefile b/drivers/platform/Makefile
> index fa322e7f8716..385c33c94f24 100644
> --- a/drivers/platform/Makefile
> +++ b/drivers/platform/Makefile
> @@ -12,6 +12,7 @@ obj-$(CONFIG_GOLDFISH)		+=3D goldfish/
>   obj-$(CONFIG_CHROME_PLATFORMS)	+=3D chrome/
>   obj-$(CONFIG_CZNIC_PLATFORMS)	+=3D cznic/
>   obj-$(CONFIG_SURFACE_PLATFORMS)	+=3D surface/
> +obj-$(CONFIG_DELL_PLATFORMS)	+=3D dell/
>   obj-$(CONFIG_ARM64_PLATFORM_DEVICES)	+=3D arm64/
>   obj-$(CONFIG_BCM2835_VCHIQ)	+=3D raspberrypi/
>   obj-$(CONFIG_ACPI_WMI)		+=3D wmi/
> diff --git a/drivers/platform/x86/dell/Kconfig b/drivers/platform/dell/K=
config
> similarity index 96%
> rename from drivers/platform/x86/dell/Kconfig
> rename to drivers/platform/dell/Kconfig
> index 4c28d4c008fc..7030f817b6af 100644
> --- a/drivers/platform/x86/dell/Kconfig
> +++ b/drivers/platform/dell/Kconfig
> @@ -1,18 +1,20 @@
>   # SPDX-License-Identifier: GPL-2.0-only
>   #
> -# Dell X86 Platform Specific Drivers
> +# Dell Platform Specific Drivers
>   #
>  =20
> -menuconfig X86_PLATFORM_DRIVERS_DELL
> -	bool "Dell X86 Platform Specific Device Drivers"
> +menuconfig DELL_PLATFORMS
> +	bool "Dell Platform Specific Device Drivers"
> +	depends on X86 || ARM64 || COMPILE_TEST
> +	default X86_PLATFORM_DRIVERS_DELL
>   	help
>   	  Say Y here to get to see options for device drivers for various
> -	  Dell x86 platforms, including vendor-specific laptop extension drive=
rs.
> +	  Dell platforms, including vendor-specific laptop extension drivers.
>   	  This option alone does not add any kernel code.
>  =20
>   	  If you say N, all options in this submenu will be skipped and disab=
led.
>  =20
> -if X86_PLATFORM_DRIVERS_DELL
> +if DELL_PLATFORMS
>  =20
>   config ALIENWARE_WMI
>   	tristate "Alienware Special feature control"
> @@ -282,4 +284,8 @@ config DELL_DW5826E_RESET
>   	depends on ACPI
>   	help
>   	  This adds support for the Dell DW5826e PLDR reset via ACPI
> -endif # X86_PLATFORM_DRIVERS_DELL
> +endif # DELL_PLATFORMS
> +
> +config X86_PLATFORM_DRIVERS_DELL
> +	bool
> +	transitional
> diff --git a/drivers/platform/x86/dell/Makefile b/drivers/platform/dell/=
Makefile
> similarity index 93%
> rename from drivers/platform/x86/dell/Makefile
> rename to drivers/platform/dell/Makefile
> index 470874c6e6e6..115511258924 100644
> --- a/drivers/platform/x86/dell/Makefile
> +++ b/drivers/platform/dell/Makefile
> @@ -1,7 +1,7 @@
>   # SPDX-License-Identifier: GPL-2.0
>   #
> -# Makefile for linux/drivers/platform/x86/dell
> -# Dell x86 Platform-Specific Drivers
> +# Makefile for linux/drivers/platform/dell
> +# Dell Platform-Specific Drivers
>   #
>  =20
>   obj-$(CONFIG_ALIENWARE_WMI)			+=3D alienware-wmi.o
> diff --git a/drivers/platform/x86/dell/alienware-wmi-base.c b/drivers/pl=
atform/dell/alienware-wmi-base.c
> similarity index 100%
> rename from drivers/platform/x86/dell/alienware-wmi-base.c
> rename to drivers/platform/dell/alienware-wmi-base.c
> diff --git a/drivers/platform/x86/dell/alienware-wmi-legacy.c b/drivers/=
platform/dell/alienware-wmi-legacy.c
> similarity index 100%
> rename from drivers/platform/x86/dell/alienware-wmi-legacy.c
> rename to drivers/platform/dell/alienware-wmi-legacy.c
> diff --git a/drivers/platform/x86/dell/alienware-wmi-wmax.c b/drivers/pl=
atform/dell/alienware-wmi-wmax.c
> similarity index 100%
> rename from drivers/platform/x86/dell/alienware-wmi-wmax.c
> rename to drivers/platform/dell/alienware-wmi-wmax.c
> diff --git a/drivers/platform/x86/dell/alienware-wmi.h b/drivers/platfor=
m/dell/alienware-wmi.h
> similarity index 100%
> rename from drivers/platform/x86/dell/alienware-wmi.h
> rename to drivers/platform/dell/alienware-wmi.h
> diff --git a/drivers/platform/x86/dell/dcdbas.c b/drivers/platform/dell/=
dcdbas.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dcdbas.c
> rename to drivers/platform/dell/dcdbas.c
> diff --git a/drivers/platform/x86/dell/dcdbas.h b/drivers/platform/dell/=
dcdbas.h
> similarity index 100%
> rename from drivers/platform/x86/dell/dcdbas.h
> rename to drivers/platform/dell/dcdbas.h
> diff --git a/drivers/platform/x86/dell/dell-dw5826e-reset.c b/drivers/pl=
atform/dell/dell-dw5826e-reset.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-dw5826e-reset.c
> rename to drivers/platform/dell/dell-dw5826e-reset.c
> diff --git a/drivers/platform/x86/dell/dell-laptop.c b/drivers/platform/=
dell/dell-laptop.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-laptop.c
> rename to drivers/platform/dell/dell-laptop.c
> diff --git a/drivers/platform/x86/dell/dell-lis3lv02d.c b/drivers/platfo=
rm/dell/dell-lis3lv02d.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-lis3lv02d.c
> rename to drivers/platform/dell/dell-lis3lv02d.c
> diff --git a/drivers/platform/x86/dell/dell-pc.c b/drivers/platform/dell=
/dell-pc.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-pc.c
> rename to drivers/platform/dell/dell-pc.c
> diff --git a/drivers/platform/x86/dell/dell-rbtn.c b/drivers/platform/de=
ll/dell-rbtn.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-rbtn.c
> rename to drivers/platform/dell/dell-rbtn.c
> diff --git a/drivers/platform/x86/dell/dell-rbtn.h b/drivers/platform/de=
ll/dell-rbtn.h
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-rbtn.h
> rename to drivers/platform/dell/dell-rbtn.h
> diff --git a/drivers/platform/x86/dell/dell-smbios-base.c b/drivers/plat=
form/dell/dell-smbios-base.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-smbios-base.c
> rename to drivers/platform/dell/dell-smbios-base.c
> diff --git a/drivers/platform/x86/dell/dell-smbios-smm.c b/drivers/platf=
orm/dell/dell-smbios-smm.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-smbios-smm.c
> rename to drivers/platform/dell/dell-smbios-smm.c
> diff --git a/drivers/platform/x86/dell/dell-smbios-wmi.c b/drivers/platf=
orm/dell/dell-smbios-wmi.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-smbios-wmi.c
> rename to drivers/platform/dell/dell-smbios-wmi.c
> diff --git a/drivers/platform/x86/dell/dell-smbios.h b/drivers/platform/=
dell/dell-smbios.h
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-smbios.h
> rename to drivers/platform/dell/dell-smbios.h
> diff --git a/drivers/platform/x86/dell/dell-smo8800-ids.h b/drivers/plat=
form/dell/dell-smo8800-ids.h
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-smo8800-ids.h
> rename to drivers/platform/dell/dell-smo8800-ids.h
> diff --git a/drivers/platform/x86/dell/dell-smo8800.c b/drivers/platform=
/dell/dell-smo8800.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-smo8800.c
> rename to drivers/platform/dell/dell-smo8800.c
> diff --git a/drivers/platform/x86/dell/dell-uart-backlight.c b/drivers/p=
latform/dell/dell-uart-backlight.c
> similarity index 99%
> rename from drivers/platform/x86/dell/dell-uart-backlight.c
> rename to drivers/platform/dell/dell-uart-backlight.c
> index bbb270ae3697..da43e25200cd 100644
> --- a/drivers/platform/x86/dell/dell-uart-backlight.c
> +++ b/drivers/platform/dell/dell-uart-backlight.c
> @@ -21,7 +21,7 @@
>   #include <linux/types.h>
>   #include <linux/wait.h>
>   #include <acpi/video.h>
> -#include "../serdev_helpers.h"
> +#include "../x86/serdev_helpers.h"
>  =20
>   /* The backlight controller must respond within 1 second */
>   #define DELL_BL_TIMEOUT		msecs_to_jiffies(1000)
> diff --git a/drivers/platform/x86/dell/dell-wmi-aio.c b/drivers/platform=
/dell/dell-wmi-aio.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-aio.c
> rename to drivers/platform/dell/dell-wmi-aio.c
> diff --git a/drivers/platform/x86/dell/dell-wmi-base.c b/drivers/platfor=
m/dell/dell-wmi-base.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-base.c
> rename to drivers/platform/dell/dell-wmi-base.c
> diff --git a/drivers/platform/x86/dell/dell-wmi-ddv.c b/drivers/platform=
/dell/dell-wmi-ddv.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-ddv.c
> rename to drivers/platform/dell/dell-wmi-ddv.c
> diff --git a/drivers/platform/x86/dell/dell-wmi-descriptor.c b/drivers/p=
latform/dell/dell-wmi-descriptor.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-descriptor.c
> rename to drivers/platform/dell/dell-wmi-descriptor.c
> diff --git a/drivers/platform/x86/dell/dell-wmi-descriptor.h b/drivers/p=
latform/dell/dell-wmi-descriptor.h
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-descriptor.h
> rename to drivers/platform/dell/dell-wmi-descriptor.h
> diff --git a/drivers/platform/x86/dell/dell-wmi-led.c b/drivers/platform=
/dell/dell-wmi-led.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-led.c
> rename to drivers/platform/dell/dell-wmi-led.c
> diff --git a/drivers/platform/x86/dell/dell-wmi-privacy.c b/drivers/plat=
form/dell/dell-wmi-privacy.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-privacy.c
> rename to drivers/platform/dell/dell-wmi-privacy.c
> diff --git a/drivers/platform/x86/dell/dell-wmi-privacy.h b/drivers/plat=
form/dell/dell-wmi-privacy.h
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-privacy.h
> rename to drivers/platform/dell/dell-wmi-privacy.h
> diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/Makefile b/driver=
s/platform/dell/dell-wmi-sysman/Makefile
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-sysman/Makefile
> rename to drivers/platform/dell/dell-wmi-sysman/Makefile
> diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/biosattr-interfac=
e.c b/drivers/platform/dell/dell-wmi-sysman/biosattr-interface.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-sysman/biosattr-interface=
.c
> rename to drivers/platform/dell/dell-wmi-sysman/biosattr-interface.c
> diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/dell-wmi-sysman.h=
 b/drivers/platform/dell/dell-wmi-sysman/dell-wmi-sysman.h
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-sysman/dell-wmi-sysman.h
> rename to drivers/platform/dell/dell-wmi-sysman/dell-wmi-sysman.h
> diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/enum-attributes.c=
 b/drivers/platform/dell/dell-wmi-sysman/enum-attributes.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-sysman/enum-attributes.c
> rename to drivers/platform/dell/dell-wmi-sysman/enum-attributes.c
> diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/int-attributes.c =
b/drivers/platform/dell/dell-wmi-sysman/int-attributes.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-sysman/int-attributes.c
> rename to drivers/platform/dell/dell-wmi-sysman/int-attributes.c
> diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/passobj-attribute=
s.c b/drivers/platform/dell/dell-wmi-sysman/passobj-attributes.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-sysman/passobj-attributes=
.c
> rename to drivers/platform/dell/dell-wmi-sysman/passobj-attributes.c
> diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/passwordattr-inte=
rface.c b/drivers/platform/dell/dell-wmi-sysman/passwordattr-interface.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-sysman/passwordattr-inter=
face.c
> rename to drivers/platform/dell/dell-wmi-sysman/passwordattr-interface.c
> diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/string-attributes=
.c b/drivers/platform/dell/dell-wmi-sysman/string-attributes.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-sysman/string-attributes.=
c
> rename to drivers/platform/dell/dell-wmi-sysman/string-attributes.c
> diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/sysman.c b/driver=
s/platform/dell/dell-wmi-sysman/sysman.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell-wmi-sysman/sysman.c
> rename to drivers/platform/dell/dell-wmi-sysman/sysman.c
> diff --git a/drivers/platform/x86/dell/dell_rbu.c b/drivers/platform/del=
l/dell_rbu.c
> similarity index 100%
> rename from drivers/platform/x86/dell/dell_rbu.c
> rename to drivers/platform/dell/dell_rbu.c
> diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
> index 9ce384e0475e..42ffe63d0a39 100644
> --- a/drivers/platform/x86/Kconfig
> +++ b/drivers/platform/x86/Kconfig
> @@ -392,8 +392,6 @@ config EEEPC_WMI
>   	  If you have an ACPI-WMI compatible Eee PC laptop (>=3D 1000), say Y=
 or M
>   	  here.
>  =20
> -source "drivers/platform/x86/dell/Kconfig"
> -
>   config AMILO_RFKILL
>   	tristate "Fujitsu-Siemens Amilo rfkill support"
>   	depends on RFKILL
> diff --git a/drivers/platform/x86/Makefile b/drivers/platform/x86/Makefi=
le
> index 229057234d00..3bb983a641ca 100644
> --- a/drivers/platform/x86/Makefile
> +++ b/drivers/platform/x86/Makefile
> @@ -44,9 +44,6 @@ obj-$(CONFIG_AYANEO_EC)		+=3D ayaneo-ec.o
>   # Cisco/Meraki
>   obj-$(CONFIG_MERAKI_MX100)	+=3D meraki-mx100.o
>  =20
> -# Dell
> -obj-$(CONFIG_X86_PLATFORM_DRIVERS_DELL)		+=3D dell/
> -
>   # Fujitsu
>   obj-$(CONFIG_AMILO_RFKILL)	+=3D amilo-rfkill.o
>   obj-$(CONFIG_FUJITSU_LAPTOP)	+=3D fujitsu-laptop.o
> diff --git a/tools/arch/x86/dell-uart-backlight-emulator/README b/tools/=
arch/x86/dell-uart-backlight-emulator/README
> index c0d8e52046ee..d38d91abcf8c 100644
> --- a/tools/arch/x86/dell-uart-backlight-emulator/README
> +++ b/tools/arch/x86/dell-uart-backlight-emulator/README
> @@ -13,8 +13,8 @@ With the DELL0501 indicating that we are dealing with =
an UART with
>   the backlight controller board attached.
>  =20
>   This small emulator allows testing
> -the drivers/platform/x86/dell/dell-uart-backlight.c driver without acce=
ss
> -to an actual Dell All In One.
> +the drivers/platform/dell/dell-uart-backlight.c driver without access t=
o
> +an actual Dell All In One.
>  =20
>   This requires:
>   1. A (desktop) PC with a 16550 UART on the motherboard and a standard =
DB9

