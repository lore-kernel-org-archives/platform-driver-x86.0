Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266011;
	b=ks11nv0s3KaiYCUyVkQYwayUK8feRkOiqvBuQAlzUN4veT3Wppsu9VlVxLXMZ+O4Qyle
	 FbLU7tFkyJTJDS1I4S9EjQy5XSFMGdN4r240q9I8dXw0nk+d5tKOj3ajipEOW3nRjs+/M
	 yITcuzzswWmPOJxOSM4wkZCWqvMvL7NCthb1byCUFFZP5BlM3CdL4ajJklbaCtcFqM7MC
	 YMRiJjddEA1NnhRMGY2MSmAHPy7mkJTYJp/DxGOR1M+XePCUhpn//6OAyir6EOwsuXTNw
	 HQCGGPw0XqYq/L8sGSaIJMhppS0EpuMBlY4HxIrz9YRGmmgzaU3P1pCk7HzyAeUeaVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266011;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=oKMqg0fOgHM8rsg86iqfaNoLZNfVwJkQOJAJSSInWhs=;
	b=p63c5VxhWiRbOa/HaTYkW3cImwXlkV07VFzbIiU+62YRnLqzzlS/T7Wz1GEDJRgyuaFc
	 Ie5Nf4jVls0WKXLN2LlXZOMFkDYVRaKzlXN5LbGCzeS1++f9x5XnwnInbF/GuNhBv3BPH
	 eonhjT5H0rsOspjQZYfk/rf2uKtUz/2xvvm9JVlDPHwm3AF+H2ye04aXnbeXZ0yWLiM2Q
	 jca8AQc2lQJ5xf3dcVFojzGZkYtmlG5ErRIiKCZMJNvciw3WMSwRGBVOBE6a3shUOMEVI
	 Ucmr/LwuEi6WrcYuEbg2+kbPvyMUayE3yfk9fKtAU1rvQ4QDFPo7cjDqiTN//kmc7pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=kZkZlgUV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D392606A31D;
	Mon, 14 Dec 2026 16:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D392606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=kZkZlgUV
ARC-Seal: i=1; a=rsa-sha256; t=1797265989; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=lZOLeZCbFm9uCVAdLr7TencjSn47acst6fBbFayH3eMcBVJYpGfzSwr5uPPgGaFzZgzXOWQImX2iLdexvLhS3WwmENVEUG4ychoB9Q1Je6ltHPBrBkRFtCuEz2ZomSKtU8vLEG/Vqdkx2Uz0ALDpi/cjHIYzY3J906L3yzGGMFM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797265989; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=oKMqg0fOgHM8rsg86iqfaNoLZNfVwJkQOJAJSSInWhs=; 
	b=PV0g86raG3clwnftEUBsEGS+OzINsWPZRLwtZX+ajOe0xlGwZH6tpnWd9R8KM26mbZsuda0dwcez2RyJWdbMIhZhNpjh8t25fF42pjXsuBukab4DRIaSjZcUWHCH7EI9TKIgTq6vR5pZrNO2Dc6XQJ4gwRehevbQy7jjxhPq2eo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=kZkZlgUVGIHj88aiNDYiL2kbYheh6QlM+ec4++SraYXDhbIlVpRKJay1jEgazhalazO/zDC2Pd1smJOy6Pe1F4dMDtcXR9PnJQqYPQUzQQeQ1lHZvknf0+bFIQn5haDTObohakP4MJTldDQ05h8pKWR1d+CLFmgPNeTlHa9i0erVCH6HJGjdKStZod6HJbAMHCXkZpSVX8ix30zkdo/iDMsYi1xM4+e4pLwbhGapZPQTYPZurEmfX9oq9IdDQpMfHRsNGDlNdEJFuHOd7CMchDl71f6GPdCPghoz2xI/tEbUPxN9JhbmFCbSQCRL+Dq7u6EQ6g0LbJ7FRGcnViFKPQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=oKMqg0fOgHM8rsg86iqfaNoLZNfVwJkQOJAJSSInWhs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17972659852311013.192690234913;
	Mon, 14 Dec 2026 08:33:05 -0800 (PST)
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
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: guard hotkey open/close
 under HOTKEY_POLL
From: Rong Zhang <i@rong.moe>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 ibm-acpi-devel@lists.sourceforge.net, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org, kernel test robot <lkp@intel.com>
In-Reply-To: <20261213-thinkpad-acpi-hotkey-poll-fix-v1-1-e64530cc6555@gmail.com>
References: <20261213-thinkpad-acpi-hotkey-poll-fix-v1-1-e64530cc6555@gmail.com>
Date: Tue, 15 Dec 2026 00:32:53 +0800
Message-Id: <179726597336.20970.10510763913743895798.b4-review@b4>
X-Mailer: b4 0.17-dev-a1972
X-ZohoMailClient: External

Hi Dmitry,

Thanks for working on this.

On Sun, 13 Dec 2026 17:09:44 -0800, Dmitry Torokhov <dmitry.torokhov@gmail.com> wrote:
> When CONFIG_THINKPAD_ACPI_HOTKEY_POLL is disabled, hotkey_poll_setup()
> is an empty stub, so hotkey_input_enabled is written in
> hotkey_inputdev_open() and hotkey_inputdev_close() without ever being
> read. With Clang and W=1 this triggers a -Wunused-but-set-global
> warning.
> 
> Because the open and close callbacks only exist to toggle NVRAM hotkey
> polling, move hotkey_input_enabled, hotkey_inputdev_open(), and
> hotkey_inputdev_close() under CONFIG_THINKPAD_ACPI_HOTKEY_POLL and
> define the callbacks as NULL when polling is disabled.
> 
> [...]

Reviewed-by: Rong Zhang <i@rong.moe>

-- 
Thanks,
Rong

