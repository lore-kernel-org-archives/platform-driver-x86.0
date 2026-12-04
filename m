Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397294;
	b=v8HtRtzDWx4akJIbOpplwnlhrAd0ISXm2yaye+TyM0lLrlGYqHM6aRsFEw7JKpxBGtVw
	 s0WJ5IKRmCahb1IUOGZHNUDM3JMggz6EnUqEDLrd8uDQMJ/GeKOrnhqxIBpPjksOt4ehw
	 8vJHDIfQ8CIoOTbp9NGhNYMJ4JSe0jWG1qGy0JD4nmZvHlZCfDJNu0tQONVA69w7KanzE
	 16cj/LKuuoJjihYAmfvWqDQYiJBvtJc1gpWNqWBjocBhdgWrOWcwlTn7xNNirqIYM8Piq
	 GSmUJ6tfBg7E2wF/SaInXsLxx0Rv1Zv18dDLf2GJdy3XnI6utB4//jyJx04VDtT6RJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397294;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=3l54ROGx8dplQSJ77C91dm70gwaP31G5QBauvCMrdeY=;
	b=KGDCv179HMSuZvvGVkhOsr67fA0m0CssE9KEala8crlD3ICpEvk1dXAGnku5gzcNcHBi
	 fD9A4YZZee+00gtsrzYDB79gJhUIhVYwPw24yetwLTSBSW3LNi50K2yHzh+z0/e9+QUiG
	 Rj5mi8ef3voAY5JvvM/YPIC2mAtz8mccWUx78IjtIB973bPvrBx0+wjIsVnvmVNDEt/Eg
	 ZriGH0Qvxej5H0l+r1HnSFfRhPJCXtvAzPju+PTCbzghoPZkeuEoaSHb+m+E+vMu8+Mvw
	 siP3xJqR9d0omy/o+KV3/r0OXunqeksKTCDScKU/rAus42RZPtHJvYjFkIuIXgfqy/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=RvT6Bzs4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=os+Pm0PW;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6669F606A332
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 15:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6669F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm1 header.b=RvT6Bzs4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=os+Pm0PW
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8D7731400156
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 10:14:53 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 10:14:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796397292;
	 x=1796483692; bh=3l54ROGx8dplQSJ77C91dm70gwaP31G5QBauvCMrdeY=; b=
	RvT6Bzs4Ii/Mkfdet7wd1R7XAllct7k2YOzd8vi6TpHTAy/y81CUNGvy5/OiouQm
	baL0gEY4jPMHsr0IfVpdrZuNSaTRUOHHz0rd2iR9XB0WtvtvhNu3eJtsm7eN8cyx
	iNdFuAgCh3V7IF7PveSOxvvA2yUnTfjTSuwE9q2kb73zmjobIUcpzOLYEgNSA6Sp
	Pv4gDiE4DtyYXsg/s/a5HEF1gLPeTJ4rOEAybTPM1/3kYmIu9A+Q8C1ycYJhDcvd
	mFwYBJW3U3PIsr/ujxH/jQn+gII89ernMZ4xQ5qesTxqMrOeYrScnicODgq3sq6v
	ljcVsKa6LEzz3WeFEWVw3Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796397292; x=
	1796483692; bh=3l54ROGx8dplQSJ77C91dm70gwaP31G5QBauvCMrdeY=; b=o
	s+Pm0PWC0920VLJQo/+rrrwULtRF1AwZcU865g5alGTwEef82IpVVLpGjhJvod1u
	yNm3uITDfdbEnBJd0n8O5EI1UTk0vYZaKpo/FqVhwpU15dPrce9wN3o7oRKC5Lmw
	V+sEjIFWMEDP5X1wczLG4/X0sNpTSloLQO3Kb2NoKf6ynBmRtrfPU/UOZ3ZpY6GL
	OiTu3QUk5VW0BoQPbZPulU0Op+0NKsBWfPpjjkOh8D+Rcb4VKqW6fo+WWVVmHxh1
	tx1qrtRxJUX5flcgZBG2x1C43XMInmSJaPmnwgWpmJZO47oU2sJvyfpmE9yII5eM
	QE3CjmrYhuqxb4s0jK/sw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796397292; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:BgrNh6D7a3BVQo/W1Ka6IgnKJjF2ARdRjoMcwQlVXtU/5/l
	FuUgf6jGzgzfiMxc7Y/M2hv8ju4uSdro2Ez7Ppmo+L1RTnIXCwrJ3RRf2X4Sg0Sh
	0fQt+0ytLa1SO2CjxsOAO+YMYegn9hixYW9Jbl/B3QgRcrdEYz8rmEYDF1JvFdUq
	jETVbfNwmCDosGse/tm2gI2jNeFEuRxBl9vPk7sXGgUN7P5xaMf01B+GQHlmRR8K
	jNL7jKIsx4wqCtYvRntywrhMOpC5VqWbhekUVVmCREeVkXfg1QHZyki4bM49iL07
	C0khRtTjzG6ulWR0oQW2gGwYaxYTM8dL+ArtL1g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:rmsaEhyh4OHOy5+NgvUj/+/MKvMJz2BuXq1FDOY68K4=:V/7wSCeCZaYmnVVlf0XUpAlv3aad4YDMmQMWRg9udGU=;
