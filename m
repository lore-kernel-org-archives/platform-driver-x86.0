Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392194;
	b=MiCX6hOLFv7/lorsGHGtwEt/zTAxlQ4cmtpscnaGGKif0Ed6naz5nMerhng+ZwsraJwB
	 yqhZNWhca6VnZg7aKXYXSZAYK5KrH8QBbc8k3/YI9xMqSCtsaO72EOTtqSuO8ZRLJ6vHb
	 ZsGtL5SJPGs9MAMXABwQ5gHy92QP5NxY2jczcTGbatRUAjAA2bjAMu8bjf1L1ZqAcHX58
	 2qCYSJGDyfSM/BZUhb88HZNKUQJx5alsHa4VPoJOp28JMnirc2x/nTu2XyqZ0RxRZgPrf
	 dXBdNXDwrajtqR2+OKpv+6barGyLWNWeZWMPz9BNs+HXh+oTIFdv4O0x+8hROLHtUUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392194;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=hnlvZRoCq9/xnocaCAnMPtxhM5Q2KwU6EzPW+cNkMy0=;
	b=MboCcv0lX9WRJXFnmtZLZyvKe3OQBKbUMVtJdAqlidej4zH0YXu7uyibibWmiZbNCLCG
	 CTd2W9BtzJQeELsdrsj67Uz479Vs36vxen8CSMf2ykJCd/XMwhymI18003ZtmNYtITl3l
	 HVfdS9orEMjWTtURv0WSq5TKCsGvezXFETdD3SYrzIWcmBpzrEDFYkak1m3tfBqOLbP6N
	 B0gBkP30cNZOKFRIIPp4raZoK6ab0xr0bOcAcrpNl6HB1NBy7heQz5pCYa3w2g4Fxj+Pb
	 U/8jYCoK/ToKSCJxdPpGmpv/swDoQzCHzacCaIdHHALEUR+Al0tei8o/U0ZwIhrGctg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=CV1dVVtr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678C5606A322;
	Fri,  4 Dec 2026 13:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678C5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=CV1dVVtr
ARC-Seal: i=1; a=rsa-sha256; t=1796392186; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ChioL4nze7J+YQxvvkOK5Fg86JflfVnTu8JURQrNlwju2WK3CsRpKBhm0ztuQ9VH829Wt/4KmH+evD0vfzF5Zg0r7kI4zEHCO8/lHhQhBE8jn4f+7Jv2Y7XBrYcQ4JfLJ+o1OCtNJ5zdIKtawmyQMBhSWrZONF7iF4hVzuC92Q0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796392186; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=hnlvZRoCq9/xnocaCAnMPtxhM5Q2KwU6EzPW+cNkMy0=; 
	b=i5ckcSKk+C2fTH9PDsWhxDWBdJcPJUeDmCyejFjrOOhnHOiQ2QRyeHPjNBt3SjQ3u+iWdcLth4YFJ/GtP5SXCwmzrvwgFgNldXPegj7lQaaOFn285L+CcT464c+J28YTJU6mg6LDUB85rgSJOlxBwKN2Avk06BK4bFvWZ6mxxSY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=CV1dVVtriGieZ9w9KtghXfyGBEKZBX5ecEB/hVMMjvXChtSVQ34o5UQPS/undCEbdbyqiv5asiQE+oUod62IKsT3NBbihEtLLPuNziEi0K1vioP87XeLJcD5uK8Owvx4+M9lN2Dfsx4Gzo4ncNAwTkOY+fyF9+P894kdV927+CYFMCnzDqHF9LanYyYXuAYDTewmICxMJohPxzdvE/sCU2GmgaK1vdXOMSD+K0e2GTM510JxlcL2bYwqoT2TDOskuZDzdHx+DcWrGb49BEAOSsn5etHzHjXXvd/fjDgU9AlcQta03xp3D1FBvFMWPCWXSb0maPzi02mApggtg+l05g==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=hnlvZRoCq9/xnocaCAnMPtxhM5Q2KwU6EzPW+cNkMy0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796392183578464.3524411731605;
	Fri, 4 Dec 2026 05:49:43 -0800 (PST)
