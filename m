Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431547;
	b=hCcTsKbapHhf0biVPVgJwy2dypmd0Nso2EI0Ynxj9PJsXrefX2L/XNUzrnMh1N8EesTW
	 AHhIRfNsLn12KQhiP29PvM7KTcggSuFjJSR9XRmLb39K5T/D8zMq1rvmBZicYevVMaequ
	 UMSBrPAwYU9n49YKpRqNjKiq+q7NCFu3xWH9L0k9ngm/GQ+NV2knC48mFzortwFebscrj
	 dbfMnKd6ZPUr4ejgw4Bw68XXCPKvFI95t2oYgyQFftIgHvuUdDnRRrmUpcl2k3lbV9PdH
	 eLbBMIPvK1S7jhlRxWXP0E7gKhUqzxgwvD7aScCWRTCaqvHM0vPqcrWhaQ+Wwuu09EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431547;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=51w4NdhM8ztR6xgwfygSXY6c2PnW/h/Iu7kLUDiTzvg=;
	b=yKIsI+r3120OsHHZ2pqbWybF5pw3EYWlyBFDqc0/BA+PeKugVNXPYXup7JbxMZQaAAar
	 H5KGmC4ayWfvt7MkH9Ai6kO6cvklxsuUnYo2HF7A+8W0g11HBhEnV7doZCwFkX4Dfx51x
	 74UfEgBSiuwHtYfvuWplhzdCbBK4SSYKcbmawXf3x7QwZgVxl97XxHF5LO5i8kmT4N8Sm
	 LlMzUfVj+xkzivo2+2Q+MYM2rs/Uu1NDjhxE2GFH/OeSHj1VHE/Cu0cjoacwp6eW02Lxo
	 N2PVrNhLcHKEhGePSOxGa74CEuPgo3pOvDFq9zNOEkioLmydbInyvp9xBqgJpDA4oqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b="jDvf2T/L";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LvvsXXbD;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2954F606A321
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 14:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2954F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=jDvf2T/L;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LvvsXXbD
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 76084140011F
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 09:32:21 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 09:32:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797431539;
	 x=1797517939; bh=51w4NdhM8ztR6xgwfygSXY6c2PnW/h/Iu7kLUDiTzvg=; b=
	jDvf2T/LrSNfjLEN6mDnzrzjxfawJKBD5pUXQRJ4t4cGi7aQyUdETWN1iDpwWbnk
	maqxz7TOb7bYYZGpHSOCP4T19ffhEf9QeMrM+pqz5D/R5OzFpDdCWXNfqrg4lNxo
	4K6OR2VFmFKfCYOm6inw5G+iZbny5eYzMO9QsKo2xiedmGouiy0EwnQNMr/sIqG3
	aXgz24ndtqlN5jzN+2VJ2dE0zVD4z6npXVmTOPjSEr2M1e7vGSJlgb7+6n6G/l1h
	Uh7u/UTsWndsD0aW5a8JdhjR5AAsjh8E7KyeQxC6SN98jXc4AnoeylKf05LxtTWN
	6f4Ins0qu5FxdTkx0qwyGg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797431539; x=
	1797517939; bh=51w4NdhM8ztR6xgwfygSXY6c2PnW/h/Iu7kLUDiTzvg=; b=L
	vvsXXbDQD43j56aCOllWxeMmDjxRYe0HMCTfg+ZdripJ/WQrhXwaGJ8foldCKhpm
	iZMRpkfpS/gXT5X6YkrVm6QWPoO3DZ5EDIL+q3R2ouOBSUcfDlSlTAxSG5Bgvp23
	EGDcTn9+XzKkZv9QcCWonUrWjembACXwvBlU228ogod4J3R4mISobgVKNV/Soh2d
	sRmejOiGvgCB/ER1BlumXGPTOQRGLEdYLm4HVbKor6+zZfPo/ElJlLsJaucbfiya
	tfyxzAeOSmELsdlVqFova+aMhyOTixWEkLVfVkUd+JSk89EMTqiFFwtf2fhEoHk5
	IWddAQNHFhEknwm97nrZQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797431539; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:h91OuTafyOoMxRqpLxFFccarMjpS4JwDL+mPJf6jXYh3SSP
	gkFBi3+aKlSqyWT/vIAHtj3Go1EevSMkBxNyavEM4SGfTLfRdMz5/Dodc5KjybQD
	amfk8FAjxJrHhZog72TnLBNvTazv4gfooF6worlSZkMc6FUoYdn0Hnun9oFtQvwI
	B8YgMMt58xQb1SbLIjlNpBsai7McOhtgjq67spajTxOCA9xDoKGGb0/4VjszHcj8
	DgjddHYxe04QZZJhiAAmQCPsIDtcJ1Myb0YvbPzRcp+RTvu0vPMMJyCCzBV7hZat
	bdFAL5a1Uxz9EfZY2bApzBcl6ZxGyxg7xDF7N0A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IVV0efdvgKsOJ0H4fusyeH+ka779fbJP6acRWrZbS/c=:SWnEwz2gC3MHroqXZBMseyy7gXCpmHjuKG4zx4yHgmI=;
