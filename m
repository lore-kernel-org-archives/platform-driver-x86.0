Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405101;
	b=MmhpecrH56dKwUG7LX7H2kU+Mm+wAyv7zBLx4EhrQzrMsXMqz4aTpDCtw/o7QM2jl0rU
	 vU7WBj2VdLmtNQYT/CxyDOnPkl9Vs+IW2nn0071Eyb/GKwYXf6VFBqhaeqmGbNoBtrRNz
	 pfUYINP8DuiUn+TM95F2/XSqYdOKmgtDlOUwpzm1AV1GC++qmtpzQk+IGchNqrPUBVLzu
	 4t9Eq2GFlPwnzOKlgnb/d+Lt+khGZH5ljIkn5qyoqP31G6aCeOGhqOntZF3XWG7pe2Tf4
	 OdfQydMVIXEwC47/4btJq+PDkqyeAklsG1PoOsl9OoMadEFTE265ofemBEqDCTuUUdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405101;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=whV2EkNJtaJMHZaleAK33bceTeVnQkU0aQ/uIpU7mF8=;
	b=Kdfq8hqT+cx+XLfAUTcBcYxZw6wpq7YmV4xF/m+WUyuwwzPqOhzoonqaHGIiw47HbyGq
	 mzg3F1h+QDAlCeX9IRrqnYcg1bBfd0aqN7zjPxq+/Y2/b72Cyajfxwl+1tT4J3R0d2GuN
	 9EshYBm1l2dx7aM7pZ/2s1ZRTDgxhQzrR0KaoR+YPQ0YVBXGBRNtUxrh2HtqoOYv4UUXW
	 sTscA0qQvwr/O7u1i+a1tACsVVvjcHB9rPTODzihlksbvbVUR4jXG87v2i+uJ5YFqhVOm
	 zQ8qqRyz0qp61hAkSLCApUl2jrS9QZqnvEiOcSPAokI4sW8ehU4asrQ8AB+tt+qbObQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=WebfWAwn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A2E606A32F;
	Fri,  4 Dec 2026 17:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A2E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=WebfWAwn
ARC-Seal: i=1; a=rsa-sha256; t=1796405092; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GTWs7PXysZ0c4XhmExfWZ9qVkW3bTrJCzuPKWbTLQXe9i3MGh5Z1I3X7NvUeypOg/htiQjw04du4/7eKYrTzZ6667SCMtWLTPxfHuCGHFSZ/95bva6I9cmtTkDhlAQMYWa4C9eottEuMMEpcsfMj7J7Oqse4U1a1c6+BFV7WB2k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796405092; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=whV2EkNJtaJMHZaleAK33bceTeVnQkU0aQ/uIpU7mF8=; 
	b=lO7/dmiERaqIYim1I12K0e2BQgyBwtGw+PTXWwDRFab1RM5OQjmWDTHowXpwWbWq7xWcowt8sb3i6JbmmyjmDM/6vJVBgJhit088dRF8vSa3ZWD4ZBQwa63J/J6lDcB/IQVtspsWN+yTEmLxv+zChqzHuNPnDpkfDZN3JoeAk5s=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=WebfWAwnsktT2wlw7XJT+QqutGVyDxMF9IxqWaskbGn+9sh8bPsQ5us9eGQY5/51kIC1GsFEylKLrBZxqN+Ku//Z4kBkHUiISWcECjLMTd3lm5lmaX8Tpc+9A5YlvrR0frFqfVRVOltHCKlr5kIlcpzNkmFAi4bRd6e3IxkzAc4po4yECrKOKf31vCl4p4jD6Esp+yGrrDry7+S0cTePh4gt1I5XCYw6wDcAuO7FQ7wKNoEP+l4CfsbCB4PAksD+1Ss6lfFm3E+YYejnmGpiMjNmkTnjf6VUo/AjZgY4v8DzlMcGc6Vtj163WLSvq5mKK5IJTs8IS4BguMQ1TAH3sQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=whV2EkNJtaJMHZaleAK33bceTeVnQkU0aQ/uIpU7mF8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179640508974314.4965491312812;
	Fri, 4 Dec 2026 09:24:49 -0800 (PST)
Message-ID: <d35f3aee18f90425014faef5ed2631734178e138.camel@rong.moe>
Subject: Re: [PATCH 08/13] platform/x86: lenovo: Move TLMI helper functions
 into wmi-helpers
From: Rong Zhang <i@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>, Hans de Goede
	 <hansg@kernel.org>, Ilpo =?ISO-8859-1?Q?J=E4rvinen?=
	 <ilpo.jarvinen@linux.intel.com>, "platform-driver-x86@vger.kernel.org"
	 <platform-driver-x86@vger.kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <9ee2aa49-ca99-4508-b016-6af733930682@app.fastmail.com>
References: <mpearson-lenovo@squebb.ca>
	 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
	 <20261204022032.3074618-9-mpearson-lenovo@squebb.ca>
	 <88914ac8c8bd4469ab2e1f13205c62d969dc26b8.camel@rong.moe>
	 <9ee2aa49-ca99-4508-b016-6af733930682@app.fastmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 01:19:45 +0800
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

