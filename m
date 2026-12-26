Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798312835;
	b=WHrTXChLRxTbdpNYhMuW7uLH9GKECH0oBJWdU3ITXnOEulQW0UzZfD7UdwKy+LvHmdwI
	 qGLw9Mw16/aUfql5q/5nraMnjpHce7YkAA+1V894GDK8NBU+CwTlFIHWxd7s/nNTand0A
	 6ZR00yHjb4DlBdth5WGJlPBCoIpgaDKI5Ac9bCcNNvMrgkKt1hyhSIax+DgaO3UC9jF6e
	 QrG4URHxmR2y8U2NWAZdv04AXblAy4FFLYuAbG6+RsS8W+N6a6VU+aGgJ5nyqqRyC6t4u
	 HmCBmzzanafGIh2fsIWzgDau1Ulvo/AZu8k+FNKs65lgLWWpr1alngdZTDyM985hyQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312835;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=eJhak3n8ZKovE5X4k4bNLztt8sXBxnTX8uewZIAktXo=;
	b=Fq3xgpspapS8suBM5d5ajvurpMpKwPAi9t1voX8qLVOLsS2gffhql48PIZt9hStF3Jv7
	 8uwBfQfn2QLDHbjK2SVcLyrWxQtJ+4mCCp7AFv4iTzou8NiqBeLqrlarQ7DoSqA3KBiNC
	 CbeGOzFiigBCzx3uxvEqQ8/zFMe5Fy8ckH+haaWQ/ZYPjcjNSEcxXlGHgKAIGSKVGBLI0
	 6iKYBr8y6bHEZkPKw4ZKBOtKvG58CPOeO9dyePVOkCu1TIxU/SCniVtpz0+hDy/m9LKAz
	 dwL8MSZkzPJOt2Ia8WnhdXVZtOqh55khsYi4/lI7S1KISwOe5IF0CJY2YkUqczlzgWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=n3cS6rV8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E42606A31A;
	Sat, 26 Dec 2026 19:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=n3cS6rV8
ARC-Seal: i=1; a=rsa-sha256; t=1798312820; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=lZinMJPJ4AZKCEr3mPqqQ2wsijXAVdImvH9DBoR8r6uE397asDRWjte0WwMBUrmcYB5bVLiPHPj+YYZCkCV86cv+Y1DQQHjV9NrVUSYJciMoHs1/FXdY0Dnp45Cj1nfJADtLJ1SJmZ77yHdGc/IDk4M3tR81HaPUXYnbIhqKX40=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798312820; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=eJhak3n8ZKovE5X4k4bNLztt8sXBxnTX8uewZIAktXo=; 
	b=gJoEEiPg3z/BE/ePAQztLhHqor4L1B1zjJwVT7EKp7wX6WWh26+NC6bLNB7dAdX/z+HZ/thdp+/84raofJKxqTbaX9ezX7B27qpdzUV9Qwim0jloWek63wVHSBLuWDaPTTgJ7VO0YcXJAXkoAA/XlwifHTEl2XEXO5t/30w2yJg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=n3cS6rV80s2XJvrwMfNilPQtSRQiGvCcZScOuwVI/1lV4PvoY8NC+z6CnyDMYLlcKzuPt+cGA4SenNVBiKTPxXjocVEES/AE0DMMkWhJdz8+FHjJ/dthiJhIwBgtuk/VqlN17bfY+m1IgdkinFPL9c+qHiBgjCBC6gpSEWezS+YO6YHOzEHw0ev+PDl0WxXnvBpLTZlDHT/1OYFhKo+phg7AmhRfopRGav4JkwkWOz9PxRMGT432zqEs4cqheJcn0GSOR28VQP4abiGneZ+g/OofTPWC/Iy2CoxhhGS+X2e0/h2TnZhXjaSGftmXqzo8lC9IaT07vdMKybvOWzO/jg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=eJhak3n8ZKovE5X4k4bNLztt8sXBxnTX8uewZIAktXo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798312816510700.7547525105766;
	Sat, 26 Dec 2026 11:20:16 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2] platform/x86: ideapad-laptop: Fix DYTC profile
 use-after-free
