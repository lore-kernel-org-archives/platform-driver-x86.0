Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685127;
	b=hqS5zr/9pXLvepSA3vYJxXwLCZZrjjOpz+N6VytsQE6qbO9FxkmuP75Bf/aIm4SC566V
	 hO/stSuwA2gmiaPbqHelwsS71piQvxfnjbZObwY7RTjjGUGXyidWZqFxirrPuOSpHcfb4
	 DvbZTNN2clHVxKIwVxfGw29s2mMqJHhgXA5hKpUffHF0cjThjShFwY780hB88C0BOyImi
	 7EZ9OsEMd5WCXMZDec7Tr18fqDhZNrmvfmJd9gAHcGqjQ8WpYC8nMrEkTbTD+DWERCIAE
	 1bR9SnexlFGzBx4E99SvgRbHwdJO4IQ28lkgDt8kGc7N0m97TPR/tJLJ5vRgD1NLsQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uDJcpjwgtAfKHZMGhshCH61FsvVtQ0a5HMkmn0pcE1k=;
	b=K2B/klZZRepZ6hSPGmqwBWmulDO5f4v2v2tWwvpiPRMqMKPoDSHN+bHSd8uwUPjxofhJ
	 0ez86jtGZYZy8xJAHDNzG90GMzuDlrPTM6HOaDCwngy+NlgHWLT5GJdDWPixhdSzhc+I2
	 nZLh/B16jEB/fiurLp5cqXJ6eb051kitUnzbfdWkPwcDSSN52Zio6iac51YXJC1PoRU+X
	 /y6xal2n5uA+iH0Ney5GQ8r5swPMeGjpaRao75dLQSPgApDCE/dKJ3Zp+El4HIiapCG+q
	 PiWrS0cSp0WyQYhk2I9TT6/Vuq6UL22eoEJr4xzqlAFrD/o16gcQ8G/fCeAUd5UgBRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfpPkWp1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A590606A32D
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 23:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A590606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfpPkWp1
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b035644debso3055621fa.3
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 15:12:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796685126; cv=none;
        d=google.com; s=arc-20260327;
        b=meCHft/QGQ7AeC0eNQmzl1p3tplKHAfTuTBqDNWRplI88g2+TpPFv8cY7V7eOy+QK2
         iegoZAcomZpDfLZKRttBwDpv3uLdAF9XgVFi/A2JOiUBo49j3/bNuqrfm+CT1pMjLfDR
         YvV/wH0FpD3jFRdcIy+F4KUY1lRQRWcHrfpAGOveAH+y/bXbNTz0naHRjfsdXreda4ln
         hBX0f16G5Jp5Eg/taRyeXkEX524MQIEbnKG3rINfhSStR1k/PeXlNbdXeEBWdOeVA83t
         Uvw32Vljqp8MF0Qeh7qmcK9aklvsed7Lv+V+bUDFSgWMXxtJubTR7qCavZqHGstVpb7b
         tjhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uDJcpjwgtAfKHZMGhshCH61FsvVtQ0a5HMkmn0pcE1k=;
        fh=XfI08VBsp96CPUytv9SSBsYp4aS7KZap7/NDuaQ/sXw=;
        b=nDeXzVTLwH7hyYkBEDejqyVqYWhCJ1VE2ZMH20bOOwC4mylsJtyTysufADzLwxe63P
         BTfWLU5XkCDw6w/S8PynY39QiT+gXWXFZ88CPnsT06QrTmK4Vy1LKfz646x2blCElvxU
         ty0w04E/J5U19i6nAIzmGE8jtolnMl6sLpGniqI9RvlD5g/+ZUuhlF1+nHf8QIj+f7U1
         /l9XUYkZ340oyu2SAtp2vCNRPXb5tbFDHb7g6IGb/vFNouU0hX5CeSOtmIcB1ToQmVfI
         FNdN/KNrJdS/yMSdwpvR8d94KohdC/slzY8RM4EuzwuCQRXJc29WXLkC63hwmsIkQkgc
         33XA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685126; x=1797289926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uDJcpjwgtAfKHZMGhshCH61FsvVtQ0a5HMkmn0pcE1k=;
        b=DfpPkWp1khkkEZjq6rJ9KttspDUai7iUL7LFGFzxuKjyzT3PI3n4KbbDOUA/gpZflQ
         Jydc0FBT1Kjb9DwRxCyENEwDZafC7VDUZMnl0E/w9PsM0+KqizsTXmPATJJMrCs+TL3S
         /SgW8ANbKxE4frhA2z69b5v8cvbeTlsDnSfkm5BwI/G3oObTpyJzpJhW7VfNJ9xQtLBa
         4VCb13d5A1ZpwbbR6N3+JyMDuWltTeRIyK58JqlOyTe0kPb6mMmL4dAM5ohwK4hV7pOJ
         LuXmvL1+3YZAagV9JYXGbVJLgI5yVlPRoUo6+a35Z1NHDa6oWTtNe3h8paPM3bceJ9mN
         Vfaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685126; x=1797289926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uDJcpjwgtAfKHZMGhshCH61FsvVtQ0a5HMkmn0pcE1k=;
        b=RDGlI9gytCzX4Va3YspC4uUvY+/B4xQsGZ48lkdR1OuCo6K4tMMgjh0lLd7EAFV8PY
         PWAHvT+65bCd0OaffZM+COey5ww2qHP+MWsjVE9q7CpYWRG5oUs1ki+uoHW2wWZFZ91d
         ps05ex9qx3WdcGHwSzhw4jTjJN3SbimkZ13CJRrROB3L6J/YBRBmlggQagBPbdhVs5pJ
         Uvw5Jdm7VVEQ/SPNArrlWyBQ34aa51GlX4X8P3Qlw4CNJaneGcIRs/ZA9kWPzqrLmcHX
         TnjvkU4vC/KBj4SvjcHaGqSvZkN79PR0JqASTbB0kjb9SDpRrV0Hy15dw/ao+NDJXjVL
         1EEg==
