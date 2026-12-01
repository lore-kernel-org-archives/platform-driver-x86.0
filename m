Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162318;
	b=dZiiYsI0i7/ooIfvVPbK5cdKlSBgbSiExAbir9g8hCJCuQ6ijkio79M5o5Uw3HnFteLh
	 U4LfSmiVAb1Ggzri/bvIp2/vxVCmd/vmh3cEiSjr8UEwAvFJJbhdODUoedPCKfQtSrkDC
	 P2ecNeXEkQG6Orj8fBZNk4I4MjtYjElbxI+ctJTYuh7xczPQt70MAMPo9FHJUyBs63zCW
	 YqWk8I2EndYH8bzHd3n4zMwKV6mYvxbx1lcpQ3DwoNW8llI6H7WrsssmCBdkhoSkvJpJV
	 sln8J+3SEJWRm+rChkC8wOb//gt70TcnY9/+3kiPBM5zSYS95vJBP9ThP6Om9c6GcTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8JOayTPXPArnxRi8irPTplPATLvAfyF3LKia02fy3pM=;
	b=E3Ef69axlTaiP2jlI/WkDieWJaFz7g/oTQBNPC68zbaZ2E5+ZbCJtilB4OVs4mdnLOul
	 YplcYDiYF7F1SzVoPbTGYE9HlxrPZA9prkt8uqbHOQ0fL6GNgrRFbwj+8Pf8efMDjGOaM
	 VrE1hCoEE2En24q1x0RnX87ZtfMTzGYJ1gDk4oFccL85NDZ434PkLQmK1YAe583LBq4O1
	 G+It26rDpnmbcescSnQOcNjx684ECLW7C7O9X3hsI92OcBeokjU3dAtUsJ88KXDxRNU4m
	 RIPt/Qbl+LQ/MSUcrkbtA5l/wuN+1EW+kqtDdZAkwIw2USH76tbsLJfjm0OGldg+ksQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9Zz51v7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAFB606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 21:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9Zz51v7
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b59dfe466bso5721443c88.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 13:58:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162318; cv=none;
        d=google.com; s=arc-20260327;
        b=OvGOf2JNJae+iietNinl7bMJcKF+C6VEtZiWjuyt43zv9sgtlso4FQLvyBFS5mekln
         tKMs+yv1F1drCe9oy+Inqf/rEumJ/nonzNW99RgBm5zvjfrr3htwJ4os1pjqs03Sf/A1
         KbAfXPbHVZwiiyiCQQt/IbHATXV8iLNRoMgG+IWFoINMi9ZFYzIc9W7upwrnOsTzpkRf
         q7ue+QL9xhHxRnefVhMBvCyHVfLMEhakJcmgTls4+bWT1Bgl4h0LIM1kPpFo0KSztWvg
         lHhWap94w480Rj4R/Bdf4FWAv0obEXZSI980J1ppwQPj80OR5tNhz16RgBNX4Xu3/GO6
         ++yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8JOayTPXPArnxRi8irPTplPATLvAfyF3LKia02fy3pM=;
        fh=8OKvPL+C71vl8qD47C/uxR5X91tzAdJmmKxZ1ktoxtw=;
        b=DsJoT9XtSabjXvPBQa4PgA+lcbnSzb1+AIJ9TKkMZYNaT4GJJzikfP1rSABmNNupJt
         VtT14yrihUl9dDlXMpdIU5S8vlYSfcSD/Eid/4o+J2Pb2flIZicoVOwC6knogZ4pk2nl
         ijnsH7A9vz6U8cJFsOnXFhhWkl8bzsAVRyyE/llTOVZRUYqmyn+GBeYHZzlR70WUPFGg
         u+JUv0mp7eU2m05MxXzrNU/VbgfyKgS1/nigeK1O86QWzC4r0HmNS1Ji1Rq0+GLE2yZu
         lbGnxtqzwE+4DwD2iNruHw6S1PPhRCKh9hjUPsLAyoIOJHjy6C9eOmhlm3+yErVWGydz
         i8dA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162318; x=1796767118; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JOayTPXPArnxRi8irPTplPATLvAfyF3LKia02fy3pM=;
        b=H9Zz51v7/SzhE0uccB5DUSgGmFM7ElSt+Essc1EP4P3hntwySxcO6lx2lPzqq8hc66
         z+1Jlj2Hil67e+IhdbKbMO/vZ29jKIIhTT4xmQw+IT/hziqzMGYOSLMD9t4b4O3wOIi1
         JcyIcCZPfGz50nku0MYMj6Mo8J6fdTRAAyhQg8hc43FeTTOqMEoGmha6l2SPJMorHgws
         TvvT48J6oKUE+QSp0IQXvJHGBLjjld6Gc4MyUkM/v9QYCv0nensZ7y17MDTg9lq0aENM
         8inDXwoDa0kvwfOBgOi8y0YWgKbf22cfWaC4Ra8kpHE4EmXjikZ4KOb4Ov+ZaWxOcnOp
         RQDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162318; x=1796767118;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8JOayTPXPArnxRi8irPTplPATLvAfyF3LKia02fy3pM=;
        b=DgNKHLZnaA+DMwXa4Mp7EOiyMi7BbsZO4TGqUrTw1GY6p03akfNPYGr1Im1+fTpLD0
         YSAWxIq8Rc9C6iXRJ1HNw21OxBt1ifC+P/Ju2H1hrDX61qoWMDfZUkoypzwER8q8DUj4
         Ihjjp9TZ+9CPgM/jhqTmukb/4+QPkI3EX/9UdqSHxdfOPsQosn86gDcTR0UFK9XxJZiw
         2M9L0R75j9PEU4HbYYvBje+lNmxfzbuBcmfILgI/npI05KNbVOJxL65WpLd4qn18idYd
         v4T/YJkRLnx57Bfa4+/u1FFIkEZImVZfUSB+6o+/bZdg+KvpQXzTwhtNVEQOPXM4HHLa
         N3RA==