From: Rong Zhang <i@rong.moe>
To: Luo Qiu <luoqiu@kylinsec.com.cn>
Cc: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Ike Panhc <ikepanhc@gmail.com>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <DA72EC727754554D+20261225162842.4041-1-luoqiu@kylinsec.com.cn>
References: <DA72EC727754554D+20261225162842.4041-1-luoqiu@kylinsec.com.cn>
Date: Sun, 27 Dec 2026 03:20:09 +0800
Message-Id: <179831280954.25444.1785746925014669793.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Luo,

Thanks for working on this.

On Sat, 26 Dec 2026 00:28:42 +0800, Luo Qiu wrote:
> ideapad_dytc_profile_exit() is called from both
> ideapad_acpi_remove() and the probe failure path. It destroys
> priv->dytc->mutex and frees priv->dytc, but the platform profile
> device is registered with devm_platform_profile_register().
> 
> Devres cleanup runs after the driver remove callback, so the profile
> device remains registered after its drvdata has been freed. A concurrent
> read of its profile sysfs attribute then calls into the driver with the
> stale pointer:
> 
>   BUG: KASAN: slab-use-after-free in dytc_profile_get+0xb1/0xe0 [ideapad_laptop]
> 
>   Call Trace:
>     dytc_profile_get+0xb1/0xe0 [ideapad_laptop]
>     profile_show+0xe4/0x1d0
>     dev_attr_show+0x4a/0x90
>     sysfs_kf_seq_show+0x29e/0x4a0
> 
>   Allocated by task 411:
>     ideapad_acpi_add+0xd1f/0x2420 [ideapad_laptop]
> 
>   Freed by task 7150:
>     kfree+0x1c7/0x500
>     ideapad_acpi_remove+0x148/0x3d0 [ideapad_laptop]
>     device_release_driver_internal+0x35c/0x560
>     unbind_store+0xde/0x100
> 
> Subsequent reads through the stale drvdata also observe corrupted
> values. They trigger WARN_ON(val >= PLATFORM_PROFILE_LAST) in
> get_class_profile() and fail with -EINVAL.
> 
> Keep the DYTC allocation and mutex lifetime under devres by
> registering a release action before registering the platform profile.
> Reverse-order devres cleanup then unregisters the profile before
> destroying the mutex and freeing dytc. The caller continues probing when
> DYTC setup fails, so release the action immediately if platform profile
> registration fails.
> 
> Fixes: 0d882fae334b ("platform/x86: ideapad-laptop: Use devm_platform_profile_register()")
> Cc: stable@vger.kernel.org
> Suggested-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>

Usually here should be a Link tag to where the change was suggested.

> Signed-off-by: Luo Qiu <luoqiu@kylinsec.com.cn>
> ---
> Changes in v2:
> - Manage the complete DYTC lifetime through devres: register a release
>   action for dytc and its mutex before the devm-managed platform profile
>   registration. Reverse-order cleanup unregisters the profile before
>   destroying the mutex and freeing dytc.

You dropped Mark's Reviewed-by tag and mine due to the massive change,
in which case the changelog should mention any tags being dropped.

> - Release the action immediately if platform profile registration fails,
>   because probe continues without DYTC after non-fatal initialization
>   errors.
> - Assign priv->dytc only after all registrations succeed.
> - Add Cc: stable and Suggested-by tags, and update the commit description.

Link to v1.

> 
>  drivers/platform/x86/lenovo/ideapad-laptop.c | 57 +++++++++-----------
>  1 file changed, 26 insertions(+), 31 deletions(-)
>
> diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
> index feaff5eb4b98..ab97f48863ae 100644
> --- a/drivers/platform/x86/lenovo/ideapad-laptop.c
> +++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
> @@ -1203,8 +1203,18 @@ static const struct platform_profile_ops dytc_profile_ops = {
>  	.profile_set = dytc_profile_set,
>  };
>  
> +static void ideapad_dytc_profile_release(void *data)
> +{
> +	struct ideapad_dytc_priv *dytc = data;
> +
> +	mutex_destroy(&dytc->mutex);
> +	kfree(dytc);
> +}

Nah.

Ilpo said:

	One could consider using devm_*() for everything with [devm_*() helpers, or]
	devm_add_action_or_reset() for those that do not have devm_*() from core.

Please use devm_mutex_init() and devm_kzalloc_obj() to get rid of the
redundant devm release callback.

-- 
Thanks,
Rong

