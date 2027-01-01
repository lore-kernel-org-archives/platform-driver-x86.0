Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798815191;
	b=QxrxQVM9zmr7+v8k5rwYESPiTqimkQK83DmlItjEwc7YI5Rc6KrY336N+timWMuNW5Ft
	 +qVb1ZNL93Oad+T3GjWk8HkGiDbu9vpXckaZZX0ewgeSZwcvO2CfI5V0FHtdkTUA4KG4f
	 woz5l3VwBjWBEo/mCJ36G/7vUi3OaYMVp+BN1STNpldN4yB+f0qS7k64Bea/8CoRVZ/p3
	 ZwEHqdTabSx+N3m+gOsg987EFnGcyjuNsE9YD58WYF+t8BzHkpnwV7nwrf9DJqw+aw23B
	 t490XYKM2T8IwYwk/yhx4Vp1riPh3opdXYDaqqr289pCcXh5nDSKE19Sn9BI1h6UBwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TCosSL2d4VuY/1bG1hYohU0LW8hyZ15G5jafemtRO5s=;
	b=vr5JT0OwLY4aR1LEu50jZYuqym9AKG/Cl/IPMxUihJco34YQerP5/GTsBhdQAI8z57+S
	 fxIe2M9MlYTxQg10xhKfrjKlqsOh1lwoIyUPd+NbaV/7fRZMvLTLsInzMmZ6CTMZ4rae1
	 lCdpcujeFJLFg4x1983GOZj1/oa31bvoISetXrr82XZd65CxbMycBlviy1QW8Aq3wZSgg
	 kQrVjZpiKAm3vccgpqkc8igxTIEE7M4mu4liDW9dR63+upGrvwJ8vSQHnXbtcmOE6BasN
	 s88zjep48Uyzpr38nxiB+VdoWJdqkG3qE/Gcu0vQupLwH3zV8k24/QMsbcHMhvlwQgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jZfinPt/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEAA606A683
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 14:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FEAA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZfinPt/
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cc751eddf25so6333967a12.3
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 06:53:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798815190; cv=none;
        d=google.com; s=arc-20260327;
        b=dYzRt7AD6Y2Sgh39PBwChXkSwOCcYJdzI/G6dBsG6Q+BogZ9VdelwMwNnaVyTPQ5/z
         b5a6GwwXnLgcEU9NIZhdU9WAM4YFSLet8ECHXL5RewzdRg5Uz7hUerok8gV+X7r5LB6z
         p5mS9sX+m2BHGskiBCEwSpse5UEvdMs4jRg9VHBCYu35QfnA1AVPm8qwYlMnaRHD3wfp
         RqWhgjltK2DzvtANEvKVCdN3JeFLWq59OmBDc1LzF6BTQeztj+paG5Fku91bDD3ndui/
         utvuImaTt+Nu4CqOONQHonp3Sm1GMrh1iywv7eWc9EHUXZfeKTnTYq+NK9gHhRtEtQYa
         E0NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TCosSL2d4VuY/1bG1hYohU0LW8hyZ15G5jafemtRO5s=;
        fh=wWqZEVx16u6StBgRIXj3JoM46aqANL7vUWbzCAIyrJg=;
        b=iywt+VK8cbyQelXmqclYgjWyr+LnVjjdDbVCCWcfG7oi23p9HGqNErd5ODyppGz5Kl
         NvKk5j3a5ID/RdMeErdPKNvyNno3uRw5jJr+FTgcExKH/xpA9yRFzvzeVyaEVQ0rNNGm
         BuLEqQrXh0QVR4L24OXfmW/vKIap17vn46IP1zqnH2CC7G0fLTN6pqcUQ0PN6OoqTkvp
         VsOqWu20XWeV7PMUziobE9KMA52VUTFLgNuxmLKaesTY/fYKHjynHQagltxcNkEQsU00
         6mPlpgGdhVvwLAQlLb7iCF+IB8DynWwKV8EcrBx0p+myPuINiUTAaTY61B7e/lRQrbPs
         pCXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798815190; x=1799419990; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TCosSL2d4VuY/1bG1hYohU0LW8hyZ15G5jafemtRO5s=;
        b=jZfinPt/eCfpz3fpjN+s2GyzQNFxeuu5/0va+pTIhMz0a+2KNxW8KGxyXz8athZPPd
         qpweplot3JGNioL/1AoWsT0Ftka9WqWpTZg/eiJKuKBiaIdW81pP9CJfVT5l26eGe8De
         t2ki6tm3xW3/Et3BcKF+jvxf71CjgIXwmXpm2GB28TfMvVK2QbHveE5yPL/4259KluoZ
         gQYfheZVcFq7CSFaxL2r6xXpuuPjZb1WANLeh2LHjyPCKn4tq7/ri9ub7d5Tv/uCY1Jy
         jpDouPt1YYEmi1UVcJ5wFF0aTuI4AGIxS0/cK+0LNuhBVGMdj4MnAKnN4h+4Z+PhMOqf
         aFrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798815190; x=1799419990;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TCosSL2d4VuY/1bG1hYohU0LW8hyZ15G5jafemtRO5s=;
        b=UO7LkERK1nkiBmYFejbAtD6aehGsUu5RF2TMvTbM1w7CHCQdtWm8kt353cdcJ1BM3x
         1tviyimHMOr0FUcMbex0SRgiMhCjvDaWVzB0AUzjgtOlqqSWfqT5+TkoopmFh0/UI2zr
         8QvHBIZ0g6ZpTImZXB2yNxK1e34Hpf8B7pmE/dQZAOioAqzF6ZB8RfJ2amFo8YAt+236
         UxTuwbBz4VCUXL6ZSdWtCVY9uNaC/FAiSMMCm1aqWhF+gF2d4pYlnpH+DTIo8L1Eo/nb
         Ch6rdy8D6uhb99t8r+ujTwezoUISk7WAEuPXESPjtAvBcZ9Rkwt+zFpm/UN6sDLJQLJW
         MrrQ==
