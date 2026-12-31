Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798738880;
	b=wS7bfr2TMw3AYYJEr34u5aGHa3kvAgd+bbhO2YQlgJWVLLozV7M3Av8+MmznilAHfdCk
	 miTmnw9lEALKdxN7ZHlt6W11ZoU8FMxBisEc0uBz14jPYYscT/ZzPtuFzZlx7OISXSWGV
	 3RO6vteuN4ikbefcUcjFE9XnhEAMJdbKT58CT1m4UtVdb7HAW702K1OqydVvbiGk3xINw
	 qUlP33CRvyh0EuCebemhOb7BtJenS6eyxBGASwcSC4HALOewKvg2EH5aRDw1Dcc1rqUK4
	 BVxLDreNfI+doX8YVM1ZcSxBxn2/nyeVpOBWIZGLxT9NocnucYfuryF3WF1JAB5xeUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fvw1RcCnGgLTQe7qytTKuGnLneJ2sjsWKlT5K49kvwg=;
	b=EVG64TjO0I3OX0/OeIRJ2WQXJ2ihXA5tkCfStTNiEHXEbx7Mk/SyxEFMJlR6zoOWKMAi
	 DZHfj1YtYhAdU6W8Gh/c/ykIbmlq5gfuTklBbc+tftk0+GsMB26IIRQtipArv7EmWvlBF
	 UsNfya3KSpfRjAvvQaNiOvAkMC5/4ddA2sENb8gGpCoYTchjts7wH+ix2abIY/VBk/Oet
	 d3JRI3pbtx6jV1CoFq0am8eyFeYWkH9IMlPqhtmBgOIYovKHAglfdPt5SAE25gZu/8ArK
	 KVJQaX7YEusZwl5qCW2RVUk5VgHZLi74zxz8gisszYBM4JEVFZStoAFMlCAwgm9CR5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPo4wWJi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD70606A683
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 17:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD70606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPo4wWJi
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so13090444a12.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 09:41:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798738879; cv=none;
        d=google.com; s=arc-20260327;
        b=QB9R2p/1Yh5beADErivh0jnG8fe2a765pfEUMAq1r2tzChUV423iwFVHU0xhObva4I
         1tqvmkKTs40N8TnmXo4nXN/Q4AJcsOyKCTnSbYZM++/G/Al1anmhzEG9Wnh0LWjvXit5
         Q9WThzIcB8kSf59QcYmnhI8S8U796btwPjRMseALbKB6+fHj9hLHvHcjBO8Fq5RwaLAg
         lRx19EO0URkSRJSDp26vgzla0Lr7rBXKFCkBp4xVHTs3dgXYbF7thsMScAOg3b2hDXcE
         Rtq3gVbyaG4pVLzK/OgY/5xTRgRA7/aRlAIqdAT0YmbeFu/J6PRmWsGAmUEoKQMxZLr3
         Ix4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fvw1RcCnGgLTQe7qytTKuGnLneJ2sjsWKlT5K49kvwg=;
        fh=LkOCnIW9cASlVEkHGLNLuejj0yldSZP74zr1UPFtW2Q=;
        b=G4Up0T5X578VBQLVQGR0QndO0DPiE38ndjmH8Rym6Z0m69nRJVv+4mi6BM/Yy2yON6
         2n19j4oq8G6N1koENeVPbgBJa1LuIiDW6mKrXTDZ5l/HO6oFJbnnbhAnwRcroPSEbbq/
         zQGa+vQdwNIy5qCAObsxzOWY/tTmwixg3oeCJ5yBYjz/+OQJO36cfkakNkem3JWBd0Zc
         v6RAM+I+NicsOscGeI1L2BQ67FhdZK9S0dsWBawnvG/maOxLjbK9ekF6dgfEWBcju/Rz
         57q3QtRAruYzkITCEWEbUqmHNK1gPvDsxQfx4cEaHxCFAQaqF2C5ZkmrV+XM5eMH6jSU
         7OLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738879; x=1799343679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fvw1RcCnGgLTQe7qytTKuGnLneJ2sjsWKlT5K49kvwg=;
        b=xPo4wWJiFnzTOsju+G5zEluQGF3sJ43lS/QAIMpBeRkLKfGzl+a5uA08gu49KrhBVC
         5YNPi26QNUss0V0hET0wWjGDGwIG5/t5QQJsdd/F3XxGWXQHw1wVr3YJ4CVEuWM2gq7G
         eHLUCK+azgMw6IZaP88x3MNBytthMYLiGt0LsVxpqFKQWyd2QHuJhqwJDCL+QYHdgl8R
         ZbMSJ1I6Dtumaf2b6GlCXQZzjmP0j/x7Nv06iS7DPdy7/H3AYfq5pTYN8XGFaNIJxMVq
         eTDcrkVHE0CoNp7s74gwRB4UbDZQ2GAkA4GO1RySsw3nmZboLiLKrb5qSeIMKSMMXIt0
         Up8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738879; x=1799343679;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fvw1RcCnGgLTQe7qytTKuGnLneJ2sjsWKlT5K49kvwg=;
        b=N0kmpRwVyJVYj3oYh08ZOlJ6zit0mjN1BGcdtzPPHpEqlcoUhZZ9LOkOa//j1i5RNz
         FdmE9pdQD0BoNlyZUeOaO1oVK4V1Bs4FPufEFY0NVlqsR16tAoq5IU5VugAcmIHZpkVh
         IjCCpA7ZiwBAn6XdqaOlp7eGF8ybnpH4flKUsDER2O+Rh8NQPDdITwPuQsvg3vlBtt8r
         TeI2Cl9tWi5PhOXhAGlNPvMAm50nEbmSIasXdhwv4ADxC/f0BOlpgwVvDhGDE7yvFbKv
         FWKiV+f6IM5AsHexYWo5g+y566fbiCnCqETecqVFhA6EURqCV8Rj8fOMcx/Ybuf2qXFT
         arpg==
