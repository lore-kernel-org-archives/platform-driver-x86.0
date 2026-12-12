Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080014;
	b=Sm50oJRHiPN684KDwuqTJrAjJHvY9dclv0fZVUXFPqdxZ4kx44qql+73b7BNZgeZUlHo
	 8Y4ybJnD646qiKPsvscESd+R1AnJ5jCJHj3eCUlw5Lc5QKK0FLZjNCRkfVj9kdA5h2Ras
	 lncF6Fsb886s/bEPLqvLTMr99Pj1OO3OKzEU3mQ41bMlUmy4S5AW9YQETlAsUdhFdPVkx
	 ytDMJm3134rRIPREDNE8E/8INhcW0iAZ0rrRRjY3hY4QqenejdHnbcDfy9NeEReB+gfLt
	 IBlYDtfXpdQxpdiDFwe1YsivuKM0miiZLrPy/CxBdETiW2mDl0p2Cye8RWZHmtWZmIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080014;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ip1rxuUQbmvmJLDpCJtGtuauTrPpU2D3Vu0lmxh5qM4=;
	b=GpDHOwrdaSR1i9lgKGPJjUPCOabqDnShBxlM32o75sXZ4zdrVqlxs4zC3esCDy0+Yqui
	 Dh0JKfvlCIzhzpK/SHjfI2yIkPFOv8ho+xIvVVXsoIdRP4TBYrBkU1LhQ8dBP7MZp1iKM
	 pVqP9Ab2mDB82mfzHe0TRNVkjFdofAFIdX2obByZwyC8VvXhS1JuA9Y31IzlaN4vdsG8H
	 SsXD+0ZBeuovjc6QptBd6Przc/xGAwAdHWBJYjp9Tmz3Wlyp8OlcVkEMvF90Nwoxy0Scp
	 bCdTsdWTIq9IwndB097hL1B0O5s+Z9pGorTbJWdL0n6IVOklyblv7f1lgqntDWbMU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="LkwBg/+j";
	arc=none smtp.remote-ip=91.218.175.244
