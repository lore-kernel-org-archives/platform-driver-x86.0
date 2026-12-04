Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398885;
	b=gfhUy9l0iaaknldua2SPDFllG2nOqGwEiVdd3Z9Hs6lCkWS3ZJsQzSadD1RCfpRutr8z
	 aD2c5dLDoxUin/0DVNPN7cKRAB4ZmK7xe/3SpXA98d5MgHDm8Yewn7A1qd2/o+DhxHMsL
	 sf1BRw2XLyvLujWP1+jhUUGEfonoLd1RI72pBYuuxvlITu5pMvw5EzeUYCpu+YlaCZFNH
	 xeX4YchNY3xAvzk98xphxVOeI7D7IFmnlEvyz3kcEWiQuRd7KIFQnnb3PYwW/mKRw894p
	 sre1mFdR3PKQGeZp4xCHHzP6pkTcRXQBh7biHeGq2oKTBpTDDD2HSe+TfCHREhPk30g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398885;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=idUL3OuvuEE2f1TY3CPRuOabr+g6zi1GW+kos3+YqgE=;
	b=i56Jm5pZA4wyebgH+/hUiTETlM4Y8MufeclTWgiPfY0CbCUe+cK18nzJTpZ77BJCs9i7
	 Fe6RJIw/jtMKaS+JsEGfu/5CplicwVYPZoH3Y8lo1pvW14atmyxl90Xuv150ghvC64TgS
	 sPQ2wEJGbpTwByIsbcW71zF4Qt8i4hwM0Oz7pmTq74wZK1r6nyeuvrng5rpmHkdEf0dGC
	 sAf5diYYBmtVbDBno0oCkMi3Jr+di0EsaSe7KN/p90O9h2iZJSybp3ui0bSM1RaZmBwjE
	 E57CoXT1rCsN8dU++EWCMxrn+vRB8VNHAFzAX2nhHV0HHf7ovR4sS0Qb4wBAUoIlDdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=IMGzEy16;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=37UfvsED;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8C3606A33D
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 15:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8C3606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=IMGzEy16;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=37UfvsED
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 91FC41400166
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 10:41:23 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 10:41:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796398882;
	 x=1796485282; bh=idUL3OuvuEE2f1TY3CPRuOabr+g6zi1GW+kos3+YqgE=; b=
	IMGzEy16Mojn8fS96qBfe6U8uX1SDn6vBa/DXcGQppZIyZfwf+YECNEKljmn268d
	gnniPErXCPxoDCerphQ5UJC/dVCa91mcknPg83GEgCvprHdM+LPP4OMNK81XpEKr
	GpyVoY0Kraf8qLklrI0jGJAR/gx6yTjIA52J+UGB7OgNZSsC2jVWyEG/ZKywybkV
	PSrpoq6NiqTfKwTQEqtf/oT3ifWHeAkIOaWEOjeEtW2a5c8z5QepWXHFk4IYS+zW
	2v700twQ2gy56aorCMDWoW0CsQbOG1Qh4EiB1hNrjOdGabHcFooDFbh08tfgdKBk
	MN0z0GBR483PU9HfvKEKNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796398882; x=
	1796485282; bh=idUL3OuvuEE2f1TY3CPRuOabr+g6zi1GW+kos3+YqgE=; b=3
	7UfvsEDREgzmVIJM15P95zeGiBdWUCEQYcVxmohBfyPQIxa0VX17bqdHn9YyIXbe
	qucir7pVIQYp6CDPHhWtkmeNqRCqdzRrhMpdAL2mix1Z9ww1yP3cESXKqpA3rbeq
	kkd6YTXXop7JEKICBcnAv3JatvVTugDajqSD4eBsFqZY2X8CkolMFfSOhvtWy1kO
	Y3u+ZjFHFLcob/3idlbqt4sHyWD+1cq1a6bbDIH4kUXX3ToEMq8UZod8Y2v477hB
	w6q1FmKPQy+/APYegkKEZI9FHL88jiGjkoW04CnyD3ww7vf3kKDgfzUudT7kMHKT
	NOtZhdn3DxhOs8fRBrlyQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796398882; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:S96u9fyD/8dgDI/KAwPGh1nFIAu+I37GjixELe1XfXCGrVw
	tFfn3BLrZMkHx8JVC2qXIHWkBux1bHIcMaLUyK/0YKivxrYSr6A83UcdjKixyhuo
	BfIW/CeSwNUANg2F5VaxMTCOmWxgnvYvNgNAx6ebdnNHlv0uXUif3edaa8HgeYSo
	mzai3ErMn7KGu1J6seJXasRlsijjuBm8qNjnBJQKsYLNqDDjM9o/TOuV2fD5zIQr
	TOY5TG6Ub+ENu8Nno7+Az2HrwSR5r/v2tXRGVM4WMEdMcb899LYA3/Nu92EEnBej
	JDhOGT3KUfopd9JPZ9Wpdi07WK0URADTGR+KU7A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:A8A9R4f0P7/fYLjwPBn6ZNUeQC8/LDO5RhSRlBmr6/E=:uu1KF5hYpRoSxJ87S+bGlQ76uGTcX7OrahA7+4YV6Rg=;
