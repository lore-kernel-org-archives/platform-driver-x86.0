Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399098;
	b=SsSTkdQ46EKXgk70GM8dPvBA4cFZzadjnXVirdNGRRQM8O7qQUUN6HC1C1iSuTqJtLKo
	 HjlGiDKypjKwxJ0XAn10cDQ6k8X7CSJyvYFrzEoEQe6fOQmRts+pQhgRPv+7lZJb3d++I
	 smhhZtR+DXF8eWQ9bdnMj0xzKPlnrSQCV3+3W9E4p1PjxJ4dHbpGNQwqx3SluygQoAYBV
	 OcXZIhkAfpwM85YBwxhyO3+WSX6NymEetLofER0WWnjhKG9yz/g7u+YcLOco4Uwk69hf6
	 4mbHrNve7jWFv/Ykj1SdyimUJpsFzEV6RuM5pimb6ZW5QBjJ/o4+Vfk69LvbAxNHaog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399098;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Z1SdeKaICwGbM49Oy9V6EE//loYKaTdE4OGG2OJYOHU=;
	b=aoVcs37GViYUPaSWgJDidfaX1NK97jiVDE/UPNasIrvAyVoDrA4DxrHtvRseWYXcJPRI
	 1Xz3RSMw45g6sscJS29K6ys0aKFN7aWyjwA0p9+id8j5/eB5aJS1tDeZ+lVqjA37aYQ/M
	 ectdJ8Uep6wOayTnCyNL5tFYKwzmn8gA+nnf59IVe1sS6eZygfIb9drjOPKZ0Td+3Oi0s
	 u1UrNZJ1t+fwuhI58I3JMQnGJAeYUil1DmVESfXvhE22lXrH1tnR0q1pOlIblkBHJxmlA
	 RU5Ks91cBTUxRNXrMnPcRGV8a2VOOzWm/oDuvI4Yi6Stl8quRjtCut0ixCiU+EinK7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=cS52fTaI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ky6Dnq6U;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92ECD606A32C
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 15:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92ECD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=cS52fTaI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ky6Dnq6U
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C07AF140013A
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 10:44:56 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 10:44:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796399095;
	 x=1796485495; bh=Z1SdeKaICwGbM49Oy9V6EE//loYKaTdE4OGG2OJYOHU=; b=
	cS52fTaI6VPu2hAxx4ZIOM5ujPGj272t9Ho9v65jTjtxW4dnSZE/gto9VuNEpZ/b
	tkOOGKMzz6OIc0BCK67W12NwlqpJiKn6hBOx2K77lBES2KocsftNnjaPW2xZlIxa
	tyn+DFHajKJJyxKuszBSRcpypAZ3AZXtW/sDl9ZBPdExIbkX0HyqgJTDwTnNj4qr
	QXttIXipowJI/aiWX+VSvfluoB3PvwIziatv8mbMbBz3pS7DAzPbAeZs85JvcHb9
	RoUplsJJGwiA4bZPWk5Ujy9aTuP3XVK0MHEHglaQQU4s/QU5RyeG/8NggBVF4aHz
	/uR4CEw8Bl8fXtIcVHIp6g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796399095; x=
	1796485495; bh=Z1SdeKaICwGbM49Oy9V6EE//loYKaTdE4OGG2OJYOHU=; b=k
	y6Dnq6UqVgjNMqK9KjbzFk3NDBEizOBwRIQY99WpffOetBArjL+kto2jH56Ka3yK
	fJBveT++LDZGU/IZUEsoOL76e6K2lN7hHdQeLfhzZRqiTiZKpTlNsSxyemjW99kP
	KNzraowx81Wa1UrROxhzIEfgbAvjReGEW2dicEx3dcqyeR63a2C9jkJijLe8yS4t
	H7w/2aoQ6BXI8ir4+aX020ffmaMMYvJLKQoWmQB7SNqAbKuMjrVGxJBH3+NUjO2g
	40ANM3xaAGFdUWOLgSAiO7YJ62+AfWVf3+91Pk0C67tQnjocRzGCbbeZu+GOytWm
	kJPr7T7W0kVmjBf6hiWGg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796399095; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:T024GuWQGB6XLaeU12Nj27l6SiTp6vs+C/pbFA+AEW2aBBH
	20WAXYtBN+0JkRcJhFunGpyoFoepaVdEAKYU4/Dn6qSmbJhuNa8JmozBstZ1tLHs
	sAJsuqxST0xZW1wMGLn307sb1w2zfRXllMHiKHeaqRMRi6WAc7qLcMpHeKaZWklx
	zTkgsbOplT+1yNYHE4Zg95hpVNLkMXA5143/xFdNtdkJjs8ozur9/B4DXxhsDrje
	hkHnHf0lvDGpm5HPmas59J9Wqc731l8xZomAELM4jqzv/3BBd3cdL1dWy33eDyav
	1etVAxUWicuRz5oJTM1bqPDoBG/CozA25QFmlDQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:q6ANgXqZhdPToA3AXiI8ItMtwWn63558ZoCEW3mMJqU=:Y7z1ZmqLcEBorG6roRfBN4vns6QYPqBaxLcxRswxIRI=;
