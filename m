Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797746152;
	b=Kh/A0unst85GxTZO5hwiloPf47hooiUvS8W6C8uzvpET6QcVDqHwjel2LQB2Tao/5V75
	 xXSTHRXJtawMi0whtbHwl5pqpQ9jtX2m+F5f6NxzPNyntYGE25++xHbqBAp/Ci9DqXlcR
	 S9efUS5g5lK1NfFWpRUI8DtmsXbVNoL+VpqeCNRCPPwLyUT8nSRW7g8fvDq0x2+eKEBxG
	 PXhllzNHBdlYYpjy2duc0fhTQYXu117j8K1LJ+zjungTcx/3B0FJA+SZAhRC+jbJmHZax
	 627aN7t9Qycw+U3cQ6OCaZlUUjO5l7V0AqQx3ZzdHYYxmJtKd3wXRtcAaphuxUYVDMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DHwXzGW57cbb1fN1EZPApsWEXnGwsf+JOWSyDbDFtGo=;
	b=dlnqvq5dtRqTpGvGE6j+uvVhqql43NO3P6Exej60Pw1Klcq7lKLrkZASE4Z9N+hcJvwF
	 uI2VwVvDUfNUdogD21jpIgfHv1HAkLYkHBmWF20uBFUICloLUN/bJvsdjTPmCOSlCtiQU
	 0rxVtsRLCd80lOyF0RD/TKPeT7W5za2EeL9A/kUOcCzSiPPNH7efXenvQxzplL60hrV5q
	 1FotLLmYpc1Af+btl6fmQRqzn6l7WK+JnqOFhwdNT8Ji1IwaeKQxE03FyJSbZ2TZDz5bL
	 5GLfvf2ZCzcY/9DRJevqp4yApBGzDaUR6towHeyjd+S8FyET8FXve9HaIHyYTiHZ7yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7PGj5mZ;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B98606A325
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 05:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B98606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7PGj5mZ
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4263677c88.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 21:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797746151; x=1798350951; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DHwXzGW57cbb1fN1EZPApsWEXnGwsf+JOWSyDbDFtGo=;
        b=D7PGj5mZ8jluN4xQXv42mDxyv0+bZOu33gqP0NTS6deqFTQ5P8Zphoc3LBacSTnn5V
         v84vppNQWTT9mULjcQpsZSsEIKCyhlh5GmWBBvi4h6hRRw2VC12ICdA6skcNShL+/XH4
         IWD//Ch5oSHD83eSG0HJLxdZlhLmie0iQFPrDzuBusD44kUQbaL6zU2GM5nxHhbiOD9k
         Ig2M6L1jQbWC2A4tSVFDTqThOv0drAxFumGvCMm/WNmG0zfOwJuffou18lYD+GJb5Gof
         46WO25uM5m+7L1NenvQBwG7dsKhYNuquTbGSePV3jkZ0+lv54rf9E3VOMxLoACr4EbmW
         33lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797746151; x=1798350951;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHwXzGW57cbb1fN1EZPApsWEXnGwsf+JOWSyDbDFtGo=;
        b=FU2j2mCsEExddJ2QSd2MI2aHc3P5YbBhi3n4rIj8fHWxnNLt72uGsRk3kW+/hbUuPl
         UXKrHs53lp5/Wawg6qZRiRHLFMAa1nfQ4VsGN4s0SBZwXpWSNo1afSRQ3BavpImXYBZx
         HLteU783adEgz5lAF4TTvrAat+Tnns9OuWol/3pWqyvCd7SkwjeIAPbsvbaYRVupkH+q
         rRbiWeUie/87u6h2i8x9HagHxbA7rXLiNvukwXxNI/A/pd1xM7wLvJN1BgKQydYdzieu
         b/DZCpRc80g0g2R8Ig7FVmMUtesjWiJxuicZnoU7PlQXBfaa8mk2y0jNtz++HSHptAZ/
         pn3Q==