X-ME-Sender: <xms:8qAia6smKgMMW8lk6djIUV8rKhjoROatf8CWaYJ4jLQdYsZGAuwAQQ>
    <xme:8qAia6Ts4gIR0GofR96ZS354byg2zw8mFPpzubEBwXICalPdTR9iUjRmVY3oMO5v1
    8XQPNtPRAFrrrlwciJhf0TagGhqkVUZcD-aSmVp_VYVeeA_Q87hZKY>
X-ME-Proxy-Cause: dmFkZTF/vGyI2Cae76T/k5ZBiIWXnw4Pf3DEw5vOfh2/5Ly2COAub8W47HJb/zx0EtB8bv
    hc3kVEAztRNZIvp1/AkhPGDg4THb4onj7h7Tg7/QfiHDWu2G1TPFtyLiclzirJz3NHa974
    gz/BpSbQnI5wkikqB1nHujjDEQx8jtHyVk//VVBmpSCG0739taSr1goncqQsHQkOTlVvBO
    gy2Iz+D7DlopoJSFJF1CYHNLbmVN3M8EPal3av9IDakz24zM9Qd+p9/wKUnhYaj9I5cyDZ
    1bAyvzOBP/OpIpQ8qB2M295Uuf2JoBwsPPkxgwMFX2Q6JEoLLMHlm72ZU9yCQrb3rXpigq
    qqP/zXoj/seuX4B+tQEf7N5ArQif/JJqC4pEG3banAd8CztVHgeegl5EK7WG17szLp0v+S
    tHZUXy0FwGnIu+XQ2recOEgeKtemOqgtxvBf3vLUJTiixIZW5YPp5iLJGQMe6xYSCTm0Ho
    wfetQVFt2nnF8lats6Gu53DL3C9y2CxYD5fPk0opHFB+hkrX6s/4fJymv+NCZIQx/kc7gR
    31Rhy+oQ0tvwd6fZZdRYMtNlE47AZoJPi1n9YOJQNV7QEx6JOut3W/aculEnHzlBvyV/jx
    azoyoBeTsnWv+s7s9e63GPUzoeMVlFVSOBYLDbF1lM4l3eZDgboZ4SJGktBQ
X-ME-Proxy: <xmx:8qAiazr1MImmC8edgEoCRhLnCkMw-6JV19lIa-8no20QWGIsIG6FWA>
    <xmx:8qAiay3NIvQZ7KPZuaRPMsb8fFStUUNutjBdxpIVtlBXu7pEBB40BQ>
    <xmx:8qAiazlSDoKCvNHVTAOU8_kPzjc2Fbi9eoRZ4_sAY5uzRp20uEos4w>
    <xmx:8qAia2Z3ohZeV8kcZEjZftaJ7m0dRK98RuxhWWiNcQxJ3HBmSA3avg>
    <xmx:86AiazjDdoSray8-_t-DLAZVZD30VA-XVfPz-xvuT8q6inZF4xG72wMu>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 24B822C00085; Wed, 16 Dec 2026 09:32:18 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AjT8BP_GmRjN
Date: Wed, 16 Dec 2026 09:31:57 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Vladyslav Karpenko" <karpenkovladyslav227@gmail.com>
Cc: "Rong Zhang" <i@rong.moe>, "Derek J . Clark" <derekjohn.clark@gmail.com>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Armin Wolf" <W_Armin@gmx.de>, "Jonathan Corbet" <corbet@lwn.net>,
 "Shuah Khan" <skhan@linuxfoundation.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, Gabriele <rocchiagabriele@proton.me>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Message-Id: <756ae2f9-4866-4613-83e0-bdcfaa713a81@app.fastmail.com>
In-Reply-To: <20261215233502.3242820-1-karpenkovladyslav227@gmail.com>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
 <b5e68c8d-787e-42eb-963c-057b00c6fabc@app.fastmail.com>
 <20261215233502.3242820-1-karpenkovladyslav227@gmail.com>
Subject: Re: [PATCH 0/6] platform/x86: lenovo-wmi-other: Improve fan reporting and add
 simulated PWM control
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 15, 2026, at 6:35 PM, Vladyslav Karpenko wrote:
> Hi Mark,
>
> On Tue, Dec 15, 2026 at 05:17:52PM -0500, Mark Pearson wrote:
>> It looks like you have dev_warn/dev_info in useful places, so if a future
>> platform that uses this driver gets added to the Linux program we have
>> something to trigger off. Being able to identify the issue during the
>> enablement phase would be helpful (I live in optimism). As I don't have
>> hardware can you confirm that?
>
> Yes, for the missing LENOVO_FAN_TEST_DATA case. On my Lenovo LOQ 16IRH8
> (82XW, BIOS LZCN45WW) with default module parameters, I get these
> warnings from patch 4 when the driver binds:
>
>   lenovo_wmi_other DC2A8805-3A8C-41BA-A6F7-092E0089CD3B-25: fan1 tuning 
> disabled due to missing RPM constraint
>   lenovo_wmi_other DC2A8805-3A8C-41BA-A6F7-092E0089CD3B-25: fan2 tuning 
> disabled due to missing RPM constraint
>
> I could not trigger the dev_warn/dev_info from patch 2, because this
> BIOS has no Fan Test Data at all.
>

Thanks for confirming
Mark
