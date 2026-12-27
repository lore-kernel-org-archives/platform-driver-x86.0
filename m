Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384010;
	b=AWvcJZX+0f9fFmxw3Pm9qHLVm4+raSu4N51A1Xy0EnPV4JmngPQb9pzywoeQHYKzm2nN
	 pJEIDnbDXaJR8bqzovfAqv+gonzBQ8nO+9AA9mA80by4jdR6p4Wn9RnJdRyLuloBhoWBs
	 FaHDfGsFJGx8h8XUxImuAvUfm7LhOVD2sGZScfzZxQbMrRe8b4EoYDrT5t3q0Jr3WFtv3
	 NymJAAZwQYFv1OVAc8BSoNB3nKfH0qg8svktt5FH4umioI0W9+WOpUaxzUsJjgWnxGdYd
	 +h+8FEezI0p5SgRNsIoVQVQDeY9GGvXsAQGiz2vBnAffFgPnZJwDY1802K05wXqPEfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384010;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=qk+IQyh4l8eUnoQLp49fon71mFopQyYAmT4FBWSjqsQ=;
	b=CKA06d94tYAhA4eZ0Y+PRyqnkWYacYEhUkpEjVWgR8JcRIN9Za0Xh6c3IZw22ww/4n1S
	 N5MakR+PnOttoM1DEq6h7r9Eq2ZT57S0daPseR/cGs72WuzQ28dyaMmqETeCc9YMFA37V
	 iVvdfZQx6oz4qaywIeI76ZaZg7W2ulGfj+qu7pjH7cafmYhGnuM/uxgoXeLCKTkPa+q2B
	 bGffTpXD2A8aqpdd47DdaFMbcEyoodnyRtxHtmmz+g4UBsNwMw/aHcjJF709CtF8NuAMg
	 H2OVvh8gFMcG6bFSnKTKIzeVggsCpxOT14Ecdhw6Zr5atERUZCi5AruQhJ++sZp8bjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=hLyhauAZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366D5606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 15:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 366D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=hLyhauAZ
ARC-Seal: i=1; a=rsa-sha256; t=1798383994; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=kLqt+7hbf3FAeraH4PqWr+mVjAOa5v1GEEEenQ6Nwmj+C1e4NmtsOfijlo170t7XLcywHHDXelf1S7VlhP2aXNEwsgaQCD/FDQzrn2DbCW7LCXo4c33PVydtJtyqgVHwrVJPUvgY95eftGxfQUTJupQX/9lVUCBTWcGfq8/q3i8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798383994; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=qk+IQyh4l8eUnoQLp49fon71mFopQyYAmT4FBWSjqsQ=; 
	b=Mxnz4F6XrBJ6lMTGs6N196QIK+AeBdbq6jS9+pGgO4PtWLclPp8DNxLjr/eAuCVXQjl0kSWMylBA9YzDKbEiqBmk+sJDAfQdnzpFcY+kqzLcpdNqz2AZJ8MLBj02v9rN9AL47Lfc/5w7eIawecomcXjFDzX4uV2ZSpRhjPYOXnE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=hLyhauAZv71fn5PlUBP28laRSqw+r2fLu6lrnlH33/9GSm0/fSzgH+VrvgQP7XkfnbV2N60qkFn7PvHQk2TfGLrYgdqzEy9gnPrney0zkUMih5Cz8KBBaTjuhmn2gJ1ct9Vpd5YZaFcthtkPIfGxl9qxtC/TFqE2GB4v5ypP0LrLJleJagFZ950PwMlVb7ZMxYKa+ObvAKH8g1UTYnXuVM81zWQAfIwEnNm34mIcPMs9ypVW9e+NRo708V29B1i9KmL8dTufWzPXppq8c3/xFoKhK7+ANgt7ClAOgrNK7g4o/C3Pi1AwCU+iIrJZGcStHV4LO0i36Ql3T4ExWlrDig==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=qk+IQyh4l8eUnoQLp49fon71mFopQyYAmT4FBWSjqsQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798383988800858.6412684899967;
	Sun, 27 Dec 2026 07:06:28 -0800 (PST)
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
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Drop unused SERIO_I8042
 dependency
From: Rong Zhang <i@rong.moe>
To: Peter Favrholdt <linux@how.dk>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Ike Panhc <ikepanhc@gmail.com>, platform-driver-x86@vger.kernel.org
In-Reply-To: <20261227-ideapad-drop-serio-i8042-v1-1-b8424207e52c@how.dk>
References: <20261227-ideapad-drop-serio-i8042-v1-1-b8424207e52c@how.dk>
Date: Sun, 27 Dec 2026 23:06:20 +0800
Message-Id: <179838398063.55900.10000390318737965436.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Peter,

Thanks for working on this.

On Sun, 27 Dec 2026 15:56:06 +0100, Peter Favrholdt wrote:
> Since ideapad-laptop switched PS/2 touchpad toggling from i8042_command()
> to an input handler (ideapad_tpswitch), it no longer calls any i8042 APIs.
> 
> Remove the unused <linux/i8042.h> include and SERIO_I8042 Kconfig
> dependency so the driver can be built without CONFIG_SERIO_I8042.
> 

Please add a Fixes: tag and (optionally, depends on whether this will
enter this cycle or the next one) a Cc: stable tag.

> Signed-off-by: Peter Favrholdt <linux@how.dk>

With tags added:

Reviewed-by: Rong Zhang <i@rong.moe>

-- 
Thanks,
Rong

