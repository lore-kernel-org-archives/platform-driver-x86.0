Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844143;
	b=QVt2cAorJf4J+atvuPeVrcUiWl87MsB5v7NZFvq04Sr0AOJ6iMlsWb1xcrJb7W00Jvc6
	 GfLC8RvTckDcSgiwTp7K8Hai6s/+v5lsHzEvkVhLfPL/BQUJdawtRfSP03fJUlSQvEov6
	 R9cjpqYjJl2pJoi0oJqXfigvqtqocG3oZSPnRTfFwq3oPIKPcz7CKNI36cPlU3rXrJrVc
	 BS34rF9I92VDROaaa02RdpFRdCIg5xusAC/EUT7KLPaeJx1mfYKoq9z1j6RQNY8fHZbq2
	 My0s2vVgLvta1f8Xazisqa/YjpsAB6P935s32c2Ra2qFb4fhCQYId/HstQ1CzYqP+CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844143;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=caVs/3I7P8Ew/ynrGE6UN0gSegcnpTEz8ZnuPEwoCU8=;
	b=etOPtyOk6XUyN04mPt+VTGLcXP8jK07CoICQR2UOats2JhjNWMdNkq5QY+nU1dYzyEoQ
	 5AqOR+DtK7/sQoYXMg3gDJbIiqjQ+ZfF1f+DTjmreMZsRV0wRdLTrIotjnOtSzOMZVy/4
	 O4BXf7kgGRiXzHF3xL9OyHBNcgYSoShu4QuR0vK+A2tEjpfCy2kB3yk7/jTAI8qiI2h6a
	 /5JrSeXnPLTx8tcnOZ4Fb/eej5WjxPf601PfIiAFmqoTNL4tNjHtXUbkTkdZWfrO712RT
	 Quxgu0ZoqvzrY82daF4IwMz32x4mmhiAskRsBxdf8dpSoSawo84mh3nnrDEyP42dX6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="KcxT7/k5";
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8795C606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 22:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8795C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=KcxT7/k5
DKIM2-Signature:  i=1; m=1; t=1798844140;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:d+G3stjWm4WFBxlgX8oaxsJ8EUtm
   eFAy8hb7O3PpK9fz0Bg0NPvchikQ7W1wJdwppEHikYJpLWDliro8onzyQNaMp4T3E781zspwqX2
   iImPcQpQlcJrJ0if2ltctKHIUrCFlIh9HYTKOrRdggAltSkvi6bLZ+RAQaclsaW6HsRMZjm5j5C
   hfSFToefIGOR7xV+boKMkSU3NlQoXofY2C9eo7Xbx6tyzRXoy1uIRUbHylzBM7ZynjGx6kUzpyx
   hY7oHX5s2dv3mkKYOSwMncYHJIh1iwPIvVIpv1jyQg1bnEwZns0yRfc592wRx32Zc7oHMoWRVwU
   6tQflZ1dYcnYLg==;
Message-Instance:  m=1;
 h=sha256:
   z8qo++xa6JD3mqS/9DdNA0eS/eS521mbig7Jb+zfAPs=:
   Kbcu9feb1uEQuE3CxcxPE7EIwv7JuJr5J1SeEQQq2nk=,
  sha512:
   VumSKcWeEhWKmeAevXALyAC0BlB75vkOJ9HNZUPgcGbZohU9hyXgIw7TOf2Es7IDRozVQE3/pdkO5DvN7KozNQ==:
   nwbN569jm6aA8pcJ6W4qcXcHg1g1UgN+UmhO4QszhvLyd8+UoKroB0TxTH/Uy/AHDu8p1XIH4+vNWo7Ol9enJg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798844135; x=1799448935; i=w_armin@gmx.de;
	bh=caVs/3I7P8Ew/ynrGE6UN0gSegcnpTEz8ZnuPEwoCU8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=KcxT7/k5LvEWzvN7x061dnZUbjSbUqW/pDb+OEBWnpUj8OipCZZks+SSsflW8ini
	 cO2Vfb2Q+20lkHSKolwDyh6zY+R028pijRmO7QoZehvzDWaufIR2wbvO1Zc6aOri9
	 tkJJ2ZB9J421hCOO4aMUBuXB8HI7UMQxqjvXx4MuJw8emBcS4bhfLFGgOHMK7EKah
	 +pMxsAfCn2Zal5srs2wAXrCgW4jOhff2PnUdN8UDnV1uc24XUqJF8yt0eK7idNLLx
	 JGuyAMGRstVfLnD3CBAfpW2CViQkaoBoLTINPc/d87S5vTE6O08g7PiTbw8N2QogK
	 0lsTRHxhPUt5yqBfxg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N4QsY-1yTZqa0YYY-00rIzr; Fri, 01
 Jan 2027 23:55:34 +0100
Message-ID: <890d8c9e-1349-4566-b727-272c3c8dd7a4@gmx.de>
Date: Fri, 1 Jan 2027 23:55:32 +0100
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v3 1/2] platform/x86: hp-wmi: Rework event handling
To: James Seo <james@equiv.tech>
Cc: sebastian.englbrecht@kabelmail.de, linux@roeck-us.net,
 linux-hwmon@vger.kernel.org, platform-driver-x86@vger.kernel.org,
 ilpo.jarvinen@linux.intel.com, hansg@kernel.org
