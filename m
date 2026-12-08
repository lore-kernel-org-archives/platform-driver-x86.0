Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759612;
	b=iDSO1c8UmPCTgffZbpJtXLbPYNdgRHzf8u0gGlbzc+8p1y3by7FLlua4bzI+Jrzhc9WT
	 19TfqnmekKYx8kjXFSFj7LouFnQO6cthkx+aMpYVVsZvQKezBO8lin2Pm5iNirOJ6+Ol7
	 ehiEcUVW8d7ryth1yfpDCc3/pCmHH4tuknSv8YFHo9x4F0Za/COCRnoO+p5vK9obJM1HN
	 oT5qZtLZMlCCmpJrYWQRyrXwb274/cmGnswd/FS+Tpv+9g5mdPgh7S1IWuadqVG6FSTAC
	 3iAsRwhCeblnJDY1PWqomwS24dJNcqrY6PJM/JMHiMcqg/pLd+kuF/lBzNZWi9xnkYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BdcMF88/wHbc+runpFhpWKBAE//K/XkHxh+CYXvBawM=;
	b=M7fQXkArHdPcTNDH9/OXQRSOI4eghKaIXN3CxiXwA+c5ulPFZnvw1xJ03GHS3Nf4AQ6N
	 5lemG8Ak7lFnEXnaaYHhmGcB/YlJhGKAd/2caxbFMI7kvA/79N7Ijq72PCD1eaCvt9vmh
	 L/UYMhXhyfpS11O9i697e5+56DeoiRR7WhhTUxsRXvIU4ZmNhSBu+/zAxb51/Zlbkk00l
	 qdrsRtQWRgte9u6kc4nITZTJ9e1RseGC42vlvAEah5/s8gFnQc/EmPdpAZRTNkmUGjQh6
	 N+SJjOfWCHYrrLQMXxZeuSWGZ5iHpqFdEyGLrytNv4PNL97CeqB7kXbjZQ6ndu73JpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dD95uOUO;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA953606A68C
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 19:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA953606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dD95uOUO
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so91956b3a.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 11:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759610; x=1797364410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdcMF88/wHbc+runpFhpWKBAE//K/XkHxh+CYXvBawM=;
        b=dD95uOUOmbAj/SzCsBF9WSnpNEO9JQrk6kY3nOW+mI/84/OQiUd6AplgRtsX0pQ0/e
         LKYmBLdLJaTkcq4gx3e5m08cw5c/oWWryt2yoyU+KMvxrdQfFictk3imEVCsV3LmQaMN
         RFivkUNsYUtaPi08tReJupjeExshea/NbRoJwK6puZ+xnLFc2g1Zr7TbX/HxbEykdqMJ
         8cSscsmdXTqF73ZTTVY9jreXZclXv1qHv0kNqNL46YchhaHAk2rjolOYW3mS6dRXZcnU
         6/3C/gtHcbrRJebwsi4KOWudjEMMh2o9n9nc0l9uAD9Jn3YrcW4oo6LY+fFsVkyaKSj1
         SdHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759610; x=1797364410;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BdcMF88/wHbc+runpFhpWKBAE//K/XkHxh+CYXvBawM=;
        b=TrFqGxarCiNgzHEllw1P+74a5qVfO3HjdkVLin/7CP4hlumuX91M3vBRAft7gHkV8o
         fa0GstGVJ3+J34tydDQ3P8n+2fzAgFBZpUxtGgXHYOXmvnzLebkVbDm6MqVJnsnwsp5A
         n332hAvMY/c5yBFua1iO+Gz9BAgJhySsuwl8Xo3+7poCLDBXsAZtb4bQwyEYpn+QFSay
         hXsbyqJOviNP9Uh39qE24mPkdJka04sVXgoJp1PTUbDVGhd7rD6RGfdqyJtOzThROJXC
         7RLXgAqmQkuCRmehvmqsDwPi+9OGkszzsZ9CZGWmW9mU2UXs3cy5wRouecmKfxaRTERD
         ffPA==
X-Gm-Message-State: AB4q+uHoCUurUx0uID0jvnaVezuNTtDohwPKbMiJeX102+JfIwu1yYBM
	6MAlvCdRe8fiO06l8L4W4eylSOhKd3RJ1YAuRhHH9Uv7ZvopPBpGS9In