X-ME-Sender: <xms:998Sa6eW854YCnm2hhiMMy0YBpYf-s5zGRepfVAMBmhfasAjWnhqdw>
    <xme:998Sa_AClBYiIMLpiTV-HVxfevA0b_R39uHjhz92jEu--my2rS-1S1F0JHR4H8WPQ
    D6CODFZwJooIx_Q9uWo1PIFlzpyE4LVJdpffmo4j8-HF9vGInWj8VYH>
X-ME-Proxy-Cause: dmFkZTEtTDcD2JlVnilk6z5SMU43Oe988qYHZ59ntsG/NcYxG9DSdbPm1sJjKEX13abxHh
    6P3UzqlPox+nyVoJPB1nKaT+cm3fdlrMycxPJWPGxzBbzRi7VcsoGyttFWhCaWN8UmsqQe
    JBbdwP7DMU3bZCDPylvOLj0Lmw0cZJ2LhjGiAXZUmOzsnPWrquGzgOtC4pgBDQ/wD0X5RS
    p4PpHohSrJNqnn0NW1s91QoX/auVuD60hAlQ7raYFAaKhtL6mwQB85jeG0gIE9rYkVh/0b
    dpgF4kLRmFkA+MQ9T8A4zcraF0dbqJU8L9fm5tnNObR0YcIQIcMuQ4G3jznED1Jx/KNYt2
    CFr/7fMsoDrqvvqVXpie0EjXZzuViklGTqJ1pjtDo0ehZBelCphK1RJfVBhpBiutqJoMe0
    L0/Nf6bi5ABXxqhAXn7d2DEnXb9WmjGOX+UZweul26TDEniKB2jDFN2GChgOkDFUdW3sS4
    j6Kcj8S0W5HmTjTS/XJFrK1JNrJLqiG2itG3Tfv9P3Q2E9/AdVreWIPISU90xagAHLW7wz
    5dwZVrICKB6p7OJf7i0/4tKIkmIUp/M2DqwDpo/OfLR2e2/xm3vhOkG6z9nzg4dDie1CvD
    jPU/Xw5Z9PaNys+v1IO2UdJlsqRJ0up2dLS6buEgWw5FJlpY+KPZajVeQnTw
X-ME-Proxy: <xmx:998SawCet0oUxKMKVFVB93k5x5oPVkXneOgxXDaQTMLyE26RWIr8ag>
    <xmx:998Sa0xK8G7aSY_z5keLPGj61crppanCXJ2nUkZNoa71iabrrnij1g>
    <xmx:998Sa13GY3CZ6DkI1_doqnF0OVFC6asL2Aa8Kh8v4qzCgw71XweQGQ>
    <xmx:998Sa8xxHpGCBFTYM72sxO4VLdFxYEO-if_JeHb8YiO_A-JBKSNw9A>
    <xmx:998SaxasvEWXJO3zdCO8Zfb_e31Qm9VBOz2-Is8zJKbkG74gxP8YrpHl>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 899402C00085; Fri,  4 Dec 2026 10:44:55 -0500 (EST)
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
Date: Fri, 04 Dec 2026 10:44:35 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Rong Zhang" <i@rong.moe>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <a7d9dc33-c31b-4b4a-9579-66753030c6ca@app.fastmail.com>
In-Reply-To: <cc37ea7d89b68c796f00f3520d5101fc2604af86.camel@rong.moe>
References: <mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-8-mpearson-lenovo@squebb.ca>
 <cc37ea7d89b68c796f00f3520d5101fc2604af86.camel@rong.moe>
