Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548409;
	b=KvqfMonqM5JowY7LRcMfSuGF09r4r1pFYNIyR10v+pucYtDIGpPF2R8dq826jYgLADK4
	 tyai6lb1GcXjd8+lg0xgt9y5+I8o23MuGe4IU0X7aVrHxasx056K6FiH02Ratv5PkvhM5
	 l4jAxc2vIBv/6TyR9id0QrWts2B7KjkUw+BSBL+uvdvsMg6gqVgbop8dbt6BnZPoWHVOW
	 JWB+do5FjxNjOa3+pAUPcQ+VGBO4pgi1x9XV3vROdHWcSWscIMxcHeOG0lBUQ3w4pFBW/
	 UxhBscqaRGkKusXSLENVoLD7NlIDOKX12Vg7ROjT2pYRpWlN/8fSII2DOaDjD/4qzBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548409;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=L5MMZHDnUwSMZ1Mfq9uZSY7H+tzPy09mA5alpKopVHA=;
	b=r4gj/qfKy8V78BSxc+T/zoaFzQE9Xtz0j05rc7HbjVrPdn0xePjGSmqIlMLNu+U636lc
	 Uy2EAUriB0LS+lOWac5ZJnVwG2fmk1XEZfS5nbAlY1bYBH7kiKJfFpScuMgc4cheH67Tp
	 anfcItCj223INdXLjtJLo2OeLIwrhWO7FY9Deb4jhEeMpo5uLiaVIaUSuY0o+CiU0ksN+
	 LwEkTqzd6Lfbtfc2m15es2morQ31S1gmj1RhsuIFvsevvE34kZw1OkORY+VYA/WR/hKZA
	 Pf5PRb3+STQ5Vfh3I7+0DVuMfCDkPiTcqv6Lo4LOxq7MICngR8b6AHZDS0NaylDlJMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=IIhnYrg3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A78606A31F;
	Tue, 29 Dec 2026 12:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A78606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=IIhnYrg3
ARC-Seal: i=1; a=rsa-sha256; t=1798548392; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=WQYVYew6651ufjOkw5Fj5R7uAbPElxiLOSwr8GQ5CNuwgwyCkQE4GVnWFrMYI+Ke6khKxjm75Uu8jadBOxpbGLFbkc3dy3WhZr6+PFRXhzYiyY9o1b2ttZhMkLSb9Uc/0HSylDm+N87Z8GRhvrepzFyYqqUU4bTrPojcKztzubU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798548392; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=L5MMZHDnUwSMZ1Mfq9uZSY7H+tzPy09mA5alpKopVHA=; 
	b=Jo4I8Mfh9AqImMb6NYfpqgQNeq98e3gXgBBtcsBrRL1bPXsdsXHR43QYi4oFQamVicB1pWn9Se5IC47BKE49nGibnyHi2sV69+2n7Oagc2xsoN15fUGA9gHD3cUnLMiK+e3d/KYfBfdYRfqGqFFv+rz4JVez01hkMF1ODPfT4o4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=IIhnYrg3jKaMLfc8Z4cqMt+tuDkUXox+8dwrqElfrwflzyoJZO8aWc0T8jmavAg8bQoZFPFgo2J8fFSm3FCNFTPk+UwGAjCvGnRSWs5l8qNiAsAFOvAwzmRDgNXdIzMWg/7su8NDo6gsFntwjh1iah1fUqoC2DN8BHs/nXBKgj+gceR9shVeGdIR0UAqzQCOt/wUJCw/KiSeGGw5d1MVRQBydVAO+ESDdgysuL9V4aRzRKbeU4QtwyAoTtsC+quybFsFfwjLL91Y7jYOAP6c6b81QJU6DS7osa5PcUtnbpDdUoGLvRgtbQpvqVXE/657G4omTTbCoqs+zR3QN49oGQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=L5MMZHDnUwSMZ1Mfq9uZSY7H+tzPy09mA5alpKopVHA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798548390125868.0619710516727;
	Tue, 29 Dec 2026 04:46:30 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] platform/x86: lenovo-wmi-capdata: fix objtool
 fall-through in lwmi_cd_stub()
From: Rong Zhang <i@rong.moe>
To: Slark Xiao <slark_xiao@163.com>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe, 
 hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Claude Code <noreply@anthropic.com>
In-Reply-To: <20261229102522.15160-1-slark_xiao@163.com>
References: <20261229102522.15160-1-slark_xiao@163.com>
Date: Tue, 29 Dec 2026 20:46:23 +0800
Message-Id: <179854838319.638923.15778182688425929939.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Slark,

Thanks for working on this.

On Tue, 29 Dec 2026 18:25:22 +0800, Slark Xiao wrote:
> In my local environment, Ubuntu 24.04.4, GCC 13.3.0, I got a build
> error with default configuration by command "make menuconfig":
> 
> ......
> drivers/platform/x86/lenovo/lenovo-wmi-capdata.0: error: objtool:
>   lwmi_cd_stub() falls through to next function __lwmi_cd_cache()
> ......

Weird formatting. Ellipses are needless in the context.

Remove the ellipses and indent the block like you did in the later
paragraph.

> 
> lwmi_cd_stub() terminates its LENOVO_CAPABILITY_DATA_01 branch with a
> default: unreachable(). That path is not provably dead to the compiler:
> priv->info->type is a runtime value and the function accepts any
> capdata type. On GCC, unreachable() only emits an empty asm volatile,
> since CONFIG_UBSAN_UNREACHABLE is disabled when objtool is enabled, so
> no terminal instruction is generated and control falls through into the
> next function:
> 
>   lwmi_cd_stub() falls through to next function __lwmi_cd_cache()
> 
> The build then fails with CONFIG_OBJTOOL.
> 
> Replace unreachable() with WARN_ON_ONCE() and propagate @err as before,

Is it meaningful to use the _ONCE variant? Usually it's needless to use
it unless the function is proven hot.

> keeping the stubbing path non-fatal. If a runtime cache refresh is ever
> added for another capdata type, this degrades to a warning and the
> original error instead of executing undefined control flow.
> 
> Fixes: 952f7fcb161a ("platform/x86: lenovo-wmi-capdata: Register component even on WMI error")
> Signed-off-by: Slark Xiao <slark_xiao@163.com>
> Assisted-by: Claude Code <noreply@anthropic.com>

Could you (or your agent) read the documentation carefully? In the past,
when we still required it, its format was not like this. Now we don't
require it anymore. Did you ever run scripts/checkpatch.pl?

Please drop it.

With them fixed:

Reviewed-by: Rong Zhang <i@rong.moe>

-- 
Thanks,
Rong

