Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391981;
	b=vArqmopIkcWpZ90aJ900wUlyqtXWT26BPUQKvTgAfD0H43fQDYXlJn0nZMm+sb4TY0e4
	 sspxG8vlNnN9zhIdlJ73IhHKi0TiqCLORVIw3YTMYe9pPF/cmig63+xRHURDzNFa7zTS4
	 7jxZpuPvRp1kBVNQIxN3BnhB7R9ygDXjHbzZ51FetawJlpChn03UjKAotHFXPOdqWkLQ5
	 H6AMuwGn+eo9+sLmv7Ir7DEg+W3r57uGjZv4qNttezawO8jKPzbH/b463iTT3wQGaj/bP
	 gLZIEuXGmnCk5Zh9O/Z161tlLALHSaF6H6Ci5GJn6M9Q18PsFOEq1RNLE7/o0fb3MXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391981;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=GmESkynbLKmiD07M+H2QaMGkqTqwwLJ34nnN6Ph9Szc=;
	b=ouZZNXMkBwaxSH3/Eg4KiFqB4VA5is4bi2a4KMeODzSCj3ADWgnauTzkS5b/JAw2CMx+
	 g5BCT5gldoBsXkJUVyiQvJqx5kDZDCTYmNqLzbqZoPZ4PVnAtcLGzSXAj6n2mz4dWfT/W
	 YcCDqglB8Gy+ejEbeXEwV5jO3jfxLQqQv8Nt2os8JtI6kb+uPHshtfoPJpoZ9fDk/dsnU
	 29SsJPnjqTajUalKPFJ4L4pOqUFWprp1HEoQaNWfS/nT/Z+uj0C/ySi6dnex7CTk0OcD0
	 dpS4yv05Jg0052tD5GxLw3ZtD9dMVr5eNJmMrSwXeHyZ4UUVbwavawm+jaOYajAR7gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b="eNAkf/1V";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BD5606A32D;
	Fri,  4 Dec 2026 13:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3BD5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=eNAkf/1V
ARC-Seal: i=1; a=rsa-sha256; t=1796391973; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=S8uUxtbl23/bMqF8jtkM77T2SOTsvS85ZSluznYe7U7eFhCo+b89UINJJj1PrRo75BaUQ3C/SkazgouO+TVvrEEBk3X6FxbojKHgHFXQqz/UrPhqRLu3I63i0CFHdSC6jKZzK+qSOfZKkmtduQ/KG4APMk6tPYsCnn/oI+AvJOk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796391973; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=GmESkynbLKmiD07M+H2QaMGkqTqwwLJ34nnN6Ph9Szc=; 
	b=SXdOZDh/KEdZFiazFUsoJvZKlILzVZC73fnm0beW+FYtrtA8QzHPC+8ZQTfSTiN6VHoQPavophVrJEkmxijY8UWYKa3X1oFh3mQBgH2tMuDClUDWwrUYHq0gI8IL1wckZh1Ri+mn6KpyC/d6b2A/glV5gIyfxveRklIowKZtnAQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=eNAkf/1VWYeTPc2a4lqHb4GcXLQDDKxcbNDJKv0oYXpBR44aO417Uwh4jeoLFSW0wOfWG7db6pI97lTEpR0BmseHwUEB/fWX4NkUD29YuvaNagzwjkQJhs1OgMmQBRQebw1UviM9ZIuFDVkLatjiZK0y4LadkxadyqLBbZWAHZbEHUD7iIqAAq3VMn3oD38zVA5ZpEnTmCiT4/Sux/UXXW288OKkYhz3xiLnMNtsLH8KKGzD+3vWcIKQF9UUy4MYLk8T2wUjHz/TjT2k1c1dgOxBXhnrhIJNR3AKJoGV5Lmx9g760e/+N1ee1YTkjvC8GDbp0FdhIrJ7of5x8+3hLg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=GmESkynbLKmiD07M+H2QaMGkqTqwwLJ34nnN6Ph9Szc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796391969624386.8814670968944;
	Fri, 4 Dec 2026 05:46:09 -0800 (PST)
