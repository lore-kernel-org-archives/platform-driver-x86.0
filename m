Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391532;
	b=5p26ycV85qyI/B1xTvzuX84LfyofCnwCifz54iwOlcFHgCNh+BeAa07coy4MJYJ8sz+w
	 EemRnbiz5mrVpyQKuJWP8acKA+f/Qwyw/N1834japA98WrzT3aRw0siVQrx68NxCl5MMn
	 XvNZNHGlwfHpLvYRIGcbjPi9ySLNzNfDqARzYprpm9tWhlvLgyMfR9WlV4RuCUsRRaWID
	 pRDqVPPIegF4jpvIpLdo8NVl8JVZd6Emh5+U8A0dtFDgmtTYm03b6YfmQKi16Xb43Bd/+
	 pWoRbi5MbsrV+RrDAqmEjbR0850SATp7Q+SFViNeM2cdq/U8+EOuKC+Jg5iGx24br0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OEQfRqFS5i9UsEheOHuh2YbvlRfaPJIL23222Gq3xDc=;
	b=KZJvdH0UOR2YFapbwE05rgpofJdoSzh5xaTrGP1XqFNDTkKOdclu/bJ/HVVfigQxphe2
	 AWJkBrl8YqU9MIjJ6AoBo/1RpXdK8lCCmqqXBhWct1AvmGsVLOzHrK5BlKBNqzXhqMmtf
	 lXEzsK5Opk8yx0Kwx2XdE3Uub7tJfBMeGyxa2XBvuwvzDf2s3BZCGVPu3fYKVeHGobAnf
	 eLuJLjQXkHggiMQBvwsOeHLoNbPEY9ZTa1CqXQuL+cKdVtYucWQtk0yohafdeHPvitqrr
	 jzTq041DRd/vQ+0pnqr8zDSlHT+/ZJl9XYmKZvoZNr3IpnxnM2kmEqgcqWDPQ3NxjmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFzcFMCm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95277606A329
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 03:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95277606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFzcFMCm
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso14609791fa.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 19:25:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797391530; cv=none;
        d=google.com; s=arc-20260327;
        b=dWUwlUFFGX58qd1h3k8Vi7R+f2uRAWS2LgA3ga2s20DxzVdvr5XgYrIlOxXVk1km0p
         08ZQDuLZIwYXuSwXH+rs8L79pU/LJ7KJLszigKzMW4Uug//z61Aui88bhQ9DRfW9C7A8
         sX5+VmcIbfateiIpwQJgLtfdCiWzAw0BZEd7VusA9wlih0n1yCk0WQ6UQv2N8vW6/OEb
         UWyBzYc20GcszD2sjr1RoktNLfB7Mrrlk7KpW+tmqp/etLTtbXgwJzYHDjZgpoIqOBP3
         p11WJUz32urX/on5iVpbmNQu5PGowfwd1tQCUctwIxnMhDzQCgXVdcjq/nn+5QBXO+OS
         9sAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OEQfRqFS5i9UsEheOHuh2YbvlRfaPJIL23222Gq3xDc=;
        fh=c0GtoBkzinmVCDGlTLZJSiYQMlhckObYVd2xmLxsQoU=;
        b=NF9uk0N6dz1tSTUf0fOg+a+imkXY0SY3PKJK49duACx/VYVdk17okhi+gKV8C8YIKz
         P+TMJec27/RhvrI5Ys4iLebXy10imy8ehkv6bZ8i/mldWlZuLibqaFn4LfrkvXZg25ch
         8SGY7t4u2C3yhLzmegMYC4J38/t8ECePLl6T3Ts8LDrmIgBj22AglVTAROQXOJQc0piS
         WN/Rm3iC2lUEEaxAZxeSu+kQnMcDMWjjZNeSrRlwsHFcDniP2hCn3zj4nv6DZEShLgzI
         8XMoNm9mW5QUcgTJXN7h0d6Qzbg10q4SYvVdOWauf+uW2k3DnAf5ldX2xrJxMhfRxdbH
         JjTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391530; x=1797996330; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OEQfRqFS5i9UsEheOHuh2YbvlRfaPJIL23222Gq3xDc=;
        b=JFzcFMCmNIBCvu/4c1OHYu/P1MGjZgqry6zYlvs+z7WJxcff9NHQxKs6Gagq7lgRko
         LDrbSAs13M0oZoN7trbozzg/idw1gT83XcoXhdHs5cLJGyqImhi6TVM3V2eJovoiSfKS
         mDDGbMNdJb157VOieAVHA4iHmZkUB+IIrQ0nv0kRlg3DAJasJwX5IdiVQ9Zv4vO2drU0
         rblfBjxtx15TImXoNCCbf5T1MFWSRxpI7a5bPw+H0Dc5m9QuxpQ+cXJh0ObnGECL7WWt
         ryuHG0Xpm2HG5+R858NUzJfA57pnzQjyZHFOt6oinSDhI9tQ+D8sFsXz5G0GuGR9AnaG
         fmGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391530; x=1797996330;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OEQfRqFS5i9UsEheOHuh2YbvlRfaPJIL23222Gq3xDc=;
        b=bq9y3gdMwupDODL1+Tg/Jxilk2toOtrLW2qIpN4R+jgjMhSQGoGBd8caQI8igNfwZx
         K/cDbrWSsbbADP/0svxmzIyCf3o4epD3D6Lw71gf1sR94fqUcSD66YAKUP6JU141AbZW
         QaoZ+dTXRFCHNBfsUAyGhazjsjiI2Z3RcebyOIq39vqB0a3r/dqk/uuBBB/109aqoBf6
         qy2mGtFN0/Q/Hxjy1QVg9/WebI+2Ctz5o0I3CPM8HtrIBMLBeJwo32x9QrTfQ6/leyQZ
         IRMKD1r5XkUfzSkAhB3wSrNzcCt3ONVN6/7CVtjVI5kKF5rHSbaeIWkoBnzzzSwE8ET4
         YaAQ==