Received: from mta0.migadu.com (out-244.mta0.migadu.com [91.218.175.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60B2606A325
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 12:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60B2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LkwBg/+j
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Lkv5udIlnfEF2uY5EufdkKeeq5aecwGESw21e6/+64Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797080010; v=1; x=1797684810;
 b=LkwBg/+jWBFNEm+le4RNWL+7OCzU7zzgWn8hXVho+cy8Uvqh9blQpRP2QysNBaaBZTQsr2XB
 zr9lZNZ4eBKEgOze8D5AureVaRd0eUq8q7OMPpCp7dieEIc5zx464o1a4BEKGFy1pNmUHrG4Sai
 DlEbR0VkF2jUAtP4MLwJSpqg=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ce76e0e438bbb74c;
	Sat, 12 Dec 2026 12:53:30 +0000
X-Mizu-Trace-ID: ce76e0e438bbb74c
X-Migadu-Flow: FLOW_OUT
Message-ID: <2bb72bf0-0f09-439e-b594-26d6fcd7b347@linux.dev>
Date: Sat, 12 Dec 2026 13:53:29 +0100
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
Subject: Re: [PATCH] platform/x86: asus-laptop: drain sysfs before destroying
 rfkill
To: Hao Jiang <haojiang@stu.pku.edu.cn>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones"
 <luke@ljones.dev>, Ahmed Yaseen <yaseen@ghoul.dev>,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212093135.2754670-1-haojiang@stu.pku.edu.cn>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261212093135.2754670-1-haojiang@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/12/26 10:31, Hao Jiang wrote:
> asus_acpi_remove() frees the gps rfkill before it removes the sysfs
> attribute group.  asus_platform_init() creates the driver's platform
> device and its attribute group, which makes the "gps" attribute visible;
> gps_store() calls rfkill_set_sw_state(asus->gps.rfkill) after the ACPI
> switch.  In asus_acpi_remove() asus_rfkill_exit() runs before
> asus_platform_exit(), so rfkill_destroy() drops the last reference to the
> gps rfkill and frees the struct rfkill, and only later does
> sysfs_remove_group() remove the attributes and wait for store handlers
> that are already running.  A write to "gps" that is in flight at that
> point reaches rfkill_set_sw_state() with the freed rfkill.  The window in
> the driver is a few instructions long, which is why it has not been seen
> without widening it in the test environment.
>
> The report below was reproduced on Linux 7.4-rc6 (292ac9b693fa) with the
> unmodified asus-laptop module, and on current mainline (07aa4b02beee),
> where asus-laptop.c is unchanged.  It is a use-after-free read in
> gps_store(): rfkill_set_sw_state() takes the lock of the rfkill that
> rfkill_destroy() freed, and the allocation and free stacks point at
> rfkill_alloc() from asus_acpi_probe() and asus_rfkill_exit() from
> asus_acpi_remove().
>
> Fix the ordering by calling asus_platform_exit() before asus_rfkill_exit()
> and the other exit helpers in asus_acpi_remove().  sysfs_remove_group()
> deactivates the attribute nodes and drains the store handlers that are
> already running, so after it returns a new write to "gps" gets -ENODEV and
> cannot enter gps_store(), and the rfkill can be destroyed safely.  The
> platform device is unregistered at the same time; it is the parent of the
> rfkill, backlight and input devices, and each child holds a reference on
> its parent until it is released, so unregistering it before the children
> are torn down does not free anything they still use.  The attribute group
> is removed at the same point relative to the platform device as before, so
> no other ordering changes.

Hi!

Thank you for fixing this!

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Fixes: 18e1311ee71a ("asus-laptop: add gps rfkill")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
> CONFIG_KASAN_GENERIC=y, CONFIG_DEBUG_SHIRQ=y and CONFIG_PROVE_LOCKING=y.
> The machine has no ASUS ACPI device, so the test environment provides a
> fake platform device and ACPI return values; the asus-laptop module under
> test is unmodified, and the short window was widened with a probe module
> in the test environment only.  With the unmodified module an in-flight
> write to "gps" during unbind produces the report below in 3 of 3 runs;
> with the patch applied the same write in the same window returns -ENODEV
> and produces no KASAN report and no warning in 2 of 2 runs.  A reproducer
> is available privately on request.
>
> [   10.909967] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [   10.909988] Read of size 1 at addr ffff88800c804018 by task repro/79
> [   10.910259]  _raw_spin_lock_irqsave+0x3b/0x60
> [   10.910272]  ? rfkill_set_sw_state+0x2a/0x150
> [   10.910286]  rfkill_set_sw_state+0x2a/0x150
> [   10.910316]  gps_store+0x139/0x1a0 [asus_laptop]
> [   10.910416]  kernfs_fop_write_iter+0x1ee/0x2a0
> [   10.910782] Allocated by task 83:
> [   10.910835]  rfkill_alloc+0x71/0x190
> [   10.910844]  asus_acpi_probe+0x1587/0x1bc0 [asus_laptop]
> [   10.911064] Freed by task 101:
> [   10.911126]  device_release+0x70/0x100
> [   10.911152]  asus_rfkill_exit+0x10e/0x130 [asus_laptop]
> [   10.911173]  asus_acpi_remove+0x6c/0x120 [asus_laptop]
>
>  drivers/platform/x86/asus-laptop.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> diff --git a/drivers/platform/x86/asus-laptop.c b/drivers/platform/x86/asus-laptop.c
> --- a/drivers/platform/x86/asus-laptop.c
> +++ b/drivers/platform/x86/asus-laptop.c
> @@ -1914,12 +1914,12 @@
>  
>  	acpi_dev_remove_notify_handler(asus->device, ACPI_ALL_NOTIFY,
>  				       asus_acpi_notify);
> +	asus_platform_exit(asus);
>  	asus_backlight_exit(asus);
>  	asus_rfkill_exit(asus);
>  	asus_led_exit(asus);
>  	asus_input_exit(asus);
>  	pega_accel_exit(asus);
> -	asus_platform_exit(asus);
>  
>  	kfree(asus->name);
>  	kfree(asus);
>
