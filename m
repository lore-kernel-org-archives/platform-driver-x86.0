Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392518;
	b=BYlA8uQm1hgZJ6pwM9vLmss3XZKwqJlKlIs34DsE3gKPE/PV1qt9sv2Qhi3uGGDVld05
	 wUWNVRXcbe2jDS//W99O20aBd4XfaUFjwXeeQfl0qQmuIUVOF53M/mAAuLuCxvmEbKU70
	 tGcBJmoYXv/8EkwaitOEEIm8YJuFs/on5DT4MZUU71aE+m1M2mB6VXqLpq1p/+HTaEB0/
	 HwIb49NG9lGxoPe9eRYug5aSG5mNtUNvFzfN9m8vkX4hH0ywNu87pRtAOgd08mBVCmsGU
	 XxkridpyJ+uC1bjcdMMbUn+puCxOtQ7QTn3+v5txRY9acqt8EpEelOv72q+D7jbUXTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392518;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=wHQr9M4xggi0A6gm3WGWv/gXuHdpSxuULZTzjcZZaZw=;
	b=3n9pwyIMESS8rH0o0FIomqATdpluNObEkjqWdlR6IqVtGGZD7pfa/2LXSv53eLYZM899
	 hIKIP9h/I1vDenIy/UI24B23LsV7VxgAA1HOiHiHDuxj2AEHE4c94+olJtxciWVF1YRPR
	 rJC/O7OFLGj2gqaMZmnTZo3PlITGDO5P3X3P/n7PB3fL+Jl/W0m/zcXkKEbEF47TccAcV
	 JG/SMGWfTuOtiDXXzeN0tu/xZuf/KdxLky8vUzuUSjx4JK0+YoXar6muoS/VNMA80yKHL
	 JCTqSgyMGm+7YbiQWjxZ4kGifDo3+LRRknkAL2tzMJus/y71nEnBWTS5CnM8ztPCVxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=kxU2O8cb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08769606A322;
	Fri,  4 Dec 2026 13:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08769606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=kxU2O8cb
ARC-Seal: i=1; a=rsa-sha256; t=1796392505; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=QBeBDMI3qyhm9isdmfJFXo5/ckZxUV2S3tcOOaDcjKZU8E9AfpA3q91MF1AvEq0teG7zvj9OcXJnHDSbVLsTnPycYt8ofmJLAINTv1+1EogMJSk3/g/XzX6w7z0ugUtaeE4JR2CtwV3uT6B6bh99hGwDfDMCM/Esi6zS82m37ow=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796392505; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=wHQr9M4xggi0A6gm3WGWv/gXuHdpSxuULZTzjcZZaZw=; 
	b=Csi265GgHtnteMQE3/DqLmYEj1NSnGGsaPL4Ckm7GtsfQN366Qi7IJTzGbpbJJ15bt34Clr1zCnscqsRZlJHG0ZZCsXWR5P4GHCP5Zn7jW2umxlj8rwtAzYjN889y83ZpCFde37XDKJb0AWd+3Q5VMLpHkCzBlWgaixEEvZdngk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=kxU2O8cbofWSgChDu0oMTv281iywJcg/DftaXZk97gIw3eES+xg+t4zbWIB4MWdx1frw1s6zU2gmMAQXwx1jCiyopW/CTtkBzJsSXPr+1W5JQcSYs1jlQ+XmXA7jXHgE2qW6Z3JRBRFtEgpmp//3Cu85J6dgusM90jPYwv85GA08OZPa+B0Xnt7cVXDBTWaEItBjt67lZyXvUyksYa+oDGLAywV6THHpvosBbyWnHF9lEH+Ol/avoSY103FS8DOVacaecy1V4E+W9RebWIeehlFRbs6/VfpQT2gD6jDBJ6kGbbE0+LgDnRMbkZ5Nx9QBX6xNpi7C0WqQyHYgfC1E2Q==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=wHQr9M4xggi0A6gm3WGWv/gXuHdpSxuULZTzjcZZaZw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17963925028479.058238345505856;
	Fri, 4 Dec 2026 05:55:02 -0800 (PST)
Message-ID: <cc37ea7d89b68c796f00f3520d5101fc2604af86.camel@rong.moe>
Subject: Re: [PATCH 07/13] platform/x86: lenovo: tlmi: Retrieve auth
 information
From: Rong Zhang <i@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: derekjohn.clark@gmail.com, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, 	platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204022032.3074618-8-mpearson-lenovo@squebb.ca>
References: <mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-8-mpearson-lenovo@squebb.ca>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:48:12 +0800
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