References: <20261229150337.21311-1-W_Armin@gmx.de>
 <20261229150337.21311-2-W_Armin@gmx.de> <azWGWAJezZNYMaJG@equiv.tech>
 <eaefcdfb-71b8-426f-b965-08bf3ff531d3@gmx.de> <azW75b80NmF5eZld@equiv.tech>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <azW75b80NmF5eZld@equiv.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:NBlhalQpolPHCowetzg5ITwU2vnFYkQy9UtHc3AuySFeLm+WFky
 A5pxK86LW+G+Mmrfie+UIb48u9UtcWSV+d28dNvQ02AQmYKR1nKmO0qFqlcVYhE8L1bfcgv
 +v0+nV0W5CfeWsC8Efq0I5+Ye5b3DaduBoPTC7P66NB1RYkmWf1OLRnApp7Z0/zsIjUsJcD
 bV/K52/9hBk8F+m0CzZ6Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:7hD2O44lElM=;rnHcVHM2edr0tsNnVjD79Hjm6D6
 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
 9wOkt1YwnU2lkRoXAB/Df3bYpmCE6m7HI

Am 31.12.26 um 03:20 schrieb James Seo:

> On Thu, Dec 31, 2026 at 12:03:54AM +0100, Armin Wolf wrote:
>>> Out of curiosity, is this the only known instance of two WMI drivers trying to
>>> bind to the same GUID so far?
>> AFAIK yes, but there exists a _possible_ conflict between uniwill-laptop and
>> eeepc-wmi because both use the same WMI event GUID. However this case is
>> special and both drivers target different machines (Uniwill-based vs ASUS),
>> so the issue does not exist in the real world.
> OK. In the past I had considered adding support for multiple legacy WMI event
> handlers to the WMI core, but it seemed inelegant to add new legacy-only
> functionality for just this one driver. Adding hp-wmi-event makes sense for now.

Yes, i plan on removing the legacy handler API in the future.

>>>> diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sensors.c
>>>> index 54550b2ae9c6..3a97b054994f 100644
>>>> --- a/drivers/hwmon/hp-wmi-sensors.c
>>>> +++ b/drivers/hwmon/hp-wmi-sensors.c
>>>>
>>>>    	err = populate_event_from_wobj(dev, &event, wobj);
>>>> -	if (err) {
>>>> -		dev_warn(dev, "Bad event data (ACPI type %d)\n", wobj->type);
>>>> +	if (err)
>>>>    		goto out_free;
>>>> -	}
>>> I'd like to keep this warning in case there are any really weird machines out
>>> there. Maybe change the format specifier from %d to %u since acpi_object_type
>>> is a u32 (my bad).
>> This would print a warning message each time a hp-wmi event is received on
>> machines there the WMI event GUID issues such events. I advise strongly
>> against this.
>  From what I remember when parsing through the Linux Hardware Database, I didn't
> think this was likely in the real world. Non-business-class machines on which
> hpqBEvnt is 95F24279-4D7B-4334-9387-ACCDC67EF61C don't have
> HPBIOS_BIOSNumericSensor at 8F1F6435-9F42-42C8-BADC-0E9424F20C9A, so
> hp-wmi-sensors would never have loaded on them in the first place.

Actually Sebastian owns a machine with both hp-wmi-sensors and hp-wmi support.

> The possible corner case I had in mind was if a machine had WMI object fields in
> HPBIOS_BIOSEvent in a different order, as is already the case with fields in
> HPBIOS_BIOSNumericSensor. And unlike consumer machines that use hpqBEvnt for
> lots of things, HPBIOS_BIOSEvent is probably more rare (on my test machines I
> trigger it manually by physically disconnecting the CPU fan).

If the WMI object fields are in a different order, then the ACPI type of the payload
would still be ACPI_TYPE_PACKAGE.

>> IMHO has the maintainer of the WMI driver core i say that submitting the WMI
>> event data for the hp-wmi-sensors driver inside a ACPI_BUFFER will very
>> likely not happen on any machine, because the manual marshaling of WMI
>> strings inside the ACPI firmware would be prohibitively complex.
> Yes. So one possibility might be to print the warning only if wobj->type is
> not ACPI_TYPE_BUFFER.

AFAIK the hp-wmi-sensor driver needs ACPI_TYPE_PACKAGE, so warning on !ACPI_TYPE_BUFFER
would warn every time a valid event is received by the hp-wmi-sensors driver?

If a WMI event with a buffer payload is received, then hp-wmi will handle it and complain
if it looks fishy. If we receive a package payload, the hp-wmi-sensors will do the parsing
and verification.

Thanks,
Armin Wolf

>>>> -	err = wmi_install_notify_handler(HP_WMI_EVENT_GUID,
>>>> -					 hp_wmi_notify, state);
>>>> -	if (err) {
>>>> -		dev_info(dev, "Failed to subscribe to WMI event\n");
>>>> +	if (!hp_wmi_event_device_exists())
>>>>    		return false;
>>>> -	}
>>> Same with this info message, to detect if HPBIOS_BIOSEvent should exist but
>>> comes from a different GUID than 95F24279-4D7B-4334-9387-ACCDC67EF61C on a
>>> particular machine.
>> OK
>>
>> In fact a user of such a machine has already surfaced on the mailing list. I
>> would like to leave it up to you to add support for this event,
>> because i have no hardware to test the driver in any way.
> No problem, I can do that once hp-wmi-event is added.
>
> Just some thoughts on that: it makes sense to me to handle the second GUID
> (2B814318-4BE8-4707-9D84-A190A859B5D0) there, and probably also move validation
> of hpqBEvnt/HPBIOS_BIOSEvent there from hp-wmi/hp-wmi-sensors.
>
