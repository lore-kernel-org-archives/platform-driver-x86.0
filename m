Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796927196;
	b=DrFs5nWmMoiw8H+BRHtwX38R2wGa0TemR3hPmKQh4usc8f2NlDHVnA6oWhCruOqDub4I
	 B05gTJenVW1qlW6Vy6JHUyfRyEiMF1IjWAkri2jUSfm+nqrclDwWJXquIjflBeLM7qf2l
	 cFpNn3eVx5JutMNzZul7ikthPuAYjcQNvr4rqfl8+uG30HQA2jcDulCCnXdeISNbFV4Ps
	 en3942CA5wVRQxIq2h+D4YprVQ+cMLhtKDVPPF3wmD1cnf8sHVP6UYfBNaIX9/JoG0f2h
	 O0D9Qdo8urGo/Toa//HQdiJppDCvgDKUDsmJA2FkcbKpXu+5SmzeT4roiT0JLl/wapw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927196;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=NW8MRTVIVPz8JrPPNWxKX8JzryZWkXyLdV9etuL1itI=;
	b=bSST+8nGD7U9+370+wZ4IhswyS/RAhV3+7CEY9OhxZcp/ziOeqaVyj3Q8PVR+oBl2xDv
	 wHUBnJNuswLbkXasNkFXDKGmRTl+rOtZosFP1vO2A7xx58sOtKUQU8uKb7OfPTmRsZRTP
	 /UQD5xn2XnFg1XBM6Jim8RpqGuSTf2aWJGH4YoPr0xrkVWr/9CUUFEW5vSGPlQYQK4k05
	 RL78lvI3ktV8R3WePFURXkv5s58MvtZ45nwy7aAZtAEqE9eNIrqYOM5oVScEi1tMd/cnN
	 UdwCdELmE08knSlEb3W5PKw5A2ObwaFOhxQDMx96bvIaDVkM8RLknPJS0Cv0Ho/2xhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=SV7+PJdp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B169606A329
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 18:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B169606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=SV7+PJdp
ARC-Seal: i=1; a=rsa-sha256; t=1796927190; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=TM2vk+TbSnJIbh0zyu1GEkTflaURLV4K7/wT/qpiktlX8jHFjzYDuvmhns1X7RcMktLOkQeZUyW5ZnYU8viDPjo2JTj9xijwI2ShYoBLcsoNVktl5de8wOOLit8u60RAal438JvJZTn7sT0V+LdC7/9s7qKH811JJpeKb3zdrRE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796927190; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=NW8MRTVIVPz8JrPPNWxKX8JzryZWkXyLdV9etuL1itI=; 
	b=nhD0eQLmI9XSzrHdh3hmMVGmFOdBjovtoz4X3fwOXwLdoXxJclBTK5Ju6X2OrukpiVKDBzG0K7//zP3Zz5tf5dA26A/HAkzLb3lhFA3Bb/DrFzaUR7qn5B5bvwgfiN2XV45YQHpofpKUgowGkN+zcluPCTsIY3lyd5FRuT19HOI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=SV7+PJdpZuU5U/gRI14WQnf4UPLHrhrXSHg/I9i3g70XTzkwchPpcaP5Io0ha79y0S4cjg5qs9gzTqsmZDnmpyVtABfODwax2ba/uM9uDe+x28mPNL7garAUdVJ6Jaak42YyrazR5Q+joNxtkT9TNCRID0KnlO7MHwMo8m7bJVqVB9NnuRJYB1ncQ1flaOPxUzGIZmG8sX4thFrjzTeosX9wbFqcNwmpdasgdGciCpesvbnch99VL9tXWji0m7U6qpQZoMN/ZN6cnz6vOh52tTJ96pYC9iqboT8iez4eSUxW5Xs8Kht8HFugi8Yb60Iu6M+Ce80dkoIJOgObwrzP4w==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=NW8MRTVIVPz8JrPPNWxKX8JzryZWkXyLdV9etuL1itI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796927188570518.6349932302451;
	Thu, 10 Dec 2026 10:26:28 -0800 (PST)
