Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640276;
	b=u6m2mwBnE9HJQOeysEK6K+Q0WMgcuMX9O7FJw9D9muqfb/Fmu+s/XWob4Bx9+tFsnKSq
	 J0+vUcV4Q8shMo0WiVp4vqwOQg8ZGs41i3bJvD41L+RVURYgZIaZW+JPQdfDl0omovH39
	 +zHWiO/CD9bQVNJgLteBL1ZMmHTIvG+im0nrCInD4lbFeqUwcJtcsCKuwsADZsi0peYSM
	 IOQWFV6peBa8Pl244X5oR2uzYz/XB6YV8+10vYMIP2E5m87Xb6HzJuq5miVmz6ENMNmcs
	 hmhJahKOuzbNGKWRs1+cyY4LrJ6x5DEIzV1MEHIouWgvkEFWHsd5542QJWARxXmc8MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L7yM92xrGLjZZ9SFaESwW0FU4bOBsTVv6ChAGOHsg9I=;
	b=UIia/0th68gk9/yWJQij7hXWVL6rTQA/to+CD87iHUrPDb3NSrfzlVNbsdGYkQyLdm9F
	 BqTx93WrxKMY9cb46yqrhX+W8guGPTLqQGEFrqwdMoei+2CVe3UbE/W3nOKq6KRdDxzVK
	 2sYsJS9AL9Zz6dOse9lyBdSwn2PcVZNv2CdDw1gYGehq0SuZ+t1/N6EfXK1AieRvNL6Yo
	 WGfnHwK3AVPmXHChsIsWvP1UKLACtIqO+F81wWnSqg84zRGKR+lGJ1WS1iV3UYqmbzz3f
	 1/9byYEPIbeMdwZq2lmqC28F+UrxQZaGPkRNlN2hwpVpJRHyYWow6KEEyTWuZiy7qrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7ekgFmq;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066F5606A32D
	for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 00:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 066F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7ekgFmq
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38692f62b22so4625573eec.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 16:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797640275; x=1798245075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L7yM92xrGLjZZ9SFaESwW0FU4bOBsTVv6ChAGOHsg9I=;
        b=B7ekgFmqOC8+qjnGL50IkLPVAFQmrigcxwtiGEIRUL8zD5z+inB/3LyeI+/XfjVwhW
         7KTY3us+NZV5CdRq0ix9itWd6alzr4kYJ6WM8knezL1wIdHiGEfCKPmHbcQltCLw3vd3
         a0vIHxoEdZp7d6CBNH8ycfGPsm7+lzDR1KCY+eZoGSIESiAcBzFTBidm9cVHYED1g9AK
         1I8IhGOQabSHHvDseQsjezyOjOuvfokvwp/y284wFrPq6HGkxZAPeosDnNTQKCkpw7Uk
         UTmCd20AVxpciKhr5I+NHzZaDf7l64+kHUUhySFrjDIDGyPwm1TolntrP1PV++ggkFli
         0QJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640275; x=1798245075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L7yM92xrGLjZZ9SFaESwW0FU4bOBsTVv6ChAGOHsg9I=;
        b=piJmdaoVbpCvcBO4NeVZBF7KAUTvvxyDt9BN9YhPe9KKzk67LPjsy8nTiZLiYcRj02
         +lCTNglUVg2RBsndP9YmzSXUixq+TC0kHXLRM3jlXJy+U26tsjLNkLxUfN3MomL/Ybxw
         azR5eqWBs6+g2fvv5RPYgAieDcl7uUF7VfG8kpmCXLjOoVWIpMQAWDlu+fAnH0lptzy0
         PJtUsNeIVmuNpEQ0N/qsCDwIjCdwI3VmtLtS+iC2XUZ0WWT4ok5VIoT0Gzp2yovJUWR5
         cmOHyWzVq47PcX5t72RZZYb/v44BKwX5jZcTFG4eyehBtokIM0ZscQyTWeeM8wAooutE
         GwVQ==
