Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619371;
	b=n1hKj+FFRJreAH8bl57YAxbBe25bssWM8zFmnmJdnbWFDG2NBmlq5obqwNCzZexFzBeW
	 vcrSfeQor+10D9HQvPonxGpHsa0VjC0JqwHxBJV5GURCqIA6KKT1x0guRC9jhst6lp6U7
	 x8mNdfqvK9fqG0cdJfk7ss52k1CRmMvoZcxWuVB/eOEUA3SMM/tBSIInl2T03Om9Pes7+
	 sRnQLJK/edZH2E8FKE0bRoKK05xJsGoWRoaMbjTqabzUV50hWoYvi17icJEcaFg6a+iUq
	 ZZR/+EN6suBVIfpIdsdQJWgQ7s2TZejgNDPEkoZSLrgI4S7PsytmGP7cJDIuEQ7gMQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619371;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=LG++z+KlCnrG1Pb3F4VSaRmU8j9uSKVLAlcAelSPEN0=;
	b=vMxefrnP7PzVjO0rRbNw+Aq4eapHFjgSfLvqWExGjvHsTPY43GfGDUK7D6CZzhoVa/5l
	 fGCbehCTC7aScGsD9x++uGM8AYy8bKSq67xGcgfNhtLtiNcjHFOClZU1c1NinNVBGjFV8
	 RETQNYznqZIlsvC0q/5zZIAiSIp9Qu3SUD7xBbydAoPGnjzF2Xdko5AVTwOyz9Cb3lw2S
	 YAUZ4n+yDwY8LELpOSi7J2z4JWXlCR3yHWvWc2dvjdsCnO40rzx1n8LwbCgQtzi37/qH0
	 QUbN3I3TtvZWwlpNOfW42hOYlAyY3v4tEvoS1I+aZ1NZv+zcd/t07CcnEmeSeE7mxkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="dki/cVFc";
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5078606A333
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 18:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5078606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=dki/cVFc
DKIM2-Signature:  i=1; m=1; t=1797619368;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:rbxuQ+F/N/8diFcA5jhxX0Aqj6QJ
   WP2L6Rx23IFuX5Vi5iTUK7bXgPZIVq19F3Y4v4HGLlSan02ADnAVMBCYZUYEGYj2OfbOUj3myxi
   mg7EgcSqU2Ox4Qi3zqUTFuh4wq/JiYSL9fCaPUiNnSxqImKVdL3VoV6kSz68PBSDGMOXdArOQkS
   XaAQdM7qzIwQselQyM62wYhtr3tYycx2nQzKKd5aX/DgJdKoH3/BMxsxQW7nmis95KF7WnTBZcL
   iQaQdfiHt/aLL/jhP6tBCLMVFqe40UANdUALZ8eVYv4Uuf2KbMzm84G1DWlEKWrxlxq6nrrDB6T
   byaBjaxjufU0iw==;
Message-Instance:  m=1;
 h=sha256:
   yUFRSWVR5Xy7risvtwaVHU4VxpLAbTtveC0zHuTgL1U=:
   vpHoiXG31UkCo6el2XqxRxd1O+JZlq7xhiBUQ0Ou5MA=,
  sha512:
   lSGqniSVVVukTt8LWU53MHe7oEQJV5hWDj4wIHXnkfGdSqLnJCkTZEsO+6zLmcg/x81D7Dh2HltEX1oOPhTvRg==:
   KRzN2zCOWawM/t0HZlrxiyIicG8OJCS4ao4sSa8Fq5vhPtZzsvRJcFkGyFLAuOHBN8f6i4op80McRfK9F3fb/g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797619346; x=1798224146; i=w_armin@gmx.de;
	bh=LG++z+KlCnrG1Pb3F4VSaRmU8j9uSKVLAlcAelSPEN0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=dki/cVFcLV6OCD/BYUvX2VNDPilFTE3RAoFmCdoTFyUiMGH71gyeHHa+HJG3apla
	 2Orep1sEOAFMKiDpNFI7zpVS7UDm9fDtl2SEC05usBKSandQ6lm6op9yIJv/jop1t
	 8vnwfQptNTJ/WBnzA2HbeQAHD3vDx/ryWIKXkxJBKHKpxQ0NZVHxifhHajz3qt55E
	 OFNYOUpYV4qtjKblHbF2tdkqlNGqfoTtf1nyTdCMAYMzqpWuPc5/FKpvFMn4uRGhQ
	 mE4n0sh0M1VElQHZRuvXrxGSsX5HgPTRRxDAIjbrVyan3cBCXra8aN+dxR6HuY9HJ
	 b6EVcPE4fpkIa+ettg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MQMyf-1y0GWZ0PKL-00WSsC; Fri, 18
 Dec 2026 19:42:26 +0100
