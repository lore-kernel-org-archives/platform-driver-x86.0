Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223156;
	b=NFzI0T601vVukVJNUoQ53S9sWrifl33MxW3cteIk1U9gZOw8Nzf85GKoLqxppWGA148B
	 LyK6gVAgiSr4MwlW9GE3Yn8oK2IE290dmw/bpICimeSO0Wp7nJHaNnMqCEeD6JZ44TOyu
	 Ew+yrE5uRyUIGeZuClouZiUEhJjTO20Ky8sbRyI4yQdVfnvccToFkkafFY7M1SwrayCxj
	 u1DMUVDFMF/MqYoZlf4biBTBmjGgXMR/cWHUgdZ1/JCSm3+OUJ7v16KKINVs+BUDt4VLZ
	 Uezymm0qGj5XwBKri5FhZ4gEeLtTD8JBYOFLJfldHP+pdbPIyvERQ0Bt68HP7SbpVHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SIvzkzKkXUl1DrN7Pj5Y3w81BdVbz9lcMEMWJtZ6Ln0=;
	b=RHPWIV3dLLBrovN1E5W+FYN23FuEkG6QrCKVFi8QyQA5QN7ykcMNvmfFPBQyXzmquCiG
	 UtHOxjBAnJpMhWKM3L49XFuekmHcXWeVFe93hWSvBPIdS5vofJdMmZJ7ofPogE8I6gcli
	 axv1cG+xZ+3Vot9Fauc3JMLuyhr6S0KYd/rsQI8VVrxqW37X8Ba8/JXh/CQd0pLea0KHl
	 lG7hKcv2V2ko6XR5p/ck/E5zMFlcRp2l0ua37UInwFda8lfdFC/TU/gJJFBgztRwetWWh
	 QQ0EzyUF7xH+xlh1pwpfebXOaCL5fR+wfPzQLliWSXs3KG1nLpHYSQ3RYDJ9UrCczGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xfy6jCdi;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFDE606A331
	for <platform-driver-x86@vger.kernel.org>; Wed,  2 Dec 2026 14:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AFDE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xfy6jCdi
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c51a14bd405so1035581166b.2
        for <platform-driver-x86@vger.kernel.org>; Wed, 02 Dec 2026 06:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796223155; x=1796827955; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SIvzkzKkXUl1DrN7Pj5Y3w81BdVbz9lcMEMWJtZ6Ln0=;
        b=Xfy6jCdiy4cTmm9FGUqg5zJuh4MvUl1mEsLNeHebz9kBv3357nvOqLQOtKygGhx6ma
         uaM0KIIkSTUAbrGPhAqH9aUd2d4Bk3s0is9fAL3x08wh4r4/Ci3HAJDez/cECnqvIjhH
         sD1qOxDQORg1VDRvDljKaGgMScdjK8qyXM+vcgUjTZ+w1pvgAi6aCxExWbODwqJS90xf
         Z5s4Q2oC5k9ezISgxIfr6iUmIDCNYizx9IriAk53nn647AF/Xugj6utRw5wBzonIScSs
         hDfz9FrAJF2W0aArB3Wn1Gdgd5kY87oNB9okwB4wZkXSaKDCbUoK+YlMshK+Fl9PK+9z
         LHjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223155; x=1796827955;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SIvzkzKkXUl1DrN7Pj5Y3w81BdVbz9lcMEMWJtZ6Ln0=;
        b=xi9nW3yMdjecUHiX9rUrGJsN5qvaYu/w1SKWIxD/xfXyQygEUCtdyAF8DcL5fXsJWN
         N+ie14CzFiPaUriiv801ivSR1P7R5jRJHYzZRbqVqirQ/6i34ubBtVS6+NzcwxlMbtj1
         9LhaSYFc6lb+Qm+nSBV3kzu8Op4AJ3ziY9Ypz9VGsy+9JyenFDk/EOrEtoXKFHG+mIkt
         WEblGQ21DW9w1ZEy1zMlhmU+sw5GyCXHon8dkiK9rm5hVHVEg930EUGDlgqgDi+FSNN/
         Gm75BrB8yoFP0KFmBbtx+PE1Dkhn+P108MxU5KKDPAHtUIzhz+WChu3l2O/zwsO7Z5PD
         WAdQ==