X-Forwarded-Encrypted: i=1; AL+hErFZ9reJiCeJKxbw9LMvVLzdlmqIrxcnxPyqZoup0dngpjv8tkJ/viYEKzcu74hHOOccETSoK5WgJs/BFotwe8S2xMJe@vger.kernel.org
X-Gm-Message-State: AB4q+uE7anub+RiLNIsgg8Rsqcfnlyg6R01q1pWXaELYmsRuZGCHBvKV
	22XVi7V8UUrpH1ZdDX/wX9EJnahWCXrZVKkLfDq4F9PvEK0rJG+DZbBJUTwbD0gO8T7vTesoYg2
	F00uyMiqwg9Bk+l38SrxO/kVFwTfIb1A=
X-Gm-Gg: AZFdTZdSNCUIAJlkGG7stzG9ZAsCFNurfUunLLZ20sEefPpGD3Toxvdup5+DQfC9NDL
	JTMhcHSzjGyYEBD04wGOdaXsBzyHzcsNqVjpzkdnVMaO2hGfU1WoM5bmf93aHaLnG2a7TOxE2lH
	/WaRyFhsjbx7j0F9xZoiNTHH3J98qb0fCuNYPkGihY6KYSkTJjnFTaofXlQZkd7q/iVxPbcXlsG
	E4aj+5Qg4kMyKtuY/klsgKxZ0ThIixZM6YuYP3otmGrONXarfKUXbOThH+f4Cr3W2w3H6gJynLE
	/BolHlwW4W8dU8WaZAAUr+ova8YKA3tCX8Tlt1xIH4P/YWHmoY8n50ugU+FvnClujznxwXqsVxn
	2mns/c0UAE0Ni48WdWlIRYw1L8nWdO6XAAZ+4ZUVyYynYMkQWKPkvgywUC6heUt2qbjEtvVU=
X-Received: by 2002:a2e:bc84:0:b0:3ad:f19b:f8e5 with SMTP id
 38308e7fff4ca-3ba084a856cmr2277371fa.17.1797391529590; Tue, 15 Dec 2026
 19:25:29 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128221454.6749-1-cymirk874@gmail.com> <ccbea36b-de6c-ca6b-206e-2156a70ab5de@linux.intel.com>
In-Reply-To: <ccbea36b-de6c-ca6b-206e-2156a70ab5de@linux.intel.com>
From: Craig Chessher <cymirk874@gmail.com>
Date: Tue, 15 Dec 2026 19:25:18 -0800
X-Gm-Features: Aa3M54pmjlFqnnV6JMKKg6VUMHZu1wIXEdB4MSTUt9QSq6iXkhhealfZYpiUW1s
Message-ID: <CAECS-0yhbaP-ZnX9OoW4E8ULwowtOZSehPPUExatxPheKDWYeA@mail.gmail.com>
Subject: Re: [PATCH v2] platform/asus: asus-nb-wmi: Ignore GX651AR event 0x5e
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: corentin.chary@gmail.com, luke@ljones.dev, denis.benato@linux.dev, 
	platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I looked at the existing Zenbook Duo implementation for comparison:
https://lkml.iu.edu/2408.2/09934.html

That patch introduced a model-specific DMI quirk in `asus-nb-wmi` to
suppress unwanted wireless key events.

I followed the same general approach for the GX651AR. However, I only
need to ignore event `0x5E`, which is generated when the detachable
keyboard is attached or detached.

I left `0x5D` and `0x5F` unchanged because I have only confirmed the
behaviour of `0x5E` on the GX651AR. ASUS also reuses these event codes
for other functions on different models. For example, the ROG Flow Z13
uses `0x5F` for its Armoury Crate side button, which is mapped to
`KEY_PROG3`:

https://lkml.iu.edu/2508.1/00833.html

The existing `key_wlan_event` mechanism applies the same handling to
the grouped event codes `0x5D`, `0x5E` and `0x5F`. Using it to ignore
the event on the GX651AR would therefore affect all three.

I added a separate quirk flag to avoid changing the handling of events
I have not confirmed to be problematic on this model.

Would you prefer that I extend the existing mechanism to support
selectively handling individual event codes instead?
