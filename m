Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796311285;
	b=D7D+29RMStVGnwl+AYYaq1SG0PJLNp+VWqcwuofRlEIpUB+ec8z10fmvvaYU2qEES/Xw
	 /XfIR3uWmIKV2xdnqLmFwR1KoTtoX2m1ZxvrTX+9wCUwvDvcMT8YDp1VwxekZSEVpMGXJ
	 JvOWmPsqNUT9XJny9h5ny54Djfl18E7YYXhqJxLJFIUUrttUn9worfgiVVw2YhrlZtUK+
	 QA0s7pLYAVVJT4VQAqK3/VVBJD3S98TLYC7gz202MIkqY0uyF3z85o1Zynkdo46b6P/8d
	 DEcF7mAVkTpXSfkKWSlWNYbs9rUAFM7Qyum3DzK79DEBCK66OWb436LNDp882VgjwDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=N++HZEWgX1kW05/CUoOvtLBRZ+m1mx7rDWnq2PFLFww=;
	b=qJ/hOvW0RLpO+RmYQ0eNULdgwSQg5vS4Er9msxEPKP62L55ZhPoO6PLnHn0PrmqLySf7
	 8nq4aOa6NE7tKzuJ1sxEtDeJmppEDVlVjH6QQHwzVF512XBPel0wMEW8WFEF6E896JZA+
	 qOFE5LYSDWF49Lwz9MRM4o+562xm8OS0/f6mCtaxb2IgL9KKtZ7SyNu5LMO7mQM3vp3tb
	 bF36f24lcPM/ds/qEP2C+rtxeq/Sy6KUGMz2PuCK5RBJ4pCsa/u8QeqlelrDbLwjq/QEp
	 QtuYEdEPI41MOEMtf/vqHbAAU7rjnYKxbNAeX17sSDTRTH5cPdnNShZr+Wx+TJYCx4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Na/NFhN3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCF8606A330
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 15:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCF8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Na/NFhN3
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db1f6f50eso15466154d50.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 03 Dec 2026 07:21:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796311284; cv=none;
        d=google.com; s=arc-20260327;
        b=jIoAbxTVuKNYnhO9aQUZKfSjj2pzKFAWwOnx+q9IzOqiQNGEE4zppb6fiScrf6Q4UM
         vLYtEqQzj2Pcjw7p2pSQLI7p1BmbMFWNS0QWc2VhaXn7bn5NOnvJBBU3EY2ZcFntisVC
         06WBv8LZ5UTAFiIBudb+s3w1vCnetHHhogHBeur3ZSXbcMQdf2V2DuThIwdJmwPSdBN8
         NInfRBcewk8lu9JS1upXxidUvqrceALoOouYKC65WrP5M2FQFDaJNSV0YkPipSCvON0Z
         KnkMArzTEOp8utSo1kX+PbLC99Bj5VjUJCpMDppFjJHiK2cWO31LSvumWbva/Pi6aLvk
         eJwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=N++HZEWgX1kW05/CUoOvtLBRZ+m1mx7rDWnq2PFLFww=;
        fh=Z+ckfFMEczcmMujIn1EUA74AJSwnts/ceyFXBVAjcS4=;
        b=gL+ZNMc6tAdDKwpqAIa2YHLokau+fBOYRnqD35tIcXbS43woxnFodpeWMKvsySAuRk
         ke/Hkgi44q2/n2yYme6qAyfie7lg4UpFOivw1aIGTCg5JCFZojbamHdZmC8HjYLoVy39
         vl5oT0Ia2Xi+qyeuvRqN/MuDSGvBwi8YJeklJ1pDZ49O58DW5Cr5+vwZ981Y4PS4HozN
         iNFjgiN5IQD6HYckkf4ToeLuwQ1bUYIm5e5AIxgHJgWR114CUJGw49b5kcRaMrKCtRum
         feoj2i1hx22rsVHUhKoZFp1yFmkbETBI5QEUWxqRhSY3kEzabtGpw7dZBK/41tI1V3Iz
         5LqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796311284; x=1796916084; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N++HZEWgX1kW05/CUoOvtLBRZ+m1mx7rDWnq2PFLFww=;
        b=Na/NFhN3HjQ3PzlT/3c46que11vR5lua+tYHVgzF9U60Ns8lGraQvwGrEx0k7EaIfu
         zxmuZxy3+Z8G5y1vyF1NbNiYwCQfjIOSvzf7W8FSWSMkv4SKaJjE9GdXLZOVNJ4heVHY
         S+oYHyXY7fMh/0JyBBzc/a8k7iumR31SenouPQYKKebyVTOzWF1bO/dc0OuRJbf7WSwU
         sTiMCE3sHsRYRkPSxxBIktQiknosP32QoUDtA27U8rjiQRZbkPzplaVWKB6wrn0oGQi4
         eI67g2ChULYVYphtvBQxR5xAK3e7CGer8OXJGXoGb0xG3T2kZ6kmXCiRwqhPNHFY16j6
         VoAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311284; x=1796916084;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N++HZEWgX1kW05/CUoOvtLBRZ+m1mx7rDWnq2PFLFww=;
        b=PcNTh6YWfFu6hsVPF5YjsV719N8UwJ7EgYzXEEW0bqSO1Mfu3SuIAIaNAjUEgPRclY
         ftT2vKBqSeJy9ULInfYrR2zQs9van4t0ih76ct3E4eEw4Zs4ExdiDK/no3t6MEReLMCP
         fwkDBuyNUUrDFyMqVGmfNVgIsPbPXgM+8CxeMok84J5BhSPXZP+i4AClntUVckVD8Hdw
         19MY1adJsKyF6ezoaZebRbexY07y87Phw8BKoKUNWsGKIf6yq6kFr2JB6PYDOTnC65gR
         OEao67d11MMM9BbWWi5adRYAl+7LWE5TFeXdhybEJELIwyzpyoMuKzeqIQy0a/DZJiPS
         aMxg==
