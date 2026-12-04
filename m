Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399468;
	b=LpxWZFT+kJuRT5hg4e5mgqRqnfHvne3CSLPjNDFqKx7LHr2cZrqT8fnjCHu/zQqHoJ6T
	 JMz/EtW4StaUlUJuC8v1wdXBK+2K34nzXCRPNHNuBTEvLzZZvHV2V+VT53ILvDvo1ZF3G
	 Qq4FYLNODeqf0414CTF0hM+7K3qHGYjuUrEEPwyRSiudc/SCeqJ+UqVnMhz27pPVa8y4y
	 pBPuZNO3L2WlKOouNhQsubudO9F/VmxupKd6DkaBy2uvjh3nUE7oVG83IpuRe2SBxGpQx
	 eM/cCBSG0/rOnBhDlaLs6tIfdno3HVJuUHzCDx1LLn/ueKk9UdQT67JAg3oSLYzbVUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399468;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Axmjt/P0C/Vgz8xJD/hlZwGDrY2QopIdaNTs7C4KUkg=;
	b=dhbDz+SjpQl+xI1QAF78ZjFuBuXczjTNzLEuSb4yZwWsxnQ0uTjdi4E/sqBMD1VX1+xr
	 jzjf/lcy8jNFsfCK4pGs1ntrFAC2W+EE91K/tFu3HpFdxv7rq/jgY+d27W4KLrHgtj4sV
	 LDKSiEpYJDhwNS8pfv60vdJF0j0CYdUlyOqIW5oNkrovu8anaBOn2hbCyuFk7ySZMmsSD
	 0ykxKlYa0ll0efU0I5mlexR24NA3ZBUlBAeq0QMayubkTjKAL7K1iOKGu7vz4G1EKLiyy
	 SIupEDWrStHnNpx8VXe0vyPLX25ugbeMDD89iohjMSdvqjb0qrX3+U6gMroEB2ml2rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=e0HrFa4w;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=K4ybXZp1;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190C7606A32C
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 15:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 190C7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=e0HrFa4w;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=K4ybXZp1
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfout.phl.internal (Postfix) with ESMTP id 4E2B1EC2B10
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 10:51:07 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 10:51:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796399466;
	 x=1796485866; bh=Axmjt/P0C/Vgz8xJD/hlZwGDrY2QopIdaNTs7C4KUkg=; b=
	e0HrFa4wouzvnMB7Y3pQQjVRR8QLwoDcuYnF9VmeAdypNf+xTWNy2qoKau3PXyUw
	9iv2ZQVn3VqjKBPWkWhz5rufXX4p0D4ai0tugwocvQeHf5RC335s2VO+KqIDItsl
	Fpi/9eGu8J7h4WZedaBq/Sx+v3m1ugKcPppbz/C1QeafcuR5DfYvP+IQuCVU4hJU
	RUPHQhwcPbKjz6w/gEWEOm+/WbMymwS9ZZv5neyUFVbMoEsy2Gyx5N7eCUJll1wh
	McFWi11kOrvOnGD4fsYPJY8wy2QyDLabYSYcGKiefZg4iK93ppN/OckHh2+XEeon
	RR3VHkLktHkTNHOczV/3dg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796399466; x=
	1796485866; bh=Axmjt/P0C/Vgz8xJD/hlZwGDrY2QopIdaNTs7C4KUkg=; b=K
	4ybXZp15ANsHTaZMA28J3SQTYgFux/9M2vCHO1iDkmmzopRG+9NaolZzgASY1Dcp
	eYz+W+URnu5RQUdCKYjRPzQw+cPTI7IUEIBYNjbJJyJzrxRK/61baXMzwe9yvvKQ
	dewi5cyXWtpWpKRtKQAYiSbRYnOIXakUQs8EhpxltzUS1ar1r8MNSkFhRewPKebg
	+avsOXIbGxWb9GTUen7YWGUDklqZSn/ClC6mYupaZESLdl6s3ZQfM31ipULNn7OE
	ATDT+wIanyaFXCA20NrVuk2SqnjDl7TVd4/wRRyWFyLkvP3HLNfhmDiBoF7GXNWR
	cfbE0KiYsVdxmWazlUuCA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796399466; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:LOst6b2cUVTFln5GIeBDF0rjem4DFpZ7xg7hhnRCgSm2VSe
	wMJREYWJE02DBE1OV9XfSllXBkieanmGJtEnzLils3mRi3mD6BPirWEqcp3tzx9u
	oakoSkhJZQJAtPRXALVq1s+LOMfZwnYZ2M8Zs0xZ/DIAEzJTTyG73J8ECEUSKEmE
	FMkEh8aoO1IyCxcreXdL34nZcD/KY7ODt9nVBCqVmhhRW0vmaH7dFXrewzpgj4WU
	0xFNYkgMStEjCT1PB8+kuTwXBHhW85+A1T7rHKr62RT00cdVodwGqszEgz7qM2XK
	yR0160eqpdxyZdspkYojhiDIEy/rNAby247tpcg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mAclfWWrCKOnUiG3yPyjQxpcct+h6b7QGdzb43Y32nc=:w9iqL4z7dk9ahqB/aLgbiNC8TnKsF/I2QRSh8HyipmM=;
