Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798118842;
	b=xcMZSXat7uyJ4q36mgZPk1QyRmh5UIMD/1+iGzi1cHJ+yGyPSICaholnrZkfLkF0utO1
	 GOi7+jWpy7EzsmsLLCEKSf1y6gtoRBrtTMsFwUTHFa6EL1LmC17x8VKNf7iAMddxBv5BE
	 Zic8hzKZMR+oM/KMvrKp1jtpT38i9E3Ii1sK68HPW5bKKq0w+OgvzNnCJIXHhEerSlmeN
	 pn9CB3pJCDaNN/SydhiUuyihuFUQxBNVi9+qR3aNgD4MOKZCZyYmYhTF3+N/ozD3I4h+v
	 VqLMq3fbVG6ERn08QLX+GrG4V41Pl5pmFnOfzLKGet3XafUzCAZgg03nKZPJo/IBsAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118842;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=DveY//pEX1Oa6B8wqP0DxPO1TJcegFBPuv4AtRzZMRU=;
	b=Ix5UTEIMr78BqJXVOQEWrTBvJFWwcy4nz+9LFGyAhB+mucr+Hxp1sO7qgUuJhM9sFLk1
	 p0EF5GbGxf/keI7tL6ktND4pSfbsDlWoUcuM8J/Aga07Rj7SlBOQQcSvgvByWKhBUO6Xh
	 CeJgERFOue/Wy8oYx9AIR7fY7aq72SaexV9DoFI+xkT4FrhEILBu0+ymkOum1C1F8pHPy
	 zBP0z+cl2PpMPc+o1nuNIEye7yoEC1r7crNf0lDzTImf4MN2nH34Sdvr06w/MW9ehQe+i
	 0QGT9RfLaXqUBVuXtPYBs1VkT8iUlnOfdZ+TDdJPHgyT/RBZVCphdgCnmZEZTTOa48A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=YwxQIPmz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61284606A31A;
	Thu, 24 Dec 2026 13:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61284606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=YwxQIPmz
ARC-Seal: i=1; a=rsa-sha256; t=1798118817; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=MRGG4q/PcqliSEtG2DPwt2wtfmyz3tRTW69VPa/0X8Rp9xTnURP1zL9t/sPtwUpw0/Sj9p59f6ONeVjDkT5aU76wa8w5JzA+i/HsL88NYj9nBs9UcOluN713AT3EeeR3po34msEF0UduZb/ar0lS6HeXQd8lQMOpE0e6Q4kKBIM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798118817; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=DveY//pEX1Oa6B8wqP0DxPO1TJcegFBPuv4AtRzZMRU=; 
	b=LJCuHDqgq08fx0wpNF+NBwCAiOP4RfQFiYtcrzWKvrB14ljTPlzUi885Zv9fyfdWg+slNhNYg7I/Bdl0bQVH65R1rLVvLuNjoSux4qu2UmMH8rQ/0FuMMtKC/IEKyA3hA8cVkB3EkMgK3t7anvN8Q7+QI93i4DmlFFmvH7OFKkc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=YwxQIPmzuIGR6JKUokdVNTWK27A2W7MS1mErWjLIjQ0+B/gYgKli7/e4eP+ayJGxpD4WMad63CxSY5kP1xh4SsCl3nihA9DRjLuBVnIAMbLCTlbSBIycuPtn54Jo2KmqFHLhTfNP5am4r+A3PThIo5ak0JwIqJyHIOANOH9U1DZV3SMJ42eY72olGHT4osa0J8ZQwoqCPxXPlgdzYbz46ea7WQVz10I/nQHtdk4z6C/DvtJ0woD/wn8jmCbY7EltsLFvbt7Zhn5nXwZPx0bLnwiXWMSm0ah6NGsW1FID9XDsoeTnl+RiL1xJyD8slz/nTdFuW9y2qPb9ylCKNDBXoA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=DveY//pEX1Oa6B8wqP0DxPO1TJcegFBPuv4AtRzZMRU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798118814987234.4942284604898;
	Thu, 24 Dec 2026 05:26:54 -0800 (PST)
