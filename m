Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023378;
	b=YWygukoGO8VkqY7XnsyYb+Ai1CqDj0nzy2RVKwCG86HBWteeuaoSTizBX5dIBjaBRxoM
	 ntae3GJTFAQoCP+oJoAnsM1nEFN318npXqfCO6YaD8zLkAsSpu9JmifffgDGy7R2ZuwoX
	 TzWQcggJhWIqzQs/GidSZn3OvfJW/2fY0Q1YEN0X0z7cmUPIzCRS5zmj2eZyYHWY9BTgZ
	 z1+DcMXL0wnTLR0UFV+ZUub5JPzeeLcVeoFjGNvdYjVkNaznAQ5DD8+JIFETOUNYM11Ek
	 bsXgonwhrOzTEymLmi3xQEuhR+mmDqmjJOCZ2+cVCHsAlR4WLtIo4Zx+n71CMN8KeIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=oWC4OojZrCRrVJdNR6dGKYOoE133opgRVVcwSWQqwx0=;
	b=4lS+vO17cA+iT9fDeQ7gnNCWkzc8D98EStB0iJPDg60vHoWvftJwLRMuTWzc2BLmHm2a
	 n3u0oF34A8OBr1zMMZsUyYWreg4gKcMROKfJPR75LdnJdwlphC5hmsqHDk1U55ZWau4Nb
	 o39wG3dpBblDNqBxr21CqKuU9PMQiwa1oLfe+Iibo7mnZyyhqhU2LMN0DP62yZtWAR8jQ
	 rifRI25PmPFAY0deGiEsYlRTXu4SHd+qWUPKXh6CDh7NZU3t5aBjfREOHC+kjKmzGqfNQ
	 cvIf9lVT/50xoF7KdDugwOgPEzf4dWdGZI8l1q7LAeVenJmXJ4nFG5LyCRUlQm24j8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp7fqulE;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421CC606A31C
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 07:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 421CC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp7fqulE
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-14394530ec6so4837698c88.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 23:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796023377; x=1796628177; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oWC4OojZrCRrVJdNR6dGKYOoE133opgRVVcwSWQqwx0=;
        b=Wp7fqulETgnJvtJjW2bH6c5Tx1+QrQhKbYHAOJ7QTzyGRNV1S1f3NM3q3RT0XsrVSf
         R9ra6+Drj/AE6qa2siZWBfT+BZk4HdxTrcbDqRBtFeO1D3SkFP5h94khO5QKoKavBnId
         zKHslPHECsQUI+8gUN1/V2hFfMJiq8kAAQwfO52P/HPnf/mhNA+BqKcsDKS7yIojfPU9
         WkE1eHtUoTjyRzm3lTBySxorn/pslcJuv1nwdohY91w/o4zfuR4sLn/w74/4ly7t9Klr
         9/PFneI1C7t13rfINTgOt0BPb8bknEL7PVm2G22QjWpgCtwITvnKEU+ZrQgBr060W1dU
         Txkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023377; x=1796628177;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWC4OojZrCRrVJdNR6dGKYOoE133opgRVVcwSWQqwx0=;
        b=YYQ/ulSV0UcLdRauGv2eIQRo7YlEg3mWJmyC6BswSShOUsFntJvwhK7TcQnOk7eMRc
         JOs6WXVM50BeOIT/YNpva8h3fQK4Ntxyt8+E/Ool1Dbt9czs32dxkznFZZGX4TePGy1r
         92LbdiHSpP/WN+cJ0bT1nAWlD79+tywiuhwSG1rLwjmb0+BXv6j7ocXxeoGLzZa0BE9W
         JSN3KTTJ1cg2zKw0GSjXqFVt5uZ8MPl9g5YMOvOwQt0HubuRnV8R/mxnYtIt5KlmZRsG
         EjosaLGp534Go4pSfRMefuaQhyoHMmUcXU+WeMQPE5lPVGR/rSLOeFd2N4ZhcgcfTtR7
         8N3g==
X-Forwarded-Encrypted: i=1; AL+hErH376HHPT3REC4oO3sb43yPG0oRyZwaaUzWi0YfwS/5XzydSw5l1D5D0SCT2UTJnxUGbrPXaZpdWRHIWEqjq/QNwGKE@vger.kernel.org
X-Gm-Message-State: APuU4Z9S7J1osDFlnTejRe1suLyaYV9Dd8a+sW2UcAQePcA2CZf5EAVO
	SJzFdAagb13lCqy/yaZ61VR7ec1IQxJ5TB7kqs85hb0nHypAdobfpDqB
X-Gm-Gg: AZFdTZeH7CSoywrkuRgEe3HR0g5tRQbU8OePbRnXLjhuR/WprvWOMlSV6vpANntQpR8
	HBuLdMQNfr701NhSoy8vrEUOl1cX9QFiLcrcesfzWIvMEUFYCcbCqTiUhZMitkcDe4uKnT2R5ru
	kg0tcBZGTGm3/a5YOcy8SoOPdQJQ58kbXqBNXgxfJ/+1qTAQmhW4tuhDUyLKMsHqHp734K5jv6U
	uFxDmZAjGof47Z0Msqo25ajbHvX3fbEdmvtmvyinJo50F69yAWXxaZXQAmmcF52wSHZ/jfBspOp
	qQxktSLTYuoQMwNiIbCBi47t1jtp5fmkCsZFxetr7XoaZ6ELynsmwVZXxZtBIQuXIgGFJcJE/nH
	IYa4Hx0IGTYnsYVWcJIN1JTKNkM1hymTxPiSq++QHLvEeremDLHXlCavifauByzf4ElNh4xRfNa
	68/+Y71mIM/VIQso4SK+6DizcBhJgzuV7LYmkBNDUfC5JXKY6FuvLKpLPGIfxnRPIcmMX4Hbh1M
	nx3sRiv6NLxBo4ndJjQ0GOcJUiEziURuQGODgvo/Ycyz4K5kzz8oaULVAHi4ifrq7ipXnQXFOc2
	eODFSkBgAQpLbZ6GdsyqVdnXGljNQrz0c1YYS4vrg3xkTyNIVDSoaKilDzifdig34MoImUhdqQZ
	Ip0ZgJOWHQw==
X-Received: by 2002:a05:7022:ea8a:b0:1b5:3819:f8a with SMTP id a92af1059eb24-1b5569050demr31002026c88.38.1796023377334;
        Sun, 29 Nov 2026 23:22:57 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:d166:e547:104c:84c3? ([2607:f598:b3da:290:d166:e547:104c:84c3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm67694270c88.11.2026.11.29.23.22.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:22:57 -0800 (PST)
Message-ID: <8993f1fe-df8a-4ea1-a49d-80bbb4e1bca8@gmail.com>
Date: Sun, 29 Nov 2026 23:22:54 -0800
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
From: Bozhen Peng <bozhenpeng93@gmail.com>
Subject: Re: [PATCH v2] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO
 HPT
To: Mingyou Chen <qby140326@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, W_Armin@gmx.de,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 platform-driver-x86@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <0da43a8c-1755-49fe-b8e2-403489297f06@gmail.com>
 <fb4e0678-3028-463e-8a8c-1b680e40c4ee@gmail.com>
 <8b31251f-cb67-4aef-bd93-d2bd43885be1@gmail.com>
Content-Language: en-US
In-Reply-To: <8b31251f-cb67-4aef-bd93-d2bd43885be1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Mingyou,

> You could refine the patch within the quirks system by adding new quirk
> items.

Thanks for the pointer! I've moved the HPT support to the quirks table
and prepared v3. I'll send it separately and keep you copied.

Thanks,
Bozhen