On Fri, 2026-12-04 at 10:50 -0500, Mark Pearson wrote:
>=20
> On Fri, Dec 4, 2026, at 8:49 AM, Rong Zhang wrote:
> > Hi Mark,
> >=20
> > On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
> > > The tlmi_populate_string_buffer and tlmi_request are going to be
> > > needed in the upcoming tlmi-auth module, as well as the current
> > > tlmi-config module.
> > >=20
> > > As we can't have circular dependencies they need to move out of
> > > tlmi-config.
> > >=20
> > > The wmi-helpers module already provides helper functions for the
> > > Lenovo Legion platforms, and seems a logical place for these to
> > > move too.
> > >=20
> > > Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> > > ---
> > >  drivers/platform/x86/lenovo/Kconfig       |  1 +
> > >  drivers/platform/x86/lenovo/tlmi-config.c | 59 +-------------------
> > >  drivers/platform/x86/lenovo/wmi-helpers.c | 65 +++++++++++++++++++++=
+-
> > >  drivers/platform/x86/lenovo/wmi-helpers.h |  5 ++
> > >  4 files changed, 72 insertions(+), 58 deletions(-)
> > >=20
> > > diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/x=
86/lenovo/Kconfig
> > > index 16569406c946..c59461cf5f4a 100644
> > > --- a/drivers/platform/x86/lenovo/Kconfig
> > > +++ b/drivers/platform/x86/lenovo/Kconfig
> > > @@ -218,6 +218,7 @@ config THINKPAD_LMI
> > >  =09depends on ACPI_WMI
> > >  =09depends on DMI
> > >  =09select FW_ATTR_CLASS
> > > +=09select LENOVO_WMI_HELPERS
> >=20
> > Ba aware of
> > https://msgid.link/f8815e94ddc161495ca80b04d7e3388549edafeb.camel@rong.=
moe
> > if you'd need to rebase on top of David's series.
> >=20
> Ack - I figured the review process was going to be a rough ride for this =
series. I'm sure I'll be rebasing a few times before we're done.
> I actually wonder if I'll need to move this whole driver....

It's up to Lenovo's production plan.

If any ARM64 devices will use the thinklmi interface in the future, I'd
suggest that we should move it. Otherwise we should leave them as they
as.

Thanks,
Rong

