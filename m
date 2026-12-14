Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290973;
	b=lecNnN9fz+4ddP+7duUZe2j9yht2DueLe058y9ur8FwosAYlL58OHcz0HhpWPu6TmeSM
	 xVfe0XO0RRXkA6qlBK9j4F4jbieNrFmcf4O82TcFpkWvYI4sTeNA88COT0vrqGgT9Av9h
	 YUo3bnXrLFuf1s2TvZaBlNRai5He2soMC71j5T+M9LfeyP5I2X61AmlKMyKkSYqu6GANx
	 HJjLwXX6P4gRqwyfzpecY76oF0qtS1GDxXxDeL5ovt453paGtD4QBL2EOdVK5+7v7nqWP
	 +270ZBPWQ4VABbQjiDS16CbpvA2hFSSkCJL+3F9VPeXokx08uAbtbJVIEz6W2zc/XkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eGLiMhCxGKSOld8vtwmQ0lt3SxP/TuezwF3tTtz0JOo=;
	b=P7PP9e9VALdLXmQRkXI5sy3NXi/G+T9eZWY5OmC/2HrE85FHSabmszfgbQF0nafjiCJL
	 3RupRTdegnVv2/Ya+a5id8kpGMNeOMVIaHf7B2KOBRWPPym2sJ8JAyOhShh9LeIeqSnfY
	 Gib7E2Ng400hU7fR61cl5lbrujbmvX7/Sovg3FdIw/J03bed5pvs9fsW79u7QEXUF8lkm
	 pE5lhaIJdoj4YAWk8a3QPRI3cq+WaZ1MOnsiEE7nTDadGQDfsgN5N+JTNvbQu5FKXZQd6
	 NLEUPEQp44HY5OME2rRjt3shnR2Sqc4dwA4g7OZ1bVfvtS5Ne0NykyXg+0RTPXLd6OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9mcpsJ;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71232606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 23:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71232606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9mcpsJ
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so331411c88.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 15:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797290973; x=1797895773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eGLiMhCxGKSOld8vtwmQ0lt3SxP/TuezwF3tTtz0JOo=;
        b=yK9mcpsJmslY0QD299tgUMzeQSKSP1PqNbxmIX/bx6jq1GgtI4qdiu95qx96O9xH8z
         WPsYe+rfZYcny2MM5lSQb9CfLQM8PJWC7Gvoudl/jCcocXYs5uXjTnzxs7Z210iGmfcG
         r9ONhWP5OYkWs2otVhqmxppJlEdrtYlKPpcHaY34zH5b2PZSDK8rGWtiNKAaZOflaRq9
         M3PkL5+HlXy2t8AZmrk9lu9UHyWFveu6QeDdrh4WzfGEwjD8XAu+gYLOoaPFgM//Vwlg
         G7gMBEhrCStHqh7co4kDsqv/KSdOSgdQJTADRa3/ci25te57p8qf8U9bYgmIALXYsovV
         aRvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290973; x=1797895773;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eGLiMhCxGKSOld8vtwmQ0lt3SxP/TuezwF3tTtz0JOo=;
        b=R53mxc/Or2/6OYptq4loh7eYFSYFDXkmW7Jp00Hlo+psZr+MZl5FxLf62uTSMgvwxk
         l2n5zCWmNgWh5Bk1Y9CSRvN57YKyBWgjH1lgYpLUlvE1VjA8BFLzDV+YERaY8xw/tNQr
         7HZDHRqlxCBVVxedsvAgF8j4s2N32tvsIOUTZJnYr94juWvgMnO/R7qdpFwJdJW/qQW3
         aLucKVqfQgZbagTi8AXU/d0eyB6gx+DwwLLhnFbB35m97ygEbAaRlKVUSLWqCOqFvgmy
         eJlI7p/IuiwtLZXBUJWcD9b7z+fmoNgH0O7sFVGVX4uhhktDxtPdtGsDsrvuUTC/OMsl
         orBQ==