X-Forwarded-Encrypted: i=1; AL+hErGpAddNNr2DQRqItDwXrTR3lSQkSg+Fq5hlGA8wW49+6FC8ArPeB9sKuBk9nKPpljJd51fOLN/goj8wVP/w6DTyu1d+@vger.kernel.org
X-Gm-Message-State: APuU4Z+XdsQyg//GtUk6Jq8td5OGWsN3KfSRYjL9gbpdanuFjT9r5caO
	c3iSf5yiekbgqTU9Vga85u79rNmE0y+dopbbwOHVlYkMSOiwaXP3568ngf1MlVSfKDL72jZT361
	FZvpegp2iP5BPCzd4zFj6ANHZKGfg+svar1EOJE4jXw==
X-Gm-Gg: AZFdTZdy5sL06ubpC5B/rkZ61vtc3EM96SF1g1BBDzrqCbOypOb2oGs/Mm1he69UqYM
	8RCHZBPwaO4M7wZIRpI3AyYemMsOeveYbrr/+8cbAYAb78IjIBlABvdUb+Cgx1ugNbiXlcVSIG1
	oVXAnQRjC9haHZbCUBhGgLFjjK2L3jd0ni6yZkdxvWbDFohx+1Vhid/qgbu+3JhDkv+EDHTS1qP
	MSLqK1L2ezXfoa2hMAPrlntusYqxrVs+mcGEgF52oiCGFvwiTBCPYzwmdH8Jqbe7va9Y0XFLzE2
	nAxYgrw0fEiMaEvvToKIUGklP7aorm5Yxd31yN8kKynMy2h7rBqtK5q/ljc4jA+TYk/+Ys1mFfF
	foO8Q7T0L2Tcew5eAKRIChxu6A6HJmDdGJWqD