Message-ID: <83eea112546b652876fd338b3c7a45b6a7a12202.camel@rong.moe>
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
In-Reply-To: <20261223232141.16172-1-punnaysharma805@gmail.com>
References: <7ee1925cf39b966316d5703a90533280dceb92ad.camel@rong.moe>
	 <20261223232141.16172-1-punnaysharma805@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Thu, 24 Dec 2026 21:21:46 +0800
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

On Thu, 2026-12-24 at 04:51 +0530, Punnay Sharma wrote:
> Hi Rong,
>=20
> I tested your v2 on my LOQ 15IRX10.
> The setup and the results are in my reply to its cover letter [1].
>=20
> Let me 1st tell you guys the current status of the series:
>=20
> - Fan Table Data in lenovo-wmi-capdata, the live thermal mode
>   in lenovo-wmi-gamezone, the new lenovo-wmi-fan driver for
>   Fan_Get_Table, and a helper in lenovo-wmi-other that converts
>   RPM to PWM currently work=C2=A0
>=20

Ack.

> and I also tested Vladyslav's v2
>   (with the fixes you suggested) of Fan Full Speed and it also works.
>   I tested it with the option that ignores Fan Test Data (see patch 4 in =
[1]).
>=20
> - the new RPM range and pwmX_auto_pointY_* are still pending. Both
>   depend on my questions below.
>=20
> On Wed, 2026-12-23 at 02:26 +0800, Rong Zhang wrote:
> > I think we can take the advantage of fanX_enable by defining the below
> > modes:
> >=20
> >    0: full speed (Fan Full Speed or Fan Test)
> >    1: manual (Fan Test)
> >    2: auto (default curve, Fan Method or Fan Test)
> >    3: auto (custom curve, Fan Method)
>=20
> I think you mean pwmX_enable. I'd add 3 together with write support, not
> in this series, because it needs Fan_Set_Table. Also, in Vladyslav's
> last test [2] the fans didn't follow the stored table after switching
> from custom to balanced and back, and my laptop does the same (see
> below). So a read-only driver can't know whether 3 would be true.

I meant we we'll add 3 when introducing write support. For now this is
just a description of each mode's associated interfaces.

>=20
> > Still, we should validate Fan Table instances once collected by
> > ignoring unordered instances with a dev_warn().
> > [...]
>=20
> OK. I'd do this in lenovo-wmi-other, like your check of the Fan Test
> Data. It runs once at bind, for fans 1-4 in all five modes, before any
> fan is hidden. The debugfs file of lenovo-wmi-capdata then still shows
> the faulty instance.
>=20
> I'd ignore an instance if a speed or a temperature is lower than the one
> before it. Equal neighbours must stay allowed: all 32 dumps have
> instances with equal temperatures, and 14 have some with equal speeds.
> With this rule, only fan 3 of NXCN19WW is ignored.

Ack.

>=20
> > Given that FAN_TABLE_DATA also describes the same thing, I can think of
> > (c):
> >=20
> >     fanX_min: min(FAN_TABLE_DATA, FAN_TEST_DATA)
> >     fanX_max: max(FAN_TABLE_DATA, FAN_TEST_DATA)
>=20
> Cool, I wonder why I didn't think of this approach anyway, I think it
> needs Fan Table Data in lenovo-wmi-other, so I'd add it as its own
> patch in the series,=C2=A0
>=20

Adding a new component binding should anyway take up a dedicated commit
:-)

> using the speeds of all modes.=C2=A0
>=20

Ack.