>=20
> > >  =09help
> > >  =09  This driver allows changing BIOS settings on Lenovo machines wh=
ose
> > >  =09  BIOS support the WMI interface.
> > > diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/plat=
form/x86/lenovo/tlmi-config.c
> > > index ddbf0307f810..bb9c5f720c24 100644
> > > --- a/drivers/platform/x86/lenovo/tlmi-config.c
> > > +++ b/drivers/platform/x86/lenovo/tlmi-config.c
> > > @@ -22,6 +22,7 @@
> > >  #include <linux/types.h>
> > >  #include <linux/wmi.h>
> > >  #include "think-lmi.h"
> > > +#include "wmi-helpers.h"
> > > =20
> > >  #define TLMI_CONFIG_GUID "816E5C9E-3E99-4385-AA5A-7353E14B781B"
> > > =20
> > > @@ -33,63 +34,6 @@ static DEFINE_MUTEX(tlmi_config_lock);
> > > =20
> > >  /* ---- Helper functions---- */
> > > =20
> > > -static ssize_t tlmi_populate_string_buffer(char *buffer, size_t buff=
er_len, const char *str)
> > > -{
> > > -=09struct wmi_string *wmistr =3D (struct wmi_string *)buffer;
> > > -=09u16 len;
> > > -=09int ret;
> > > -
> > > -=09if (!str || !buffer)
> > > -=09=09return -EINVAL;
> > > -
> > > -=09ret =3D wmi_string_from_utf8s((struct wmi_string *)buffer, buffer=
_len, str, strlen(str));
> > > -=09if (ret < 0)
> > > -=09=09return ret;
> > > -
> > > -=09len =3D le16_to_cpu(wmistr->length);
> > > -=09wmistr->length =3D cpu_to_le16(len - 2); /* Remove the extra null=
 added */
> > > -=09return len; /* minus extra null and + the length field */
> > > -}
> > > -
> > > -/* Send request to BIOS and scan return buffer for error codes */
> > > -static int tlmi_request(struct wmi_device *wdev, u8 instance, u32 me=
thod_id,
> > > -=09=09=09struct wmi_buffer *wmibuf)
> > > -{
> > > -=09struct wmi_buffer wmibuf_return =3D {0, NULL};
> > > -=09char errstr[32];
> > > -=09int ret;
> > > -
> > > -=09ret =3D wmidev_invoke_method(wdev, instance, method_id, wmibuf, &=
wmibuf_return,
> > > -=09=09=09=09   sizeof(struct wmi_string));
> > > -=09if (!ret && wmibuf_return.data) {
> > > -=09=09/* extract error string */
> > > -=09=09if (wmibuf_return.length < 2 || wmibuf_return.length > sizeof(=
errstr) * 2)
> > > -=09=09=09ret =3D -EINVAL;
> > > -=09=09else
> > > -=09=09=09ret =3D wmi_string_to_utf8s((struct wmi_string *)wmibuf_ret=
urn.data, errstr,
> > > -=09=09=09=09=09=09  sizeof(errstr));
> > > -=09=09kfree(wmibuf_return.data);
> > > -=09=09if (ret < 0)
> > > -=09=09=09return ret;
> > > -
> > > -=09=09if (!strcmp("Success", errstr))
> > > -=09=09=09return 0;
> > > -=09=09else if (!strcmp("Not Supported", errstr))
> > > -=09=09=09return -EOPNOTSUPP;
> > > -=09=09else if (!strcmp("Invalid Parameter", errstr))
> > > -=09=09=09return -EINVAL;
> > > -=09=09else if (!strcmp("Access Denied", errstr))
> > > -=09=09=09return -EACCES;
> > > -=09=09else if (!strcmp("System Busy", errstr))
> > > -=09=09=09return -EBUSY;
> > > -=09=09else if (!strcmp("System Locked", errstr))
> > > -=09=09=09return -EACCES;
> > > -=09=09dev_warn(&wdev->dev, "Unknown error condition %s\n", errstr);
> > > -=09=09return -EIO;
> > > -=09}
> > > -=09return ret;
> > > -}
> > > -
> >=20
> > What? Wasn't these just introduced before? Could you add them to the
> > right place from the beginning?
> >=20
> Probably a bad call on my part - a little bit part of how I went about de=
veloping the driver and building up the patchset.
> I'll move this up much earlier in the series and get rid of the move if t=
hat helps.
>=20
> > >  static ssize_t common_type_show(char *possible_values, char *buf)
> > >  {
> > >  =09if (possible_values) {
> > > @@ -477,6 +421,7 @@ static struct wmi_driver tlmi_config_driver =3D {
> > > =20
> > >  module_wmi_driver(tlmi_config_driver);
> > > =20
> > > +MODULE_IMPORT_NS("LENOVO_WMI_HELPERS");
> > >  MODULE_IMPORT_NS("TLMI-ATTR");
> > >  MODULE_IMPORT_NS("TLMI-AUTHDATA");
> > >  MODULE_DEVICE_TABLE(wmi, tlmi_config_id_table);
> > > diff --git a/drivers/platform/x86/lenovo/wmi-helpers.c b/drivers/plat=
form/x86/lenovo/wmi-helpers.c
> > > index 687caa226263..e735771bb8d7 100644
> > > --- a/drivers/platform/x86/lenovo/wmi-helpers.c
> > > +++ b/drivers/platform/x86/lenovo/wmi-helpers.c
> > > @@ -1,6 +1,6 @@
> > >  // SPDX-License-Identifier: GPL-2.0-or-later
> > >  /*
> > > - * Lenovo Legion WMI helpers driver.
> > > + * Lenovo Legion and TLMI WMI helpers driver.
> > >   *
> > >   * The Lenovo Legion WMI interface is broken up into multiple GUID i=
nterfaces
> > >   * that require cross-references between GUID's for some functionali=
ty. The
> > > @@ -13,6 +13,10 @@
> > >   * drivers uses a common procedure to get data from the WMI interfac=
e,
> > >   * enumerated here.
> > >   *
> > > + * TLMI interface uses multiple GUID interfaces for BIOS settings an=
d
> > > + * authentication settings. A common procedure is used to get data f=
rom the
> > > + * WMI interface and check for return error strings.
> > > + *
> > >   * Copyright (C) 2025 Derek J. Clark <derekjohn.clark@gmail.com>
> > >   */
> > > =20
> > > @@ -33,6 +37,65 @@
> > >  /* Thermal mode notifier chain. */
> > >  static BLOCKING_NOTIFIER_HEAD(tm_chain_head);
> > > =20
> > > +ssize_t tlmi_populate_string_buffer(char *buffer, size_t buffer_len,=
 const char *str)
> >=20
> > Why not void *buffer?
> >=20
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
> > > +=09if (ret < 0)
> > > +=09=09return ret;
> > > +
> > > +=09len =3D le16_to_cpu(wmistr->length);
> > > +=09wmistr->length =3D cpu_to_le16(len - 2); /* Remove the extra null=
 added */
> > > +=09return len; /* minus extra null and + the length field */
> > > +}
> > > +EXPORT_SYMBOL_NS_GPL(tlmi_populate_string_buffer, "LENOVO_WMI_HELPER=
S");
> >=20
> > I believe this helper can be named lwmi_* as it's not coupled with
> > thinklmi...
> >=20
> Sure
>=20
> > > +
> > > +/* Send request to BIOS and scan return buffer for error codes */
> > > +int tlmi_request(struct wmi_device *wdev, u8 instance, u32 method_id=
,
> > > +=09=09 struct wmi_buffer *wmibuf)
> >=20
> > ...while this is coupled with thinklmi, so this can be named tlmi_*.
> >=20
> Thanks
> Mark
