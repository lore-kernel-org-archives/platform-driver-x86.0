Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083384;
	b=BeW0oaP+WHPlZUvCqQrn4HYu4SEw0UxOJ5DcD/DBLZGvNiF3CGmn/7M4QQLfnzeLzLnY
	 SUkhiwQBM+PjtGNGgiZ7X6G/t9nfzC6wCwEdwXaeV+m4f7hXLXuaymmLBbrdgV4PSsg0O
	 kUor86Fw9PQJ6QI7p32nDSUPEsSILYqWmEUvEWW8zem99PDmFaz+IjTXw50/U2n5eSSXl
	 ek7Kb5kBf1E4YeITKeTadApLfLc25RXjpudplchbwe3NSy7gs06IWJWXqrXEkcOiCnj/c
	 xdy90XC5X/YuaEK3OlaAhV482BpTV6h/iZQjufhOockJT/NhUxHYkA4/UgxvB1ijxQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083384;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q5xRZ7emq3EoBAFA3ylAnfKzRWfv+FfVHs+uy2V32is=;
	b=s6wBDcKxQMWlBVtUEoEsQyLqK40AD6ITugatRdbzKeO7ws1Ekvw24ZCJNTnRl5v3Kpiu
	 g3jYZtm0HEoNWYrJcdK6xeQcQoN5iU8CfR3fiL31DzE2lb8QX9yNfkRx5Ippbn5avF5yn
	 DfCzvAc0gBaI7JkEuOqM4y8Dj7oKHKuSXV3QMXJ+GbWnslTSbHDpNhL03M5c3YQXlP8GK
	 XlfC/ium2SaXTWksQ8bMdwx84L4Ru+HieoiOWVwTPnGyW8DvHcVVB6colPn2HMfWpdtxx
	 qFVHF6eEPj6biP3b/hQW9/nT8LRU60z6w1Dnq/Jan9yZiCbaBThzhcRqW1QZzWKgsGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pIIyopEl;
	arc=none smtp.remote-ip=95.215.58.82
Received: from mta1.migadu.com (out-82.mta1.migadu.com [95.215.58.82])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94921606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 13:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94921606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pIIyopEl
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=y5zT3RmTpreDes60/oZGzPNPX0a4qizduYxLjbXwN0A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797083381; v=1; x=1797688181;
 b=pIIyopElotIE8wcoK6ctBn5WqqWWipv33xl8LNmt0PlOS5odya4QvdnmtnvbBKy40ehajKsb
 CwOashb/fSHHJJYCY+cfGU3xHRTtvVayRBBfRCssBlnekxK7T2q7AUtKuRFa+NO4W0kQF0g7muL
 MAqYIk1iwD2LjpuASqMHfjp0=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 07dcfafe6816c421;
	Sat, 12 Dec 2026 13:49:41 +0000
X-Mizu-Trace-ID: 07dcfafe6816c421
X-Migadu-Flow: FLOW_OUT
Message-ID: <c26598c5-6377-41b3-9575-9b4883a8be09@linux.dev>
Date: Sat, 12 Dec 2026 14:49:38 +0100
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
Subject: Re: [PATCH] platform/x86: eeepc-laptop: Clean up rfkill on hotplug
 setup failure
To: Guanxin Li <202635561@mail.sdu.edu.cn>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones"
 <luke@ljones.dev>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org
References: <20261212133105.1299970-1-202635561@mail.sdu.edu.cn>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261212133105.1299970-1-202635561@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/12/26 14:31, Guanxin Li wrote:
> When eeepc_setup_pci_hotplug() returns -ENODEV, eeepc_rfkill_init()
> still tries to register the ACPI notify handlers. It then returns
> -ENODEV without undoing those registrations or unregistering the
> rfkill devices. Probe frees the driver data, leaving any installed
> notify handler with a stale context pointer.
>
> Run eeepc_rfkill_exit() for every error returned by eeepc_rfkill_init().
> The per-radio checks already handle -ENODEV for unsupported radios.

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
> ---
>  drivers/platform/x86/eeepc-laptop.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/platform/x86/eeepc-laptop.c b/drivers/platform/x86/eeepc-laptop.c
> index 8a640c25830a..b9e773849495 100644
> --- a/drivers/platform/x86/eeepc-laptop.c
> +++ b/drivers/platform/x86/eeepc-laptop.c
> @@ -873,7 +873,7 @@ static int eeepc_rfkill_init(struct eeepc_laptop *eeepc)
>  	eeepc_register_rfkill_notifier(eeepc, EEEPC_RFKILL_NODE_3);
>  
>  exit:
> -	if (result && result != -ENODEV)
> +	if (result)
>  		eeepc_rfkill_exit(eeepc);
>  	return result;
>  }
