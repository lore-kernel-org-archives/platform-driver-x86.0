Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930536;
	b=3cXwDbpgTDseMwywrX1j/qJmj/66icpp/6qJlvZx9YIOCCfnNtMkQNqJZSyo8oahrJpl
	 7NfuKDbJzlFadlOEgZAhQ62xGgeYead2r78OYCysCgZ8B6O/dxAqxp5tQsooQyKkJNJjK
	 KYRJw8quPzZShTStOEWSa4uabc9+AHltkNQeJ1D9qC4m+MF8GL2di9CLIHqlyYfFK/7/6
	 xl/3hCCz1b65AWpH9KmGMiB3+6DEN6yVL+dQibW6I9c+3pvBi+hhYwBc46G6GcSPsBPg6
	 AEyozF6wkmK4NGim6LPTXvziXq3USvK1B8lPdxMkO1Wty8NdZrfC3/2jH0S8TdOPC1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=da3GUpstboL6FFDmw0vN/nLLfsd2cyjd3WK2+L4/YLY=;
	b=vr6BoWxBPqgbUY99x/+dRQKvye+dNdcj45F9UHOiWvWJmPZ9FJidK2nfwqX3+Y51my0Z
	 srXdC8/ed1JpYkJ062xPhlmAJWD7t4lbjm0B3Q2au2Cygqnb+o8H8xhPtya3wEVr97Cof
	 WAN9GwjmH+8UR2Yx95eHjBJmmOIzfHTddWZTtOn1Cij8sijT8GHQOWEsAHOq18CE+HR1K
	 w5Jg51F3sdNVrRP+ojwkZ/NXa+X33oHvMISUNOIf0SMhaW2S/UEdx6Aks5nXcnuRZ9iLj
	 6dUriVvwfRYt5vc3h5JYXGS+GRFaRTvCNddCiQ5JHe0F6iQDeC3JJzm3U1XQjSuOWrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDLT8xKN;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F97A606A333
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 09:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F97A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDLT8xKN
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso226675a91.2
        for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 01:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797930535; x=1798535335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=da3GUpstboL6FFDmw0vN/nLLfsd2cyjd3WK2+L4/YLY=;
        b=tDLT8xKNU6dkM0luV1ZXoUmVtdzMsmWsAAr0h60RApEN5jloM9S5leTZTmJfgQyMBF
         BWl0/9TTmA6frUPikm9VQdco2MgzLiyKhD3J/cCxKP4BW1WyG7GkXl48JrJQh7bvUrdl
         Y1FnO9ae7yXELGRApLMhwEiNZPnMRa2HNHr1k80GIC8xr+SIlM9GLEEAOIeAxiheY08l
         fnnFvyAIi3/DwzQJb2qgtQdQoxosvRjBxDUKQROBjqRBAIiOjSS2yzBPxHSf7qMd0zI6
         Wd+diVwYE3Iwg5EbE5QPZGK8Tn5sFb0eowmrg5gjjXnMe6kBV68E5fnz3FksCDx9w7cU
         2REQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930535; x=1798535335;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=da3GUpstboL6FFDmw0vN/nLLfsd2cyjd3WK2+L4/YLY=;
        b=FzR0ylXihKF2hNzFs0mgFBhUvM8XrSnHglx9q/QeJe/FPpe2vB3c/rxS0ZUx9wknDU
         m/G80SWLPs2AEvnoFFD/WH+2rcZiBauAzcCl0jMElSL22/QelAqNr4CzDFe10IORUvSO
         oMjuVuXx+gHaUJMplBslIDDX47Pj6CxOliKcVz6eRbnyVDPYa5h/mijM8i2kyiNHfpNG
         ulkXuJ4wrvyYWhfH3iYtfd4l7sfNQklcrTX/nEqBpMe2aqU1NrXKaFM60mjlIA6NFvtl
         2VKwp7x6eiAqUd8VOPe23ZDYQECDa58Jj+anmr75lH9KdmgWs3/8PXibmAdbSlOq7tRC
         JZIA==
