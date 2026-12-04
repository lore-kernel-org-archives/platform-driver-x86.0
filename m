Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796404127;
	b=fWX1iZzNTs14SxsLQgv6S1zVk0Il7AYrgTbE331uL175HmGXBWoWRVMYWheYLLJnqpFr
	 MgtFSlVJV0QSTdeWTYCYRhUzFvuwgw4Yxkno6i5RUyfZt/ctsOQ/a6h51bQE9CsK0ISrd
	 kGm55Y1I0svxrDjzppixKpB54X57Pja8EuUts/sBiTIN5xPU9wzHc+TuR3p/qQrywkqyr
	 NZfQPsK+xOAAGZVVwGlR+I78thwmNw2kfEK4hOIUNoSFXZLRrQkBRJLFwSfwCVkUVLBcC
	 VxAooqXNa41n88oPff+0cpgJPUXEyKaiax+VNKVQ7G9o9Ahb2CtNfhctJt9PCvOPG8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404127;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=9ydWvbOE5BI3fHanYnOIqIxow2GSEZs44IyRIfIaxy4=;
	b=YWwZMcROpqg7uVsmQuSmyKkSSgOlTqYUB7iYYkPiNY8U+6OueybwEJY2NH8LhZRHGQZ3
	 ssc7hopFHmHGzN5gpH7HUju31i4g9f6qMsRk4y/JBEnsqEpaM08VKuA39aRwUkBN0WkhD
	 Dhtsx12gNqlbC6NGNEQ3xk/oqR1C4cVnpcDLtEIx2AGe9se9wU6sYm6ANJCnYCWC5VMWf
	 yLcyrJJV8CSbcRsnYTBCqrh44M+n6rV5U39Ak3TkoaQV3y+xX/YYa9uNGUTdli1TkqMTw
	 47XdmiYIs16qq+PFcCOKvCTM3S84ViWnCm+J3aAs02mq7BU1liQCOHjjyeSnMRYzGow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=eOJxGcYy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B540606A335;
	Fri,  4 Dec 2026 17:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B540606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=eOJxGcYy
ARC-Seal: i=1; a=rsa-sha256; t=1796404080; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=IqVbb1zyYrFvblxTzp524h7pyP6Su/Q/PlK8MnBLI5XBKfuVJd8F1Yh6hcB3PViGlQfAOOsPvfJMKqzTIC0hXg9y0vbto4+czK62ppp2oqYANF6K8HMjHw/0DRd5EUL1yMel9NZOyHdsfW/Id/D64kzH8dgv7brRrk59FOeNj68=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796404080; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=9ydWvbOE5BI3fHanYnOIqIxow2GSEZs44IyRIfIaxy4=; 
	b=ZpetgpKrmAn32eS6numeHlyyo8XXhXTtEhdINKAcctNHkORtsnNZTTNcxkP9GSsbQ9O6cNbDnjzsWTsS2BZ84MO05+1ZsCKbQBUEoXVysKNFZOC05d4Zjr4UyCrYtRkIo5PxJROQAwqSXC44azQnALNz1T66TAKSq/KNiwDVWB8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=eOJxGcYyIo5Yav7qz2Mq43mDukXoIjlgkr+Bk+DiY7lGgeHOzN6EnJtPhlBxw5toazsHcto8te63UFVHomw81iayuyXyzrCWgfB9WpxxnleZ/PZLhHBh8hVk1J1TAZSZ65YFl1aY1/xsmV3UNnwfAEEWEUIEF9Ws7k6R2i7wgLjhq/Qrea669g5X+lp4x1rcMJXc5gHmcpIdKP5MhFyFMW/Fe2kKazKEjeZsBCtWG1mPflIqVwcv4UpOXCz5XeaOGxTc8/saQy27OiqsgxOF8jEe0X+vC1fLe8dUsZz5F93D94QOJ+YnnXjWT1PHdDvjZHf6L+pp0sHxCv2wz8zg+Q==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=9ydWvbOE5BI3fHanYnOIqIxow2GSEZs44IyRIfIaxy4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179640407733644.260653949232506;
	Fri, 4 Dec 2026 09:07:57 -0800 (PST)
Message-ID: <8b215361be8d7555e8f887b45808e95b12b075e1.camel@rong.moe>
Subject: Re: [PATCH 06/13] platform/x86: lenovo: tlmi: Add BIOS attributes
 sysfs entries
