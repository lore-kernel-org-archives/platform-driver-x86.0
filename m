Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405222;
	b=wTXxnN9SO6gIMLnyDrCdeKqrmLwvQhb5XJdo545vZMEu+L/e93djpR/FkDvi6hmx0uEl
	 XesOWHYkmgn1h97T+nImkwDFPNpNCeEe0pLMf2nlLBNuYORqkhf7nNHf4jitpvCZhwq/a
	 6/omBt7ZlnOYLBvStu4Tq9bCAd5urSVw5fbVuGkMLgkZHG7Wj+WmoK6Yvx2r/7l409Gt6
	 2Lh5nlOKfCygjJl5g9yGpeoVPkWyQVw8VnTkKtZcuSGXKHhsOBr212P6OwNnOc8FsPHyX
	 poAPF6cXBGkZCj9sARFcSt/UmMQaqZmQoNuEeFxPnm9Lnl4o8QRWSOehAS2+T0yYSlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405222;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=1uGguzM3xOni2n3xsy16zNV3U2id5+4iLT3VDYQSJE0=;
	b=lGyWlTVQOo4TLXSZ00ZakYn93jmRf1eMpjWLq/EecdxR//3MSYkbrnSml6jhmbKm303Z
	 Q+Y7rrGuZnuRyvH0gQlWeEymzDbjEDEMd/94WQf8qmkeYfPSJOOzKqTjEyGC3rANH2wLB
	 /3QM6v6WGoRz9ysPz+pCRXGOQHFJ32ONrk/wnA8IXHXijFvJh+MDuh0VNZDMXOhvTTgFO
	 de01SRHNd4Dcl7FnD1rDHeS2XnCfzQSCHVJoLnNHQah1LbvXMcSx24lFq4QROLOV3rx+I
	 9L0iFX/pjF3UXrHCfJqlzsfedacxLPcdw8DsBGZgByKwDvytMw4JTrUmIN5WpdwwCZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b="gwU/+EKh";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zIIrSPeV;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66875606A32C
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 17:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66875606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=gwU/+EKh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zIIrSPeV
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 4E889140012E
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 12:27:01 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 12:27:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796405220;
	 x=1796491620; bh=1uGguzM3xOni2n3xsy16zNV3U2id5+4iLT3VDYQSJE0=; b=
	gwU/+EKhDJz3MQOwelF0gXm6nM6sgo0nJ7sbwXk4cTBrTGHrzpG53NJI8rmZ1VsT
	hcJKF0OUNBQKL8axYxpv2LTSuPqpUo3ct83sLy77jikchf699mhPfNNXR2ordwNL
	1uPhxc3Q/OperpFbsgMoSwGjAAkyxfgMI/eEwo/9Ef/1dyX+dNTqTr/aEBwD9Bax
	1lt+qGLL4DbFeyC53Vjbe3Himt72oE/bGqIg2pjUoebg6sUp9OoRa1ecXQYWXrRT
	Go1nriq8h0vhtOz0EGYfuRwbzsnttmrX8jnyWpKlTy/3GmbIzSyGAHK3adtj0amf
	BB1nZjM27k54yakmlfjd1A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796405220; x=
	1796491620; bh=1uGguzM3xOni2n3xsy16zNV3U2id5+4iLT3VDYQSJE0=; b=z
	IIrSPeVAgmSC7/53oX4w2IXOPLAqlogEsE5PMQYHdPxOUzDtutsvfHxavPIm/aD+
	wKtuw9F4jNpFg+9JCTD+1zONH7WxCl46+twmbYlv61j98qPcDAr8qIrDq3GOwygO
	SRCAPP/Nq04wiF2IANN98F+lQjQVP5/HRshQDUEUWgTvexuXrjNpvEJIz7smKkyR
	V/fakPXjo70Pc0D6vfOm0PxsY8B/cacF3Vc2gcfyHIrEhkoGdnRoEd3689PA9LF/
	X6OJFhXJTBGsgKlGS+h9x/e7lSC6kt3pjYefZJW2X3ZryuURX5d6UTjx2Hx0gEo0
	rsvkeW+v0YbrWwVReDcyg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796405220; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:be5fsS9eHB960+QL7XQvWWTKrTF5SwzBhEaaH+htq1HHvp/
	w4LKp5vCnF8zVOjvt7br/VzeKtbOF5NyMusYp4M9JWPkMlGNtWgWMEeue28E+XO2
	tFPORMBc2xlK9QSRNOKsR0ChFiLS6KLHxmWUoDCoIkJUYZhL6inqhx2P9xC50co8
	WFdMS5bglju+v5Tedi8zxLtuiNLGW03kWyVZhQ4EKhNPQSf5tisWtg0Bqt5nHZqw
	q5JA496WrNcT1jRRyQ9XBu/yxv6WSY68PYF6i3lEKknBFn09DJ0mocYQY3d6nqb8
	jxPfchwLqoZFS5Dt9Kl0rPoXKWB3/CFVyZ608yQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:N3eISRrettfH5/Kw+zPeW2HdCllkUJA458+Nb8fPbSk=:ONH1mBTjhZzl1fJIuT8pTbRQ3vdaEKYD1f3l1xZm0qQ=;