Message-ID: <cf568550a9d43376c3a004d4c55aaeabff6b4639.camel@rong.moe>
Subject: Re: [PATCH 06/13] platform/x86: lenovo: tlmi: Add BIOS attributes
 sysfs entries
From: Rong Zhang <i@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: derekjohn.clark@gmail.com, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, 	platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204022032.3074618-7-mpearson-lenovo@squebb.ca>
References: <mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-7-mpearson-lenovo@squebb.ca>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:44:28 +0800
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
> Implement the sysfs entries for the attribute settings, along with the
> ability to modify and query them.
>=20
> Implement the save_settings and pending_reboot sysfs entries.
>=20
> Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> ---
>  drivers/platform/x86/lenovo/think-lmi.h   |   1 +
>  drivers/platform/x86/lenovo/tlmi-attr.c   |   4 +-
>  drivers/platform/x86/lenovo/tlmi-config.c | 362 ++++++++++++++++++++++
>  3 files changed, 366 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x=
86/lenovo/think-lmi.h
> index 82f3644b9089..07a235b3a886 100644
> --- a/drivers/platform/x86/lenovo/think-lmi.h
> +++ b/drivers/platform/x86/lenovo/think-lmi.h
> @@ -148,5 +148,6 @@ struct think_lmi {
>  /* Used by tlmi to sync the different sub-drivers */
>  struct component_match;
>  void tlmi_attr_match_add(struct device *master, struct component_match *=
*matchptr);
> +void tlmi_attr_release_setting(struct tlmi_attr_setting *setting);
> =20
>  #endif /* !_THINK_LMI_H_ */
> diff --git a/drivers/platform/x86/lenovo/tlmi-attr.c b/drivers/platform/x=
86/lenovo/tlmi-attr.c
> index 04c2ecf5053b..8818010a45cd 100644
> --- a/drivers/platform/x86/lenovo/tlmi-attr.c
> +++ b/drivers/platform/x86/lenovo/tlmi-attr.c
> @@ -21,7 +21,7 @@
>  #include <linux/wmi.h>
>  #include "think-lmi.h"
> =20
> -static void tlmi_attr_release_setting(struct tlmi_attr_setting *setting)
> +void tlmi_attr_release_setting(struct tlmi_attr_setting *setting)

This was introduced by the previous patch. Please avoid unnecessary back-
and-forth changes.

>  {
>  =09if (setting) {
>  =09=09list_del(&setting->node);
> @@ -33,6 +33,7 @@ static void tlmi_attr_release_setting(struct tlmi_attr_=
setting *setting)
>  =09=09kfree(setting);
>  =09}
>  }
> +EXPORT_SYMBOL_NS_GPL(tlmi_attr_release_setting, "TLMI-ATTR");
> =20
>  #define ATTRDATA_ENTRIES 8 /*number of entries returned from BIOS */
> =20
> @@ -157,6 +158,7 @@ static void tlmi_attr_component_unbind(struct device =
*attr_dev, struct device *c
>  =09struct tlmi_attr_setting *attr, *na;
>  =09struct think_lmi *td =3D d;
> =20
> +=09/* This should not be needed - but make sure settings list is clear *=
/
>  =09list_for_each_entry_safe(attr, na, &td->settings, node)
>  =09=09tlmi_attr_release_setting(attr);
>  }
> diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/platform=
/x86/lenovo/tlmi-config.c
> index 9f57b0ba8dc5..ef5efae2e395 100644
> --- a/drivers/platform/x86/lenovo/tlmi-config.c
> +++ b/drivers/platform/x86/lenovo/tlmi-config.c
> @@ -18,6 +18,7 @@
>  #include <linux/mutex.h>
>  #include <linux/mutex_types.h>
>  #include <linux/stddef.h>
> +#include <linux/string_helpers.h>
>  #include <linux/types.h>
>  #include <linux/wmi.h>
>  #include "think-lmi.h"
> @@ -28,6 +29,359 @@
>  #define SET_ID          1
>  #define SAVE_ID         2
> =20
> +static DEFINE_MUTEX(tlmi_config_lock);
> +
> +/* ---- Helper functions---- */
> +
> +static ssize_t tlmi_populate_string_buffer(char *buffer, size_t buffer_l=
en, const char *str)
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

Use wmistr you introduced above.

Passing buffer_len is incorrect, see also
drivers/platform/wmi/tests/string_kunit.c for examples.

> +=09if (ret < 0)
> +=09=09return ret;
> +
> +=09len =3D le16_to_cpu(wmistr->length);
> +=09wmistr->length =3D cpu_to_le16(len - 2); /* Remove the extra null add=
ed */
> +=09return len; /* minus extra null and + the length field */
> +}
> +
> +/* Send request to BIOS and scan return buffer for error codes */
> +static int tlmi_request(struct wmi_device *wdev, u8 instance, u32 method=
_id,
> +=09=09=09struct wmi_buffer *wmibuf)
> +{
> +=09struct wmi_buffer wmibuf_return =3D {0, NULL};

=3D {};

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

The buffer's length contains the wmi_string's length field, why not
subtract it? And you didn't check the wmi_string's validity.

> +=09=09=09ret =3D -EINVAL;
> +=09=09else
> +=09=09=09ret =3D wmi_string_to_utf8s((struct wmi_string *)wmibuf_return.=
data, errstr,
> +=09=09=09=09=09=09  sizeof(errstr));
> +=09=09kfree(wmibuf_return.data);

Why not:

=09if (...)
=09=09return -EINVAL;

=09struct wmi_string *wmistr __free(kfree) =3D wmibuf_return.data;

=09ret =3D wmi_string_to_utf8s();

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

-EPROTO?

> +=09}
> +=09return ret;
> +}
> +
> +static ssize_t common_type_show(char *possible_values, char *buf)
> +{
> +=09if (possible_values) {
> +=09=09/* Figure out what setting type is as BIOS does not return this */
> +=09=09if (strchr(possible_values, ';'))
> +=09=09=09return sysfs_emit(buf, "enumeration\n");
> +=09}
> +=09/* Anything else is going to be a string */
> +=09return sysfs_emit(buf, "string\n");
> +}
> +
> +static ssize_t common_current_value_store(char *name, const char *buf, i=
nt wmi_id,

`name' should be const char * if you are not intended to manipulate it.

> +=09=09=09=09=09  struct think_lmi *td)
> +{
> +=09char *new_setting __free(kfree) =3D NULL;
> +=09char *wmidata __free(kfree) =3D NULL;

Move them to where the resources are allocated.

> +=09size_t namelen, valuelen;
> +=09struct wmi_buffer wmibuf;
> +=09char *start;
> +=09int ix =3D 0;
> +
> +=09/* If a save has been done then a reboot is needed */
> +=09if (td->reboot_required)
> +=09=09return -EPERM;
> +
> +=09/* Strip out CR if one is present */

\n is LF.

> +=09new_setting =3D kstrdup_and_replace(buf, '\n', '\0', GFP_KERNEL);
> +=09if (!new_setting)
> +=09=09return -ENOMEM;

I am not in favor of the idea of abusing kstrdup_and_replace(), because:

- Only the trailing LF should be stripped
- You don't take the advantage of the sysfs buffer size

I'd suggest:

=09if (size && buf[size - 1] =3D=3D '\n')
=09=09size -=3D 1;
=09if (!size)
=09=09return -EINVAL;

=09char *new_setting __free(kfree) =3D kmemdup_nul(buf, size, GFP_KERNEL);

If LF in between is not allowed, please return -EINVAL instead of
silently clipping the string.

> +
> +=09/* Calculate and alloc buffer for command string */
> +=09namelen =3D struct_size_t(struct wmi_string, chars, strlen(name) + 1)=
;
> +=09valuelen =3D struct_size_t(struct wmi_string, chars, strlen(new_setti=
ng) + 1);
> +=09wmibuf.length =3D namelen + valuelen;
> +=09wmidata =3D kzalloc(wmibuf.length, GFP_KERNEL);
> +=09wmibuf.data =3D wmidata;
> +=09if (!wmibuf.data)
> +=09=09return -ENOMEM;
> +
> +=09/* build argument buffer from inputs */
> +=09start =3D wmibuf.data;
> +=09ix =3D tlmi_populate_string_buffer(start, namelen, name);
> +=09if (ix < 0)
> +=09=09return ix;
> +
> +=09start +=3D ix;
> +=09ix =3D tlmi_populate_string_buffer(start, valuelen, new_setting);
> +=09if (ix < 0)
> +=09=09return ix;
> +
> +=09return tlmi_request(td->config_wdev, 0, wmi_id, &wmibuf);
> +}
> +
> +/* ---- Attribute sysfs ---- */
> +static inline struct tlmi_attr_setting *to_tlmi_attr_setting(struct kobj=
ect *kobj)
> +{
> +=09return container_of(kobj, struct tlmi_attr_setting, kobj);
> +}
> +
> +static ssize_t display_name_show(struct kobject *kobj, struct kobj_attri=
bute *attr,
> +=09=09=09=09 char *buf)
> +{
> +=09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> +
> +=09return sysfs_emit(buf, "%s\n", setting->display_name);
> +}
> +
> +static ssize_t current_value_show(struct kobject *kobj, struct kobj_attr=
ibute *attr, char *buf)
> +{
> +=09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> +
> +=09guard(mutex)(&tlmi_config_lock);
> +
> +=09if (!setting->current_value)
> +=09=09return sysfs_emit(buf, "unknown\n");
> +=09return sysfs_emit(buf, "%s\n", setting->current_value);
> +}
> +
> +static ssize_t possible_values_show(struct kobject *kobj, struct kobj_at=
tribute *attr, char *buf)
> +{
> +=09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> +
> +=09return sysfs_emit(buf, "%s\n", setting->possible_values);
> +}
> +
> +static ssize_t type_show(struct kobject *kobj, struct kobj_attribute *at=
tr,
> +=09=09=09 char *buf)
> +{
> +=09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> +
> +=09return common_type_show(setting->possible_values, buf);
> +}
> +
> +static ssize_t current_value_store(struct kobject *kobj,
> +=09=09=09=09   struct kobj_attribute *attr,
> +=09=09=09=09   const char *buf, size_t count)
> +{
> +=09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> +=09struct think_lmi *td =3D dev_get_drvdata(&setting->wdev->dev);
> +=09int ret;
> +
> +=09guard(mutex)(&tlmi_config_lock);
> +
> +=09ret =3D common_current_value_store(setting->name, buf, SET_ID, td);
> +=09if (!ret) {
> +=09=09char *s;
> +
> +=09=09td->save_required =3D true;
> +=09=09/* Update setting so read back shows correctly */
> +=09=09s =3D kstrdup_and_replace(buf, '\n', '\0', GFP_KERNEL);

??? Please don't repeat the same operation twice.

> +=09=09kfree(setting->current_value);
> +=09=09/* if kstrdup fails, we'll handle it in the show */
> +=09=09setting->current_value =3D s;
> +=09=09return count;
> +=09}
> +=09return ret;
> +}
> +
> +static struct kobj_attribute attr_display_name =3D __ATTR_RO(display_nam=
e);
> +
> +static struct kobj_attribute attr_possible_values =3D __ATTR_RO(possible=
_values);
> +
> +static struct kobj_attribute attr_current_val =3D __ATTR_RW_MODE(current=
_value, 0600);
> +
> +static struct kobj_attribute attr_type =3D __ATTR_RO(type);
> +
> +static struct attribute *tlmi_attrs[] =3D {
> +=09&attr_display_name.attr,
> +=09&attr_current_val.attr,
> +=09&attr_possible_values.attr,
> +=09&attr_type.attr,
> +=09NULL
> +};
> +
> +static const struct attribute_group tlmi_attr_group =3D {
> +=09.attrs =3D tlmi_attrs,
> +};
> +__ATTRIBUTE_GROUPS(tlmi_attr);
> +
> +static void tlmi_attr_setting_release(struct kobject *kobj)
> +{
> +=09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> +
> +=09tlmi_attr_release_setting(setting);
> +}
> +
> +static const struct kobj_type tlmi_attr_setting_ktype =3D {
> +=09.release        =3D &tlmi_attr_setting_release,
> +=09.sysfs_ops=09=3D &kobj_sysfs_ops,
> +=09.default_groups =3D tlmi_attr_groups,
> +};
> +
> +/* ---- sysfs entries --------------------------------------------------=
------- */
> +static ssize_t pending_reboot_show(struct kobject *kobj, struct kobj_att=
ribute *attr,
> +=09=09=09=09   char *buf)
> +{
> +=09struct think_lmi *td =3D dev_get_drvdata(kobj_to_dev(kobj->parent));
> +

Why doesn't this need guard(mutex)(&tlmi_config_lock)?

> +=09return sysfs_emit(buf, "%d\n", td->pending_changes);
> +}
> +
> +static struct kobj_attribute pending_reboot =3D __ATTR_RO(pending_reboot=
);
> +
> +static ssize_t save_settings_show(struct kobject *kobj, struct kobj_attr=
ibute *attr,
> +=09=09=09=09  char *buf)
> +{
> +=09struct think_lmi *td =3D dev_get_drvdata(kobj_to_dev(kobj->parent));
> +

Ditto?

> +=09return sysfs_emit(buf, "%d\n", td->save_required);
> +}
> +
> +static ssize_t save_settings_store(struct kobject *kobj, struct kobj_att=
ribute *attr,
> +=09=09=09=09   const char *buf, size_t count)
> +{
> +=09struct think_lmi *td =3D dev_get_drvdata(kobj_to_dev(kobj->parent));
> +=09char *wmidata __free(kfree) =3D NULL;
> +=09struct wmi_buffer wmibuf;
> +=09int ret =3D 0;
> +
> +=09/* save command triggered by writing 'save' */
> +=09if (!sysfs_streq(buf, "save"))
> +=09=09return -EINVAL;
> +
> +=09/* Use lock in case multiple WMI operations needed */
> +=09guard(mutex)(&tlmi_config_lock);
> +
> +=09/* Check there is actually something to save */
> +=09if (!td->save_required)
> +=09=09return -ENOENT;

Returning -ENOENT on a file could be confusing IMO.

Though thinklmi is already doing so, sigh...

Thanks,
Rong

> +
> +=09wmibuf.length =3D struct_size_t(struct wmi_string, chars, 1 + 1);
> +=09wmidata =3D kzalloc(wmibuf.length, GFP_KERNEL);
> +=09wmibuf.data =3D wmidata;
> +=09if (!wmibuf.data)
> +=09=09return -ENOMEM;
> +
> +=09ret =3D tlmi_populate_string_buffer(wmibuf.data, 1, "\0");
> +=09if (ret < 0)
> +=09=09return ret;
> +
> +=09ret =3D tlmi_request(td->config_wdev, 0, SAVE_ID, &wmibuf);
> +=09if (ret < 0)
> +=09=09return ret;
> +
> +=09td->save_required =3D false;
> +=09td->reboot_required =3D true;
> +
> +=09if (!td->pending_changes) {
> +=09=09td->pending_changes =3D true;
> +=09=09/* let userland know it may need to check reboot pending again */
> +=09=09kobject_uevent(&td->class_dev->kobj, KOBJ_CHANGE);
> +=09}
> +=09return count;
> +}
> +
> +static struct kobj_attribute save_settings =3D __ATTR_RW(save_settings);
> +
> +static void tlmi_config_sysfs_release(struct think_lmi *td)
> +{
> +=09struct kobject *pos, *n;
> +
> +=09if (!td->attribute_kset)
> +=09=09return;
> +
> +=09sysfs_remove_file(&td->attribute_kset->kobj, &pending_reboot.attr);
> +=09sysfs_remove_file(&td->attribute_kset->kobj, &save_settings.attr);
> +
> +=09list_for_each_entry_safe(pos, n, &td->attribute_kset->list, entry)
> +=09=09kobject_put(pos);
> +
> +=09kset_unregister(td->attribute_kset);
> +=09td->attribute_kset =3D NULL;
> +}
> +
> +static int tlmi_validate_setting_name(struct kset *attribute_kset, char =
*name)
> +{
> +=09struct kobject *duplicate;
> +
> +=09if (!strcmp(name, ""))
> +=09=09return -EINVAL;
> +=09if (!strcmp(name, "Reserved"))
> +=09=09return -EINVAL;
> +
> +=09duplicate =3D kset_find_obj(attribute_kset, name);
> +=09if (duplicate) {
> +=09=09/* kset_find_obj() returns a reference */
> +=09=09kobject_put(duplicate);
> +=09=09return -EBUSY;
> +=09}
> +
> +=09return 0;
> +}
> +
> +static int tlmi_config_sysfs_init(struct think_lmi *td)
> +{
> +=09struct tlmi_attr_setting *attr, *na;
> +=09int ret;
> +
> +=09/* Create sysfs entries */
> +=09td->attribute_kset =3D kset_create_and_add("attributes", NULL,
> +=09=09=09=09=09=09 &td->class_dev->kobj);
> +=09if (!td->attribute_kset)
> +=09=09return -ENOMEM;
> +
> +=09list_for_each_entry_safe(attr, na, &td->settings, node) {
> +=09=09/* check for duplicate or reserved values */
> +=09=09if (tlmi_validate_setting_name(td->attribute_kset,
> +=09=09=09=09=09       attr->name) < 0)
> +=09=09=09continue;
> +
> +=09=09/* Build attribute */
> +=09=09attr->kobj.kset =3D td->attribute_kset;
> +=09=09ret =3D kobject_init_and_add(&attr->kobj, &tlmi_attr_setting_ktype=
,
> +=09=09=09=09=09   NULL, "%s", attr->name);
> +=09=09if (ret) {
> +=09=09=09kobject_put(&attr->kobj);
> +=09=09=09goto out;
> +=09=09}
> +=09}
> +
> +=09ret =3D sysfs_create_file(&td->attribute_kset->kobj, &pending_reboot.=
attr);
> +=09if (ret)
> +=09=09goto out;
> +
> +=09ret =3D sysfs_create_file(&td->attribute_kset->kobj, &save_settings.a=
ttr);
> +
> +out:
> +=09if (ret) /* Clean up if any failures */
> +=09=09tlmi_config_sysfs_release(td);
> +=09return ret;
> +}
> +
>  static int tlmi_config_bind(struct device *dev)
>  {
>  =09struct think_lmi *td =3D dev_get_drvdata(dev);
> @@ -35,6 +389,13 @@ static int tlmi_config_bind(struct device *dev)
> =20
>  =09/* Triggers the bind callbacks for registered sub-components */
>  =09ret =3D component_bind_all(dev, td);
> +=09if (ret)
> +=09=09return ret;
> +=09/* Create sysfs entries */
> +=09ret =3D tlmi_config_sysfs_init(td);
> +=09if (ret)
> +=09=09component_unbind_all(dev, td);
> +
>  =09return ret;
>  }
> =20
> @@ -42,6 +403,7 @@ static void tlmi_config_unbind(struct device *dev)
>  {
>  =09struct think_lmi *td =3D dev_get_drvdata(dev);
> =20
> +=09tlmi_config_sysfs_release(td);
>  =09component_unbind_all(dev, td);
>  }
> =20
