Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598123;
	b=ft1/IfovcPC5DepKirRGYF61UPhS+pkKIbcBBlBT1yYhQnHN6X/8TDFV6C69f/uwYBFj
	 iz/NAOnf11ZNwct3zfMdS7fmczOOHNW9Y6KB4EkM060GO1Wnz31buhxrkHiaRekZWhsfj
	 c+G9OOz0AfUVgMPfCqiblWrRGPLLzhtPTxutz9ojJJhL31V3fzVi9JBT4xnzcj7vvJAW0
	 m+Tm9orDHZTrdotvW844Ed3TrIIojEAqnOIT7vchLApiWbeKYywYBAbehwzdQNrdZklFx
	 iC6Bf9dIJMCLiO8NEvtxaJNcRWaVDn6lACSDBZcPd0qOImOy8ZPaBE+m5VQ+6vvaXaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Mozilla-Identity-Key:
	 X-Mozilla-Account-Key;
	bh=sYMMAe2OTsZIFt55P3i+3JGprT74d6d0CmDR2KNr15o=;
	b=P7I2caeqbp4dXnf66rMnU446Iru6+H8JaoersXKO4bmAllj4Akxs6G8IabYEMXv5gXnT
	 ae+uQchTy0vrq9hstb63TQqaVDHPyBblEKWMJqIDu31CAWNDHTIB358EWgjvkHVTXM9Ir
	 poMPYNvPZv9vV6LxVMUjTwQu6Pxp9SKIp3k72WudQiII4llwA69uGreVuaXxB6na3uNb4
	 K3l1xQ30AnQYwja5+WBMQrznIeFWnD3UlJuoLLyh6ecIkQWqyacJ+5DtVYu6a1G/8LX6G
	 Vr316CcIOW0cingdubc/52LmJBs0T0+9ykRZc+oy4+hkzt6ZDBQSaDY30pu2+LCCmxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BChrScDG;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF49F606A31F
	for <platform-driver-x86@vger.kernel.org>; Sun,  6 Dec 2026 23:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF49F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BChrScDG
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so6256991c88.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 06 Dec 2026 15:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796598122; x=1797202922; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYMMAe2OTsZIFt55P3i+3JGprT74d6d0CmDR2KNr15o=;
        b=BChrScDGUyrP/R0yYTDHGHsmJPazW/sK2iOJW2pggVng3TJWSJ95R/IpyW1f8MX5hQ
         yuU8n4cRsjP5V7QFwF3bGSHKVxxMwnzL/lQ0Bgtaq0TW+Vc7Eqgaw+I8pxlflVY7zKTo
         bBPTB+nI3qhbkceAojGQ/5UPHIMJElWKK+r4Ww8zFagOj0xv/McuVaUfdOfVbbj9aau8
         F95QlVo3HVuiWokA/rSSvKy2xNPsNqUG17MC8hrcH+3huxek7Pw/BXrMz28zAzvNks/Y
         1ww/CBQWwE4h/kNTv5czd7y5q3zCs0nNY8tHEBy0kemrNSBkaOGReN+WQWSGyTBHH/XX
         sSEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598122; x=1797202922;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sYMMAe2OTsZIFt55P3i+3JGprT74d6d0CmDR2KNr15o=;
        b=sAdX2rw/r4T8wA7QgXWwCqCqXndKrFABK93YcwOSv+prYdffKmjvzPgOPxA9fl107m
         lD5YkbGEQJQ7B7VCvO+ViJi1FWKC9bqD+wdp4j6SKhcXLCnW7m7VxRAomdr+/aexNmg8
         p2Exar6t/YwvFy+lGn5eqwofTFJ14G9xXU60y8V3QR5xZv+hUFMJElWXCgcvPkN14JCo
         AZa6NEYigCZfL3trKcgLw6s7d3+woDiAmyqlcyx6bAMaRakiTUtf2PxYhKDuwI4dP32s
         WT9MFjVBWnP4iOZ9qtuj45wsSWe84i8HC3Wbq/5s0kSRehmjukF+U5gIMTEOkBoeY9oK
         hRQw==
X-Forwarded-Encrypted: i=1; AL+hErEqNjG4Umi7JId/RU2V6WBTO7046Jca72GVpNjjO2wCNjsOeJjBv3APEf6nL3dwQbS4BRI1/rhhmOjyf+9Fw29gva1F@vger.kernel.org
X-Gm-Message-State: APuU4Z9zqCkfoTj0hiq9DNWfq0VYYGPJ5r+1Zae+A+h8k/WWxsqkkEfl
	wF/mM7W3zP4Fqv4c+n64e9xEbkxIvC7ryrI9+bx8P/QI1Q09jAVZujVz
X-Gm-Gg: AZFdTZdyuffY0QV0Ng7yB7qcFqlL16vCzx4ieise2yl32kITZmr8wIVM+nkO7X8qvV5
	79INdYQP68nGwiiSWz8oVo/u8DZnHLk5nEnzHzlfP5V8a45xYPaBOUVmocehH/BOhOGMRR5iqhD
	cdAVvn1EXfxQ20dhAoM2rHr+sZ/KbwKOqIKzXeCPGYGOQ2Pt8kQnjkwMKrQbCl9ya4aa5X5efD7
	H/apna2HumxPXxBB5UpnusDXvATutTOfUoz+30GhdS7EhdvDnLVAiz2gTICo7bwN5g6xJZA/TX2
	p9r2CIg+nxU/oGAymZTtedy0QOUBQT0I8kE05MXGKfe76mykzsuRUBPaagSQZ0K9vvtpj6EFKi4
	kdaYywbv8hyQpf0yTYzk7Mr/85+903eufLL/Ng2M0kpG+L/1V9ML0M6iSFfE5fcTTdhTsCv1B+P
	khon81Wd3nQwKCuKYHhQ3bnKu8Q8Tdcm7OaBXoMwOTIPwXxmFY78z9fyLlqQz6mGkwX+7SQa3zA
	r+CsXrXRLv1r1+Wusk8Pzhnn+kusZyaHIGf5LhgBDT+t9tFsFs6AFQ3hMA0APPQatx2xQoav/+N
	tqHucfTCS1H4hNJ07yRcOaFJwDttyuR0tHa6wHozM8h64S6DUH+nk2frAKugKmBw7ze/NI5rJwc
	E7l2yK551yA==
X-Received: by 2002:a05:7022:7f0e:b0:1b3:b3de:9232 with SMTP id a92af1059eb24-1b5d70ccbdcmr8339329c88.9.1796598121943;
        Sun, 06 Dec 2026 15:02:01 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:e468:4155:5271:1f1f? ([2607:f598:b3da:290:e468:4155:5271:1f1f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm29302439c88.9.2026.12.06.15.02.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 15:02:01 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT
Date: Sun, 06 Dec 2026 14:57:28 -0800
Message-ID: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mozilla-Identity-Key: id1
X-Mozilla-Account-Key: account1

I'm resending just the cover letter to fix the threading. Thunderbird
changed its Message-ID on send; patches 1/4 to 4/4 are unchanged.