X-ME-Sender: <xms:4_cSazw1FQR--79H01eqTJ1AlTu7skbVsezKZ-YREFA4D36z3gkl1w>
    <xme:4_cSa2FmusGCDA30IzwYB9BntjE2UMmMtjsYX16Hdj0ivUneY4Mj8otQkgn9sRs2H
    x37KZ9V73zkB1NTOz52XKmfwdL9F4vcwEyHMcDzR-ydXRDqYT2KONYd>
X-ME-Proxy-Cause: dmFkZTFuFpyJDqS9n39DbnW86K3M1S2bnryeXjoKykkeSvtUf1Jq2A3a0zuglYwQBdkiZ9
    Wj6KQPA9IA6OB9QytcMjO2DBcacl2a8+KfwTXIx94sdW0C2ZZuXPBvfkhSiTRYwgVpt7s8
    87B4UwETzo8KHfK5QccMwCAX6Wjb2z/lyf6g8+QaXNwkNWcXvH3Qtwu5S5HzX29VZ3jBDv
    R9lwOSfWxugZf8jUgYFrwjqWtbhUhH1uZJJl8t+3VvV8yQ+H6nUU/8iOGxYwpPhkLvJM90
    2mvX1PPBYmGaIUxwAhl+6djWUooiUKSFTHHc2NdMYHnJavkIR+suVmzfBKYrh5FyR2HoYg
    ZcwT5jbnqC6wWJVce+za4QCMY2FgFu2llt8pMMuNrPoFMhQzH9eLYbLoSUQxSy0nQf5GQe
    lfWNC5WeEJmlz95UWNZ+8etfssax3a+cz2jERKr4rw7zUOlHYxXBI4wG7ZNKTD7w3NoVsx
    M5rdL0PFMr7p5ftSnbflBbto9ShEKOFZqVAHT9jK9fQI1Ej3jWuPsBvqSQr/jViUqqvdV1
    QagffvPXseRyHU7mpWsFXQi9umI+2Q6pHnlMRter7clbAwDbY7iGUifxwSt3o4YPju8L1O
    jyV1B5rwrmXP36zhSyPDgeunlT6rfKquyh1m5gNiMULhvSq4FWjFlC+s+1sw
