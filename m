Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231753;
	b=NYpB+2nyRVlzvCxGcvN24Eyg4161fFfdfKVVMm4WvINfduKj2WgTlUPf6tPP5nkcaZ2T
	 QwJjbLKGOVTbL0za4xBLH+43GYtzog7h0MAyrWjUEv3AhEMMDyoa1gY1/zDiY1NeETFUH
	 Bwd04CfLVjXxf8/dr7wIypLwG6sPWsa2fK/UgE6eDnLUo2OgwJhcvkSubh4PmJP7wfPoG
	 MfmhnUl/IzwXvqhIIh4zibhYtWqcNkpuseOZH9tyW02DI81JiP1WhdnspVDBEbio0/77c
	 CX6PAzYru8LsDxAFmxcwCbMO9/7o3x4DiOu6zk/nP+om3ylJXj9u5h1/urQ2h5nPtVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231753;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=7pSRq5S9VXJAwvCPtAodZxFHMvwEWKFqF42dEJ8e22M=;
	b=fUKyqiQUMu+7uVulDWi1Vj7y0MARs2sdO07fvV2VctMMoCKrpJnZiZwlCFAdhb6sdflY
	 KXb6QfbYmVH1MPp+xrvvl1k5t9c45KmCBhseCxPHDILjH2PIjDcp/KeWKheJX7THeC1v5
	 miUUaMeZ968Td4c+jZuEKOmM4Y/gkS3gdYyBaYwK0WhGdMVMziZwIJglRUUdnmtAUHQ5r
	 Y/H47WB/Fen9Nl4LcWMXQdR+YVpXKHGLJBEDFMklSNner45DUhDoQTi34Z++xvdRGUJEp
	 mq/F0PWN3k70E/ZgfYmpb1zqtQuH1ZZXjVU2n+hJXb1snlxppvUOeT/6a2Aqu/SrVOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=TPeOK6xG;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14150606A323
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 17:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14150606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=TPeOK6xG
DKIM2-Signature:  i=1; m=1; t=1796231750;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:eqgEV7zApdFhio8xh4mVVzO5GZNH
   OIgGMlZAiZJvOdziNPvRf9dLnsNZc+RLq/gGW92/f1mmvs+5b0ITFTTsUKuRwmT1GkNR/aQgv52
   gPlwCype/gQ2By33mQ37HJ+5lyNR+L1WccQrY8iqhrI8uKDOwgW2P7GfUv+yyM6U9OYHq1SPhN1
   MBL1ps/b+OsfXRosoWGWFN3z24yew8zxCvginGGQggRmb4pq2L9p2HR37AKmT4EG0j23bD9NkhU
   OxfHMmNFfaIcS93pE48LzurmvUzFJlyqn0KMmh5a8pxEY3HsimdmOtQzgo9iuQRExoVLpuB6QqU
   4QGzgibsMkX/Uw==;
Message-Instance:  m=1;
 h=sha256:
   tH2iPcxyCmyV/x1Cwu9Fq5uRK/xk9pRH5Vt+rP8onvI=:
   egxUnRzFT6Uq3rs4eeK1IpEfdOPJP+bC/kJQgAapir8=,
  sha512:
   O6k1xFSJ73Dx/2odYKt113wSDbrsRe/df3OQF09+mmOAP+roln6m0Pan71ou2Ex0s0A7T2hP+eMTB5mzBsbFdA==:
   Bqbf6LDYOYU0zpqjQ3pNxbyfepv+KrMusA6WI8inLhQ9hRkFaFUMZlchhKfWjqIpiGEfxZDbeJoyUXsbQbXGAg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796231703; x=1796836503; i=w_armin@gmx.de;
	bh=7pSRq5S9VXJAwvCPtAodZxFHMvwEWKFqF42dEJ8e22M=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=TPeOK6xGo/Uls7x7+XqDN9cGVpw0r5aEZYnmyrWbwD6Ijmuds/Ab4OtdRpgtfiPb
	 vYVW+xS4S8KzWsWu8/wOmH1OzD6n6z4q4s8VrAUrxg9tDh3Cru23/8RyV7AsLO2Tf
	 Wmlz1a4J1mj9OysKmqjFWLyFIlKFCM4wK6detbiqMN6b+Vd15/euZbSuzkXJbb5XI
	 uSce32ONj/9ZYluHawYghl70Yg3YWkNE2/rTFsES10F1wpzgH3hCyMcoqNteVBPOr
	 Oog5uM/sNw/sSMTu8L5nwGScVTd8o/QraYuTKb15Foa5IKZAdbKTYWXGkNAOxEUea
	 Mp0X3QFQukkjSDCIOg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MOA3F-1xoOzf43QX-00KBwy; Wed, 02
 Dec 2026 18:15:03 +0100
