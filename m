Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413410;
	b=ORCPZW+0xd4UAf2ppfSfaskHWbJluB4nZDtpODJmaaEfoAH9JGWGI8ztRQPFFhJ3Fl8O
	 1f6RBfivPj9hxrj1tOqto/1rZeZbV8UrPiKvib7sK/7ruih307RQu90tHwgoJMSRnRBjN
	 M6J+gNj5wef2yjxWqHsSneK5LEiEDvpNKy13jW6y9p7Wuo3x0iqE6OloSvZdpG+wyKQMl
	 zRFAeMeN/paKvStUalDD6QlpXoq2IiGUgQ8H2FMmOJUHSBaF3Mz3t5A3VD98m7a9BdQM7
	 kCe7UFQMNlGb4DSfeIajdPLR3ZdG+J8T5cOG34INv9qboFkREAagxg3JRuNqArkVRag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
	b=y8asDXL8AjIVMT0rs65eDLRCLABOsqSc65BlkjAtT8ID5yVNhbp05rfAoLd/NXNcrhmd
	 jXcvyapJ57in4N+hyW2/snsvZ+fJ+LsDWCULXBqXiEO2aHd3UC0PG3LsthOU2AoMC6Y+z
	 +oM3xA+aefuL/LRR5dZI3cL3ULAtJGdtACDNJHg1vOhh8Xxn/Tk8nSnuZSZIUduRS0vLk
	 WjIiX5jt2KSHc1bYvabQufOvtUQMZ8/+/7DD6BQuFkMKjQ0MvC/ORGl54CUHvBqJ7Z/ha
	 PGjMO5ojjN+fG5SSk9MITMjpdt9LkosPJ6pEsdgOt3t0dYUpZ6l+poumhTnLxH7P8bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662C5606A6A6
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 19:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662C5606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387504e1934so1426257eec.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 04 Dec 2026 11:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413409; x=1797018209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=ithMdBLgBAR3TF9o6KXo6ZfgtMjr9gj0xsWHYBY9Fkwxf+mVTl2hbcoGhdKzamaMSY
         Iakq7YeDiSXgcngW3CNyTrBB7EnCI5V4ku55sNfdenT2H0TWJSIOkHYjW2VTWX8zRBbm
         /oS58sOTe3SKoBMbqfZLwektO6Vng0OweXkn5wRp0ajPF6ohpG57NrfthvV3ETfWDbrs
         gAG/Trq9IMYyaomsNsqs/PhnidepmC5os5RFAkbEW8+bAjWfGq+4OjfHrVcxXkEEsPaR
         KABM7HqoqigdYMXHJ/gDHZDHiBwSVyV4SpUrqie52wmzEV5VykqeS/mFY49Stec8Uavk
         7DRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413409; x=1797018209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=OaKJH93B/s4221fg9BkE9WxqEwGaHdc4jchDi5z7c7P2IrO15J66UFH0lt3mlL+J46
         a7x+BWo35VXotb81hViHnHfFasgrfX7RcRiKQqr+NVpKZT93xIvWj2fyNjuKfvYl+wan
         Gpfj9pyP2Bk8jwwKfa6AevwL/5ioOwqDUIms3gUzCg/R+M8MZVxW1JPKFJELitssu2IT
         sfWOeusSpvqc/wjgSPzWgGUnFR6j6um52WN+VYyDmX1zWUSLr0cWmmq/maeM7kw98N5J
         a9LozbbZuvhWdvzuPTtlgvzJEQjGDhanRhL4O1BplWrpN5sSjp8zR/EgZ++aJDqBVbg+
         VXUw==
X-Forwarded-Encrypted: i=1; AL+hErEnL6FsCCGZCt+eIFESDhk0HUXKetRT1ooMM5SbJouFXyhqTV3aokIpQeQ7vGa+uXo9o2f1MsMDiEEcroN/2iQjIvUj@vger.kernel.org
X-Gm-Message-State: AB4q+uHGbcBxB20B+e4DDZ1qlNnz+uTMP85iKL5B4QRWGP1Uu/mWWeRQ
	5fqDS4j//BKkxwIyYlRLPU2j4PIGyW/GtRM3fRwEQuyIklW7f6DDNig=
X-Gm-Gg: AZFdTZcs4R2yzUEggM1osAzlDa5Pv7qO2XYWkCI1BPq6cWno56CNsPoWdhC5ayUicpF
	kaDvKJjcYtTWAbS+Nd+2jFt/GxXzDOAk7MLamsYkujP97UGMdxF8EY6BnXEg16pEYAoDqMdA5Mt
	QL/+u9188JAovzz+jAQFy1VY/4OSIyFSuV8EVWVIwtWlnDjBf0P5f406uI6vlxJ6BBDb5aUlasH
	OODoYbsfYUYb+P8tkUDs9RsbRjisMCDAD/CQAW+ZqJ1iejjUXsWDj5dW0zLjmAwhMjpQPIABRwB
	XjF01limrTh3K/9ivpcT2HCjGY+q4O1iYvqzwWNHspRX72s3CpxEj2rUdPXXDTXtKrtE7MpA/sq
	PCGVLZsetXP2cG/BIa2OpfiD3pFJoZ25dhdsTb2bHX7V8MOi+UhzuG9GUsOnnKwi1yRPrZlRORi
	OXRW2qP8NcNwzkTVyUnoSO1/VvJzno/gfTU20epEHxrSKnEIkNRib7MSrrlbKbDBygUjnCvJSwH
	/YdGfI5QrvmiI+cTcqCJt9hhixbgV98QmcCkvztWK2uTznmV47dDprGmpWppDNBgJOPFHmoDzVP
	WjEYML9TCEK4VCTs4f2CPkm692n9c3VmfVYWChPASDM7t4VKgWWKzyZ5jfkTVw==
X-Received: by 2002:a05:7300:dc14:b0:386:d917:8d8a with SMTP id 5a478bee46e88-3875219719emr3538675eec.27.1796413409302;
        Fri, 04 Dec 2026 11:43:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm15679300eec.18.2026.12.04.11.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:43:28 -0800 (PST)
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
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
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
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 14/14] mfd/macsmc: add ioctl to access smc keys
Date: Fri,  4 Dec 2026 14:43:13 -0500
Message-ID: <20261204194313.2874-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
References: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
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

> This needs a key whitelist too, AS has read-sensitive keys.

If thats the case, i will just disable reading for AS, or if you can provide
the keys that are read-sensitive i can add a whitelist.

