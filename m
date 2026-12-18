Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611671;
	b=DW++kTEI/yja6IggZNVZ8weA7LqRfqerl4/1+2iaKHxarh+lQiFWpB58UXaStDX4QsHl
	 G610YzvpilzAHvlJh6CkFRmS2CfH7HKPAojL5Hidhs4mvoigZWHwYFYxTgr1Gnl0Z8Jq+
	 lcqbJxIokVm16lsJKD+SnldQ4tMjnJr4f9fwDZDFhZAWymIRxu7yBj+xPLfZbp3E68fKq
	 2Y3dkctj3wQuIbJxw0eMpdRb1NekUATh0ayxWaqALa9GUe4ZPpkRGRxQNN/gkRnqmyvkQ
	 30uN3dr3AOIBwmJu7lhgRYFcV4pK63gCpnyifOgbbNbq3qBwXNoBd0fKWeqWagTYrxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611671;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=P9W+Sfs1r8Qge1Bb7m6/47IQiNBXznUcM7yVTs6jE94=;
	b=QD9VDhDJcXnI+qZV42ZL1TwY7DrwcBXGYuFbdJ/eB2pxzmmstUjKXJ0q3HVxB20NWey6
	 Go2RQceXAKgslyK8yL9p5JD5YI8Qf+265Zmp83rwbp5h+84RHaMfiDavycCIBvyJw0iDt
	 yx7UlJTmHy5x7+8RjDH3P0PljhJe5W+x514ZcHSrkhaA6nPiTdGbYXffLS1zuQu3UNYhd
	 UG5TaFjAGJ4mDJ9TwT3Li8Hpa15qiRyI/ytEIZYfYd/YBzzi1LHtkytxqj/KRVImQt7/E
	 0lszZBDmNcUjf9DOgRYiRZKghEqhpYMyEbuehQU3OmMOeS8q5uMWwolR3vLLKsDsnCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=X5zlP5zn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1255B606A32D
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 16:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1255B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=X5zlP5zn
ARC-Seal: i=1; a=rsa-sha256; t=1797611657; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=BbAV+GOnseJfcX7z2O07diNmlalKmr0lWOELDawO6PQpO3Y7BUpuhdb72uTVnqN6/u3DGfYbmqF/4WDZgWyE7Ruw+8UsCD3VIu2cDnc0YkhBiQ0c/PUakNJEfC4ZePB3D6o1VQa6IHq42PLfCK6CFY8cG0BfbkWtGw/f8agBvW8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797611657; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=P9W+Sfs1r8Qge1Bb7m6/47IQiNBXznUcM7yVTs6jE94=; 
	b=XMmCkKI+hG+XuI0ZrNHuD/cciC1EGSAAn4l7sqskAHfKkasDvm+2qco5bpiS8NQs1SedA6MTDfBsOw4o/bobTeUgwdoOd6CJf4uDPUIzkjOAh+onGyvvYO3k8+gLxhmSbniltfSqJetHC3mZ+PxDwjsUXqBtjJXBcpAYPRRmlko=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=X5zlP5znUmClX4sFJbpvfxkMJRlUXmXQe+p1R8I6m25rTnrbMo3T93xEUTRWGKQROTuqju81Rlc1OBmSsVauorv0JJUwSbsahighwifJZ+/d5RkJBwRYdFFZKdd01gIemAwi7jmSqMRS/zF9uS/qQfXvzqWME5WUyXwhe5ej5OvBSjB0mC1Km+BC0Kb1kcvfiNYtafi1H5hdx0BTBxfZh2++e1yOPPsR4zr78J3c9Sqilr2NUQVG6D6keqCNcR7AnQAeXQBPewjH5GevGmtk6IMeeT1PNza1x70zSmkO5F5Ou0xr0S+3NMlvaEzjMiu/PBCs3vUHwOPRfdx1Enoyzg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=P9W+Sfs1r8Qge1Bb7m6/47IQiNBXznUcM7yVTs6jE94=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797611655896166.8875310583437;
	Fri, 18 Dec 2026 08:34:15 -0800 (PST)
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
Subject: Re: [PATCH] platform/x86: lenovo: drop extra Yoga Tab 2 fwnode
 reference
From: Rong Zhang <i@rong.moe>
To: Ruizhi Liu <rliu0@outlook.com>
Cc: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J . Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>, 
 Johan Hovold <johan@kernel.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org
In-Reply-To: <OS8PR04MB8354C8D8DE3B52E02685C77EEE5C2@OS8PR04MB8354.apcprd04.prod.outlook.com>
References: <OS8PR04MB8354C8D8DE3B52E02685C77EEE5C2@OS8PR04MB8354.apcprd04.prod.outlook.com>
Date: Sat, 19 Dec 2026 00:34:07 +0800
Message-Id: <179761164788.39230.16691318400505466696.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Ruizhi,

Thanks for working on this.

On Thu, 17 Dec 2026 22:34:34 -0500, Ruizhi Liu <rliu0@outlook.com> wrote:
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
> [...]

Reviewed-by: Rong Zhang <i@rong.moe>

-- 
Thanks,
Rong

