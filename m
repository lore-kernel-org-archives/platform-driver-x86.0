Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630227;
	b=fkII+z2CHPh0whtBATc9vnm/2JCkEHEvwqGzO9e2GVwXedlHDkb9ZDNNeVXjfEt8NU3u
	 5tsAQ/MJo4YsrZTHIV0vy6PoZj38MDpdHb5w/JZBS3/W6eXCXni6CfWU1nAZWqp/LVfB3
	 dQC0/39FvPPGDUlhPXCZrUDCU5DBwrjGwXfzpl0QWb1lbZea4UOOfdr0QOcNrZguKsvTG
	 rfahKCGD3YSjDpInEjhxzq0y2T8P8Ah26L+N7TV7NBl0a6a+Byu1UvCWIbZn+5C1BllX1
	 zvJN0qc6ZqzIFx/+nseUgi3TZn1tSwNY+QmnMSxP6SPTP/N5zWzEOSNwaYcfLMNxaAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630227;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=pcleknyPInNBvGaysoOjgBm7MDlaVecdKUA7PSFtsn4=;
	b=aItgwBLyJfYNWY0XrtzHpaMXFu6lHjj40rp+ZLANxparxpwgqBRf33x5xU9lLVwB9Htl
	 4W5j2NzvZ1edRU4ZJrxrw873KbDW4Z65+BbCugDD3d0h5mowI+jxBFAMf12X64KIPtbxO
	 DigKUO9VWHtsrdnIpIO8NuEZajPX20aA7cSAEGgcx4ycHDFl4swft8zW33g90tk6R4vP/
	 G+laCjJB0f5L+smFQJ2aEU/PW7ODRz80LiFAReg3TS9afcaqbnNyy3Cqgdk9f2h4xOMQP
	 8AnhiDz2u1G+yMI3NjYGn03KslT/HX/7A2qlErm6I9+icyZpyM7T1RO2TTlPu6S1fvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=RVg4NoLu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BB1606A32D;
	Fri, 18 Dec 2026 21:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02BB1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=RVg4NoLu
ARC-Seal: i=1; a=rsa-sha256; t=1797630212; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=T2HhvSxWl+5iUfVbS9ffwMda18JSqdRVCHEyqlBOZeyO8YzdsIeuoWSXR5hWXpHfVbj5Hb+1ZYtsVLfnPKFY3awrnHb6mpGcQ/HC6jIy6ntSscFxwJoh7JsLP2Dj1DQtV71dAWUKahKp79/EEdTKl3yMHgvBdyA2j++eYDo9k44=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797630212; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=pcleknyPInNBvGaysoOjgBm7MDlaVecdKUA7PSFtsn4=; 
	b=bBMlyNRhIE9h4YRp9QAB0p84wdgDCE99Wd4ZSQHOOOHGZnyu23btomvx3HGvX9QcP4Mops1DTa0FppMtsVnloC4rXW+Y4hXJ31B8aEuncSOYBtDvI4vpHSj2gmeSdTEQKdT8rWSzkthMq08R46Jz98Y23Y3nT+4EJ3SMIvKE56E=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=RVg4NoLukn825IHhGObvioxklrTRrVGV7gTzGTK8NEmAkOS7GGF7d8AwvV8V2GKCKKQWwB85xP8f66eIzJAaNch5rvc6nJuI1TchwxYiVgg92pQrgm/ELn8dYR7FkxGDO4m15bHxLjVVGMDd83AGvQQkbo0A6vIMz4hKdzyaQ4OsY0ZtIz8ESwQ+ggxz8AYNu8fDnKRgtkyZ/xEqROQ8ef7yXgalNrms/ON3Atf2sxbgbnw6QnvNNa2P4gYy1p/T9ivYMnZIZD8uxLPdIhgpHCzchf7+cNrSdC3VbTwlzfZVsMantA5BYaxOGtrEHi3smFhIa9k84yFHzNPIpdvylQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=pcleknyPInNBvGaysoOjgBm7MDlaVecdKUA7PSFtsn4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179763021188485.78450314958957;
	Fri, 18 Dec 2026 13:43:31 -0800 (PST)
