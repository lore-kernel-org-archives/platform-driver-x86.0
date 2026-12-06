Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590745;
	b=EVUnTRqTux+jHa7D7oTxF7aPyMROiaFSnCobnohfM7sCnpFuraT5KXPIjUS/hNC1EDI7
	 +nWDAB5RkZeOn0mwi0EzoQPysxvFheWbtEgy9PpxLODmMUa1BTYIJi0JLU6At/SXkr9jF
	 Auvff0kXimImZUKW2utkKUBsB+h5Nr5SpJGjUjy2gSBfGZ3z8ap4F073V4oWDw/+84IoZ
	 8Fw7kL0E9OzcvVMrTn972mO6QsHUZf4IiiowtMG5XDorZqamdbEvZGOjQoBp5kwWQnHaB
	 nYDceuB0j2NJfBKVJt2fwdWA1Bag9b+suStCudlPQul7D+0G8tzGr65sEX6F1MuQuNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6fO/mXIpHzC17bB6fgfm66cYzgsVX5SPAhdYl+93+Ec=;
	b=hYognrqpVgUGqAzpgu804A++e2Gl5blpQuVQcfV1fjpsOgOwxIQE7YbmLtpSm0e9nrC6
	 a53wkWJaZY4Kitw/MrVH7H8AXlWPOFcwb1EaV1iAJTb7a6/pRfgclK3t0ToasEXL95Er6
	 vHh4qGGl6z6QRHD/Rxm6eoGqDiL+nq5x8Sn/Qu5kYOh2S0X41UjijysAKpyGTf890qdhQ
	 z2oWJJYtCoGZfYn4bM6Jc4+m5vaHafOcrmEDbsAPDO50KZXedb7hR0J1Mu/Oz5iavd+Lb
	 e/TceirfAxFKNPkN/pjH3xbstGr0WgWJXbxxv64TIcQKb2/x2GFEX+fGPlRNthH9k8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--shawnn.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CuNKFNd6;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B581B606A326
	for <platform-driver-x86@vger.kernel.org>; Sun,  6 Dec 2026 20:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B581B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--shawnn.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CuNKFNd6
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3507064eec.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 06 Dec 2026 12:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796590744; x=1797195544; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6fO/mXIpHzC17bB6fgfm66cYzgsVX5SPAhdYl+93+Ec=;
        b=CuNKFNd6hKzcTtXuMwcvrk+R1H9qRCeUixfm997KhwiObhRjZUms6ec8VNi/xE0Elq
         KttRulNx+nSf2I8M3Bwr7aNffrwNKLFoXP1o+5P1PPmIhGiGY+7zV4w/NkokZVIXX9K1
         Y/Y8JLrITD6mx5fWJCS9tNV08Ju16N2+Odb9XFAQJcXnKepNhoXItytj0EJouS3M4XIM
         BJjBjY6o0MDTPgYvGwmCAW21qrc7reB50Rheodek5xVw6J+VVEoNKBYTepr9DiX9RjAq
         He8gcLQhhPD95YS7M5hKMtCI82wjihs5kFylIDh7A6+aEvfNuLg9nqQ+YisnQP9oA380
         U48w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590744; x=1797195544;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fO/mXIpHzC17bB6fgfm66cYzgsVX5SPAhdYl+93+Ec=;
        b=czp7aSSUAUmZx2EdZGTXwcbvFGXfMSDKvwERsIBv5ZVyEHd4AUkN6ordCCOudFvyxb
         4nh+aMuNqEHHLe2Dy9DVKA1KA0kTqs47j4+9g9cu5gSB1kr7vNSTw99jBvi3/uQTuv1k
         XL93afx0pQVWZwU0rZMEtVxMdxlh6TGd63m/Zw3nnBAcGIDsEazV8JswxWWZNHiclihu
         KhwroWAf+sn9vkS978tI60PQDxSVU2YsAf0Xje2WNnPAjqnwgUa7nn/N2YQ6COMuQiBy
         6/UV6z6Pwoi+YERLx1KNSBHR5qzU8r7SEaXFxdv0KLbeXwkW/jiW20qoWo/SnLE9dGfG
         2OWg==
X-Forwarded-Encrypted: i=1; AL+hErFKzv5D8izxm2GSh7+5lEKO4DZ6XzQy3BU3ZTKNmC4KYVNzG5h/5QJquHGX2MxdmuoVn+JgBrckh5iapD+web8R6y5a@vger.kernel.org
X-Gm-Message-State: AB4q+uHbo7YsU8WmiOJ8wrLigHY1crmNfwvcvIR/CdcH7L5E9Kezm4Wn
	/E8X/bmpYhzY1a0K1Jhs/GXwqcHHaq/qJGLZasGeqJSf7nFrBRJD7qQaG9cnPJ38PyNHi3PqH9f
	8QQ0wTw==
X-Received: from dyay11.prod.google.com ([2002:a05:693c:62cb:b0:386:a6f6:89d8])
 (user=shawnn job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:9c90:b0:376:b957:bfb
 with SMTP id 5a478bee46e88-3875218d7ecmr13576428eec.17.1796590743431; Sun, 06
 Dec 2026 12:59:03 -0800 (PST)
Date: Sun,  6 Dec 2026 12:59:02 -0800
In-Reply-To: <20261005071610.885801-1-isma.ph@proton.me>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261005071610.885801-1-isma.ph@proton.me>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261206205902.1701491-1-shawnn@google.com>
Subject: Re: [BUG] Lunar Lake: 400 MHz after s2idle; PL1 Tau affects
 reproduction and recovery
From: Shawn Nematbakhsh <shawnn@google.com>
To: isma.ph@proton.me
Cc: linux-pm@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
	rafael@kernel.org, rui.zhang@intel.com, sannnagy@icloud.com, 
	srinivas.pandruvada@linux.intel.com, mario.limonciello@amd.com
Content-Type: text/plain; charset="UTF-8"

I have been running into this for months on my X1 Carbon Gen 13.  This
is a real issue in CPU FW, not the kernel.  The package energy counter
(MSR_PKG_ENERGY_STATUS, 0x611) does not advance while the SoC is in
S0ix.  Within 10 ms of S0ix exit, the energy for the whole time asleep
(45 mW times the S0ix residency) is added to it at once.  The PL1
running average takes that as power drawn in that instant, jumps far
above PL1, and the CPU is throttled until the average decays.

After 9.2 h of s2idle: 1495 J credited, 53 W over the 28 s window
against a 17 W PL1, which results in 35.6 s throttled at 400 MHz.  The
limit trips within milliseconds of exit, a second before the kernel
touches RAPL.

Briefly shrinking the PL1 time window after resume cuts the throttle
duration to 77 ms (tested over an 11.7 h sleep).

Details, data and RFC patches:
https://github.com/snematbakhsh/lunar-lake-s2idle-pl1

Is this known inside Intel?  Would a kernel workaround be welcome?

Thanks,

Shawn
