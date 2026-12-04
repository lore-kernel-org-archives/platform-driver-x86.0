Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391368;
	b=m3fh34n9TzLRjjghQdPnQ3XsE7qs/QkjZYHvPwzJ/1YgRG+IrXW7kL8Gp/jUA/YLGIqg
	 OuNXWIz+ApYRySwZm1S+Iy+UnIo2Jz9aZU1Hb6CpQvZgTuJJxfYXG23aT7IgcN3A6Uaiv
	 79AP4+cnvpt5J8BPrNXWR7HiCVJrSOAAkGZnxhTtwElR+DJeHqFYS94UuytltES9M6Rfn
	 oxPQFowNBlxj4pYVCdfSm8bQYveC2GwsWThHJBoxYEgQg9JszyHnFb74ffRr3AgWhmAj+
	 Tsv02myAZD9vXFQKdQtJTd4nwZ23WsjS0V2errpASmrtNzQKwA3az/lcFUXWvASZ/9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391368;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=f3jKS+b1hPvChVdwpbSIZt6AV/QGrtCZy1KbIBgucp4=;
	b=M4kdrAoRDUIumgLoq9nbDxbzo6UrdCXE+zDB351EdHBxw05b5KKsm7FCCTqmOqY4C0Jc
	 tyXv64PDuD6SwKrmVnL0WaX2f+D3yjNf2nBAZ0etupC7zcqmeQnyxxxxtVcoXc2t44OIQ
	 vhJuzROLAtc1Ci/NAcOruupHd/IGO9WL2hv01vyt2cd8UnRy53m7xQDwOj0vqH5ohgOo+
	 DVcCJbGUpB23R+Q++nIaUDjngAePYPtsuAmmogEeJxEhu4Fguc5K9TPyVrqw/2AcIDGZ+
	 x9/0e9BjR6A9WEuJZ+znwoam0Q6VfUzDxKBfb/wi/51M8WfgRealQRiQuB28vQZ2L1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=URRWiwLP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26E5606A322;
	Fri,  4 Dec 2026 13:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=URRWiwLP
ARC-Seal: i=1; a=rsa-sha256; t=1796391348; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ecp+95FAnwC22oILKbspNxtAjHzLAh/V8lUo1An4RMEAGHY1b3AxlpqWmqq+RSwrYESGje/XpZnpWF0d0XWGMj45kdyXmJRV0sNuvQP06goLQm5hGyPz9s5DXUYQs8Nne9qhAAPA9I1EdZojpxbY/zH6bu4tlA6fmRI5CdvK1ag=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796391348; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=f3jKS+b1hPvChVdwpbSIZt6AV/QGrtCZy1KbIBgucp4=; 
	b=l68qRp8U0lSRts2Tt5tkDoEkHEnP6yGEQqze1hB28Dq0nbt5rHIIP7xtmBJNHj6fiv0HifxWNEhtIPYMIpVSISN/pIh6JM6f5kJSczmdqFahjrUDtzx0nXzYBq3ENvEgRRy0K920re7J19JW4ZeL1dJC75y5ygiqlxLw3cJQyqI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=URRWiwLPKvvwN2+/jx679fOVQxDUF/oQ9WdBPMde/Ms/6ZRaixioFx2afMWmpQAy4rjpPg4qqq3j9p2+tybf08OYMUHT3xCvbynznh0DvqDdYqDLc18X6SyEKQVFkJ63WsvZrIF4oOxzPRqYsD2Vzk+fE0vxFpwxJi380Fdrmu5hF6ed2prQ72nPHAfDho4Rry6P1USJLFPbKjqsTHJU7OW35HDP9mp2dq8fToliMglEc9LHRsMCS+q9hPPCR19zZVuI9+nnJaGSXAaVrwOmPJEd522HHrbN1YUbtKedqhvxDQ9vdAUQxmTAstWdXV4g6rM5aFzXp6UwGq5A+QsVAA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=f3jKS+b1hPvChVdwpbSIZt6AV/QGrtCZy1KbIBgucp4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796391344681945.1221433631108;
	Fri, 4 Dec 2026 05:35:44 -0800 (PST)
Message-ID: <4f7aa869e791ec25a223a4aa8df028ddbb0f63aa.camel@rong.moe>
Subject: Re: [PATCH 04/13] platform/x86: lenovo: think-lmi: store
 attributes as linked list