Hi Mark,

On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
> Add authdata module for reading in the authorisation account
> details from the BIOS.
>=20
> Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> ---
>  drivers/platform/x86/lenovo/Makefile        |   2 +-
>  drivers/platform/x86/lenovo/think-lmi.h     |  13 ++
>  drivers/platform/x86/lenovo/tlmi-authdata.c | 135 ++++++++++++++++++++
>  drivers/platform/x86/lenovo/tlmi-config.c   |  10 +-
>  4 files changed, 156 insertions(+), 4 deletions(-)
>  create mode 100644 drivers/platform/x86/lenovo/tlmi-authdata.c
>=20
> diff --git a/drivers/platform/x86/lenovo/Makefile b/drivers/platform/x86/=
lenovo/Makefile
> index d22b56553297..f1600b562273 100644
> --- a/drivers/platform/x86/lenovo/Makefile
> +++ b/drivers/platform/x86/lenovo/Makefile
> @@ -5,7 +5,7 @@
>  #
>  obj-$(CONFIG_IDEAPAD_LAPTOP)=09+=3D ideapad-laptop.o
>  obj-$(CONFIG_THINKPAD_LMI)=09+=3D think-lmi.o
> -obj-$(CONFIG_THINKPAD_LMI)=09+=3D tlmi-config.o tlmi-attr.o
> +obj-$(CONFIG_THINKPAD_LMI)=09+=3D tlmi-config.o tlmi-attr.o tlmi-authdat=
a.o
>  obj-$(CONFIG_THINKPAD_ACPI)=09+=3D thinkpad_acpi.o
> =20
>  lenovo-target-$(CONFIG_LENOVO_WMI_HOTKEY_UTILITIES)=09+=3D wmi-hotkey-ut=
ilities.o
> diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x=
86/lenovo/think-lmi.h
> index 07a235b3a886..75b21dcc2f42 100644
> --- a/drivers/platform/x86/lenovo/think-lmi.h
> +++ b/drivers/platform/x86/lenovo/think-lmi.h
> @@ -13,6 +13,7 @@
>  #define TLMI_INDEX_MAX        32
> =20
>  #define TLMI_ATTRIBUTE_GUID "4B79FBA6-FFD4-41B6-8EA8-E81CDA0F5FC3"
> +#define TLMI_AUTHENTICATION_DATA_GUID "1178acfd-78a1-46d8-a8eb-5f7cb74a3=
b4e"
> =20
>  /* Possible error values */
>  struct tlmi_err_codes {
> @@ -75,9 +76,20 @@ struct tlmi_pwdcfg_ext {
>  =09uint32_t nvme_master_password;
>  };
> =20
> +/* fields specific to tlmi-authdata driver */
> +struct tlmi_pwdcfg_authdata {
> +=09bool strong_password;
> +=09bool deploy_mode;
> +=09bool sys_mgr_pwd_ctrl;
> +=09bool power_on_pwd_ctrl;
> +=09bool storage_pwd_ctrl;
> +=09bool sys_mgr_setup_ctrl;
> +};
> +
>  struct tlmi_pwdcfg {
>  =09struct tlmi_pwdcfg_core core;
>  =09struct tlmi_pwdcfg_ext ext;
> +=09struct tlmi_pwdcfg_authdata authdata;
>  };
> =20
>  /* password setting details */
> @@ -149,5 +161,6 @@ struct think_lmi {
>  struct component_match;
>  void tlmi_attr_match_add(struct device *master, struct component_match *=
*matchptr);
>  void tlmi_attr_release_setting(struct tlmi_attr_setting *setting);
> +void tlmi_authdata_match_add(struct device *master, struct component_mat=
ch **matchptr);
> =20
>  #endif /* !_THINK_LMI_H_ */
> diff --git a/drivers/platform/x86/lenovo/tlmi-authdata.c b/drivers/platfo=
rm/x86/lenovo/tlmi-authdata.c
> new file mode 100644
> index 000000000000..668d07029139
> --- /dev/null
> +++ b/drivers/platform/x86/lenovo/tlmi-authdata.c
> @@ -0,0 +1,135 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Lenovo ThinkLMI authentication data WMI interface driver.
> + *
> + * Read in the WMI authentication settings and their properties.
> + *
> + * This driver supports the "Common WMI" approach implemented on
> + * Thinkpad, ThinkStation & ThinkCenter from 2027 onwards.
> + */
> +
> +#include <linux/cleanup.h>
> +#include <linux/component.h>
> +#include <linux/device.h>
> +#include <linux/module.h>
> +#include <linux/types.h>
> +#include <linux/wmi.h>
> +#include "think-lmi.h"
> +
> +#define AUTHDATA_ENTRIES 15 /*number of entries returned from BIOS */
> +
> +static int tlmi_authdata_sanitize(const union acpi_object *obj)
> +{
> +=09int i;
> +
> +=09/*Scan through query result and check it's sane*/
> +=09if (obj->type !=3D ACPI_TYPE_PACKAGE)
> +=09=09return -EINVAL;
> +
> +=09if (obj->package.count < AUTHDATA_ENTRIES)
> +=09=09return -EIO;
> +
> +=09for (i =3D 0; i < AUTHDATA_ENTRIES; i++) {
> +=09=09/* Every entry is an integer which makes this easy */
> +=09=09if (obj->package.elements[i].type !=3D ACPI_TYPE_INTEGER)
> +=09=09=09return -EIO;
> +=09}
> +=09return 0;
> +}
> +
> +/* Get password settings from BIOS */
> +static int tlmi_authdata_get(struct wmi_device *wdev, struct think_lmi *=
td)
> +{
> +=09const union acpi_object *obj __free(kfree) =3D NULL;
> +=09int ret;
> +
> +=09obj =3D wmidev_block_query(wdev, 0);
> +=09if (!obj)
> +=09=09return -EIO;

Use modern WMI APIs and move __free() declaration to wherever the
resource is allocated.

> +
> +=09ret =3D tlmi_authdata_sanitize(obj);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09td->pwdcfg.core.password_state =3D obj->package.elements[0].integer.v=
alue;
> +=09td->pwdcfg.core.min_length =3D obj->package.elements[1].integer.value=
;
> +=09td->pwdcfg.core.max_length =3D obj->package.elements[2].integer.value=
;
> +=09td->pwdcfg.authdata.strong_password =3D obj->package.elements[3].inte=
ger.value;
> +=09td->pwdcfg.core.supported_encodings =3D obj->package.elements[4].inte=
ger.value;
> +=09td->pwdcfg.core.supported_keyboard =3D obj->package.elements[5].integ=
er.value;
> +=09td->pwdcfg.ext.hdd_user_password =3D obj->package.elements[6].integer=
.value;
> +=09td->pwdcfg.ext.hdd_master_password =3D obj->package.elements[7].integ=
er.value;
> +=09td->pwdcfg.ext.nvme_user_password =3D obj->package.elements[8].intege=
r.value;
> +=09td->pwdcfg.ext.nvme_master_password =3D obj->package.elements[9].inte=
ger.value;
> +=09td->pwdcfg.authdata.deploy_mode =3D obj->package.elements[10].integer=
.value;
> +=09td->pwdcfg.authdata.sys_mgr_pwd_ctrl =3D obj->package.elements[11].in=
teger.value;
> +=09td->pwdcfg.authdata.power_on_pwd_ctrl =3D obj->package.elements[12].i=
nteger.value;
> +=09td->pwdcfg.authdata.storage_pwd_ctrl =3D obj->package.elements[13].in=
teger.value;
> +=09td->pwdcfg.authdata.sys_mgr_setup_ctrl =3D obj->package.elements[14].=
integer.value;
> +
> +=09if (WARN_ON(td->pwdcfg.core.max_length >=3D TLMI_PWD_BUFSIZE))
> +=09=09td->pwdcfg.core.max_length =3D TLMI_PWD_BUFSIZE - 1;
> +=09if (WARN_ON(td->pwdcfg.core.min_length > td->pwdcfg.core.max_length))
> +=09=09td->pwdcfg.core.min_length =3D td->pwdcfg.core.max_length;

Why would you need to WARN_ON() firmware stuff? Usually it's meant for
kernel stuff.

> +
> +=09return 0;
> +}
> +
> +static int tlmi_authdata_component_bind(struct device *authdata_dev, str=
uct device *config_dev,
> +=09=09=09=09=09void *d)
> +{
> +=09struct wmi_device *wdev =3D dev_get_drvdata(authdata_dev);
> +=09struct think_lmi *td =3D d;
> +
> +=09return tlmi_authdata_get(wdev, td);
> +}
> +
> +static const struct component_ops tlmi_authdata_component_ops =3D {
> +=09.bind =3D tlmi_authdata_component_bind,
> +};
> +
> +static int tlmi_authdata_probe(struct wmi_device *wdev, const void *cont=
ext)
> +{
> +=09dev_set_drvdata(&wdev->dev, wdev);
> +
> +=09return component_add(&wdev->dev, &tlmi_authdata_component_ops);
> +}
> +
> +static void tlmi_authdata_remove(struct wmi_device *wdev)
> +{
> +=09component_del(&wdev->dev, &tlmi_authdata_component_ops);
> +}
> +
> +static const struct wmi_device_id tlmi_authdata_id_table[] =3D {
> +=09{ TLMI_AUTHENTICATION_DATA_GUID, NULL },
> +=09{}
> +};
> +
> +static struct wmi_driver tlmi_authdata_driver =3D {
> +=09.driver =3D {
> +=09=09.name =3D "tlmi-authdata",
> +=09=09.probe_type =3D PROBE_PREFER_ASYNCHRONOUS,
> +=09},
> +=09.id_table =3D tlmi_authdata_id_table,
> +=09.probe =3D tlmi_authdata_probe,
> +=09.remove =3D tlmi_authdata_remove,
> +=09.no_singleton =3D true,
> +};
> +
> +static int tlmi_authdata_match(struct device *dev, void *type)
> +{
> +=09return (dev->driver =3D=3D &tlmi_authdata_driver.driver);
> +}
> +
> +void tlmi_authdata_match_add(struct device *master, struct component_mat=
ch **matchptr)
> +{
> +=09component_match_add(master, matchptr, tlmi_authdata_match, NULL);
> +}
> +EXPORT_SYMBOL_NS_GPL(tlmi_authdata_match_add, "TLMI-AUTHDATA");
> +
> +module_wmi_driver(tlmi_authdata_driver);
> +
> +MODULE_DEVICE_TABLE(wmi, tlmi_authdata_id_table);
> +MODULE_AUTHOR("Mark Pearson <mpearson-lenovo@squebb.ca>");
> +MODULE_DESCRIPTION("ThinkLMI Authentication Data WMI Driver");
> +MODULE_LICENSE("GPL");
> diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/platform=
/x86/lenovo/tlmi-config.c
> index ef5efae2e395..ddbf0307f810 100644
> --- a/drivers/platform/x86/lenovo/tlmi-config.c
> +++ b/drivers/platform/x86/lenovo/tlmi-config.c
> @@ -415,14 +415,16 @@ static const struct component_master_ops aggregate_=
ops =3D {
>  static int tlmi_config_probe(struct wmi_device *wdev, const void *contex=
t)
>  {
>  =09struct component_match *match =3D NULL;
> -=09guid_t tlmi_attr_guid;
> +=09guid_t tlmi_attr_guid, tlmi_authdata_guid;
>  =09struct think_lmi *td;
>  =09int ret;
> =20
>  =09guid_parse(TLMI_ATTRIBUTE_GUID, &tlmi_attr_guid);
> +=09guid_parse(TLMI_AUTHENTICATION_DATA_GUID, &tlmi_authdata_guid);

ret =3D
if (ret)

> =20
> -=09/* At minimum need to support BIOS settings */
> -=09if (!wmidev_exists(&tlmi_attr_guid))
> +=09/* At minimum need to support BIOS and authentication settings */
> +=09if (!wmidev_exists(&tlmi_attr_guid) ||
> +=09    !wmidev_exists(&tlmi_authdata_guid))
>  =09=09return -EOPNOTSUPP;
> =20
>  =09td =3D devm_kzalloc(&wdev->dev, sizeof(struct think_lmi), GFP_KERNEL)=
;
> @@ -440,6 +442,7 @@ static int tlmi_config_probe(struct wmi_device *wdev,=
 const void *context)
> =20
>  =09/* Register the other components */
>  =09tlmi_attr_match_add(&wdev->dev, &match);
> +=09tlmi_authdata_match_add(&wdev->dev, &match);

Check errors.

Thanks,
Rong

> =20
>  =09ret =3D component_master_add_with_match(&wdev->dev, &aggregate_ops, m=
atch);
>  =09if (ret)
> @@ -475,6 +478,7 @@ static struct wmi_driver tlmi_config_driver =3D {
>  module_wmi_driver(tlmi_config_driver);
> =20
>  MODULE_IMPORT_NS("TLMI-ATTR");
> +MODULE_IMPORT_NS("TLMI-AUTHDATA");
>  MODULE_DEVICE_TABLE(wmi, tlmi_config_id_table);
>  MODULE_AUTHOR("Mark Pearson <mpearson-lenovo@squebb.ca>");
>  MODULE_DESCRIPTION("TLMI Config WMI Driver");