X-Gm-Gg: AZFdTZczV6MSF+5nq8EZxI/5w71UGU0Mc6ZMcVg375eqB5yeY8ztMSKoRs+NvUWCtqR
	CW43qQilXakbjhi8ZMkqQMQMsYgkN3W4cMMDannst2b9HNYs8oFGWRihQvTFTEQ/JK6XV8y81cc
	aV8eTYvKmn6upBoGsE4e6Sktfq1LCQmVxUYzEQKd7LLPxoKdDdh88HwpCfrgkK3aRrSsuQbEVW0
	S5fARzjrUKtUxqUDeWG7m+fjzXrtbbl8Z6yQ3/uaN0sez3Ycrx3VutgBOlsugu2mUwqV/i1mI6/
	nPTWhnVyte1L50VS0s7td+D34JisLbjDa4j45mxpm1JPKuvpbkHRyzfU6j1/zUwjN+HDll7Di+k
	Pnct0tVC1tJLK4uZLisMQifmrlgKQanys3fKda0IINVWafju+q1hfppROCP+oG+9xZvKE4gz5wr
	mcfVyJuGEptzmjG46nZIMPj41opg+xUkBaFiUZnUtPuyI+OExr5gB6T4xsz83f8Z6Aj1g5CydZy
	wQVmfUWgaPBgN3i9R9aIN0sJSjjWB4lsSu2dvswqxFbwCEokfbYXR9Qb0icc+tn9QkilHyTWzzn
	5GIDxt32OjoVZrJMfDHVrIDlbwZAtsiE7PwvgJzMvjSmKDIT4PFZv5+d9Hm7PzNXpBqijf0dYj1
	9s2lVjzc=
X-Received: by 2002:a17:90b:4a11:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b86f393c20mr669578a91.64.1796759609953;
        Tue, 08 Dec 2026 11:53:29 -0800 (PST)
Received: from ?IPV6:2409:40e2:16a:5f25:7670:e158:8f0e:4a44? ([2409:40e2:16a:5f25:7670:e158:8f0e:4a44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17475cfd8sm100651a12.29.2026.12.08.11.53.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:53:29 -0800 (PST)
Message-ID: <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
Date: Wed, 9 Dec 2026 01:23:24 +0530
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
To: Slex <alex22_7@hotmail.com>, Radhey Kalra <radheykalra901@gmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
 <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
 <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/8/26 10:54 PM, Slex wrote:
> I mean the module's load alone, with no charger event and no reboot:
> with the stock module in "performance" (0x95 = 0x01), rmmod hp_wmi,
> insmod the patched one, and two seconds later platform_profile reads
> "low-power" and 0x95 is 0x03. The same from "balanced" (0x00). It
> happens on every load of the patched module, so at boot too. 

Hey Slex,

Thanks for elaborating and tracking it down. I have confirmed this
behavior on my end.

It makes complete sense, because hp_wmi_hwmon_init() runs before
thermal_profile_setup(), active_platform_profile is still 0 when
PWM__MODE_AUTO runs on load, It writes 0x3 (PLATFORM_PROFILE_LOW_POWER)
to 0x95 EC offset before thermal_profile_setup() reads back.

Could you and Radhey test this change on your setups and confirm if it
preserves the existing profile across module load? Once confirmed, I
will send out v5 with this fix.

Try this modification on 7.3 kernel with before 3 patches:

---
 drivers/platform/x86/hp/hp-wmi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c
b/drivers/platform/x86/hp/hp-wmi.c
index d9a51406aea8..7d2dddeedb41 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -2838,6 +2838,8 @@ static int __init hp_wmi_bios_setup(struct
platform_device *device)
             hp_wmi_rfkill2_setup(device);
     }
 
+    thermal_profile_setup(device);
+    
     err = hp_wmi_hwmon_init();
 
     if (err < 0)
@@ -2847,8 +2849,6 @@ static int __init hp_wmi_bios_setup(struct
platform_device *device)
     if (err)
         return err;
 
-    thermal_profile_setup(device);
-
     return 0;
 }

I have also confirmed this fix doesn't interfere with 7.3-rc-6, That
added hp_wmi_charge_control_setup() in hp_wmi_bios_setup().

>
> TLP 1.11 is installed, and nothing else of the kind (no
> power-profiles-daemon). It runs at boot and on a power source change,
> and keeps "balanced" on AC here; nothing ran between the insmod and the
> read. At boot, though, TLP sets its profile after hp_wmi has loaded,
> so after a reboot one sees TLP's choice and not the module's write.
> That may be why it looks right on your 8A3D, if something sets the
> profile there too.
>
> Resume, with the patched module and TLP disabled for the test
> (TLP_ENABLE=0), on AC:
>
> - "performance", 0x95 = 0x01 before suspend; after resume
> platform_profile still reads "performance", but 0x95 is 0x00;
>
> - "balanced", 0x00 before and after.
>
> So the EC comes back from suspend at its default, and nothing puts the
> profile back: hp_wmi_resume_handler() refreshes the switches and rfkill
> only. I tried it with the patched module only, but the resume handler
> is the same in the stock one. With TLP enabled, its resume hook
> re-applies its own settings. 
>
It seems resume issue is not directly related to just 8A3D and affecting
others as well (I'm considering this pre-existing issue separate from 8A3D).

Thanks,

Sourav



