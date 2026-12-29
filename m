Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798572963;
	b=KB7hnJgNSkQt6aCSdot7hWkve+nvTnuJ+vSrn7HJsSnIQl7bLuUjkwoYf+rAJNnamGpK
	 S7kOCcowfEhaGHA+bNk+/diG6CRggsmwIy/r19B/GOx1fMdki2YFiCfjkCRtgF+Uv8Vjh
	 5kJwmbZvQC2Ur9RJQwDJvCHbgQ4Uq6MTdWYaTbs7ax7jMcXPurSnGOMazc57ajnDiTLsP
	 ASXG4hgf+qLbhNNRiajziwc+7ljrxq0WwaXcg1QyT60XeNVTJbm+3gihchcuW53lDlCsI
	 jqb2KkZ+poWl29tG2j66QmqHRURQj3Gt3y8VevVmPZXAlgf7dExkyvA6sKsE9Qa9tmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UOndtIeZdN+uWF2SfJNDxmMuylTwiQQgEvw9Tg+30lc=;
	b=rmx4sJaPEbJyESBKmuDBV2zFQT74B7+T4mpKmDFUVRmsn9Bn4HBVuDewFu4DUkzikBLe
	 /H77nerYXGe73namBZAB84rwEJSAgh1qoqeimxzVQgtGekIsbFF9OKq5hrziJU4PHGXy5
	 qpGnS3XCAuJzE4tmATjNXjAqcmYW50HKwIHUbSRzPtdc9guKoSDf8o+D9gEhjJ8jlVFRT
	 SHYoyqwEiMACZseHoCaKBQMH/YfOiJPpoekt0+QTfeSICwQ9QqVzmqGybfLH7FH6UN8Yp
	 QQt5vzKGQEUeIY9I/nIqN59lz632OGOAvKwE2taQ7Dm3ZKGaf7cDToKn41Dwy0PxHEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJCMoU4I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FB9606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 19:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32FB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJCMoU4I
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5603e0fe3bcso74711911cf.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 11:36:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798572962; cv=none;
        d=google.com; s=arc-20260327;
        b=N9lzH7Ji2Q5PojrQZzLnCFouUUiLRMaLpq8MlrXHfMIVNdXU1ERvSAtOxAAIRA35VM
         0kDA2PExJ1H02GbXgYCZYXZb137PnlzRllfPzTwcyLJmaG84b4ROKZn1nmM2gQnmr1Gb
         VGTjk3JxBDbVDaxvRPFo9EJfhu9oAHELF+lv7qFDiZHI/DkbGPRqP/FLO3uH0El19u0h
         T72B0dKdXPIPB1B3tbVHxze5DDIBotkNie0IppHwDharIcnI1Aor/r+c19IwLVEkaB5E
         NHCgKG2if4KkkxzSYijCtBbpJ5VaG9dJffNtYyfdL1Y5aulokUf+VH7CwTvZ2AuAfpF4
         yTYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UOndtIeZdN+uWF2SfJNDxmMuylTwiQQgEvw9Tg+30lc=;
        fh=K0tBYzcrShPrwzWx77u6GhZWoMgxReJxLshjYa9xgMM=;
        b=lv9rRpfwB1TJnhp5aBWROWiGNUzBuqTyR51144Q6vSyhiCij6OeMXILyvkVL15HZv6
         P6tYM3q7r51ZF4ad8ETSpSWD+6WPVLviyjSZ1QAo9PG2Bq7yE/yO0sC8cJ1PcvrDW5xz
         NQ2HRMJVZhGP9Q1wjbmoZ+eobsUIATNu58/e9jsXBL9bU4PIAnRr1+JmX8M6+xhyG2KE
         P8lymmokJszcqHUNx4VCPb3wMBFN9xJv08H7XBwam0yapW4+u467fxM1QpAos+kJR6pR
         KXXHdiBHi8gQbUs0Bbds+TCcTKLNNxfYdUbY28Z5f77khzZiQkEWNO0sbTIBLVpiUgXr
         zRlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572962; x=1799177762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UOndtIeZdN+uWF2SfJNDxmMuylTwiQQgEvw9Tg+30lc=;
        b=gJCMoU4IdC4CZo+fCpSv46KJlKH7QhfJmr2Vy30H4KeelzT3dPgKdWtIFXm63FncDu
         AsDXMhzlksM2ol3HRtFBbxicbuW781RxY2dEelQKxLwjwTZxCVpiuBBZBGx49oEYYhSb
         9KNuwumC9C68ZgR5sPp0dGh4Z55BajgUkfJj0enAUyp0hZD8xwImKTTNjpErfvuXDIs3
         scsXec10G03IDedDRZYr16vA+7wY0YIn423gfFZL+7EQcSLpcNZP0e52J408dV7PksS5
         HpacuSxZ4hQC9OhS2a2TIA0LbAk7bXdr66DEJXF70UIi4w9LYH6zNidCrUuhNDbTHfBQ
         irRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572962; x=1799177762;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOndtIeZdN+uWF2SfJNDxmMuylTwiQQgEvw9Tg+30lc=;
        b=ZVb1e+HUfhYzBCIeTl98V49Ko5LJ8S/Kg6ySlEmPG+mB0/xyxKsKllsfxjLg2idC1l
         zaHsxNskJLNtNfIlhkobTsb1RMXHRR1eJf1HAC3cDYV+j+VEzddhSvCteytDdKpljDYb
         ZJRv5Ug3A21qW7h5E1ljixt91twnsKlZpLuCzzQTahLFKpX3OIHy8icEqr5iDHO6yBZt
         q5544I13zPcDYuUMxo4P8KUDcYjcEqxmdDOc4BoGBt70pV2svC6y0idhVapazirEfk8y
         4juuwIweDaMy8N77dmrwXnFs4zjNB1dbXrYItGdxnvfIZSAgytxO17hPJvl2YbkqN/Lz
         gm5g==