X-ME-Sender: <xms:It8Sa61CIaawY_ADL-M5Kod36F4K9MDFCR5DxESbgeGMx6tyli0wdw>
    <xme:It8Sa36lG_cMCF8FCTyKY7r7cmgezk1mf4cgQRK455RpGsRzJk0qcRNK7sgcwqFf-
    H8KPyQEZHp4F-YsO_knYrc2veuqIOTPwnCJ3vdZuPNlA2Sud7DS_XPF>
X-ME-Proxy-Cause: dmFkZTEBXlncSncUw/3w6+dFQmwg3Xtl8TMzAUTp8XbueoDtyDsO6QUuyMhxpZV+/LK5tK
    lSXR9qW5qL7Mla7vU1NNEOZXF7ScsCdzo/UWs73sB1sWbOGCXDFg3bY0NY27zPsmNcdv4x
    C2SVVkXEWy79fL9ZgBgtH2Ddqgl7HpRt/uw+/MqeE/amD2mUAjAG3I8slZPerMhFDUesAm
    fBIvFR8n0R3CfKRhLxOK7vWiUkaYN5EQ/WSbvQ7wGJidKX83EZYy6nmCru5NmZHXhY51zv
    nP7uqTzrWjDDNqt+barIeR6u2iPJ8ZlpKJpxqQZd4K53ogDq2mvj6nBuxfPEBHS4QMQjFG
    qbGBhCKYgFaBrq+FIyWQYGpsRPZaKAR3KwydJspSpx9msyDM9A8xQkPxoaAmectQIPb10U
    XkX2Z/6YO3B3EAP/6bEeVnM/t6TDuK2r1foPTIfimebNhJItwn1PBzjrKcD8rYg5J04uMQ
    OXYb3kRtBJaAQPwY42Lv7AEvUIXyMKch0IdbV2pfUgc0//WsqICHLzQcKW31GR8xGFu91T
    un318t12l+WWHUs63l2IKyoBuKxN2c0H8dy/XEZiBN1+5gis6YwcuqPjn61HMMbrRehhEN
    n16qEURBrTJg/oGFvvEg55yldxvjVUkg/onUTLinrTQDrEMdEkBPOw7rmwHw
X-ME-Proxy: <xmx:It8Sayb2JYF99R8QF9kDm50PYrlFQNZfXeqaqCq36X5xauaFa1SOOQ>
    <xmx:It8Sa3r2JfYlDNM-YMDJrHC1AIf9FrZ1iGrDlATZOgl31diygntaLg>
    <xmx:It8Sa_NpV9mznzdTL1kfRdelpS9QA1e3-Y4O2SO8nvy4b7Un2G1l3w>
    <xmx:It8Sa6rcGwguQJHcellGFs8HmmB4RogBi-MzoHGpmNFpTjQYnpdIDg>
    <xmx:It8Sa5RFZ0fjIEDPSGTaVSRwOHw0hKJugSPHrddHkWGvArUQky4dprAp>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 1906B2C00085; Fri,  4 Dec 2026 10:41:22 -0500 (EST)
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
X-ThreadId: AXbU8V2B7AcF
Date: Fri, 04 Dec 2026 10:41:01 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Rong Zhang" <i@rong.moe>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <c7cf1c6f-bf62-45f3-806b-6f4cb6cd6a35@app.fastmail.com>
In-Reply-To: <cf568550a9d43376c3a004d4c55aaeabff6b4639.camel@rong.moe>
References: <mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-7-mpearson-lenovo@squebb.ca>
 <cf568550a9d43376c3a004d4c55aaeabff6b4639.camel@rong.moe>