Message-ID: <9f74b171fcf7b5e0525d06de4f42cd05542a5005.camel@rong.moe>
Subject: Re: [PATCH 05/13] platform/x86: lenovo: tlmi: New tlmi driver for
 common WMI implementation
From: Rong Zhang <i@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: derekjohn.clark@gmail.com, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, 	platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204022032.3074618-6-mpearson-lenovo@squebb.ca>
References: <mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-6-mpearson-lenovo@squebb.ca>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:41:02 +0800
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
> Thinkpad, ThinkCenter and ThinkStation are implementing a new WMI API tha=
t
> is common across all platforms.
>=20
> This adds the initial infrastructure for reading in the BIOS settings.
>=20
> The tlmi-config module provides the main interface, using the config GUID=
,
> for changing settings.
>=20
> The tlmi-attr module reads in, and verifies, the BIOS attribute settings
> that are available.
>=20
> Future patches will add the sysfs infrastructure needed.
>=20
> Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> ---
>  drivers/platform/x86/lenovo/Makefile      |   1 +
>  drivers/platform/x86/lenovo/think-lmi.h   |  10 +
>  drivers/platform/x86/lenovo/tlmi-attr.c   | 212 ++++++++++++++++++++++
>  drivers/platform/x86/lenovo/tlmi-config.c | 119 ++++++++++++
>  4 files changed, 342 insertions(+)
>  create mode 100644 drivers/platform/x86/lenovo/tlmi-attr.c
>  create mode 100644 drivers/platform/x86/lenovo/tlmi-config.c
>=20
> diff --git a/drivers/platform/x86/lenovo/Makefile b/drivers/platform/x86/=
lenovo/Makefile
> index 12816d8d5e24..d22b56553297 100644
> --- a/drivers/platform/x86/lenovo/Makefile
> +++ b/drivers/platform/x86/lenovo/Makefile
> @@ -5,6 +5,7 @@
>  #
>  obj-$(CONFIG_IDEAPAD_LAPTOP)=09+=3D ideapad-laptop.o
>  obj-$(CONFIG_THINKPAD_LMI)=09+=3D think-lmi.o
> +obj-$(CONFIG_THINKPAD_LMI)=09+=3D tlmi-config.o tlmi-attr.o
>  obj-$(CONFIG_THINKPAD_ACPI)=09+=3D thinkpad_acpi.o
> =20
>  lenovo-target-$(CONFIG_LENOVO_WMI_HOTKEY_UTILITIES)=09+=3D wmi-hotkey-ut=
ilities.o
> diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x=
86/lenovo/think-lmi.h
> index d0d8428ee440..82f3644b9089 100644
> --- a/drivers/platform/x86/lenovo/think-lmi.h
> +++ b/drivers/platform/x86/lenovo/think-lmi.h
> @@ -12,6 +12,8 @@
>  #define TLMI_LANG_MAXLEN       4
>  #define TLMI_INDEX_MAX        32
> =20
> +#define TLMI_ATTRIBUTE_GUID "4B79FBA6-FFD4-41B6-8EA8-E81CDA0F5FC3"
> +
>  /* Possible error values */
>  struct tlmi_err_codes {
>  =09const char *err_str;
> @@ -106,6 +108,9 @@ struct tlmi_attr_setting {
>  =09char *display_name;
>  =09char *possible_values;
>  =09char *current_value;
> +=09char *factory_default;
> +=09unsigned char access_level;
> +=09bool read_only;
>  };
> =20
>  struct think_lmi {
> @@ -128,6 +133,7 @@ struct think_lmi {
>  =09struct device *class_dev;
>  =09struct kset *attribute_kset;
>  =09struct kset *authentication_kset;
> +=09struct wmi_device *config_wdev;
> =20
>  =09struct tlmi_pwdcfg pwdcfg;
>  =09struct tlmi_pwd_setting *pwd_admin;
> @@ -139,4 +145,8 @@ struct think_lmi {
>  =09const struct tlmi_cert_guids *cert_guid;
>  };
> =20
> +/* Used by tlmi to sync the different sub-drivers */
> +struct component_match;
> +void tlmi_attr_match_add(struct device *master, struct component_match *=
*matchptr);
> +
>  #endif /* !_THINK_LMI_H_ */
> diff --git a/drivers/platform/x86/lenovo/tlmi-attr.c b/drivers/platform/x=
86/lenovo/tlmi-attr.c
> new file mode 100644
> index 000000000000..04c2ecf5053b
> --- /dev/null
> +++ b/drivers/platform/x86/lenovo/tlmi-attr.c
> @@ -0,0 +1,212 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Lenovo TLMI attributes WMI interface driver.
> + *
> + * Read in the WMI configureable BIOS settings and their properties.
> + *
> + * This driver supports the "Common WMI" approach implemented on
> + * Thinkpad, ThinkStation & ThinkCenter from 2027 onwards.
> + */
> +
> +#include <linux/acpi.h>
> +#include <linux/cleanup.h>
> +#include <linux/component.h>
> +#include <linux/container_of.h>
> +#include <linux/device.h>
> +#include <linux/kdev_t.h>
> +#include <linux/kobject.h>
> +#include <linux/module.h>
> +#include <linux/string_helpers.h>
> +#include <linux/types.h>
> +#include <linux/wmi.h>
> +#include "think-lmi.h"
> +
> +static void tlmi_attr_release_setting(struct tlmi_attr_setting *setting)
> +{
> +=09if (setting) {
> +=09=09list_del(&setting->node);
> +=09=09kfree(setting->name);
> +=09=09kfree(setting->display_name);
> +=09=09kfree(setting->possible_values);
> +=09=09kfree(setting->current_value);
> +=09=09kfree(setting->factory_default);
> +=09=09kfree(setting);
> +=09}
> +}
> +
> +#define ATTRDATA_ENTRIES 8 /*number of entries returned from BIOS */
> +
> +static int tlmi_attr_sanitize(const union acpi_object *obj, bool *valid)
> +{
> +=09int i;
> +
> +=09if (obj->type !=3D ACPI_TYPE_PACKAGE)
> +=09=09return -EINVAL;
> +
> +=09if (obj->package.count < ATTRDATA_ENTRIES)
> +=09=09return -EIO;
> +
> +=09/* First six entries should all be valid strings */
> +=09for (i =3D 0; i < 6; i++) {
> +=09=09if (obj->package.elements[i].type !=3D ACPI_TYPE_STRING)
> +=09=09=09return -EIO;
> +=09=09if (!obj->package.elements[i].string.pointer[0]) {
> +=09=09=09/* If first entry empty, this is just an empty slot */
> +=09=09=09return i =3D=3D 0 ? 0 : -EIO;
> +=09=09}
> +=09}
> +=09/* Remaining two are integers */
> +=09if (obj->package.elements[6].type !=3D ACPI_TYPE_INTEGER)
> +=09=09return -EIO;
> +=09if (obj->package.elements[7].type !=3D ACPI_TYPE_INTEGER)
> +=09=09return -EIO;
> +
> +=09*valid =3D true;
> +=09return 0;
> +}
> +
> +static int tlmi_attr_create_setting(int item, struct think_lmi *td, stru=
ct wmi_device *wdev)
> +{
> +=09struct tlmi_attr_setting *setting;
> +=09union acpi_object *obj __free(kfree) =3D NULL;
> +=09bool valid =3D false;
> +=09int ret;
> +
> +=09obj =3D wmidev_block_query(wdev, item);
> +=09if (!obj)
> +=09=09return 0; /* No valid entry here */

Could you use the modern WMI API to align with the Windows behavior? See
wmidev_query_block().

> +
> +=09/* Confirm we have a valid item */
> +=09ret =3D tlmi_attr_sanitize(obj, &valid);
> +=09if (!valid) {
> +=09=09if (ret)
> +=09=09=09pr_info("tlmi-attr: Incorrectly formatted entry %d\n", item);
> +=09=09return 0; /* Skip this entry */
> +=09}
> +
> +=09char *name __free(kfree) =3D kstrdup(obj->package.elements[0].string.=
pointer, GFP_KERNEL);
> +=09if (!name)
> +=09=09return -ENOMEM;
> +
> +=09char *current_value __free(kfree) =3D kstrdup(obj->package.elements[1=
].string.pointer,
> +=09=09=09=09=09=09    GFP_KERNEL);
> +=09if (!current_value)
> +=09=09return -ENOMEM;
> +
> +=09char *possible_values __free(kfree) =3D kstrdup(obj->package.elements=
[2].string.pointer,
> +=09=09=09=09=09=09      GFP_KERNEL);
> +=09if (!possible_values)
> +=09=09return -ENOMEM;
> +
> +=09char *factory_default __free(kfree) =3D kstrdup(obj->package.elements=
[3].string.pointer,
> +=09=09=09=09=09=09      GFP_KERNEL);
> +=09if (!factory_default)
> +=09=09return -ENOMEM;
> +
> +=09char *display_name __free(kfree) =3D kstrdup(obj->package.elements[5]=
.string.pointer,
> +=09=09=09=09=09=09   GFP_KERNEL);
> +=09if (!display_name)
> +=09=09return -ENOMEM;
> +
> +=09setting =3D kzalloc_obj(*setting);
> +=09if (!setting)
> +=09=09return -ENOMEM;
> +
> +=09setting->index =3D item;
> +=09setting->access_level =3D obj->package.elements[6].integer.value;
> +=09setting->read_only =3D obj->package.elements[7].integer.value ? true =
: false;
> +=09setting->name =3D no_free_ptr(name);
> +=09setting->current_value =3D no_free_ptr(current_value);
> +=09setting->possible_values =3D no_free_ptr(possible_values);
> +=09setting->factory_default =3D no_free_ptr(factory_default);
> +=09setting->display_name =3D no_free_ptr(display_name);
> +=09setting->wdev =3D td->config_wdev; /* Used to set attributes */
> +
> +=09list_add(&setting->node, &td->settings);
> +=09return 0;
> +}
> +
> +static int tlmi_attr_component_bind(struct device *attr_dev, struct devi=
ce *config_dev,
> +=09=09=09=09    void *d)
> +{
> +=09struct wmi_device *wdev =3D dev_get_drvdata(attr_dev);
> +=09struct tlmi_attr_setting *attr, *na;
> +=09struct think_lmi *td =3D d;
> +=09int i, ret =3D 0;
> +
> +=09INIT_LIST_HEAD(&td->settings);
> +=09/*
> +=09 * Try to find the number of valid settings of this machine
> +=09 * and use it to create sysfs attributes.
> +=09 */
> +=09for (i =3D 0; i < TLMI_SETTINGS_COUNT - 1; ++i) {
> +=09=09ret =3D tlmi_attr_create_setting(i, td, wdev);
> +=09=09if (ret)
> +=09=09=09break;
> +=09}
> +=09if (ret) { /* Clean up as unbind will not be called */
> +=09=09list_for_each_entry_safe(attr, na, &td->settings, node)
> +=09=09=09tlmi_attr_release_setting(attr);
> +=09}

If the list really useful? You can use `while (i--)' here.

> +=09return ret;
> +}
> +
> +static void tlmi_attr_component_unbind(struct device *attr_dev, struct d=
evice *config_dev,
> +=09=09=09=09       void *d)
> +{
> +=09struct tlmi_attr_setting *attr, *na;
> +=09struct think_lmi *td =3D d;
> +
> +=09list_for_each_entry_safe(attr, na, &td->settings, node)
> +=09=09tlmi_attr_release_setting(attr);

All settings must have been created on bind() success, in which case you
don't need the list on unbind() as well.

> +}
> +
> +static const struct component_ops tlmi_attr_component_ops =3D {
> +=09.bind =3D tlmi_attr_component_bind,
> +=09.unbind =3D tlmi_attr_component_unbind,
> +};
> +
> +static int tlmi_attr_probe(struct wmi_device *wdev, const void *context)
> +{
> +=09dev_set_drvdata(&wdev->dev, wdev);
> +=09return component_add(&wdev->dev, &tlmi_attr_component_ops);
> +}
> +
> +static void tlmi_attr_remove(struct wmi_device *wdev)
> +{
> +=09component_del(&wdev->dev, &tlmi_attr_component_ops);
> +}
> +
> +static const struct wmi_device_id tlmi_attr_id_table[] =3D {
> +=09{ TLMI_ATTRIBUTE_GUID, NULL },
> +=09{}
> +};
> +
> +static struct wmi_driver tlmi_attr_driver =3D {
> +=09.driver =3D {
> +=09=09.name =3D "tlmi-attr",
> +=09=09.probe_type =3D PROBE_PREFER_ASYNCHRONOUS,
> +=09},
> +=09.id_table =3D tlmi_attr_id_table,
> +=09.probe =3D tlmi_attr_probe,
> +=09.remove =3D tlmi_attr_remove,
> +=09.no_singleton =3D true,
> +};
> +
> +static int tlmi_attr_match(struct device *dev, void *type)
> +{
> +=09return (dev->driver =3D=3D &tlmi_attr_driver.driver);
> +}
> +
> +void tlmi_attr_match_add(struct device *master, struct component_match *=
*matchptr)
> +{
> +=09component_match_add(master, matchptr, tlmi_attr_match, NULL);
> +}
> +EXPORT_SYMBOL_NS_GPL(tlmi_attr_match_add, "TLMI-ATTR");

Use an underline instead of a hyphen. Meanwhile, could you name it
"THINKPAD_LMI_*" to align with the Kconfig name and improve
understandability?

> +
> +module_wmi_driver(tlmi_attr_driver);
> +
> +MODULE_DEVICE_TABLE(wmi, tlmi_attr_id_table);
> +MODULE_AUTHOR("Mark Pearson <mpearson-lenovo@squebb.ca>");
> +MODULE_DESCRIPTION("TLMI Attributes WMI Driver");
> +MODULE_LICENSE("GPL");
> diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/platform=
/x86/lenovo/tlmi-config.c
> new file mode 100644
> index 000000000000..9f57b0ba8dc5
> --- /dev/null
> +++ b/drivers/platform/x86/lenovo/tlmi-config.c
> @@ -0,0 +1,119 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Lenovo TLMI configuration WMI Data Block driver.
> + *
> + * Main controller for the tlmi-* suite of drivers.
> + * Provides ability to set and save BIOS settings.
> + *
> + * This driver supports the "Common WMI" approach implemented on
> + * Thinkpad, ThinkStation & ThinkCenter from 2027 onwards.
> + */
> +
> +#include <linux/component.h>
> +#include <linux/device.h>
> +#include <linux/dev_printk.h>
> +#include <linux/err.h>
> +#include <linux/firmware_attributes.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/mutex_types.h>
> +#include <linux/stddef.h>
> +#include <linux/types.h>
> +#include <linux/wmi.h>
> +#include "think-lmi.h"
> +
> +#define TLMI_CONFIG_GUID "816E5C9E-3E99-4385-AA5A-7353E14B781B"
> +
> +/* Method IDS for configuration GUID */
> +#define SET_ID          1
> +#define SAVE_ID         2
> +
> +static int tlmi_config_bind(struct device *dev)
> +{
> +=09struct think_lmi *td =3D dev_get_drvdata(dev);
> +=09int ret;
> +
> +=09/* Triggers the bind callbacks for registered sub-components */
> +=09ret =3D component_bind_all(dev, td);
> +=09return ret;
> +}
> +
> +static void tlmi_config_unbind(struct device *dev)
> +{
> +=09struct think_lmi *td =3D dev_get_drvdata(dev);
> +
> +=09component_unbind_all(dev, td);
> +}
> +
> +static const struct component_master_ops aggregate_ops =3D {
> +=09.bind   =3D tlmi_config_bind,
> +=09.unbind =3D tlmi_config_unbind,
> +};
> +
> +static int tlmi_config_probe(struct wmi_device *wdev, const void *contex=
t)
> +{
> +=09struct component_match *match =3D NULL;
> +=09guid_t tlmi_attr_guid;
> +=09struct think_lmi *td;
> +=09int ret;
> +
> +=09guid_parse(TLMI_ATTRIBUTE_GUID, &tlmi_attr_guid);

ret =3D
if (ret)

> +
> +=09/* At minimum need to support BIOS settings */
> +=09if (!wmidev_exists(&tlmi_attr_guid))
> +=09=09return -EOPNOTSUPP;
> +
> +=09td =3D devm_kzalloc(&wdev->dev, sizeof(struct think_lmi), GFP_KERNEL)=
;
> +=09if (!td)
> +=09=09return -ENOMEM;
> +
> +=09td->config_wdev =3D wdev;
> +=09dev_set_drvdata(&wdev->dev, td);
> +
> +=09td->class_dev =3D device_create(&firmware_attributes_class, NULL, MKD=
EV(0, 0),
> +=09=09=09=09      NULL, "%s", "tlmi");

no_singleton?

And why would you need to create it this early? Please postpone it to
component bind.

> +=09if (IS_ERR(td->class_dev))
> +=09=09return PTR_ERR(td->class_dev);
> +=09dev_set_drvdata(td->class_dev, td);
> +
> +=09/* Register the other components */
> +=09tlmi_attr_match_add(&wdev->dev, &match);

Check errors.

Thanks,
Rong

> +
> +=09ret =3D component_master_add_with_match(&wdev->dev, &aggregate_ops, m=
atch);
> +=09if (ret)
> +=09=09device_unregister(td->class_dev);
> +
> +=09return ret;
> +}
> +
> +static void tlmi_config_remove(struct wmi_device *wdev)
> +{
> +=09struct think_lmi *td =3D dev_get_drvdata(&wdev->dev);
> +
> +=09component_master_del(&wdev->dev, &aggregate_ops);
> +=09device_unregister(td->class_dev);
> +}
> +
> +static const struct wmi_device_id tlmi_config_id_table[] =3D {
> +=09{ TLMI_CONFIG_GUID, NULL },
> +=09{}
> +};
> +
> +static struct wmi_driver tlmi_config_driver =3D {
> +=09.driver =3D {
> +=09=09.name =3D "tlmi-config",
> +=09=09.probe_type =3D PROBE_PREFER_ASYNCHRONOUS,
> +=09},
> +=09.id_table =3D tlmi_config_id_table,
> +=09.probe =3D tlmi_config_probe,
> +=09.remove =3D tlmi_config_remove,
> +=09.no_singleton =3D true,
> +};
> +
> +module_wmi_driver(tlmi_config_driver);
> +
> +MODULE_IMPORT_NS("TLMI-ATTR");
> +MODULE_DEVICE_TABLE(wmi, tlmi_config_id_table);
> +MODULE_AUTHOR("Mark Pearson <mpearson-lenovo@squebb.ca>");
> +MODULE_DESCRIPTION("TLMI Config WMI Driver");
> +MODULE_LICENSE("GPL");
