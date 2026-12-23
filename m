Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044000;
	b=m9fzwaocrHwKv0ENQ6W16hmvSq3hdZIqqvONKORawllKU4CTxs6kbFrI6WndnaZWt/BE
	 IR6Rvx+9XHFxGXPKjYUe0Sum3I7I8prpP2JrORrbvSwlxhA6wTgOND6DVPwzPQGuJrvRR
	 jnD+6+Zlc4lbxaBZFPYdMSuuHTecBETo8MDC+VgjfU77dB7AMMnWKZr6H15aAnT0XIhwh
	 or1F4P4iVc/IHJuNm3I9hzObPz+f/KTV6qrXA2tYmNWVcMThM0RNKWepZBpFgcX4fBwJ5
	 s/EC/KvAVUmOKp4gDzMR9GbWevfOcL5L9ECpGFMthkiv0C4qpRYtcNGIs1Z+Bg+mBwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044000;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=jDP7jj43Vf1p8NTsGWqUl9bvOWX5brPANMoxRrVz+iM=;
	b=T7TNtzI+E+hXh0l1snRkJZQjVOt0+Cv3N+0wJetETKCWR9AJSDd/GiHVIZsR0jsWUJA8
	 MhZrzjC1fFTbFdnNEZyiq5WzdF74fNK7yEOS5JtH1Yi3qfAMfSLkmFiqsx5rQqVpmj+H1
	 bJB69T/odspXVenI8/8v0akw2HPBnRApVRwZPYjD3jn+kyVO8sP23LdTbBe6Wzmbzp3GZ
	 EQXkXgmM0PdJGdTCpuRlisDcS+N3U/K3omdFc1JbvD0zuDHSXBBDiu6KOi4oXPNuROd42
	 T/NtULW8dMhyectnLGl7xJxiyJyMQE5oVBcFkU5fw5edueEz2gldZ1Bph1zMbsnAKjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b="C/J/fCsG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.13