X-Forwarded-Encrypted: i=1; AL+hErHeXXMwIkjLlUVRMWgm9PGV3wg81Qg4Q/UOnIfmEhcOrgQw3BYdPKCRmRVabRR3Qm/MH71udDAwE56TVwDpH7+Hqisb@vger.kernel.org
X-Gm-Message-State: AB4q+uELJbaA2gnKIyhQme94iwWbzrdanYHHJDw5Y9Hjwz7iAqK894c3
	AydksZl4WWxFA7LylBOO7gLGZg7Ipq32r/xumjpqxvKV47XqM/BjB/bO
X-Gm-Gg: AZFdTZcBrkIhHyyJwvGL5bbKwtiH7sINTlCJP2K3wJviWm4l3cWKx9DbRT5kU78oGYe
	Lhdr6Un3XbQPXu33Aga/6QWazTp6yBZYaS/8BjnZBdBzEwUw2WXDI7hX35Q6jEvD3nOI6pxFvcS
	VUH+Baw8775aNu/uBh9ETU/LaskSQmyYLfdy2oWnVmvFVpOGJ55IzrmerLw5TIL4UxrMg3OL4uE
	eaqqUZPdwbngKxknvccqxBuwbzLumpuA5WuRcgKe+UU7HlT7TKsUs3Kbp5JtlUdLRVT7l/toyC7
	1DKcM1+lysWPE7/wioC4SR5g2KH+A0nlw6Cz2e1bRWW7c9z2ic5QnzjlQLqYvZ+5UeF+uwdfFnk
	oyCvOXBJExQQfoU/lqPVsF9BuYhHH38Qt/300aBKTZXdGtj1kYtwqBYwaleCUr3Q5BTHdBYmppv
	9oBIq4inBBRcVk2xPsX3MmMfLq6SnAmGKqtK3zRrmyRfFmN/0zOnHHv38crdEPIqnvmTr0dtPRM
	/UvThmln2eapUnO/e8w+VZvqyPi2MW0bO1m7NlMYa8MxQxBxfFPtxVv+4z8dm+/i9z+PhWgBIzJ
	eDvDSL0J2KaBGPIzlfgCqrhPLw+vPC5eIc8VLXWN+gsVU6XRuF7n/TRu8x21Ifw/xkIbjx+rTgP
	2ZPx3IiEPKVIuLh4K
X-Received: by 2002:a17:90a:f944:b0:3b9:b782:b6f5 with SMTP id 98e67ed59e1d1-3bbbb48d6a2mr1258290a91.25.1797930535155;
        Tue, 22 Dec 2026 01:08:55 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm13899985a91.10.2026.12.22.01.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:08:54 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: Jia Ston <ston.jia@outlook.com>,
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>,
	Aditya Dash <mradityadash@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
Date: Tue, 22 Dec 2026 14:38:07 +0530
Message-ID: <20261222090807.867688-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <05b977be4ac2fc4bfc4cacd53225ea56326fc5a4.camel@rong.moe>
References: <179757393008.187073.10858116710642468145@outlook.com> <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe> <179761362567.524388.7867011146823368110@outlook.com> <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe> <CANw-i3mEg8V62-M0Has5BA3c4qLY1Pbc1KYcv7=++xs-ncx0Dw@mail.gmail.com> <05b977be4ac2fc4bfc4cacd53225ea56326fc5a4.camel@rong.moe>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

This answers Rong's mail. There are also a few open questions at the
end, and an answer from anyone would help. I added Guenter to Cc.

On Sun, 2026-12-20 at 05:51 +0800, Rong Zhang wrote:
> ...since you asked about pwm1, could you confirm how many models:
>
> - support Fan Method (i.e., custom fan curve)
> - support Fan Test (i.e., fanX_target we currently support)
> - support Fan Full Speed
> [...]

I found some more ACPI dumps (47 in total now) and counted them with a
script. These are BIOS dumps, not models.

                               dumps   BIOS families
  Fan Method                      32              27
  Fan Test                        16              14
  Full Speed                      35              29
  Method + Test                   16              14
  Method + Full Speed             32              27
  Test + Full Speed               16              14
  all three                       16              14

So every dump with Fan Test has the other two as well, and 16 dumps have
Method + Full Speed without Fan Test. The Legion Go and Go S (3 dumps)
only count for Full Speed, as their Fan_Get_Table works differently.

> Hmm, I wonder why they are the same. Could you dump the fan tables and
> attach it in the reply? Perhaps each level maps to an internal PWM value
> and thus maps to different RPMs on different fans
> [...]

