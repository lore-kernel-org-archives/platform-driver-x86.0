Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392512;
	b=MAqnPX6g/sUArSZ1EuXcb6y7+r1idr5uX8r7/dJ/WRdLbOqLk+0R8c34w060Ysu8H7Dh
	 Ya2eVk5rDDBtqsw77yJXg5AQ8xQHe8DksGU7M/X4XqA215vyzjiuvpEbsC+FRxJ393ZbL
	 G62Yp2K59XDvhfnZKbnBYgS7JVSFQhrpL8yXxU8ZXNn2hz5QqhkDjeboB/JMpzKDjH4a6
	 Ki3uLXRMLSNdsxRrTs6FaRFb+D3mkLoD8rur9jOm4kqc6Utn0NWW6EjMb7xYUE9PB47ip
	 rAEjqeVpyofdmEE4MlbMLMcwYlRKZM+5R3AGyZUF7UqdZd5kWGpAlXoGyV90jXC1xXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392512;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=NSoMutvMFYILPsJH+X5+MoG2kr8+VgRner+QCeUiAP8=;
	b=WJBgoycfKdohR+qiJT9mcH6Kbo+VkI9Sp7aw/Qdkfo6C3T+VVvyi32Ko+xM2pGDSpKjJ
	 LswKpKQGM8Hdx4tji+NexmrCly9qLoBf2uDVaZ/0cXP3NZe8WXWWVtzjEho38TzZKcg36
	 tW7UuiYuLvP2A83To9H4+EF3K/ZYKzGo7ztd1aYVCb8cqUSlRQWHWB2UUpMjCeC3PxNqQ
	 VBLOTQxwpm8k4Scu4h51rmTsskFLyjYhjWQp98tHRYnQb9GphQsuEAX9L+5j0brTcGIxX
	 SoOHsojmtHJrrSvJgwIKSzsLtazQXW6qk8Hwzzh7fwWVfBuMkjSy9N0RE7q9wSBI6oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=gGhGX12c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD482606A680;
	Fri,  4 Dec 2026 13:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD482606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=gGhGX12c
ARC-Seal: i=1; a=rsa-sha256; t=1796392495; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=RFxJ/+i/he6tsiKs3PFE1bl60mQDuwWvGLVTkDovxB+Dlc2zpTTcjVPjqMwwrEVVtULJ9xmz00kaO8/NAyTplIdVoHf7KFdEBM59zA4LfAEsKd3jlSA51it4FN64z+sr78neJHSXeD7zWhaOiGUqn+se8BV2GD8311rqwd7WrY8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796392495; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=NSoMutvMFYILPsJH+X5+MoG2kr8+VgRner+QCeUiAP8=; 
	b=BvWs2H86cRgWfTAxddzBDRUy6t4ytZA4/l4hBTp6WYA0CwmmDVxkBMI2zGE/2Zpp2MxttnIVRxzkrx7ZpZT6a5y6BfBgySiMJdqpG1a/8aBra47GDe1xA/Ru08Ebfpoz/c+KYVHSqf3ZY2MWBjlAVLLuCdg7AqpKRhXmnXC4++Y=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=gGhGX12cR+z6LYKrTFAVBHk/KQKTwCy/tNWjy2SkNBDn7lg6CunLF2IpP4+CMYYy3R4TPgYF6VmPK4z/GIWo9kVLWGDqI7krb4ic7TdDEYUoxH6iZ4Os3NEzs8Kibo7IjPTbD+cfwhS4IhD8m7Qiy1Js3u+jpICJDJcTwm9PYyQ6tO98eCnYvSMcmCKY+PaEe3tiZ4t/8155GNVdXiGodZmmp1tkHD+0qVCIswNXePpoKjVPjOfRdOhSU0X4heE85uowncFc5S8OIZM97lSodP8kwLWVMDyGsLhwMkeNFi7rXnVwiRrwKW4TzlLYhwHR7guS44D3NX7pqOEkW2XhMQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=NSoMutvMFYILPsJH+X5+MoG2kr8+VgRner+QCeUiAP8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796392493481294.5498292414984;
	Fri, 4 Dec 2026 05:54:53 -0800 (PST)