X-Forwarded-Encrypted: i=1; AL+hErH+xhEQmNx1B4Ylu4xeQ6PMkjRfoamC94B3NtaLVZ076zYMkKQIXRmseY8ZSUh65ejiMz37P4Hksce3KGySqzKr2rN/@vger.kernel.org
X-Gm-Message-State: AB4q+uFgKpLYmo63JobBVPknHpYxau03aW7INVeZbYY4VoAbQp/mZ/oQ
	/RAXDR8XWF5zc1fMszi+H6+PZdNJwNbbJq34B/Ieg/NfFRcRunbQXE9jilXF8nUEqVFiPYmmILI
	8KaKLArf70tBwpYUnkHYK0OHZen4V8t5BvAtnNbk=
X-Gm-Gg: AZFdTZdBW6hbtltl/Wcw4FVTeHlUTElE9Cx+dgdx04QYNue6inlphFejCf9SbTPmP11
	PZAFcxo1bW+0cyt3c1PFkhoKFl7vRCNXhfsKHnFTSKdi6Zm/bTg86h5kM/ZIBzD4n/zfHjc1pyP
	mwtFCXMFDuQooVLExGNINlfNeWGN281gHmsQhVssPDQ8VLfGUEIh4iNpboUXe+41iP1X2WI0puK
	2eHK6/HfHSc0MEjJpuwuHrGYbxgWg8gt92PqYTR4LBtRgXpqoU1NH4SLNpAxw2AodEYcikqKHdd
	sbRTteN8ClmvArXW5iVJb7uW3DY6MVXVdfG1fYdSxd/0+B1A+ou7WZ8b2MV21LTXWkdcbyCQIfe
	QWYdXw0AYEke26qX9sYbqSyRpCibPIh5G3HPRHjV/kb9FTv7ewFD7Xe7vt9MvQob46x7eZfj+xp
	UPxl3SSegdlnkNHWMHcckNWUVlA9tfAT/7Z2VpLCs5QuwAQqGacvtZiF4VWk2fuyK+ev/Wqmr5H
	t7YXBvh944K86CnM0YBOjDmEOaqxdZQZUAbxcrXeqcJTCCsBUbLiJ8T9qjsuA==
X-Received: by 2002:a05:6a20:7f9e:b0:42d:4238:d35d with SMTP id
 adf61e73a8af0-430dfbce2e0mr30060034637.41.1798815190091; Fri, 01 Jan 2027
 06:53:10 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101060736.804104-1-holybaechu@gmail.com> <CAMF+KeaORCVSHAkks5PAiaM51Lx3_MWyRgE7wpmk4KMr3vL+MQ@mail.gmail.com>
In-Reply-To: <CAMF+KeaORCVSHAkks5PAiaM51Lx3_MWyRgE7wpmk4KMr3vL+MQ@mail.gmail.com>
From: =?UTF-8?B?67Cw7KSA7ZuE?= <holybaechu@gmail.com>
Date: Fri, 1 Jan 2027 23:52:59 +0900
X-Gm-Features: Aa3M54rhp2kbtjOOZ2QQ1aJhrSc4kVsDGKtQkQozSFTVrsJ22RuvmJeC1NjAVDQ
Message-ID: <CACSqP_W7fA-TPwcVF5okymUj9M7grFC=UK8nKSXO4Gj8T2wRdw@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: samsung-galaxybook: Cache charge end threshold
To: Joshua Grisham <josh@joshuagrisham.com>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Jan 1, 2027, Joshua Grisham wrote:
> I would like this part to be simpler. Do we need galaxybook_suspend() and
> the suspended flag?

Hi Joshua,

Thanks for testing this on your Book2 Pro!

You're right, the suspend handler isn't needed. In v2, galaxybook_resume()
clears the cached value when it finishes, also when it returns early.

I tested suspend and hibernation on my Book6 Pro with the current driver,
and the threshold read back correctly after both. I also dropped the
Assisted-by tag. I'll send v2 shortly.