X-ME-Sender: <xms:7NgSa9nWNzahk5LiRztMutQmQP5cKodZnCrwo8HnuDzlJG6YeeHL2g>
    <xme:7NgSazpEaFrxj82tyOS2C9Xo9B7lOAv29zfnf4eGv0ii5wlT5Ff3rNwYiamilPO75
    j_dZkrxwPdP3VFqVf5EdYDn05UybOBxvie7ZJ1m6F6HcYKLCidG9BLD>
X-ME-Proxy-Cause: dmFkZTEPDfI+361WdffWkjGTWPdTjGdYRpomHB9QiatQ5TMWtWzYqc4YBI8aQg5I1nAxPA
    I0n6LncZLLE5jj048FfE0hYDLje6Y2aBc2zTSMmKEjSv8QxYVa0ATiCV4lis9Cm+UlSFx0
    4qqVWIESBbMmdh3LkhhOlUojV0sORWZdwqmpt5gXiK06upGXpp/CpOOTNAvbYYEqpRxjk4
    BvWq9IMLoIPUy/9+O5/khCjsLbynt+oSJx6Fajtcg2xsuPbUGsAsobpI1TYES834W8bBa0
    OaDzVApdqgomPnukTOYq+FTNeiMlFQWdEJpLc/nuYtMpscEot6dJBFBz/vCQSkN5hp89SU
    zzT8lf/RScT3yyc0cUaRPTvvdI4QYAzyrLbj7QDBOQtPY1tEpawDqXACA3pufn4osgp2u5
    A/6Tu0Xu4OMlmo6O0Oltk8YBN5Lot/gBqda7ClijIMHM+I1anqFcRwrwyMguOqUx4G/6sJ
    Ppj4UKkhq/LaBljSyj9RQ5lSqI+vnR2aOMTXco2nq9nBEE0J/tUF2VPkAGzNY4dZOY2lp2
    AtwL5WsbjIWzMXLlgkNIXNmPhRmXXy0C+so9GfADgiPCkAhvfs0F1YFUZNde6F68olhcdN
    35TzNrrlufd9Qn0DldALXt6tq4CkAMSJ7OCUeilfq/0vaiBsqPvPmMHmjqtg
X-ME-Proxy: <xmx:7NgSa5K4vuTILadKbITKpJ7AYl4kMEMjEpV8vx2z5N5cGkg_ODdMag>
    <xmx:7NgSa3bGbYC-Vj1Ty0xCE6WAKdZTeUEh4Hib4q5xqOQjOrAFczoVGQ>
    <xmx:7NgSaz9gF4NjPJoEeNh1WkJIOQJ4WpxtDZ7wU0lmgCgGBez32h5DBg>
    <xmx:7NgSawYDMLztu4QBOruM_00CrkmXeOpfL6_VjJ8tAJH6cwCuVi5dLw>
    <xmx:7NgSazBXgoTOPe2Rle80uaLJwms87fj6CWhgABJV8IRwDpjE4mM6470t>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 59ED52C00085; Fri,  4 Dec 2026 10:14:52 -0500 (EST)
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
X-ThreadId: AGpaznFded8J
Date: Fri, 04 Dec 2026 10:14:32 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Rong Zhang" <i@rong.moe>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <838fb650-2eb7-4c51-be0b-6a7148766402@app.fastmail.com>
In-Reply-To: <e72ebb9d2acdc44a63249ad2588a097d69cf69c2.camel@rong.moe>
References: <mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
 <20261204022032.3074618-4-mpearson-lenovo@squebb.ca>
 <e72ebb9d2acdc44a63249ad2588a097d69cf69c2.camel@rong.moe>