X-Forwarded-Encrypted: i=1; AL+hErEFpdiNsZCslT4ShumQ18TRjt/hB2OiXIR8k39UswUXyuwh+4NEES/wEqOzak0pg94ZyIozlu4RlyxOnXrE/rTC8Y1y@vger.kernel.org
X-Gm-Message-State: AB4q+uGuktYHSWyHC4eQrOgn5aMG8tRhBQV6gxi/g2qWV2l1dGaK8dV9
	VlA4OG9yQY+mILTt+4LoqS5z9dDetYzuNxUPky0lnxTiYcfl80DBOTdo
X-Gm-Gg: AZFdTZctsRm5bi06aXzkTTYsS5U6bT1zSCJ3ZAs0MHyjFND/haNfCaPYZTBPhFGnqVj
	vJe76G80pWTLcFfhYlPN6p7cpYlgsksqLyHgC/RR54OJTbiQ9MBy249Ipn5XtUTGhOhze8p6Lp8
	ud6DjfcpR30ZFrLhIGNg3vHLoYYJQXZshuRQxu5qqG75zUOYXmUqe0AH8y2Mc3EmUK5Zej3Dtec
	Qijm4fQQCPHT7agfI32ojA+qYUk6NAIbvex2p/lqx3rQ6NCKe/unxHlhcwfKYCT5WCBpfHJhul8
	Kf/6LQld0jYFoevxUtdeHqZ9PBa4YBtNaVXf/ZxaBqQQVT7+N0YqshUF7j3jmpq0LwIyaGLh/3l
	bUEhjZFWSZkGLjHaEkgQtNIy1z+e0i8EkJnsuHrpuV/o2GGa54lV8AtsJ/Z9uVxBLwWuDJ/5ke6
	GkdC+UuMIEqwiYFn5fU0ZxV8lo1zaheZTX0//WhrPCJKUGZM3bSO3lJA5rmoRNPRcqWxz+MJPxq
	F3kFn03cznyn2kbxyrHWdWTYENKgrHwrpJU3JohyjNpKhV2mP2m731eJ4jwDsttFoqznZZmdKF3
	gyBiJwTt1Tm6qlo79kEtdgA1XnfbkWt4wpHKms2B47ma2oK1okj6R1nz8c8YsRwKdIGVAbE2+P3
	lavGzTbf+RA6Lu/lrUtKUT8NQhu0AIhRJjjc+FbsqYKLL7EpLVBM5TuAmUGAk
X-Received: by 2002:a05:7300:72cf:b0:387:533f:71d7 with SMTP id 5a478bee46e88-389fc953580mr9768960eec.29.1797290972256;
        Mon, 14 Dec 2026 15:29:32 -0800 (PST)
Received: from lenovo (r186-52-237-228.dialup.adsl.anteldata.net.uy. [186.52.237.228])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm119626c88.12.2026.12.14.15.29.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:29:31 -0800 (PST)
From: =?UTF-8?q?Luis=20Felipe=20Dom=C3=ADnguez=20Vega?= <ldominguezvega@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] hwmon: Add Bitland EC fan driver for Lenovo ThinkBook 16p Gen 2
Date: Mon, 14 Dec 2026 20:29:12 -0300
Message-ID: <20261214232912.1689603-1-ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayBTBmvj9kaD476z@monoceros>
References: <cover.1797215076.git.ldominguezvega@gmail.com> <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com> <ayBTBmvj9kaD476z@monoceros>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Uwe,

On Mon, Dec 14, 2026 at 09:38:32PM +0100, Uwe Kleine-König wrote:
> auxiliary_device_id is already provided by <linux/auxiliary_bus.h> and
> <linux/mod_devicetable.h> adds several *_device_id more that result in
> unneeded build dependencies. So please drop <linux/mod_devicetable.h>.

Right, <linux/auxiliary_bus.h> pulls in <linux/device-id/auxiliary.h>.
Dropped for the next version.

Thanks,
Luis
