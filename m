Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=r354sMdbYZHVoSLSX/PHhYxg0ioRv8N7qW7vM7InQl6Qkpx1CeoVMV8/5FTz9CXaBL+2
	 5obJSeD6Fst+pJ/dS81RSI++vuBe8IOVvfJwNw8PfRNm0ctIqU/UWY18Tq5cdElSl6xQ/
	 i6YMaG0UA7d+dPz4uObrXaXzdtiKA3Sg2lF+gRQtuCpkqcoPDvKxXKtO4zVz5tlUSyQyX
	 4/OgkyR/ye4Q14arXTzbZuRioc6/n3YVprgedkcU62VdibPln5RdBvzM5c4hNhBJMY5+J
	 UFYIScPVKgzolnvJLvi2bWBavXcKmKT5SVl9EzFnqUrytPXlFCe2idZ6rT8bjgm2ecA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L83Ghq5FTgyXrqQquBLVrzwUCDjWrVNn47D8S/MYDMc=;
	b=Eo5Z/Kpvj09HLC3J2cv4iy43TWikfQBn1rlxSJC6SmUipFaTK8aP4MFSUDccLPSut0DM
	 veXt9El4vNPCNe82uCctUrLBrSquOFcJyhFxyubdTn43Z+pxCxsadtukZTdKTDxdbNjwj
	 MQHgM24z0r22GmRwfh3B5xVxFSt736XnEDcqXXx4d5rOeoHnHPR3hWIAVqYjUyroK6QD/
	 mnZy9Ei5dNT5TAiYEgkShBp+huSKS8owVssDt8QRz7ZejxTTvnJ/JGGFXWfT5Ye2Mmakq
	 Tk0BFFHf7is7pJsNY6dG8NfITnCCOtxmT7ORKSpBtKlMNhJAuJkVbObpHL1kCeY4u8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8SOHRRp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746F4606FA1D;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8SOHRRp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97B191F02811;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239280;
	bh=L83Ghq5FTgyXrqQquBLVrzwUCDjWrVNn47D8S/MYDMc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d8SOHRRp/IjVbU+mWc1yJD00raOjngZWgGogf5G6SwcoXxdYSlfmrKZoSm0TVRQGv
	 2MP842RGDXvqvnw4u+KRTMVHZWTHpu7YBEO3Wk0KgW+YKgTzKu4VUS65Qo2OIulXos
	 Ip/Als7JpQejoNVkWvnD56338bXoVfZVu3DkiNpRm9vCAkBLhMC5/4/9irIms9VNE7
	 R7X9rReDXlqFZEskjDkqQoHsSP2tvtR+9gMtXN3bdjmaacgFWnXtQWByMSmwupv2+f
	 FfnoayminMOEOAYuTS0GYkYV3vjbkTDff5TLQQeeQxbD4adXNEiUMCsKZ8L9HkmLad
	 JrzAM7UactSVw==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	Hans de Goede <hansg@kernel.org>, Denis Benato <denis.benato@linux.dev>, 
	Ahmed Yaseen <yaseen@ghoul.dev>, platform-driver-x86@vger.kernel.org, 
	"Luke D. Jones" <luke@ljones.dev>, Corentin Chary <corentin.chary@gmail.com>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/x86: asus-laptop: drain sysfs before destroying
 rfkill
Message-ID: <20261214-brawny-augmented-tanuki-3ff8f1@quoll>
References: <20261212093135.2754670-1-haojiang@stu.pku.edu.cn>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212093135.2754670-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:31:35 +0800, Hao Jiang wrote:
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
> 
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

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




