Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390736;
	b=NWb9BT5tUOxelmNUhrkxCNSq476HQu06gCsvn4rbSxtrnSzGCT4JWVQaGUd8uWlVTjUN
	 +niBXmHZOK/JyNXpCzEK8NqI3XPCGG4DAnxfgHSH68zz1wl1h9LdMc8i1KPe0OSKyLNIZ
	 dGDex7oH6CIymkMlDmDLJDSXoPR+dTRGlswESYqIUITPyj3S64g8SiU0l+L8Oaz7dGC/B
	 UKN8ACo5yb3JVW81c9WaYav93p/5hl8SZ+GzAFKKnOs73R7pHnXKH+mCe/zx3KZDRDAkf
	 g2uJMLfuEzpd81umnstj6l9bl4poSxngJKJoiMK2iKu88v4TuR/XGsZ/tKqMlbk5o1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390736;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=vLghmfM0kgQf4Iz8QM9TLfDZSnI5HRrluMSC6Xjv+8E=;
	b=n+sEl+5bqo9wtdfFrig9lzGnZ3jurFkwlzCfPhWgagCT60y8Df48XQeMGVAuT/s3wM37
	 FVczbfjBA/GI61CJhI/zLNHsuJ9Acd/niP7Bo08bnOmflzaNg0LaEBlwt0rtcGM7eYiwI
	 O74kzReCZG8hAuWrzj5Tkeji83duKw+Z/pcJbp84koETFCLqqcgkarytUfx0EcBFjz4PF
	 nvlDzv383fZ139at+GBC5BXfAYRrhTzI1IwU5KPnoOug+hZxpsdNz5UIw7rJASFJsuNha
	 uekqxl8/Sk5ZrMP/I00Ciyghcm+XgSPaGiuq6Lw97/jujnUwsr6MJySykCGRHGLYNIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=c4EFgIOl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF323606A332;
	Fri,  4 Dec 2026 13:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF323606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=c4EFgIOl
ARC-Seal: i=1; a=rsa-sha256; t=1796390717; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Oam/9EM3tDqs0s9c2Zx/Qp0R/7bNaVv4Lgyl3KhipSjLNPJKLdCi4OZ19LxlvIW6mHJ2cRQTRfEKUp4TGoz4KLhNNAzNJ2My8c3FHmxZaENjKR7PA0uRLbBXczx17iO3Yj+Om7rmxwohU+Y8oQxBHRjHZ9u9EdiLN8RUqo1KOGA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796390717; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=vLghmfM0kgQf4Iz8QM9TLfDZSnI5HRrluMSC6Xjv+8E=; 
	b=Rx6jQhK7EEYmMc+hmd4RMVH2x1T14IGqWfZPWh7/rH5fVkZJi8t37/Aj8zE6T/ePXqpg6dyGH1bRji78VauI/ufkppvG28p3jiJnLLn8zu+1Y5i6a7bBlSYOaW2ZjQLiIa1uD0PeOX/xheDFFkgDDwUD2cAax3aubk9jk8NojUo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=c4EFgIOlV8oHFiwsN4kjZ1aasgrByktu2DhrpsGqdrJnj6v2H/iYybd7L+QyDvqhZeAIXJCB3c5401b8Azrmmqe/iwXv8LcuK1sfqLZ/rdg4Um79oLhkZkK5lSBHQiKo8vBktOWkLipK1HUdFXUqUbNYVZOs8PJLa5UB1Xt50AOQKOf8UuAKPPbb+RqtOCrmyLc4MGv+SscpvziSE8CsBC5yGjfse/iz5Oh8GStP0YyWnYzHCq89rbfEmwqFYhid1HGcl43PWdCGLlQcpBFGukTyVfffRojDa8oli51nHdZGV9zYzPWUv2eZZJOnocUGnSIwFJqqwzcxncOVL2SnzQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=vLghmfM0kgQf4Iz8QM9TLfDZSnI5HRrluMSC6Xjv+8E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796390715300385.0604925578115;
	Fri, 4 Dec 2026 05:25:15 -0800 (PST)
Message-ID: <43de629a47286b8681658ed4bf0e3cf09a74e3b1.camel@rong.moe>
Subject: Re: [PATCH 00/13] New Lenovo common WMI driver - tlmi
From: Rong Zhang <i@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: derekjohn.clark@gmail.com, hansg@kernel.org,
 ilpo.jarvinen@linux.intel.com, 	platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
