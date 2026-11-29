Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915967;
	b=naTgm+1HPPNcDgg+V3HMDYura2fevjEf4azV9V4aMSzxjqGvA8oGzVtzf9UqWg4T5ci4
	 v+kDDsgCAr90OFG2u0cjnw7+Y6I3IV9C0UmNEn/Wpjpc2NYg3J3RI5Iv3gCplP8fc+s+S
	 y2UjZHcSB85EXp+zs1TqZohOb+6/rVahitDmFZ64VkreKwIdMJWBCnXnNGnvuWQamHTu0
	 ImlJmyDl/LOYhrYWRNw/BhYAzPPptCBaVnTrzD1ILVWNhByNHCuPw6mq+ezjGpJNANPxY
	 zPaVMyqdgeV74AJmW3bdSAk5xB+l2IebcYYLOAE+BNwdOst8bP96oDEAHPDRroL8WgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=IY46P71qRGvTH8Ud7YMYa6FM6oIXX7bDQT0YWHgiAWE=;
	b=UXQWwFxixyXVCTiv973hlO0akZ6XgnF+5GT4WWBBoetVPXmXOOKzneMjsvjANXjaLd1H
	 P+eXgw40e5VE45aRXQ+VtWyobhH/vBlYj0mh/l2FnGuawTYiBkH5yBPSEy3HbOsD11Lc4
	 b48erJL/26DuEaClcP6nFnM6z9/ZPhVU0S3nDIlj2Zr6LoU56GknzEc1axdroqJqYb287
	 1ROq12xev3aUkd08YXE8ZLhG1O9q/F4kDqusBx70rS+P6bUwIyHcISzEjUnRJ5f3yjQLk
	 U2Zr1Vk1zgt/0UtPOKw4efm5eRBWIUO6z8sol5xwOtSoQOGkrFObOrtUKWhBbjjXOmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+kv8I8h;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDD5606A323
	for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 01:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDD5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+kv8I8h
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdb9f760337so4948230a12.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 28 Nov 2026 17:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795915966; x=1796520766; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IY46P71qRGvTH8Ud7YMYa6FM6oIXX7bDQT0YWHgiAWE=;
        b=C+kv8I8he3NevUPqtwS0bG2/yq1afKOAVfKuuUt5+JkM95iUhXpqE1K/YwFxhCUAYk
         4u/5X+z4JCzsXNI7kmza+9DA2XRloupzCp/fLf+MvBQIbtS02ObfQxsIWH+BeGS9L50S
         4zlP1pVrk//ga/91/29od7jI91XCV4xI5BF6Byxuyt2sZnqhswt9dv/j08BRSMIVQnCW
         SqlWIags/xjEgDnVfl5jn6n5FeGUCQh+kmPXkpkskIWUyzh/90+VdsH+WWI1R2pjNRha
         WBNVhVaVVUA+xJHia8fp0I9nRnOjuAh3zQtW51ln9rrXaspZmIVakyXQMUg5PLRu2JZO
         kIjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915966; x=1796520766;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IY46P71qRGvTH8Ud7YMYa6FM6oIXX7bDQT0YWHgiAWE=;
        b=cUbxk+G9ZOsWKp9kEBAYs7/P6pJO9zwZz7UPP4k0D9nXFgm/Hn/4YIcbeOvtmF19uk
         mXTUVJ5BIDi01S4HxxiflUFppZl8haBU12/qB6ILOe+TRlM4IJkDyqjiK6Eapb9B2BXv
         uyHu8MDwq6OzzRuMtC8XEwiR6eDlY3QTvxdqTfkWmgf3jvasvRxOqEVJ1tZhuKIsXRsg
         Pxj7HUaIj6XK8imgVVK43NFLFUpAYn/Tc9fKJffKd/YMnJc4ud1Olklw2spF51fd9hrR
         uTbsYUnMghLz+aT7mC55rUsw1rqGEcj9x292oBQ+NH6DfRc0N1sw/7O4epIb9q3Zcdn/
         Rg5w==
X-Forwarded-Encrypted: i=1; AL+hErGM88nXoELBFUbNkcOE3zxRF2sq79o8uVPjSmgonLAtj+pvaL/opxQ+aUBGJZoi3YFGD2mGSvbAktoEm0muUzE+UAlX@vger.kernel.org
X-Gm-Message-State: APuU4Z8N4dyqrC0PzRHwBl4+uvI9gEHgHAA7yM2s6GaZqwv/qELJPSnd
	k41rTTtviEcaXIavLqRUTvWzlZn0Xkz0VkSLrJ7jnRUVenJQ74lPY2IU
