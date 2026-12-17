Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544321;
	b=ZmRclkuYgYt6v+dMsv66QfvlWACNKg+PthT5I/ovzIQBwhdUDwC6OR+JwNfz5y+EPXqC
	 n6JCIp7AKHexD+DVtApehxTGaS5/IA9jVUHiaJ6Wz6liSGIxQUCxoKR9g823qLfAnproq
	 M6ybtqI6lLqr4Ca5n05fd6j2CWpIf3jOQyr0WibpbNhx/k3noJSRC3mhkJk2MPOmvvaQm
	 2WuM6DL0eZSBqwmNz0O7TVBt+n5Ld/bW01Oy/umZej9cXSGjjQoqklfHPStPFD+FtId2N
	 6cw+DNmi31megvKC++w/kGWNIAN2xodqavysGXLb8alU2LPcR5C+UayZUPGNi73hpvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544321;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=1gxyEyusYzOKNKr8nSDWHcoOAH1thneYx9Azbwf6qVE=;
	b=KIngZo+EWsZyiDHv/HpQ99XHEGs+xqczzq6xIZGzB5Gc1/ZObXWSffoAhkYpcSferXn1
	 gUMm/NLSWpaGQEdaexVgfm8OoAFPW2WRV6vrHYmwYSHyzrAbnTg+ebI6zrZQDLwAAUyro
	 jQnFELUQaGXmSK3wnljJL1huGKcLTBqq2cOqdJH3Igs3SCowlbVk+U0oGRlSMt7id/hnN
	 IzoXq1wERwEu5TFKvhNM2WHmD1y3l/28fkFv/6UzQKXebKt3VC4HJ+nN07dvl0e7JbgHk
	 X0urDaIeUbXLZO03wutcA7K4nBJs+ywQXsZnMAuBEciDlTiqvbmsuNlMrbj0x95dixg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=KKS9eUB9;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDBA606A32E
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 21:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CDBA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=KKS9eUB9
DKIM2-Signature:  i=1; m=1; t=1797544318;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:tn3WxaHC7b5oRmEncezmQPXIsTV2
   +XpyiaLMywJhaVzP/kr9t2eK2kfawQRzXsJjE17WtlHHz1z5tuhPkANp7lOkQ+DMkQpp93wZ3v7
   MSw+lQf7YSE7eQq+qBEqteOzOtGjufMyIDEbY+ZzsD5pI1ZV48G8dI9NsbSwdiyq/E3mlh/1nAN
   Uzj8QXcb+30qTtKdMVuXdDgtSC+wGE83Sab6TEKWDZAvizoHcOxXioW/r4qyA8Ce89Kr0iub/wu
   UHU+GTzlc4l0wB18UH6uMmnGbIFOr5iiRkkhDz4+uVzRtumEnBv0+b06PtYGkyLEyJT376Qi5r5
   O7VIoyEAHGVX5w==;
Message-Instance:  m=1;
 h=sha256:
   7WI91M6vBoy1xaNXgSBDFQUDNJKJuTRwZQ5R49XWZrc=:
   i2kQuGrtkmB2grtjcoafNApzs/FNUCvhfSluboo0aWo=,
  sha512:
   b1Y9I8vsZS+EnCIlPDzGL6yZpuMe/v6JrNBuPG6aAn/PBHA/74l4vl3L1AXl/4UAo6TaEsMb1Yy0gzpJNzqmYg==:
   OLjTkkjmpPEoyzEUErAdN8nG9q9uOxZc0MSUdOE6AkUYRhkvSslbvB0fA+QbSFiJ9sS2rOkB2z36TVT87URtow==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797544283; x=1798149083; i=w_armin@gmx.de;
	bh=1gxyEyusYzOKNKr8nSDWHcoOAH1thneYx9Azbwf6qVE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=KKS9eUB9j8sjf040YDnlmWv+4tnzJYFib2zMRDC7Q7omeeZc9JGalMHTidqOaHMR
	 Khte7uDcCx223Vd01xKiVqYmqpmT1Q9YPYd57y7Qm765yABGcvl1Ll06si/IVJ+wu
	 3/+WyTh5Nb3SJO0de5lyk/M1bearul+Sp+Ikp04XZLZj7yR4J8TlF/xdiJjg066Bp
	 bNiB2sgDRnWu+wqjFV1ebxbXpzpuo6Ou9S6ksZ4pQvDJ6Svzx1eap32cQBnKA8Z23
	 EhjXXXw48sJAgl2Wg3NIdSwIXOlY4UE5X4185T+UyM2ITbEbiQi2bsm+Yfgr1PAj/
	 y1hhrVkCrKfWGSIQ6Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N9Mtg-1yPhPS3Mua-016GxN; Thu, 17
 Dec 2026 22:51:22 +0100
