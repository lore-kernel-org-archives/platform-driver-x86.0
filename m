Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053617;
	b=jvAXPvQkdPdhAmyzmUp0CVFtI6ZyZcVEsdy03mT2fafk3Q5lshwTR9hIR49l19MLr3Cu
	 8fSETchLgE5hU2rfQZAsLL9N1VfZSrA9mVWjzHdKYxMsOhlYhmXpW96bWmnK33pwemmHu
	 IOscHKFmmCr8MmKCYN0+MXPezzENslAeBcdl8TF/uHp4CXgeHsO/DhL2g6JBj8WFzf1Cr
	 Y7X9eb4HeSPeimWTe64/6OcOZWYdnF656WeIBqAb7xGHCB2yRtelZ+fwXlfWc5w5CdH4O
	 AESzWd80BR/5r8gjv8pq9LdenpY2zv4NmFwz/+EtJ/Gfy2EUQfUBR31c8DiDNaFRq2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xxwxPDK74uvBFbYPu+MwOp1dzj7heG/8bVYJhzliQQo=;
	b=GZ+A/2OU7odmO9wUsFctXpPj8YGmOWqV6i21E4qyJXbr5E7QP6w/Y+9+pPOrWjUFmBls
	 fAd0raj1Ekzfvg+F3Qs9aRlLiPn02x+rVVhP4pfK8HI+/zxyyc6DtUPyRW6SG2nyYLLzL
	 Mt5tlnw03jNekmMauHQRCHuJJPBzEeqGlHI+d7jIjimVv16in8mpawBGg6XrfbxVfbpLR
	 hx8r8YhFFv07G7JNTVg+M9ThnCDIs3hWvMZ4L3zW3bbfOwen01eAquTyJV9MS/pHU9Q1H
	 wwAr1YVntlpiTv4JLIwhQkt2iSFh6Oj4KmM6wWuG20TTFjB1cXdHHrgDbVOZfRO8iUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5y2y1MZ;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1945D606A320
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 15:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1945D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5y2y1MZ
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3ae93a86008so5361987a91.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 07:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796053616; x=1796658416; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xxwxPDK74uvBFbYPu+MwOp1dzj7heG/8bVYJhzliQQo=;
        b=S5y2y1MZC+98ccNPgYo51o4GK2NSEOrN/tOFTe3ZTo97fgfaA10m4hqTec6OzlgMeW
         hCEI9R7wqXQ6qmDuyXlTms8PHC6ExCmvwbngljaUwsD7TtUQfXYxTcKkG952eNR7671K
         zwSi8oYIiRPinNRXoXUj3+7GduWgoI5fBHI54NnmpH4XFJgJgSH75Ah0002VDAsrHROk
         NXPVKNLnDOg678VP6QVHFNBn32YrQ6aYsGb820Tn5NP9thZZNDQTPyz+kj8J9tT/D69x
         s3uC9727pLAWvezLsFgiNvgnNHTKkQQOJKych2ibCA0joaMsfdPTGwYWJTWigSbPTKXQ
         D5vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053616; x=1796658416;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xxwxPDK74uvBFbYPu+MwOp1dzj7heG/8bVYJhzliQQo=;
        b=b0+wXWJLJhH6hf9zjg7GtlfxSwK7Ll6gQGJaVInrTvARORBt2AHkgKKga9PwdTqsq/
         nJkP4bmzA6wJ0nNPsXw2QjLfUczu67PGeNAF+Ir642vfQTIamb00bPiA2hURUtlxNGfL
         ssaIeFPlgAYDnMwvqmHmxDC3HKT3xWuN7TDrjm2knD5FPidSV9IiTT3MzgUwYpHc2Xju
         XDOCymMUeVOLuvTQBo46lGu0e1oM0w4Cg51X+5NoR8vq3nfrE7gMJJa7pyDrYmZADzUj
         kO7GI+EeJ9sKvgRLVY5W1oRTo6xm0VH8wh1w6RxHtJM0M4drItNjqyvBjFAItRPZCupt
         BFiA==
X-Forwarded-Encrypted: i=1; AL+hErGgP3HsAKUjdA1spBgLyR3upPcpuFXBKiK7olKhBQHdeB5cbNC7n1c55o75lf3MYOv+us0xJx2LBXzpfg3uUiFntgpx@vger.kernel.org
X-Gm-Message-State: APuU4Z//0Wg1aEI5MFfIlX4o/Xwmanvzoc4ht3eAtoe8AbNneqMMyAwM
	Gmp45HNKJDbegF34C1eg1rCn1uZPd8eh3yHh1VFChkyfgG10ZKZ6+BMW