Subject: Re: [PATCH 03/13] platform/x86: lenovo: think-lmi: cache current value at init
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 8:28 AM, Rong Zhang wrote:
> Hi Mark,
>
> On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
>> When we read in current BIOS setting at init, cache it then to avoid
>> having to process it later, as it doesn't change.
>> 
>> This does introduce a couple of changes in behaviour:
>> 
>>  - If the attribute value is changed we modify the cached value to show
>> what was set. Previously this would have read back the value - which
>> would have been wrong, so this should be an improvement.
>> 
>>  - Previously a malformed attribute (invalid name or value) would have
>> been registered, whereas now it is skipped. It is better not to show
>> invalid entries
>> 
>> During code review it picked up that if attributes are cleared the
>> setting pointer could be leaked with a driver re-probe.
>> 
>> Signed-off-by: Mark Pearson <mpearson-lenovo@squebb.ca>
>> ---
>>  drivers/platform/x86/lenovo/think-lmi.c | 67 ++++++++++++++++---------
>>  drivers/platform/x86/lenovo/think-lmi.h |  1 +
>>  2 files changed, 43 insertions(+), 25 deletions(-)
>> 
>> diff --git a/drivers/platform/x86/lenovo/think-lmi.c b/drivers/platform/x86/lenovo/think-lmi.c
>> index 63ea212b4bda..6580b1401f01 100644
>> --- a/drivers/platform/x86/lenovo/think-lmi.c
>> +++ b/drivers/platform/x86/lenovo/think-lmi.c
>> @@ -1047,25 +1047,11 @@ static ssize_t display_name_show(struct kobject *kobj, struct kobj_attribute *at
>>  static ssize_t current_value_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
>>  {
>>  	struct tlmi_attr_setting *setting = to_tlmi_attr_setting(kobj);
>> -	char *item, *value;
>> -	int ret;
>> -
>> -	ret = tlmi_setting(setting->wdev, setting->index, &item);
>> -	if (ret)
>> -		return ret;
>>  
>> -	/* validate and split from `item,value` -> `value` */
>> -	value = strpbrk(item, ",");
>> -	if (!value || value == item || !strlen(value + 1))
>> -		ret = -EINVAL;
>> -	else {
>> -		/* On Workstations remove the Options part after the value */
>> -		strreplace(value, ';', '\0');
>> -		ret = sysfs_emit(buf, "%s\n", value + 1);
>> -	}
>> -	kfree(item);
>> -
>> -	return ret;
>> +	guard(mutex)(&tlmi_mutex);
>> +	if (!setting->current_value)
>> +		return sysfs_emit(buf, "unknown\n");
>> +	return sysfs_emit(buf, "%s\n", setting->current_value);
>>  }
>>  
>>  static ssize_t possible_values_show(struct kobject *kobj, struct kobj_attribute *attr, char *buf)
>> @@ -1204,8 +1190,16 @@ static ssize_t current_value_store(struct kobject *kobj,
>>  				ret = tlmi_save_bios_settings("");
>>  		}
>>  	}
>> -	if (!ret && !tlmi_priv.pending_changes) {
>> -		tlmi_priv.pending_changes = true;
>> +	if (!ret) {
>> +		char *s;
>> +
>> +		if (!tlmi_priv.pending_changes)
>
> Is the `if' doing anything? Overriding true with true is idempotent.
>
agreed

>> +			tlmi_priv.pending_changes = true;
>> +		/* Update setting so read back shows correctly */
>> +		s = kstrdup(new_setting, GFP_KERNEL);
>> +		kfree(setting->current_value);
>> +		/* if kstrdup fails, show will handle null value */
>> +		setting->current_value = s;
>
> Since new_setting is going to be freed later, i.e., no one else will use
> it, why not assign it to setting->current_value directly?
>
> Hint: adopt __free() and guard(), and then no_free_ptr() is here to help
> you.
>
Ack. I'm sure I tried this and then sashiko (run privately) complained about something...but I'll have a look at it again. I suspect I've made a meal of this.

>>  		/* let userland know it may need to check reboot pending again */
>>  		kobject_uevent(&tlmi_priv.class_dev->kobj, KOBJ_CHANGE);
>
> What's the intent here? Notify on every successful write or only on
> tlmi_priv.pending_changes flip?
>

Should be on a pending_changes flip...I need to revisit this section.
Thanks

Mark