> I found 2
> problems in the dumps:(
>=20
> - 16 of the 32 dumps with Fan Method have no Fan Test Data, but
>   Capability Data 00 says that the speed can be set. On a write, the
>   firmware does nothing (3 dumps), writes it to the EC field that the
>   current speed is read from (7), or writes only the low byte of the
>   RPM (6, 3rd point in [1]). So I'd show fanX_min and fanX_max for these
>   fans, but no fanX_target and no pwmX.

Ack.

>=20
> - On 3 dumps (R3CN44WW, R8CN25WW, T2CN33WW), Fan Table Data starts at
>   0 RPM, but Fan Test Data at 1800 or 1900. If writes use the new range
>   too, writing 0 to pwmX sends a speed of 0 to the EC. On T2CN33WW these
>   are the same bytes as for auto (4th point in [1]). On my LOQ (R3CN44WW)=
,
>   the fan then reads 0 RPM, and the EC didn't start it again when the
>   CPU got hot. I loaded the driver with relax_fan_constraint=3D1 and wrot=
e
>   1 to both fanX_target, which the firmware sends as a speed of 0. With
>   a CPU load, both fans still read 0 RPM after almost 3 minutes, the
>   last 89 s of them at 80 to 89 =C2=B0C. The 0 RPM in Fan Table Data is p=
art
>   of a curve that speeds up with the temperature, a manual speed isn't.

Hmm, considering that you want to enforce the per-point minimum floors
(1,1,1,1,1,1,1,1,3,5), it also makes sense to disallow stopping the fan
by default. Both constraints can be relaxed by relax_fan_constraint=3D1.

>=20
> I know you'd permit the wider range for writes. But because of the
> 2nd problem, I'd use the lower minimum only for the scale:
>=20
> - For pwmX and the auto points, 0-255 will cover (c), so 0-5400 RPM on
>   my LOQ.
> - fanX_min and the lowest speed for writes will be the minimum of Fan
>   Test Data, 1900 on my LOQ. A lower pwmX gives 1900, like 0 does in
>   your v2, and a lower fanX_target still gets -EINVAL.
> - For fanX_max and the highest speed for writes, (c) again.
>=20
> If fanX_min showed 0, fanX_target would still refuse 1000, and writing 0
> there means auto. The downside is that on these 3 dumps the scale starts
> below fanX_min: on my LOQ, pwmX values from 0 to 94 would all give
> 1900 RPM. I'd document that. Is that OK for you?

Ack. Some BLDC fans with PWM control also work similarly, so there is no
semantic issue.

>=20
> > Doing the same on Fan Method also makes sense as long as:
> >=20
> > - the firmware keeps the custom fan curve once set, even after switchin=
g
> > among different gamezone modes
> > - some devices don't have the constraint
> >=20
> > I will be OK with whatever agreement you three reach about this.
>=20
> As you agreed after Vladyslav's test, I'll keep -EBUSY for the auto
> points. My laptop stops following the curve too (see below). And in
> extreme mode, Fan_Get_Table returns a fixed table on 25 of the 32 dumps,
> not the stored one.

Ack.

>=20
> Ston and Vladyslav, is this OK for you too?
>=20
> > > 1. Does a fan speed set through LENOVO_OTHER_METHOD (fanX_target, pwm=
X)
> > >    override the custom curve? Does it survive a mode change?
> >=20
> > Doesn't your device (LOQ 15IRX10, R3CN44WW) support Fan Method + Fan Te=
st
> > according to the web page? Could you test it?
>=20
> Yes to both questions, it does. For this test I called Fan_Set_Table from
> a local test module. The CPU was at about 50 C.
>=20
> - fanX_target overrides the custom curve, also with a lower speed. With
>   a curve that gave 3000 and 3300 RPM, writing 2200 brought both fans to
>   2200. Writing 0 brought the curve back.
> - fanX_target survives a mode change. I set 3000 and switched from
>   custom to balanced and back, and from balanced to custom. (Before this
>   test, I hadn't set a curve.)
>=20
> The curve itself doesn't survive a mode change, and the fans didn't
> follow it before my first Fan_Set_Table call:
>=20
> - At first, Fan_Get_Table returned the levels 1, 2, 3, 4, 5, 6, 7, 8, 8,
>   8, but both fans ran at 2200 RPM in custom mode. That speed isn't in
>   Fan Table Data of my laptop, for any fan or mode.
> - After I set exactly these levels with Fan_Set_Table, the fans went to
>   1100 and 1400 RPM, which is level 2 of their tables. With level 7 they
>   went to 3000 and 3300, with level 6 to 2400 and 2700.
> - With level 7 set again, I switched to balanced. The fans went to 1100
>   and 1400 RPM and stayed there for 45 s after switching back to custom,
>   although Fan_Get_Table still returned level 7. Vladyslav saw the same
>   on LZCN45WW [2]. After writing 0 to fanX_target, they ran at 2200
>   again. After setting the same levels again, they went back to 3000 and
>   3300.
>=20
> I also have to add something to my last mail. I wrote that Fan_Set_Table
> writes the speeds of fan 1 for all three sensors. The AML does that, but
> fan 2 didn't run at them here. It settled at the speeds of its own table
> for levels 2, 6 and 7. (At these levels, that is also fan 1 + 300 RPM.)
> So I'd keep showing each fan's own speeds.
>=20
> So pwmX_auto_pointY_* would show the curve that is stored, even if the
> fans don't follow it, and a read-only driver can't see the difference.
> I'd say so in the documentation. Is that a good idea?

Ack. Our driver(s) are just shims between hwmon and WMI. If the WMI
methods do not provide an approach to verify the data's validity, we
simply trust whatever the firmware reports.

>=20
> > If we want to map all sensors to pwmX_auto_pointY_temp, we may take the
> > advantage of pwmX_auto_channels_temp, which is a bitmap:
> > [...]
>=20
> Hmm, I prefer leaving this out for now. Fan_Get_Table returns no temperat=
ures
> on any of the 32 dumps. SensorTable is a copy of the levels on 11 of them=
, and
> all zeros on 21.

Did you mean the read-only driver will not expose pwmX_auto_pointY_temp
for the time being?

I am not opposed to this if you plan to defer it until write support is
introduced.

>=20
> In your mail to Vladyslav you also asked which sensors each model
> prefers. These are the sensors in Fan Table Data, the same in all modes:
>=20
>   fan 1   fan 2   fan 3   fan 4   dumps
>   1, 4    5       -       -       29
>   1       5       -       4        3 (Q7CN, RECN20WW, SMCN19WW)
>   1, 4    5       5       -        1 (NXCN19WW)
>   1, 4    1       -       -        1 (UACN23WW)
>=20
> RECN20WW and UACN23WW are counted twice, as the sensors differ between
> their tables.
>=20
> I can't see which sensor the EC prefers. On 11 dumps, Fan_Set_Table
> writes the temperatures of all three rows (sensors 4, 5 and 1) to the
> EC. They match Fan Table Data, except for:
>=20
> - M1CN37WW: all three sensors
> - some variants of LZCN32WW and LYCN50WW: sensors 5 and 1, with the
>   values that Vladyslav found on LZCN45WW
>=20
> On the other 21 dumps it writes only the levels.

Their firmware may still monitor the corresponding sensors as per
FAN_TABLE_DATA describes.

Given that we don't really know which sensor the EC prefers, introducing
pwmX_auto_channels_temp should at least help us report FAN_TABLE_DATA
curves to userspace for its reference.

>=20
> And in your answer to Vladyslav's test, you asked how many models have
> level 0 defined. All 32 dumps store it without a check. On 11 of them,
> the AML looks up the speed, and for level 0 it reads the length of the
> row (10) instead. This gives 0 RPM on 10 dumps and 10 RPM on T2CN33WW.
> On the other 21, the EC does the lookup, so I can't see it. A test on my
> laptop wouldn't tell, because level 1 is 0 RPM in its custom rows too.
> I'd support only levels 1-10, as you said.

I guess we could allow setting level 0 when relax_fan_constraint=3D1, but
that=E2=80=99s a story for another day ;-)

Thanks,
Rong

>=20
> [1] https://lore.kernel.org/all/20261223231824.15580-1-punnaysharma805@gm=
ail.com/
> [2] https://lore.kernel.org/all/20261222195421.637346-1-karpenkovladyslav=
227@gmail.com/
>=20
> Thanks,
> Punnay
