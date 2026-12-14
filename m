Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260770;
	b=smvyT5BKKD+VXWumq76h5lv+pc8lNubf/+FYsUYeiUy1Q5Yun7h2SAqcSyKjaw1nWL4F
	 3F8QNSR3XaOvMAibfUkajN7ikaJJBda/dxmgfQNSPKnW9+bc5RC1bfPW1Kcs0K0xfSVxH
	 r01u/HihCWcW1f+hE+0ka3IL35dJBwwKFT0jUa3Q211TROmV43QjLs6qupo52x3MYh61w
	 C7QGVyfSVL0WgayBFHooy6FyskILJhof9k3DntUUb1Zd1+hMDOHr68Cxc6XCgr2vk6skn
	 O5sQQggP5IjF1/Z54XJljy3dUV8dCeSXXVD28GeIQrCn+a3VplDIKwV5O96/jt4z6yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2fvxJvVcK6T+9QPvv1RpW6045pbW8t6kJ7ZT3s2g++s=;
	b=RtolDDvOaA7rKSQiJGBgTtPWlGhqyUi207iqwPGjIAiTkCQ59r92SHet8sFYKXef+JVR
	 BiolnfrVyBGPYrPH0XMmkVXEtFJTHLOh3EZOruGVrOUAhVYssZcPklTLx6Owk5QmA8Asp
	 ED8ljs2r0zlCcL+BxgVJ9EBtqJCHSBLVRF6Sf7bxJ/ghiXB7Qj/BT7AHpyBupaN3MJKO8
	 pXh/aIWV0S4U0H8ga9l9cJTJrSB9NGCYcsJcDGXzakSg9o38efcOu0ugWGxh5vWNMuNNm
	 JU9hwpKb8QTDmnWkFPc9NxvafQfF27wuZeTbJXEdRNAoTw0EUhZWxtUPK4Ix/sNG5lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4pwWk2N;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A81606A327
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 15:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A81606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4pwWk2N
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f045b921caso20111945ad.3
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 07:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260769; x=1797865569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2fvxJvVcK6T+9QPvv1RpW6045pbW8t6kJ7ZT3s2g++s=;
        b=E4pwWk2Nri/XihPNNwdjLN8nGjY/JvF+FYHUETdq4w1nntDi8n80k0Hp3QsxLy2Lmw
         AnxEeiYS7J7ZGlbG8/5H64lp4RLyGAiuYunzKLcKRLhen6GhIkviZdQDkknI2ny77bc5
         bT7yiKLcFJcjp5aLBc2DQF5OvlKlfEx3M5rxfSk/zcoHmwIEXZK/8ytgYE3+rMLuiulw
         hvcKYrX2MIhP3LnhCSN20oMmQuwPfzA81OYnfMIn0saXBOjp7z5ztQqRHI7wlg107Qe0
         5h4gFEeCQALLqMD1/GwhEH/TM48bpXt0hpypqwrriHkAfrvMxoFAm0QUSH49nbnYOQvd
         2q7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260769; x=1797865569;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2fvxJvVcK6T+9QPvv1RpW6045pbW8t6kJ7ZT3s2g++s=;
        b=G3h+10ycL40TGBYDfyVUo1Q61eN5YULXtEr8uXnMyKVrWFq0Q5Dj4j/6W4aHTH2fD5
         rjp9Hh85R3HYO6VXlGaFddux5gFYALEOhZa327p8u0bixA8naElzb4DQ+8mVVawgtV9F
         AZM+0lnMAQyO18rO3UJam880s9+QHWvvdpYXXTt/M3DG6thsrJ//MS92FrLgQtwMus7B
         4oSG2fYbsT8WGEZhmka2GzY8+JBHmRqv7VNGRAqXOJTcJj+Y/lsL5Ctq8AYTfdRfGWig
         OOfCQDZhN8K8o0s9QQtHwozhz+gYnUPgZIs9Z4w4vGddzrhbCXBfNRzm93WEQNc+RvpR
         wiZw==
