Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797965220;
	b=iS3nSbfrWy/sF4QLo6G1w/qG/UKB/CV5Da7QHGzeAq00saJ0AA6e88I8wYNSPZEnG26t
	 4NyB5Bajv0E9ir9zuGq6xKU8eUUTSAU9ojU1R+siLsB+pir+AxT0yFINwS2AwRT+WW0zv
	 Grom5cV8RLNXOZUNHMEx7eMQKUBpPLiiykxdTqhsc1avoO9jRam5KXTjSfNsH1HQQYLv1
	 8c1YsxFoFvznGg5Iz2uEzokYbt70g9grx7iV1JzZlhBqyW+XfZljVOq7mTzIxnW6OR752
	 5GLWyRFdASBWdkSppUrI7kjRx2S3LZ4d4/lScwNMB1mxVXbAspwNeLS3L++6cU+tcwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965220;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=JTPsKUNjcOjYiVD/cjcujsVvUHhIdi0w4UHs+c5pKks=;
	b=wL5lBU2YP9Bywuin60+cxzEOnADPBk4XXxKOhQH/2ZEbYT470FzUdOWyEVjIrZorY/ss
	 zDm0pT0TTGxCmCpifdudij2xN5WwK1drV6cjGNcGVL9Eqj/pN5xFnta6j/XyYB0FCYKqy
	 dOoZBcMHBlcagJNwuSDA3LLFKxm4Hi1l1alHBsXy/c4hAsbIcL+XqE19yYuU4QNm7Egim
	 IiXogGi2GfnRL0s1H2FAiHzWKN5sX/lml9Vz8uOQdLRNB5zTtKle2H6vDAPUv6r4bVAIT
	 KN7caINaiL41JX2aM15E55xg3pU8u82RwUFCHvXEY53rTmFPpq07vuNJxuiytTICA+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=b72wunGr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.13
