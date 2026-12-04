Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413312;
	b=5fz0a6Uve7dAnOGBTGSodjHEcNjFOCfrMHMZ8R/1axzijzhngCE05iM8UTE8f15v1QMA
	 BwL7hArSsQiW1/R+dzcusYTD+hm9jVM7iQVrt38C028+rI5W1lZaO/KUTEGEvcBuOzhKa
	 4Nz1EwijgExsRXXbZ4/uHE23ALnZ9RiTTJa0CriCD24bJ1GGlimqG+HI77VwwO7qnSN2i
	 qj1h3Uw2Hl24uQbWSKE7yVOqw5GxxRL0DLi29xRWdUFz7FoNk7T7YA104nVVFX54kQXXE
	 EGi2lp1mndYMYEgtRUldncVU2ypSeYZ2bMb+dNTRY5/JaynKZZcWo5aLJoYOEUjosEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
	b=WQhrzQ5cqD9LJSj0QuNA/VSewIpVTjbfM0LOQR6tEddWnHfXf0eurkdnU55CdFsU8DJT
	 K9p1BNUvFxu9CCTe+mwyGq3RSxIU2WChvHgZCXCHADIOR5Mmpr6T+FsK/+l1r1qLYe/9s
	 WE0moA5axn3St/4BnvXecBT5vkj/AGvvdxo40WwP/x/a7uOPDrdHHpGHfezPKxQrGOVGJ
	 4qu6LmXTQ75i+VbmcWMxbKi12tcVYJzS1VUSHAooWObxrC+0oTTNKGi6lR+eKOMWT5Za1
	 ir5Ozo71SV8lZ850D/7E5HVYYZCj5IUMqgyvCmExKAzUdAfTWRWUCJCXehB4NX2klHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWd211ZT;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42F2606A6BC
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 19:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42F2606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWd211ZT
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so2632993eec.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 04 Dec 2026 11:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413311; x=1797018111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=kWd211ZTZNhLNH01DnxYglg3TnM1/RVqNkETtu6/WxmzSnH1KJTLczs6zbQdCnrWDg
         jHKn30D2EBFdw3BLw3ztN9PewjAuhRAxZ65IZwOghBEdNSZEBupp8o2YFra6amXOppvI
         2meHyPYmYmMyF0p7yPm9s+0u0YDz/OAdFHTGPn12HURKXF/B8fqZjgzCBMqj9dZtO3dG
         AQNnaTxxdtzIAGU+8NdW21ZTelBaSL6ridBVIxRjKkssseKrQf6Mtss31Hgq/g4cmtYB
         wiI3UPDAI+CM1Fe+BDjA5QGYF5TzHc34E7vhouL5yBLd9CsWPQ5ID7kSSHUgLv6/XyFQ
         XdBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413311; x=1797018111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=LijZ9F31M3NFzh17Q98V2nK7Uj/NIVkRN0o0JvyCHym71OF8T/1uDi3OFCcgApgnea
         h3205VLg+uWkIW3BwQAZb70mimRRZ6xTx54eo6rRnO7N37ahhe7aHtSYYobri9EVLwf0
         l8MDauxeomN+6nKW7KESlXG52ecH7s92EPOPBj5kIF74sRPczMMYuIExsHyj0t2shNUf
         L4o5icoHWXUJfYRbiOAio6LCgj5T514DLnwh2VwGdFojXhiKP+jP/RYYvp73eCGIG01i
         R/mVF1PyU0xNnovFRA8YHKeT1KTyQLyN7fSTEKz0GZQehhRpz8R+d0FXuD9DQAwJb4s4
         KC/g==
X-Forwarded-Encrypted: i=1; AL+hErHCEED7PcsrkRSMEWknqv3ico+g8LRkRT6tE6osNe6kUEhuU1D8CylDgxQptZOxP5Zr55yrVyMi6UhN7mmSPTrkaQHs@vger.kernel.org
X-Gm-Message-State: AB4q+uFfaFQFxT1g+osZMGbDrn2VVGACQIMzkZl/7Ba/o16fo32X2B90
	dRnxgUbrxHosXbmB7NAJdW+AoAc/JzxW4oPjPtLoMU9jKpWtO3H0HrMFcr9o
X-Gm-Gg: AZFdTZdrf5w+U14vgyeDSKOZ/yOaizDxoECSNJeh1QrBQEPT7qMGkl+rEoB6c8Qkd8z
	e2x68Z1+Tu8s3RQ4R1lwurIXF48/W+kE7kuNwkY1rS1lc/ocfHgHKyTLqmmW/WPRW5J3ftZy5Og
	I8gJNPgxjs+eDkhkcekGtJ1E1SR6ufygbzi3Xfba9IKnXh5scyJe/lAqO0FJr+R/fiXlrSXbkHj
	am1x0FKEGVQHQGVS473STIOXhPT6X05YebqbPCAp3e7PEgqlcTeUSZhr+vv8w4lRQWaicWcvn84
	1lWT7N+/QVAWYjMIoFa41vlT2Nq9v6uFXLxSy6JPLU8VrLuT54cEYxePmhWd1DDbUeRFhz04A5L
	q08mYUGse34pe6W5nPkH7601Z3J7avbL385Y6pnk3RjMKt44wkWd8oPnLs+Xkjc3vIdnBLj5d6c
	H4svZjt1hyDym2uv9tB0+WeLwLLIxLZJIP09QrY1HAKKBdmPydpD0eQYzl+3skLl6cnwSJcDmZk
	+sXrKb+syjtW4nfvRaSXN4ipXpI0b85INfOXQmzAxSscvFw0QIreF6MRyaco6+fTniba21IgozF
	iMZfRvHRFmSwi2XShcFQH/Y3otDG8oXL1fjuvgfmH3LhTCzWdRjpB+bBeLtQaw==
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr2964192eec.11.1796413310765;
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm10733124eec.8.2026.12.04.11.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: k@chaosmail.tech
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dev@deq.rocks,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 10/14] power/supply: add support for x86 macs in macsmc-power
Date: Fri,  4 Dec 2026 14:41:35 -0500
Message-ID: <20261204194135.2846-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
References: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> I do not see a dependency on CONFIG_ACPI. And it should not have one
> anyway, AS does not need ACPI.

I agree that AS does not require ACPI for anything but
Intel macs require it for adapter interrupts so i will
just guard it using CONFIG_MACSMC_ACPI.

> Is Apple actually using every single one of those formats?

Yes, most of these formats are used by very old Intel Macs (pre-2015).