X-ME-Proxy: <xmx:4_cSawWvQMeljzYmYriFMNoZDo4v-frSywWqYVLnzeeDtgyB6OPRiA>
    <xmx:4_cSa20HM6FIn7uO4ArHCEw9ml-TTQFadwON0coVHUfrWE0y-k94HA>
    <xmx:4_cSa2rzJcXTKe7XDmgQKYw-xmlDX3QRS736f86fCuXAZ-qWk1AU-w>
    <xmx:4_cSa1VOQeqx481Yv75quN_3L2CjBj8lgX-NS-hSvrYWt182Gz25kw>
    <xmx:5PcSa8-j9AcU0Z6J9NN8FbdY-WjaKFxOmfTH5UrYF4-v3Wx_hGcXJxit>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 4A03F2C00085; Fri,  4 Dec 2026 12:26:59 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A5MJ_c4k_tAw
Date: Fri, 04 Dec 2026 12:26:38 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Rong Zhang" <i@rong.moe>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <19ec58e4-7788-4a11-ab59-64f71d80ef17@app.fastmail.com>
In-Reply-To: <12652f6165b622ae5fbc5ceb248a273a388b7e44.camel@rong.moe>
References: <mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-8-mpearson-lenovo@squebb.ca>
 <cc37ea7d89b68c796f00f3520d5101fc2604af86.camel@rong.moe>
 <a7d9dc33-c31b-4b4a-9579-66753030c6ca@app.fastmail.com>
 <12652f6165b622ae5fbc5ceb248a273a388b7e44.camel@rong.moe>