X-Gm-Message-State: APuU4Z8qthzeXEDjiaQAmNMcgHIhdDC2qMo/6FzxnlYFpPMxNQB1VfDP
	FH/jKuGZXZc1YwJ+LhcK4NonGXlG33l1Ad8U+AOcUduHHVhzZzGMZW4pUPdFVY6W
X-Gm-Gg: AZFdTZeS4uKN/itI9L3GOdEiYUhqK0Y5WWDpagDUMD6m+k5Bzr3/1servJnqcHjLiyG
	XoArzUfmcBr9SDCxDEh2JeRhq3k6wTNu3yMSPCCizkp+4xwNcbZ+CYDnbeVZ2y8bTlHBNe+su+0
	WvVArJt5LJJGMrEPPDHCZgewpv1c+zHTK+g99A4N33xpSDc1EfqnFhMjaHO9N1PtUCliYZIjEqS
	aZckIAC6s2UqtTYMIpZli4//KGNZTsoDvQk9bqUfBB5Q+WCKPZb4Tr6PwG9qPb+IwviLWKx9w5Y
	r/j0TRVAI9fd9+ULgRe8Nb2Tk4VCaqu5iATLHxBE6zBmIHIET0kCljrUzNvi1g+2Dspejx09iKt
	L+P6haXFkpfA560VHHMIkEinu1ux4iO/DeOox2TKJ9J1C+tBpaf47vE9iHYoBP7zorALvplx4zh
	f74X40KjmaA1+pXqNZKWiDFu3BEY6m24Y4kohL2p8lOPM2GLxXneEzXzI37p5A7rkahkLhxEiq3
	IHYEDgCoaVcKaUlKUkpFbuXuy2p06sAvpQNlACs9YUGW8RvkMllOilN3/JLuf5VVJyLHm/mQP7h
	8WAkszkCo6sy8z3surGvfWNzMZNr7cItQF3e/HWI5eWB+TnLI3Q=
X-Received: by 2002:a17:907:6024:b0:c41:1e13:8891 with SMTP id a640c23a62f3a-c513a88b0e5mr2212553966b.9.1796223154681;
        Wed, 02 Dec 2026 06:52:34 -0800 (PST)
Received: from [10.10.0.155] ([85.105.252.11])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeca8dsm1385114366b.75.2026.12.02.06.52.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:52:34 -0800 (PST)
Message-ID: <8c60927c-ba8a-4994-b121-7e259acd5362@gmail.com>
Date: Wed, 2 Dec 2026 17:52:29 +0300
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
Subject: Re: [PATCH 1/3] platform/asus: asus-wmi: Fix NULL deref and integer
 handling in asus_wmi_evaluate_method_buf()
To: Denis Benato <denis.benato@linux.dev>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones"
 <luke@ljones.dev>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261202-asus-wmi-eval-buf-v1-0-640c12d437dc@gmail.com>
 <20261202-asus-wmi-eval-buf-v1-1-640c12d437dc@gmail.com>
 <37360523-462d-42f0-98e0-cf45d4646398@linux.dev>
Content-Language: en-US
From: bartu alev <bartualev@gmail.com>
In-Reply-To: <37360523-462d-42f0-98e0-cf45d4646398@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/2/26 5:40 AM, Denis Benato wrote:
> Hi and thanks for improving this code! I leave my review below.
>
>
> This code, after applying the patch reads as this:
>
> if obj is null and no memory is allocated go to deallocate memory of obj.
>
> I understand that you are preparing for patch 2 and the __free conversion
> here... but probably converting it into __free right away would have been
> better.
>
> You can still split it up, but patches need to have coherent code, if you
> really think the dual patch is the way to go rename out_free into
> asus_wmi_evaluate_method_err and move it below the kfree and
> that way the will be coherent again.

|Hi Denis, thanks for the review! Good point, jumping to out_free when
obj is NULL reads oddly. Patch 1/3 is meant for -stable (back to v5.17,
where cleanup.h and the -Wdeclaration-after-statement drop from 6.5 do
not exist yet, so 6.1 LTS would fail to build with __free()), and patch
2/3 is the -next cleanup. I did spell that out in the cover letter,
though I know u rarely get read :-) Even cleaner than moving the label
below kfree(): since no cleanup is needed when obj is NULL, if (!obj)
can log and return -ENODATA directly (matching the ACPI_FAILURE check
right above it). That removes the goto entirely from 1/3 and keeps 2/3
from touching those lines again. also see Ilpo suggestion|


