Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398075;
	b=kN5ElaKRf+ZQ44+y5wFkDOUYFP30NpoDmC7fdFkCPibkTjl//QDX9tfTrHvASJIg0zXs
	 A38/Ga1/MaNUdaFh46izaGwIrVLedTp9KFoC5TzuGwYsYcoqy9UZvUyJr0UVIW2dXAIpB
	 oxlIiebBuR0ZbMW+A7ldKzaYnBR3aMFiQRGIqxGn5q6m8Sfi5w7sfJ6hwjdnqtI1kCK/k
	 z6nATEM4nokr/X9t5X0KQb9B34bkow0sJnCUWXX49j/r1IyWrr7YELDl8QhJ2OGRlY+j3
	 fFPkzFi79H9M1aoqzRpHMHG+tJtK3CEl3zkq3sYl0+YCKmgf6y/fWIsXZ4GUgV0Xj8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398075;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=X6TnQzfswQjzzTDRkdvxHmDraQe4N7KN4fmrY843+DY=;
	b=ADvlATIlWLL2vEEt8+t+z3ZdQazolmBUcCFyQzFIORcyFlA6tECwVg1HQi6V/VioI4fA
	 zzx9X295yo38RiWhvHLDCG8vAnPsq1boV6hCSax5s0kkGFmOCJFd7FgjH9Rnq4cg+3NuV
	 5t7oZK3u8PAKhCREOV/SGYmNlcE+3YwODqWrsqPBHNqUEQsRpwo3sQNAmWkKw0zhucA8R
	 CTMAGky3d3GWV4YXVI2TJnQuQCAysqMz2hrieua1Ao49ntHE8ySUTaqaFk677w1a9vLMm
	 TH8j4QbBJzt7bhSxm6ARx3K1cM+dCGwABb1/MPJqLa5dMSoualp1Q6yCSEaSyBaS1HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=RWTb9RsX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0vlacO9h;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1C0606A32D
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 15:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=RWTb9RsX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0vlacO9h
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfout.phl.internal (Postfix) with ESMTP id 73E98EC0B4B
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 10:27:53 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 10:27:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796398072;
	 x=1796484472; bh=X6TnQzfswQjzzTDRkdvxHmDraQe4N7KN4fmrY843+DY=; b=
	RWTb9RsXJ06I/A+waAUL0I8cEtC9L9aFuloQtQ1Eor801Epie6nTu+DgxiA7h9Wz
	E7nr9HYtg4fah9wli1PsRSB2opyXK0gPq3nDWZa+btuUVT/zgyYsmdpZMNrCvNgp
	cicFNvXO4BsGyezIvs4LRY7vqehqlE6RQXJ1Iq9lmmKm4p9iBCzlzTg005z0Vd4K
	fgvww/uiGdHvJbn9nPAPoS19Vy442z8FfY6g8rbHhfRrmsWzZt3HeHQqW/uRargV
	/B4KjCQ8G1olhJqE7RvlrB9+QYNiDoc19qnSTjacxsD0XZmHyYab6eVz+G5hwGiE
	mFNbmHFFcifm3Km7ySbk9w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796398072; x=
	1796484472; bh=X6TnQzfswQjzzTDRkdvxHmDraQe4N7KN4fmrY843+DY=; b=0
	vlacO9h3yTiJtgXGlZfzeb1yD1IcHbe6/CMtipoGqfaipKLB5ULPoT16VPyNDKcp
	3SbevYdUE6pOLN+/FR+Da/8o8DbOHvLx4Jt1gJTBhKMRSi5BY1BpGM4ZZsnmhxJP
	jwvDIdDpvTjgwUHgi6sTzRPRPEWQ+yauDikgxQwn8vvu0oE3CXyh2r+cSs57NGFZ
	8Bdd0mTn3UdhqgT2ji/XR+OYfnWVSeB8/iGB56G22CqpuTzvN2dCOAH60H8unlDu
	zZ0w9boRwX9k5qzpAL9arh+g+4BpMJq8g1JxI8BAPkH6CzdAM+PCD2ayCU+5TqGf
	PkFoJK0jhLje+0nN/drMg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796398072; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:MB1xCml/1A/IDlEBD8YT0SvUGbQGEMYZlLHJf0xiVnieSDg
	CbwvnGX7rqlEKTuzClt4q2FrsX9vGmJFcR0sd3O6oa43cmDoH/LkX24dy4UZ1Q3+
	IixC4QYT1KoaWc9uO5Y2ucT9ap72EVzBVs5qvcaK3twH71EnHg106Ds9F5YI8cxj
	DanD7cs9QKgOfQ4VIp1AcIzjY8BnM7Rk11ONrdMPv1OatemXJlg2jGmmiwisSa/b
	Rn1E1JEmmNyJyMnED+F35J+/gWriOyTBqf74s0i1sUyyw7/Hmtj/WC+Gd9zW5QAm
	8kFWvX5OvQUgVebWa//sqGoAqy348sMc9W1TVIQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fwSjowcUyxfC1EF16uMhrjZJmF0AfOlfxWZ+NUT6+sE=:xmsXE6+GtthgbHa3LKQmDkGTg73ekQ3wRvggYspsCog=;