X-Forwarded-Encrypted: i=1; AL+hErGmFwb2MM73uwi9GvTTa/K2MMvORDxoI+GP4bZ7JYX9qx4i/CLs3Hw0F4GBXPesLR9gf3AwkY0x3rsSrWuCOpt1vaSH@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ1WqlIbm/+G0Rix4DCWacu5pMUvaTFTNGSDXVwx4QZ8rz4RN7
	TRqJPohTgp/FXTt+GrAlgZZuREUk4FjesDpghOnUbTM69828PkbKPYoKQ5xJsg==
X-Gm-Gg: AZFdTZdzdFuqxatz30VsmC5wDXBZgN1zdAh0386ezSDt0HK4sgAwvWmKgfTG2ac8H4W
	npoU5Uhlb7CgaKO/av7GREmQs1c7YLeUpS91uM9L+1eVYzn5fAKacClHizwt2yF2blR1w7yXju6
	hjKA/zxGQxfSx29DwHakzlEiuqSvGAI4ZZtWGMPkCOulZ9sfHOUjyG7Q7TwTNz+8fAo31ovNcTm
	c8GT2jpSo9R+bWnxXFI3QFUicOM4UQC47Rwo8g2w2TcEIPvV6XlrVgB58z/I597j3GLrmEJ1JDF
	0AKiBwL2ryMA6Pnz0nfY79NlkmnFmq5qYfKBMGSzMEi3F/5TelQkMzBZeabP5+mIi0p2ULOGaU3
	wYSpmLmLAKXaPqg8xt+DYj1l/RETSMB9UPETgx//NUTr/RO4LEdP1uLuiNbkXCbFCFyT3hbDZbR
	1/XdkWny/euLLvja4S2tlfAVH9L//0xNF1+YrANwApG7YBiG6zPzaXMXpTX6bdVwOFULmNIfJay
	2wVdou/2SVkz2S4568T95qvWZ7CJIEJjKvtfTuDEiQKkBJE1rrMUzagdaeYLOfcSsSHTfbsuxTO
	DPGLCY54ioAmZjaV9RRbPjL8McWfOUOqKoTF+yH9Goctgx7BKIF2ooCQoLMd5Wyjllij7BIOCdE
	=
X-Received: by 2002:a05:7300:3b1f:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38a9a0878e0mr302528eec.21.1797640275096;
        Fri, 18 Dec 2026 16:31:15 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:100c:59c0:6ebb:87f6:2351:42c9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm493529eec.18.2026.12.18.16.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:31:14 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v3 0/2] platform/x86: hp-wmi: fix power limit failure and introduce board specific quirks Victus 15-fb0xxx (8A3D)
Date: Sat, 19 Dec 2026 05:59:02 +0530
Message-ID: <20261219002904.13466-1-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217211602.24441-1-nonameblank007@gmail.com>
References: <20261217211602.24441-1-nonameblank007@gmail.com>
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

v3 changes:
- reflow, fix grammar and error log explanation in commit msg on ilpo's 
feedback ("platform/x86: hp-wmi: fix power limit failure for Victus 
 15-fb0xxx (8A3D)")

v2 changes:
- drop dedicated victus_s_set_ec handoff and switch to flag 
  ("platform/x86: hp-wmi: fix power limit failure for Victus 15-fb0xxx
  (8A3D)")
- introduce a dedicated quirk table 'hp_wmi_board_quirk_params'
  ("platform/x86: hp-wmi: introduce board specific quirk params")
- rebase to review-ilpo-next '14d4d49ed486' ("platform/asus: asus-wmi:
  Cycle platform profile on Fn+F (0x9d)")

Sourav Nayak (2):
  platform/x86: hp-wmi: introduce board specific quirk params
  platform/x86: hp-wmi: fix power limit failure for Victus 15-fb0xxx
    (8A3D)

 drivers/platform/x86/hp/hp-wmi.c | 71 +++++++++++++++++++++-----------
 1 file changed, 47 insertions(+), 24 deletions(-)

-- 
2.56.1

