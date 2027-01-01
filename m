Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812593;
	b=jdzLlZ8ToI5FyF88mRKdmGp1Yoc6fMcWk8xjMsxenJ9pOPCpHctfhY5L4mUP/gQ0Lr0I
	 IxsploBL7oHazFSGl6RDTU8qf9rZmj5kj62RIF3Zo3NWO1OmBCsd9T4MUbnRt9kYxLc3e
	 aR7Ct8Ip0E/34H7ZHMylK88pZuLAVYHQyMmxoCUHZUr6lSXsCjyq727lAGaV2HlD2sDwD
	 GnSXHKv/QEGAksT2bhnxXSeL1GWA1EU9ud7waG3QW0IHOWwAYhEYln1C/pVnKWLadeqF3
	 SGCnfRubzGLKuhwlghgWaHd2Q7TXTnKy6iM3gYBaP2RZQ+5/Ox6PXJMtCd3FEWK1ujg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812593;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=WOpd65qlb/nn//RbhrrGahcNScuUPcaWn0PxGEr+tbk=;
	b=ZLD2OxpnjkxsC8bj9lf4Sa5eVmgdkRMB6xC8ObfKtVb5rEMJ7gnKoEpLwbbR4TzZkjoq
	 X3orz4g988EUsK95viz1+Bq9rhcXT6QQKe+kJWVhZLNnUPIG4M3Bi4ZkLcqBmilEikrbU
	 Udb4MtBX+EsSGVu3xgR8vZZ6iu1Q3Z92PoJoAy3r0dmgojnUBD5haj83TRwAG8Rn5wskZ
	 RNEfrYdRxe+apmrUtqoKkn/QOJPF/KCmrmjr1gSNxtjfQASoRQ5u5jfgcd3yl67K25PQB
	 8FgVduVp791YVaqomoQrYVEiRJCE8UzUO5X6EeQWWCeE1YUXkAakLZWpY2lrLPF74qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshuagrisham.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4B1606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 14:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE4B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshuagrisham.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5607be82928so145083061cf.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 06:09:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812592; x=1799417392;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WOpd65qlb/nn//RbhrrGahcNScuUPcaWn0PxGEr+tbk=;
        b=R0p7l2TJxaX//u2tZRexFfoScgywD6lcpXGPHJFXkP9Mp8JJfsl9i64VMwKw5wLqut
         0COvTlDyU8OikMDQejSkohjvWFEfQNwrQr74fKSCe+rD6Fc9vK1EZfZl7hRBsQDdQdDy
         /vh1bb84AMTMfDdHlDo4FF/nbQtnWJ370gtDd1RQE3/gY1RChML6wjeeuu4cEWtRE8b6
         GpJ6AvkCEI6UDq8fzcnrMewbHA79hsC2dU7zXqB9EAXmIOWJ5iCugp6lDEohnrrxq32m
         tBqHTfs0BMUBpeAR9cmmrq6H9/jOyu9YgAUmArViFN4IVUJntBUqgf88ytKEeeiwOH7Z
         9aDg==
X-Forwarded-Encrypted: i=1; AL+hErEd8bYMcjFbR+/wyF+eyrSl5vtVghrFnjxmOee5tmbtRIHSpJ54oFgSfmEsPghqBFCfgrHv8Yuo7POG/FDdZXB9AN1m@vger.kernel.org
X-Gm-Message-State: AB4q+uH1V6/JfXFxGeiBAiLFu5mB7K6nNQtIbzswq4xVemtIGEHWz7A4
	w27zSMaAeJyL4qIzV4uJpmAFjhjUmZcMZe+t/pEDY6IO8Hq8It946VD3erXQcSro
X-Gm-Gg: AZFdTZdmLU0GTilHNC3sDKsnbHP2spN/O+LUSCoe9N/rciBINIvwc/HX4tf/tFS5Kx3
	lNcTxKsyS/o1WhOXa+huKI5FJTUu3xHbD6Y94BW6JBxk0PivgHK1p+av8xBGYbZrpnMg2yvV0MJ
	UBbp/fsWZNE811iFEzQlbyib2obchNhafkT7sqFAhjLRI3qNW2qddMw7dlPzSpRH3mxbMWVfpCf
	yiAIV6mKTSvXc8HnSc6vfUqpFtw3MHwX6XOnYwbcoK4sRQ8/87NdQCY6nlNcFrpsxEGgV43d36F
	luawNRi/ifdnoKMzdIMDhoPYItH5r2CH7sbPoCBVJ766ADuRDCffdww1l9RR2MRpalzrtpPfCT2
	SOZ+ulWj1LQkyAsJ5EXXblYWxPjJFDLcMhJ+7URF9tRVU7CLYL8wmnw8Uf1jzEp9ktjE0mS1r4C
	kMUWTHAp3W8+m8ik3VR1nw+8/3uydfOQcRupTTHcAA26G4n2gOWQtHvnW71RTj9QBUm3vDm0+9F
	PxLok2Nu+poMxcdYsY1VN2UQsD+bBoP3OAOi9zV0TWhZybjl42liV8rfXW0dTXxrPyP4fqlHZjQ
	yIiVSWzho8dDB4hHKbgXaZUKr2UAfDoE6eHw+rtDdspJ6jl7G0psKk+1JW51ySjs9rfRKEkLjmc
	CcRdBSb0PmVZVsKrzag==
