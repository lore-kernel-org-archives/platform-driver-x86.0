Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391219;
	b=Y7V3MDzKvI3dU1HMuN6rLJBVyizxpJqZUMmh6gDl5nToaK3IxNmOJFVPFWaVil7K9O1q
	 bpd9D2+gdm3kV1W6Q0hAgDosUZBam1Md/2jkoG/+1va+wYXkzbv8BN3zGuYDtQaS5YySU
	 rbIXwh+GYuTlqUHRZxhIQ3vrUrlkPlUHjhy6pK5pCVT7d6chGcV/q0teg6PNW6+9oSE/z
	 kvP0iRZjSRd3VvTAQzAUOVbF7+0fc66SfgsydcIFn6VM6E8YntPrv05jy9pF0Op/TODTw
	 InAJBu2O69KRIwCIAYsU+azpQNghJS5XVfR8YsJfplNSIQkxBnHboEILb/o388vy1qA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391219;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=HDp4sRhqE6eo7ProSVxZdLe6jIW7fQQ1pin/B08PmMs=;
	b=bu/bU1as1nxNw4dxxepfURpT4hmpOK8SeRG958zWlizPa8W9TIL/8S4FsUvgzvgMq/wI
	 1yeFsWc1xcyq+EzzYLNCXvPWq1w+TE51hMfCo8Nd5/Fk00tTe/DwO1xDHX1A3d/lgGDLj
	 m9tbTj1HknV//XCcnXUUWX7qFCmEI1dHKpJRBlzM5k7XLjAecoK8xtCdFeqmfALELFfmF
	 8U182zA0D6OjdTtgaGYhpTSb9/q2Md3UEiNKuqnZIXs03vxZsNbgTaISLGGBRsyNdQoJN
	 GQprhiKBZKKJc9hP/zhli7IZxpS2mLhyQyjr3WMgtr11wbO9LkAnMfqROC+Nz2gMZMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=UavyaQ7W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFDC606A322;
	Fri,  4 Dec 2026 13:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFDC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=UavyaQ7W
ARC-Seal: i=1; a=rsa-sha256; t=1796391211; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=NJfBsffEH9i7Zf5ok8kGwXjmqlFOakNM8KnGXzXn6JUt/0goyP26wifV9LVHRTb3EKbaAYhxPdLe+0ir0CkHQOBl0OqGf4k0Tjz4N5CL+0koo6h9kdlhiKxItNcXBoSQcUDQGjZ+4TYun1o6QEUMm70fIs8IsErLiTnr0WlJAQQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796391211; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=HDp4sRhqE6eo7ProSVxZdLe6jIW7fQQ1pin/B08PmMs=; 
	b=CHLhZbRFrgpQxNaNqxpeTGGsiJolqizynaTXLd+QL7mF/mmnftaKwY0gTmKGh7/hYfS98uoDqO2BbzpRP5xMjP9FAKDce8QBGiKI5RFPIrYZrnbgDrKM0Wq2MGKOmcCD9bCDMAQ91dQxC5ONHM2o94JH+Fm6Er8j1T51y8Jy/7Q=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=UavyaQ7WAhaDNiF/gNaUdgNSK7e4xSPiW0Jj1ruqoNKX07jZXRx1B6fZAV9Mryiz3WjQWKXLL80T+CxXk98gP0/OR0CFE9G98WRkfPMWJuHU3M1FrIV88FCG2aIWORqTQjTqUMRw3X7EDBSmrLdR7kgG9IfItKdlxGyb2+OyYfhguRymtb3bGUZKho+WYdqomKHyVbwab7Rt2orhDd4JzUPsjB93LRbkoibMIc5kdTwP8p7K3daLrgBtu7YkkzgBPUIaioPXdBUF09veFj5YVj+3smNzcfbF92CAIZKZ8rY9s3EonlxByAOhi5gA2Z5n5TTRTBKHaY1+KKJNRZD9oQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=HDp4sRhqE6eo7ProSVxZdLe6jIW7fQQ1pin/B08PmMs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796391209965469.3525133850055;
	Fri, 4 Dec 2026 05:33:29 -0800 (PST)
Message-ID: <e72ebb9d2acdc44a63249ad2588a097d69cf69c2.camel@rong.moe>
Subject: Re: [PATCH 03/13] platform/x86: lenovo: think-lmi: cache current
 value at init
