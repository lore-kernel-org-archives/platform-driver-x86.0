Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239281;
	b=MMWNsViMtB734ztPWxby9gpyh29xPzog3tmHz/5h+Yx0LAwK/DRMexnaxXEmJ3JKrR7k
	 y87MX93H5vGJsdJKHADKr+gm8O5WCW8BWsDXB4HYqD5qjBv6y+zvA2Pcp1KD2wjtEooCq
	 fF8Vxp3D+5K0LJRWaRMiVA6V4BhLvzJ2OtIOM3kRq0lWURevkGN+f7n0SVaN1YQZRlrmn
	 VCe9sh/2N/vsM30v54hJpTBxSvrHkl9yNZx2gfSc47psG4WuJtUGqba9XONF3Hp2/iMCa
	 AbrOvzXEeXktopzCaLcQ5bBtH4b4xkOU01wb1+3RnpYB3NZXg374LZxYMEx2viUuMhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qRcLmSqcI0gmvIudnOIwmbVHKbotEGG6LtK3EOGg7tk=;
	b=jXhn1vL+u7tbZ5e0yHJA0fRn3hzrhdrAuQ6jPBqNQpYp1tWP+mT/2YA3w7TXyaYDhUnL
	 vjsJY+gOs7D31ICPGaEsA+MCJxCcee/ok3j67QRMFG2M+0VeFOaDceI+XuNtOBSA264qF
	 o8bLZGpjRO6/9JxzSEJSycoHQUXv0vuQUDEcia2KaliwJOXXnDqMwr04qfXmjkT/hkDdk
	 JsvhHrEfH8cpny/3hdkAr1ZmtMPM7DaLUu4Du5TIy1P1QID8JNxIRTP5RyVsC0RHAQ6Ee
	 Ggrd0w9sNZZPPcagPfGORVlhiPS6+AdAuNshIwI8P9z1QXXG9jTki0uXq6pIpXWoBaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pg2vlION;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EFA607041A;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pg2vlION
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04C261F02829;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239280;
	bh=qRcLmSqcI0gmvIudnOIwmbVHKbotEGG6LtK3EOGg7tk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pg2vlIONXw7YaSj0KlyOFI5+gKvArQAYJnPepLqvBGgNGHJRk8wPKW1HxtZkEpmEZ
	 UTIuRZPzQZRYQW2YP9CIh9BASdRDsUuX5sKUBOQItcrxH4LA935EfT+En+5cyTfer9
	 J9BjimdcBgzTIziKgcf7W/X86NkoPlpsiBsN3Cxfp0/mMGnqZMarNu9LtzDboSPd8F
	 niIYtuMlGbwSzA05ipNdyED2Ez+X0qE9ikD5BuybBZY00qxDyBBayyjTdNzSkWYQOE
	 JL77KTkiwgXibmrNGiCi8K4csLe5t8cOm0EHjmpmgl3BLaZQJnpOY0g6CJDwr80lAN
	 j1lLekKXkCrNA==
Date: Mon, 14 Dec 2026 10:07:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-kernel@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Stuart Hayes <stuart.w.hayes@gmail.com>
Subject: Re: [PATCH] platform/x86: dcdbas: free SMI buffer in dcdbas_remove()
Message-ID: <20261214-prehistoric-puzzling-flounder-edbf31@quoll>
References: <20261212093141.2754741-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212093141.2754741-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:31:41 +0800, Hao Jiang wrote:
> dcdbas_exit() frees the SMI data buffer with smi_data_buf_free() before
> platform_device_unregister() removes the driver's sysfs attributes.  The
> sysfs store callbacks can still be running at that point, so a write to
> "smi_request" that is in flight while the module is being removed keeps
> using the freed SMI data buffer.  smi_request_store() takes smi_buf.virt
> and then reads smi_cmd->magic from it through dcdbas_smi_request(), which
> is a use-after-free read of the coherent buffer.
> 
> The window is small (the pointer load and the magic read are a few
> instructions apart), but it is reachable.  The report was reproduced on
> Linux 7.4-rc6 (292ac9b693fa) with the unmodified dcdbas module, and the
> same report appears on current mainline (07aa4b02beee), where dcdbas.c
> is unchanged.  A KASAN report in smi_request_store() is included below.
> 
> Free the SMI data buffer from dcdbas_remove() instead, right after
> sysfs_remove_group().  sysfs_remove_group() drains the in-flight sysfs
> callbacks before it returns and the platform device is still alive
> there, so the buffer can be released safely.  The comment in
> dcdbas_exit() that claims the buffer can only be freed from the module
> exit function is therefore obsolete: sysfs_remove_group() now waits
> for running callbacks and removes the attributes before the buffer is
> released.  dcdbas_exit() no longer frees the buffer and no longer
> dereferences dcdbas_pdev after platform_device_unregister().
> 
> Fixes: 435a80f610b2 ("[PATCH] dcdbas: dcdbas_pdev referenced after platform_device_unregister on exit")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
> CONFIG_KASAN_GENERIC=y, CONFIG_DEBUG_SHIRQ=y and CONFIG_PROVE_LOCKING=y.
> With the unmodified module an in-flight write to smi_request reports the
> use-after-free below in 5 of 5 runs (one without the window widened by a
> probe module); with the patch applied the same write in the same window
> reports no use-after-free and no warning in 4 of 4 runs.  A reproducer is
> available privately on request.
> 
> [    9.938655] BUG: KASAN: use-after-free in smi_request_store+0xa1/0x120 [dcdbas]
> [    9.938663] Read of size 4 at addr ffff88800c880000 by task sh/94
> [    9.938672] CPU: 1 UID: 0 PID: 94 Comm: sh Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [    9.938682] Call Trace:
> [    9.938684]  <TASK>
> [    9.938733]  kasan_check_range+0x39/0x1c0
> [    9.938738]  smi_request_store+0xa1/0x120 [dcdbas]
> [    9.938744]  kernfs_fop_write_iter+0x1ee/0x2a0
> [    9.938753]  vfs_write+0x5f8/0x7c0
> [    9.938768]  ksys_write+0xc4/0x160
> [    9.938789]  do_syscall_64+0x11a/0x610
> [    9.938795]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> [    9.938826] The buggy address belongs to the physical page:
> [    9.938828] page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0xc880
> 
>  drivers/platform/x86/dell/dcdbas.c |   10 ++--------
>  1 file changed, 2 insertions(+), 8 deletions(-)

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