From: Rong Zhang <i@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>, Hans de Goede
	 <hansg@kernel.org>, Ilpo =?ISO-8859-1?Q?J=E4rvinen?=
	 <ilpo.jarvinen@linux.intel.com>, "platform-driver-x86@vger.kernel.org"
	 <platform-driver-x86@vger.kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <c7cf1c6f-bf62-45f3-806b-6f4cb6cd6a35@app.fastmail.com>
References: <mpearson-lenovo@squebb.ca>
	 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
	 <20261204022032.3074618-7-mpearson-lenovo@squebb.ca>
	 <cf568550a9d43376c3a004d4c55aaeabff6b4639.camel@rong.moe>
	 <c7cf1c6f-bf62-45f3-806b-6f4cb6cd6a35@app.fastmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 01:02:50 +0800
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

On Fri, 2026-12-04 at 10:41 -0500, Mark Pearson wrote:
>=20
> On Fri, Dec 4, 2026, at 8:44 AM, Rong Zhang wrote:
> > Hi Mark,
> >=20
> > On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
> > > Implement the sysfs entries for the attribute settings, along with th=
e
> > > ability to modify and query them.
> > >=20
> > > Implement the save_settings and pending_reboot sysfs entries.
> > >=20
> > > Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> > > ---
> > >  drivers/platform/x86/lenovo/think-lmi.h   |   1 +
> > >  drivers/platform/x86/lenovo/tlmi-attr.c   |   4 +-
> > >  drivers/platform/x86/lenovo/tlmi-config.c | 362 ++++++++++++++++++++=
++
> > >  3 files changed, 366 insertions(+), 1 deletion(-)
> > >=20
> > > diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platfo=
rm/x86/lenovo/think-lmi.h
> > > index 82f3644b9089..07a235b3a886 100644
> > > --- a/drivers/platform/x86/lenovo/think-lmi.h
> > > +++ b/drivers/platform/x86/lenovo/think-lmi.h
> > > @@ -148,5 +148,6 @@ struct think_lmi {
> > >  /* Used by tlmi to sync the different sub-drivers */
> > >  struct component_match;
> > >  void tlmi_attr_match_add(struct device *master, struct component_mat=
ch **matchptr);
> > > +void tlmi_attr_release_setting(struct tlmi_attr_setting *setting);
> > > =20
> > >  #endif /* !_THINK_LMI_H_ */
> > > diff --git a/drivers/platform/x86/lenovo/tlmi-attr.c b/drivers/platfo=
rm/x86/lenovo/tlmi-attr.c
> > > index 04c2ecf5053b..8818010a45cd 100644
> > > --- a/drivers/platform/x86/lenovo/tlmi-attr.c
> > > +++ b/drivers/platform/x86/lenovo/tlmi-attr.c
> > > @@ -21,7 +21,7 @@
> > >  #include <linux/wmi.h>
> > >  #include "think-lmi.h"
> > > =20
> > > -static void tlmi_attr_release_setting(struct tlmi_attr_setting *sett=
ing)
> > > +void tlmi_attr_release_setting(struct tlmi_attr_setting *setting)
> >=20
> > This was introduced by the previous patch. Please avoid unnecessary bac=
k-
> > and-forth changes.
> >=20
> Sure. The change is just because in this patch tlmi-config needs to use t=
hat function - hence the change, but not a problem
>=20
> > >  {
> > >  =09if (setting) {
> > >  =09=09list_del(&setting->node);
> > > @@ -33,6 +33,7 @@ static void tlmi_attr_release_setting(struct tlmi_a=
ttr_setting *setting)
> > >  =09=09kfree(setting);
> > >  =09}
> > >  }
> > > +EXPORT_SYMBOL_NS_GPL(tlmi_attr_release_setting, "TLMI-ATTR");
> > > =20
> > >  #define ATTRDATA_ENTRIES 8 /*number of entries returned from BIOS */
> > > =20
> > > @@ -157,6 +158,7 @@ static void tlmi_attr_component_unbind(struct dev=
ice *attr_dev, struct device *c
> > >  =09struct tlmi_attr_setting *attr, *na;
> > >  =09struct think_lmi *td =3D d;
> > > =20
> > > +=09/* This should not be needed - but make sure settings list is cle=
ar */
> > >  =09list_for_each_entry_safe(attr, na, &td->settings, node)
> > >  =09=09tlmi_attr_release_setting(attr);
> > >  }
> > > diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/plat=
form/x86/lenovo/tlmi-config.c
> > > index 9f57b0ba8dc5..ef5efae2e395 100644
> > > --- a/drivers/platform/x86/lenovo/tlmi-config.c
> > > +++ b/drivers/platform/x86/lenovo/tlmi-config.c
> > > @@ -18,6 +18,7 @@
> > >  #include <linux/mutex.h>
> > >  #include <linux/mutex_types.h>
> > >  #include <linux/stddef.h>
> > > +#include <linux/string_helpers.h>
> > >  #include <linux/types.h>
> > >  #include <linux/wmi.h>
> > >  #include "think-lmi.h"
> > > @@ -28,6 +29,359 @@
> > >  #define SET_ID          1
> > >  #define SAVE_ID         2
> > > =20
> > > +static DEFINE_MUTEX(tlmi_config_lock);
> > > +
> > > +/* ---- Helper functions---- */
> > > +
> > > +static ssize_t tlmi_populate_string_buffer(char *buffer, size_t buff=
er_len, const char *str)
> > > +{
> > > +=09struct wmi_string *wmistr =3D (struct wmi_string *)buffer;
> > > +=09u16 len;
> > > +=09int ret;
> > > +
> > > +=09if (!str || !buffer)
> > > +=09=09return -EINVAL;
> > > +
> > > +=09ret =3D wmi_string_from_utf8s((struct wmi_string *)buffer, buffer=
_len, str, strlen(str));
> >=20
> > Use wmistr you introduced above.
> >=20
> > Passing buffer_len is incorrect, see also
> > drivers/platform/wmi/tests/string_kunit.c for examples.
> >=20
> This function gave me so many headaches. Thanks for the pointers.
>=20
> > > +=09if (ret < 0)
> > > +=09=09return ret;
> > > +
> > > +=09len =3D le16_to_cpu(wmistr->length);
> > > +=09wmistr->length =3D cpu_to_le16(len - 2); /* Remove the extra null=
 added */
> > > +=09return len; /* minus extra null and + the length field */
> > > +}
> > > +
> > > +/* Send request to BIOS and scan return buffer for error codes */
> > > +static int tlmi_request(struct wmi_device *wdev, u8 instance, u32 me=
thod_id,
> > > +=09=09=09struct wmi_buffer *wmibuf)
> > > +{
> > > +=09struct wmi_buffer wmibuf_return =3D {0, NULL};
> >=20
> > =3D {};
>=20
> ack
>=20
> >=20
> > > +=09char errstr[32];
> > > +=09int ret;
> > > +
> > > +=09ret =3D wmidev_invoke_method(wdev, instance, method_id, wmibuf, &=
wmibuf_return,
> > > +=09=09=09=09   sizeof(struct wmi_string));
> > > +=09if (!ret && wmibuf_return.data) {
> > > +=09=09/* extract error string */
> > > +=09=09if (wmibuf_return.length < 2 || wmibuf_return.length > sizeof(=
errstr) * 2)
> >=20
> > The buffer's length contains the wmi_string's length field, why not
> > subtract it? And you didn't check the wmi_string's validity.
> >=20
> Not following this one I'm afraid - but I assume it's the same as what sa=
shiko has highlighted? Let me know if you mean something different to sashi=
ko.

Yeah, I meant the same.

>=20
> > > +=09=09=09ret =3D -EINVAL;
> > > +=09=09else
> > > +=09=09=09ret =3D wmi_string_to_utf8s((struct wmi_string *)wmibuf_ret=
urn.data, errstr,
> > > +=09=09=09=09=09=09  sizeof(errstr));
> > > +=09=09kfree(wmibuf_return.data);
> >=20
> > Why not:
> >=20
> > =09if (...)
> > =09=09return -EINVAL;
> >=20
> > =09struct wmi_string *wmistr __free(kfree) =3D wmibuf_return.data;
> >=20
> > =09ret =3D wmi_string_to_utf8s();
> >=20
> Ack - that does look better
>=20
> > > +=09=09if (ret < 0)
> > > +=09=09=09return ret;
> > > +
> > > +=09=09if (!strcmp("Success", errstr))
> > > +=09=09=09return 0;
> > > +=09=09else if (!strcmp("Not Supported", errstr))
> > > +=09=09=09return -EOPNOTSUPP;
> > > +=09=09else if (!strcmp("Invalid Parameter", errstr))
> > > +=09=09=09return -EINVAL;
> > > +=09=09else if (!strcmp("Access Denied", errstr))
> > > +=09=09=09return -EACCES;
> > > +=09=09else if (!strcmp("System Busy", errstr))
> > > +=09=09=09return -EBUSY;
> > > +=09=09else if (!strcmp("System Locked", errstr))
> > > +=09=09=09return -EACCES;
> > > +=09=09dev_warn(&wdev->dev, "Unknown error condition %s\n", errstr);
> > > +=09=09return -EIO;
> >=20
> > -EPROTO?
> >=20
> Ack - that's nicer
>=20
> > > +=09}
> > > +=09return ret;
> > > +}
> > > +
> > > +static ssize_t common_type_show(char *possible_values, char *buf)
> > > +{
> > > +=09if (possible_values) {
> > > +=09=09/* Figure out what setting type is as BIOS does not return thi=
s */
> > > +=09=09if (strchr(possible_values, ';'))
> > > +=09=09=09return sysfs_emit(buf, "enumeration\n");
> > > +=09}
> > > +=09/* Anything else is going to be a string */
> > > +=09return sysfs_emit(buf, "string\n");
> > > +}
> > > +
> > > +static ssize_t common_current_value_store(char *name, const char *bu=
f, int wmi_id,
> >=20
> > `name' should be const char * if you are not intended to manipulate it.
> >=20
> > > +=09=09=09=09=09  struct think_lmi *td)
> > > +{
> > > +=09char *new_setting __free(kfree) =3D NULL;
> > > +=09char *wmidata __free(kfree) =3D NULL;
> >=20
> > Move them to where the resources are allocated.
> >=20
> > > +=09size_t namelen, valuelen;
> > > +=09struct wmi_buffer wmibuf;
> > > +=09char *start;
> > > +=09int ix =3D 0;
> > > +
> > > +=09/* If a save has been done then a reboot is needed */
> > > +=09if (td->reboot_required)
> > > +=09=09return -EPERM;
> > > +
> > > +=09/* Strip out CR if one is present */
> >=20
> > \n is LF.
> >=20
> > > +=09new_setting =3D kstrdup_and_replace(buf, '\n', '\0', GFP_KERNEL);
> > > +=09if (!new_setting)
> > > +=09=09return -ENOMEM;
> >=20
> > I am not in favor of the idea of abusing kstrdup_and_replace(), because=
:
> >=20
> > - Only the trailing LF should be stripped
> > - You don't take the advantage of the sysfs buffer size
> >=20
> > I'd suggest:
> >=20
> > =09if (size && buf[size - 1] =3D=3D '\n')
> > =09=09size -=3D 1;
> > =09if (!size)
> > =09=09return -EINVAL;
> >=20
> > =09char *new_setting __free(kfree) =3D kmemdup_nul(buf, size, GFP_KERNE=
L);
> >=20
> > If LF in between is not allowed, please return -EINVAL instead of
> > silently clipping the string.
> >=20
>=20
> Funnily enough this bit is borrowed directly from think-lmi.=C2=A0It's pr=
obably not needed here as the FW teams are giving much cleaner strings now.=
..but seemed sensible to keep it just in case.

"the FW teams are giving much cleaner strings"

But the string here is given by userspace, isn't it?

>=20
> Personally I prefer the original but I don't feel strongly about it.

Basically the issue is about the inconsistency of the comment ("Strip out
CR if one is present") and the behavior. "Strip" usually means removing
leading and/or trailing ones, not ones in between, but the behavior here
is simply cutting away anything after the first LF. The behavior leads to
a counterintuitive ABI without any documentation.

Moreover, the behavior mismatches most sysfs attributes, where only the
last trailing LF are allowed to be stripped by default, in order to
properly handle the default behavior of POSIX echo, i.e., `echo whatever
>/sys/attribute'.

By cutting away anything after the first LF, the string written to
firmware could differ from the user's intent (though the intent could be
a mistake). If you want to prevent LF from reaching the firmware, it'd
better to tell userspace about their mistake, instead of making decisions
on their behalf.

OTOH, if you don't want to change the ABI, please mention the behavior in
the documentation. Though I believe it should be harmless to change it as
no one should really relying on the current behavior instead of the de
facto sysfs standard.

I also believe that the temporary buffer can be eliminated as long as
tlmi_populate_string_buffer() accepts an additional parameter to describe
the string's length instead of relying on strlen(), in which case:

=09/* Determine the string's length in the chosen ABI's manner. */
=09length =3D ...

=09valuelen =3D struct_size_t(struct wmi_string, chars, length + 1);
=09...
=09ix =3D tlmi_populate_string_buffer(start, valuelen, buf, length);

That being said, since you'll anyway need a copy of the string in
current_value_store(), it's also OK to allocate a buffer and finish the
strip work there.

Thanks,
Rong

>=20
> > > +
> > > +=09/* Calculate and alloc buffer for command string */
> > > +=09namelen =3D struct_size_t(struct wmi_string, chars, strlen(name) =
+ 1);
> > > +=09valuelen =3D struct_size_t(struct wmi_string, chars, strlen(new_s=
etting) + 1);
> > > +=09wmibuf.length =3D namelen + valuelen;
> > > +=09wmidata =3D kzalloc(wmibuf.length, GFP_KERNEL);
> > > +=09wmibuf.data =3D wmidata;
> > > +=09if (!wmibuf.data)
> > > +=09=09return -ENOMEM;
> > > +
> > > +=09/* build argument buffer from inputs */
> > > +=09start =3D wmibuf.data;
> > > +=09ix =3D tlmi_populate_string_buffer(start, namelen, name);
> > > +=09if (ix < 0)
> > > +=09=09return ix;
> > > +
> > > +=09start +=3D ix;
> > > +=09ix =3D tlmi_populate_string_buffer(start, valuelen, new_setting);
> > > +=09if (ix < 0)
> > > +=09=09return ix;
> > > +
> > > +=09return tlmi_request(td->config_wdev, 0, wmi_id, &wmibuf);
> > > +}
> > > +
> > > +/* ---- Attribute sysfs ---- */
> > > +static inline struct tlmi_attr_setting *to_tlmi_attr_setting(struct =
kobject *kobj)
> > > +{
> > > +=09return container_of(kobj, struct tlmi_attr_setting, kobj);
> > > +}
> > > +
> > > +static ssize_t display_name_show(struct kobject *kobj, struct kobj_a=
ttribute *attr,
> > > +=09=09=09=09 char *buf)
> > > +{
> > > +=09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> > > +
> > > +=09return sysfs_emit(buf, "%s\n", setting->display_name);
> > > +}
> > > +
> > > +static ssize_t current_value_show(struct kobject *kobj, struct kobj_=
attribute *attr, char *buf)
> > > +{
> > > +=09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> > > +
> > > +=09guard(mutex)(&tlmi_config_lock);
> > > +
> > > +=09if (!setting->current_value)
> > > +=09=09return sysfs_emit(buf, "unknown\n");
> > > +=09return sysfs_emit(buf, "%s\n", setting->current_value);
> > > +}
> > > +
> > > +static ssize_t possible_values_show(struct kobject *kobj, struct kob=
j_attribute *attr, char *buf)
> > > +{
> > > +=09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> > > +
> > > +=09return sysfs_emit(buf, "%s\n", setting->possible_values);
> > > +}
> > > +
> > > +static ssize_t type_show(struct kobject *kobj, struct kobj_attribute=
 *attr,
> > > +=09=09=09 char *buf)
> > > +{
> > > +=09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> > > +
> > > +=09return common_type_show(setting->possible_values, buf);
> > > +}
> > > +
> > > +static ssize_t current_value_store(struct kobject *kobj,
> > > +=09=09=09=09   struct kobj_attribute *attr,
> > > +=09=09=09=09   const char *buf, size_t count)
> > > +{
> > > +=09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> > > +=09struct think_lmi *td =3D dev_get_drvdata(&setting->wdev->dev);
> > > +=09int ret;
> > > +
> > > +=09guard(mutex)(&tlmi_config_lock);
> > > +
> > > +=09ret =3D common_current_value_store(setting->name, buf, SET_ID, td=
);
> > > +=09if (!ret) {
> > > +=09=09char *s;
> > > +
> > > +=09=09td->save_required =3D true;
> > > +=09=09/* Update setting so read back shows correctly */
> > > +=09=09s =3D kstrdup_and_replace(buf, '\n', '\0', GFP_KERNEL);
> >=20
> > ??? Please don't repeat the same operation twice.
>=20
> Yep - fair.
> >=20
> > > +=09=09kfree(setting->current_value);
> > > +=09=09/* if kstrdup fails, we'll handle it in the show */
> > > +=09=09setting->current_value =3D s;
> > > +=09=09return count;
> > > +=09}
> > > +=09return ret;
> > > +}
> > > +
> > > +static struct kobj_attribute attr_display_name =3D __ATTR_RO(display=
_name);
> > > +
> > > +static struct kobj_attribute attr_possible_values =3D __ATTR_RO(poss=
ible_values);
> > > +
> > > +static struct kobj_attribute attr_current_val =3D __ATTR_RW_MODE(cur=
rent_value, 0600);
> > > +
> > > +static struct kobj_attribute attr_type =3D __ATTR_RO(type);
> > > +
> > > +static struct attribute *tlmi_attrs[] =3D {
> > > +=09&attr_display_name.attr,
> > > +=09&attr_current_val.attr,
> > > +=09&attr_possible_values.attr,
> > > +=09&attr_type.attr,
> > > +=09NULL
> > > +};
> > > +
> > > +static const struct attribute_group tlmi_attr_group =3D {
> > > +=09.attrs =3D tlmi_attrs,
> > > +};
> > > +__ATTRIBUTE_GROUPS(tlmi_attr);
> > > +
> > > +static void tlmi_attr_setting_release(struct kobject *kobj)
> > > +{
> > > +=09struct tlmi_attr_setting *setting =3D to_tlmi_attr_setting(kobj);
> > > +
> > > +=09tlmi_attr_release_setting(setting);
> > > +}
> > > +
> > > +static const struct kobj_type tlmi_attr_setting_ktype =3D {
> > > +=09.release        =3D &tlmi_attr_setting_release,
> > > +=09.sysfs_ops=09=3D &kobj_sysfs_ops,
> > > +=09.default_groups =3D tlmi_attr_groups,
> > > +};
> > > +
> > > +/* ---- sysfs entries ----------------------------------------------=
----------- */
> > > +static ssize_t pending_reboot_show(struct kobject *kobj, struct kobj=
_attribute *attr,
> > > +=09=09=09=09   char *buf)
> > > +{
> > > +=09struct think_lmi *td =3D dev_get_drvdata(kobj_to_dev(kobj->parent=
));
> > > +
> >=20
> > Why doesn't this need guard(mutex)(&tlmi_config_lock)?
>=20
> It probably should
> >=20
> > > +=09return sysfs_emit(buf, "%d\n", td->pending_changes);
> > > +}
> > > +
> > > +static struct kobj_attribute pending_reboot =3D __ATTR_RO(pending_re=
boot);
> > > +
> > > +static ssize_t save_settings_show(struct kobject *kobj, struct kobj_=
attribute *attr,
> > > +=09=09=09=09  char *buf)
> > > +{
> > > +=09struct think_lmi *td =3D dev_get_drvdata(kobj_to_dev(kobj->parent=
));
> > > +
> >=20
> > Ditto?
>=20
> ack
>=20
> >=20
> > > +=09return sysfs_emit(buf, "%d\n", td->save_required);
> > > +}
> > > +
> > > +static ssize_t save_settings_store(struct kobject *kobj, struct kobj=
_attribute *attr,
> > > +=09=09=09=09   const char *buf, size_t count)
> > > +{
> > > +=09struct think_lmi *td =3D dev_get_drvdata(kobj_to_dev(kobj->parent=
));
> > > +=09char *wmidata __free(kfree) =3D NULL;
> > > +=09struct wmi_buffer wmibuf;
> > > +=09int ret =3D 0;
> > > +
> > > +=09/* save command triggered by writing 'save' */
> > > +=09if (!sysfs_streq(buf, "save"))
> > > +=09=09return -EINVAL;
> > > +
> > > +=09/* Use lock in case multiple WMI operations needed */
> > > +=09guard(mutex)(&tlmi_config_lock);
> > > +
> > > +=09/* Check there is actually something to save */
> > > +=09if (!td->save_required)
> > > +=09=09return -ENOENT;
> >=20
> > Returning -ENOENT on a file could be confusing IMO.
> >=20
> > Though thinklmi is already doing so, sigh...
> >=20
> Yeah. I'm happy to change it to something else. Will look into that for v=
2.
> Two wrongs don't make a right etc.
>=20
> Mark