X-Forwarded-Encrypted: i=1; AL+hErFVh5xyeCTeoc+sJQCn1qUYXlOfSCgno9ci0i3dT9KnzIrrnDk3Ib3sRUNLtgl74HwoE96r0Nl/uPGvYWyvRv2gFWVY@vger.kernel.org
X-Gm-Message-State: AB4q+uFiIkLuRiy2R142UXoMa5g3Q5OVLRx9YvnLUObSba8E8YkZ5v49
	7RDAP43oB7gCVW7/HOtdpKfXYkh0fSCjFte3oo3SABbaXXg2XgyFePe4
X-Gm-Gg: AZFdTZe9zmgVjhcvfUUdg0gVxzY2e1r090aHT20vDBWG57ibu4tPVXXaC9pLX0nynxr
	Yfzs4+byrZFhXSHXhCkAXfD/cVOEbOtP4bveBzOxA1Ax5xWfuPgo0GWPVk/ZkhzISy7vYabRdYO
	72AxWMsbvJdk2USimLF+X3lUeBpKo3bAK16KpbIRXJ1reJbmTWMotVINI7rNNl6p7ChK2mx38nW
	sPQw8DNZ2veOv1Evi+q72Ddmcb/cN106j3G/P1ptbrjDkvVt4mUHL3nmlGhb3ZyQlVgySt/LGnS
	HEWqR/6C2uvsmfyPSPuLikMvl1Ko3fX3HvyJx7wa3dfNqplH8qxxS9YZiagDwYDnWYshA38VBw/
	bm2G/3/0iFStiYYIODHbCin+mnTTvuDIvc2nq7oThEkS9RCvWW0JFGwjumatALwCN5U04ayO9xy
	8nWpkQ+cm3IOHhTMJo/wB70RsOnSbdK0tKps1EcLq6s8qt4cdfgWlXhCWzwimSbcc0rkD2DjW47
	g0Lg9NR8ayvQSUXyYmXLqe/WFV+pCrDCVxif2zyavHMahovLb80ePtxO7/q5WjPjhqogmIIdvF4
	s9FwW7+mvv1U78oZtct0T+wfMV7k5kJLBqE6ve98XG1xB8sZd+kTSgusrYGKyD13qQFoC4++gQq
	cbo6lsTo4T7C04dBuwA==
X-Received: by 2002:a05:7300:3b1f:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38a9a32f131mr5601825eec.8.1797746150948;
        Sat, 19 Dec 2026 21:55:50 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6d70:29a5:31e2:f246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm11645044eec.2.2026.12.19.21.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:55:50 -0800 (PST)
Date: Sat, 19 Dec 2026 21:55:48 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: maoyixie.tju@gmail.com
Cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
	linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: silead - read the whole touch report
Message-ID: <aydt3XxrWyV-L78g@google.com>
References: <20261215-silead-touch-report-v1-1-dda48792bd47@gmail.com>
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
In-Reply-To: <20261215-silead-touch-report-v1-1-dda48792bd47@gmail.com>

On Tue, Dec 15, 2026 at 01:10:30PM +0800, Maoyi Xie via B4 Relay wrote:
> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> A touch with eight or more fingers makes the driver report touches 8
> to 10 from stack bytes that the I2C read never filled. With
> CONFIG_INIT_STACK_ALL_ZERO they appear at one corner of the screen
> instead of the real fingers.
> 
> i2c_smbus_read_i2c_block_data() reads at most I2C_SMBUS_BLOCK_MAX (32)
> bytes of the 44-byte report, and the driver ignores the returned
> count. Touch 8 starts at byte 32.
> 
> Read the whole report with i2c_transfer(). The bus transfer is the
> same but 12 bytes longer. The vendor gslx680 driver also reads all 44
> bytes at once. The probe already requires I2C_FUNC_I2C.
> 
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under MemorySanitizer. Not tested on
> hardware.
> 
> Fixes: 3197704cae5e ("Input: add driver for Silead touchscreens")
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>

Applied, thank you.

-- 
Dmitry
