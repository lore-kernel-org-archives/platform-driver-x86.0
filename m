Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798313112;
	b=C5jPcEh69DhVmRcsRwq2+0SBWyVDDwhDZTmch3lTw9wjKmGXwBPzBK9yBQey7pBaFsoc
	 pcDicm5mUnSS264zQ/foDRlF/KWKo5CQ9OPMtvduQlbJbPrYsaEMQDic75Fwnb+FU4HvZ
	 WHAvgnDIh31oqKpf7z+deH0pbZmkprYUhUS2wYQKx1DPvSuQfcrIi5E/TQK0lrj0kmODF
	 qRc8l9tjnqYVAun+5nPUPd5sYWaGQlZziyjZnHdM/OpYm3gv2vpnKrHFPuf4c0M/xipV0
	 QKlFymXIsVTk/Vf4v2U+YTs3MSmyTweVzK0jWYXLPzJxFiX0gFr/C17moxaZOseYA+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313112;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=fFlHhoCcUbbsVvFxnAGUCVaC57OHPB3Hx6GObv//awU=;
	b=Byisz0VuK27k2ltMGsioHq8Jmo63V/B0FePL4tCegYA4TfpGDG7SDiXBAyafM3QQmTsC
	 JHdG3AC4KrNL6lu2jvbeDcyPBFyKkDMwq7bMdAeQNAt6tmWbr+3nlKgSHQss2RQiia6Ja
	 igADHrtLvd7y5azP9FEHhTKgUe1ClLi8Oxu4gsT7YNholBqKi8CgdqodgvttcNI9UzGCa
	 QUvP1pX+QUYF/w72iGVDc5eZZrLMzveXTHtVfyVaXgKI2LMT7KhM1+gZ4oWkXn3YOkh8K
	 wlgKr7ZUVnpPVp4uQ4O7/jPBL3PP1vHkA7SGl7e1Q5mSjXgU0nUXW/xMtOKOhIkS5ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=gy+NsF8C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EBF606A31A;
	Sat, 26 Dec 2026 19:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71EBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=gy+NsF8C
ARC-Seal: i=1; a=rsa-sha256; t=1798313101; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=IkAF1rXEoU+7+S/gm9AwlMMyBVo/oxWicvn7Lz0e7gzXW7Yg8QcTqxXKq/YX/Hw8yWaMIhPo3ycLGMTCZPQbyQRk0Gr3yfKu4yZmUv+IQT95rZDStlZdONZqRXjFEzOXNyMi07KxollfWCvFmOIiAkfMcqJG0lJEN0mFnUzJslQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798313101; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=fFlHhoCcUbbsVvFxnAGUCVaC57OHPB3Hx6GObv//awU=; 
	b=Yu4aFZplRdyVpcNrhf0uKb4N82yi68NfhERS2TBtmGpWn1Lcwmf0+l7JUbyzM4tv6KEOgElJUpcmCBU1HLXOszBwFHviHTpc8VcBxtMnMrlgW8vmgmKnChXOvJTugZ+3QaYG9tGmpIsBd1vvX1zVcAgTyCUkz1K5aRaPrcp0nck=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=gy+NsF8CFp8VY/Ec/ayL8o3OqDUYgcu593hqd/gGnK6Fv2Ja3LGbQYlmYiHysDlvV0x1ej7F+smVQAEWnk1TwdXkgE0F/jSk20ZdOMvbuCr/cHbNotzcz3DwXWsKGtQndjVHe0/i1sUysWsz2wLxq3YFotwUVy+pWYADY4OF+KhH131U0JjHI7BEGiy25MWl5rFNtguxxEBtjkxCZQXjI5gTstio4+UZNvKrjvem9JoT0MjwdvTQBiZ0MtxO4fhRKU7WUC26KMXTq62zIY1pz6qfHUbq4wBJqgtS9icC5Gf8ThE++Kz6W8Sp0YK3veDrfrhBY9brnjJXIIsCySiekw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=fFlHhoCcUbbsVvFxnAGUCVaC57OHPB3Hx6GObv//awU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798313097542504.40639308209336;
	Sat, 26 Dec 2026 11:24:57 -0800 (PST)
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
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Fix rfkill
 use-after-free
From: Rong Zhang <i@rong.moe>
To: Luo Qiu <luoqiu@kylinsec.com.cn>
Cc: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Ike Panhc <ikepanhc@gmail.com>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <C715C8240FC0D76B+20261226140252.21931-1-luoqiu@kylinsec.com.cn>
References: <C715C8240FC0D76B+20261226140252.21931-1-luoqiu@kylinsec.com.cn>
Date: Sun, 27 Dec 2026 03:24:52 +0800
Message-Id: <179831309289.25444.16107490104447298046.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Luo,

Thanks for working on this.

On Sat, 26 Dec 2026 22:02:52 +0800, Luo Qiu wrote:
> ideapad_register_rfkill() destroys the rfkill object when
> rfkill_register() fails, but leaves priv->rfk[dev] pointing to the freed
> memory. The caller ignores the error and ideapad_sync_rfk_state() can
> then pass the dangling pointer to rfkill_set_hw_state(). Probe cleanup
> or driver removal can later pass the same pointer to rfkill_unregister()
> and call rfkill_destroy() a second time.
> 
> Clear priv->rfk[dev] after rfkill_destroy() in the registration failure
> path, and also clear it in ideapad_unregister_rfkill() so the unregister
> helper is idempotent.
> 
> Fixes: 58ac7aa0c308 ("Add Lenovo ideapad driver")

CC stable.

With it fixed:

Reviewed-by: Rong Zhang <i@rong.moe>

-- 
Thanks,
Rong

