Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607633;
	b=XmtfOdyF5QkKH0Pj8rvW5/yo38d39AXNaA3qOIr6KowMpzMIh9vxR+8w4sGPeRMzNhcj
	 gc5Ls6J4hAf2Cu9xHWjNcLcoVRGSaZ13MzE5QM+opoJOhJp+tlDLTQWFGZYDSLQDM1P3d
	 b7YzT76+aBG36XJh5CnWOZY29sB9mtoQvjlDH2wSICvJ2xFc7vcgP7NATEDq5M8j60R0N
	 In7z3yDjJSCjq0551Iox3Ty2mzNJORGzeRaPI3f9oiAwvdSFhJptLzm9j1BlHW4SE1bD/
	 AnbyLZdKpPDna/C0R9CkKqNB17+cTWjWTzMechfyIJ+QUIDUcNgq2hmxmHJ3OsmdKAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607633;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=0BG2fI0bVd1NnsGWho+iemdpGTuIQMaI0gLB2JfJxok=;
	b=Hm2SuQ+bkUjMqGf3BrVjJo6+Jh3jmDOesCbu6UiskwLZnhJuIWLXE61u9txl106e2ohu
	 QqRcsqnJ6mHQ1M7p8WdeffodPURjlDzuUDlIC/fD3SSUr9xlo6EbIoSsBj+BeeMLvNMH+
	 DoW5IZ8w6h7lwiXnGcSwf7fHTcxnYd2wMuDKrx4z9F85++MhxjIvp6gEvsxbm437T4mZI
	 39OFqHgDafQENjExL3KFrxfRtFBmEYyLoR9nbsruSRH+/DnsTKC7ZkGn2Qv14p+jDBulS
	 S/OLvGq52K9LBQT+ILBciW7oN3788QxE5k7VjoeJv00wYuh5hTivUaeLSgivEbl29ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X8/94+Bg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09716606A684
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 15:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8/94+Bg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B2911F000DB;
	Fri, 18 Dec 2026 15:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607632;
	bh=0BG2fI0bVd1NnsGWho+iemdpGTuIQMaI0gLB2JfJxok=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=X8/94+BgjAhMlVQ0fXJaRRhkXJ5qjXrHDOxrsQpQxyleUM7Gpt3ZEu0lQDeoXQgC7
	 opXMwfwG8H6yQQVil3A6e2JgPBQGMLGmkBSJjYZCG9/I1HFPhUF4QpLX+Xe0q8P6g4
	 PgxJ1iPr/J7sP3Le3FKuHGKX/M0xWAh6OVfMAn8T3wZockfdY57D7LNmvOIoyrsVv4
	 4xjjnq13J2YsZhhS3umprgK1lxJIO9vWjY3KZi+zd6QWdF3wxt1w2DgQ6Nkv2XN2Ip
	 7zUoVBu+CfsOjt+g1dq5sUsdCoYaWBrOGtSjFXNmE9tkV3n0QDUJ+JRfUPJDeC7Qm4
	 r98W9MNq7Q2Aw==
Message-ID: <75113c87-6d9f-40b5-bf28-5fa82a5638a3@kernel.org>
Date: Fri, 18 Dec 2026 16:27:09 +0100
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
Subject: Re: [PATCH v2] platform/x86: serial-multi-instantiate: Do not request
 IRQ for AW88399
To: Marco Giunta <marco_giunta@outlook.it>, guanlan@awinic.com
Cc: ilpo.jarvinen@linux.intel.com, platform-driver-x86@vger.kernel.org
References: <20261218104813.725033-1-guanlan@awinic.com>
 <SN6PR19MB2303050B35E14C57E13333C6FC5C2@SN6PR19MB2303.namprd19.prod.outlook.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <SN6PR19MB2303050B35E14C57E13333C6FC5C2@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 18-Dec-26 12:46, Marco Giunta wrote:
> Hi Tao, thanks for the v2.
> 
>> The aw88399_hda nodes use IRQ_RESOURCE_AUTO, but on the Lenovo
>> machines shipping AW88399 in HDA mode (e.g. Lenovo Hudson) the
>> interrupt configured by the BIOS cannot be resolved: both
>> acpi_dev_gpio_irq_get() and platform_get_irq() fail. Without the
>> IRQ_RESOURCE_OPT flag, smi_get_irq() then falls through to
>> dev_err_probe() and smi_i2c_probe() aborts before
>> i2c_acpi_new_device() is called. No I2C client is created, the
>> amplifiers are never instantiated and speaker audio is completely
>> dead.
> 
> Nit: all 6 currently supported Lenovo Legion laptops don't have this
> problem; the IRQ resolves just fine. As I said in my original reply,
> on my own 16AFR10H, I simply get "Using gpio irq". More generally,
> no user on any BIOS version ever reported problems with smi device
> instantiation.
> This issue is specific to Lenovo Hudson, so "on some machines" or just
> "on Lenovo Hudson" would be more accurate.
> 
>> IRQ_RESOURCE_AUTO | IRQ_RESOURCE_OPT,
>> as used by tas2781_hda, is meant for drivers that can optionally
>> consume an IRQ; here there is nothing to consume it, so NONE is the
>> accurate description of the hardware.
> 
> I believe the tas2781 HDA driver doesn't actually use the IRQ either
> (it's stored in the i2c/spi drivers but never actually used in the base
> HDA driver), so AUTO|OPT there is in the same situation. So I don't think
> this argument fully holds.
> It is true that NONE describes the current state of the aw88399 HDA
> driver accurately; however, I still have a slight preference for AUTO|OPT:
> it preserves the resolved IRQ on machines where it works (even if the
> driver doesn't consume it today), and on machines where it fails it still
> prints "No irq" in dmesg, which helps with diagnostics.
> However, I'm not necessarily opposed to using NONE either, so I defer to
> Ilpo here.

+1 for using AUTO|OPT here. This way if the driver does ever grow
the possibility to take advantage of an IRQ if one is provided then
that will just work.

Regards,

Hans

