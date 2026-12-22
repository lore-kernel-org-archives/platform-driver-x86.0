Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797964294;
	b=qHpWVYu67bzsehLCWSf89InvuZpp/Ev5McOFzxqJm4OxwzKVW5l6I869S7O5Dhc03n2N
	 phMtPUZQUcMJYdNtqle51OY631USkFvfCNqqZcinLxs9K6MiINqhEIyEqNnwsqpgZo+vb
	 BNm7hEcTWVCxLJ0RkygSliYiqGIbAINtlw+i4oZru7RkHqRIiR77D2t+DVRSxEfPCiXqy
	 1NsuCoFIFFXUwqyMIHegGhLzZVuCQhLpSIqMwIryS6jROkgQ+I4U6pzu3RkIvWJX7zAod
	 OeaYHQ/3xH/j8NTZrIdoVxYGss6hXxqu5bwffTLsu8lw/lhrtWO71OCKSTrCCeKHfag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964294;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=OI73HAldqlvJft4i2rlhVtjHPT/sBtyEpxNZC/Zzlow=;
	b=1YkuBIwmxEs3dEXvcIuFWjgNV8FrDLxnVnlzwaxX4fprFwkDW9TJ8sII+MAG6hQ3TnO3
	 +0kIBBOQSNRwgXjwsAIonsdP3GTfgwVk4DMTfi5glYukV3Fi9c/yGWYD+K7RDYKsjtDV0
	 XhC9KQ2JRpMGe8khrANz7TJnT8tbQ/bZ/B8gcLb9fYfdrwk1isLwy80vbHAjt+8y02eNh
	 lVpC5zeejMJ6GS4ZYV3wLKbgepgAYQrM0UycD5p3ngLRLKqEDxpv1WdlPPa59lYrZ32Ml
	 Jc4NCL5U4ypGGTLYBZeJAUpfikNRIw6gXg2zkaDaUlndMtSEKtN3pibYBz5eMjPU0Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=W8TKi03o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCBC606A31A;
	Tue, 22 Dec 2026 18:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DCBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=W8TKi03o
ARC-Seal: i=1; a=rsa-sha256; t=1797964271; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=JVbI+UCwtmlk74tUlVhJ0hTJMJ1+gnP3Il2JNu8rUiPNIEvWWd71WIJiRlV9mgyx93U0CeuGq4aYxZK3mo72QjqMgw0r5LF3p88NR6kGSuutt3TbSLyEHxyqUctInMhpZVgvgfZCOey8IO3PQZGKmxzCAiPoKwLKbLmLrtWPOGs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797964271; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=OI73HAldqlvJft4i2rlhVtjHPT/sBtyEpxNZC/Zzlow=; 
	b=i4Tuw4DcPBl9Iynpk+A8QIeWBK8M4H/RkfouOuHSamzH3wLOgByQ7IYcJbXiH3JQkd4ENrZeETVhDlQKF5+8gDUtbD6JMlkdUc9p5pHucGMpN2D5OvHEHh+OV8cOSeESwnwiD55ETn7n2SHKdEFcKv8A3eRjNoCnrLth4vfdCS0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=W8TKi03oHxqR3I8QKrDHjT+1kEYyfZ0TRyAlwiAo8taI8Hoc+bzw90c+yrJq7UNwCui68MZT/rcG7bOQfGSFVElg5/uGIfdp7yWCQnYXjAtzq2l77q211XZFq8Y1AbrHwHWYAJzwJPdgN2g6LAiPTfgrRaQSbzA9pWXwpIgAp35I+g9sltUIR7UqCYhH5qG86JmcMeIveSKwbnW3kLPs6AHzfoZDOiOJCRnm831turp8KlLd4KYQQOHEMS/QTqbAUvh0fw6cE6OiGFA9tvv7iDFalt25t5iidb7NBtnSBQ+ojMJQ5Dmw41LCz93Bdn/0GqLU/ftZWYSKynaCih2h7A==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=OI73HAldqlvJft4i2rlhVtjHPT/sBtyEpxNZC/Zzlow=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797964269031534.7634150777745;
	Tue, 22 Dec 2026 10:31:09 -0800 (PST)
Message-ID: <7ee1925cf39b966316d5703a90533280dceb92ad.camel@rong.moe>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan
 curve support
From: Rong Zhang <i@rong.moe>
To: Punnay Sharma <punnaysharma805@gmail.com>, Jia Ston
 <ston.jia@outlook.com>,  Vladyslav Karpenko
 <karpenkovladyslav227@gmail.com>, Mark Pearson <mpearson-lenovo@squebb.ca>,
 "Derek J. Clark"	 <derekjohn.clark@gmail.com>
Cc: Aditya Dash <mradityadash@gmail.com>, Hans de Goede <hansg@kernel.org>,
  Ilpo =?ISO-8859-1?Q?J=E4rvinen?=	 <ilpo.jarvinen@linux.intel.com>, Guenter
 Roeck <linux@roeck-us.net>, 	platform-driver-x86@vger.kernel.org,
 linux-hwmon@vger.kernel.org
