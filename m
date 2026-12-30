Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671851;
	b=IU9TQ5itjU8fqG/UYnRqfnLu930PZX952X9zoZDkFHuz+R5IIYn86YVwFYgNRIfVCLDF
	 OeoQJDy3YS8A99oCqlvQE1rq2n21XzWQc92qF5m2exf3FaXMyvfhPsyEU+Ygg/gofip8t
	 NnRraMoeRGXjXF9xDj4Kul5VUCXMPM1qgoVMY7K4oYnSWTuX5bj59pLNmN+zjHSbdX8Po
	 6txjqB0DCGYfqOP+OtQhPoOVw9TUAF0KTrZxPJZcP/TMSxhMn4eS49d889j5zKBAujZKE
	 WnP8MAYw0j7WFWfipJmMRJ9DO0U6O6nRK0yRib0aMgt9nMvhGxD4J5/m+b6ytXBTD2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671851;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=QjzZ6dnDKIDczPauO4sjsrzv9u32QJAf1qEASnbImAw=;
	b=WK9ppngoSeS+dNBUdbk9QxF1oeTqNMxBf8ohzSaUiDRPlmwtnlf2qwGGAqwLDRrEO/4/
	 /Du9mvwjxIn4WFHMBs2J3AGE9LHF6A7KgSNG+lX3TA6mXV5mptTONwkL42/gorzri5FNM
	 wEKy14FpSl57hSa3maZ5Fz7nhZ/JHEo3hUHv4V2KnfX/4j+odwrhfDqjZ1CK2qpUjwSiz
	 SojPSISYUeJYJR87W1QEMf6FI2g1VBF16LpfHVBG+HN47cH9m4zq7VUHdzevJurZwODSz
	 S/luVgCwlsU+tA9AOM8zJsl+EY7VjM+OUud/HiqXXOPzR4b7u7CuBw5W35YkqJdQXhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=sKBFQQKD;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0055606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 23:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0055606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=sKBFQQKD
DKIM2-Signature:  i=1; m=1; t=1798671848;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:fjR+OOiom4veGh8iOgG6S/W+YBN0
   46ivGo8NyfkPjli/3/4P4fTSFqCn2sHIfaXB83YKNhR5vmCIcP+3DIezQbtxQk9EjgtewrNiG+3
   aHMme6K4t2IZk3x2Wx3BDZfJDIMraifV2X5fUYtv6aIRA7fG64z38dffTmDQGgb+kNHOqVnXtSp
   xeVjBxr5/T5+/NugMeL65n5WUvnTx9GlmNHm1ad6mSfiNzSwEUDEB/6a8O+Y/B3Nwu3ttgbDAdM
   5G7ofxNML+dMxgJyOK9fWdWK37fZZJnpawHMfZ76H6T5RGkXgcxEbgVkHHQSSSZcPLhOb+hwRyL
   Mgv4Sgkhrvhc9Q==;
Message-Instance:  m=1;
 h=sha256:
   d0r4eRm3GhncYJDOKknAImZOwp/yYZ/vsswYnFcg2qs=:
   kPa4YvS4/11/1pl34iwXbsBNcyuSjr/Hwif01TqpWxQ=,
  sha512:
   xnD+wo0j9m0e8DwHK6erOWsSUCuFW+l9t2/xnwS05vMEvr2chAk1utYpDJVc0Qnbk0EaDkCyDsr5L5KhxlYU+A==:
   izPoB5+Uqg97/cxxB56WTdGFoOfkoicPAN2OOAc5H1cGCdkETw2jlEZdl+yfoK/DcbqhqpgbPCunqVFZ4HBevA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798671840; x=1799276640; i=w_armin@gmx.de;
	bh=QjzZ6dnDKIDczPauO4sjsrzv9u32QJAf1qEASnbImAw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=sKBFQQKDtXND9L9fvn6ZhjACByMG1ZmNu6hn6X+LrlzTWykTrSqHV7jb6KMHBXsG
	 opbNI/wqpg060+wTj58xZHND4qU0EYKSEt5aLdXFzS/LuzajeDrWVeS1riGP/P03r
	 DB0Ser3Spc9NNmceR018r8WQWwk/DI53rKabez49iVDg4Q2k80LC2WxGrxjH5MOpB
	 05updXhDEp7hVz7NAMUoAL7SvIcdS7jyYk3r2NOqQeYDGEUrfx/pm53gh3ik0CGX9
	 djuSMqDnPq9dBWx+mhZI1GuINpTC0XUgFWAHVc4HhWZM5+NoRaG8yubDgVGDMlTAN
	 PLkI6kDwVeh4hN4evQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mzyuc-1yUppp2pwE-014WcJ; Thu, 31
 Dec 2026 00:03:59 +0100
Message-ID: <eaefcdfb-71b8-426f-b965-08bf3ff531d3@gmx.de>
Date: Thu, 31 Dec 2026 00:03:54 +0100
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
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <azWGWAJezZNYMaJG@equiv.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:rv/I1uG+ME2uecKDzHzzyHY1R8slzP9snRZekBHg09oCNCmViZt
 y9gKNs7oC7KY6c/PMd19lv3vYnJQ0a1dX0cn26Sj4pZrwiExVNheuog/2Oo/co3YzSYkjqi
 JxO4X+kLgnl2JXlFY1CkNPkgpz2dxpVCvGCZSAAgB0Gpg8PbkVB0rimjA3Im+DL8F4GxmCr
 mndtCBaeVItSvJCZvXJsA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:8I7FYtD/xBw=;PyP/Drbt//mn77lV1Ni6QLD3YgR
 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

