Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798570583;
	b=SLreEZ+QydHQD6IcJ/GujfnlNJ+w9iYZN8ySCbD4V+X4IpOxYCcyuO/kdGE2y7VPCCrb
	 sEgzaZcQARt2P43C0X+MSO9W8sUx3qnlCIvIeWFr5XEuGNw2p3N2EfHX99SsnoeUTbUsR
	 /Sv+P1caI6jhMGHFPUAe1f0Hw2mK6dY4/MLS4WPuC/N5IKa0P+CyuaaYJDtngC3d9oTmA
	 S0TOOfpLCHpGdQtQxwyTm0J7yMNz80YTer4jQjJFzF3loujlddQlJxePgi9NuEM2KTwQl
	 Ba9Iyc0jXRieOLj2RqMF08S+GVQxayik2oDA543q+8eKoiybkL3Bss9qwtCdQLpJqgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570583;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=9/yHC1pXJ21pAzi5p0a0VTOIuci1dU7XoH2gDCJ+QTM=;
	b=ZBAFVXDC2msqMwvg3IDRlCIs1CWVmz0Ew2xAiwGV6BtRN8GUjfXjx31mI5IrR4n3TEOK
	 2nTeeF85g/Y2svG1Sn4JFZfz/2amU7RO+i3bPVo4AFaUoT6QaIbCqz3autFY4RIGty+T4
	 osr6PtOtz1qrDT9x5r0SnggRMM3cABw3dDy5v6iGViF9rNIc2zwtLlilkD+/HzOyxdvRs
	 dVIrnQuB15VR+NoKl6RbDfIOWiGct3Rl/4tONgJE0mwDnkfOAkqtxpWAUh/WZJh00Jw53
	 J91HbfNMl2GWrowTgREsoYvgJwjAPjaMUMgK1/yPMNYO/7W5J9Ch3eRI5OoWJF1D0jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=PXJ6N9v0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.10