X-ME-Sender: <xms:auESazziSU8NN0gNebuuHPdRICiO0oC88etpPXt5bOMl_1ERbQiNQQ>
    <xme:auESa2EPlpasmZjTwnb5ifsNqnPUTg_mKmHU4t_v7ra7YL65O-GlIFKKpnULa4ypB
    pTkrAlxK3PGgCzb8f-6FvtHFod5-hzNvDDLR6NO4m3V4YK0rufWVtCH>
X-ME-Proxy-Cause: dmFkZTFw0cvRCAPCRhuC4iobsRIhOeRrPA9J0aXEA0BAvsSxrcgzBOXV0N3ZdCbL4NQstH
    Lri1o/jgSX2gaYOy1Ue8xHNqoi1yZgOj3DCJnM7eKqc7UAsZEBxvMTdWwNoPohxsYQsiTl
    h9OYzl9Z74otPTEvxj3Pq8CN79tVDAJwDZYobSv3h6Gh9UGdqYwNe8RrQQDt3rZvi3gGDm
    Lq5/4/mIlplIXrrgBwsZ6zNfss9bY+8J29FQ27TY2mTrAYKpTKdDusipl9bOhQWWHrcJoK
    yShkfANW5pXY7/jdm74ESef3Z2LgmNFhInL2l1h/qJNluUNmdXtTiKSnCn8MmeUE7Ulwd9
    jEkrdkEm+dNmu18uRl8NMqFg3yFf9GssIrEpHsk9/awZB//XSFugHg/Kmv/TQqRA0It3v7
    HNMSXNg2csevGshDWLRyY92ej4W3XrHkwEzSZZ0Mba4ptV1nBBcx+N3CJeV5T5d2ITzdpY
    6E6wk/j1sARN7gRC8xPpqoPDBSTCUSmy/XZHMJAeHLimNbOjJOhSllp9WxvFR28+XMUw1U
    GSu00z79/j2tsszjVq+ISlFNz7e/G+CbXDHcTYEe4L4MaQ8iVnQNMDri+B7dTMQD5iE4hF
    wFNVgAyI3Fp9Ajrg6LysgiD4lv1cwWsusaqOVqNc9uQ0xji951ARtkF3Mx5A
X-ME-Proxy: <xmx:auESawVMuGIzyKHsZnhuLBB8k-2PFmQEecVQQGuNqPSCKAaA5dbMLQ>
    <xmx:auESa23gLgZt4CdE_DoAwze6wUt66wx8on873cPTo0nfqZ-kw-AVhw>
    <xmx:auESa2pYVxULE8AIOOzGnsZqrQl6k5vv9VCsqMVqbFA3hBdqn1MX0g>
    <xmx:auESa1VPB4zT3Zogktyeku9shBTf5_eDqNQkJGNqbzVSBN7JmDNJSQ>
    <xmx:auESa85oYpQI38wfdt2tZPnkGtEXALRnoAw7Vg_fmAe0mSSF08dFb20y>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 1874B2C00085; Fri,  4 Dec 2026 10:51:06 -0500 (EST)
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
X-ThreadId: AUK7wyvxIXg-
Date: Fri, 04 Dec 2026 10:50:45 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Rong Zhang" <i@rong.moe>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <9ee2aa49-ca99-4508-b016-6af733930682@app.fastmail.com>
In-Reply-To: <88914ac8c8bd4469ab2e1f13205c62d969dc26b8.camel@rong.moe>
References: <mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-9-mpearson-lenovo@squebb.ca>
 <88914ac8c8bd4469ab2e1f13205c62d969dc26b8.camel@rong.moe>