X-ME-Sender: <xms:-NsSa3CjNLYoNSoqNp5pafWotDEQlJOFwaxB6kN7KauRYmRE0YBsrA>
    <xme:-NsSa4UKD4Z8d-JHItswqoShmjbZe-7GEpcdbkAIsGZJigBw3hUqi_fg4bIzqL7Ce
    mNjo88Gr_axoA-PimQ1ydnJwFytFP07l8tykLfnl0kQXszZ52_88u4W>
X-ME-Proxy-Cause: dmFkZTGlTvYiI/APgV6YOeEhzhwirqRS9bbZoN7sLFkN4yZhY2ugoTiRlvLa+nd7j9pAHo
    WCZthhNPVF3UQ8YdPBLUvimvNmLzRZzApqb8cdI8JtcANpyTzTsG9lgv07Soy12dLc43Qg
    J2XoDRHnsaa+p3j91cEHxsmp27TK+uP/CXHisYJU88dyTdUh7HRXJh2ulHIMdasOc+WyLY
    lqnh7USSiLkZkWuSVr30CtX2ZmUr2/tx7WCihHbBPqMVjenkzNVpUarOfw5YxyNA8frU6v
    cu96wYJxedfZ39+RA/TUHXZJZ3vL/LbVuVynifZBTsy3Jl4bpunHHPMGP+seVbJ913NCX/
    FamW2zVx1v4ajnhGjVEUwf5epuZK46WNoU8m8AZYAxvls9BV3aWWTxG0Hsq6RGzLfU3Swd
    Z++gfJL6iQimB6PL/PqMHzjpr+qJ2854/GB9L1Wy1pfVPDa3uxbGdHk6u3iUy5uqanxTcD
    NzyWLxZoKRVXBoCLolvmS+Tp64FrQtCfSmF7tx4gIq8kmY2KEfZk3svDtwlUF+Odoj9nSY
    nyqSfi6FwYXPZ+Tl1tCQKUgcpLXFZpkzPrT/eao/mWKC8GSgYUmmnfEDB8WUADwpuwaimB
    MHQHQCv6vRzAoCSnOsJGvGgI7EZq/FVHBGQuGdNFL3TUMH/KeSh0LUhq04MA
X-ME-Proxy: <xmx:-NsSa_kQHu8lTRWX1VJC5Yj_sjAPdkwDjYO22WPNFUAr9rTs3PWyuA>
    <xmx:-NsSa1H0ZmXlt949YfC7-oPuDrT0MybVJCgz--hvSRgsntgOmNmz4A>
    <xmx:-NsSa36oRhCsnFN6_xymmk4KkVY4xh1r7ZJ385dhcIZDbp7I08l-1A>
    <xmx:-NsSa9lfTpDyRQJR55Ak2hMGQJ4b3pe6vCiokMuaOnGmeJDwiveEDA>
    <xmx:-NsSaxOU3kr8038fMjUzjV86cuSNrH2V56quz0Oitod9CcPvdRTtPv7X>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id E549B2C00085; Fri,  4 Dec 2026 10:27:51 -0500 (EST)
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
X-ThreadId: Ao3U9S3GNbRk
Date: Fri, 04 Dec 2026 10:27:31 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Rong Zhang" <i@rong.moe>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <794c612e-5cf8-40c1-952f-75c20014db78@app.fastmail.com>
In-Reply-To: <9f74b171fcf7b5e0525d06de4f42cd05542a5005.camel@rong.moe>
References: <mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-6-mpearson-lenovo@squebb.ca>
 <9f74b171fcf7b5e0525d06de4f42cd05542a5005.camel@rong.moe>