Message-ID: <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan
 curve support
From: Rong Zhang <i@rong.moe>
To: Jia Ston <ston.jia@outlook.com>, Vladyslav Karpenko	
 <karpenkovladyslav227@gmail.com>, Punnay Sharma <punnaysharma805@gmail.com>
Cc: Aditya Dash <mradityadash@gmail.com>, Mark Pearson	
 <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, Ilpo =?ISO-8859-1?Q?J=E4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,  "platform-driver-x86@vger.kernel.org"	
 <platform-driver-x86@vger.kernel.org>, "linux-hwmon@vger.kernel.org"	
 <linux-hwmon@vger.kernel.org>
In-Reply-To: <179761362567.524388.7867011146823368110@outlook.com>
References: <179757393008.187073.10858116710642468145@outlook.com>
	 <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe>
	 <179761362567.524388.7867011146823368110@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sat, 19 Dec 2026 05:38:25 +0800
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

Hi Jia, Vladyslav, Punnay,

On Fri, 2026-12-18 at 17:07 +0000, Jia Ston wrote:
> Hi Rong,
>=20
> Thanks for the quick review.
>=20
> On Sat, 2026-12-19 at 00:22 +0800, Rong Zhang wrote:
> > Please do not reference a WMI method with its ACPI object name. It's no=
t
> > guaranteed to be the same on different firmware. Referencing them with
> > MOF class names is preferred.
>=20
> Understood. I'll use the MOF class names (e.g. LENOVO_FAN_METHOD) from
> now on.
>=20
> > AFAIK, there is already ongoing work for them.
>=20
> [...]
>=20
> > See the thread at
> > https://msgid.link/20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4e=
dbcd16@gmail.com
>=20
> [...]
>=20
> > See the thread at
> > https://msgid.link/20261214044540.215275-1-punnaysharma805@gmail.com
>=20
> Thanks, and sorry for the duplicate: I had missed both threads and have
> read them now. I'll drop the plan to send our own patches.=C2=A0As I
> understand it, the full-speed patch will be carried in Punnay's series,
> to be posted after v7.5-rc1, so I'll review and test that instead.

Punnay prefers finishing a series for read-only auto point channels
first, so there won=E2=80=99t be many difficulties in the short term, but I=
'd
recommend you coordinate together (not necessarily on-list) during this
period. It is going to be a complicated work and definitely needs more
"data points" (I actually don't like the term personally because LLM
abuse it, but whatever) to get write support shaped and to work around
quirky devices.

>=20
> One data point on the custom-mode limitation discussed there: it is not
> specific to LZCN45WW. legion-laptop.c carries the same quirk (the switch
> only takes effect in custom mode) for 24 of its model entries.=C2=A0
>=20

How many models in total support custom fan curve? Is 24 a majority? I'd
like to see a proportion of "quirky" devices to "non-quirky" ones, so
that we can decide if we should invert the definition of a quirk.

Basically if most devices need the quirk, it's no longer a quirk in
practical, and being able to work in non-custom modes becomes a quirk.

I am OK with either:

- not enforcing the limitation to the hwmon attributes at all, as long as
the written values survive across different modes (I guess this is the
case?)

or:

- enforcing the limitation by default and loosen it with a quirk (and
optionally, a module parameter), as long as 24 is a majority
- invert the definition of the quirk above, as long as 24 is a minority

> So
> documenting the behaviour without naming a model, as you suggested,
> matches what we see.
>=20
> > > One critical safety detail observed on hardware (e.g. LPCN59WW, Q7CN)=
:
> > > these firmwares interpret the 10 table entries as discrete level indi=
ces
> > > (1..10) into LENOVO_FAN_TABLE_DATA, NOT percentages (0..100). Writing=
 a
