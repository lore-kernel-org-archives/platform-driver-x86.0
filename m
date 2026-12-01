Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118305;
	b=ismbCabFcAkx6qYB1NKbNJSVz9WDg64uiDBbLW+Rw9T3bltJHJ41oQ4KMXYSOxADnTkJ
	 xi2fdS8sG7MFbJQD57+ku7BhaGpb4XYD2M4jaGg7cuqp3WOJVDbkWn4OwarsXx/VTarGU
	 B42fsHlOgrQZ5U+AVj8WgVJGNP/d0bHSOzrj3ch4w9QU2RpT2RnKI7Re6UvYh4GOO9EkI
	 C3OSBgPn5BlDLS1fjvVNNKfHk4RLDxmgYvRGUWQ+sRYNF7ymoSsNN2oma9yW6Q61Ungk3
	 iCEHLamg5ci90jAo9CiAKS07eg1t+Wp8hiOeOTNxpDtyWF+TG84kf09T7OePsHa0QTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118305;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wru6asRx9vTgAu50Q9cTfmVKbO1YjNWw5wGAP8lq3rY=;
	b=s4TYrX9NDc61djUMGOy9HCArhFKtEV1/s76kbv1bnMMZuVQxz4gx1sG8qhOLfeo8juxj
	 7FYMQTEtJm3p2NuPDziJSHZWmh3/59k9MUQId0fZT0ZOeAuzySjhIWHOwlDdrnRcfWH1U
	 JbveyFK/CRfTGrbo4B7Z86Q30+onExxXHAcSRMStcWeCWr/V4zvh6QTiUzVCTWexx31I2
	 qm6F2fFVV3fS2lAZaja4v8c0V0nU/IAwOkzRbn4rt5uoIvtX0iNMXJpcE/84TlKvu2Gv2
	 W2MJcGV85HIUHbU42/wu9KE6UGzyKu9Qd2MyGGA5N+TH7pjNzRNrtmGD+o/stLxSRYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EoBVmjKA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5842C606A332;
	Tue,  1 Dec 2026 09:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EoBVmjKA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0BD11F00927;
	Tue,  1 Dec 2026 09:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796118305;
	bh=wru6asRx9vTgAu50Q9cTfmVKbO1YjNWw5wGAP8lq3rY=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=EoBVmjKAWbW5zVvIP7/m/af8ddrByQCNIwxovahbo6tTg7j28x+QIR3ZIIa4/VxNJ
	 1ZL/sXkU5lusk0CCxW7HGBVuzJErcRCCk826qly5zPyxB1JAjlo9p2bYmwUIya5Jyc
	 YF669pwJj4MZPtq+bCxsNMNCuzGhqCsP0Cbs9JlZL7yBFdrjMhcW1sqK4+dUCCTUKg
	 /Tvsd1Y8ig2ms59Yet/L15wJshPtfpYuiCYItSiT7uspxWuwWM8ukRmKTwwjpcXQzs
	 libp0oamPBVzxCfm/Sesm/c2YNE4rfRQVIllHNls39Cv6rInNPV5caHfR1X2dp4QjJ
	 Z87ry0Ss/F/MQ==
Message-ID: <ec1040cb-fb0b-4a3d-9384-0980dca67336@kernel.org>
Date: Tue, 1 Dec 2026 10:45:00 +0100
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
From: Hans de Goede <hansg@kernel.org>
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
 <039af3ba-5e7b-431b-93ab-099e0525c405@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <039af3ba-5e7b-431b-93ab-099e0525c405@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On 1-Dec-26 10:44, Hans de Goede wrote:
> Hi,
> 
> On 30-Nov-26 23:32, Mario Limonciello wrote:
>>
>>
>> On 11/30/26 15:53, Brian Mak wrote:
>>> On 11/30/26 13:49, Mario Limonciello wrote:
>>>> On 11/30/26 15:46, Brian Mak wrote:
>>>>> On 11/30/26 13:14, Mario Limonciello wrote:
>>>>>> On 11/23/26 17:08, Brian Mak wrote:
>>>>>>> The Dell XPS 16 Creator Edition (DX16263) is an ARM64 laptop based on
>>>>>>> NVIDIA RTX Spark. Its firmware exposes the same ACPI-WMI and SMBIOS
>>>>>>> interfaces as Dell's x86 laptops, so existing Dell platform drivers
>>>>>>> apply to it as-is. Today, they live under drivers/platform/x86/ and are
>>>>>>> gated on X86_PLATFORM_DEVICES, so they can't be enabled on ARM64.
>>>>>>
>>>>>> They work as is?  How is that possible?  Is something emulating the SMI
>>>>>> and SMM mode?
>>>>> There are two backends: SMM and WMI. The SMM backend is x86-only and not
>>>>> used here. The firmware on the Dell XPS 16 Creator Edition handles the
>>>>> WMI calls with FF-A messages. This makes the necessary drivers, like
>>>>> dell-wmi, work mostly as-is (minor tweaks in subsequent patches).
>>>>>
>>>>> Thanks,
>>>>> Brian
>>>>
>>>> OK, but the dcdbas and rbu code is being moved too.  That shouldn't stay
>>>> in drivers/platform/x86?
>>>
>>> All of the x86-specific mechanisms should be gated behind CONFIG_X86 (or
>>> similar). I moved everything together, so the Dell platform drivers stay
>>> together. If there's a preference to maintain two separate directories
>>> (one for arch-independent and one for x86-specific), I can do that too.
>>> I'd like to hear other's thoughts on this too.
>>>
>>> Thanks,
>>> Brian
>>
>> Ah got it.  Thanks for clarification.
>>
>> I don't feel strongly on the eventual location.  It should be up to Ilpo and Hans to decide.
> 
> No strong preference from me either, but I do believe keeping everything
> together. Otherwise e.g. grep-s need to be done over 2 subdirs when
> grepping in a specific dir.

English is hard today for some reason ... that should be:

No strong preference from me either, but I do believe keeping everything
together is the better option.

Regards,

Hans



