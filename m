Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=204.220.183.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683625;
	b=vllUj+rhOVGFx/f+n5kgAybpZGdwSebMO19iwdXmV+l2p3Arw5KrQcuhOZBC3Lr5sdrt
	 w3OV5Qn+Ckdo44E6Ns8buoRb2Gl464UL7Exrvs1w2eht3Y7bPKpclcTJO8qZuLRMp1lNh
	 CVDQLFIDUSPwgxLGikp2n/SqN5AVb4F+M53ddbwrzD55NrZRpmq46SDAr9m3icwZD07Is
	 ttJcq+lnIrwuqS+Qv2ZFKyDHtZ+NOn2pWCxKMVvOfI7GkvbBQ4HVA+e7oOkHX6XkOGeam
	 u7BvO6TmGArhmIIRMAerw039RV8ea0dFdPAvoHCpx5pQAexk+nlHjW2NPdPv0tVxCvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683625;
	h=DMARC-Filter:DKIM-Signature:X-Mailgun-Sid:Received:
	 X-Mailgun-Sending-Ip:Sender:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rHQ4uU0oOdcpfi1wd0TIcKaaJCIlGbQnco+r7kSVrE0=;
	b=Vg/vllsVzfWX0F6Vq9oNTlf/wQemj6vHar0UrBnYVdM3vLeWY2T91R2gsIO5fHdElXZV
	 CDG1Wsm1mjEpksxJwvtrntrRlIhRX00H/An2wPWlUCrmyqN8lSEsqektNmVh/Rj8weUUc
	 YEGb1iwChVHour3XcdxRb/k0Naqw9Qwn5zQWFHRnRTVpfblIAHUnt1AEi2V+heT8vu+Ez
	 zhY9yXkkMgjfJVzSG+ZaDKutjjaON9vfHH7cHDtWkp+zCJ6hCVcMs/RAlnoojHYpsSD8t
	 HK8bjsZ7CS+lp6yChUWqhjNAKCyIXxoOLOKt13P17F1MInvpFhrg6od2ev88DQ5du6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=equiv.tech;
	spf=pass smtp.mailfrom=equiv.tech;
	dkim=pass header.d=equiv.tech header.i=@equiv.tech header.a=rsa-sha256 header.s=pdk2 header.b=YzR+FOZ3;
	arc=none smtp.remote-ip=204.220.183.29
Received: from k29.k3ae2098.use4.send.mailgun.net (k29.k3ae2098.use4.send.mailgun.net [204.220.183.29])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B45DA606A683
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 02:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45DA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=equiv.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=equiv.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=equiv.tech header.i=@equiv.tech header.a=rsa-sha256 header.s=pdk2 header.b=YzR+FOZ3
DKIM-Signature: a=rsa-sha256; v=1; c=relaxed/relaxed; d=equiv.tech; q=dns/txt; s=pdk2; t=1798683622; x=1798690822;
 h=In-Reply-To: Content-Type: MIME-Version: References: Message-ID: Subject: Subject: Cc: To: To: From: From: Date: Sender: Sender;
 bh=rHQ4uU0oOdcpfi1wd0TIcKaaJCIlGbQnco+r7kSVrE0=;
 b=YzR+FOZ3SPlPKhb1wHPNKGZkmrLz/EceTW4lTMMskZlqWurZrQaZNpPfOqZzJOvGJEvnuN+G08LMVKPrUt2JWRHe1dnwlbgudqhmaD6YTHTCLKtQKYiQiESyuizn+A+8IA5ZDinBcvQpPcBg/oEDJxiJq3Fl/2e+/7sYVOOgFn/vaHfhwDOvQCagd2WlZQBQsfYNvcfCoV98TAaJV0pn/wOCxJaqsaxlUiNVVwc/HMOHghxvVRmBWUvZv9OzQFjdnmmif4QkBePtnzTJWTKNsyUeMAl4btVyqF8a6aTs/xWejz9jMwmqUpvneyUsaQo+YfHhRQM0YhEzPgciLF/FWw==
X-Mailgun-Sid: WyI0MzAwNyIsInBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnIiwiOTNkNWFiIl0=
Received: from mail.equiv.tech (equiv.tech [142.93.28.83]) by
 1793bcf55fa195ecc70240e9bbe93710249821c370aa8fce52f5aa6cc3a8a518 with SMTP id
 6b35bbe6b35a0cbdcf59a8f6 (version=TLS1.2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256); Thu, 31 Dec 2026 02:20:22 GMT