Subject: Re: [PATCH 06/13] platform/x86: lenovo: tlmi: Add BIOS attributes sysfs
 entries
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 4, 2026, at 8:44 AM, Rong Zhang wrote:
> Hi Mark,
>
> On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
>> Implement the sysfs entries for the attribute settings, along with the
>> ability to modify and query them.
>> 
>> Implement the save_settings and pending_reboot sysfs entries.
>> 
>> Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
>> ---
>>  drivers/platform/x86/lenovo/think-lmi.h   |   1 +
>>  drivers/platform/x86/lenovo/tlmi-attr.c   |   4 +-
>>  drivers/platform/x86/lenovo/tlmi-config.c | 362 ++++++++++++++++++++++
>>  3 files changed, 366 insertions(+), 1 deletion(-)
>> 
>> diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x86/lenovo/think-lmi.h
>> index 82f3644b9089..07a235b3a886 100644
>> --- a/drivers/platform/x86/lenovo/think-lmi.h
>> +++ b/drivers/platform/x86/lenovo/think-lmi.h
>> @@ -148,5 +148,6 @@ struct think_lmi {
>>  /* Used by tlmi to sync the different sub-drivers */
>>  struct component_match;
>>  void tlmi_attr_match_add(struct device *master, struct component_match **matchptr);
>> +void tlmi_attr_release_setting(struct tlmi_attr_setting *setting);
>>  
>>  #endif /* !_THINK_LMI_H_ */
>> diff --git a/drivers/platform/x86/lenovo/tlmi-attr.c b/drivers/platform/x86/lenovo/tlmi-attr.c
>> index 04c2ecf5053b..8818010a45cd 100644
>> --- a/drivers/platform/x86/lenovo/tlmi-attr.c
>> +++ b/drivers/platform/x86/lenovo/tlmi-attr.c
>> @@ -21,7 +21,7 @@
>>  #include <linux/wmi.h>
>>  #include "think-lmi.h"
>>  
>> -static void tlmi_attr_release_setting(struct tlmi_attr_setting *setting)
>> +void tlmi_attr_release_setting(struct tlmi_attr_setting *setting)
>
> This was introduced by the previous patch. Please avoid unnecessary back-
> and-forth changes.
>
Sure. The change is just because in this patch tlmi-config needs to use that function - hence the change, but not a problem

>>  {
>>  	if (setting) {
>>  		list_del(&setting->node);
>> @@ -33,6 +33,7 @@ static void tlmi_attr_release_setting(struct tlmi_attr_setting *setting)
>>  		kfree(setting);
>>  	}
>>  }
>> +EXPORT_SYMBOL_NS_GPL(tlmi_attr_release_setting, "TLMI-ATTR");
>>  
>>  #define ATTRDATA_ENTRIES 8 /*number of entries returned from BIOS */
>>  
>> @@ -157,6 +158,7 @@ static void tlmi_attr_component_unbind(struct device *attr_dev, struct device *c
>>  	struct tlmi_attr_setting *attr, *na;
>>  	struct think_lmi *td = d;
>>  
>> +	/* This should not be needed - but make sure settings list is clear */
>>  	list_for_each_entry_safe(attr, na, &td->settings, node)
>>  		tlmi_attr_release_setting(attr);
>>  }
>> diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/platform/x86/lenovo/tlmi-config.c
>> index 9f57b0ba8dc5..ef5efae2e395 100644
>> --- a/drivers/platform/x86/lenovo/tlmi-config.c
>> +++ b/drivers/platform/x86/lenovo/tlmi-config.c
>> @@ -18,6 +18,7 @@
>>  #include <linux/mutex.h>
>>  #include <linux/mutex_types.h>
>>  #include <linux/stddef.h>
>> +#include <linux/string_helpers.h>
>>  #include <linux/types.h>
>>  #include <linux/wmi.h>
>>  #include "think-lmi.h"
>> @@ -28,6 +29,359 @@
>>  #define SET_ID          1
>>  #define SAVE_ID         2
>>  
>> +static DEFINE_MUTEX(tlmi_config_lock);
>> +
>> +/* ---- Helper functions---- */
>> +
>> +static ssize_t tlmi_populate_string_buffer(char *buffer, size_t buffer_len, const char *str)
>> +{
>> +	struct wmi_string *wmistr = (struct wmi_string *)buffer;
>> +	u16 len;
>> +	int ret;
>> +
>> +	if (!str || !buffer)
>> +		return -EINVAL;
>> +
>> +	ret = wmi_string_from_utf8s((struct wmi_string *)buffer, buffer_len, str, strlen(str));
>
> Use wmistr you introduced above.
>
> Passing buffer_len is incorrect, see also
> drivers/platform/wmi/tests/string_kunit.c for examples.
>
This function gave me so many headaches. Thanks for the pointers.

>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	len = le16_to_cpu(wmistr->length);
>> +	wmistr->length = cpu_to_le16(len - 2); /* Remove the extra null added */
>> +	return len; /* minus extra null and + the length field */
>> +}
>> +
>> +/* Send request to BIOS and scan return buffer for error codes */
>> +static int tlmi_request(struct wmi_device *wdev, u8 instance, u32 method_id,
>> +			struct wmi_buffer *wmibuf)
>> +{
>> +	struct wmi_buffer wmibuf_return = {0, NULL};
>
> = {};

ack

>
>> +	char errstr[32];
>> +	int ret;
>> +
>> +	ret = wmidev_invoke_method(wdev, instance, method_id, wmibuf, &wmibuf_return,
>> +				   sizeof(struct wmi_string));
>> +	if (!ret && wmibuf_return.data) {
>> +		/* extract error string */
>> +		if (wmibuf_return.length < 2 || wmibuf_return.length > sizeof(errstr) * 2)
>
> The buffer's length contains the wmi_string's length field, why not
> subtract it? And you didn't check the wmi_string's validity.
>
Not following this one I'm afraid - but I assume it's the same as what sashiko has highlighted? Let me know if you mean something different to sashiko.

>> +			ret = -EINVAL;
>> +		else
>> +			ret = wmi_string_to_utf8s((struct wmi_string *)wmibuf_return.data, errstr,
>> +						  sizeof(errstr));
>> +		kfree(wmibuf_return.data);
>
> Why not:
>
> 	if (...)
> 		return -EINVAL;
>
> 	struct wmi_string *wmistr __free(kfree) = wmibuf_return.data;
>
> 	ret = wmi_string_to_utf8s();
>
Ack - that does look better

>> +		if (ret < 0)
>> +			return ret;
>> +
>> +		if (!strcmp("Success", errstr))
>> +			return 0;
>> +		else if (!strcmp("Not Supported", errstr))
>> +			return -EOPNOTSUPP;
>> +		else if (!strcmp("Invalid Parameter", errstr))
>> +			return -EINVAL;
>> +		else if (!strcmp("Access Denied", errstr))
>> +			return -EACCES;
>> +		else if (!strcmp("System Busy", errstr))
>> +			return -EBUSY;
>> +		else if (!strcmp("System Locked", errstr))
>> +			return -EACCES;
>> +		dev_warn(&wdev->dev, "Unknown error condition %s\n", errstr);
>> +		return -EIO;
>
> -EPROTO?
>
Ack - that's nicer

>> +	}
>> +	return ret;
>> +}
>> +
>> +static ssize_t common_type_show(char *possible_values, char *buf)
>> +{
>> +	if (possible_values) {
>> +		/* Figure out what setting type is as BIOS does not return this */
>> +		if (strchr(possible_values, ';'))
>> +			return sysfs_emit(buf, "enumeration\n");
>> +	}
>> +	/* Anything else is going to be a string */
>> +	return sysfs_emit(buf, "string\n");
>> +}
>> +
>> +static ssize_t common_current_value_store(char *name, const char *buf, int wmi_id,
>
> `name' should be const char * if you are not intended to manipulate it.
>
>> +					  struct think_lmi *td)
>> +{
>> +	char *new_setting __free(kfree) = NULL;
>> +	char *wmidata __free(kfree) = NULL;
>
> Move them to where the resources are allocated.
>
>> +	size_t namelen, valuelen;
>> +	struct wmi_buffer wmibuf;
>> +	char *start;
>> +	int ix = 0;
>> +
>> +	/* If a save has been done then a reboot is needed */
>> +	if (td->reboot_required)
>> +		return -EPERM;
>> +
>> +	/* Strip out CR if one is present */
>
> \n is LF.
>
>> +	new_setting = kstrdup_and_replace(buf, '\n', '\0', GFP_KERNEL);
>> +	if (!new_setting)
>> +		return -ENOMEM;
>
> I am not in favor of the idea of abusing kstrdup_and_replace(), because:
>
> - Only the trailing LF should be stripped
> - You don't take the advantage of the sysfs buffer size
>
> I'd suggest:
>
> 	if (size && buf[size - 1] == '\n')
> 		size -= 1;
> 	if (!size)
> 		return -EINVAL;
>
> 	char *new_setting __free(kfree) = kmemdup_nul(buf, size, GFP_KERNEL);
>
> If LF in between is not allowed, please return -EINVAL instead of
> silently clipping the string.
>

Funnily enough this bit is borrowed directly from think-lmi. It's probably not needed here as the FW teams are giving much cleaner strings now...but seemed sensible to keep it just in case.

Personally I prefer the original but I don't feel strongly about it.

>> +
>> +	/* Calculate and alloc buffer for command string */
>> +	namelen = struct_size_t(struct wmi_string, chars, strlen(name) + 1);
>> +	valuelen = struct_size_t(struct wmi_string, chars, strlen(new_setting) + 1);
>> +	wmibuf.length = namelen + valuelen;
>> +	wmidata = kzalloc(wmibuf.length, GFP_KERNEL);
>> +	wmibuf.data = wmidata;
>> +	if (!wmibuf.data)
>> +		return -ENOMEM;
>> +
>> +	/* build argument buffer from inputs */
>> +	start = wmibuf.data;
>> +	ix = tlmi_populate_string_buffer(start, namelen, name);
>> +	if (ix < 0)
>> +		return ix;
>> +
>> +	start += ix;
>> +	ix = tlmi_populate_string_buffer(start, valuelen, new_setting);
>> +	if (ix < 0)
>> +		return ix;
>> +
>> +	return tlmi_request(td->config_wdev, 0, wmi_id, &wmibuf);
>> +}
>> +
>> +/* ---- Attribute sysfs ---- */
>> +static inline struct tlmi_attr_setting *to_tlmi_attr_setting(struct kobject *kobj)
>> +{
>> +	return container_of(kobj, struct tlmi_attr_setting, kobj);
>> +}
>> +
>> +static ssize_t display_name_show(struct kobject *kobj, struct kobj_attribute *attr,
>> +				 char *buf)
>> +{
>> +	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
>> +
>> +	return sysfs_emit(buf, "%s\n", setting->display_name);
>> +}
>> +
>> +static ssize_t current_value_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
>> +{
>> +	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
>> +
>> +	guard(mutex)(&tlmi_config_lock);
>> +
>> +	if (!setting->current_value)
>> +		return sysfs_emit(buf, "unknown\n");
>> +	return sysfs_emit(buf, "%s\n", setting->current_value);
>> +}
>> +
>> +static ssize_t possible_values_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
>> +{
>> +	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
>> +
>> +	return sysfs_emit(buf, "%s\n", setting->possible_values);
>> +}
>> +
>> +static ssize_t type_show(struct kobject *kobj, struct kobj_attribute *attr,
>> +			 char *buf)
>> +{
>> +	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
>> +
>> +	return common_type_show(setting->possible_values, buf);
>> +}
>> +
>> +static ssize_t current_value_store(struct kobject *kobj,
>> +				   struct kobj_attribute *attr,
>> +				   const char *buf, size_t count)
>> +{
>> +	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
>> +	struct think_lmi *td = dev_get_drvdata(&setting->wdev->dev);
>> +	int ret;
>> +
>> +	guard(mutex)(&tlmi_config_lock);
>> +
>> +	ret = common_current_value_store(setting->name, buf, SET_ID, td);
>> +	if (!ret) {
>> +		char *s;
>> +
>> +		td->save_required = true;
>> +		/* Update setting so read back shows correctly */
>> +		s = kstrdup_and_replace(buf, '\n', '\0', GFP_KERNEL);
>
> ??? Please don't repeat the same operation twice.

Yep - fair.
>
>> +		kfree(setting->current_value);
>> +		/* if kstrdup fails, we'll handle it in the show */
>> +		setting->current_value = s;
>> +		return count;
>> +	}
>> +	return ret;
>> +}
>> +
>> +static struct kobj_attribute attr_display_name = __ATTR_RO(display_name);
>> +
>> +static struct kobj_attribute attr_possible_values = __ATTR_RO(possible_values);
>> +
>> +static struct kobj_attribute attr_current_val = __ATTR_RW_MODE(current_value, 0600);
>> +
>> +static struct kobj_attribute attr_type = __ATTR_RO(type);
>> +
>> +static struct attribute *tlmi_attrs[] = {
>> +	&attr_display_name.attr,
>> +	&attr_current_val.attr,
>> +	&attr_possible_values.attr,
>> +	&attr_type.attr,
>> +	NULL
>> +};
>> +
>> +static const struct attribute_group tlmi_attr_group = {
>> +	.attrs = tlmi_attrs,
>> +};
>> +__ATTRIBUTE_GROUPS(tlmi_attr);
>> +
>> +static void tlmi_attr_setting_release(struct kobject *kobj)
>> +{
>> +	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
>> +
>> +	tlmi_attr_release_setting(setting);
>> +}
>> +
>> +static const struct kobj_type tlmi_attr_setting_ktype = {
>> +	.release        = &tlmi_attr_setting_release,
>> +	.sysfs_ops	= &kobj_sysfs_ops,
>> +	.default_groups = tlmi_attr_groups,
>> +};
>> +
>> +/* ---- sysfs entries --------------------------------------------------------- */
>> +static ssize_t pending_reboot_show(struct kobject *kobj, struct kobj_attribute *attr,
>> +				   char *buf)
>> +{
>> +	struct think_lmi *td = dev_get_drvdata(kobj_to_dev(kobj->parent));
>> +
>
> Why doesn't this need guard(mutex)(&tlmi_config_lock)?

It probably should
>
>> +	return sysfs_emit(buf, "%d\n", td->pending_changes);
>> +}
>> +
>> +static struct kobj_attribute pending_reboot = __ATTR_RO(pending_reboot);
>> +
>> +static ssize_t save_settings_show(struct kobject *kobj, struct kobj_attribute *attr,
>> +				  char *buf)
>> +{
>> +	struct think_lmi *td = dev_get_drvdata(kobj_to_dev(kobj->parent));
>> +
>
> Ditto?

ack

>
>> +	return sysfs_emit(buf, "%d\n", td->save_required);
>> +}
>> +
>> +static ssize_t save_settings_store(struct kobject *kobj, struct kobj_attribute *attr,
>> +				   const char *buf, size_t count)
>> +{
>> +	struct think_lmi *td = dev_get_drvdata(kobj_to_dev(kobj->parent));
>> +	char *wmidata __free(kfree) = NULL;
>> +	struct wmi_buffer wmibuf;
>> +	int ret = 0;
>> +
>> +	/* save command triggered by writing 'save' */
>> +	if (!sysfs_streq(buf, "save"))
>> +		return -EINVAL;
>> +
>> +	/* Use lock in case multiple WMI operations needed */
>> +	guard(mutex)(&tlmi_config_lock);
>> +
>> +	/* Check there is actually something to save */
>> +	if (!td->save_required)
>> +		return -ENOENT;
>
> Returning -ENOENT on a file could be confusing IMO.
>
> Though thinklmi is already doing so, sigh...
>
Yeah. I'm happy to change it to something else. Will look into that for v2.
Two wrongs don't make a right etc.

Mark