Received: from sender5-op-o10.zoho.com (sender5-op-o10.zoho.com [165.173.182.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B160D606A31F;
	Tue, 29 Dec 2026 18:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B160D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=PXJ6N9v0
ARC-Seal: i=1; a=rsa-sha256; t=1798570559; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=kG+q/UZB05pZv1ZMyAHJhHXBBCYYo+OvhpAknLP+8gmW91O+dUmKlIggnxb2e2QVg8hDPky11ui6pTgJ13DWh72DuqXnplgXcizI3pnvN7mu5pQL9J2NM6DYU3gNK3bAY1k5b6K9YL/1KpSQJ6XmrYFZEy4LJpEjRpEA/kj+Mig=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798570559; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=9/yHC1pXJ21pAzi5p0a0VTOIuci1dU7XoH2gDCJ+QTM=; 
	b=MIFXgyXZu0w8nr0b4dDB8cRMrulux9/DB+iR6rsQRHSjeTPgSbSG1lzkca7NQv2Ih0pmOaCMvKVgy/w3fN0TWSdlc9UhzbstwRw8VesovWNfO22Me6ktWxCuW1/U8wQX2H3YXHYN1/zU/CuxLl/jIZNmFsi3usIN37tBybvu45Y=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=PXJ6N9v0S87Td1cBxsnCRWtjNaqZ+bLeDXvHd/M/UAKqfuLwNofp0mlL6M306ez/PWuj2w6bzTjtMgnsBQjlcWD292cChnQsHiO4c3Fwe/rUson0WuZzoy1vb5Tvbksd23Ypo7SgJHSeheiFwKxIoIWYGUmcYyUtwU9HWfcmVxJuoJVLDZGE/rFWEGQ8GqnqDgFk6SDuVgH7mjNogbxpPAf5BIki9JZRvzrB0ZYsvHcbAhnhzLSpmY9njbvdDLRSzdt94Rb2H0acNleEESeosymwp0RGjmXtnySWnQNVWF1KEc+iz5dB+NlPATnvTK0h+HywdSMlt9gzpYI3tlSjWA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=9/yHC1pXJ21pAzi5p0a0VTOIuci1dU7XoH2gDCJ+QTM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179857055763849.75980350107113;
	Tue, 29 Dec 2026 10:55:57 -0800 (PST)
Message-ID: <82c5aba7e9013aa66f2fee3bf8be34bcc68405ad.camel@rong.moe>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan
 curve support
From: Rong Zhang <i@rong.moe>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark"	
 <derekjohn.clark@gmail.com>, Vladyslav Karpenko
 <karpenkovladyslav227@gmail.com>,  Hans de Goede <hansg@kernel.org>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, Jia Ston <ston.jia@outlook.com>,
 Aditya Dash <mradityadash@gmail.com>, Guenter Roeck <linux@roeck-us.net>, 
	linux-hwmon@vger.kernel.org
In-Reply-To: <20261227202939.20557-1-punnaysharma805@gmail.com>
References: <83eea112546b652876fd338b3c7a45b6a7a12202.camel@rong.moe>
	 <20261227202939.20557-1-punnaysharma805@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 30 Dec 2026 02:50:52 +0800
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

Hi Punnay,

On Mon, 2026-12-28 at 01:59 +0530, Punnay Sharma wrote:
> Hi Rong,
>=20
> On Thu, 2026-12-24 at 21:21 +0800, Rong Zhang wrote:
> > Did you mean the read-only driver will not expose pwmX_auto_pointY_temp
> > for the time being?
>=20
> I only meant pwmX_auto_channels_temp. Also, I am skeptical about
> read-only pwmX_auto_pointY_pwm without the temperatures. For now, I
> prefer returning -EBUSY while the firmware runs another thermal mode,
> as it doesn't use the stored curve then.
>=20
> I have come up with 3 choices which I think are appropriate:
>=20
> 1. Only pwmX_auto_pointY_pwm, and the temperatures later.
> 2. Also pwmX_auto_pointY_temp, with the temperatures of one sensor.
> 3. Also pwmX_auto_channels_temp, to choose the sensor.
>=20
> Based on my research, Legion Toolkit and LenovoLegionLinux both call
> sensor 4 the CPU and sensor 5 the GPU, but they don't agree on sensor 1.
> We need to know what sensor 1 is, and if the EC uses all sensors of a
> fan or only one.

For the time being (i.e., before write support lands), I am OK with
option 2. If we take this approach, I slightly prefer to sensor 4.

>=20
> Mark, Derek, could you clarify this? Is there any documentation?

Alternatively, we can choose option 3 so that the answer to this doesn't
block anything.

>=20
> > Adding a new component binding should anyway take up a dedicated commit
> > :-)
>=20
> Done, binding lenovo-wmi-fan is its own patch now ;-)
>=20
> > > - 16 of the 32 dumps with Fan Method have no Fan Test Data, but
> > >   Capability Data 00 says that the speed can be set. [...]
> > >   So I'd show fanX_min and fanX_max for these fans, but no
> > >   fanX_target and no pwmX.
> >=20
> > Ack.
>=20
> I found one more machine during the research where the new range is
> wrong: the Legion Go (83E1). It has no Fan Test Data, so the driver
> would take fanX_min and fanX_max from its Fan Table Data. But that
> table is the same as the one of a LOQ 15APH8 (LYCN50WW), so the
> Legion Go would show the fan range of a LOQ, 0-5200 RPM.
>=20
> I looked at 10 dumps of the Legion Go (all dumps are on my page [1]):
>=20
> - On 9 of them, the driver can detect that the Fan Table Data is wrong,
>   because Fan_Get_Table returns 10, 20, 30, ..., 100 in SensorTable
>   there. Then it doesn't show fanX_min, fanX_max and the auto points.
> - On the oldest BIOS (N3CN26WW), the driver can't detect it, because
>   Fan_Get_Table returns levels there, like on a LOQ. So the driver still
>   shows 0-5200 RPM. Reading pwmX_auto_pointY_pwm only gives -ENODATA,
>   because GetThermalMode doesn't return anything on this BIOS.
>=20
> Is it OK for you if this one old BIOS shows the wrong range?=C2=A0A fix n=
ow
> means one more commit in the series for you guys to review. If it's not
> OK, I'll add the quirk table from your other mail now. Otherwise I'll
> add it together with write support.

I am OK with both options. It's just harmless -ENODATA noise, which
really doesn't matter.

>=20
> Two more things about the range:
>=20
> - The Legion 5 15AHP10 (RGCN27WW) has two maximums in Fan Test Data,
>   5400 and 4383 RPM, and the firmware picks one of them. But its Fan
>   Table Data goes up to 4600 or 5400 RPM. As we take the higher maximum,
>   a laptop with 4383 RPM will show 4600 or 5400 RPM in fanX_max, and
>   users can also set that speed. I forgot this case while typing my
>   last mail.

IMO it's harmless to request a higher RPM.

> - On my LOQ, 0-255 in pwmX means 1900-5400 RPM with your v2, but
>   0-5400 RPM with my patch, because Fan Table Data starts at 0. So
>   pwm1 =3D 128 changes from 3600 to 2700 RPM. I think both series should
>   go into the same release, so that users don't see this change.

Now that my series is unlikely to enter v7.5 anyway, I am OK with
integrating yours into mine. I'd still suggest you send it on-list first
(with proper prerequisites metadata), so that we can check the reviews
from others as well as Sashiko before the final integration.

>=20
> > Ack. Our driver(s) are just shims between hwmon and WMI. If the WMI
> > methods do not provide an approach to verify the data's validity, we
> > simply trust whatever the firmware reports.
>=20
> Personally, sometimes I feel like our driver(s) are just a combination
> of quirk entries xD, but it is fun.

Yeah, that's the situation of any platform-specific code. X86 ACPI/WMI
platform drivers are the least quirky ones among them.

It turns out we live in a quirky world!

Thanks,
Rong

>=20
> [1] https://punnay299.github.io/lenovo-fans/
>=20
> Thanks,
> Punnay