X-Forwarded-Encrypted: i=1; AL+hErGgf+LD8jc9nl5jI5Wn8IWNg2dhV4I+qhSaB5wA01Ha/JMouRCPI2s0wLNVaJgsACeDijo/8ndXYN7h1Ql2tOJBccHZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/GBPdL7XiZxW6WAAnf1s/6vp8UKBI84myajtl5EYL9IcsDj560
	AoLnQNsz3CBq6bfhEhCED5wgXT+IO9Spsukz3AlOafHx1YyiMU+6YAb3RF+S4FbnW5v0J4O1z28
	iR2BaVY9IGKvYIiGYKL4g9n+kyiecR9E=
X-Gm-Gg: AZFdTZeSaqX9PQ3O6UmCiTN3CJBcxJboEReXjU6WHI6Kt/Sammv3tkCNuWUr/kBcois
	ApRFis+XSXHNUC/WOxmn7XnNJ4QBcnlIIJOoAFqkQOjRkVlIMuPvzoL06mHFE/yo/6ORrf+x2Ce
	4gsn+9mkAMepKb81loeA7LJYl+KTPlKjVH5UKyULZQgGcaJJckmA3BEOJ1qq64pZqXDJBNs/nkF
	EZjPbLp1Klol3+oaPjfQy/5Cc1zmLtdmC2Tkc7vrmQYlFJWlhx6i34QoXf6IqpdSc9fHR6QXHk6
	cGceOG0BKtb9/QpkIqEW6Sm6qvJrQ8k6h/zqufiW2F8tSrGwfPam3V107h/meNJ5WZtz59g+vMA
	Q2pp8S4QbueB+MC/9Tcdh1SWyY5vynumG+YjFxNhaa8u7laXc/3lYWLrUxiTH+Qi4KHEIBmRb6u
	vSO0JaOvWnNRceyJ0B3qSwdDcxIAg=
X-Received: by 2002:a05:690e:440f:b0:67a:5ed4:9507 with SMTP id
 956f58d0204a3-67df4496b89mr12305298d50.93.1796311283556; Thu, 03 Dec 2026
 07:21:23 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107140700.16036-1-punnaysharma805@gmail.com>
 <43b41d16-499f-b3bb-82f3-ea82f7ea99db@linux.intel.com> <CANw-i3kPwm=Evpp8EZJCs4ckUu9v+hbeg6UxKnUZg9DWUnYZ9g@mail.gmail.com>
 <bf894bacb95bbae42d96892a34783302bab5cc9b.camel@rong.moe> <5c787d5d-ae91-a98d-e742-c0e51258e9dd@linux.intel.com>
 <00a57def60bd172cb2f3a90ade1b1a34bacb95c5.camel@rong.moe>
In-Reply-To: <00a57def60bd172cb2f3a90ade1b1a34bacb95c5.camel@rong.moe>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 3 Dec 2026 20:51:11 +0530
X-Gm-Features: Aa3M54qtHc7IhCpyapQ69u-Cy-4iIkiSJ62aSZcKxSj0JOz-ziUFGJwDssJMKgw
Message-ID: <CANw-i3=qSXYJaqWAkeh_Jprj9wxU2L1Qz253zsHhQeEfju1JCg@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Do not warn if KBLC reports
 no backlight
To: Rong Zhang <i@rong.moe>
Cc: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Artem <temmi556@mail.ru>, Arnav Kapoor <kapoorarnav43@gmail.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, Hans de Goede <hansg@kernel.org>, 
	Ike Panhc <ikepanhc@gmail.com>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Stuart Hayhurst <stuart.a.hayhurst@gmail.com>, platform-driver-x86@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 18:58, Rong Zhang <i@rong.moe> wrote:
>
> For this cycle, I will submit a patch to extract the really meaningful
> type value, drop KBD_BL_TRISTATE_TYPE and KBD_BL_TRISTATE_AUTO_TYPE in
> favor of KBD_BL_TRISTATE and KBD_BL_TRISTATE_AUTO, and refine the warning
> message. This should also supersede Arnav's patch.
>
> Punnay, if you are not in a hurry to fix the false positive warning on
> your device, let's wait until the next cycle to see if we can get some
> more information. By then if we don't get any useful information, you can
> mute the warning for the 0 case above with a quirk table entry for
> ThinkBook 16 G6+ IMH.

Hi Rong,

Sure, no hurry from my side; anyway, the warning doesn't break anything on my
laptop, so I'll wait for the next cycle. I can also test your patch in
the future if you want.

Thanks,
Punnay
