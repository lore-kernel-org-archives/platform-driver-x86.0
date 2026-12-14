Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246567;
	b=k7YNqCRK5UkRoU+6w5Sj8VpGQ4UO52OeBvwW1Jatqcm1B65BzHsOaj47Nj35IcOg9HV5
	 csbitQHhe6HH38dvCYqeoFWl3+ABSdEO/UaMu+TxUaCI0w3mc0NQVtxM7ksXQNTRyjeL0
	 jKLUxseiCHNb1L1QI4pOYzUWpZr7VpmD+xB9KWzeHq+Pk7WVs0PKOqJoY+b/HZvk85ClW
	 aBSGmq0442ish40fc0/PGGdVFuRpxeKedZvElbFSUtQgf3t5JBecKgM14TzAMN2g9wGgA
	 Axg2o3TV9hSZlL/2KqTVDI3Bzamye3zo8SKgzsI/AOGhEtrSnrUIkEk1PqH7YoyakGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246567;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UnwV1bXGNlgty6OYom/Y6zdefsu+PJyvVQoOsiywT4w=;
	b=HbS30nTVch+CiCZbB6WwhUwoTVh1t9CkeaPSs7Ev66jEQAYg6NgVUOdcswILaRulltGw
	 CJ84mmmEp363la/68nPLVpBXhjFGRoMEbdLT7mkmegYtnTTGiJ9qNLsTGDUUKGa1eXB1d
	 DLapKuHZFFQs/XRndubQLXqHGrPQm4sxWw2+eFqejSlOCX6U3JeWZeP7WjK4hbd6DY0G3
	 VZoiTEYbFOp8GXYbCYzQzDPuEVZuWiJ0CCDmOlxpoYhIpjNXkOCa8xHwp8KNLlFzNybmT
	 QdjxHUDChD24K92roTXn+jnUKio6dYRukgQxnEdsTr5/C4bZgSWCeUCKfJAIPSSOtOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=vdwaa.nl;
	spf=pass smtp.mailfrom=vdwaa.nl;
	dkim=pass header.d=vdwaa.nl header.i=@vdwaa.nl header.a=rsa-sha256 header.s=fm2 header.b=ImmqY0jR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0Qblblor;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0515C606B0EE
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 11:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0515C606B0EE
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vdwaa.nl header.i=@vdwaa.nl header.a=rsa-sha256 header.s=fm2 header.b=ImmqY0jR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0Qblblor
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id ECFE4EC027B
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 06:09:22 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 14 Dec 2026 06:09:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vdwaa.nl; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797246562;
	 x=1797332962; bh=UnwV1bXGNlgty6OYom/Y6zdefsu+PJyvVQoOsiywT4w=; b=
	ImmqY0jRLpmm6K9VrDXXQ3XpZdGunsy0WmwW5yZgGb2oenqOSMUwdwZOBOuR4+ZF
	KR2W2gOdAud+tVX6VwO7OULPlOqS9xz/2HZvS4kST2zf2Dj3mzv3/t267BP9Fp0L
	4GT2xqSR8hAKibEk00xw6tTugzbEeD5CKyO1nVvkwIr1UHK8gZPL4cyNrVD106ft
	l+9RF2J6R6EV5NSQfAdlyIL+2btlwiKORmu+D/ix/cuaUhpLBAYp6n9J12jNTTF5
	xZJyOW4yXyTYMp2j1FahEHGlNxc2/wo7zDirRXOJ8B+trNo8uylLqQ4FhnkWpbEC
	F5uboX2NyLf1VOqGrR/RmA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797246562; x=
	1797332962; bh=UnwV1bXGNlgty6OYom/Y6zdefsu+PJyvVQoOsiywT4w=; b=0
	QblblorDieBe7c8ejVgBO50ZhiWlh0WEJKvHF2VQj5I4JhvZdKDJx4gURNNZp2Y4
	NxVqSytMZWZnIL40DFDtI9x806oSlXQWCQalz/ArTDyUDttk8Ha8e+Rj6EqQqwvz
	eyJIfVMB4F4pvXkX4ia1LjtuzSuGcqT0mUSSWcwfEISJvDkifPYqd5Ttk9TLbpcl
	7tVw8q/IFR/1RxGnGMsSbNEPwGDgkdWyfFR4BszmDbokWRFxqbPWqYCmMLUqL+oJ
	CyvNyIeEL/eB8Y4EL8MrrsjMd38UG6hMN591MG1mfUhAbXvWe4XqdApQiX9ejv2m
	rYZ1+zhzv6g5x7k6BKWMw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=vdwaa.nl a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797246562; d=vdwaa.nl;
	mf=PGplbGxlQHZkd2FhLm5sPg==;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:J0DQ0Dwjjbr/TV6WBDRJFFSwWX1Cn+gczrHdDQXpVAPVeTw
	zhikG4EQFo2gWIRd/BhfC0sdzGYB1ih0WgSHxV0D9wfM8lepxxcU7CzbQm6mF/ay
	fbWHFvZfQX+3lmd10a6b7p3+DqWQy7ScK5cyOPZ1xYowGW2lL0ATyO4W43WFQr/a
	LvAsroFzoBnSp6eR5w2dc8lkvWvzi+sPzem+SZlDa9g+PoTXo4YOiRvPTBzdrhti
	9J+MUFncr2yPnyJ20Cr4wDHONpDU1jdk0V9uBtq2VoUKzeih3JKlBVn6XVL5LrFV
	OX9jHFpuG6GHpJjlxtAVaTDT6RljZcYx2Wqq2tg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:9oPm3DXsr1Dwq5COO+7rAhpOTz28nZK+RAfNHEqOWvE=:ztGd+33QMXGvH2jnHLH5aFg7Y9Ce0Mi8BzwBnl8bl2w=;