X-Forwarded-Encrypted: i=1; AL+hErGJyPrmqQ3TwDrxPOM8RBQDJq9TdF0jSUB7MNalLs7RoeDVqOscyArTE7oEzvQFjRoR3siva9nBSys7PQXCPsDV1o9H@vger.kernel.org
X-Gm-Message-State: AB4q+uHwiPXTXH6wgqnHpFoIY8wPO/KvvCv7sz59CpGffzi1JnpKpHA0
	bpYZqk3FlZsgfyTxyx9sIFgmxLq7ju2EoTnEiukI2UEgzItDE2yevFnduA9T9je06nzwExVy7Am
	SZ3YauxAZYTTQuGH2bf7peXwsRiDCecQ=
X-Gm-Gg: AZFdTZdLvoc4MCMqjYxoFchtClp8SjiHIJ4XQed4hcVO96+6o647cvckjCFUx8iCB/Y
	C/3xvbFKJLSFpI0dhDb/2n2As3+37ziPkP5lpwX41c8nVY5WW8TFCqdfK/2kjf6NmMfEnaJwb2w
	fQcgQnYQWLPE5B3EiQ4tEd90g5fEcKQaWQ83yk1f6sD25X1FXmyaARhOiLEZX8ap6eOoTc6gJBX
	GenbdO5WLBuB4k9ZPLh2xpcm5gx65MG0aXfwEf5dB5Mktpq4jEF4qjFhQECMU8wTv3xHidPhJiD
	t3CvFK9/zzWixXmKwTJgP9vPxVNoXiGWl15lmCunZJi47PhQUT/KXJAGFtyow/0RX51PV+6CIP9
	oQS5W03i/n8kNP5+Afrir8+MuMvWev4Yg2ZMXJvbwksmCuWNK0bnHmGf8cGC28kbUYITQqEyTkO
	z2VojBQURWi8D9kUz4Nwwpof+aG8tjlZ9pA67MDth30tMzCjZPdDO9aMl2ai/oGCM=
X-Received: by 2002:a05:6402:3511:b0:6d4:6896:c6cf with SMTP id
 4fb4d7f45d1cf-6d46896c99fmr13327138a12.18.1798738878636; Thu, 31 Dec 2026
 09:41:18 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231222258.78200-1-muhammad.bilal@linux.dev>
In-Reply-To: <20261231222258.78200-1-muhammad.bilal@linux.dev>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Fri, 1 Jan 2027 03:25:07 +0500
X-Gm-Features: Aa3M54pSVWqvW8uyhM9rD13IHOlFW2bJ6c_MaVg6ezudvFzZ0UYJvKP6Z4naWrk
Message-ID: <CADqcGBnQ1VuWm1RNKHG4x=M5+HQKHTJsLFf33ddzTRDurDK0rw@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS, mailmap: update Muhammad Bilal's email address
To: Muhammad Bilal <muhammad.bilal@linux.dev>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, jorge.lopez2@hp.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 10:39=E2=80=AFPM Muhammad Bilal
<muhammad.bilal@linux.dev> wrote:
>
> I now use my linux.dev address for kernel work. Update the HP BIOSCFG
> entry and map the old address to the new one.

Acked-by: Muhammad Bilal <meatuni001@gmail.com>
