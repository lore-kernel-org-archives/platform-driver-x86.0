Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590413;
	b=KUlBSem7Dz0DkPt5+YrNyM54RpFfkB0mb5wgj8It/MImQG4+e2kPLJ5rEbDShLkbF99q
	 XJrUXBLNi+VwiTb5YPupHebQVxnz9puUp4jjDG+PTWqT08h9hGPMDcm6AJI9mzTdzr7ED
	 BVY5vob94wm6DuZi1rwYeO30soLG+MxfUlC+Cg2rRBy/W2oWIkgvbwk8H+V2JUWSyF2KS
	 n10KBa4ZiNWYLYN08N7tUFJytTa75iafZCIei5FsTkdK4cWGYph2Eg//XxprDRsq8rMFc
	 65WfHchuPEpTc5h8Lv99CABsIX6bTDBEHoiY++qv8gw/QYW3bySYllmPUN2D4dDf/7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590413;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+VH4eTAci/MgJRpTSI/+y3onef1STpTb/NDGy8VDvWY=;
	b=PguJLcHPgLsgByuOmfFlPMxZqjA+rfailPVyrkTLe8+9A/pWCcKgsTjSKge+jo+aawTe
	 C+eCUCklaMOTrfc8q6BKWmke+JvvttLASKKwexIK1Aq72vIOVBaOLvDnT80XTDLgelwE2
	 TY72E/u/3wCcTQjhtgbG2ZjC9A3zvmOmVpagjv2JlFUh63JjhDKnpVG1fTYe1ZjP1dgT3
	 Tl1HB7DBEY+bnU+lPEznRdyDUNRvkFbE5lJF5owE+RiDIUcA5s3MxWasi0w4GCkNIJbA+
	 paALBYetCHRVbFkhqYf8n7jIkaSe/K0s2Yc/59wUmYfLld0fh/59oM6F7qUE1Xyq6+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0MrJkVa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 458BB606A32D
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 10:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0MrJkVa
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E50581F000DA;
	Fri, 18 Dec 2026 10:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590412;
	bh=+VH4eTAci/MgJRpTSI/+y3onef1STpTb/NDGy8VDvWY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N0MrJkVa3/4mlvJEaE8wCfA2BI7ZxesMzXHW0dOpjlper3vgRQHMtYUJ1X8nIeFeV
	 F0gJ9bYZCFK2/+00/PCn4zlYtnH4qv9NKNLgTAKvt4RjZK56EIxh/xBqPzyW/9Vu/T
	 eMrVOAK6VeZ9Lf9iZy6ikt7pka8BcotZqVoVmwLk9K8crlYPfhY22mTitWLJsdp+kf
	 pi76Mq2faClK6l/jYB1rx2F6rTTyeVAhKXTEc7HsGGBv9SLzZ3MXudj0DLZiFzymhV
	 Rz3n1Xf424wjX2ggRg1HD8+w3D7SKk2j9sPAYai9FjSLvaZjoOtRH1CD+EN5rWX9Mh
	 1Mftxg2bfNMUw==
Date: Fri, 18 Dec 2026 11:40:08 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Ruizhi Liu <rliu0@outlook.com>
Cc: Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J . Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>, Johan Hovold <johan@kernel.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: lenovo: drop extra Yoga Tab 2 fwnode
 reference
Message-ID: <eukeeccpnkht6e7ay6jzb5uv3fa5fir4fubvij7mukxq24bhhj@dwlmjigbkkte>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <OS8PR04MB8354C8D8DE3B52E02685C77EEE5C2@OS8PR04MB8354.apcprd04.prod.outlook.com>

On Thu, Dec 17, 2026 at 10:34:34PM -0500, Ruizhi Liu wrote:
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

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