From: Rong Zhang <i@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: derekjohn.clark@gmail.com, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, 	platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204022032.3074618-5-mpearson-lenovo@squebb.ca>
References: <mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-5-mpearson-lenovo@squebb.ca>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:30:31 +0800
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
> Use a linked list for storing attributes instead of a fixed array.
>=20
> Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> ---
>  drivers/platform/x86/lenovo/think-lmi.c | 55 +++++++++++--------------
>  drivers/platform/x86/lenovo/think-lmi.h |  3 +-
>  2 files changed, 25 insertions(+), 33 deletions(-)
>=20
> diff --git a/drivers/platform/x86/lenovo/think-lmi.c b/drivers/platform/x=
86/lenovo/think-lmi.c
> index 6580b1401f01..7a24985882ea 100644
> --- a/drivers/platform/x86/lenovo/think-lmi.c
> +++ b/drivers/platform/x86/lenovo/think-lmi.c
> @@ -1249,6 +1249,7 @@ static void tlmi_attr_setting_release(struct kobjec=
t *kobj)
>  {
>  =09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> =20
> +=09list_del(&setting->node);

I guess you need a scoped_guard() or lockdep_assert_held() for it, but is
it useful to keep the list in the first place? It seems that no one
touches it once probe finishes.

Thanks,
Rong

>  =09kfree(setting->name);
>  =09kfree(setting->display_name);
>  =09kfree(setting->possible_values);
> @@ -1440,14 +1441,14 @@ static struct kobj_attribute debug_cmd =3D __ATTR=
_WO(debug_cmd);
> =20
>  /* ---- Initialisation -------------------------------------------------=
-------- */
>  /* Utility function to free record when not in the attribute_kset list *=
/
> -static void tlmi_free_attr_record(int i)
> +static void tlmi_free_attr_record(struct tlmi_attr_setting *attr)
>  {
> -=09kfree(tlmi_priv.setting[i]->name);
> -=09kfree(tlmi_priv.setting[i]->display_name);
> -=09kfree(tlmi_priv.setting[i]->possible_values);
> -=09kfree(tlmi_priv.setting[i]->current_value);
> -=09kfree(tlmi_priv.setting[i]);
> -=09tlmi_priv.setting[i] =3D NULL;
> +=09list_del(&attr->node);
> +=09kfree(attr->name);
> +=09kfree(attr->display_name);
> +=09kfree(attr->possible_values);
> +=09kfree(attr->current_value);
> +=09kfree(attr);
>  }
> =20
>  static void tlmi_release_attr(void)
> @@ -1465,8 +1466,6 @@ static void tlmi_release_attr(void)
>  =09=09kobject_put(pos);
> =20
>  =09kset_unregister(tlmi_priv.attribute_kset);
> -=09/* Clear up settings array */
> -=09memset(tlmi_priv.setting, 0, sizeof(tlmi_priv.setting));
> =20
>  =09/* Free up any saved signatures */
>  =09if (tlmi_priv.pwd_admin) {
> @@ -1505,7 +1504,8 @@ static int tlmi_validate_setting_name(struct kset *=
attribute_kset, char *name)
> =20
>  static int tlmi_sysfs_init(void)
>  {
> -=09int i, ret =3D 0, auth_ret =3D 0;
> +=09struct tlmi_attr_setting *attr, *na;
> +=09int ret =3D 0, auth_ret =3D 0;
> =20
>  =09guard(mutex)(&tlmi_mutex);
>  =09tlmi_priv.class_dev =3D device_create(&firmware_attributes_class, NUL=
L, MKDEV(0, 0),
> @@ -1530,29 +1530,25 @@ static int tlmi_sysfs_init(void)
>  =09=09goto fail_device_created;
>  =09}
> =20
> -=09for (i =3D 0; i < TLMI_SETTINGS_COUNT; i++) {
> -=09=09/* Check if index is a valid setting - skip if it isn't */
> -=09=09if (!tlmi_priv.setting[i])
> -=09=09=09continue;
> -
> +=09list_for_each_entry_safe(attr, na, &tlmi_priv.settings, node) {
>  =09=09if (ret) { /* We had a critical failure. Just clean up */
> -=09=09=09tlmi_free_attr_record(i);
> +=09=09=09tlmi_free_attr_record(attr);
>  =09=09=09continue;
>  =09=09}
> =20
>  =09=09/* check for duplicate or reserved values */
>  =09=09if (tlmi_validate_setting_name(tlmi_priv.attribute_kset,
> -=09=09=09=09=09       tlmi_priv.setting[i]->display_name) < 0) {
> -=09=09=09tlmi_free_attr_record(i);
> +=09=09=09=09=09       attr->display_name) < 0) {
> +=09=09=09tlmi_free_attr_record(attr);
>  =09=09=09continue;
>  =09=09}
> =20
>  =09=09/* Build attribute */
> -=09=09tlmi_priv.setting[i]->kobj.kset =3D tlmi_priv.attribute_kset;
> -=09=09ret =3D kobject_init_and_add(&tlmi_priv.setting[i]->kobj, &tlmi_at=
tr_setting_ktype,
> -=09=09=09=09=09   NULL, "%s", tlmi_priv.setting[i]->display_name);
> +=09=09attr->kobj.kset =3D tlmi_priv.attribute_kset;
> +=09=09ret =3D kobject_init_and_add(&attr->kobj, &tlmi_attr_setting_ktype=
,
> +=09=09=09=09=09   NULL, "%s", attr->display_name);
>  =09=09if (ret) {
> -=09=09=09kobject_put(&tlmi_priv.setting[i]->kobj);
> +=09=09=09kobject_put(&attr->kobj);
>  =09=09=09continue; /* use loop to clear remaining items */
>  =09=09}
>  =09}
> @@ -1664,6 +1660,7 @@ static struct tlmi_pwd_setting *tlmi_create_auth(co=
nst char *pwd_type,
> =20
>  static int tlmi_analyze(struct wmi_device *wdev)
>  {
> +=09struct tlmi_attr_setting *attr, *na;
>  =09int i, ret;
> =20
>  =09if (wmi_has_guid(LENOVO_SET_BIOS_SETTINGS_GUID) &&
> @@ -1699,6 +1696,7 @@ static int tlmi_analyze(struct wmi_device *wdev)
>  =09=09pr_info("ThinkCenter modified support being used\n");
>  =09}
> =20
> +=09INIT_LIST_HEAD(&tlmi_priv.settings);
>  =09/*
>  =09 * Try to find the number of valid settings of this machine
>  =09 * and use it to create sysfs attributes.
> @@ -1804,7 +1802,7 @@ static int tlmi_analyze(struct wmi_device *wdev)
>  =09=09if (setting->possible_values)
>  =09=09=09strreplace(setting->possible_values, ',', ';');
> =20
> -=09=09tlmi_priv.setting[i] =3D setting;
> +=09=09list_add_tail(&setting->node, &tlmi_priv.settings);
>  =09=09kfree(item);
>  =09}
> =20
> @@ -1890,15 +1888,8 @@ static int tlmi_analyze(struct wmi_device *wdev)
>  =09return 0;
> =20
>  fail_clear_attr:
> -=09for (i =3D 0; i < TLMI_SETTINGS_COUNT; ++i) {
> -=09=09if (tlmi_priv.setting[i]) {
> -=09=09=09kfree(tlmi_priv.setting[i]->name);
> -=09=09=09kfree(tlmi_priv.setting[i]->display_name);
> -=09=09=09kfree(tlmi_priv.setting[i]->possible_values);
> -=09=09=09kfree(tlmi_priv.setting[i]->current_value);
> -=09=09=09kfree(tlmi_priv.setting[i]);
> -=09=09}
> -=09}
> +=09list_for_each_entry_safe(attr, na, &tlmi_priv.settings, node)
> +=09=09tlmi_free_attr_record(attr);
>  =09kfree(tlmi_priv.pwd_admin);
>  =09kfree(tlmi_priv.pwd_power);
>  =09kfree(tlmi_priv.pwd_system);
> diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x=
86/lenovo/think-lmi.h
> index 54d5c3b8233e..d0d8428ee440 100644
> --- a/drivers/platform/x86/lenovo/think-lmi.h
> +++ b/drivers/platform/x86/lenovo/think-lmi.h
> @@ -100,6 +100,7 @@ struct tlmi_pwd_setting {
>  struct tlmi_attr_setting {
>  =09struct kobject kobj;
>  =09struct wmi_device *wdev;
> +=09struct list_head node;
>  =09int index;
>  =09char *name;
>  =09char *display_name;
> @@ -123,7 +124,7 @@ struct think_lmi {
>  =09bool reboot_required;
>  =09bool thinkcenter_mode;
> =20
> -=09struct tlmi_attr_setting *setting[TLMI_SETTINGS_COUNT];
> +=09struct list_head settings;
>  =09struct device *class_dev;
>  =09struct kset *attribute_kset;
>  =09struct kset *authentication_kset;