X-Received: by 2002:a05:7022:1586:b0:199:e38c:29a0 with SMTP id
 a92af1059eb24-1b55690e6e8mr42491962c88.31.1796162317666; Tue, 01 Dec 2026
 13:58:37 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-legion-lighting-rfc-v3-0-15c55d9f15b7@gmail.com> <BYAPR19MB229323713AAFB68EC5D8443EFC402@BYAPR19MB2293.namprd19.prod.outlook.com>
In-Reply-To: <BYAPR19MB229323713AAFB68EC5D8443EFC402@BYAPR19MB2293.namprd19.prod.outlook.com>
From: Ciro Pedrini <ciro.pedrini@gmail.com>
Date: Tue, 1 Dec 2026 18:58:26 -0300
X-Gm-Features: Aa3M54rvZpejminaLwQtlXHw_QKlCTKG980rkP3rBytc4N1iBxnH6JUCCOiwUOg
Message-ID: <CAPKD0HfNGqFcf8CwMDX=XnXRmrpcxM-bfy3n+HHu=3=Dpjjs+A@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] Keyboard backlight for the Lenovo Legion Pro 7 Gen 10
To: Marco Giunta <marco_giunta@outlook.it>
Cc: devnull+ciro.pedrini.gmail.com@kernel.org, aer@tuxedocomputers.com, 
	bentiss@kernel.org, dcemin@nvidia.com, derekjohn.clark@gmail.com, 
	hansg@kernel.org, i@rong.moe, ikepanhc@gmail.com, 
	ilpo.jarvinen@linux.intel.com, jikos@kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mpearson-lenovo@squebb.ca, 
	platform-driver-x86@vger.kernel.org, wse@tuxedocomputers.com
Content-Type: text/plain; charset="UTF-8"

Hi Marco,

Thanks for testing it on the AMD model, and for all the details.

On Sat, 28 Nov 2026 at 18:46, Marco Giunta wrote:
> Could you check by cycling through *all* brightness levels and presets
> with evtest? If so, the other seven codes still reach userspace as
> KEY_UNKNOWN on your machine as well with the current patch 1.

You're right. I went through all levels and all six effects with evtest
on "Ideapad extra buttons", next to c197's report 5: the code is the new
state, the same going up and down, and it's exactly your table (0x18,
0x19, 0x1a, 0x26 for levels 0/3/6/9, 0x20..0x25 for effects 1..6). My
three codes were just where those presses landed.

Ilpo has already applied patch 1 as it was, so I'll send the other seven
(0x18, 0x20, 0x22..0x26) as a small follow-up patch on top of it, with
you in Cc. David: if your series moves the keymap first, it's the same
lines in wmi-fn-keys.c, and I'll rebase.

> One opcode reported in these repos that your driver doesn't use is 0xd1,
> which is called "compatibility". I have checked that on my 16AFR10H it
> returns 0, while on my tester's Y9000P it returns 1, so indeed it seems
> like the right tool for the job. Could you confirm that it returns 0
> on your 16IAX10H too, before relying on it?

It returns 0 here, on every read, both as a 5-byte request like the
driver sends and as a full 960-byte one, and reading it changes nothing
(brightness and effect read the same before and after). v4 reads it in
probe: if it isn't 0 the driver registers no LED and the keyboard works
as before. I can only test the 0 case, so a test on the Y9000P would be
very welcome if your tester has time.

> "legion::kbd_backlight" uses a vendor/product name as the devicename,
> which Documentation/leds/leds-class.rst describes as deprecated;
> ":kbd_backlight" is the documented form, and my suggestion going
> forward.

Agreed, v4 uses ":kbd_backlight".

> About Rong's suggestion to serialize legion_brightness_{set,get}() and
> legion_raw_event() with kbd->lock: if I'm not mistaken, kbd->lock is
> a mutex and raw_event runs in interrupt context, so it can't be taken
> there.

Thanks for catching that. v4 follows Rong's answer to you: the mutex in
set and get, an atomic level shared with raw_event.

v4, with you in Cc:
https://lore.kernel.org/r/20261201-legion-lighting-rfc-v4-1-b08dfda3f295@gmail.com

Thanks,
Ciro
