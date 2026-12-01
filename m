Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159990;
	b=1uw2sgYvfe57SUI+uZdgRewM44pZ99/p6hTaHuDPKUZVTVs+Lj7Z538QiFusZ6gG1CJr
	 QK9mHvDt89XhX+s0MOHjt3FT9U8bRR6eLDNuriAoTjuy0/aI9ghwcQkuf1Hke7Y6cLTfS
	 DnIb7zOyI55UeQPuUgTH8atn50UVwwOh768fcf/wlhVezwvu2wfzPO4ClW3p2RDkmTpN1
	 GDDytSDIkE+znDpBoaPi3u6sYFx4wAlRro8gU/vwJ53GM3u3HAxGJYaQ2lE4Zy0O0wjTj
	 n7JTsYf5cl2uzi3Wy78FfaWWkFcKIel/nQXqul95MDbBBN0M2oU+fyeM/W/Xscy3Hww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159990;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zAQwDNwGZPW2ALTfju9z+GpQQ9ro93EDWuStpnCGqGg=;
	b=d/jvQ9DsnvtAWvmmARgLsePEAgtGPExmKNfthcVYubj75yfCaBSHgYj+oczmyJQMDhp5
	 eOWi9L99Y04srb5W1yMMsE0cVejlrsxrMp9CfZ8mcnEoLM1zbe8pqfy1MB4YcTYv9fD6c
	 vvTfdttzS6tlqbSIg/oP0OI8IrVVSDQe3ChoHUm5vrCeESr5vbPqBSKwCHTS1ULBDap3N
	 SUC45QYNAbXxg/ctBOyVBbOnz7RSDhJQ2DIq6eE7pQ/FFgIAVUSB+1pSAy/L0XRXyOH4N
	 8s7Udqz0m9viaASPHWbzwu4zXasYe4QPjBViqEaAVqrsI70szq2MXvg8cLp6vWBAknA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TveMCdQG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C827606A31A;
	Tue,  1 Dec 2026 21:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TveMCdQG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B11F81F00897;
	Tue,  1 Dec 2026 21:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796159990;
	bh=zAQwDNwGZPW2ALTfju9z+GpQQ9ro93EDWuStpnCGqGg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TveMCdQGxPNAcndnrzOtF2xQ2QqkLjqiC0iCeHEk+2/PXc4A5TYeIDROIFymX0yxM
	 fV31LUaPO87dYzkR0ISdjbEgNY3xt9f7d7oUI5TLxGFaM5q3/h2i8V7deNH+L7x21Y
	 zVImncXAEANv4D0dflsWVJaU5+6mCLWSJy+pH+RKcK8IoW5w8DIU6vr+cgP4mJDR7l
	 rL5PJiW5Ub+qfVsbmRZVw4JhFcgNSc4vRdwfYm00GTdcWNQKOi4C1u1MdXilI3au3C
	 coMZ83ZaimFbVU2E66of9fTYv110Vef+bZp7H4v4S3SKk27NIuEJ9X3HphLns6vJic
	 1wiMXkdxrulNg==
Message-ID: <515781e5-dd50-476a-bd1a-17624c38cf7c@kernel.org>
Date: Tue, 1 Dec 2026 15:19:47 -0600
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
Subject: Re: [RFC PATCH 2/3] platform/x86: amd_isp4: add the OV13B10
 (OMNI13B1) board configuration
Content-Language: en-US
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
 "Nirujogi, Pratap" <pnirujog@amd.com>
Cc: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Bin Du <bin.du@amd.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>,
 Benjamin Chan <benjamin.chan@amd.com>, King Li <King.Li@amd.com>,
 Caspar Adriani <caspar.adriani@proton.me>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Arec Kao <arec.kao@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 platform-driver-x86@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261103155313.114347-1-saif.elden.hatim@gmail.com>
 <20261103155313.114347-3-saif.elden.hatim@gmail.com>
 <avMH5glolytc9L86@kekkonen.localdomain>
 <886d2fe0-ac06-407f-b1db-f8d7857282c5@amd.com>
 <aw82MeD7PGx1vsbi@kekkonen.localdomain>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <aw82MeD7PGx1vsbi@kekkonen.localdomain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 15:03, Sakari Ailus wrote:
> Hi Pratap,
> 
> On Fri, Nov 20, 2026 at 03:54:26PM -0500, Nirujogi, Pratap wrote:
>> Hi Sakari,
>>
>> On 11/10/2026 7:02 AM, Sakari Ailus wrote:
>>> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>>>
>>>
>>> Hi Seifelden,
>>>
>>> Thanks for the set.
>>>
>>> On Tue, Nov 03, 2026 at 06:53:12PM +0300, Seifelden Abdelmonem wrote:
>>>> +#define AMDISP_OV13B10_HID           "OMNI13B1"
>>>
>>> Any idea who allocates these HIDs? Omnivision ACPI ID prefix is "OVTI" and
>>> "OMNI" is indeed unallocated. I presume these HIDs have been "allocated" by
>>> AMD? This is not the first time something like this happens but it would be
>>> good to avoid it from happening in the future.
>>>
>> Apologies for the delayed response.
>>
>> Thank you for bringing this up. You are correct that "OMNI" is not
>> registered with the UEFI Forum. The OMNI5C10 and OMNI13B1 IDs were created
>> by AMD. Since these IDs are already present on shipped platforms, they need
>> to continue to be recognized by the kernel to maintain compatibility with
>> those platforms.
> 
> Agreed, hopefully "OMNI" will remain unallocated.
> 
>>
>> Going forward, we will use IDs registered with the UEFI Forum
>> (https://uefi.org/ACPI_ID_List?acpi_search) i.e. "OVTI" for OmniVision.
> 
> Do bear in mind "OVTI" namespace is managed by Omnivision. Only Omnivision
> can allocate ACPI IDs in it. If you need to allocate one, then use "AMDI".
> 

To that I will say that we have a team internally that manages 
allocations for the AMDI ACPI IDs so we don't end up in a case that 
multiple different products use same ID for different reasons.

If you don't know them, connect with me offline and I'll introduce you.