X-Gm-Message-State: AB4q+uFG6wBu6Ya+p0jBuYyZQqfdHXHMO++3SodkHoiHkFllvCcIfNBs
	oZP2LpLqBDtRycZOxxejsPT3pB9YiOSOY0V6ub69PL/K38RTzxorZc3/Y1O12VjA+z93ZKysWu1
	18c7zV5JkH2q261iPn4bun4t7TtFkEMk=
X-Gm-Gg: AZFdTZe74c8/pv/5P2G/yMKpKeEotUw8usx1bLXYvGfOYA2gWgblVANjkbjrQkDBDIz
	wcoTWlF1xuta29pfXS51HcGA4gR/4dasl1UIJjV64rwc7lckAc+iNcxr3U6DVeZJobCO082O2oL
	Y6CwZ8Aecgml6IF7ERTGGxmUq8g5wzhzEiOQlOi//ONGphzqmExcNU75c2p4BqoeA4TuqEsvm2J
	mxzJj1nJPVf2J40eVRbk4NsKopvH50ZqxULwAvNiuOlggqr+MPdtHmNyVbYhzR09r4d4qR7zTA4
	YkcFeEU5Hjnq2gleeNbgzGxh/+NOjOYMFiJZusV8Qn/VAJRFnmNb691Y/+iwOEp4jIYj1fiCu4I
	jVHLzm+UC/HWyXAgDGlpjKeaUI5HdqjoS5eOAJ0oAfizTFRNwBypz/Us/GT9z+yi1MPnEY2A=
X-Received: by 2002:a05:6214:248d:b0:924:9319:dda9 with SMTP id
 6a1803df08f44-9249fd7edfamr425720166d6.21.1798572962009; Tue, 29 Dec 2026
 11:36:02 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227224340.412940-1-aomiki.iki@gmail.com> <azHS3UC6yy3ir-fc@qby-laptop>
In-Reply-To: <azHS3UC6yy3ir-fc@qby-laptop>
From: Alexander Afanasenko <aomiki.iki@gmail.com>
Date: Tue, 29 Dec 2026 23:35:50 +0400
X-Gm-Features: Aa3M54pi39dMIH64mOs8ScNldjHME5mo4UfEu8nPTnvi3BUSs3S2z21ZrTrSW9o
Message-ID: <CAEriyu1WVUCvRy=gz7Z+QbeVFHhoLJKyBrkAgr+Dq_QeJD+bvw@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: bitland-mifs-wmi: Support Full Speed Mode
 on TM2135
To: Mingyou Chen <qby140326@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, 7z0423arsenova@proton.me, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, thanks for your time!

On Mon, Dec 28, 2026 at 7:13=E2=80=AFAM Mingyou Chen <qby140326@gmail.com> =
wrote:
> This is equivalent to `.battery =3D false`.

Dug deeper into this. In v2, I added a battery-specific MAX_POWER
entry for TM2309 instead.
This profile was implicitly allowed on battery because MAX_POWER
wasn't checked for AC.

> For example, we add the is_visible attribute to bitland_profile_entry.

Since visibility depends on GPUT, is_visible would have to be
a callback rather than a static attribute. The callback would have
to be evaluated on every lookup.

I assumed that GPUT stands for GPU Type. And from my testing and
earlier discussion
on TM2135, GPUT appears to stay constant.

So I decided to evaluate it once at probe time and store the
result in a capability bitmask. This allows checking profile
availability throughout the driver without repeated ACPI calls.

I'll send v2 shortly.

Thanks,
Alexander