Subject: Re: [PATCH 07/13] platform/x86: lenovo: tlmi: Retrieve auth information
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 4, 2026, at 8:48 AM, Rong Zhang wrote:
> Hi Mark,
>
> On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
>> Add authdata module for reading in the authorisation account
>> details from the BIOS.
>> 
>> Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
>> ---
>>  drivers/platform/x86/lenovo/Makefile        |   2 +-
>>  drivers/platform/x86/lenovo/think-lmi.h     |  13 ++
>>  drivers/platform/x86/lenovo/tlmi-authdata.c | 135 ++++++++++++++++++++
>>  drivers/platform/x86/lenovo/tlmi-config.c   |  10 +-
>>  4 files changed, 156 insertions(+), 4 deletions(-)
>>  create mode 100644 drivers/platform/x86/lenovo/tlmi-authdata.c
>> 
>> diff --git a/drivers/platform/x86/lenovo/Makefile b/drivers/platform/x86/lenovo/Makefile
>> index d22b56553297..f1600b562273 100644
>> --- a/drivers/platform/x86/lenovo/Makefile
>> +++ b/drivers/platform/x86/lenovo/Makefile
>> @@ -5,7 +5,7 @@
>>  #
>>  obj-$(CONFIG_IDEAPAD_LAPTOP)	+= ideapad-laptop.o
>>  obj-$(CONFIG_THINKPAD_LMI)	+= think-lmi.o
>> -obj-$(CONFIG_THINKPAD_LMI)	+= tlmi-config.o tlmi-attr.o
>> +obj-$(CONFIG_THINKPAD_LMI)	+= tlmi-config.o tlmi-attr.o tlmi-authdata.o
>>  obj-$(CONFIG_THINKPAD_ACPI)	+= thinkpad_acpi.o
>>  
>>  lenovo-target-$(CONFIG_LENOVO_WMI_HOTKEY_UTILITIES)	+= wmi-hotkey-utilities.o
>> diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x86/lenovo/think-lmi.h
>> index 07a235b3a886..75b21dcc2f42 100644
>> --- a/drivers/platform/x86/lenovo/think-lmi.h
>> +++ b/drivers/platform/x86/lenovo/think-lmi.h
>> @@ -13,6 +13,7 @@
>>  #define TLMI_INDEX_MAX        32
>>  
>>  #define TLMI_ATTRIBUTE_GUID "4B79FBA6-FFD4-41B6-8EA8-E81CDA0F5FC3"
>> +#define TLMI_AUTHENTICATION_DATA_GUID "1178acfd-78a1-46d8-a8eb-5f7cb74a3b4e"
>>  
>>  /* Possible error values */
>>  struct tlmi_err_codes {
>> @@ -75,9 +76,20 @@ struct tlmi_pwdcfg_ext {
>>  	uint32_t nvme_master_password;
>>  };
>>  
>> +/* fields specific to tlmi-authdata driver */
>> +struct tlmi_pwdcfg_authdata {
>> +	bool strong_password;
>> +	bool deploy_mode;
>> +	bool sys_mgr_pwd_ctrl;
>> +	bool power_on_pwd_ctrl;
>> +	bool storage_pwd_ctrl;
>> +	bool sys_mgr_setup_ctrl;
>> +};
>> +
>>  struct tlmi_pwdcfg {
>>  	struct tlmi_pwdcfg_core core;
>>  	struct tlmi_pwdcfg_ext ext;
>> +	struct tlmi_pwdcfg_authdata authdata;
>>  };
>>  
>>  /* password setting details */
>> @@ -149,5 +161,6 @@ struct think_lmi {
>>  struct component_match;
>>  void tlmi_attr_match_add(struct device *master, struct component_match **matchptr);
>>  void tlmi_attr_release_setting(struct tlmi_attr_setting *setting);
>> +void tlmi_authdata_match_add(struct device *master, struct component_match **matchptr);
>>  
>>  #endif /* !_THINK_LMI_H_ */
>> diff --git a/drivers/platform/x86/lenovo/tlmi-authdata.c b/drivers/platform/x86/lenovo/tlmi-authdata.c
>> new file mode 100644
>> index 000000000000..668d07029139
>> --- /dev/null
>> +++ b/drivers/platform/x86/lenovo/tlmi-authdata.c
>> @@ -0,0 +1,135 @@
>> +// SPDX-License-Identifier: GPL-2.0-or-later
>> +/*
>> + * Lenovo ThinkLMI authentication data WMI interface driver.
>> + *
>> + * Read in the WMI authentication settings and their properties.
>> + *
>> + * This driver supports the "Common WMI" approach implemented on
>> + * Thinkpad, ThinkStation & ThinkCenter from 2027 onwards.
>> + */
>> +
>> +#include <linux/cleanup.h>
>> +#include <linux/component.h>
>> +#include <linux/device.h>
>> +#include <linux/module.h>
>> +#include <linux/types.h>
>> +#include <linux/wmi.h>
>> +#include "think-lmi.h"
>> +
>> +#define AUTHDATA_ENTRIES 15 /*number of entries returned from BIOS */
>> +
>> +static int tlmi_authdata_sanitize(const union acpi_object *obj)
>> +{
>> +	int i;
>> +
>> +	/*Scan through query result and check it's sane*/
>> +	if (obj->type != ACPI_TYPE_PACKAGE)
>> +		return -EINVAL;
>> +
>> +	if (obj->package.count < AUTHDATA_ENTRIES)
>> +		return -EIO;
>> +
>> +	for (i = 0; i < AUTHDATA_ENTRIES; i++) {
>> +		/* Every entry is an integer which makes this easy */
>> +		if (obj->package.elements[i].type != ACPI_TYPE_INTEGER)
>> +			return -EIO;
>> +	}
>> +	return 0;
>> +}
>> +
>> +/* Get password settings from BIOS */
>> +static int tlmi_authdata_get(struct wmi_device *wdev, struct think_lmi *td)
>> +{
>> +	const union acpi_object *obj __free(kfree) = NULL;
>> +	int ret;
>> +
>> +	obj = wmidev_block_query(wdev, 0);
>> +	if (!obj)
>> +		return -EIO;
>
> Use modern WMI APIs and move __free() declaration to wherever the
> resource is allocated.
>
ack

>> +
>> +	ret = tlmi_authdata_sanitize(obj);
>> +	if (ret)
>> +		return ret;
>> +
>> +	td->pwdcfg.core.password_state = obj->package.elements[0].integer.value;
>> +	td->pwdcfg.core.min_length = obj->package.elements[1].integer.value;
>> +	td->pwdcfg.core.max_length = obj->package.elements[2].integer.value;
>> +	td->pwdcfg.authdata.strong_password = obj->package.elements[3].integer.value;
>> +	td->pwdcfg.core.supported_encodings = obj->package.elements[4].integer.value;
>> +	td->pwdcfg.core.supported_keyboard = obj->package.elements[5].integer.value;
>> +	td->pwdcfg.ext.hdd_user_password = obj->package.elements[6].integer.value;
>> +	td->pwdcfg.ext.hdd_master_password = obj->package.elements[7].integer.value;
>> +	td->pwdcfg.ext.nvme_user_password = obj->package.elements[8].integer.value;
>> +	td->pwdcfg.ext.nvme_master_password = obj->package.elements[9].integer.value;
>> +	td->pwdcfg.authdata.deploy_mode = obj->package.elements[10].integer.value;
>> +	td->pwdcfg.authdata.sys_mgr_pwd_ctrl = obj->package.elements[11].integer.value;
>> +	td->pwdcfg.authdata.power_on_pwd_ctrl = obj->package.elements[12].integer.value;
>> +	td->pwdcfg.authdata.storage_pwd_ctrl = obj->package.elements[13].integer.value;
>> +	td->pwdcfg.authdata.sys_mgr_setup_ctrl = obj->package.elements[14].integer.value;
>> +
>> +	if (WARN_ON(td->pwdcfg.core.max_length >= TLMI_PWD_BUFSIZE))
>> +		td->pwdcfg.core.max_length = TLMI_PWD_BUFSIZE - 1;
>> +	if (WARN_ON(td->pwdcfg.core.min_length > td->pwdcfg.core.max_length))
>> +		td->pwdcfg.core.min_length = td->pwdcfg.core.max_length;
>
> Why would you need to WARN_ON() firmware stuff? Usually it's meant for
> kernel stuff.
>
I've seen warns for FW stuff lots of the time. It handy as when we do Linux enablement we try quite hard to make sure the kernel boot log is clean of errors and warnings. 
My goal here is that if a platform BIOS is giving invalid values then I get a nice warning that I can go and beat up a FW team about. I'd like to leave this in.

>> +
>> +	return 0;
>> +}
>> +
>> +static int tlmi_authdata_component_bind(struct device *authdata_dev, struct device *config_dev,
>> +					void *d)
>> +{
>> +	struct wmi_device *wdev = dev_get_drvdata(authdata_dev);
>> +	struct think_lmi *td = d;
>> +
>> +	return tlmi_authdata_get(wdev, td);
>> +}
>> +
>> +static const struct component_ops tlmi_authdata_component_ops = {
>> +	.bind = tlmi_authdata_component_bind,
>> +};
>> +
>> +static int tlmi_authdata_probe(struct wmi_device *wdev, const void *context)
>> +{
>> +	dev_set_drvdata(&wdev->dev, wdev);
>> +
>> +	return component_add(&wdev->dev, &tlmi_authdata_component_ops);
>> +}
>> +
>> +static void tlmi_authdata_remove(struct wmi_device *wdev)
>> +{
>> +	component_del(&wdev->dev, &tlmi_authdata_component_ops);
>> +}
>> +
>> +static const struct wmi_device_id tlmi_authdata_id_table[] = {
>> +	{ TLMI_AUTHENTICATION_DATA_GUID, NULL },
>> +	{}
>> +};
>> +
>> +static struct wmi_driver tlmi_authdata_driver = {
>> +	.driver = {
>> +		.name = "tlmi-authdata",
>> +		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
>> +	},
>> +	.id_table = tlmi_authdata_id_table,
>> +	.probe = tlmi_authdata_probe,
>> +	.remove = tlmi_authdata_remove,
>> +	.no_singleton = true,
>> +};
>> +
>> +static int tlmi_authdata_match(struct device *dev, void *type)
>> +{
>> +	return (dev->driver == &tlmi_authdata_driver.driver);
>> +}
>> +
>> +void tlmi_authdata_match_add(struct device *master, struct component_match **matchptr)
>> +{
>> +	component_match_add(master, matchptr, tlmi_authdata_match, NULL);
>> +}
>> +EXPORT_SYMBOL_NS_GPL(tlmi_authdata_match_add, "TLMI-AUTHDATA");
>> +
>> +module_wmi_driver(tlmi_authdata_driver);
>> +
>> +MODULE_DEVICE_TABLE(wmi, tlmi_authdata_id_table);
>> +MODULE_AUTHOR("Mark Pearson <mpearson-lenovo@squebb.ca>");
>> +MODULE_DESCRIPTION("ThinkLMI Authentication Data WMI Driver");
>> +MODULE_LICENSE("GPL");
>> diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/platform/x86/lenovo/tlmi-config.c
>> index ef5efae2e395..ddbf0307f810 100644
>> --- a/drivers/platform/x86/lenovo/tlmi-config.c
>> +++ b/drivers/platform/x86/lenovo/tlmi-config.c
>> @@ -415,14 +415,16 @@ static const struct component_master_ops aggregate_ops = {
>>  static int tlmi_config_probe(struct wmi_device *wdev, const void *context)
>>  {
>>  	struct component_match *match = NULL;
>> -	guid_t tlmi_attr_guid;
>> +	guid_t tlmi_attr_guid, tlmi_authdata_guid;
>>  	struct think_lmi *td;
>>  	int ret;
>>  
>>  	guid_parse(TLMI_ATTRIBUTE_GUID, &tlmi_attr_guid);
>> +	guid_parse(TLMI_AUTHENTICATION_DATA_GUID, &tlmi_authdata_guid);
>
> ret =
> if (ret)
>
>>  
>> -	/* At minimum need to support BIOS settings */
>> -	if (!wmidev_exists(&tlmi_attr_guid))
>> +	/* At minimum need to support BIOS and authentication settings */
>> +	if (!wmidev_exists(&tlmi_attr_guid) ||
>> +	    !wmidev_exists(&tlmi_authdata_guid))
>>  		return -EOPNOTSUPP;
>>  
>>  	td = devm_kzalloc(&wdev->dev, sizeof(struct think_lmi), GFP_KERNEL);
>> @@ -440,6 +442,7 @@ static int tlmi_config_probe(struct wmi_device *wdev, const void *context)
>>  
>>  	/* Register the other components */
>>  	tlmi_attr_match_add(&wdev->dev, &match);
>> +	tlmi_authdata_match_add(&wdev->dev, &match);
>
> Check errors.
>
Ack

Mark