> > > percentage value above 10 can trigger an immediate thermal power-off,=
 and
> > > firmware enforces per-point minimum floors (1,1,1,1,1,1,1,1,3,5).
> >=20
> > What about other devices? Do they expect percentage values?
>=20
> I have no device where percent is confirmed.
>=20
> legion-laptop.c started out sending percent to Fan_Set_Table on every
> firmware. Each firmware that was later checked against its AML and
> LENOVO_FAN_TABLE_DATA, and in several cases on hardware, turned out to
> take level indices. That is a bit over 30 firmware families by now
> (KWCN, LPCN, M0CN..M3CN, N0CN, NMCN, NRCN, Q6CN, Q7CN, Q8CN, QNCN, R3CN,
> R8CN, S2CN, ...).

Fine. Let's consider this behavior the golden standard and define the
others as quirks.

>=20
> Two firmwares are still handled differently in our driver: N2CN as
> percent and SECN (LOQ Essential 15IRX11, 83SC) as RPM/100. I have not
> re-checked either against its AML, so please treat both as unverified
> rather than as evidence for a second unit.
>=20
> So for mainline I would treat the unit as unknown unless the firmware
> provides a sane LENOVO_FAN_TABLE_DATA ladder to index into.

If the unit is unknown due to a missing or invalid LENOVO_FAN_TABLE_DATA,
we'd need to hide auto point channels unless a quirk table entry or
module parameter has selected a unit.

>=20
> I also need to correct one statement in my mail. The per-point floors
> (1,1,1,1,1,1,1,1,3,5) are what Lenovo Legion Toolkit applies on Windows.
> The firmware does not enforce them: in the AML we read (e.g. Q7CN),
> Fan_Set_Table copies the bytes to the EC with no range check. That is
> why an 82WM on LPCN59WW powered off about 6 seconds after one point was
> set to 50. Any write path has to validate in the kernel.

Then, will writing (1,1,1,1,1,1,1,1,1,1) trigger a thermal shutdown? If
not, we don't necessarily need to enforce the same constraint I guess?

IOW, why LLT enforces it? If this originates from Lenovo's official
utilities we should mimic it, otherwise we can forget about it as long as
it does no harm.

>=20
> > >   - Should LENOVO_FAN_TABLE_DATA be added as a new component type in
> > >     wmi-capdata.c (alongside LENOVO_FAN_TEST_DATA)?
> >=20
> > Yes. In this manner, it shares most infrastructures used to pair wmi-
> > capdata with wmi-other, many of which are necessary for faulty devices.
>=20
> OK, thanks.
>=20
> > It makes more sense to map the target RPM of each level, instead of eac=
h
> > level index, to pwm 0-255. See also my recent series
> > https://msgid.link/20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe
>=20
> Agreed, that keeps a single pwm scale per fan. Two properties of the
> data we have seen that matter for this mapping:
>=20
> - On these firmwares the level table is shared by all fans (FSID 0),
>   while the RPM ladders in LENOVO_FAN_TABLE_DATA are per fan and per
>   mode. The same stored level therefore reads back as a different pwm
>   on each fan.

Hmm, IIUC this implies that such devices do not provide per-fan control.

In this case we should only expose pwm1_auto_point* and use it to control
all fans, like Vladyslav's fan full speed patch does.

We can calculate the mean of all fans' RPMs per-level and expose it to
pwm1_auto_pointX_pwm.

OTOH, does any device have per-fan level tables?

> - A valid level can map to 0 RPM. Some ladders start with zero entries
>   for fan stop.

That's why mapping pwm1_auto_pointX_pwm to raw levels is fragile and
semantically incorrect.

Thanks,
Rong

>=20
> I'll bring anything further to Punnay's series when it is posted.
>=20
> Thanks,
> Ston
