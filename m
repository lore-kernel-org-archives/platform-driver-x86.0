Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097859;
	b=5t6jY7tmsE1Xn4DAczG56ZGilOrxejgEe2WF2seFmJ9eahqwal1GIATD3AyfhaIQ3kdb
	 llrm1KkZ4BOjOTYZKvPaE6PdMo4WOMBYN4fjP66jcklA4wwk9jBhcd3nr9leGMJH6wgGo
	 FzCKmzD06OZ4iz0zvppAtgJEFM/gqdpDTg60mlevc9fYk2G/Wnuy7utdhYZi/XiDIh/Cq
	 rUcO2WJjrsEX4qKipBv2PyGbLGvr6SytfvFa9Uzq/lRV4r4xIWt4P/2lgVkWJXawP1FsZ
	 vOLSQ3tX4IDizzG3QXMng10f49peuOEuhA/xuTi4kgTMtjELg/PL5Y4bF/QqwopErnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pACepi/aSAGU4GW8ZVAP1b1YAjrMCdbub28alqLvY3Q=;
	b=zgfAT/qV4+jVtiiTWbufSnJlrg/CbCW7SPZZdNtaoqvUz03JYjuSSKZyACr64zC7sm+h
	 TLOGrRvm6gdONkx9B75wMmEyG3dU41J+nceiMIvMuUi4W2paMFkFpADq26DBqXV4iTF2o
	 V2jHZ5PpGilKViBraCwB4WD1FjiW1sPvDdqXN6iObUKj5CzqWL83VnHxXfCg58t1EB94e
	 mznbXmyJ0QwTRY0ghxrm0O8yOLVZZcTeqjzMYZnqFFhNP3/3D6dQSzezSUW8rlg3QqQ11
	 H+mLLqeizzFjAc4UCttzp/Uv/6ZnTFtX6GC1mTvxdBaqT6CUgtzcrsHSJfyQgjUvKQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S56ujnn4;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C67606A31D
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 17:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C67606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S56ujnn4
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f402a5e13bso15616655ad.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 09:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097858; x=1797702658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pACepi/aSAGU4GW8ZVAP1b1YAjrMCdbub28alqLvY3Q=;
        b=S56ujnn4YL0wt07ukVsufH6mLtdasN9yfiMin7Ssm9eYwQYH6BbsdFZkairjuckLL2
         huVWJnBG9Edj+ZgaUo52zhnyzrq82yJ+De5+vv4+T06Mi7E2TX2JPtfhOmctC9avoi3A
         xLel2KyC+s0x40IOZYmJ/1EkE7BLFjt3Wr/K5zWTZJYqSuj1r8EXcCzqSpr8sUxUDgCl
         hEACoESIRQcdSmJeBCwEjgjXhBDGegNT8XBiJLuUurFONLFy4KxLU0laAlcjDEeSNz7P
         vANc7zuPJT/oGXcQJOvreoUcRofHh1dOj00w9RLbal1yqBe/FgSUglp/MZlOpj/VvAh1
         F1eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097858; x=1797702658;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pACepi/aSAGU4GW8ZVAP1b1YAjrMCdbub28alqLvY3Q=;
        b=1WPtYbacAV6ThT7tEWZfBWS87qmZzfFAYMciFgcyjCATMYlfbyz3o0gtttjfEVp8rf
         kHqZ66PJhFKbnWcv5ktFcnllgJfjg83uOG9z69rNbhgtpxzKA7AKPhx50DMGP/iXcAvq
         ngzOmNY+KjOJ9kAfUcvN0NYNXikautnOEP3JeM83Dw40zCzTZJfJgkfEUAUP6yJrLzEp
         1dmfqSbheQVW7YGuAcAOp3z+je6z839pfk3M7i6+kEK5Rvb/JUC2RAwxsS4QApgc6E5E
         kOQ4A5NnOAODGmaEmJogTqPC8JFVoZI8hpBxUgE/M9Wl/Mde3cm9MQjnWbZfLO/H9bwh
         yevw==
X-Forwarded-Encrypted: i=1; AL+hErH0wNjRSuMJc4Uc6mdDgN5vCFWUWCbaZB1YxqExqbwe8jfps/3DHV76Lbwd4nrtOVqjhVlNhUSoFPH3m0nPP+qujChg@vger.kernel.org
X-Gm-Message-State: AB4q+uFihGOm23tWw0tA72xi1woXOcAAbHgTAax9GCrxfGbRtCClrvbN
	kwjxiBpiE+M4AhsK7rPxssMreaCkXTkT0GIOALEY/xznRCfULs1LLst6