What I wrote was wrong, sorry. In the two-fan tables, only the Fan Test
ranges are equal. The speeds of the levels differ between the fans on 15
of the 29 dumps with such a table. So an internal PWM value is possible,
but the tables don't prove it.

I published the tables, as you suggested. Please refer to the website
for them. The source of each dump is there too:

  https://punnay299.github.io/lenovo-fans/

I am not a web dev, but I tried my best and published the website by
burning some tokens :) I hope it works for everybody.

> [1]Any fan that:
>
> - has a valid LENOVO_FAN_TABLE_DATA instance
> - is controlled by Fan Method

I think we should show the points for each fan that has a valid table
and fanX_input. On 4 of the 32 dumps this hides a fan that has a table
but is not listed in Capability Data 00.

> What about the other fans on the same model? If their speed drops at the
> same levels, we can sort levels before interpolation.

They don't drop. Fan 3 of NXCN19WW is the only one in all dumps, and it
is one of the hidden fans. So I think we can show the speeds as they
are, without sorting.

> pwmX_auto_pointY_pwm: visible if fanX satisfies [1] above; read/write
> values are interpolated using fanX's RPM range; writing to it
> synchronizes other fans' channels

I think this is better than the mean, and it doesn't need Fan Test, so
16 dumps would have the points without pwmX. I have a question: which
RPM range do you mean if the fan also has pwmX? Fan 1 on my LOQ 15IRX10
has 1900-5400 in Fan Test Data. With the first of its three tables it
would read:

  RPM:               0 1100 1600 1700 2100 2400 3000 3300 3600 4100
  (a) table range:   0   68   99  105  130  149  186  205  223  255
  (b) Fan Test:      0    0    0    0   14   36   80  102  123  160

(a) is the lowest and highest speed in the fan's custom row of
LENOVO_FAN_TABLE_DATA. It doesn't need Fan Test, and in all 32 dumps
different speeds of a fan get different values. But the same value then
means another speed in pwmX, and I found no other hwmon driver that has
two scales.

(b) is the range of pwmX, but the first four levels all read 0 here, and
relax_fan_constraint changes nearly every point. Fans without pwmX would
still need (a).

I prefer (a), with a note in the documentation. Is that OK for you?

> pwmX_auto_pointY_temp: visible if fanX satisfies [1] above; writing to it
> synchronizes other fans' channels

On 30 of the 32 dumps fan 1 has two custom rows, for sensors 4 and 1.
The speeds are the same, but the temperatures are not. I'd use the row
of sensor 4 if the fan has one, and its first row otherwise. On 3
dumps fan 1 only has sensor 1 (on one of them not in every table), and
points 5 to 10 are 127 there. I'd show that as it is.

On 11 of the 32 dumps I can see that Fan_Set_Table writes three sets of
speeds and temperatures to the EC. All three sets get the speeds of
fan 1, although fan 2 has other speeds on 3 of these dumps. On 3 others,
some temperatures differ from LENOVO_FAN_TABLE_DATA, like Vladyslav
found on LZCN45WW. I can't see what the EC does with them, so I think
it's best to show LENOVO_FAN_TABLE_DATA for each fan and document this.

> -EBUSY is preferred when can't control of something because others are
> controlling it.

OK, I'll return -EBUSY outside custom mode, and -ENODATA if the mode is
unknown.

Please tell me if you don't agree with one of these.

I can't answer these from the ACPI dumps. Does anyone know:

1. Does a fan speed set through LENOVO_OTHER_METHOD (fanX_target, pwmX)
   override the custom curve? Does it survive a mode change?

2. What do sensors 1 and 4 in LENOVO_FAN_TABLE_DATA measure?

3. Does a temperature of 127 mean that the point is never reached?

4. Which fan does each of the three sets above drive?

And two questions about the pwmX_auto_point* files, which are read-only
in my series:

1. They return -EBUSY while the firmware runs another thermal mode,
   because the curve isn't used then. pwmX_enable can still read 2
   (auto) in that case. Is that acceptable?

2. With (a) above, the auto points and pwmX of the same fan have
   different scales. Is that acceptable if it is documented, or should
   they always share one?

Thanks,
Punnay