Subject: Re: [PATCH 08/13] platform/x86: lenovo: Move TLMI helper functions into
 wmi-helpers
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 4, 2026, at 8:49 AM, Rong Zhang wrote:
> Hi Mark,
>
> On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
>> The tlmi_populate_string_buffer and tlmi_request are going to be
>> needed in the upcoming tlmi-auth module, as well as the current
>> tlmi-config module.
>> 
>> As we can't have circular dependencies they need to move out of
>> tlmi-config.
>> 
>> The wmi-helpers module already provides helper functions for the
>> Lenovo Legion platforms, and seems a logical place for these to
>> move too.
>> 
>> Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
>> ---
>>  drivers/platform/x86/lenovo/Kconfig       |  1 +
>>  drivers/platform/x86/lenovo/tlmi-config.c | 59 +-------------------
>>  drivers/platform/x86/lenovo/wmi-helpers.c | 65 ++++++++++++++++++++++-
>>  drivers/platform/x86/lenovo/wmi-helpers.h |  5 ++
>>  4 files changed, 72 insertions(+), 58 deletions(-)
>> 
>> diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/x86/lenovo/Kconfig
>> index 16569406c946..c59461cf5f4a 100644
>> --- a/drivers/platform/x86/lenovo/Kconfig
>> +++ b/drivers/platform/x86/lenovo/Kconfig
>> @@ -218,6 +218,7 @@ config THINKPAD_LMI
>>  	depends on ACPI_WMI
>>  	depends on DMI
>>  	select FW_ATTR_CLASS
>> +	select LENOVO_WMI_HELPERS
>
> Ba aware of
> https://msgid.link/f8815e94ddc161495ca80b04d7e3388549edafeb.camel@rong.moe
> if you'd need to rebase on top of David's series.
>
Ack - I figured the review process was going to be a rough ride for this series. I'm sure I'll be rebasing a few times before we're done.
I actually wonder if I'll need to move this whole driver....

>>  	help
>>  	  This driver allows changing BIOS settings on Lenovo machines whose
>>  	  BIOS support the WMI interface.
>> diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/platform/x86/lenovo/tlmi-config.c
>> index ddbf0307f810..bb9c5f720c24 100644
>> --- a/drivers/platform/x86/lenovo/tlmi-config.c
>> +++ b/drivers/platform/x86/lenovo/tlmi-config.c
>> @@ -22,6 +22,7 @@
>>  #include <linux/types.h>
>>  #include <linux/wmi.h>
>>  #include "think-lmi.h"
>> +#include "wmi-helpers.h"
>>  
>>  #define TLMI_CONFIG_GUID "816E5C9E-3E99-4385-AA5A-7353E14B781B"
>>  
>> @@ -33,63 +34,6 @@ static DEFINE_MUTEX(tlmi_config_lock);
>>  
>>  /* ---- Helper functions---- */
>>  
>> -static ssize_t tlmi_populate_string_buffer(char *buffer, size_t buffer_len, const char *str)
>> -{
>> -	struct wmi_string *wmistr = (struct wmi_string *)buffer;
>> -	u16 len;
>> -	int ret;
>> -
>> -	if (!str || !buffer)
>> -		return -EINVAL;
>> -
>> -	ret = wmi_string_from_utf8s((struct wmi_string *)buffer, buffer_len, str, strlen(str));
>> -	if (ret < 0)
>> -		return ret;
>> -
>> -	len = le16_to_cpu(wmistr->length);
>> -	wmistr->length = cpu_to_le16(len - 2); /* Remove the extra null added */
>> -	return len; /* minus extra null and + the length field */
>> -}
>> -
>> -/* Send request to BIOS and scan return buffer for error codes */
>> -static int tlmi_request(struct wmi_device *wdev, u8 instance, u32 method_id,
>> -			struct wmi_buffer *wmibuf)
>> -{
>> -	struct wmi_buffer wmibuf_return = {0, NULL};
>> -	char errstr[32];
>> -	int ret;
>> -
>> -	ret = wmidev_invoke_method(wdev, instance, method_id, wmibuf, &wmibuf_return,
>> -				   sizeof(struct wmi_string));
>> -	if (!ret && wmibuf_return.data) {
>> -		/* extract error string */
>> -		if (wmibuf_return.length < 2 || wmibuf_return.length > sizeof(errstr) * 2)
>> -			ret = -EINVAL;
>> -		else
>> -			ret = wmi_string_to_utf8s((struct wmi_string *)wmibuf_return.data, errstr,
>> -						  sizeof(errstr));
>> -		kfree(wmibuf_return.data);
>> -		if (ret < 0)
>> -			return ret;
>> -
>> -		if (!strcmp("Success", errstr))
>> -			return 0;
>> -		else if (!strcmp("Not Supported", errstr))
>> -			return -EOPNOTSUPP;
>> -		else if (!strcmp("Invalid Parameter", errstr))
>> -			return -EINVAL;
>> -		else if (!strcmp("Access Denied", errstr))
>> -			return -EACCES;
>> -		else if (!strcmp("System Busy", errstr))
>> -			return -EBUSY;
>> -		else if (!strcmp("System Locked", errstr))
>> -			return -EACCES;
>> -		dev_warn(&wdev->dev, "Unknown error condition %s\n", errstr);
>> -		return -EIO;
>> -	}
>> -	return ret;
>> -}
>> -
>
> What? Wasn't these just introduced before? Could you add them to the
> right place from the beginning?
>
Probably a bad call on my part - a little bit part of how I went about developing the driver and building up the patchset.
I'll move this up much earlier in the series and get rid of the move if that helps.