Message-ID: <ff7761ad-6455-4489-9037-acd5aa329935@gmx.de>
Date: Wed, 2 Dec 2026 18:14:58 +0100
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
Subject: Re: [PATCH 6/8] platform: dell: smbios: Add quirk for non-functional
 calling interface
To: Brian Mak <bmak@nvidia.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Kurt Borja <kuurtb@gmail.com>, Stuart Hayes <stuart.w.hayes@gmail.com>,
 Matthew Garrett <mjg59@srcf.ucam.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, Lyndon Sanche <lsanche@lyndeno.ca>,
 Prasanth Ksr <prasanth.ksr@dell.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 "Dell.Client.Kernel@dell.com" <Dell.Client.Kernel@dell.com>,
 "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261121000556.173028-1-bmak@nvidia.com>
 <20261121000556.173028-7-bmak@nvidia.com>
 <f3dc7e25-9c22-4b1d-9555-e83db82d05a1@gmx.de>
 <792a7fdd-b2a0-4a2d-88b3-7aecf1af3d7c@nvidia.com>
 <12ff3c7e-0425-42ea-9994-69f9d56a4591@gmx.de>
 <a851c757-3110-4ecc-b920-a98736b190b5@gmx.de>
 <f95b8efb-1719-4b39-9c23-5313903d1d4e@nvidia.com>
 <a6458b0a-125b-4df7-b41e-a4975fe8905c@gmx.de>
 <01c1d888-327e-4b6d-99d3-d8d9d3a5cc18@nvidia.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <01c1d888-327e-4b6d-99d3-d8d9d3a5cc18@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:KMq+56VdHCOCDjkCQT3rZtANPrf5gZH+mJCTP2ljVGkacvkgZxH
 6qPRNnnKUNw8lRyJHxjsOBRVGnrE1uJeQ07lrtQhgBk9c5V9n3kublTx4+ykHRLObvgGszQ
 cDqv0uVVnEsbTaPPQhw6FTHeUpiBfaUVL4inveCjhZ+JYdoGaWZQnVWzb+qzxSyBR84mKzp
 2C+TjPGO8SBpBsfZxt4iw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:G2q07s+lq6U=;upyBUK9FZbBIolNydNbBg9/IVT2
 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
 g0tVVxyfA==

Am 01.12.26 um 03:13 schrieb Brian Mak:
> On 11/24/26 12:59, Armin Wolf wrote:
>> i took a closer look at the ASL code inside the WMBA ACPI control metho=
d
>> (responsible for handling
>> SMBIOS calls), and i noticed that the ACPI method will return the outpu=
t
>> buffer unmodified if the
>> FFA call fails.
>>
>> Currently dell_fill_request() will initialize all output data with zero
>> before performing a SMBIOS
>> call, so a failed call will look like a successful one because output[0=
]
>> will still read zero
>> (aka "success"). Maybe a solution would be to initialize the output dat=
a
>> with 0xFFFFFFFF so
>> dell_smbios_error() will detect it as an error.
>=20
> In light of your findings below, this wouldn't make a difference.
>=20
>> I also noticed that the WMI method will return not enough data, so i
>> think all WMI SMBIOS calls
>> will fail starting with kernel 7.2 because then the WMI core will emplo=
y
>> stricter size checks
>> for the output data. Can you check if this is indeed the case?
>>
>> Thanks,
>> Armin Wolf
> I removed the dell-laptop and dell-pc quirks and tried it on a 7.3
> kernel. I saw that dell-pc fails to probe with -ENODATA, due to the
> stricter checks you pointed out. However, with dell-laptop, the driver
> still loads, but reading/writing things, like the mute and mic-mute
> LEDs, returns -ENODATA.
>=20
> Given this information, which option do you think would be best?
>=20
> 1) Keep the dell-laptop and dell-pc quirk as-is, so that the drivers
> both gracefully return -ENODEV and do not log failures.
>=20
> 2) Drop the quirk, and:
>     a) modify dell-pc to check for the -ENODATA condition after whicheve=
r
>        call it fails on and turn that to -ENODEV,
>     b) modify dell-laptop to send some dummy request on probe, such as a
>        keyboard backlight info request, and return -ENODEV if we get
>        -ENODATA.
>=20
> Or, would you suggest a different approach?
>=20
> Thanks,
> Brian

I am not sure why the ACPI bytecode gets away with returning a=20
undersized buffer, but i fear that there exists (another...) bug inside=20
the Window WMI service where the length of the data buffer gets ignored=20
during parsing.

Can you check if manually executing the WMI method under Windows using=20
powershell and check if the call succeeds? If it does then the correct
solution would be to relax the size check inside the driver a bit.

Thanks,
Armin Wolf