In-Reply-To: <20261222090807.867688-1-punnaysharma805@gmail.com>
References: <179757393008.187073.10858116710642468145@outlook.com>
			 <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe>
			 <179761362567.524388.7867011146823368110@outlook.com>
			 <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe>
			 <CANw-i3mEg8V62-M0Has5BA3c4qLY1Pbc1KYcv7=++xs-ncx0Dw@mail.gmail.com>
			 <05b977be4ac2fc4bfc4cacd53225ea56326fc5a4.camel@rong.moe>
			 <20261222090807.867688-1-punnaysharma805@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 23 Dec 2026 02:26:01 +0800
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

Hi All,

On Tue, 2026-12-22 at 14:38 +0530, Punnay Sharma wrote:
> Hi all,
>=20
> This answers Rong's mail. There are also a few open questions at the
> end, and an answer from anyone would help. I added Guenter to Cc.
>=20
> On Sun, 2026-12-20 at 05:51 +0800, Rong Zhang wrote:
> > ...since you asked about pwm1, could you confirm how many models:
> >=20
> > - support Fan Method (i.e., custom fan curve)
> > - support Fan Test (i.e., fanX_target we currently support)
> > - support Fan Full Speed
> > [...]
>=20
> I found some more ACPI dumps (47 in total now) and counted them with a
> script. These are BIOS dumps, not models.
>=20
>                                dumps   BIOS families
>   Fan Method                      32              27
>   Fan Test                        16              14
>   Full Speed                      35              29
>   Method + Test                   16              14
>   Method + Full Speed             32              27
>   Test + Full Speed               16              14
>   all three                       16              14
>=20
> So every dump with Fan Test has the other two as well,=C2=A0
>=20

Thanks a lot for the counting.

FYI, my device (ThinkBook 14 G7+ ASP, PXCN27WW) only has Fan Test.

I think we can take the advantage of fanX_enable by defining the below
modes:

   0: full speed (Fan Full Speed or Fan Test)
   1: manual (Fan Test)
   2: auto (default curve, Fan Method or Fan Test)
   3: auto (custom curve, Fan Method)

> and 16 dumps have
> Method + Full Speed without Fan Test.=C2=A0
>=20

Typo: s/16/32/

> The Legion Go and Go S (3 dumps)
> only count for Full Speed, as their Fan_Get_Table works differently.
>=20
> > Hmm, I wonder why they are the same. Could you dump the fan tables and
> > attach it in the reply? Perhaps each level maps to an internal PWM valu=
e
> > and thus maps to different RPMs on different fans
> > [...]
>=20
> What I wrote was wrong, sorry. In the two-fan tables, only the Fan Test
> ranges are equal. The speeds of the levels differ between the fans on 15
> of the 29 dumps with such a table. So an internal PWM value is possible,
> but the tables don't prove it.
>=20
> I published the tables, as you suggested. Please refer to the website
> for them. The source of each dump is there too:
>=20
>   https://punnay299.github.io/lenovo-fans/
>=20
> I am not a web dev, but I tried my best and published the website by
> burning some tokens :) I hope it works for everybody.

Thanks. It helps a lot.

>=20
> > [1]Any fan that:
> >=20
> > - has a valid LENOVO_FAN_TABLE_DATA instance
> > - is controlled by Fan Method
>=20
> I think we should show the points for each fan that has a valid table
> and fanX_input.=C2=A0On 4 of the 32 dumps this hides a fan that has a tab=
le
> but is not listed in Capability Data 00.

Ack.

>=20
> > What about the other fans on the same model? If their speed drops at th=
e
> > same levels, we can sort levels before interpolation.
>=20
> They don't drop. Fan 3 of NXCN19WW is the only one in all dumps, and it
> is one of the hidden fans. So I think we can show the speeds as they
> are, without sorting.

Ack. Still, we should validate Fan Table instances once collected by
ignoring unordered instances with a dev_warn(). Note that validating them
once collected implies that an invisible fanX_input channel doesn't skip
the check, as we want to capture faulty firmware.

>=20
> > pwmX_auto_pointY_pwm: visible if fanX satisfies [1] above; read/write
> > values are interpolated using fanX's RPM range; writing to it
> > synchronizes other fans' channels
>=20
> I think this is better than the mean, and it doesn't need Fan Test, so
> 16 dumps would have the points without pwmX. I have a question: which
> RPM range do you mean if the fan also has pwmX? Fan 1 on my LOQ 15IRX10
> has 1900-5400 in Fan Test Data. With the first of its three tables it
> would read:
>=20
>   RPM:               0 1100 1600 1700 2100 2400 3000 3300 3600 4100
>   (a) table range:   0   68   99  105  130  149  186  205  223  255
>   (b) Fan Test:      0    0    0    0   14   36   80  102  123  160
>=20
> (a) is the lowest and highest speed in the fan's custom row of
> LENOVO_FAN_TABLE_DATA. It doesn't need Fan Test, and in all 32 dumps
> different speeds of a fan get different values. But the same value then
> means another speed in pwmX, and I found no other hwmon driver that has
> two scales.
>=20
> (b) is the range of pwmX, but the first four levels all read 0 here, and
> relax_fan_constraint changes nearly every point. Fans without pwmX would
> still need (a).
>=20
> I prefer (a), with a note in the documentation. Is that OK for you?