Message-ID: <88914ac8c8bd4469ab2e1f13205c62d969dc26b8.camel@rong.moe>
Subject: Re: [PATCH 08/13] platform/x86: lenovo: Move TLMI helper functions
 into wmi-helpers
From: Rong Zhang <i@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: derekjohn.clark@gmail.com, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, 	platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204022032.3074618-9-mpearson-lenovo@squebb.ca>
References: <mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-9-mpearson-lenovo@squebb.ca>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:49:44 +0800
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
> The tlmi_populate_string_buffer and tlmi_request are going to be
> needed in the upcoming tlmi-auth module, as well as the current
> tlmi-config module.
>=20
> As we can't have circular dependencies they need to move out of
> tlmi-config.
>=20
> The wmi-helpers module already provides helper functions for the
> Lenovo Legion platforms, and seems a logical place for these to
> move too.
>=20
> Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> ---
>  drivers/platform/x86/lenovo/Kconfig       |  1 +
>  drivers/platform/x86/lenovo/tlmi-config.c | 59 +-------------------
>  drivers/platform/x86/lenovo/wmi-helpers.c | 65 ++++++++++++++++++++++-
>  drivers/platform/x86/lenovo/wmi-helpers.h |  5 ++
>  4 files changed, 72 insertions(+), 58 deletions(-)
>=20
> diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/x86/l=
enovo/Kconfig
> index 16569406c946..c59461cf5f4a 100644
> --- a/drivers/platform/x86/lenovo/Kconfig
> +++ b/drivers/platform/x86/lenovo/Kconfig
> @@ -218,6 +218,7 @@ config THINKPAD_LMI
>  =09depends on ACPI_WMI
>  =09depends on DMI
>  =09select FW_ATTR_CLASS
> +=09select LENOVO_WMI_HELPERS

Ba aware of
https://msgid.link/f8815e94ddc161495ca80b04d7e3388549edafeb.camel@rong.moe
if you'd need to rebase on top of David's series.

>  =09help
>  =09  This driver allows changing BIOS settings on Lenovo machines whose
>  =09  BIOS support the WMI interface.
> diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/platform=
/x86/lenovo/tlmi-config.c
> index ddbf0307f810..bb9c5f720c24 100644
> --- a/drivers/platform/x86/lenovo/tlmi-config.c
> +++ b/drivers/platform/x86/lenovo/tlmi-config.c
> @@ -22,6 +22,7 @@
>  #include <linux/types.h>
>  #include <linux/wmi.h>
>  #include "think-lmi.h"
> +#include "wmi-helpers.h"
> =20
>  #define TLMI_CONFIG_GUID "816E5C9E-3E99-4385-AA5A-7353E14B781B"
> =20
> @@ -33,63 +34,6 @@ static DEFINE_MUTEX(tlmi_config_lock);
> =20
>  /* ---- Helper functions---- */
> =20
> -static ssize_t tlmi_populate_string_buffer(char *buffer, size_t buffer_l=
en, const char *str)
> -{
> -=09struct wmi_string *wmistr =3D (struct wmi_string *)buffer;
> -=09u16 len;
> -=09int ret;
> -
> -=09if (!str || !buffer)
> -=09=09return -EINVAL;
> -
> -=09ret =3D wmi_string_from_utf8s((struct wmi_string *)buffer, buffer_len=
, str, strlen(str));
> -=09if (ret < 0)
> -=09=09return ret;
> -
> -=09len =3D le16_to_cpu(wmistr->length);
> -=09wmistr->length =3D cpu_to_le16(len - 2); /* Remove the extra null add=
ed */
> -=09return len; /* minus extra null and + the length field */
> -}
> -
> -/* Send request to BIOS and scan return buffer for error codes */
> -static int tlmi_request(struct wmi_device *wdev, u8 instance, u32 method=
_id,
> -=09=09=09struct wmi_buffer *wmibuf)
> -{
> -=09struct wmi_buffer wmibuf_return =3D {0, NULL};
> -=09char errstr[32];
> -=09int ret;
> -
> -=09ret =3D wmidev_invoke_method(wdev, instance, method_id, wmibuf, &wmib=
uf_return,
> -=09=09=09=09   sizeof(struct wmi_string));
> -=09if (!ret && wmibuf_return.data) {
> -=09=09/* extract error string */
> -=09=09if (wmibuf_return.length < 2 || wmibuf_return.length > sizeof(errs=
tr) * 2)
> -=09=09=09ret =3D -EINVAL;
> -=09=09else
> -=09=09=09ret =3D wmi_string_to_utf8s((struct wmi_string *)wmibuf_return.=
data, errstr,
> -=09=09=09=09=09=09  sizeof(errstr));
> -=09=09kfree(wmibuf_return.data);
> -=09=09if (ret < 0)
> -=09=09=09return ret;
> -
> -=09=09if (!strcmp("Success", errstr))
> -=09=09=09return 0;
> -=09=09else if (!strcmp("Not Supported", errstr))
> -=09=09=09return -EOPNOTSUPP;
> -=09=09else if (!strcmp("Invalid Parameter", errstr))
> -=09=09=09return -EINVAL;
> -=09=09else if (!strcmp("Access Denied", errstr))
> -=09=09=09return -EACCES;
> -=09=09else if (!strcmp("System Busy", errstr))
> -=09=09=09return -EBUSY;
> -=09=09else if (!strcmp("System Locked", errstr))
> -=09=09=09return -EACCES;
> -=09=09dev_warn(&wdev->dev, "Unknown error condition %s\n", errstr);
> -=09=09return -EIO;
> -=09}
> -=09return ret;
> -}
> -