X-Forwarded-Encrypted: i=1; AL+hErF7CgTqPy0BU5qQvi2gqFDde7XEfs6knKHQeTMtQ+HmYL8HstjmquiO94yaZ7AVts9eBEKaSk5ArSzomfKUq8grwAEy@vger.kernel.org
X-Gm-Message-State: AB4q+uHyjAq6IBPJUwPv99/lQQHZfR30+hXmHBCsTi6pjHmCwRocQRD1
	ye+YVf/waOkpAtm8kvCbcZwom0Pom7aIilzE1FgZHkdmjN9NUB3pGffD+ZJPUIiU3FHCNpS7Dsq
	IT5zdnfU49TS321rjfAzhNbSKvFXe/Gg=
X-Gm-Gg: AZFdTZc3vEovJ2BQGE016qzlKSoC1sLnnq75792yZHqVSQmP2/Sco/p521dADxEGQEY
	q4bmeDx/bH5XE7+eEPupPuTqqQBpvSt5enhtXjKRuSCNUy3x2fWtOsVWV5dSgDKrsFtCKPRUK3y
	f+yGoct1ner05gj3N0LN+LcnOXy230ROXCf+/9SMErs6wkZt56Xe/xFfECegctTn3ZL/YsK0Lpx
	43YX9+QDNNFSkfBIDNhlbSsXJf6eltcc/qTGZflfcflYdvSqhuoTlCpLStTRgG2XyCPz34Mv38h
	Nd5SQnqLMnC2wm9jIcLvaaZXNY8pUgBKMyLWah0Wxjw1TeD5ftQE29Vuz+nZxVxMzzzOlVftNXl
	O8rERW1gPcOZt8QLlZJ3qOWYi9AatQh53ypiVD1YAPO0r8yF/SZM06JaL5ObklbkQqk94WQuF+P
	2JsiBGKQ9jx5eDhmLmuyVn8kAcaIQ51wwGDSpkkXrMFNbIOT827mS9dXJM3Kt4fw==
X-Received: by 2002:a05:6512:2381:b0:5c1:a403:628 with SMTP id
 2adb3069b0e04-5c3861c5ce6mr2804743e87.51.1796685125379; Mon, 07 Dec 2026
 15:12:05 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204115429.177264-1-vishnuocv@gmail.com> <179640976862.24655.8018587857197070381.b4-ty@b4>
In-Reply-To: <179640976862.24655.8018587857197070381.b4-ty@b4>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Tue, 8 Dec 2026 08:11:25 +0900
X-Gm-Features: Aa3M54psN-KFlf9RzkLtShBIOUNOxIOmQTs4-aeAivrOlLPjXhSrwWCJWvIaQn0
Message-ID: <CABxCQKvh7HHv5VgXNrXm5J8=1sZqGGdERVb2L38Y+Ha2U=99cA@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] platform/x86: thinkpad_acpi: Add helper to read
 fan RPM registers
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J . Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>, Huang Wei <huangwei@kylinos.cn>, 
	platform-driver-x86@vger.kernel.org, ibm-acpi-devel@lists.sourceforge.net, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ilpo,

Thank you for accepting the patch!

On Sat, Dec 5, 2026 at 3:42=E2=80=AFAM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> On Fri, 04 Dec 2026 20:54:28 +0900, Vishnu Sankar wrote:
>
> > fan_get_speed() and fan2_get_speed() both open-code reading the 16-bit
> > fan RPM value from an EC register pair. Move this into a fan_read_rpm()
> > helper that takes the register offset, so the following change can add
> > another register pair and a different read method in one place.
> >
> > No functional change intended.
> >
> > [...]
>
> Thank you for your contribution, it has been applied to my local
> review-ilpo-next branch. Note it will show up in the public
> platform-drivers-x86/review-ilpo-next branch only once I've pushed my
> local branch there, which might take a while.
>
> FYI [if applicable to your patch], as per Linus' policy change, also
> fixes are mostly routed through for-next unless the fix is for a
> commit introduced in the most recent cycle or is clearly a regression
> fix.
>
> The list of commits applied:
> [1/2] platform/x86: thinkpad_acpi: Add helper to read fan RPM registers
>       commit: 9d5a71c29d7bcd302d9b39aa8fb9e157df15935c
> [2/2] platform/x86: thinkpad_acpi: Fix fan speed reporting on X9 Gen 1
>       commit: 94f56401ac6e9316708574c40d5b87ee125459b7
>
> --
>  i.
>


--=20

Regards,

      Vishnu Sankar