X-Gm-Gg: AZFdTZfJcQwPtPcjnzzOC7CWl7nq1j2un6PYw652pnwbrUoXtqdHAExl0y1Sq9F3blX
	10/MCECPylCrJ2WoN4J4TORKnfrtfb9t7C0rnmvyWp3SQzd3f/NkgAoNlzbPjGQmSGXOryeAaaL
	AEitY9tqlxrTgofUZ0k/Kj03GfujG3UXWLzCVuZWaNck8qwp28gxr6SKz4doz09hPK09G+6KC09
	mi85xC/8iCU7hVGZ/WAaQNkWfx97eAwgBjk1Bcz9Hmh4JyJKx/tarT4RuR+37oDPqen7tNi0Jyk
	jYiRNpEJObNPjZL6S7AY1R18mkxbBzjnRtEW6MbfSIMAFnVbCB27oRLf6ADzjLqHH/5Ie2Bdhq0
	mc31hoy3qJsucqJyQMH5Ft7EeaBA9F/0Vr/m84q8eG/BTF7fXqNejqNkG3+TSwyCVeHU6jOdJAU
	zZnKQUryCdhtNZnPVmHahtq9pcsB6qVVb5bfVH0EgVNP21fgPgwLgor/9q8jgBKuEKFtz4Df63T
	nQJJvlzG7JGwPVw971UxYjk4Pb+e2ZfPbuOUsW+g4vZkA11oAwLMOvrGlwRvQZqae4rt38fMTYP
	vb8w/i7ao7/H1sb4ILvER7sccne76l3eDWI282wNYJV5MFeYLNkfqH3RJfmcW+u/zRzATpxxOq9
	xBCsKrMRl4y3jC2RfHCOydptmRmbZqw==
X-Received: by 2002:a17:90b:398f:b0:3b4:f260:72d8 with SMTP id 98e67ed59e1d1-3b8ea028d45mr1119363a91.58.1797097858382;
        Sat, 12 Dec 2026 09:50:58 -0800 (PST)
Received: from ?IPV6:2409:40e2:1a0:f106:d368:4364:49b5:6015? ([2409:40e2:1a0:f106:d368:4364:49b5:6015])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm6134835ad.53.2026.12.12.09.50.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 09:50:57 -0800 (PST)
Message-ID: <aece0aee-e4dc-4a50-850e-5844f1e8d2b5@gmail.com>
Date: Sat, 12 Dec 2026 23:20:50 +0530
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
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
To: Radhey Kalra <radheykalra901@gmail.com>
Cc: Slex <alex22_7@hotmail.com>, Thorsten Leemhuis
 <regressions@leemhuis.info>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>,
 platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
 <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
 <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <30d31ffd-02d2-42bf-9551-493f03f26cbd@gmail.com>
 <179684187819.274562.15066015654900694447@gmail.com>
 <309a524b-687d-4d96-aa5f-fab521fcd10a@gmail.com>
 <179692244288.181370.13255376090306206345@gmail.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <179692244288.181370.13255376090306206345@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/10/26 10:37 PM, Radhey Kalra wrote:
> Here is a small idea for that, in case it helps with v5. Feel free to
> fold it into your resume patch (with Slex's Reported-by/Tested-by and
> a Fixes tag) or ignore it.
>
> Instead of checking hp_wmi_thermal_profile() ==
> &victus_s_ec_thermal_params inline in hp_wmi_resume_handler(), we can
> extract a small hp_wmi_thermal_profile_restore() helper that reuses
> platform_profile_support, the same Omen/Victus/Victus S dispatch order
> as thermal_profile_setup() (so overlapping boards like 8902 stay on the
> Omen path), and platform_profile_victus_s_set_ec() under
> active_platform_profile_lock.
I would like to skip this at the moment, i have stated reasons in code.
>
> That avoids a board-specific pointer check in the PM callback, keeps it
> decoupled from v4 1/2, and covers the other Victus S / OMEN v1 boards
> sharing the cached platform_profile_victus_s_ops path. The PM handler
> is used for both .resume and .restore, so hibernation is covered too,
> though I only tested s2idle. If you prefer keeping it scoped to 8A3D
> until other Victus S boards are tested, a bool flag on
> thermal_profile_params would also avoid the pointer comparison.
Thanks for suggestion, i have gone with a bool flag.
>  
> +static void hp_wmi_thermal_profile_restore(struct device *device)
> +{
> +	int err;
> +
> +	/*
> +	 * Match the dispatch order in thermal_profile_setup(): boards also
> +	 * listed in omen_thermal_profile_boards[] (e.g. 8902) use the Omen
> +	 * ops rather than platform_profile_victus_s_ops.
> +	 */
> +	if (!platform_profile_support || is_omen_thermal_profile() ||
Here on (!platform_profile_support) you removed the IS_ERR_OR_NULL()
check i had previously, It was a intended to not let a ERR_PTR or NULL
pass, assuming thermal_profile_setup() exits early it will load
NULL/stale value to current platform profile and assuming registration
fails it may also return a ERR_PTR, So i had put it for both cases
removing causes to evaluate it as false in those cases.
> +	    is_victus_thermal_profile() || !is_victus_s_thermal_profile())
> +		return;
> +

This code passes boards that may not have the particular issue. It is
logically correct but after thinking for a while i realized it can cause
boards that don't need cause mismatch in state (rarely) that are already
handled.

> +	guard(mutex)(&active_platform_profile_lock);
> +
> +	err = platform_profile_victus_s_set_ec(active_platform_profile);
> +	if (err)
> +		dev_warn(device, "Failed to restore platform profile (%d)\n",
> +			 err);
> +}
> +
>  static int hp_wmi_resume_handler(struct device *device)
>  {
>  	/*
> @@ -2653,6 +2674,8 @@ static int hp_wmi_resume_handler(struct device *device)
>  				  hp_wmi_get_sw_state(HPWMI_WWAN),
>  				  hp_wmi_get_hw_state(HPWMI_WWAN));
>  
> +	hp_wmi_thermal_profile_restore(device);
> +
>  	return 0;
>  }
>  

Thanks, Sourav