X-Received: by 2002:a05:622a:44c:b0:560:20a9:723f with SMTP id d75a77b69052e-5608f5142aemr556200341cf.73.1798812591673;
        Fri, 01 Jan 2027 06:09:51 -0800 (PST)
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com. [209.85.160.177])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a698462sm323646091cf.29.2027.01.01.06.09.51
        for <platform-driver-x86@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 06:09:51 -0800 (PST)
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5607be82928so145082881cf.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 06:09:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE17tO/YNuOJCwjklDmfhDmtx5yNfampBr5CNxaUjqBH1puYhNbam+IUii/OHky8YZuestRgv34SaPlky+mQxY6FLXo@vger.kernel.org
X-Received: by 2002:a05:622a:1a93:b0:560:8e21:f54d with SMTP id
 d75a77b69052e-5608f4d4e5cmr576736111cf.29.1798812591161; Fri, 01 Jan 2027
 06:09:51 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101060736.804104-1-holybaechu@gmail.com>
In-Reply-To: <20270101060736.804104-1-holybaechu@gmail.com>
From: Joshua Grisham <josh@joshuagrisham.com>
Date: Fri, 1 Jan 2027 15:09:40 +0100
X-Gmail-Original-Message-ID: <CAMF+KeaORCVSHAkks5PAiaM51Lx3_MWyRgE7wpmk4KMr3vL+MQ@mail.gmail.com>
X-Gm-Features: Aa3M54qO-1UGeooVwZe4SdAOjCRtf8qHag4h3GCPdZl1pzTKUh_hF3hREeniGrE
Message-ID: <CAMF+KeaORCVSHAkks5PAiaM51Lx3_MWyRgE7wpmk4KMr3vL+MQ@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: samsung-galaxybook: Cache charge end threshold
To: holybaechu <holybaechu@gmail.com>
Cc: Joshua Grisham <josh@joshuagrisham.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Thank you for the patch, and for measuring this so carefully!

Den fre 1 jan. 2027 kl 07:07 skrev holybaechu <holybaechu@gmail.com>:
>
> Reading charge_control_end_threshold calls the CSFI ACPI method, which
> triggers an SMI. On my Galaxy Book6 Pro (NT960XJG), this stops all CPUs
> for 2.6 to 6.2 ms.
>

I see the same thing on my Galaxy Book2 Pro (NP950XED): 20 reads of
charge_control_end_threshold gave 20 SMIs and took about 2.2 ms each.
With your patch there were none, and a read took about 0.2 ms. New values
were also read back correctly after writing. So I think caching the value
makes sense.

[...]
> but without the suspend and resume changes, since the driver has no resume
> handler there. Those were only tested in QEMU with a mock SAM0430 device.

Could you test suspend and hibernation on your Book6 Pro with the current
driver, which has the resume handler? So far that part has only been
tested in QEMU.

> Assisted-by: Claude:claude-opus-5-6

This tag is no longer used, and checkpatch complains about it. The
explanation that you have in the notes is enough.

> This applies on top of "platform/x86: samsung-galaxybook: Skip unchanged
> charge end threshold":

Thank you for basing it on that one! As my patch is a bug fix and doesn't
depend on yours, I think it can go in on its own while we work out the
details here.

Since you already had it applied when you tested: if you would like to,
you're welcome to reply to that patch with a Tested-by. Only if you want
to, of course!

> +static int galaxybook_suspend(struct device *dev)
[...]
> + galaxybook->suspended = true;
> + galaxybook->charge_threshold_valid = false;

I would like this part to be simpler. Do we need galaxybook_suspend() and
the suspended flag? If galaxybook_resume() just clears
charge_threshold_valid when it finishes, also when it returns early, then
anything that was cached before or during resume is dropped. That should
cover hibernation too, as the restored system also runs
galaxybook_resume(). The worst case I can see is one old value reported
while the system is resuming. Or is there a case that I'm missing?

Best regards,
Joshua