What? Wasn't these just introduced before? Could you add them to the
right place from the beginning?

>  static ssize_t common_type_show(char *possible_values, char *buf)
>  {
>  =09if (possible_values) {
> @@ -477,6 +421,7 @@ static struct wmi_driver tlmi_config_driver =3D {
> =20
>  module_wmi_driver(tlmi_config_driver);
> =20
> +MODULE_IMPORT_NS("LENOVO_WMI_HELPERS");
>  MODULE_IMPORT_NS("TLMI-ATTR");
>  MODULE_IMPORT_NS("TLMI-AUTHDATA");
>  MODULE_DEVICE_TABLE(wmi, tlmi_config_id_table);
> diff --git a/drivers/platform/x86/lenovo/wmi-helpers.c b/drivers/platform=
/x86/lenovo/wmi-helpers.c
> index 687caa226263..e735771bb8d7 100644
> --- a/drivers/platform/x86/lenovo/wmi-helpers.c
> +++ b/drivers/platform/x86/lenovo/wmi-helpers.c
> @@ -1,6 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0-or-later
>  /*
> - * Lenovo Legion WMI helpers driver.
> + * Lenovo Legion and TLMI WMI helpers driver.
>   *
>   * The Lenovo Legion WMI interface is broken up into multiple GUID inter=
faces
>   * that require cross-references between GUID's for some functionality. =
The
> @@ -13,6 +13,10 @@
>   * drivers uses a common procedure to get data from the WMI interface,
>   * enumerated here.
>   *
> + * TLMI interface uses multiple GUID interfaces for BIOS settings and
> + * authentication settings. A common procedure is used to get data from =
the
> + * WMI interface and check for return error strings.
> + *
>   * Copyright (C) 2025 Derek J. Clark <derekjohn.clark@gmail.com>
>   */
> =20
> @@ -33,6 +37,65 @@
>  /* Thermal mode notifier chain. */
>  static BLOCKING_NOTIFIER_HEAD(tm_chain_head);
> =20
> +ssize_t tlmi_populate_string_buffer(char *buffer, size_t buffer_len, con=
st char *str)

Why not void *buffer?

> +{
> +=09struct wmi_string *wmistr =3D (struct wmi_string *)buffer;
> +=09u16 len;
> +=09int ret;
> +
> +=09if (!str || !buffer)
> +=09=09return -EINVAL;
> +
> +=09ret =3D wmi_string_from_utf8s((struct wmi_string *)buffer, buffer_len=
, str, strlen(str));
> +=09if (ret < 0)
> +=09=09return ret;
> +
> +=09len =3D le16_to_cpu(wmistr->length);
> +=09wmistr->length =3D cpu_to_le16(len - 2); /* Remove the extra null add=
ed */
> +=09return len; /* minus extra null and + the length field */
> +}
> +EXPORT_SYMBOL_NS_GPL(tlmi_populate_string_buffer, "LENOVO_WMI_HELPERS");

I believe this helper can be named lwmi_* as it's not coupled with
thinklmi...

> +
> +/* Send request to BIOS and scan return buffer for error codes */
> +int tlmi_request(struct wmi_device *wdev, u8 instance, u32 method_id,
> +=09=09 struct wmi_buffer *wmibuf)

...while this is coupled with thinklmi, so this can be named tlmi_*.

Thanks,
Rong

> +{
> +=09struct wmi_buffer wmibuf_return =3D {0, NULL};
> +=09char errstr[32];
> +=09int ret;
> +
> +=09ret =3D wmidev_invoke_method(wdev, instance, method_id, wmibuf, &wmib=
uf_return,
> +=09=09=09=09   sizeof(struct wmi_string));
> +=09if (!ret && wmibuf_return.data) {
> +=09=09/* extract error string */
> +=09=09if (wmibuf_return.length < 2 || wmibuf_return.length > sizeof(errs=
tr) * 2)
> +=09=09=09ret =3D -EINVAL;
> +=09=09else
> +=09=09=09ret =3D wmi_string_to_utf8s((struct wmi_string *)wmibuf_return.=
data, errstr,
> +=09=09=09=09=09=09  sizeof(errstr));
> +=09=09kfree(wmibuf_return.data);
> +=09=09if (ret < 0)
> +=09=09=09return ret;
> +
> +=09=09if (!strcmp("Success", errstr))
> +=09=09=09return 0;
> +=09=09else if (!strcmp("Not Supported", errstr))
> +=09=09=09return -EOPNOTSUPP;
> +=09=09else if (!strcmp("Invalid Parameter", errstr))
> +=09=09=09return -EINVAL;
> +=09=09else if (!strcmp("Access Denied", errstr))
> +=09=09=09return -EACCES;
> +=09=09else if (!strcmp("System Busy", errstr))
> +=09=09=09return -EBUSY;
> +=09=09else if (!strcmp("System Locked", errstr))
> +=09=09=09return -EACCES;
> +=09=09dev_warn(&wdev->dev, "Unknown error condition %s\n", errstr);
> +=09=09return -EIO;
> +=09}
> +=09return ret;
> +}
> +EXPORT_SYMBOL_NS_GPL(tlmi_request, "LENOVO_WMI_HELPERS");
> +
>  /**
>   * lwmi_dev_evaluate_int() - Helper function for calling WMI methods tha=
t
>   * return an integer.
> diff --git a/drivers/platform/x86/lenovo/wmi-helpers.h b/drivers/platform=
/x86/lenovo/wmi-helpers.h
> index 039fe61003ce..f9c05aa25d69 100644
> --- a/drivers/platform/x86/lenovo/wmi-helpers.h
> +++ b/drivers/platform/x86/lenovo/wmi-helpers.h
> @@ -10,6 +10,7 @@
>  struct device;
>  struct notifier_block;
>  struct wmi_device;
> +struct wmi_buffer;
> =20
>  struct wmi_method_args_32 {
>  =09u32 arg0;
> @@ -31,6 +32,10 @@ enum thermal_mode {
>  =09LWMI_GZ_THERMAL_MODE_CUSTOM =3D=09   0xFF,
>  };
> =20
> +ssize_t tlmi_populate_string_buffer(char *buffer, size_t buffer_len, con=
st char *str);
> +int tlmi_request(struct wmi_device *wdev, u8 instance, u32 method_id,
> +=09=09 struct wmi_buffer *wmibuf);
> +
>  int lwmi_dev_evaluate_int(struct wmi_device *wdev, u8 instance, u32 meth=
od_id,
>  =09=09=09  unsigned char *buf, size_t size, u32 *retval);
> =20
