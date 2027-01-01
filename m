Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806157;
	b=DHFTslh2rnNvFGCjSN/Kr8a8I/KBpuVXdv0Rk3tLT/C6IQX4wmjC8BQoYW3FGUIJJSVT
	 n9ucFfxfQyC6sardWiXQCxOX3Lt//4npkJ1lnPxnSiuTUcOxihIEXO7BN75lHmNJ/d3WY
	 GVGY72W5A/Og/+1RMaTiJF1qpiiamDSn01Nj00/wp7woHF+YAkIK8P5vp0Ms4MhDGvAJ8
	 5AGambiLrDc4j//Maejy6mApAHdgMl+uEcGtDuZ6sTv4Q7XfkD2kofLFFaL0nT1kGiUfX
	 g0n1MD1UmgOT6qcT+z+2HGG7wMD0L7yfgDt5MiqodNMJ6xAC6ryObmzWnaEaa5egNNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806157;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ncNAdPMms0svt5mg2s3ETxEZmP1iJafcbQXh685eOys=;
	b=FuX6s336WrKPUmxrPBFChbpgFBJR0D5sPhKEoYspA42tr2ocoh6f5cepP+t4zIUIXWaP
	 nhliyNpN6ZiV5ybpoltgeApqImddBSSS2bwCkEhnxH4Io6w4dJN3pfWXktQz/9O8gQWMV
	 r+EXh8tNFrhbgsAKCg7vSThLc3t86Z+vUYsSTW5M8D7W7/mPZBiP2m1zPk2oCVI9mtFuL
	 VBxCKVvNgODyQlG+0kVJVnUla0oQw6xvd9WYNbKSItyFbqUXy0jBFCgYrHTblg2yZwg7h
	 4dc/ZQbOgBBzsrK8MxCJBlKbkHvmYtbBtca4DK8nh1FjH5W2vev+tLf80TEmgI09S/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQLdYpC5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA779606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 12:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQLdYpC5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 990E61F000C4;
	Fri,  1 Jan 2027 12:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798806157;
	bh=ncNAdPMms0svt5mg2s3ETxEZmP1iJafcbQXh685eOys=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=oQLdYpC5eHpaehzEhow86nJ3r23jOk0wlAQ6uzU+v3XCjMUueAc8Sxakb1kvMixn7
	 iiL9a9vnibakydoFR33fKhsCGu62V04h1fABgUyEAHRY2wOJGRMhd3kZTJUSvXsjaZ
	 QafD1k4NKryl+SioQr4IJKm6oz6QDTc9SUZNzGdRzgjqXVdTinHlGpXLTFEiXa2FPT
	 2vDOk8Es71NqhFgSSDei+tY+BqrZlSeCFtdkO1aGcbsgqb20C5pdBnHOisVwTsC21l
	 lSVhlbrkIx+LlYi7NIqEtWXj4+MBuPyL3NP0R1QtFdRfYvdsg7XEiBF0yjIb5l0odt
	 Yd8mz10Yg2FKQ==
Message-ID: <c376e34f-c3f5-4e04-a13f-5e1ee8e8a9c1@kernel.org>
Date: Fri, 1 Jan 2027 13:22:33 +0100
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
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Accept unknown mode for type
 4 multi mode
To: Ramon Zumstein <ramon.zumstein@gmail.com>, mpearson-lenovo@squebb.ca
Cc: derekjohn.clark@gmail.com, i@rong.moe, hmh@hmh.eng.br,
 ilpo.jarvinen@linux.intel.com, platform-driver-x86@vger.kernel.org,
 ibm-acpi-devel@lists.sourceforge.net, benjamin.berg@intel.com
References: <20261231122639.61581-1-ramon.zumstein@gmail.com>
 <30322743-3520-4841-8be6-0591d0f053a7@kernel.org>
 <CAPyb7qXTyfQB=Mi=7xKpMsJAEPbvQs_cWiF8TRXTzyZJXjZw0w@mail.gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <CAPyb7qXTyfQB=Mi=7xKpMsJAEPbvQs_cWiF8TRXTzyZJXjZw0w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 1-Jan-27 14:05, Ramon Zumstein wrote:
> [Resending as plain text, the list rejected my HTML mail. Sorry for the noise.]
> 
> Hi Hans,
> 
> On Thu, Dec 31, 2026, Hans de Goede wrote:
>> I think it would be better in this case to just not report a
>> SW_TABLET_MODE switch as part of the thinkpad_acpi input-device at all.
> 
> Happy new year, and thanks for the quick feedback! That absolutely
> makes sense. The E14 Gen 2 is a normal clamshell, but it does currently
> advertise SW_TABLET_MODE.
> 
> My only concern is that the Yoga 370, a real convertible, was also
> reported to return 0 after a cold boot:
> https://www.spinics.net/lists/ibm-acpi-devel/msg04411.html
> 
> So for v2 I would skip the switch only if GMMS returns 0 for type 4 and
> the DMI chassis type is not 31 (Convertible) or 32 (Detachable). The
> E14 Gen 2 reports 10 (Notebook), so the switch would be skipped there.
> I tested this on my E14 Gen 2, and the switch is no longer reported.
> 
> Does that sound OK, or would you prefer to check only one of the two?

Only skipping advertising of SW_TABLET_MODE on models where the chassis
type is not 31 or 32 sounds good to me.

Regards,

Hans


