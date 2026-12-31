Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798735013;
	b=38lDvaf9Gs1UN6uh9bbxU5RMlT3oqN6TwFbVuoJ2X4EeWH4g9h54Vx4RScXDlKfjJY8S
	 RD18NEN/ICJtCL526/XPqRDQ2PlFxrAVH6kS/KxZZK0eNdSATzvEWBXdwF6LRiRqExr2d
	 1fuBSi8z8vYm6IF37TXWXcLFfWFk5i8Kto/Vxk8KSjBr/syre42SmD1h0sRKtLxXokpEt
	 4eq3ytv4dWvMEpIgbRG2RpFeVQ8Y4ByoEf2/M/TFePJ2jTYTnfq3m2N0tNKEYktXRA/jL
	 BhRLpOwyd2mzyXk1RCqYLsMyMbTdqIvtwUNei3ccR3+M9yYqZE3pPSo1jHsYoUT+LFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cnl8VnqnvikHxBlcBww2Ga46A9LC0UFeoLTNbqd8XBI=;
	b=lQA7we3dY85eezzFYmFBDtHK4PYVuXL4Fzf8YrU5/FILkvHSZz098t3fMHuFL2MNaYZi
	 6B6v9L64QZczZGnOUYULTxlA0aa4YyH3mnyvbXmJilBvkrtZldp+AZ1C/eAkenlLtljF9
	 HC0VyEO79iWEEjGGOZxrm8DwwsgMhj5rgDSCzb1T/+2x8jE/MQPmshT8NiTBb6Qj52uF3
	 pZLiRi53E8x074fmUR5Kr9/Hnvu5hytfZw9xl6Kolt6eKR9tMgkHf6m5DH3OVHqsiH54n
	 mqpt0XkDU+BzTHvUSgyvKx+cS8eWZGigzb7xhespSaVvy4+UYRqguaFUJ2AZGW/fo2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kfZlzPz9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.67