Subject: Re: [PATCH 05/13] platform/x86: lenovo: tlmi: New tlmi driver for common WMI
 implementation
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 4, 2026, at 8:41 AM, Rong Zhang wrote:
> Hi Mark,
>
> On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
>> Thinkpad, ThinkCenter and ThinkStation are implementing a new WMI API that
>> is common across all platforms.
>> 
>> This adds the initial infrastructure for reading in the BIOS settings.
>> 
>> The tlmi-config module provides the main interface, using the config GUID,
>> for changing settings.
>> 
>> The tlmi-attr module reads in, and verifies, the BIOS attribute settings
>> that are available.
>> 
>> Future patches will add the sysfs infrastructure needed.
>> 
>> Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
>> ---
>>  drivers/platform/x86/lenovo/Makefile      |   1 +
>>  drivers/platform/x86/lenovo/think-lmi.h   |  10 +
>>  drivers/platform/x86/lenovo/tlmi-attr.c   | 212 ++++++++++++++++++++++
>>  drivers/platform/x86/lenovo/tlmi-config.c | 119 ++++++++++++
>>  4 files changed, 342 insertions(+)
>>  create mode 100644 drivers/platform/x86/lenovo/tlmi-attr.c
>>  create mode 100644 drivers/platform/x86/lenovo/tlmi-config.c
>> 
>> diff --git a/drivers/platform/x86/lenovo/Makefile b/drivers/platform/x86/lenovo/Makefile
>> index 12816d8d5e24..d22b56553297 100644
>> --- a/drivers/platform/x86/lenovo/Makefile
>> +++ b/drivers/platform/x86/lenovo/Makefile
>> @@ -5,6 +5,7 @@
>>  #
>>  obj-$(CONFIG_IDEAPAD_LAPTOP)	+= ideapad-laptop.o
>>  obj-$(CONFIG_THINKPAD_LMI)	+= think-lmi.o
>> +obj-$(CONFIG_THINKPAD_LMI)	+= tlmi-config.o tlmi-attr.o
>>  obj-$(CONFIG_THINKPAD_ACPI)	+= thinkpad_acpi.o
>>  
>>  lenovo-target-$(CONFIG_LENOVO_WMI_HOTKEY_UTILITIES)	+= wmi-hotkey-utilities.o
>> diff --git a/drivers/platform/x86/lenovo/think-lmi.h b/drivers/platform/x86/lenovo/think-lmi.h
>> index d0d8428ee440..82f3644b9089 100644
>> --- a/drivers/platform/x86/lenovo/think-lmi.h
>> +++ b/drivers/platform/x86/lenovo/think-lmi.h
>> @@ -12,6 +12,8 @@
>>  #define TLMI_LANG_MAXLEN       4
>>  #define TLMI_INDEX_MAX        32
>>  
>> +#define TLMI_ATTRIBUTE_GUID "4B79FBA6-FFD4-41B6-8EA8-E81CDA0F5FC3"
>> +
>>  /* Possible error values */
>>  struct tlmi_err_codes {
>>  	const char *err_str;
>> @@ -106,6 +108,9 @@ struct tlmi_attr_setting {
>>  	char *display_name;
>>  	char *possible_values;
>>  	char *current_value;
>> +	char *factory_default;
>> +	unsigned char access_level;
>> +	bool read_only;
>>  };
>>  
>>  struct think_lmi {
>> @@ -128,6 +133,7 @@ struct think_lmi {
>>  	struct device *class_dev;
>>  	struct kset *attribute_kset;
>>  	struct kset *authentication_kset;
>> +	struct wmi_device *config_wdev;
>>  
>>  	struct tlmi_pwdcfg pwdcfg;
>>  	struct tlmi_pwd_setting *pwd_admin;
>> @@ -139,4 +145,8 @@ struct think_lmi {
>>  	const struct tlmi_cert_guids *cert_guid;
>>  };
>>  
>> +/* Used by tlmi to sync the different sub-drivers */
>> +struct component_match;
>> +void tlmi_attr_match_add(struct device *master, struct component_match **matchptr);
>> +
>>  #endif /* !_THINK_LMI_H_ */
>> diff --git a/drivers/platform/x86/lenovo/tlmi-attr.c b/drivers/platform/x86/lenovo/tlmi-attr.c
>> new file mode 100644
>> index 000000000000..04c2ecf5053b
>> --- /dev/null
>> +++ b/drivers/platform/x86/lenovo/tlmi-attr.c
>> @@ -0,0 +1,212 @@
>> +// SPDX-License-Identifier: GPL-2.0-or-later
>> +/*
>> + * Lenovo TLMI attributes WMI interface driver.
>> + *
>> + * Read in the WMI configureable BIOS settings and their properties.
>> + *
>> + * This driver supports the "Common WMI" approach implemented on
>> + * Thinkpad, ThinkStation & ThinkCenter from 2027 onwards.
>> + */
>> +
>> +#include <linux/acpi.h>
>> +#include <linux/cleanup.h>
>> +#include <linux/component.h>
>> +#include <linux/container_of.h>
>> +#include <linux/device.h>
>> +#include <linux/kdev_t.h>
>> +#include <linux/kobject.h>
>> +#include <linux/module.h>
>> +#include <linux/string_helpers.h>
>> +#include <linux/types.h>
>> +#include <linux/wmi.h>
>> +#include "think-lmi.h"
>> +
>> +static void tlmi_attr_release_setting(struct tlmi_attr_setting *setting)
>> +{
>> +	if (setting) {
>> +		list_del(&setting->node);
>> +		kfree(setting->name);
>> +		kfree(setting->display_name);
>> +		kfree(setting->possible_values);
>> +		kfree(setting->current_value);
>> +		kfree(setting->factory_default);
>> +		kfree(setting);
>> +	}
>> +}
>> +
>> +#define ATTRDATA_ENTRIES 8 /*number of entries returned from BIOS */
>> +
>> +static int tlmi_attr_sanitize(const union acpi_object *obj, bool *valid)
>> +{
>> +	int i;
>> +
>> +	if (obj->type != ACPI_TYPE_PACKAGE)
>> +		return -EINVAL;
>> +
>> +	if (obj->package.count < ATTRDATA_ENTRIES)
>> +		return -EIO;
>> +
>> +	/* First six entries should all be valid strings */
>> +	for (i = 0; i < 6; i++) {
>> +		if (obj->package.elements[i].type != ACPI_TYPE_STRING)
>> +			return -EIO;
>> +		if (!obj->package.elements[i].string.pointer[0]) {
>> +			/* If first entry empty, this is just an empty slot */
>> +			return i == 0 ? 0 : -EIO;
>> +		}
>> +	}
>> +	/* Remaining two are integers */
>> +	if (obj->package.elements[6].type != ACPI_TYPE_INTEGER)
>> +		return -EIO;
>> +	if (obj->package.elements[7].type != ACPI_TYPE_INTEGER)
>> +		return -EIO;
>> +
>> +	*valid = true;
>> +	return 0;
>> +}
>> +
>> +static int tlmi_attr_create_setting(int item, struct think_lmi *td, struct wmi_device *wdev)
>> +{
>> +	struct tlmi_attr_setting *setting;
>> +	union acpi_object *obj __free(kfree) = NULL;
>> +	bool valid = false;
>> +	int ret;
>> +
>> +	obj = wmidev_block_query(wdev, item);
>> +	if (!obj)
>> +		return 0; /* No valid entry here */
>
> Could you use the modern WMI API to align with the Windows behavior? See
> wmidev_query_block().
>
Yeah....slighty embarassed I didn't actually now it's pointed out. Sigh/

>> +
>> +	/* Confirm we have a valid item */
>> +	ret = tlmi_attr_sanitize(obj, &valid);
>> +	if (!valid) {
>> +		if (ret)
>> +			pr_info("tlmi-attr: Incorrectly formatted entry %d\n", item);
>> +		return 0; /* Skip this entry */
>> +	}
>> +
>> +	char *name __free(kfree) = kstrdup(obj->package.elements[0].string.pointer, GFP_KERNEL);
>> +	if (!name)
>> +		return -ENOMEM;
>> +
>> +	char *current_value __free(kfree) = kstrdup(obj->package.elements[1].string.pointer,
>> +						    GFP_KERNEL);
>> +	if (!current_value)
>> +		return -ENOMEM;
>> +
>> +	char *possible_values __free(kfree) = kstrdup(obj->package.elements[2].string.pointer,
>> +						      GFP_KERNEL);
>> +	if (!possible_values)
>> +		return -ENOMEM;
>> +
>> +	char *factory_default __free(kfree) = kstrdup(obj->package.elements[3].string.pointer,
>> +						      GFP_KERNEL);
>> +	if (!factory_default)
>> +		return -ENOMEM;
>> +
>> +	char *display_name __free(kfree) = kstrdup(obj->package.elements[5].string.pointer,
>> +						   GFP_KERNEL);
>> +	if (!display_name)
>> +		return -ENOMEM;
>> +
>> +	setting = kzalloc_obj(*setting);
>> +	if (!setting)
>> +		return -ENOMEM;
>> +
>> +	setting->index = item;
>> +	setting->access_level = obj->package.elements[6].integer.value;
>> +	setting->read_only = obj->package.elements[7].integer.value ? true : false;
>> +	setting->name = no_free_ptr(name);
>> +	setting->current_value = no_free_ptr(current_value);
>> +	setting->possible_values = no_free_ptr(possible_values);
>> +	setting->factory_default = no_free_ptr(factory_default);
>> +	setting->display_name = no_free_ptr(display_name);
>> +	setting->wdev = td->config_wdev; /* Used to set attributes */
>> +
>> +	list_add(&setting->node, &td->settings);
>> +	return 0;
>> +}
>> +
>> +static int tlmi_attr_component_bind(struct device *attr_dev, struct device *config_dev,
>> +				    void *d)
>> +{
>> +	struct wmi_device *wdev = dev_get_drvdata(attr_dev);
>> +	struct tlmi_attr_setting *attr, *na;
>> +	struct think_lmi *td = d;
>> +	int i, ret = 0;
>> +
>> +	INIT_LIST_HEAD(&td->settings);
>> +	/*
>> +	 * Try to find the number of valid settings of this machine
>> +	 * and use it to create sysfs attributes.
>> +	 */
>> +	for (i = 0; i < TLMI_SETTINGS_COUNT - 1; ++i) {
>> +		ret = tlmi_attr_create_setting(i, td, wdev);
>> +		if (ret)
>> +			break;
>> +	}
>> +	if (ret) { /* Clean up as unbind will not be called */
>> +		list_for_each_entry_safe(attr, na, &td->settings, node)
>> +			tlmi_attr_release_setting(attr);
>> +	}
>
> If the list really useful? You can use `while (i--)' here.

It comes in useful with the platform and function settings later (in my opinion).

>
>> +	return ret;
>> +}
>> +
>> +static void tlmi_attr_component_unbind(struct device *attr_dev, struct device *config_dev,
>> +				       void *d)
>> +{
>> +	struct tlmi_attr_setting *attr, *na;
>> +	struct think_lmi *td = d;
>> +
>> +	list_for_each_entry_safe(attr, na, &td->settings, node)
>> +		tlmi_attr_release_setting(attr);
>
> All settings must have been created on bind() success, in which case you
> don't need the list on unbind() as well.
>
OK - will look at it. I think you're right but I was being extra careful here.

>> +}
>> +
>> +static const struct component_ops tlmi_attr_component_ops = {
>> +	.bind = tlmi_attr_component_bind,
>> +	.unbind = tlmi_attr_component_unbind,
>> +};
>> +
>> +static int tlmi_attr_probe(struct wmi_device *wdev, const void *context)
>> +{
>> +	dev_set_drvdata(&wdev->dev, wdev);
>> +	return component_add(&wdev->dev, &tlmi_attr_component_ops);
>> +}
>> +
>> +static void tlmi_attr_remove(struct wmi_device *wdev)
>> +{
>> +	component_del(&wdev->dev, &tlmi_attr_component_ops);
>> +}
>> +
>> +static const struct wmi_device_id tlmi_attr_id_table[] = {
>> +	{ TLMI_ATTRIBUTE_GUID, NULL },
>> +	{}
>> +};
>> +
>> +static struct wmi_driver tlmi_attr_driver = {
>> +	.driver = {
>> +		.name = "tlmi-attr",
>> +		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
>> +	},
>> +	.id_table = tlmi_attr_id_table,
>> +	.probe = tlmi_attr_probe,
>> +	.remove = tlmi_attr_remove,
>> +	.no_singleton = true,
>> +};
>> +
>> +static int tlmi_attr_match(struct device *dev, void *type)
>> +{
>> +	return (dev->driver == &tlmi_attr_driver.driver);
>> +}
>> +
>> +void tlmi_attr_match_add(struct device *master, struct component_match **matchptr)
>> +{
>> +	component_match_add(master, matchptr, tlmi_attr_match, NULL);
>> +}
>> +EXPORT_SYMBOL_NS_GPL(tlmi_attr_match_add, "TLMI-ATTR");
>
> Use an underline instead of a hyphen. Meanwhile, could you name it
> "THINKPAD_LMI_*" to align with the Kconfig name and improve
> understandability?
>
Yep - not a problem. Will update

>> +
>> +module_wmi_driver(tlmi_attr_driver);
>> +
>> +MODULE_DEVICE_TABLE(wmi, tlmi_attr_id_table);
>> +MODULE_AUTHOR("Mark Pearson <mpearson-lenovo@squebb.ca>");
>> +MODULE_DESCRIPTION("TLMI Attributes WMI Driver");
>> +MODULE_LICENSE("GPL");
>> diff --git a/drivers/platform/x86/lenovo/tlmi-config.c b/drivers/platform/x86/lenovo/tlmi-config.c
>> new file mode 100644
>> index 000000000000..9f57b0ba8dc5
>> --- /dev/null
>> +++ b/drivers/platform/x86/lenovo/tlmi-config.c
>> @@ -0,0 +1,119 @@
>> +// SPDX-License-Identifier: GPL-2.0-or-later
>> +/*
>> + * Lenovo TLMI configuration WMI Data Block driver.
>> + *
>> + * Main controller for the tlmi-* suite of drivers.
>> + * Provides ability to set and save BIOS settings.
>> + *
>> + * This driver supports the "Common WMI" approach implemented on
>> + * Thinkpad, ThinkStation & ThinkCenter from 2027 onwards.
>> + */
>> +
>> +#include <linux/component.h>
>> +#include <linux/device.h>
>> +#include <linux/dev_printk.h>
>> +#include <linux/err.h>
>> +#include <linux/firmware_attributes.h>
>> +#include <linux/module.h>
>> +#include <linux/mutex.h>
>> +#include <linux/mutex_types.h>
>> +#include <linux/stddef.h>
>> +#include <linux/types.h>
>> +#include <linux/wmi.h>
>> +#include "think-lmi.h"
>> +
>> +#define TLMI_CONFIG_GUID "816E5C9E-3E99-4385-AA5A-7353E14B781B"
>> +
>> +/* Method IDS for configuration GUID */
>> +#define SET_ID          1
>> +#define SAVE_ID         2
>> +
>> +static int tlmi_config_bind(struct device *dev)
>> +{
>> +	struct think_lmi *td = dev_get_drvdata(dev);
>> +	int ret;
>> +
>> +	/* Triggers the bind callbacks for registered sub-components */
>> +	ret = component_bind_all(dev, td);
>> +	return ret;
>> +}
>> +
>> +static void tlmi_config_unbind(struct device *dev)
>> +{
>> +	struct think_lmi *td = dev_get_drvdata(dev);
>> +
>> +	component_unbind_all(dev, td);
>> +}
>> +
>> +static const struct component_master_ops aggregate_ops = {
>> +	.bind   = tlmi_config_bind,
>> +	.unbind = tlmi_config_unbind,
>> +};
>> +
>> +static int tlmi_config_probe(struct wmi_device *wdev, const void *context)
>> +{
>> +	struct component_match *match = NULL;
>> +	guid_t tlmi_attr_guid;
>> +	struct think_lmi *td;
>> +	int ret;
>> +
>> +	guid_parse(TLMI_ATTRIBUTE_GUID, &tlmi_attr_guid);
>
> ret =
> if (ret)
>
>> +
>> +	/* At minimum need to support BIOS settings */
>> +	if (!wmidev_exists(&tlmi_attr_guid))
>> +		return -EOPNOTSUPP;
>> +
>> +	td = devm_kzalloc(&wdev->dev, sizeof(struct think_lmi), GFP_KERNEL);
>> +	if (!td)
>> +		return -ENOMEM;
>> +
>> +	td->config_wdev = wdev;
>> +	dev_set_drvdata(&wdev->dev, td);
>> +
>> +	td->class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0),
>> +				      NULL, "%s", "tlmi");
>
> no_singleton?
>
Ah....yeah. Urgh....

> And why would you need to create it this early? Please postpone it to
> component bind.
>
I'd not considered that. I'll look to move it there.

>> +	if (IS_ERR(td->class_dev))
>> +		return PTR_ERR(td->class_dev);
>> +	dev_set_drvdata(td->class_dev, td);
>> +
>> +	/* Register the other components */
>> +	tlmi_attr_match_add(&wdev->dev, &match);
>
> Check errors.

Fair point. Thanks

Mark
