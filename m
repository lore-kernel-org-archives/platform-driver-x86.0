Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818512;
	b=eKp3zp9eQ81ORQa/vBdDD84ODtnbGKoqulGqR9BF7Lwq96jkcN+8/p6ZkelCneBI5Ggr
	 9239w0YQ1bnCS2snBVqCWbftmRIHbN6o6S3kGJ5iCsyuajMvymtYQmyp7wRJxRTsF92qs
	 /OvEmPuFQaha3n9cBjAf2iKNAO5SKi0bpteL32Vu6pXyoLgsZP1Ptg5R3MrQqRPuxwQZU
	 lwjc67fL2iFLtObJPR/+U96eo5EtYq7//ynw8xI6+Ycn7efW3DZ2KyrOQuubgCiL8dG95
	 28VzWmnEjaibFViOstWDc2wv+sIv4rRcch3mJgnZSwQ5iY6Zg6tKH10tUDstDU+SacA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818512;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=pNQy0fwcVheBRfCg0Vz36OkECrVU2S/zHiJHZA1epMg=;
	b=nstb6S+52Y9MnUJVilQJf+LSA3SoavqawGGmV7P6rC9Hz0S87QJ2Tonzx+V8rLIoIUeM
	 F5RIVpscpiL0zfNLDfkuOndDBLi0KPrGH/Uw5ymbntlkJfTTljlw2bUJnSDgUAGk9WRZu
	 JuQSWt6/a7QLl1fwp2qvlcL5X5gsT5HqqqDSZWAQcTWrTva+aLQmTeNkonbNAYSdueOlt
	 lqO2js4ualr805ggxT83BSsVInLcHSxFuLl+bNq+mZ8nRd9LJLNp8eNWNYXaqqYu77Uzk
	 x99nu7ey8UvG0tgGC9ZSLkPa7ZQPMatquOIeuuBPVCK+eAmE94G+VV9hXlQAt71QwFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshuagrisham.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FD6606A684
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 15:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0FD6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshuagrisham.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c71ef500aso720183485a.2
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 07:48:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798818511; x=1799423311;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pNQy0fwcVheBRfCg0Vz36OkECrVU2S/zHiJHZA1epMg=;
        b=lWiFvBNaGMbyhrl32zBxrAiApjUJ4MQv3f2+hG1mS+74FRXDoOtdE9kZ6ZWtEoQNDs
         /PHEeQQ2iiyWPfGROYXaxEnDywYFqKyn8+J5PaXJV5alz87trNQe3RCK10gYWtu4VEy9
         MLZwGVCXpZrmq1JOPZ9tAUlUwBwvx3LypR1MQ1ar/15utYJcTmBg6VnFPrk1aJr9NIi+
         n7PeOydM8NO8OtglS7tZ2bzmaeWcGYpwyb2ZPgImNX8NfvtLO+a41mJBSxs9xexSLeDQ
         ZBqhKpLqN5nVjUAtcmHTgoyOnWCOzrX7XlBiECs5Nx3Hi0L3ui8wFR2xgnhxkGlHqj9r
         eDpw==
X-Forwarded-Encrypted: i=1; AL+hErH5mV0VY+Q9qvZFcPj27mJAzKZlrGb1JUzchBELpfUC/n0+nt5OaGjTyhJ2+9GQDb4E3e4PvbhWxNgqN0T5HKZvYwDq@vger.kernel.org
X-Gm-Message-State: AB4q+uHdfRtCs7mCBcfSDqaAa8DxNwG5BzC3VsenZ5ourItZT0Ms8HUp
	0FWAzTQnqXayVbBWfJiwStq7EySf2uEP/YYEk13T94R8C7di4iaXidgXzpdJNAmBOS0=