Message-ID: <56d83a37-bf1e-477d-a8a4-f88d517a6314@gmx.de>
Date: Fri, 18 Dec 2026 19:42:19 +0100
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
Subject: Re: [PATCH v3 9/9] platform: dell: laptop: Don't load if SMBIOS
 replies are too short
To: Brian Mak <bmak@nvidia.com>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 David Cemin <dcemin@nvidia.com>, Lucas De Marchi <ldemarchi@nvidia.com>,
 Kurt Borja <kuurtb@gmail.com>, Stuart Hayes <stuart.w.hayes@gmail.com>,
 Matthew Garrett <mjg59@srcf.ucam.org>, Lyndon Sanche <lsanche@lyndeno.ca>,
 Prasanth Ksr <prasanth.ksr@dell.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 "Dell.Client.Kernel@dell.com" <Dell.Client.Kernel@dell.com>,
 "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261207221954.74225-1-bmak@nvidia.com>
 <20261207221954.74225-10-bmak@nvidia.com>
 <20261214215326.kz7bfj6fkrwmigrx@pali>
 <bf54a232-4704-4a5c-990a-03891d9466d5@nvidia.com>
 <20261216130458.apugwgjzekzsgehi@pali>
 <b8b79e8f-81cf-4a54-99b9-ccbe37f52876@gmx.de>
 <77097694-6701-4dfd-bb2f-185e99b353a8@nvidia.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <77097694-6701-4dfd-bb2f-185e99b353a8@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:VwpXXN0wfq6LDmOAEa5dlUGIZmdSDGulu6rvcmJDG25g0aWto52
 n9nC2zVgypYh7TFvGyOtduIwpNTeoXJIdxvRpYly2kDICPZCtKib+QpKgcNmxxQslJlWEHt
 hy7j8LUFYkB6qNck4oJHzEBLByBc7m0SQaxLdzV2ZPj22+tnwv+ySEMwcxLyvc0X5slATf5
 Cb2g7S8BIH6MBKHEfG3Qg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:WJgU3vY6Bm0=;sTUb9MtBQDg2gGvyrux2ywuPUn1
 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
 10Yb/5

Am 18.12.26 um 01:10 schrieb Brian Mak:

> On 12/17/26 13:51, Armin Wolf wrote:
>> Am 16.12.26 um 14:04 schrieb Pali Roh=C3=A1r:
>>> On Tuesday 15 December 2026 01:02:06 Brian Mak wrote:
>>>> On 12/14/26 13:53, Pali Roh=C3=A1r wrote:
>>>>> On Monday 07 December 2026 14:19:49 Brian Mak wrote:
>>>>>> Since commit 6f918e3d95c9 ("platform/x86: dell-smbios-wmi: Use new
>>>>>> buffer-based WMI API"), the WMI core rejects SMBIOS call replies th=
at
>>>>>> are shorter than the request buffer, and the call fails with -ENODA=
TA.
>>>>>> On the Dell XPS 16 Creator Edition, the firmware returns short
>>>>>> buffers,
>>>>>> so every SMBIOS call fails.
>>>>>>
>>>>>> dell-laptop still registers the mute and mic-mute LEDs and the batt=
ery
>>>>>> charge control attributes, because they only depend on their tokens
>>>>>> being present in the DMI table. Every access to them then fails.
>>>>>>
>>>>>> Before registering anything, send the keyboard backlight informatio=
n
>>>>>> request that kbd_init() already sends, and refuse to load if it fai=
ls
>>>>>> with -ENODATA. Skip this on machines with quirks, as SMBIOS calls a=
re
>>>>>> presumed to be working on those machines.
>>>>>>
>>>>>> Signed-off-by: Brian Mak <bmak@nvidia.com>
>>>>>> ---
>>>>>>  =C2=A0=C2=A0 drivers/platform/dell/dell-laptop.c | 18 ++++++++++++=
++++++
>>>>>>  =C2=A0=C2=A0 1 file changed, 18 insertions(+)
>>>>>>
>>>>>> diff --git a/drivers/platform/dell/dell-laptop.c b/drivers/
>>>>>> platform/dell/dell-laptop.c
>>>>>> index 514449fa6e05..e1089284c2a5 100644
>>>>>> --- a/drivers/platform/dell/dell-laptop.c
>>>>>> +++ b/drivers/platform/dell/dell-laptop.c
>>>>>> @@ -2480,6 +2480,24 @@ static int __init dell_init(void)
>>>>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* find if this machine suppo=
rt other functions */
>>>>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dmi_check_system(dell_quirks)=
;
>>>>>> +=C2=A0=C2=A0=C2=A0 /* Send a dummy kbd LED info request to make su=
re SMBIOS calls
>>>>>> work. On some
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * ARM64 platforms, this may fail, leading=
 to broken devices
>>>>>> being
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * registered. If it fails with -ENODATA, =
SMBIOS calls are not
>>>>>> working, as
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * the return buffer has failed validation=
.
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0 *
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * If the machine has quirks set, we don't=
 need to send the
>>>>>> request, as the
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * device is presumably known to have SMBI=
OS calls working.
>>>>>> This is also to
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * protect against running the dummy SMBIO=
S call on machines
>>>>>> that have the
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * kbd_led_not_present quirk set.
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0 */
>>>>>> +=C2=A0=C2=A0=C2=A0 if (!quirks) {
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dell_fill_request(&buff=
er, 0, 0, 0, 0);
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D dell_send_reque=
st(&buffer,
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 CLASS_KBD_BACKLIGHT, SELE=
CT_KBD_BACKLIGHT);
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (ret =3D=3D -ENODATA=
)
>>>>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 return -ENODEV;
>>>>>> +=C2=A0=C2=A0=C2=A0 }
>>>>>> +
>>>>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D platform_driver_regis=
ter(&platform_driver);
>>>>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (ret)
>>>>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto =
fail_platform_driver;
>>>>>> --=20
>>>>>> 2.53.0
>>>>>>
>>>>> IMHO, this does not look correct. If the CLASS_KBD_BACKLIGHT does no=
t
>>>>> work then only the kbd_led interface should be skipped, not the whol=
e
>>>>> platform driver.
>>>> The assumption here is that if the FW gives back a shorter reply than
>>>> the request size for this SMBIOS call, then all SMBIOS calls will be
>>>> broken. -ENODATA is only given when the FW gives back a shorter reply
>>>> than the request size for this call, not necessarily when the kbd led
>>>> interface is not supported.
>>>>
>>>> Did you have a different way in mind to check for broken SMBIOS calls=
?
>>>>
>>>> Thanks,
>>>> Brian
>>> I see what you mean. The point here is that this platform driver is no=
t
>>> strictly bound to the SMBIOS but provides also features which use
>>> different APIs like PS/2. So it is quite misleading if the kbd led API
>>> test is used for checking if the whole platform driver should be
>>> registered or not. Right now I do not have an idea, will try to think
>>> about it a bit more...
>>>
>>> If somebody else has some idea here, please let us know.
>>>
>> Maybe we could use the dell_quirks mechanism to abort probing if a give=
n
>> model is known to be generally broken.
>>
>> We can then remove the associated quirk entries once Dell as fixed thei=
r
>> ACPI implementation _or_ when we finally find out what kind of interfac=
e
>> Dell uses on those devices to issue SMBIOS calls.
>>
>> Thanks,
>> Armin Wolf
> If I understand this correctly, you're asking to go back to the way it
> was in v1/v2? Would you suggest an -ENODEV return or a different error
> like suggested for dell-pc?

Yes i think -ENODEV would be suitable in this case, as we want to explicit=
ly
signal that a given device is not supported.

Thanks,
Armin Wolf

> Pali, since you had originally requested to do away with the blacklist,
> is this good with you?
>
> Thanks,
> Brian