X-Mailgun-Sending-Ip: 204.220.183.29
Sender: james@equiv.tech
Date: Wed, 30 Dec 2026 18:20:21 -0800
From: James Seo <james@equiv.tech>
To: Armin Wolf <W_Armin@gmx.de>
Cc: sebastian.englbrecht@kabelmail.de, linux@roeck-us.net,
	linux-hwmon@vger.kernel.org, platform-driver-x86@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com, hansg@kernel.org
Subject: Re: [RFC PATCH v3 1/2] platform/x86: hp-wmi: Rework event handling
Message-ID: <azW75b80NmF5eZld@equiv.tech>
References: <20261229150337.21311-1-W_Armin@gmx.de>
 <20261229150337.21311-2-W_Armin@gmx.de>
 <azWGWAJezZNYMaJG@equiv.tech>
 <eaefcdfb-71b8-426f-b965-08bf3ff531d3@gmx.de>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <eaefcdfb-71b8-426f-b965-08bf3ff531d3@gmx.de>

On Thu, Dec 31, 2026 at 12:03:54AM +0100, Armin Wolf wrote:
>> Out of curiosity, is this the only known instance of two WMI drivers trying to
>> bind to the same GUID so far?
> 
> AFAIK yes, but there exists a _possible_ conflict between uniwill-laptop and
> eeepc-wmi because both use the same WMI event GUID. However this case is
> special and both drivers target different machines (Uniwill-based vs ASUS),
> so the issue does not exist in the real world.

OK. In the past I had considered adding support for multiple legacy WMI event
handlers to the WMI core, but it seemed inelegant to add new legacy-only
functionality for just this one driver. Adding hp-wmi-event makes sense for now.

>>> diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sensors.c
>>> index 54550b2ae9c6..3a97b054994f 100644
>>> --- a/drivers/hwmon/hp-wmi-sensors.c
>>> +++ b/drivers/hwmon/hp-wmi-sensors.c
>>> 
>>>   	err = populate_event_from_wobj(dev, &event, wobj);
>>> -	if (err) {
>>> -		dev_warn(dev, "Bad event data (ACPI type %d)\n", wobj->type);
>>> +	if (err)
>>>   		goto out_free;
>>> -	}
>> 
>> I'd like to keep this warning in case there are any really weird machines out
>> there. Maybe change the format specifier from %d to %u since acpi_object_type
>> is a u32 (my bad).
> 
> This would print a warning message each time a hp-wmi event is received on
> machines there the WMI event GUID issues such events. I advise strongly
> against this.

From what I remember when parsing through the Linux Hardware Database, I didn't
think this was likely in the real world. Non-business-class machines on which
hpqBEvnt is 95F24279-4D7B-4334-9387-ACCDC67EF61C don't have
HPBIOS_BIOSNumericSensor at 8F1F6435-9F42-42C8-BADC-0E9424F20C9A, so
hp-wmi-sensors would never have loaded on them in the first place.

The possible corner case I had in mind was if a machine had WMI object fields in
HPBIOS_BIOSEvent in a different order, as is already the case with fields in
HPBIOS_BIOSNumericSensor. And unlike consumer machines that use hpqBEvnt for
lots of things, HPBIOS_BIOSEvent is probably more rare (on my test machines I
trigger it manually by physically disconnecting the CPU fan).

> IMHO has the maintainer of the WMI driver core i say that submitting the WMI
> event data for the hp-wmi-sensors driver inside a ACPI_BUFFER will very
> likely not happen on any machine, because the manual marshaling of WMI
> strings inside the ACPI firmware would be prohibitively complex.

Yes. So one possibility might be to print the warning only if wobj->type is
not ACPI_TYPE_BUFFER.

>>> -	err = wmi_install_notify_handler(HP_WMI_EVENT_GUID,
>>> -					 hp_wmi_notify, state);
>>> -	if (err) {
>>> -		dev_info(dev, "Failed to subscribe to WMI event\n");
>>> +	if (!hp_wmi_event_device_exists())
>>>   		return false;
>>> -	}
>> 
>> Same with this info message, to detect if HPBIOS_BIOSEvent should exist but
>> comes from a different GUID than 95F24279-4D7B-4334-9387-ACCDC67EF61C on a
>> particular machine.
> 
> OK
> 
> In fact a user of such a machine has already surfaced on the mailing list. I
> would like to leave it up to you to add support for this event,
> because i have no hardware to test the driver in any way.

No problem, I can do that once hp-wmi-event is added.

Just some thoughts on that: it makes sense to me to handle the second GUID
(2B814318-4BE8-4707-9D84-A190A859B5D0) there, and probably also move validation
of hpqBEvnt/HPBIOS_BIOSEvent there from hp-wmi/hp-wmi-sensors.