Received: from sender5-op-o13.zoho.com (sender5-op-o13.zoho.com [165.173.182.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E2C606A31A;
	Tue, 22 Dec 2026 18:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=b72wunGr
ARC-Seal: i=1; a=rsa-sha256; t=1797965209; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=OaSodxSNuZvS0GuCMMVJjfHZF83FeFB4DYuJrcpbsQAqHsdI+S3Vxz7xknwBhD6L3Ly/lmP/RECDRyGWqxo1u4L4dE4Ei/g7pgKhuKg3G+vzUPBkwUdY1sqoysJbUghooDPHm0aZ0dBMAcU6/jEsNXcOza/qtzuCkYpKQyqxtUw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797965209; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=JTPsKUNjcOjYiVD/cjcujsVvUHhIdi0w4UHs+c5pKks=; 
	b=XfeLQQtfTd/LZX5AXK/YAmOui4Ffn81Y2GllMIDhU3p3ijx7ok6QOIHGO7DtIoSlNfuEZlBcy+hrVJbwk+6C8t/CLR51etNEsQVAIzzIzRF3OU8RX9jeZf3yIZXOdRwkMAlgIdHBK9gFXnYuHDgwFs5x2xVrNbX4LNi0pB/YIl0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=b72wunGrF+XtKXTHY76JZ5WBOvjQ0bnKRZHXskVVtuPT4hxh6zp/PGJk0uwykWg3pDPyWei1rjS32tzlfA466xkyUJmbcc56Hc2s4BE/d6jGHRWF1eT/OBLlcQDvKh29YQ3g3oXTJaBSrKGBd9ys9QJddgu44apgjeZCfk/QWDuSKCcss/USiudJq95V0G321lz847A+H/2cESOJp0rXmRtNXru6D9juslRmUX3ujLMEbx8fs/oZXUG2V8I04Ryf4DcNJ03oy69gE6OXOehshz9Q22fhxFC/O+6pPRuFCde9cGViihMfHdgexF1wgC91g78lnBM2rVsKIvZ3Q3oraw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=JTPsKUNjcOjYiVD/cjcujsVvUHhIdi0w4UHs+c5pKks=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179796520859678.23349271728011;
	Tue, 22 Dec 2026 10:46:48 -0800 (PST)
Message-ID: <5ebf4df266bdfab20959666ff580d69e8d8fdc6f.camel@rong.moe>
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
In-Reply-To: <20261222003038.2765283-1-karpenkovladyslav227@gmail.com>
References: <179757393008.187073.10858116710642468145@outlook.com>
	 <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe>
	 <179761362567.524388.7867011146823368110@outlook.com>
	 <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe>
	 <179766483640.696560.5163132851603718041@outlook.com>
	 <ea992220d8861a9b4cb2ea044c8bf73d4951720b.camel@rong.moe>
	 <20261222003038.2765283-1-karpenkovladyslav227@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 23 Dec 2026 02:41:43 +0800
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

Thanks a lot for the test.

On Tue, 2026-12-22 at 01:30 +0100, Vladyslav Karpenko wrote:
> Hi Rong, Ston, and Punnay,
>=20
> On Sun, 2026-12-20 at 06:17 +0800, Rong Zhang wrote:
> > On Sat, 2026-12-19 at 07:20 +0000, Jia Ston wrote:
> > > What we have seen is that outside custom mode the firmware accepts an=
d
> > > stores the bit, but the fans do not change. That agrees with Vladysla=
v's
> > > report on LZCN45WW. We have not tested whether a bit set in balanced
> > > starts to act after a later switch to custom, because our driver reje=
cts
> > > that write. Vladyslav's description suggests it does.
> > >=20
> > > I would lean to not enforcing. It needs no quirk table in either
> > > direction, and the hwmon code stays independent of lenovo-wmi-gamezon=
e.
> >=20
> > Fine. I have no objection as long as you three can reach an agreement.
>=20
> Agreed on not gating Full Speed writes on custom mode.
>=20
> To confirm the mode-switch behaviour on my Lenovo LOQ 16IRH8 (82XW,
> RTX 4060, BIOS LZCN45WW, AC power):
> - I switched from performance to balanced and wrote 0 to pwm1_enable.
>   The fans went from 4500/4500 to 3800/3800 RPM in 6 s. After switching
>   to custom without another write, they reached 5000/5100 RPM at 12 s.
> - I switched back to balanced. The fans read 5100/5100 RPM at 2 s and
>   3800/3900 RPM at 12 s. Switching back to custom brought them to
>   5000/5100 RPM at 12 s. pwm1_enable read 0 throughout, with no
>   further writes.

Fine. It seems that we don't necessarily need to enforce the gamezone
mode constraint on Fan Full Speed.

>=20
> For the capability list Rong suggested in the reply to Punnay:
>=20
> Capabilities:
> - LENOVO_FAN_TEST_DATA: absent (no pwm1 exposed)
> - LENOVO_FAN_METHOD: present
> - LENOVO_FAN_TABLE_DATA: present (15 rows: 5 modes x 3 sensor rows)
> - Fan Full Speed in LENOVO_CAPABILITY_DATA_00: present (GET/SET)
>=20
> LENOVO_FAN_TABLE_DATA (from the active table in SSDT4):
> - Mode IDs are 0x01 (quiet), 0x02 (balanced), 0x03 (performance),
>   0xFF (custom), and 0xE0 (extreme) directly (not 0x100/0xE1).
> - Each mode has three rows: (fan 1, sensor 4), (fan 2, sensor 5), and
>   (fan 1, sensor 1). Fan 1 and fan 2 share identical monotonic 10-point
>   RPM ladders in every mode:
>   - 0x01 (quiet):       0, 1400, 1700, 1900, 2200, 2500, 2900, 3500, 4500=
, 5300
>   - 0x02 (balanced):    0, 1400, 1900, 2200, 2500, 2900, 3500, 4500, 5000=
, 5300
>   - 0x03 (performance): 1700, 1900, 2200, 2500, 2700, 2900, 3100, 3500, 4=
500, 5300
>   - 0xFF (custom):      1400, 1700, 1900, 2500, 2700, 2900, 3100, 3500, 4=
500, 5300
>   - 0xE0 (extreme):     1700, 1900, 2200, 2500, 2700, 2900, 3500, 4500, 5=
000, 5300
> - Custom mode temperature thresholds in LENOVO_FAN_TABLE_DATA:
>   - sensor 4: 60, 70, 73, 77, 79, 82, 85, 92, 97, 100
>   - sensor 5: 48, 60, 66, 70, 74, 77, 81, 85, 89, 100
>   - sensor 1: 42, 63, 74, 76, 78, 80, 90, 95, 105, 120
>=20
> A few details from the LENOVO_FAN_METHOD implementation:
> - Fan_Get_Table (method 5) ignores both fan and sensor ID arguments. If
>   the 10th EC level is 0, it writes a balanced-derived default
>   (1, 2, 3, 4, 5, 6, 7, 7, 7, 7) to the EC first. It returns the same
>   10 levels in both FanTable and SensorTable.
> - Fan_Set_Table (method 6) accepts mode bytes 0x01, 0x02, 0x03, 0xFF,
>   and 0xE0 with no bounds check on the level values.=C2=A0
>=20

Could you test a custom fan curve in every mode and see if it works?

> Level 0 gives a
>   target of 0 RPM in every mode. Level 1 also gives 0 RPM in quiet and
>   balanced.

I assume this implies that the 10-point RPM ladder describes level 1-10.

> - In custom mode (0xFF), the upper temperature thresholds Fan_Set_Table
>   writes to the EC match LENOVO_FAN_TABLE_DATA for sensor 4, but differ
>   for sensor 5 (48, 55, 58, 60, 65, 77, 79, 82, 89, 100) and sensor 1
>   (42, 63, 70, 72, 74, 75, 76, 90, 105, 120).

Hmm, interesting.

Punnay, if you have more tokens to burn, could you kindly check your ACPI
dumps and determine every model's preference for sensors?

Thanks,
Rong

>=20
> Note: an AI assistant helped parse the ACPI tables and draft this reply;
> I checked the numbers against the dump and hardware logs.
>=20
> Thanks,
> Vladyslav