From: Rong Zhang <i@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: derekjohn.clark@gmail.com, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, 	platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204022032.3074618-4-mpearson-lenovo@squebb.ca>
References: <mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-4-mpearson-lenovo@squebb.ca>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:28:20 +0800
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
> When we read in current BIOS setting at init, cache it then to avoid
> having to process it later, as it doesn't change.
>=20
> This does introduce a couple of changes in behaviour:
>=20
>  - If the attribute value is changed we modify the cached value to show
> what was set. Previously this would have read back the value - which
> would have been wrong, so this should be an improvement.
>=20
>  - Previously a malformed attribute (invalid name or value) would have
> been registered, whereas now it is skipped. It is better not to show
> invalid entries
>=20
> During code review it picked up that if attributes are cleared the
> setting pointer could be leaked with a driver re-probe.
>=20
> Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> ---
>  drivers/platform/x86/lenovo/think-lmi.c | 67 ++++++++++++++++---------
>  drivers/platform/x86/lenovo/think-lmi.h |  1 +
>  2 files changed, 43 insertions(+), 25 deletions(-)
>=20
> diff --git a/drivers/platform/x86/lenovo/think-lmi.c b/drivers/platform/x=
86/lenovo/think-lmi.c
> index 63ea212b4bda..6580b1401f01 100644
> --- a/drivers/platform/x86/lenovo/think-lmi.c
> +++ b/drivers/platform/x86/lenovo/think-lmi.c
> @@ -1047,25 +1047,11 @@ static ssize_t display_name_show(struct kobject *=
kobj, struct kobj_attribute *at
>  static ssize_t current_value_show(struct kobject *kobj, struct kobj_attr=
ibute *attr, char *buf)
>  {
>  =09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> -=09char *item, *value;
> -=09int ret;
> -
> -=09ret =3D tlmi_setting(setting->wdev, setting->index, &item);
> -=09if (ret)
> -=09=09return ret;
> =20
> -=09/* validate and split from `item,value` -> `value` */
> -=09value =3D strpbrk(item, ",");
> -=09if (!value || value =3D=3D item || !strlen(value + 1))
> -=09=09ret =3D -EINVAL;
> -=09else {
> -=09=09/* On Workstations remove the Options part after the value */
> -=09=09strreplace(value, ';', '\0');
> -=09=09ret =3D sysfs_emit(buf, "%s\n", value + 1);
> -=09}
> -=09kfree(item);
> -
> -=09return ret;
> +=09guard(mutex)(&tlmi_mutex);
> +=09if (!setting->current_value)
> +=09=09return sysfs_emit(buf, "unknown\n");
> +=09return sysfs_emit(buf, "%s\n", setting->current_value);
>  }
> =20
>  static ssize_t possible_values_show(struct kobject *kobj, struct kobj_at=
tribute *attr, char *buf)
> @@ -1204,8 +1190,16 @@ static ssize_t current_value_store(struct kobject =
*kobj,
>  =09=09=09=09ret =3D tlmi_save_bios_settings("");
>  =09=09}
>  =09}
> -=09if (!ret && !tlmi_priv.pending_changes) {
> -=09=09tlmi_priv.pending_changes =3D true;
> +=09if (!ret) {
> +=09=09char *s;
> +
> +=09=09if (!tlmi_priv.pending_changes)

Is the `if' doing anything? Overriding true with true is idempotent.

> +=09=09=09tlmi_priv.pending_changes =3D true;
> +=09=09/* Update setting so read back shows correctly */
> +=09=09s =3D kstrdup(new_setting, GFP_KERNEL);
> +=09=09kfree(setting->current_value);
> +=09=09/* if kstrdup fails, show will handle null value */
> +=09=09setting->current_value =3D s;

Since new_setting is going to be freed later, i.e., no one else will use
it, why not assign it to setting->current_value directly?

Hint: adopt __free() and guard(), and then no_free_ptr() is here to help
you.

>  =09=09/* let userland know it may need to check reboot pending again */
>  =09=09kobject_uevent(&tlmi_priv.class_dev->kobj, KOBJ_CHANGE);

What's the intent here? Notify on every successful write or only on
tlmi_priv.pending_changes flip?

Thanks,
Rong

>  =09}
> @@ -1258,6 +1252,7 @@ static void tlmi_attr_setting_release(struct kobjec=
t *kobj)
>  =09kfree(setting->name);
>  =09kfree(setting->display_name);
>  =09kfree(setting->possible_values);
> +=09kfree(setting->current_value);
>  =09kfree(setting);
>  }
> =20
> @@ -1450,6 +1445,7 @@ static void tlmi_free_attr_record(int i)
>  =09kfree(tlmi_priv.setting[i]->name);
>  =09kfree(tlmi_priv.setting[i]->display_name);
>  =09kfree(tlmi_priv.setting[i]->possible_values);
> +=09kfree(tlmi_priv.setting[i]->current_value);
>  =09kfree(tlmi_priv.setting[i]);
>  =09tlmi_priv.setting[i] =3D NULL;
>  }
> @@ -1469,6 +1465,8 @@ static void tlmi_release_attr(void)
>  =09=09kobject_put(pos);
> =20
>  =09kset_unregister(tlmi_priv.attribute_kset);
> +=09/* Clear up settings array */
> +=09memset(tlmi_priv.setting, 0, sizeof(tlmi_priv.setting));
> =20
>  =09/* Free up any saved signatures */
>  =09if (tlmi_priv.pwd_admin) {
> @@ -1707,9 +1705,8 @@ static int tlmi_analyze(struct wmi_device *wdev)
>  =09 */
>  =09for (i =3D 0; i < TLMI_SETTINGS_COUNT; ++i) {
>  =09=09struct tlmi_attr_setting *setting;
> -=09=09char *item =3D NULL;
> +=09=09char *item =3D NULL, *value;
> =20
> -=09=09tlmi_priv.setting[i] =3D NULL;
>  =09=09ret =3D tlmi_setting(wdev, i, &item);
>  =09=09if (ret)
>  =09=09=09break;
> @@ -1720,9 +1717,6 @@ static int tlmi_analyze(struct wmi_device *wdev)
>  =09=09=09continue;
>  =09=09}
> =20
> -=09=09/* Remove the value part */
> -=09=09strreplace(item, ',', '\0');
> -
>  =09=09/* Create a setting entry */
>  =09=09setting =3D kzalloc_obj(*setting);
>  =09=09if (!setting) {
> @@ -1733,10 +1727,31 @@ static int tlmi_analyze(struct wmi_device *wdev)
>  =09=09setting->wdev =3D wdev;
>  =09=09setting->index =3D i;
> =20
> +=09=09/* validate and split from `item,value` -> `value` */
> +=09=09value =3D strpbrk(item, ",");
> +=09=09if (!value || value =3D=3D item || !strlen(value + 1)) {
> +=09=09=09pr_info("Incorrectly formed attribute %s\n", item);
> +=09=09=09kfree(item);
> +=09=09=09kfree(setting);
> +=09=09=09continue;
> +=09=09}
> +
> +=09=09/* On Workstations remove the Options part after the value */
> +=09=09strreplace(value, ';', '\0');
> +=09=09setting->current_value =3D kstrdup(value + 1, GFP_KERNEL);
> +=09=09if (!setting->current_value) {
> +=09=09=09ret =3D -ENOMEM;
> +=09=09=09kfree(item);
> +=09=09=09kfree(setting);
> +=09=09=09goto fail_clear_attr;
> +=09=09}
> +
> +=09=09strreplace(item, ',', '\0'); /* Remove the value part */
>  =09=09setting->name =3D kstrdup(item, GFP_KERNEL);
>  =09=09if (!setting->name) {
>  =09=09=09ret =3D -ENOMEM;
>  =09=09=09kfree(item);
> +=09=09=09kfree(setting->current_value);
>  =09=09=09kfree(setting);
>  =09=09=09goto fail_clear_attr;
>  =09=09}
> @@ -1748,6 +1763,7 @@ static int tlmi_analyze(struct wmi_device *wdev)
>  =09=09=09ret =3D -ENOMEM;
>  =09=09=09kfree(item);
>  =09=09=09kfree(setting->name);
> +=09=09=09kfree(setting->current_value);
>  =09=09=09kfree(setting);
>  =09=09=09goto fail_clear_attr;
>  =09=09}
> @@ -1879,6 +1895,7 @@ static int tlmi_analyze(struct wmi_device *wdev)
>  =09=09=09kfree(tlmi_priv.setting[i]->name);
>  =09=09=09kfree(tlmi_priv.setting[i]->display_name);
>  =09=09=09kfree(tlmi_priv.setting[i]->possible_values);
> +=09=09=09kfree(tlmi_priv.setting[i]->current_value);
>  =09=09=09kfree(tlmi_priv.setting[i]);
>  =09=09}
>  =09}
> diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x=
86/lenovo/think-lmi.h
> index 8ced29253f40..54d5c3b8233e 100644
> --- a/drivers/platform/x86/lenovo/think-lmi.h
> +++ b/drivers/platform/x86/lenovo/think-lmi.h
> @@ -104,6 +104,7 @@ struct tlmi_attr_setting {
>  =09char *name;
>  =09char *display_name;
>  =09char *possible_values;
> +=09char *current_value;
>  };
> =20
>  struct think_lmi {