Am 30.12.26 um 23:31 schrieb James Seo:
> On Tue, Dec 29, 2026 at 04:02:16PM +0100, Armin Wolf wrote:
>> The hp-wmi-sensors and hp-wmi drivers both try to register a legacy
>> notify handler for the same event GUID, so only a single driver can
>> successfully probe. Introduce a third driver for multiplexing the
>> WMI events from said event GUID. This allows both driver to work
>> side-by-side.
>> Signed-off-by: Armin Wolf <W_Armin@gmx.de>
>=20
> This looks good overall and I have only nits to pick. I can confirm it w=
orks
> on real business-class hardware targeted by hp-wmi-sensors. hp-wmi autol=
oads
> as before, does nothing useful, but causes no harm and continues to pick=
 up
> and correctly reject what it thinks are hpqBEvnt events. hp-wmi-sensors
> autoloads without requiring an entry in /etc/modules-load.d/ and recogni=
zes
> HPBIOS_BIOSEvent events even though hp-wmi was also loaded.

Nice!

> Out of curiosity, is this the only known instance of two WMI drivers try=
ing to
> bind to the same GUID so far?

AFAIK yes, but there exists a _possible_ conflict between uniwill-laptop=
=20
and eeepc-wmi because both use the same WMI event GUID. However this=20
case is special and both drivers target different machines=20
(Uniwill-based vs ASUS), so the issue does not exist in the real world.

>> diff --git a/Documentation/hwmon/hp-wmi-sensors.rst b/Documentation/hwm=
on/hp-wmi-sensors.rst
>> index a6bca9aecdde..833983682dbd 100644
>> --- a/Documentation/hwmon/hp-wmi-sensors.rst
>> +++ b/Documentation/hwmon/hp-wmi-sensors.rst
>> @@ -119,10 +119,6 @@ See [#]_ for more details and Managed Object Forma=
t (MOF) definitions.
>>   Known issues and limitations
>>   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
>>  =20
>> -- If the existing hp-wmi driver for non-business-class HP systems is a=
lready
>> -  loaded, ``alarm`` attributes will be unavailable even on systems tha=
t
>> -  support them. This is because the same WMI event GUID used by this d=
river
>> -  for ``alarm`` attributes is used on those systems for e.g. laptop ho=
tkeys.
>>   - Dubious sensor hardware and inconsistent BIOS WMI implementations h=
ave been
>>     observed to cause inaccurate readings and peculiar behavior, such a=
s alarms
>>     failing to occur or occurring only once per boot.
>=20
> Could we also change the document title from "Linux HP WMI Sensors Drive=
r" to
> "Kernel driver hp-wmi-sensors" for consistency with the other hwmon driv=
ers?
> The change was too trivial on its own.

If Guenther is OK with this then i say yes.

>> diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sens=
ors.c
>> index 54550b2ae9c6..3a97b054994f 100644
>> --- a/drivers/hwmon/hp-wmi-sensors.c
>> +++ b/drivers/hwmon/hp-wmi-sensors.c
>>
>>   	err =3D populate_event_from_wobj(dev, &event, wobj);
>> -	if (err) {
>> -		dev_warn(dev, "Bad event data (ACPI type %d)\n", wobj->type);
>> +	if (err)
>>   		goto out_free;
>> -	}
>>  =20
>=20
> I'd like to keep this warning in case there are any really weird machine=
s out
> there. Maybe change the format specifier from %d to %u since acpi_object=
_type
> is a u32 (my bad).

This would print a warning message each time a hp-wmi event is received=20
on machines there the WMI event GUID issues such events. I advise=20
strongly against this.

IMHO has the maintainer of the WMI driver core i say that submitting the=
=20
WMI event data for the hp-wmi-sensors driver inside a ACPI_BUFFER will=20
very likely not happen on any machine, because the manual marshaling of=20
WMI strings inside the ACPI firmware would be prohibitively complex.

>> -	err =3D wmi_install_notify_handler(HP_WMI_EVENT_GUID,
>> -					 hp_wmi_notify, state);
>> -	if (err) {
>> -		dev_info(dev, "Failed to subscribe to WMI event\n");
>> +	if (!hp_wmi_event_device_exists())
>>   		return false;
>> -	}
>=20
> Same with this info message, to detect if HPBIOS_BIOSEvent should exist =
but
> comes from a different GUID than 95F24279-4D7B-4334-9387-ACCDC67EF61C on=
 a
> particular machine.

OK

In fact a user of such a machine has already surfaced on the mailing=20
list. I would like to leave it up to you to add support for this event,
because i have no hardware to test the driver in any way.

Thanks,
Armin Wolf

>> diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp=
/hp-wmi.c
>> index 2c242b121036..20c8b4295098 100644
>> --- a/drivers/platform/x86/hp/hp-wmi.c
>> +++ b/drivers/platform/x86/hp/hp-wmi.c
>>  =20
>> +static const struct wmi_device_id hp_wmi_id_table[] =3D {
>> +	{ HPWMI_BIOS_GUID, NULL},
>> +	{ HP_WMI_EVENT_GUID, NULL },
>> +	{ }
>> +};
>> +MODULE_DEVICE_TABLE(wmi, hp_wmi_id_table);
>=20
> { HPWMI_BIOS_GUID, NULL },
>=20