Subject: Re: [PATCH 07/13] platform/x86: lenovo: tlmi: Retrieve auth information
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 4, 2026, at 12:14 PM, Rong Zhang wrote:
> Hi Mark,
>
> On Fri, 2026-12-04 at 10:44 -0500, Mark Pearson wrote:
>> 
>> On Fri, Dec 4, 2026, at 8:48 AM, Rong Zhang wrote:
>> > Hi Mark,
>> > 
>> > On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
>> > > Add authdata module for reading in the authorisation account
>> > > details from the BIOS.
>> > > 
>> > > Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
>> > > ---
>> > >  drivers/platform/x86/lenovo/Makefile        |   2 +-
>> > >  drivers/platform/x86/lenovo/think-lmi.h     |  13 ++
>> > >  drivers/platform/x86/lenovo/tlmi-authdata.c | 135 ++++++++++++++++++++
>> > >  drivers/platform/x86/lenovo/tlmi-config.c   |  10 +-
>> > >  4 files changed, 156 insertions(+), 4 deletions(-)
>> > >  create mode 100644 drivers/platform/x86/lenovo/tlmi-authdata.c
>> > > 
>> > > diff --git a/drivers/platform/x86/lenovo/Makefile b/drivers/platform/x86/lenovo/Makefile
>> > > index d22b56553297..f1600b562273 100644
>> > > --- a/drivers/platform/x86/lenovo/Makefile
>> > > +++ b/drivers/platform/x86/lenovo/Makefile
>> > > @@ -5,7 +5,7 @@
>> > >  #
>> > >  obj-$(CONFIG_IDEAPAD_LAPTOP)	+= ideapad-laptop.o
>> > >  obj-$(CONFIG_THINKPAD_LMI)	+= think-lmi.o
>> > > -obj-$(CONFIG_THINKPAD_LMI)	+= tlmi-config.o tlmi-attr.o
>> > > +obj-$(CONFIG_THINKPAD_LMI)	+= tlmi-config.o tlmi-attr.o tlmi-authdata.o
>> > >  obj-$(CONFIG_THINKPAD_ACPI)	+= thinkpad_acpi.o
>> > >  
>> > >  lenovo-target-$(CONFIG_LENOVO_WMI_HOTKEY_UTILITIES)	+= wmi-hotkey-utilities.o
>> > > diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x86/lenovo/think-lmi.h
>> > > index 07a235b3a886..75b21dcc2f42 100644
>> > > --- a/drivers/platform/x86/lenovo/think-lmi.h
>> > > +++ b/drivers/platform/x86/lenovo/think-lmi.h
>> > > @@ -13,6 +13,7 @@
>> > >  #define TLMI_INDEX_MAX        32
>> > >  
>> > >  #define TLMI_ATTRIBUTE_GUID "4B79FBA6-FFD4-41B6-8EA8-E81CDA0F5FC3"
>> > > +#define TLMI_AUTHENTICATION_DATA_GUID "1178acfd-78a1-46d8-a8eb-5f7cb74a3b4e"
>> > >  
>> > >  /* Possible error values */
>> > >  struct tlmi_err_codes {
>> > > @@ -75,9 +76,20 @@ struct tlmi_pwdcfg_ext {
>> > >  	uint32_t nvme_master_password;
>> > >  };
>> > >  
>> > > +/* fields specific to tlmi-authdata driver */
>> > > +struct tlmi_pwdcfg_authdata {
>> > > +	bool strong_password;
>> > > +	bool deploy_mode;
>> > > +	bool sys_mgr_pwd_ctrl;
>> > > +	bool power_on_pwd_ctrl;
>> > > +	bool storage_pwd_ctrl;
>> > > +	bool sys_mgr_setup_ctrl;
>> > > +};
>> > > +
>> > >  struct tlmi_pwdcfg {
>> > >  	struct tlmi_pwdcfg_core core;
>> > >  	struct tlmi_pwdcfg_ext ext;
>> > > +	struct tlmi_pwdcfg_authdata authdata;
>> > >  };
>> > >  
>> > >  /* password setting details */
>> > > @@ -149,5 +161,6 @@ struct think_lmi {
>> > >  struct component_match;
>> > >  void tlmi_attr_match_add(struct device *master, struct component_match **matchptr);
>> > >  void tlmi_attr_release_setting(struct tlmi_attr_setting *setting);
>> > > +void tlmi_authdata_match_add(struct device *master, struct component_match **matchptr);
>> > >  
>> > >  #endif /* !_THINK_LMI_H_ */
>> > > diff --git a/drivers/platform/x86/lenovo/tlmi-authdata.c b/drivers/platform/x86/lenovo/tlmi-authdata.c
>> > > new file mode 100644
>> > > index 000000000000..668d07029139
>> > > --- /dev/null
>> > > +++ b/drivers/platform/x86/lenovo/tlmi-authdata.c
>> > > @@ -0,0 +1,135 @@
>> > > +// SPDX-License-Identifier: GPL-2.0-or-later
>> > > +/*
>> > > + * Lenovo ThinkLMI authentication data WMI interface driver.
>> > > + *
>> > > + * Read in the WMI authentication settings and their properties.
>> > > + *
>> > > + * This driver supports the "Common WMI" approach implemented on
>> > > + * Thinkpad, ThinkStation & ThinkCenter from 2027 onwards.
>> > > + */
>> > > +
>> > > +#include <linux/cleanup.h>
>> > > +#include <linux/component.h>
>> > > +#include <linux/device.h>
>> > > +#include <linux/module.h>
>> > > +#include <linux/types.h>
>> > > +#include <linux/wmi.h>
>> > > +#include "think-lmi.h"
>> > > +
>> > > +#define AUTHDATA_ENTRIES 15 /*number of entries returned from BIOS */
>> > > +
>> > > +static int tlmi_authdata_sanitize(const union acpi_object *obj)
>> > > +{
>> > > +	int i;
>> > > +
>> > > +	/*Scan through query result and check it's sane*/
>> > > +	if (obj->type != ACPI_TYPE_PACKAGE)
>> > > +		return -EINVAL;
>> > > +
>> > > +	if (obj->package.count < AUTHDATA_ENTRIES)
>> > > +		return -EIO;
>> > > +
>> > > +	for (i = 0; i < AUTHDATA_ENTRIES; i++) {
>> > > +		/* Every entry is an integer which makes this easy */
>> > > +		if (obj->package.elements[i].type != ACPI_TYPE_INTEGER)
>> > > +			return -EIO;
>> > > +	}
>> > > +	return 0;
>> > > +}
>> > > +
>> > > +/* Get password settings from BIOS */
>> > > +static int tlmi_authdata_get(struct wmi_device *wdev, struct think_lmi *td)
>> > > +{
>> > > +	const union acpi_object *obj __free(kfree) = NULL;
>> > > +	int ret;
>> > > +
>> > > +	obj = wmidev_block_query(wdev, 0);
>> > > +	if (!obj)
>> > > +		return -EIO;
>> > 
>> > Use modern WMI APIs and move __free() declaration to wherever the
>> > resource is allocated.
>> > 
>> ack
>> 
>> > > +
>> > > +	ret = tlmi_authdata_sanitize(obj);
>> > > +	if (ret)
>> > > +		return ret;
>> > > +
>> > > +	td->pwdcfg.core.password_state = obj->package.elements[0].integer.value;
>> > > +	td->pwdcfg.core.min_length = obj->package.elements[1].integer.value;
>> > > +	td->pwdcfg.core.max_length = obj->package.elements[2].integer.value;
>> > > +	td->pwdcfg.authdata.strong_password = obj->package.elements[3].integer.value;
>> > > +	td->pwdcfg.core.supported_encodings = obj->package.elements[4].integer.value;
>> > > +	td->pwdcfg.core.supported_keyboard = obj->package.elements[5].integer.value;
>> > > +	td->pwdcfg.ext.hdd_user_password = obj->package.elements[6].integer.value;
>> > > +	td->pwdcfg.ext.hdd_master_password = obj->package.elements[7].integer.value;
>> > > +	td->pwdcfg.ext.nvme_user_password = obj->package.elements[8].integer.value;
>> > > +	td->pwdcfg.ext.nvme_master_password = obj->package.elements[9].integer.value;
>> > > +	td->pwdcfg.authdata.deploy_mode = obj->package.elements[10].integer.value;
>> > > +	td->pwdcfg.authdata.sys_mgr_pwd_ctrl = obj->package.elements[11].integer.value;
>> > > +	td->pwdcfg.authdata.power_on_pwd_ctrl = obj->package.elements[12].integer.value;
>> > > +	td->pwdcfg.authdata.storage_pwd_ctrl = obj->package.elements[13].integer.value;
>> > > +	td->pwdcfg.authdata.sys_mgr_setup_ctrl = obj->package.elements[14].integer.value;
>> > > +
>> > > +	if (WARN_ON(td->pwdcfg.core.max_length >= TLMI_PWD_BUFSIZE))
>> > > +		td->pwdcfg.core.max_length = TLMI_PWD_BUFSIZE - 1;
>> > > +	if (WARN_ON(td->pwdcfg.core.min_length > td->pwdcfg.core.max_length))
>> > > +		td->pwdcfg.core.min_length = td->pwdcfg.core.max_length;
>> > 
>> > Why would you need to WARN_ON() firmware stuff? Usually it's meant for
>> > kernel stuff.
>> > 
>> I've seen warns for FW stuff lots of the time. It handy as when we do Linux enablement we try quite hard to make sure the kernel boot log is clean of errors and warnings. 
>> My goal here is that if a platform BIOS is giving invalid values then I get a nice warning that I can go and beat up a FW team about. I'd like to leave this in.
>
> WARN_ON() is basically tagging something as "really wrong and shouldn't
> happen", so the next step is usually to bail out ASAP. OTOH, the fallback
> paths following WARN_ON() are also indicating the situations as "not that
> wrong and may happen".
>
> It's quite inconsistent to have both.
>
>> 
>> > > +
>> > > +	return 0;
>
> And the function still succeeds after WARN_ON().
>
> So, for consistency, I'd suggest either demote the WARN_ON() to
> dev_warn(), or remove the fallback paths and bail out immediately.
>
fair enough - I can do that.

Mark
