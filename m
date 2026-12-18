Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607899;
	b=Jfss7UbSZ893OCFGjwluOtA9AWh7Uhxd/JM6wkACjpAMZ+jw7BMk9Is/irGMYvmI9ChS
	 elGMEv+QuT1XZUDUbt9xIp/BJ7wJVOIxd/DKnnwbJxqMSoG7udRYsNHCv2mYXxfdABqfU
	 8LA3TuWBC/kivbJ1RbgUH9p6j9NRoM3w/VrsXow/DmC2/W4VZlLHq7koT66tKznwHxmeb
	 lWFy2MbCkX19bwlYsYaU57UNUsnCrv5ckJgaiunmLFhZggkxD0iS9vo4f6lZmNJITVZ3P
	 fO5aTjO7XX6dpmiJlqmFYWBHBDR/FS0fX0AjQ62o/0D9HKZK8c/gbdsmLQNvNw2fvug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607899;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=j6RCQcwOxAXaHtkV2csBcnW/ncuHKbL4IeLcoUJKcbw=;
	b=HQ1yJPhCdPD7Zx2+rhIxhDfiGNfKyRETsan26MYcuuBKalxYxCPNzH4AlYr2adykTVy5
	 icNE0NrLfPQFyHE2km3DO6903NvjtEr8vdH5p2geXrjfF+BSRZQc+2gWXzgSdBxDwjLfI
	 uqwyFB+LzysnOOT1Namh6n4AwUuCagsHdz/DHuQxeDXkw2I39ZObeIE4uovpOW3m6Auwj
	 Q7IdiMcWsZr3LzCi9X5Crvm9kwaFHjp+QiFfpqrj+BVjmcyvww/G+KiknW+6veA376/ev
	 IZJ2c559bbxifesgF9cyi8gpeqSjxI+d2ec1e3MVPIamrMewPTUICahytp1we0rPvAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5GipXSw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C030606A688
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 15:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5GipXSw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEE9C1F00AEA;
	Fri, 18 Dec 2026 15:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607899;
	bh=j6RCQcwOxAXaHtkV2csBcnW/ncuHKbL4IeLcoUJKcbw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=c5GipXSwtwf3oxfK68l7up4NB78Mw/9nZrZXOuUlGeBaxtXZ4Wp/SX/T+a2QC01zu
	 Bp6C1HWd8+ed74FSFt0yYcuD2wn0J+C1idjDBe9CijRMb1Wz3XnNPUG2n/j7Xzuakj
	 nGNs9NXnfB1Ir6PK3/1ainMoJeElLQHMzTfnTyNdNX6c8GzBNi05nz2z08AmPmWZQe
	 U74UxDorpIVAh1HA/iGqQ+ZYPYS7/IXAHw/19tkn1PvvZuBwzEQzcutM/BfyV6fhdg
	 DUsi3MPgKrELO7G1qb1pYI0Yo/c4kDMx61caa/Eu2Y8aeXBjBN0u6Qsrnzw8vTTqmT
	 1Wxw7yq5t/AFw==
Message-ID: <02a665e4-15b4-48ff-8edb-43ada3437839@kernel.org>
Date: Fri, 18 Dec 2026 16:31:35 +0100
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
Subject: Re: [PATCH] platform/x86: lenovo: drop extra Yoga Tab 2 fwnode
 reference
To: Ruizhi Liu <rliu0@outlook.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>,
 "Derek J . Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>,
 Johan Hovold <johan@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 platform-driver-x86@vger.kernel.org
References: <OS8PR04MB8354C8D8DE3B52E02685C77EEE5C2@OS8PR04MB8354.apcprd04.prod.outlook.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <OS8PR04MB8354C8D8DE3B52E02685C77EEE5C2@OS8PR04MB8354.apcprd04.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 18-Dec-26 04:34, Ruizhi Liu wrote:
> The Yoga Tab 2 fastcharger shares its platform device's managed software
> node with a serdev device and takes an extra reference before registering
> the serdev device.
> 
> Before commit f8623ce59649 ("software node: only let the owner release a
> managed node"), serdev removal also dropped the managed node's creation
> reference, so the extra get compensated for that put on the normal
> removal path. Since that change, only the owning platform device drops
> the creation reference. Serdev removal now drops only the reference
> taken by its registration notification. The driver's extra reference
> remains after both devices are removed, leaking the software node and
> its properties.
> 
> The extra reference already leaked if serdev_device_add() failed before
> device_add() could notify the software node, for example when the
> controller already has a serdev device. serdev_device_put() releases
> the serdev device, not the software node.
> 
> Drop the extra get and its outdated comment. The platform device keeps
> the node alive until serdev registration; a registered serdev takes its
> own reference through software_node_notify() and drops it on removal.
> 
> Fixes: f8623ce59649 ("software node: only let the owner release a managed node")
> Signed-off-by: Ruizhi Liu <rliu0@outlook.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> 
> ---
> diff --git a/drivers/platform/x86/lenovo/yoga-tab2-pro-1380-fastcharger.c b/drivers/platform/x86/lenovo/yoga-tab2-pro-1380-fastcharger.c
> index 9e2ac80edbed..3e4f5806160a 100644
> --- a/drivers/platform/x86/lenovo/yoga-tab2-pro-1380-fastcharger.c
> +++ b/drivers/platform/x86/lenovo/yoga-tab2-pro-1380-fastcharger.c
> @@ -257,8 +257,6 @@ static int yt2_1380_fc_pdev_probe(struct platform_device *pdev)
>  
>  	/* Propagate pdev-fwnode set by x86-android-tablets to serdev */
>  	device_set_node(&serdev->dev, dev_fwnode(&pdev->dev));
> -	/* The fwnode is a managed node, so it will be auto-put on serdev_device_put() */
> -	fwnode_handle_get(dev_fwnode(&serdev->dev));
>  
>  	ret = serdev_device_add(serdev);
>  	if (ret) {