Received: from sender6-op-o13.zoho.com (sender6-op-o13.zoho.com [165.173.180.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E0F606A31A;
	Wed, 23 Dec 2026 16:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=C/J/fCsG
ARC-Seal: i=1; a=rsa-sha256; t=1798043985; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ajAd6ZEl4AcBNuGebQkUHwdXIMAobXE94MxXtP5GC2jAAB0Bjhnd5bKTGMFTKU+ERG+T03m8zZFIqnDzmmRyhqhgASa54/AW3m1KlMNnD1W1ijuvJbNzWwwnxAKDC0kX3sNhoF4K858Yy0DRXazLDsvulGlSvNHuJrKqln0s/jA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798043985; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=jDP7jj43Vf1p8NTsGWqUl9bvOWX5brPANMoxRrVz+iM=; 
	b=kfEGyUCFj7Wp/ARvkVlK5kKnQvZpU6UByxXmEGyMqzFg2QzlpShjQ4/c40uJDGrn8BW/jmD0cOUNLECNU2lz+NHikI7ZWRy/qpzzQgL7wToOdVe2ueln+ToJUYZWqyD5PvDlnaivUDoJ7aHfIWX+8jqWThR8RsK8xp5KKpvf1n8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=C/J/fCsGHRh67YCvm3H93XXj8/SFISBh/QabV1clDbXDBJ60Lr7pyc0Zl81hXuGDlBg0zdgL9R8BZaGVz+Mv1laVuwGDv89cqB1X2vc32d5Q+DAVK657p5QlCvL1S1nRfHbQvvairi3qXx1kNMki2KSNROX7bY9bVaVSWue80eTK+EuLySX7QAGgq0YYjJiWzZTnaPaU+xOhl1WJRhcXQg/uko7duEzmsoFBHOaY6/ktOzzT7Akm4gxElaXTe1s67+iF//uGIqbdFQDxYdWxP+LvnOL+4wU/l3+Us95qFvHp4aodkFX5ICok1sF/iNJ2NWVcMhbH4M4O0R0kZgtAeg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=jDP7jj43Vf1p8NTsGWqUl9bvOWX5brPANMoxRrVz+iM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798043976513713.9124107162569;
	Wed, 23 Dec 2026 08:39:36 -0800 (PST)
Message-ID: <25d32a0a1be89bfb2598db83d96b501ca2ce73be.camel@rong.moe>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan
 curve support
From: Rong Zhang <i@rong.moe>
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, Jia Ston
	 <ston.jia@outlook.com>, Punnay Sharma <punnaysharma805@gmail.com>
Cc: Aditya Dash <mradityadash@gmail.com>, Mark Pearson	
 <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, Ilpo =?ISO-8859-1?Q?J=E4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, 	platform-driver-x86@vger.kernel.org,
 linux-hwmon@vger.kernel.org
In-Reply-To: <20261222195421.637346-1-karpenkovladyslav227@gmail.com>
References: <179757393008.187073.10858116710642468145@outlook.com>
	 <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe>
	 <179761362567.524388.7867011146823368110@outlook.com>
	 <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe>
	 <179766483640.696560.5163132851603718041@outlook.com>
	 <ea992220d8861a9b4cb2ea044c8bf73d4951720b.camel@rong.moe>
	 <20261222003038.2765283-1-karpenkovladyslav227@gmail.com>
	 <5ebf4df266bdfab20959666ff580d69e8d8fdc6f.camel@rong.moe>
	 <20261222195421.637346-1-karpenkovladyslav227@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Thu, 24 Dec 2026 00:34:30 +0800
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

Hi Vladyslav,

On Tue, 2026-12-22 at 20:54 +0100, Vladyslav Karpenko wrote:
> Hi Rong,
>=20
> On Wed, 2026-12-23 at 02:41 +0800, Rong Zhang wrote:
> > On Tue, 2026-12-22 at 01:30 +0100, Vladyslav Karpenko wrote:
> > > - Fan_Set_Table (method 6) accepts mode bytes 0x01, 0x02, 0x03, 0xFF,
> > >   and 0xE0 with no bounds check on the level values.
> >=20
> > Could you test a custom fan curve in every mode and see if it works?
>=20
> Tested on my Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) at idle on AC
> power (pwm1_enable=3D2) using test curves that are flat at the low points
> (so this checks whether each mode applies the written RPMs at idle, not
> temperature breakpoints under load):
>=20
> - custom (mode 0xFF): works. Writing levels [8, 8, 8, 8, 8, 8, 8, 8,
>   9, 10] (3500 RPM at the low points) ramped both fans from 1700/1700
>   to 3500/3500 RPM in about 18 s. Writing [6, 6, 6, 6, 6, 6, 8, 9, 10,
>   10] (2900 RPM) brought both fans to 2900/2900 RPM in about 9 s.
> - low-power (0x01, 3500 RPM target), balanced (0x02, 4500 RPM target),
>   performance (0x03, 3500 RPM target), and max-power (0xE0, 4500 RPM
>   target), each with [8, 8, 8, 8, 8, 8, 8, 8, 9, 10]: the
>   Fan_Set_Table call returned without error in every case, but the fans
>   did not react. Both stayed at baseline for at least 25 s (1400/1400
>   RPM in low-power and balanced; 1900/1900 RPM in performance and
>   max-power).
>=20
> Mode-switch persistence (unlike Fan Full Speed):
> - Switching custom -> balanced released the active 2900 RPM curve (both
>   fans dropped to 1400/1400 RPM in about 17 s). Switching back
>   balanced -> custom without another write kept both fans at 1400/1400
>   RPM for at least 30 s.
> - Writing mode 0xFF with [8, 8, 8, 8, 8, 8, 8, 8, 9, 10] while in
>   balanced was also ignored (both fans stayed at 1700/1700 RPM for at
>   least 25 s) and did not take effect after switching to custom
>   (remained 1700/1700 RPM for at least 30 s).
> - Calling Fan_Get_Table after switching custom -> balanced -> custom
>   still returned [6, 6, 6, 6, 6, 6, 8, 9, 10, 10], and calling it
>   after each ignored write returned [8, 8, 8, 8, 8, 8, 8, 8, 9, 10],
>   even though the fans were not following those tables.
>=20
> So your first condition for not enforcing custom mode (the firmware
> keeps the custom fan curve after switching modes) does not hold on
> this BIOS. The table was still readable, but the fans did not resume
> following it within 30 s of switching back to custom.

Then we will have to depend on lenovo-wmi-gamezone and return -EBUSY when
not in custom mode, as Punnay has proposed.

>=20
> > > Level 0 gives a
> > >   target of 0 RPM in every mode. Level 1 also gives 0 RPM in quiet an=
d
> > >   balanced.
> >=20
> > I assume this implies that the 10-point RPM ladder describes level 1-10=
.
>=20
> Yes. Fan_Set_Table maps level N to entry N (1-based) of the 10-entry
> LENOVO_FAN_TABLE_DATA ladder for the mode byte. On hardware I could
> only confirm it in custom: level 8 gave entry 8 (3500 RPM) and level
> 6 gave entry 6 (2900 RPM).

Hmm, I wonder, how many models have level 0 defined? I am not sure if the
ACPI dumps will answer the question. Punnay, Jia, could you kindly check
your dumps and test it on your devices?

It's not a big deal not to support level 0 by default though --
supporting  level 1-10 is good enough :)

Thanks,
Rong

>=20
> Note: an AI assistant helped write the temporary probe module and test
> scripts, run the tests on my machine, and draft this reply; I reviewed
> the results and reply before sending.
>=20
> Thanks,
> Vladyslav