X-Gm-Gg: AZFdTZc5KXel98B/334PCufY+p665KmA0SUCug7NzGYupJ+2wulHMiIS3j3VqfqrCZ+
	p0vLHXsiNfmTuSuvGQZngMy3Jnzy+6xRvHEQPUCEAONmwb+zmdV1tZvt28Aj80Rjfcguc425x1t
	TCj8f23wj/46aM8TDv1j38KWywhwvZT9V0oXpjlI6MEbLVSm2UJoHQk3wCo3B0NMzXNav29/kwC
	JS6zchqR69UvNxq/9woYX1Bo6slLlN8GsGycwmNPezLcvkWAlBn6nvoFE4exlHF3b7Hd2X/ihlz
	gyP879rwKR4EDzTAxa67bTYwYRGli0JVzS8FpZBB9t0u6udWMMzW8hv4ucZOQZnJARa4iCGZ6r8
	JlX8ScetqW06xZOniSKQ3vK4uWCnsUSf8zO/zkKkQW2GtEnsLxJBDAZEiyG6nkMxR+r5kH0HYOq
	3YrruNF0jJMrSkKcCMb7gRo8Taf4GOK31aGe+HnLO/3GSQ9alhj+SXEaxneJeC53S1pSl1lM5Ag
	/8En0vUccuMemorAFzCRHr7j0I57jfcZpAVyrd8ZXYvpAFjr8NJlA6RBKbuY1O4wCYG3yvXAnPG
	RFXFGXN96cd8Pv2j5y1hEg/BW0NITVWzJJ/OScSL0dnYqXeDK993zzx7jSekwVu6/73ViXM=
X-Received: by 2002:a17:90a:e70c:b0:3a0:d7f2:5a58 with SMTP id 98e67ed59e1d1-3b41c7bc5a5mr20924138a91.3.1795915966234;
        Sat, 28 Nov 2026 17:32:46 -0800 (PST)
Received: from localhost (61-245-143-184.3df58f.per.nbn.aussiebb.net. [61.245.143.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b48b41928esm35953555a91.9.2026.11.28.17.32.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 17:32:45 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 29 Nov 2026 09:32:38 +0800
Message-Id: <DN7B2PKZDT3G.1I3G9XA75R5O0@gmail.com>
From: "Nick Dowsett" <nick42d@gmail.com>
To: "Armin Wolf" <W_Armin@gmx.de>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>
Cc: <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <platform-driver-x86@vger.kernel.org>
Subject: Re: [PATCH v2 3/4] rust: wmi: add Driver trait, Adapter and
 implement RegistrationOps
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261127-rust-wmi-v2-0-5bfafabd6a6e@gmail.com>
 <20261127-rust-wmi-v2-3-5bfafabd6a6e@gmail.com>
 <e622b541-49fd-48ce-87dd-62cb94f8f068@gmx.de>
In-Reply-To: <e622b541-49fd-48ce-87dd-62cb94f8f068@gmx.de>

Hi Armin,

Thanks for taking a look.=20

>> +// SAFETY: It's always valid to unregister a registered `wmi_driver`.
>> +unsafe impl<T: Driver> driver::RegistrationOps for Adapter<T> {
>> +    unsafe fn register(
>> +        reg: &Opaque<Self::DriverType>,
>> +        name: &'static CStr,
>> +        module: &'static ThisModule,
>> +    ) -> Result {
>> +        // SAFETY:
>> +        // - It's safe to set the fields of `wmi_driver` on initializat=
ion.
>> +        // - All set fields meet the invariants of `wmi_driver`.
>> +        unsafe {
>> +            // SAFETY: `name` is valid for the static lifetime.
>> +            (*reg.get()).driver.name =3D name.as_char_ptr();
>
> Hi,
>
> can drivers set driver.probe_type =3D PROBE_PREFER_ASYNCHRONOUS? If no th=
en please
> set it here is possible.
>
> Thanks,
> Armin Wolf

At the moment I didn't wrap `probe_type` from `driver.h` so drivers are
not able to set this themselves. If I can confirm it's OK to use
`PROBE_PREFER_ASYNCHRONOUS` for the reference Clevo driver are you OK if
this is hardcoded here for now? If a future consumer of the binding has
this requirement they could add a new associated const to `wmi::Driver`
defaulting to 'prefer asynchronous' in line with the recommendation from
the wmi subsystem docs.=20

Cheers Nick
