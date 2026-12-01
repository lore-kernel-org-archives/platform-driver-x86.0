Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118250;
	b=RayGP+5XR3TuV8l+2yX3E8+uhHPqvai+MeU+qtCkM44OqPx3kJSgC3WzrzxHdZotOcv/
	 LKQgqRCXFIacpoO8OtOUAmT4u6RlAphveRq5/AGC6l7rqo7gJK+fwfVMNyewsmzOJhF1v
	 UvcFXenLhJJXu8ar0pFo1/NKrV6KFrc+aViiY/R+RWIUxXe9nUWImf/++i7LJXLPkJau4
	 YIfFviOm3FSPKpP4HW+qOL9khrtrex+jpCeWWgRl3c5bL4velCKPR8lN93XKYXcBKHyAz
	 ckbfb/SPSbp4QnlULyRi+MvgTL0ZGDIqJij/Q5z80wBdI1uZvRVgXbsf+Erqwk9HViw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118250;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ge6IgmvfaZKBeXkUszBtxbg65nM09+aixjAq97gRySg=;
	b=Lv2d77OqocHNiz7cI/0jc0t7wKdjZxvcO5bWv6y1xyx7bTpeWelb25U4JL81wkdKmj/l
	 ue0H4Rudb6rEpChTeXpMwjhe2deMdaCfnLEp0bGYqwNS/UeNfZ/EYle2hcruPxG6W4JS8
	 Ew18YcOIzTTPu3rBVbprXUv0vzXRkfPbS0qot8Rn8/muuuGKPWBgxsp8GsR5cBKb8oHQj
	 NqaeJg8/aQWjl2FCprcKgcYph4Y34vgGu0rS3LgwVG95gDwnHwL6nPVjYIMP9t5gpKt/8
	 a3pyaDX7IzWIziEnvpDCAy/eHMcpsFy+g/DclpWOtA8QyZ+14JWEsc5wEBgYiqaxWiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ab3ViTvM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE540606A31A;
	Tue,  1 Dec 2026 09:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ab3ViTvM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04D3C1F00893;
	Tue,  1 Dec 2026 09:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796118250;
	bh=Ge6IgmvfaZKBeXkUszBtxbg65nM09+aixjAq97gRySg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ab3ViTvMljvJ2hn/dcTFUFgvo0iw1UtkTljAE1vkYWeoCphVcySa3bu+wmAjvUprn
	 wVZ2CrSZVL9fgZ7gjdCKib3OKmMlyueEGWgwLc6Q3fPFk7mLfPdJsOy3QW+3332xPl
	 wKzhvmu5iFPSFODBVazU58QMr4jMs5tUI9ui2zy9zFrjyGuNlhT5x45NXsqzsVuWdX
	 4gAj/P9Nt8DNEm82TivtgvIdiY7xxaPpQGps2L7ArCR9aq/Ww0eHQkVWpDLZEJGnmR
	 lC4Du2rtTB38kzNHePxox9ZUY5daZLacwBkPN62fB4eTQtSTEk87RlJ0+4VtAy2DOj
	 q+QX9R9nwk//g==
Message-ID: <039af3ba-5e7b-431b-93ab-099e0525c405@kernel.org>
Date: Tue, 1 Dec 2026 10:44:04 +0100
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
Subject: Re: [PATCH v2 00/10] platform: dell: Move out of x86 and support Dell
 XPS 16 Creator Edition
To: Mario Limonciello <mario.limonciello@amd.com>, Brian Mak
 <bmak@nvidia.com>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>
Cc: David Cemin <dcemin@nvidia.com>, Lucas De Marchi <ldemarchi@nvidia.com>,
 Kurt Borja <kuurtb@gmail.com>, Stuart Hayes <stuart.w.hayes@gmail.com>,
 Matthew Garrett <mjg59@srcf.ucam.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, Lyndon Sanche <lsanche@lyndeno.ca>,
 Armin Wolf <W_Armin@gmx.de>, Prasanth Ksr <prasanth.ksr@dell.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 "Dell.Client.Kernel@dell.com" <Dell.Client.Kernel@dell.com>,
 "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261123230905.13899-1-bmak@nvidia.com>
 <efd2b44c-9503-4b48-835c-75364069fa48@amd.com>
 <7a2e98b4-cee3-48eb-a885-d70f2eae2a41@nvidia.com>
 <1d9bca11-0f0a-42a0-bcd7-fc912c6e0444@amd.com>
 <692be2f7-634f-46cf-845f-40beea1fa07e@nvidia.com>
 <8f0b88fc-02ab-4af8-9087-0b6d1e590225@amd.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <8f0b88fc-02ab-4af8-9087-0b6d1e590225@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On 30-Nov-26 23:32, Mario Limonciello wrote:
> 
> 
> On 11/30/26 15:53, Brian Mak wrote:
>> On 11/30/26 13:49, Mario Limonciello wrote:
>>> On 11/30/26 15:46, Brian Mak wrote:
>>>> On 11/30/26 13:14, Mario Limonciello wrote:
>>>>> On 11/23/26 17:08, Brian Mak wrote:
>>>>>> The Dell XPS 16 Creator Edition (DX16263) is an ARM64 laptop based on
>>>>>> NVIDIA RTX Spark. Its firmware exposes the same ACPI-WMI and SMBIOS
>>>>>> interfaces as Dell's x86 laptops, so existing Dell platform drivers
>>>>>> apply to it as-is. Today, they live under drivers/platform/x86/ and are
>>>>>> gated on X86_PLATFORM_DEVICES, so they can't be enabled on ARM64.
>>>>>
>>>>> They work as is?  How is that possible?  Is something emulating the SMI
>>>>> and SMM mode?
>>>> There are two backends: SMM and WMI. The SMM backend is x86-only and not
>>>> used here. The firmware on the Dell XPS 16 Creator Edition handles the
>>>> WMI calls with FF-A messages. This makes the necessary drivers, like
>>>> dell-wmi, work mostly as-is (minor tweaks in subsequent patches).
>>>>
>>>> Thanks,
>>>> Brian
>>>
>>> OK, but the dcdbas and rbu code is being moved too.  That shouldn't stay
>>> in drivers/platform/x86?
>>
>> All of the x86-specific mechanisms should be gated behind CONFIG_X86 (or
>> similar). I moved everything together, so the Dell platform drivers stay
>> together. If there's a preference to maintain two separate directories
>> (one for arch-independent and one for x86-specific), I can do that too.
>> I'd like to hear other's thoughts on this too.
>>
>> Thanks,
>> Brian
> 
> Ah got it.  Thanks for clarification.
> 
> I don't feel strongly on the eventual location.  It should be up to Ilpo and Hans to decide.

No strong preference from me either, but I do believe keeping everything
together. Otherwise e.g. grep-s need to be done over 2 subdirs when
grepping in a specific dir.

Regards,

Hans