Message-ID: <58fc1c5fd0f9163806ac1ddb5e2cffbedb8fb2a6.camel@rong.moe>
Subject: Re: lenovo-wmi-capdata: capdata00 dropped on IdeaPad Slim 5 14IMH9
 (_WDG over-reports instances)
From: Rong Zhang <i@rong.moe>
To: James Reilly <jreilly112@gmail.com>, platform-driver-x86@vger.kernel.org
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com
In-Reply-To: <CAHyRJFxQjGGDqEzS8yXUMMiyDvP4F1atWgEsgdouGBc6PaCJQA@mail.gmail.com>
References: 
	<CAHyRJFxQjGGDqEzS8yXUMMiyDvP4F1atWgEsgdouGBc6PaCJQA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 02:21:23 +0800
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

Hi James,

On Tue, 2026-12-08 at 22:11 -0500, James Reilly wrote:
> Hi,
>=20
> On an IdeaPad Slim 5 14IMH9 (83DA, BIOS N7CN35WW 12/16/2025, kernel
> 7.3.7) lenovo_wmi_capdata fails to register capdata00 at every boot:
>=20
> ACPI Error: Aborting method \_SB.WMI5.GCD0 due to previous error
> (AE_AML_PACKAGE_LIMIT) (20260408/psparse-543)
> ACPI Error: Aborting method \_SB.WMI5.WQB0 due to previous error
> (AE_AML_PACKAGE_LIMIT) (20260408/psparse-543)
> lenovo_wmi_capdata 362A3AFE-3D96-4665-8530-96DAD5BB300E-14: failed to
> register LENOVO_CAPABILITY_DATA_00: -19
>=20
> and, earlier in boot:
>=20
> wmi_bus wmi_bus-PNP0C14:05: [Firmware Bug]: WQB1 data block query control
> method not found
> wmi_bus wmi_bus-PNP0C14:05: [Firmware Bug]: WQB2 data block query control
> method not found
>=20
> The cause is in the firmware. \_SB.WMI5._WDG declares:
>=20
> 362A3AFE-3D96-4665-8530-96DAD5BB300E "B0" 36 instances
> 7A8F5407-CB67-4D6E-B547-39B3BE018154 "B1" 55 instances
> 91433B17-B7B7-4640-BB40-34C67349FBEC "B2" 36 instances
>=20
> but WMI5 defines only WQB0 (no WQB1/WQB2), and WQB0 is GCD0, which
> indexes a package that holds just three entries:
>=20
> Name (CD00, Package (0x03)
> {
> Package (0x03) { 0x00020000, 0x07, One },
> Package (0x03) { 0x001C0001, 0x05, One },
> Package (0x03) { 0x001C0002, 0x05, One }
> })
> Method (GCD0, 1, NotSerialized)
> {
> Local0 =3D DerefOf (CD00 [ToInteger (Arg0)])
> ...
> }
>=20
> So instances 0-2 of capdata00 are valid and the query for instance 3
> aborts with AE_AML_PACKAGE_LIMIT. Reading the current driver
> (drivers/platform/x86/lenovo/wmi-capdata.c in mainline),
> __lwmi_cd_cache() treats any error other than -ENODATA from
> wmidev_query_block() as fatal for the whole block and stubs the device,
> so the three valid entries are discarded along with the 33 bogus ones.
> On 7.3.7 this shows up as the -19 above.
>=20
> Would it be reasonable to keep what was read before the first failing
> instance, i.e. treat a query failure after at least one valid item like
> the end of the list (truncate the count) rather than stubbing the whole
> block? I'm happy to test a patch on this machine.

I don't think this is a good idea. The three entries look like forgotten
pieces. After all, such a mismatch of instance count usually came from
the process when the firmware team tried to stub something. If they
couldn't stub something properly, it's very likely that the leftover
things can't work properly, too. Moreover, no driver uses the three
entries.

I believe the current behavior in mainline is the best thing we can do
for such faulty devices.

Thanks,
Rong

>=20
> The DSDT is available if useful. Everything else Lenovo-specific works
> here: platform_profile offers low-power/balanced/performance, and
> ideapad_laptop, lenovo_wmi_other and the hotkey utilities driver bind.
> I couldn't search lore before sending (the archive refused my client),
> so apologies if this is already known.
>=20
> Thanks,
> James