>>  static ssize_t common_type_show(char *possible_values, char *buf)
>>  {
>>  	if (possible_values) {
>> @@ -477,6 +421,7 @@ static struct wmi_driver tlmi_config_driver = {
>>  
>>  module_wmi_driver(tlmi_config_driver);
>>  
>> +MODULE_IMPORT_NS("LENOVO_WMI_HELPERS");
>>  MODULE_IMPORT_NS("TLMI-ATTR");
>>  MODULE_IMPORT_NS("TLMI-AUTHDATA");
>>  MODULE_DEVICE_TABLE(wmi, tlmi_config_id_table);
>> diff --git a/drivers/platform/x86/lenovo/wmi-helpers.c b/drivers/platform/x86/lenovo/wmi-helpers.c
>> index 687caa226263..e735771bb8d7 100644
>> --- a/drivers/platform/x86/lenovo/wmi-helpers.c
>> +++ b/drivers/platform/x86/lenovo/wmi-helpers.c
>> @@ -1,6 +1,6 @@
>>  // SPDX-License-Identifier: GPL-2.0-or-later
>>  /*
>> - * Lenovo Legion WMI helpers driver.
>> + * Lenovo Legion and TLMI WMI helpers driver.
>>   *
>>   * The Lenovo Legion WMI interface is broken up into multiple GUID interfaces
>>   * that require cross-references between GUID's for some functionality. The
>> @@ -13,6 +13,10 @@
>>   * drivers uses a common procedure to get data from the WMI interface,
>>   * enumerated here.
>>   *
>> + * TLMI interface uses multiple GUID interfaces for BIOS settings and
>> + * authentication settings. A common procedure is used to get data from the
>> + * WMI interface and check for return error strings.
>> + *
>>   * Copyright (C) 2025 Derek J. Clark <derekjohn.clark@gmail.com>
>>   */
>>  
>> @@ -33,6 +37,65 @@
>>  /* Thermal mode notifier chain. */
>>  static BLOCKING_NOTIFIER_HEAD(tm_chain_head);
>>  
>> +ssize_t tlmi_populate_string_buffer(char *buffer, size_t buffer_len, const char *str)
>
> Why not void *buffer?
>
>> +{
>> +	struct wmi_string *wmistr = (struct wmi_string *)buffer;
>> +	u16 len;
>> +	int ret;
>> +
>> +	if (!str || !buffer)
>> +		return -EINVAL;
>> +
>> +	ret = wmi_string_from_utf8s((struct wmi_string *)buffer, buffer_len, str, strlen(str));
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	len = le16_to_cpu(wmistr->length);
>> +	wmistr->length = cpu_to_le16(len - 2); /* Remove the extra null added */
>> +	return len; /* minus extra null and + the length field */
>> +}
>> +EXPORT_SYMBOL_NS_GPL(tlmi_populate_string_buffer, "LENOVO_WMI_HELPERS");
>
> I believe this helper can be named lwmi_* as it's not coupled with
> thinklmi...
>
Sure

>> +
>> +/* Send request to BIOS and scan return buffer for error codes */
>> +int tlmi_request(struct wmi_device *wdev, u8 instance, u32 method_id,
>> +		 struct wmi_buffer *wmibuf)
>
> ...while this is coupled with thinklmi, so this can be named tlmi_*.
>
Thanks
Mark