X-Forwarded-Encrypted: i=1; AL+hErG0Zk021eP936xgFfO7nqCuvV2Bh1reCclWSYrWiN103QIOZGr64AQJIcrbqpWoHCx5YjCm2zZsLP73M8qTfwP64Lm2@vger.kernel.org
X-Gm-Message-State: AB4q+uGX7rD4NVl+tUMKYnKyq29FYl8X9KcD9NvnY39mdVk/TyIMCA/e
	wcsgs416i5g94cBGLf9BMSA1w+tUdiBj9P/brgeVsgboV0zWsq69o+8P
X-Gm-Gg: AZFdTZf1wJvpvogmuRc2M3wNvKGsKb5Edlx1+Y1FqLvzFOkSxJJ/oXwNvlEESDpEfiK
	3iwx4BZpbxQYObARUtupBtsmdKt2mqPD5ENtGnf7Is3Qf92fAQduoM6lyNqhjpzBZO3kYhacbLy
	No+ETmEbE81LzXiEYnuJsaqdwBRRF55hF+F8Oql05rcZ7xsL6opPSiCIuJWhrhQrpbzyGpJ4ZT4
	zDcNt9M9Z0VMd/RQSMCOjNffTgTHgQWhHltacb1H1h9MoxuQyQn+VfHbTC+vJPGUF69vPUEIUIM
	8WaooiVbtu8w0iPM4DczeKWPzZ6yH9KnMvqepWAVXrgJr43b78PTP8TxGtWT66sx+ts+jsHejF+
	hRvDB8D4GB+fEtyaP8l1BAd3GEoXviVvvNrCDE/MdGoM/bsSpyEgzfn0H+KLCzDEw/22Z9i3g3R
	vNg24Y8urx+WffM7BUO1Bxp7c8/GOgRsEAuLM5a44x2CGzB+ulcEgIpjvppcAGuE39Qbcsa6VzD
	99gljzelVEAfFIU6NwQ97IxPYysEDwDiB9oez+32WFKqoKwUMZErLqdRTcn+ScP3QApENyO32yq
	iBUmhbKBewq0maP0zKF83qrcxdGe/TeJR3OUt7crews+a8ThRv0bBC9+DkxDKjk10Fxw/scjmF0
	uk2keVcLy
X-Received: by 2002:a17:902:ec84:b0:2f4:2506:fc60 with SMTP id d9443c01a7336-2f4a92b78d8mr55968405ad.32.1797260769220;
        Mon, 14 Dec 2026 07:06:09 -0800 (PST)
Received: from ?IPV6:2409:40e2:1a6:f1b7:68d4:9ba9:241e:fa09? ([2409:40e2:1a6:f1b7:68d4:9ba9:241e:fa09])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b2031sm45301685ad.30.2026.12.14.07.06.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:06:08 -0800 (PST)
Message-ID: <3c1f0fec-3bd9-42eb-bba6-44c27f98b5c5@gmail.com>
Date: Mon, 14 Dec 2026 20:36:03 +0530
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
Subject: Re: [PATCH v5 1/4] platform/x86: hp-wmi: fix platform profile values
 for Victus 15-fb0xxx (8A3D)
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: LKML <linux-kernel@vger.kernel.org>, platform-driver-x86@vger.kernel.org
References: <20261123152917.14260-3-nonameblank007@gmail.com>
 <20261212174803.19785-1-nonameblank007@gmail.com>
 <20261212174803.19785-2-nonameblank007@gmail.com>
 <eb885cfc-26b0-338a-90bd-9188983d0944@linux.intel.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <eb885cfc-26b0-338a-90bd-9188983d0944@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/14/26 4:37 PM, Ilpo Järvinen wrote:
> On Sat, 12 Dec 2026, Sourav Nayak wrote:
>
>>  
>> +	/*
>> +	 * Boards like 8A3D, Uses distinct EC thermal profile values
> Misplaced comma and capital letter.
>
>> +	 * (0x00, 0x01, 0x03) without sharing balanced/low-power
>> +	 * via GPU CTGP/PPAB states don't need comparison on them.
>> +	 */
> Can you check the grammar, I cannot seem to parse this sentence.
>
Thanks, I'll send corrected patch with V6.

Regards,
Sourav