Received: from mail-dl1-f67.google.com (mail-dl1-f67.google.com [74.125.82.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38BE606A31F
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 16:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kfZlzPz9
Received: by mail-dl1-f67.google.com with SMTP id a92af1059eb24-1c00498b978so4756257c88.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 08:36:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798735012; cv=none;
        d=google.com; s=arc-20260327;
        b=ppqoLIOrzDvnkMp5MMUq0njlUlpprptclZ5S9MvWNxZI/oECx2BWxR+XT2ZbPr0tew
         RMDEcOvJNFXkiRn4dKAK/7EPqoYAP/XmfNRMG14sHHlZeIn9wxgPCMLXEjNJh4SBs5tc
         Tymh59RzaGTcp609c/lSnKvObLDOdX7tM19O2G1lBdl99RM1DE97g95GpX3XGJYy6clJ
         LCjixj/q5hA6AnNIrfn9Fe+MkTGIF3VpMaAz21HkPmwOuw4BgJ9C6f9olomKuHdzCKpD
         QDI4a4a/xxrqwHNVYGIPOGG1q9ITk97ZZmEUsrCE8xWx28kqeUBIHO4sK1b77Bfo+Ord
         GILg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=cnl8VnqnvikHxBlcBww2Ga46A9LC0UFeoLTNbqd8XBI=;
        fh=MiZ88J7sJFNBdM4DhY3b3Riz2JGZvhUIN+VOYZB8Y48=;
        b=k8+RZqb5N7yl9ClcutauMF2+4cur1Q9Qy5GgYFs/VGr6hSQIaFvwMhKIz7Frl0ad1t
         4k4bSPQc5qrudKeIVFTMo/TCpx0k0l+eqlFVJ+pg9Xg7Jyou9h2J7yKKAiEbCplnqBBX
         w9ZfWig61ike8f56ZqrQBlIUIMofqHOuGJUlgS6LRYPIbzlMuBcqnbYwW6Unn2SI9k8d
         iE9J6I5WEeK/yiY4RoK89QHMaalpEqCDvP/P1SGPrBUodR87Y7Buh+ftpCpn1sGxnJyp
         skiBHc/GTaIUNPLDwVeKGattBD69Y3QcOiDpwJObe4VZ0vhCBP47zuXJB2oPgNOftXm0
         YgGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798735012; x=1799339812; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cnl8VnqnvikHxBlcBww2Ga46A9LC0UFeoLTNbqd8XBI=;
        b=kfZlzPz9R3Xculvm2V6bVUMAtj8CnJQGNzQk8hnUYORdiB+Z34yW1UuGWjvJBpeowl
         3ZpR4BVVJFH08266aKTMCdmf19Zr1CZMy+YCdlUiCk+9Bq+vtwfuhCzw0Gy2nUoNaj+P
         ACmTpdFTv1PlF6xkMUBR2jmG2UUqKVIjfaHSxfVWQjuHriGZHYtsdMWEfbS7JKkC6JaI
         v8mJeRqaGrkF8xpqfVgVn/gOob75CqAzO7bmevBcNbY60DRwoNd0EdgOcYyMEx1jDBI9
         qrU5qNoREr6S0/s2MDq8tsWUXEIKRoSFQ9Rl9JVQwSk35saQHB0J+ZzWfMARWbOOSqYL
         X6DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735012; x=1799339812;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cnl8VnqnvikHxBlcBww2Ga46A9LC0UFeoLTNbqd8XBI=;
        b=rp2yW0M1l/2Ge7wuYPrTzYE5ArxAsYxOM4kx0eQY0aYwVsG84dRGTIyr+tpAC2JOKv
         Wqj3wTCWPvZGVWJsiZGT/IpWmEUSuLThjdzOePtlj837EugeiJVDJ+Yfhp7NN23uuuRS
         PYNlUTiYhK4oWAgATQOG/D4GDBp55SABC/W51xOB9QvvWorDBilIx6TiOGb/2VhfGtNH
         txHWNdMoP2S58XnKYek8IFJrT6EUae1i0KF0L3VsICh0omDT6ig+9nh7W0QjiuNeDaTg
         ikY3+cLI583v6GmjH6ztf1jStnSSalDQwOjduIhlotvVHrMo6M5WYn9jZ8akO6yIt1hK
         zctQ==
X-Forwarded-Encrypted: i=1; AL+hErFvMytaBSOEKJl68WO/ppgwJG9+1qAjnIodAs1ubpVk4gnIcPYPXFn1imv4sM41cC1+5yAvetadwifPPt1G8Nprz17q@vger.kernel.org
X-Gm-Message-State: AB4q+uHkTQ1k61xyzPg72X0v+YuI7U0NIz65rnbwxmTMnDXtY8CT6PH1
	cQSH8m0fO89OZqEGSmhfKDBPx9mOMUVEhU0fOhapgMquQxzDs1ETf0IsPuRx9YXxXUkeNdtAQtE
	6kDflaYGwYNndyZWdqFSqQnU8b8gKhg4=
X-Gm-Gg: AZFdTZf1YlqPPPyRDb0ZztntFENjd/7bD88TyuY1khkz3XKijHXEheevV2Yp6InKeg+
	lqbVR9H88DFNMm/U1oVWYv6lIalqd6SoykNLdK5u2S39LYk+UKRmM63H/NkIdvH7+zjJifoBhPH
	z04YNMUufisM2hQLCulYrsEK5m4ndUhZitx36+tyllw6Tt9+u8i7u/C/hmWcR7+N+EmrxcULW+4
	P3D9RwfV1nLxlujWTldGThkN6v/B9h9wfnLgCkqtgwIE56W+7Ba8JyTmhS6Z8NFc67/mSe9h+dM
	iIYQ21Cn/dTERivqumgZToOKjI7deUwVerzeWwc+sj7YB7r69LkxB2AXYLX/d/IeZKfO5XoEjpb
	ZWtztl+bKpe25DTbNieFTbnfcuc/7ybS5qs3NmmK16GTDte6R8O1sL0fgy7k=
X-Received: by 2002:a05:701a:cbc1:20b0:1b7:81c7:6200 with SMTP id
 a92af1059eb24-1c8b6996d06mr31162509c88.10.1798735011605; Thu, 31 Dec 2026
 08:36:51 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 08:36:51 -0800
In-Reply-To: <azJnOtPezhqsccjW@qby-laptop>
References: <20261228-b4-bitland-mifs-tm2424-v3-0-84f407de38f5@gmail.com> <azJnOtPezhqsccjW@qby-laptop>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: wu qianyou <qianywu@gmail.com>
Date: Thu, 31 Dec 2026 08:36:51 -0800
X-Gm-Features: Aa3M54rn_NxqrdR3qHbh7pwW7OBJzRvFXcRsKtZpFAK_HqlCsacIIIy4HCD2Xcc
Message-ID: <CAFJmquA424ConQZfFOAy+pNsS=au6Ry=MTYSDTJUKgZg7RH10w@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] platform/x86: bitland-mifs-wmi: Add Xiaomi TM2424
 feature support
To: Mingyou Chen <qby140326@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, Chris <chris@miget.com>, 
	bozhenpeng93@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Mingyou,

Thanks a lot for reviewing v3 and for the Reviewed-by!

Merging Bozhen's feature-flag patch first and rebasing this series on
top of it works completely fine for me -- happy to rebase once the
platform/x86 maintainers decide the merge order (and coordinate with
LTSlw's TM2425 feedback on patch 2/3 as well).

Best regards,
Qianyou Wu
