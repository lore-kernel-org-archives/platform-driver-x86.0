Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720130;
	b=nYFEcTAX/vyC26m0Jiq6IjnKIphTfc6VG62mPYn4Hjqk3Cu2vuhIOq++lV96DGcFqtGX
	 bX40d7ND02D9zP4url/4hSpk+x63Bej5t0mvYYDxm5kh04xtUb9dGjf6JFxo5n1J6FPtP
	 0VUPna+uMneM930yp0jFzxC1el36LXGh1H+qMn4jPkm9tjUK4vSD4rNr5aWALjuD5hg3F
	 J0NmPeVR3LrwiAmk1NK31giILmKmslDlPMi4mld1lY5u+0T9RrFUvhX2RaJZWoHXJqZGv
	 lCbyRGLpGcPZ8PQpnbXQH2zMZNinlDghu2zsBUMGipa8QyyeVYTIDt+LHXcIyUypP2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=2h+mKeI8lDfqA/wKsAXXkSqRbcm0DJHRiwShaOJEBNtNu91B07eW3+FBEOQp4hjMtR+u
	 1Sm2zBTsWjA/v87Dr5EaGaaJkEFoj+48xgi4wi2+kqT/lltTFXSudfieX4YJG4fqT/+fj
	 xS2PzpS24jWTZgi9e7ITEpNSjooji7VoIDBuA1OsgEPmTnvgmyE4bZ5ZsbLl14Pp4xKl9
	 3ithxZhZxSIrMcM4cFjF7tS0uNeXNj3MNl/hpdEdatNdKd0FCkKFeOLhDxz3b+YXpzMO+
	 fT2WXh0Ry2UvKteq0/tP8d0u3Zo5t3xfpzXhrKVZekBvVSKHwTEVGvxGTBUEXUfBtQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64838606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64838606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so5781551eec.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720129; x=1797324929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=q+AwdVHRius8tDAeVKTyjmaYYOGs1/SlmITZMuKKrxG76yuKt+WUEEZpfDyHKFoTlQ
         h8Yz+NfHAX9xHa1lqB9kqZFSh8kulZBHDBNsqfLWRjbuBYc35zwMQbbmW1fnpQXnKg9d
         6darqmRZKdPt/1zg3x6tp2V4bHSGgrghs1ERuMwKpdeMPgfzIb/GtesW4Pri8cPCo9Jm
         +55RpzqkA04J4VAdTm2Q98DC/2sECk4W6jXgVWIDPZnrpQZSPK4oLCwTJhLFRALpPkOf
         9a4BDRXVs3HLydE4lWlS61WXLhjs6VxyzHbAciUJENpycG2hPEypVJd5TtYRYNwoLy32
         BC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720129; x=1797324929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=pJ2/ytCjvRWOmSGTgaYuZ9FsdYElpzdYl+1pFYlqpLwTrSJNR1ZgIAksTnecMZyG1x
         2WyVGEmrqftJvPQ5B6p0fRsIS/lEP2dIHLb4U9t1KTNE7cmUQni6AUm0onhMkOTUKLR/
         okzhJ/JPx3UBU6U5PL55Ytv9m1vb8XRNSB24df5SQ1blz9iS2kpRLxP/pH2SAEG5HMbY
         Wvm7Y9XB+TYoxAYOMUWI51/5/wbVAzqYC8VfeBhdfqutsewGiGl+d/dyLrD9MZEPHhxq
         rCjFj9pmHwuMiZKDpeRaM1RTKcHZJZ6d7OCO5iQvVTbW0K8WFCowlFiTsyWsHaC/m4Af
         Soxw==
X-Forwarded-Encrypted: i=1; AL+hErGuwUFM4VAUKyWfZNP0p7r2B6QViH4Qbwx4mp+6ZjNDiVJRZJ/YM/IVb5k0QDTYY5PYOH+ZZfI9bcNDAn36sb3YpMzD@vger.kernel.org
X-Gm-Message-State: AB4q+uGMIbw298MIJX71ikOIoeZjOUG1TnsgznUrUqmuyHcpdLyQc4J5
	IKP/n9MJNL+Wh210YhTUM55fafOoaOXGL7jpTsgpG7IRsT3u03utJek=
X-Gm-Gg: AZFdTZe4Tdemo0m3AbUPZ5HQWxPfrFA0qJrMFNUuDnX5PfR6mW2e3jBLY7u2h3xj8uR
	nDVbr6cOnzKEVUTx1mF54Ejx2ZY2y12UHc97DsVYaiRqRc21i9u/ofhNSMSY37WXTA/GJBCLlf7
	qK8yWG2MLHeKmKA3odJfdtcdm63xO80pdJte0dYxVzx0O0ZSVhRQv/Nswl97VGvC19/+j+pY9HZ
	FLuP/z2Abz/bxdeGnT60FbwsnG2aE8/ub0YFGfmzIy2Wv5mG4RLILDSDsPrX23WvFE5ZEeJwK1e
	cdts+rzuWRxcc8qSnCT2jw1aInd/yh/rZyczxwTTbvEGzuRQjCNHLyf50fkYTT8quJWB93FK+zX
	HM/97/o7e9am73EWl1/jw0YS9Og/d4xWo5qQfWyDDbqtnpPz/f7xwLnw7G1KJmAHIK9YwJ6OFgi
	2cn+u9J6Xrsn4guZ5Zn64inJMETT/sa174r5MABCd6ByuPjm3CDgyeQh/CMJfPx+ZnWSPPPS63N
	IOyxug14fwPNXX0ogkYsSyrL8JX3rKshLEbHWv1uW08EEO0Dlm7hISZUhca9pXYPcNFbXeszn7E
	fewoVK8CgZUF8cpaqf8EvExuCN/Kye2YnPkeR6mL5doaLCt1IXejoyY5nx+wIDlYXQ==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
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
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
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
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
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

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
