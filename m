Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798819166;
	b=yL8fAZNIUYveTetqHuQEAbM+V+y/ANK9fpftQKFJKj/cDzyH3umboP4ZmNv3qyNw5OVZ
	 rf/EQffbanqcJiBFU3ZA+0Q4wUyn+/MpY7tczc5XG9Wkw74EyFSNBh2izd1IXFkSpCXDN
	 NGvbHZZuuLQhOuXZMnFkPWryaEr+hsPEDXq/E56R1oXbNDjc50Lu0kbPrAzv5oNpqwu/L
	 4jIfceXVGDrmOOUkdJHUtVRtdnu4pY6CsIvJK4Ktt3Bc4w0B4qRlOZad6Jp0/MfbAizR9
	 8yJYDYbSk3f36bPOQ/wZsEqxKKn5CoPQn0eLmU7EM7CNRmbDubpxfvDK0U78g20yOqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cHlpgaN3QtuJgIvZ/kAYwn1F8x9URNc9EicOw2yuemg=;
	b=oFabng45yXsqXuB5alor4HacIsDOMWjSGYahwKwFfyt14WJN0Hdhuerh6htGzyb4iu2a
	 3z0G1Xz0L3+n5N+/iChvGXny94KqVyr3lrinpWjs93JHy8VripxXrRmohBynfCVRV09w2
	 bhq80QiKYSJGXEt/v2UjwAjhapErnaXMzKMYsvSmY34/GwD7BclbOVstthry1Rr08WLAZ
	 ZgntqTaj6AkONrNHBbjbi/0xFRoKMd2jxu3+afBJ3rAarmhJKA7l23441DTy7M31G6EXv
	 WUFMT0vdLcalNhOPBHZXei2cWI+QU2y0OfnuX6EO1DYlQiIIgdUg2GgZN1qmUmw5t+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cIrvnbsO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E44606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 15:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3E44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cIrvnbsO
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f156ce1844so4960816b3a.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 07:59:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798819165; cv=none;
        d=google.com; s=arc-20260327;
        b=afc2ed8owapX0eJbYfrL/9jEzhsWZ6X6kK2+rm17MiJdxtNHd5tDp7rNdEEJgmTuv3
         9h4gpdp45oUDL+pmQaO0trGJVmOGv22a6lgHKa9OWeB/t1sZpnyklWVuKpV/M64vFaTY
         rBdhKC8uiSLVLQ+QQ9QbcYPW9KKEmyu+nHhTPXMHOnPDy8BLYY7Eoaw5lhYJ+XIXUWS9
         eZWE4cFVBrOWT7DGMwxoeVZ0TYNvV4kAAr+Y78OvgqHhcEyR1NmFYHnl8wYfPcZYSJQS
         8VBq/pSVxQju1BG6zdNPIVQGXPDUwyHvPaHYXh6gksPMZXyYPzvtF8bbXShXi/5MUDgE
         ZmDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cHlpgaN3QtuJgIvZ/kAYwn1F8x9URNc9EicOw2yuemg=;
        fh=OYlEH4L95HnxJMc61vqPxR1MXFuvb84JbjUy04jXLyI=;
        b=TJiAmRVcm0L3/F+l5KwrfrGwlFP4QbTMx0ZBXqSrTzMT6sXgsOaLLQ6uZ3kYUu9L09
         pqK3C1vLwb6o5rzGKx0xEi0Kzmy3zIW8gx2o8KB3ZC0Bw5yXZ8a/hrBXV0xpp1ZfawDA
         11Qlzki36aq+wEE2uy5uqo4NmtvdaG22CX9qUmqrf20nvbRQ9VomIgJcTlbuyxFYdeA6
         B9kIm12+4RoH1pRB0TETnaQrOzv0ltXsiMWkfJcUaJEH8Py5LZLZWlXWuAPUabchiDAg
         erAA/hb6x0wVgaNKufrgU/GUAEYLiggBPXKdLTWrU0Ys1BDXWacamlpYfTVwgxFu0WGH
         l4mA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798819165; x=1799423965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cHlpgaN3QtuJgIvZ/kAYwn1F8x9URNc9EicOw2yuemg=;
        b=cIrvnbsOasKQ7oLZUR2+nqZVu9Um/oz/rk8e3GH1jlalHcnjt6OuwWN8zRPf94luts
         ydheMFS9IHqJfv7w7IwU9TAhDSHa1JhpLl6fbR9oqzY9SDEHk5Pzc2YVCf5uV34zDQpm
         qu0S1igfVQTwd8opimTkOmB4zzyXtJOWnxa9AlmMhHfd1m6AbOjCkBUHNW2hS+I6oQPT
         DlZcVO28YFYNNak5VdrBdBelLU0WPUlk8zG+dcAFPpJMId60vXC45F7US1+Zzir2D7JB
         5EuMaqBy1/CGnrYXnHoVSayLd5atbpEd4JCU8BqW1GiedvK9ebAvQsZpeIAxwx5FqdeV
         OXjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798819165; x=1799423965;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHlpgaN3QtuJgIvZ/kAYwn1F8x9URNc9EicOw2yuemg=;
        b=nMSHDf9GdynvJWShBVgUShE7PX0sNS+ltnuC+VMP50LncaLWg3Loir2AyDKXt0mnTa
         LLpQGKOzFr7zE1IKct9kDwuZ9RRTcIgMck0JaI9Ovu+7+GqCQuXn9f2ipDxVYpIzxJxD
         eSilGZKvfw9hy+rtRHk0FGXGYzThrce0CJBb4lgRQKGomY3tFHl/YJnz/AN9t52LC72n
         rjwE8fkJRKVel8KW+Q0/kb+LnVowoF6PxVre68utGxde5Q+HlKqoQJHZDZOuoVziELCf
         t+bmbZH8TTBvHKmL+QYizQf3ZxWShRIpP+V3gZakOBQ0hMtg0RTzAu0/uSV1mEdUp6zA
         C6fg==