X-ME-Sender: <xms:Ys4fa8pnl8AjX3nJj6goK7cnW5Rg9EV4PPGV71sjqEiypTY1jzOPwg>
    <xme:Ys4fa9nLHnHjhWJ9WCNVyq6lRwsgSdlYUabuB78iwLLXBhn8ulnrzXk8RHMYuzXb4
    y3Hbo8ov05BrjUQpksJ81baB3HTnz1HAFBSZ7rNlUTQ0Nv1FBdtMyEf>
X-ME-Received: <xmr:Ys4fawM4Vv3fT6ER1ri8uMKEIi5QpgvF6mHVDkGxbo5sjP53NL_wPrUEYjolTuikIA>
X-ME-Proxy-Cause: dmFkZTFEXbLUMFeUyJuZO4zgN6T3JY5Ipa/FAYwE/7fixm3znG1PciCOy37J4oHpanOzvA
    QYJzU1MUzxqUwYejwLVgGenWI+p1DlSnfp5TCefI0E/aYVStLn1AWigA0JxLVYg7TIVcve
    lNbKUAL3C0S6zJMZpJqZSen3Bj4ZfdZF0VcQVxGq9gmKvpG6l0w575EJ/3KbbrHpD6puwR
    u/D397BL4W5kEhSJ8Ng+1VyDYGbmkCk7Z57vspmBFqRaSJoiEbFYleAsfJ/aPmRNmHBJ1h
    ZufIowdEQPj6hk+AnbCHA8/Mar6+Rgv9Gih/0nOR5EROjJvBT3SaDQfYS6LiVeCmdDKMjJ
    CBXpVjMTjTlDaatURJCQ0/HDZjHjKVvBk4DkeBfFrlI1kzQWMeTgoWe61VQAGomjyZUFRs
    +WgFDDrLbYdRtXR1+YYU4pMWH+xP3/HufY3l84g9yllLHdFOhYGA0S+fuh34cd3CAify3v
    U5zKjQSd5d1OseNjE+AIEWWGvq8KQ70PVbbV3e2bB6LwozfdHITwHatR4Je/tD05WF97hX
    S6C4kaZyuAT2cf26MGsKa5Bfo8pJp6wgC6EKN7Y9mfuz6ZleRaD6JHMvVttqjBhMNBcqTs
    yi1BgELKiARNVMgHprM5YebT0/J8GiMmGd1csRKyrs6Pqf/Z3Etsc1fhFryA
X-ME-Proxy: <xmx:Ys4fa5OPmo8-hgfDu6S1qlbruAI4BfjVr3uCo417CUl4mGeUZqNvJw>
    <xmx:Ys4fa5gPlcKaVW9mNM-Az5qm_mWn6RyguxS7DHP9OQBxUBC0AyWbDQ>
    <xmx:Ys4fa-uhSYTZIgTV7dmcwRQqJz4ShUj-jPVdd63aS_0H8hwKz3yh6A>
    <xmx:Ys4fa3TnK9HE9ate2FNFJ9TW0R4tp1DlhlOZfxg6qUupRMaLC9O5yg>
    <xmx:Ys4fa0ES3eg_NpkaknhElzHILMKsGfa4gXNKn6ZR9lULyB15wXkQS8jc>
Feedback-ID: i2d0446dd:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 06:09:21 -0500 (EST)
Message-ID: <227691ed-289c-4774-be48-5995510c2343@vdwaa.nl>
Date: Mon, 14 Dec 2026 12:09:07 +0100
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
From: Jelle van der Waa <jelle@vdwaa.nl>
Subject: Re: [PATCH] platform/x86: acer-wmi-battery: Enable health mode on
 Predator PA08-I51
To: David Melikidze <mezigore@gmail.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212135513.55822-1-mezigore@gmail.com>
Content-Language: en-US
In-Reply-To: <20261212135513.55822-1-mezigore@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 14:55, David Melikidze wrote:
> The Acer Predator Atlas 8 handheld (PA08-I51) supports the battery
> health mode. Add it to the DMI table so the charge limit can be set
> without the force module parameter.
> 
> Tested on a PA08-I51 (BIOS V1.05) with the charger connected at 87%:
> selecting Long_Life in charge_types stops charging (status "Not
> charging", current 0 A); selecting Standard resumes charging at about
> 3.35 A.
> 
> This patch was prepared with an LLM coding assistant (opencode with
> Claude Opus 5.5); I reviewed it and tested it on the device.
> 
> Signed-off-by: David Melikidze <mezigore@gmail.com>
> ---
>   drivers/platform/x86/acer-wmi-battery.c | 6 ++++++
>   1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
> index 431f1bdc6..f7cb3a245 100644
> --- a/drivers/platform/x86/acer-wmi-battery.c
> +++ b/drivers/platform/x86/acer-wmi-battery.c
> @@ -381,6 +381,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
>   			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN517-54"),
>   		},
>   	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PA08-I51"),
> +		},
> +	},
>   	{
>   		.matches = {
>   			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),

Thanks!

Reviewed-by: Jelle van der Waa <jelle@vdwaa.nl>