Basically, fanX_min-fanX_max describes how slow/fast the fan can spin,
and FAN_TEST_DATA is just *one of* the data sources.

Given that FAN_TABLE_DATA also describes the same thing, I can think of
(c):

    fanX_min: min(FAN_TABLE_DATA, FAN_TEST_DATA)
    fanX_max: max(FAN_TABLE_DATA, FAN_TEST_DATA)

If FAN_TABLE_DATA permits a lower minimum or a higher maximum, we will
happily permit a wider range when setting fanX_target/pwmX despite
FAN_TEST_DATA.

The auto point channels are interpolated using the new range.

>=20
> > pwmX_auto_pointY_temp: visible if fanX satisfies [1] above; writing to =
it
> > synchronizes other fans' channels
>=20
> On 30 of the 32 dumps fan 1 has two custom rows, for sensors 4 and 1.
> The speeds are the same, but the temperatures are not. I'd use the row
> of sensor 4 if the fan has one, and its first row otherwise.=C2=A0On 3
> dumps fan 1 only has sensor 1 (on one of them not in every table), and
> points 5 to 10 are 127 there. I'd show that as it is.
>=20
> On 11 of the 32 dumps I can see that Fan_Set_Table writes three sets of
> speeds and temperatures to the EC. All three sets get the speeds of
> fan 1, although fan 2 has other speeds on 3 of these dumps. On 3 others,
> some temperatures differ from LENOVO_FAN_TABLE_DATA, like Vladyslav
> found on LZCN45WW. I can't see what the EC does with them, so I think
> it's best to show LENOVO_FAN_TABLE_DATA for each fan and document this.
>=20
> > -EBUSY is preferred when can't control of something because others are
> > controlling it.
>=20
> OK, I'll return -EBUSY outside custom mode,=C2=A0and -ENODATA if the mode=
 is
> unknown.

I am personally OK with that.

Meanwhile, we seem to be on the path not to enforce the gamezone mode
constraint on Fan Full Speed, to prevent depending on lenovo-wmi-
gamezone. Doing the same on Fan Method also makes sense as long as:

- the firmware keeps the custom fan curve once set, even after switching
among different gamezone modes
- some devices don't have the constraint

I will be OK with whatever agreement you three reach about this.

>=20
> Please tell me if you don't agree with one of these.
>=20
> I can't answer these from the ACPI dumps. Does anyone know:
>=20
> 1. Does a fan speed set through LENOVO_OTHER_METHOD (fanX_target, pwmX)
>    override the custom curve? Does it survive a mode change?

Doesn't your device (LOQ 15IRX10, R3CN44WW) support Fan Method + Fan Test
according to the web page? Could you test it?

>=20
> 2. What do sensors 1 and 4 in LENOVO_FAN_TABLE_DATA measure?

I guess Mark and/or Derek should have some documentations about the
sensor id.

If we want to map all sensors to pwmX_auto_pointY_temp, we may take the
advantage of pwmX_auto_channels_temp, which is a bitmap:

userspace:=09echo U32_MAX >pwmX_auto_channels_temp
=09driver:=09silently unset all unsupported bits

userspace:=09cat pwmX_auto_pointY_temp
=09driver:=09returns temperature from Fan_Get_Table()

userspace:=09bits=3D$(<pwmX_auto_channels_temp)

for_each_set_bit(i) {
userspace:=09echo BIT(i) > pwmX_auto_channels_temp

userspace:=09cat pwmX_auto_pointY_temp
=09driver:=09returns temperature from Fan Table level Y
sensor i
}

Selecting multiple but not all sensors still causes pwmX_auto_pointY_temp
to return temperature from Fan_Get_Table().

On probe, all sensors are selected.

The attribute is provided only for informative purpose. It's only
writable when fanX_enable !=3D 3. Switching to fanX_enable =3D=3D 3 implici=
tly
selects all sensors, but has no effect on the custom curve written to Fan
Method otherwise (I guess this is how Fan Method works, right?)

>=20
> 3. Does a temperature of 127 mean that the point is never reached?

I'd assumed it means "don't care, see other sensors" or "don't care, see
the previous level" (if it's the only sensor associated with the fan).

>=20
> 4. Which fan does each of the three sets above drive?

Several fan ids are standardized IIRC. I plan to add fanX_label channels
in the next cycle.

>=20
> And two questions about the pwmX_auto_point* files, which are read-only
> in my series:
>=20
> 1. They return -EBUSY while the firmware runs another thermal mode,
>    because the curve isn't used then. pwmX_enable can still read 2
>    (auto) in that case. Is that acceptable?
>=20
> 2. With (a) above, the auto points and pwmX of the same fan have
>    different scales. Is that acceptable if it is documented, or should
>    they always share one?

I think my proposed design above should've answered both questions.

Thanks,
Rong

>=20
> Thanks,
> Punnay