Message-ID: <b8b79e8f-81cf-4a54-99b9-ccbe37f52876@gmx.de>
Date: Thu, 17 Dec 2026 22:51:19 +0100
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
To: =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Brian Mak <bmak@nvidia.com>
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
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261216130458.apugwgjzekzsgehi@pali>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:m0L+euO9eaWP5v40U+DEGxwRQpQiaQT4P/NXVgIucW56hDq9vfe
 HWSdeIlNll50U+K7mEkKIAOQ6JjD4xSBZzBchJ9Q5VoJE/02gjbD4efKT+51KBXJR9GIB7M
 hv28/sLEMubwNB2axQBPoywD0KtKW0LeNIshY+ZoNyg53rnw0ckRjpNFSOA8v6XY6y/MLZY
 8a4v0rp9HUWb2J5raQrsw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:PVl95/96lJI=;8U0MUMkJOvFzbztSRjjmhwU8cAW
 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

Am 16.12.26 um 14:04 schrieb Pali Roh=C3=A1r:
> On Tuesday 15 December 2026 01:02:06 Brian Mak wrote:
>> On 12/14/26 13:53, Pali Roh=C3=A1r wrote:
>>> On Monday 07 December 2026 14:19:49 Brian Mak wrote:
>>>> Since commit 6f918e3d95c9 ("platform/x86: dell-smbios-wmi: Use new
>>>> buffer-based WMI API"), the WMI core rejects SMBIOS call replies that
>>>> are shorter than the request buffer, and the call fails with -ENODATA=
.
>>>> On the Dell XPS 16 Creator Edition, the firmware returns short buffer=
s,
>>>> so every SMBIOS call fails.
>>>>
>>>> dell-laptop still registers the mute and mic-mute LEDs and the batter=
y
>>>> charge control attributes, because they only depend on their tokens
>>>> being present in the DMI table. Every access to them then fails.
>>>>
>>>> Before registering anything, send the keyboard backlight information
>>>> request that kbd_init() already sends, and refuse to load if it fails
>>>> with -ENODATA. Skip this on machines with quirks, as SMBIOS calls are
>>>> presumed to be working on those machines.
>>>>
>>>> Signed-off-by: Brian Mak <bmak@nvidia.com>
>>>> ---
>>>>    drivers/platform/dell/dell-laptop.c | 18 ++++++++++++++++++
>>>>    1 file changed, 18 insertions(+)
>>>>
>>>> diff --git a/drivers/platform/dell/dell-laptop.c b/drivers/platform/d=
ell/dell-laptop.c
>>>> index 514449fa6e05..e1089284c2a5 100644
>>>> --- a/drivers/platform/dell/dell-laptop.c
>>>> +++ b/drivers/platform/dell/dell-laptop.c
>>>> @@ -2480,6 +2480,24 @@ static int __init dell_init(void)
>>>>    	/* find if this machine support other functions */
>>>>    	dmi_check_system(dell_quirks);
>>>>   =20
>>>> +	/* Send a dummy kbd LED info request to make sure SMBIOS calls work=
. On some
>>>> +	 * ARM64 platforms, this may fail, leading to broken devices being
>>>> +	 * registered. If it fails with -ENODATA, SMBIOS calls are not work=
ing, as
>>>> +	 * the return buffer has failed validation.
>>>> +	 *
>>>> +	 * If the machine has quirks set, we don't need to send the request=
, as the
>>>> +	 * device is presumably known to have SMBIOS calls working. This is=
 also to
>>>> +	 * protect against running the dummy SMBIOS call on machines that h=
ave the
>>>> +	 * kbd_led_not_present quirk set.
>>>> +	 */
>>>> +	if (!quirks) {
>>>> +		dell_fill_request(&buffer, 0, 0, 0, 0);
>>>> +		ret =3D dell_send_request(&buffer,
>>>> +					CLASS_KBD_BACKLIGHT, SELECT_KBD_BACKLIGHT);
>>>> +		if (ret =3D=3D -ENODATA)
>>>> +			return -ENODEV;
>>>> +	}
>>>> +
>>>>    	ret =3D platform_driver_register(&platform_driver);
>>>>    	if (ret)
>>>>    		goto fail_platform_driver;
>>>> --=20
>>>> 2.53.0
>>>>
>>>
>>> IMHO, this does not look correct. If the CLASS_KBD_BACKLIGHT does not
>>> work then only the kbd_led interface should be skipped, not the whole
>>> platform driver.
>>
>> The assumption here is that if the FW gives back a shorter reply than
>> the request size for this SMBIOS call, then all SMBIOS calls will be
>> broken. -ENODATA is only given when the FW gives back a shorter reply
>> than the request size for this call, not necessarily when the kbd led
>> interface is not supported.
>>
>> Did you have a different way in mind to check for broken SMBIOS calls?
>>
>> Thanks,
>> Brian
>=20
> I see what you mean. The point here is that this platform driver is not
> strictly bound to the SMBIOS but provides also features which use
> different APIs like PS/2. So it is quite misleading if the kbd led API
> test is used for checking if the whole platform driver should be
> registered or not. Right now I do not have an idea, will try to think
> about it a bit more...
>=20
> If somebody else has some idea here, please let us know.
>=20

Maybe we could use the dell_quirks mechanism to abort probing if a given=
=20
model is known to be generally broken.

We can then remove the associated quirk entries once Dell as fixed their=
=20
ACPI implementation _or_ when we finally find out what kind of interface=
=20
Dell uses on those devices to issue SMBIOS calls.

Thanks,
Armin Wolf
