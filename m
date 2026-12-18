Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632684;
	b=yvrwx7pi32uJUlidEPbuKUdBO3Kj3RW1aH7KI4ryc1/wEVG8mvsmVrabSb3Rxld500VP
	 GMis0rJxcbZ80MJ4gwKWOvmsE6l+kUwErUOHmQD88Mz6T2GosKwgOheHoqM1gbXs5CrMM
	 nTvrKzeZv3pYpoByBrZJfa5yMXDsZV8WT+byTiy2lntTjWNCunA7p35EZvQq2R8DGCRLv
	 rGbeYN6+p96/cJE5mlbiXbPmoFro5pUg8x6F/N8iHOes7PSeTPm9uYCgRHpURRb4Iyk4A
	 fww1FHJ0qRiUzUhunYd5A6vjYcmqp0cUud3Vqu29beg4fy1Xm38gn6SjGGi6QR8mfng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632684;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=LLLLtkSV/j/K76v5aV0ANntym/ZnrvO1YSGEc5RNyQ8=;
	b=Nw9PAalg2SMJy+gNs7Ek7xEdN7I4qoMAEi5M8XQU5I83L/d6P8MPhUFd7eLZZH+WutSj
	 1sHKYaQeE+7JSo7hh3ur3UE8kvQu2WCx2qpoqriJ9gYKzpgxI3Ste9/lIpe0NYQCPa2J3
	 ZjuH5lWG4bFg8FwPv1BcyTKWEIc7xMFcUXkNe/TZlo676UUZ8JfPn/IKgtPolVHwWEYLZ
	 Sg+ncbkOLFDOe0cEApqJY7Hvh9GCBKUt/YGjP9bFwIwfnvzF/JPYKnwCoCxlg5qAIYT5h
	 hjp8767aL1hxxdHWH+bykNsJ97LX3PqFhkeTqU6u/VXfSZisvzj6T6Y1du9PqLUZHpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VwwNLulT;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882F0606A32E
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 22:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882F0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VwwNLulT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797632683; x=1829168683;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=LLLLtkSV/j/K76v5aV0ANntym/ZnrvO1YSGEc5RNyQ8=;
  b=VwwNLulTUdVw61rgRdHz0i938Qt9igVoI3BoU/0RzHpPge7vaymzqT8a
   UyXmjCCgC+PwTbcuptCTm9PTkUxmbIqFLVJBX6e5SjOO22FMwtcwtv6P0
   5RQR09l+VwGS6D+2sVfDyXcuzu5GRafSu82b6gT1gAc6lGTBYS0ZmdfXE
   EHw+uO63BzgTmzO2CbwDxIIht3ImZCg+HQy6TVg7nj+N/mFHL11MxEdHj
   COR5utEOj0lKzzkk7bAY4YERE05Ew5fS8l8Km3pMn+NsdnLysezO1FGOi
   5HUq3zzchwfTr5Io+nvtJ8H1ewI28Fgf4ohh3R8n8WUkuAOhYmPlqCQiD
   w==;
X-CSE-ConnectionGUID: +TygyM84RWmOsjYcadZU3w==
X-CSE-MsgGUID: LUpvDwSxQJqWzyy2KBh5eg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6811658"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6811658"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:24:43 -0800
X-CSE-ConnectionGUID: EwD3VN+4T3yMvSAHzmIqng==
X-CSE-MsgGUID: zIJh4gReQGeRW44T8TsquA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18020722"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:24:39 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Sat, 19 Dec 2026 00:24:35 +0200 (EET)
To: Ruizhi Liu <rliu0@outlook.com>
cc: Hans de Goede <hansg@kernel.org>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
    "Derek J . Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
    Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
    Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
    Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>, 
    Johan Hovold <johan@kernel.org>, 
    Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
    platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: lenovo: drop extra Yoga Tab 2 fwnode
 reference
In-Reply-To: <OS8PR04MB8354C8D8DE3B52E02685C77EEE5C2@OS8PR04MB8354.apcprd04.prod.outlook.com>
Message-ID: <65eedde2-b78b-e869-bc35-1df47c4a7327@linux.intel.com>
References: <OS8PR04MB8354C8D8DE3B52E02685C77EEE5C2@OS8PR04MB8354.apcprd04.prod.outlook.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Thu, 17 Dec 2026, Ruizhi Liu wrote:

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
> 
> ---

Unfortunately something messes up b4 with this patch so git 
interpret-trailers will fail to process its tags and my tooling depends 
on that working.

Please try sending v2.

-- 
 i.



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
> 