X-Gm-Gg: AZFdTZfkfO+33PujtO63PeNWmzLeMXd6wPQ6ThTSTeC9ZPEMjgc4CHvvhGfrf3Wyr+e
	sbXtJ4hcH9f7eJk2IptPBeylUdS9H7C7w9oJGdRX/fjIW4D04H3mzgsDWi2ZmY1V5g9QLTnBdFD
	CKVHscNwXhB8iErAxoAElMJGFu24y53RaFq1zCn/YnqdW2CkGpiJApwY7h1ruvytNmcwK8xw15x
	sSCqRotfnxn5wFp6QWDxPGosxEjtzb8/4WgF3qFjLGLJuBiOn4W1qsYjoAKk22VOC0PKnA2DHGo
	7SklqkEEXtBfoyE+V8hxjN5Lp47VbmbMfXI/yVoRbggQ+KHvHGosgHPozgPMszTS5J+N42t4Xbc
	ueZoLv7rdUlbfd/Z734cf1oWulzW4bo4jx/4wuyobCvA0oBLhks3ghKO9HT46yJ4IGf2sNiud0C
	LlV/mjw/Th+uN61A4w0E1q2orBNeeVrGAboewUmr3k8bIfRtdScYQX8k5AAwcuvGL1l7KlfSzG2
	zjrAEswEz5bstRucZaVHJwzODbO5mgzr9WmInzUUo06Z2uBKlC/nkwZysUnnvjB6g2vnQ08F6dJ
	1TOwBj4PM7uVPpohbm5yVWDTkq9++7y/myoSatrAPSMAdztxZLOjFo/3ttbAHcTNFk6YCoi28pS
	uYIWwOu+XblxGxT+p3Q==
X-Received: by 2002:a05:620a:1981:b0:96c:e219:acad with SMTP id af79cd13be357-96ce219b0f9mr1315295285a.19.1798818510688;
        Fri, 01 Jan 2027 07:48:30 -0800 (PST)
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com. [209.85.160.179])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm3021124985a.14.2027.01.01.07.48.30
        for <platform-driver-x86@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 07:48:30 -0800 (PST)
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56070770cafso71202751cf.2
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 07:48:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGFj/3m2sxLWwJgGHf3MJPqeL4ahmXXmO4IRmUQnQRelzQ9Ok0T+FoTHpDrXVa1NpNkTJOdbxABgXtz+XTeVFKTSJfx@vger.kernel.org
X-Received: by 2002:a05:622a:50c:b0:534:e675:4712 with SMTP id
 d75a77b69052e-5608f48ce99mr580865161cf.52.1798818510045; Fri, 01 Jan 2027
 07:48:30 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101145653.469854-1-holybaechu@gmail.com>
In-Reply-To: <20270101145653.469854-1-holybaechu@gmail.com>
From: Joshua Grisham <josh@joshuagrisham.com>
Date: Fri, 1 Jan 2027 16:48:19 +0100
X-Gmail-Original-Message-ID: <CAMF+KeZt0ukMX9cK6+csNbX5sFpZZBqnnqwATyZhswDEO9Fu-A@mail.gmail.com>
X-Gm-Features: Aa3M54rBu4EIyiRy3apqS6ebB7Rp1WUWollHH0aMKQWGIZHLFB32whyVt9McpdM
Message-ID: <CAMF+KeZt0ukMX9cK6+csNbX5sFpZZBqnnqwATyZhswDEO9Fu-A@mail.gmail.com>
Subject: Re: [PATCH v2] platform/x86: samsung-galaxybook: Cache charge end threshold
To: holybaechu <holybaechu@gmail.com>
Cc: Joshua Grisham <josh@joshuagrisham.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Thank you for the quick v2, and for testing suspend and hibernation on
your Book6 Pro!

Den fre 1 jan. 2027 kl 15:56 skrev holybaechu <holybaechu@gmail.com>:
>
[...]
>     - Drop galaxybook_suspend() and the suspended flag, and clear the cache at
>       the end of galaxybook_resume() instead, also when it returns early
>       (Joshua)

This is much simpler, and it looks good to me. I have also tested v2 on my
Galaxy Book2 Pro (NP950XED): repeated reads no longer cause any SMIs, new
values are read back correctly after writing, and the threshold is still
correct after suspend.

Really nice work on finding this and measuring it so well, thank you
again!

Reviewed-by: Joshua Grisham <josh@joshuagrisham.com>
Tested-by: Joshua Grisham <josh@joshuagrisham.com>

Best regards,
Joshua