X-Forwarded-Encrypted: i=1; AL+hErG6dPEUWzeuvPZyx+3+ytB0Cl1CM0jSANZFlsbwm/5Qk+C2+pVteH5FZDHUPcUBOZ3LKKtzsR+zI7CxtTKeBZbKajW3@vger.kernel.org
X-Gm-Message-State: AB4q+uGg2ek2+qSHnMCsaO6WhTC3YxYuN/48eAeFhpgrCOBsjL5dnnJS
	2P8WTiDDVYX/Dr/Kxi6ZScQRNl0mGF2ZHGdWtQt06Beba7Fo8ToQaXPB2OYje+TJy4J9Ej92tVU
	LyL+eo0hQJtxUUOmnT07l1YZgoruIer/aNJucbcU=
X-Gm-Gg: AZFdTZcwF/ohHqley1fmhAWl3ghTzrFU/BkQJPvxajnMn/Gb8Zhcy13fTCyPscBYkYD
	h544E3XuNxPnS40Dd/RW6BaDCZMi36/5lqTyT76Hb+vQjB1846wYCXysjUjaYgKoLSScmdRxyJc
	nhkoto4VW57zs+9ysu1FEqMm38stMnxTtBCO/Lm6gvaogMBmQjbqkSUcJd3TKnyOPyJGqveEhDG
	+R1GpFyVStooudKKCrFWUNsapxVngrgdtT/UMeGGt4yD32lf4kNmPEK2/gc63/h5KWll2CLvMMC
	3srLiOaBxA9wmYV5AFfBXTPLJ9L9TRFXF77KvKWfFJwsJJNFg4SWTNY3GQMHasQAHau67RotLAk
	MMc/FpEhK7dkGD6TFnW4zn/wXh8Qq4Ar8xFQXoYa0EVN0kDcmFzvcyY0eP/5rLvKhdEF/LjBGrF
	ZRcr7/CpI4uumuZTCRJqoV5tAPwr1SPKZG6mNOJ3P8UBZ7P48WI1/b5hEBHTAWb6GndOZ1ZHI7k
	QW/wZLtOjRB75Upq1y5Rq6VbvxINaQ6rJr2TmZR4pEg1dGytWJ+EwCfCnEpgKA=
X-Received: by 2002:a05:6a00:3c8e:b0:8f2:5229:49db with SMTP id
 d2e1a72fcca58-8f274dc5b4dmr22297360b3a.23.1798819165139; Fri, 01 Jan 2027
 07:59:25 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101145653.469854-1-holybaechu@gmail.com> <CAMF+KeZt0ukMX9cK6+csNbX5sFpZZBqnnqwATyZhswDEO9Fu-A@mail.gmail.com>
In-Reply-To: <CAMF+KeZt0ukMX9cK6+csNbX5sFpZZBqnnqwATyZhswDEO9Fu-A@mail.gmail.com>
From: =?UTF-8?B?67Cw7KSA7ZuE?= <holybaechu@gmail.com>
Date: Sat, 2 Jan 2027 00:59:13 +0900
X-Gm-Features: Aa3M54rxQ-n7SVvJdRI_LR8_i9Z7Os1E7naIpPre1M48y2dDNUirPL8KVmxg6bM
Message-ID: <CACSqP_XbRY3zh4ntX-9Sx=bsmtZg_Ayip2rc2+zE0t5oaQhF1Q@mail.gmail.com>
Subject: Re: [PATCH v2] platform/x86: samsung-galaxybook: Cache charge end threshold
To: Joshua Grisham <josh@joshuagrisham.com>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027, Joshua Grisham wrote:
> This is much simpler, and it looks good to me.

Thanks for the quick review, and for testing it again! Your way is a lot
simpler than what I had.

2027=EB=85=84 1=EC=9B=94 2=EC=9D=BC (=ED=86=A0) =EC=98=A4=EC=A0=84 12:48, J=
oshua Grisham <josh@joshuagrisham.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1=
:
>
> Hi,
>
> Thank you for the quick v2, and for testing suspend and hibernation on
> your Book6 Pro!
>
> Den fre 1 jan. 2027 kl 15:56 skrev holybaechu <holybaechu@gmail.com>:
> >
> [...]
> >     - Drop galaxybook_suspend() and the suspended flag, and clear the c=
ache at
> >       the end of galaxybook_resume() instead, also when it returns earl=
y
> >       (Joshua)
>
> This is much simpler, and it looks good to me. I have also tested v2 on m=
y
> Galaxy Book2 Pro (NP950XED): repeated reads no longer cause any SMIs, new
> values are read back correctly after writing, and the threshold is still
> correct after suspend.
>
> Really nice work on finding this and measuring it so well, thank you
> again!
>
> Reviewed-by: Joshua Grisham <josh@joshuagrisham.com>
> Tested-by: Joshua Grisham <josh@joshuagrisham.com>
>
> Best regards,
> Joshua