X-Gm-Gg: AZFdTZfsJF6W2M/k6o0yPdrIlqndUH/AW6vwPM7QR0BSgLFkwT0nVdHhzQp68eVAOG4
	xe2j6zwbqameCYIJux2Ph4/Il1p91vekBljQ7C0zCQDMSpQtViQ8ngwcH3yWh9qf/35v/R1G+D/
	Oy5a7csrLWXtbhIQ9jgbtMUYf7Axc5QdSQIMHgpZS7giwVgHCv1/Tt8RcVi8alX1sQNkVFJgFZy
	6WYcV6KtVAL1mnPORA1LAKA3EDG3QyYuR7FVgOo4m9xsdwXl8Xc4WToREEMVJRn1n60pc7nqQha
	rr2bB15DRHn25gUBiqpLd3ULTDY5wn0LS0+qwAmriI7SgSuYAA5Ld5i2LM4UzyFc+Ou4jFicOkJ
	HLc78J6+1PR7sKFbENgfE9/Vyh1vhIEaIGSrMsQsvBgm5Kg3gPW8+M276VnEciDX8aOUQioN4A3
	EMwZLnhtE49qXQcCiAud2rXwkWOlW21ta2eCDaAGnUCWtecpmvL4O8bNSdCStrt30I+ovgDqxCA
	HK88RySIHjQUxbKjvKu31ScSOPym2Cnz4y5Qk857tzPtYaiMu8CzfAIYnlTCaKPwDSHd1V68nud
	jUi3iK5AI5q2vKgKc7jHtUumjaSaYT/yfUrEyzhKFFdsguom16HNFfM=
X-Received: by 2002:a17:90b:2c86:b0:3ac:9c37:9430 with SMTP id 98e67ed59e1d1-3b41c9b2bbfmr34661368a91.21.1796053616186;
        Mon, 30 Nov 2026 07:46:56 -0800 (PST)
Received: from ThinkPad ([240e:46e:8500:fc13:f9c0:2bbd:1dc2:e1f])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm53892309a91.2.2026.11.30.07.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:46:55 -0800 (PST)
Date: Mon, 30 Nov 2026 23:46:27 +0800
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ibm-acpi-devel@lists.sourceforge.net, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, linux-leds@vger.kernel.org, vishnuocv@gmail.com, 
	vsankar@lenovo.com, Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: Re: [PATCH v5 0/6] platform/x86: thinkpad_acpi: Add a keyboard
 backlight auto-mode trigger
Message-ID: <aw2XQemQqNQBPjFw@ThinkPad>
References: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
 <20261130150444.GD90630@joneslee-mac.roam.internal>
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
In-Reply-To: <20261130150444.GD90630@joneslee-mac.roam.internal>

Hi Lee,

On Mon, Nov 30, 2026 at 03:04:44PM +0000, Lee Jones wrote: 
> How did you create this cover-letter?
> 
> Where is the diff-stat?

Sorry about that, and thank you for pointing it out.  I wrote the cover
letter by hand and sent it together with the patches from git
format-patch, instead of starting from the cover letter that
git format-patch --cover-letter generates, so the shortlog and the
diffstat were left out.

For the record:

Qiling Zhu (6):
  platform/x86: thinkpad_acpi: Report auto keyboard backlight mode as
    off
  platform/x86: thinkpad_acpi: Extract kbdlight notify helpers
  platform/x86: thinkpad_acpi: Don't poke keyboard backlight's LED core
    brightness
  platform/x86: thinkpad_acpi: Restore keyboard backlight level
    ourselves
  platform/x86: thinkpad_acpi: Detect auto-mode capability via MLCG
  platform/x86: thinkpad_acpi: Add a keyboard backlight auto-mode
    trigger

 drivers/platform/x86/lenovo/Kconfig         |   1 +
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 183 +++++++++++++++-----
 2 files changed, 142 insertions(+), 42 deletions(-)

I will start from the generated cover letter from now on.  If you would
prefer a resend or anything else, I am glad to do that.  I am still
learning the upstream conventions, so thank you again for the
correction.

Regards,
Qiling Zhu