References: <mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:19:47 +0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Mark,

Thanks for working on this.

On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
> This series introduces support for a new Lenovo 'common WMI'
> implementation.
>=20
> The Thinkpad, Thinkstation and ThinkCenter FW teams have implemented new
> WMI methods for interfacing with the BIOS settings. This implementation
> will be available for 2027 platforms and is intended to be common across
> the business units.
>=20
> The new driver is called tlmi and can run alongside the existing
> think-lmi driver. Initially the BIOS's will support both interfaces.
>=20
> The first 5 patches in the series update the existing think-lmi driver
> with changes that means it can share structures with the new tlmi
> driver. They also introduce fixes for issues I found when implementing
> tlmi.
> The remaining patches introduce the new tlmi functionality. I've tried
> to break them up into reviewable chunks.
>=20
> The tlmi driver for now offers the same functionality as think-lmi -
> with support for modifying BIOS settings and authentication options.
> It also introduces 'platform' settings and 'function' settings.
>=20
> During implementation I needed some functionality to be common between
> modules. Using the wmi-helpers module seemed a good place for this, but
> please let me know if it's not suitable.
>=20
> Testing has been done on the X1 Carbon G14, ThinkCenter X Tower and
> Thinkstation P5 G2.
>=20
> Much of this implementation builds on the recommendations from Armin,
> Derek and Ilpo from the original RFC. Many thanks for the guidance.
>=20
> Mark Pearson (13):
>   platform/x86: lenovo: think-lmi: Convert name arrays to pointers
>   platform/x86: lenovo: think-lmi: Clean up attributes if not added to
>     list
>   platform/x86: lenovo: think-lmi: cache current value at init
>   platform/x86: lenovo: think-lmi: store attributes as linked list
>   platform/x86: lenovo: tlmi: New tlmi driver for common WMI
>     implementation
>   platform/x86: lenovo: tlmi: Add BIOS attributes sysfs entries
>   platform/x86: lenovo: tlmi: Retrieve auth information
>   platform/x86: lenovo: Move TLMI helper functions into wmi-helpers
>   platform/x86: lenovo: tlmi: Add authentication sysfs entries
>   platform/x86: lenovo: tlmi: Add platform attribute support
>   platform/x86: lenovo: tlmi: Add function attributes support
>   platform/x86: lenovo: tlmi: Add method identifier
>   docs: ABI: sysfs-class-firmware-attributes: Update Lenovo sections

Sashiko found quite a lot of issues in the series, so I am not going to
seriously review this series yet, in case you'd need to change the design
a lot in the next revision.

That being said, I will glance at each patch and see if I have some
additional suggestions on the design.

Thanks,
Rong

>=20
>  .../testing/sysfs-class-firmware-attributes   |  39 +-
>  drivers/platform/x86/lenovo/Kconfig           |   1 +
>  drivers/platform/x86/lenovo/Makefile          |   3 +
>  drivers/platform/x86/lenovo/think-lmi.c       | 193 ++--
>  drivers/platform/x86/lenovo/think-lmi.h       |  72 +-
>  drivers/platform/x86/lenovo/tlmi-attr.c       | 214 ++++
>  drivers/platform/x86/lenovo/tlmi-auth.c       | 958 ++++++++++++++++++
>  drivers/platform/x86/lenovo/tlmi-authdata.c   | 135 +++
>  drivers/platform/x86/lenovo/tlmi-config.c     | 764 ++++++++++++++
>  drivers/platform/x86/lenovo/tlmi-function.c   | 196 ++++
>  drivers/platform/x86/lenovo/tlmi-platform.c   | 212 ++++
>  drivers/platform/x86/lenovo/wmi-helpers.c     |  65 +-
>  drivers/platform/x86/lenovo/wmi-helpers.h     |   5 +
>  13 files changed, 2788 insertions(+), 69 deletions(-)
>  create mode 100644 drivers/platform/x86/lenovo/tlmi-attr.c
>  create mode 100644 drivers/platform/x86/lenovo/tlmi-auth.c
>  create mode 100644 drivers/platform/x86/lenovo/tlmi-authdata.c
>  create mode 100644 drivers/platform/x86/lenovo/tlmi-config.c
>  create mode 100644 drivers/platform/x86/lenovo/tlmi-function.c
>  create mode 100644 drivers/platform/x86/lenovo/tlmi-platform.c
