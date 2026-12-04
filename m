Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374342;
	b=pc/TFdc4cdjeuYXF60VysTFf3+u6CLmWLU1tQ0W1VzUJfiOjSngJHPY8F5mSokOCa66W
	 pgYN1htzkQkQlPdju+zlr/FLBXl7eLJjVZ1fNQsJKs23Tq8PXh+owcuzY/XNan49G6RO4
	 98qqpdErjWut7OaqIRr33XQ4WE5GleBGyYNdHnD+KYcSU7taYl/bI3bKBfJD9/4I6jr79
	 oJ4lJixN2T0V2kkKA79Aw2wHpB4i3zAGS5JlbCooKj/ylo+w9gknrOR98iVPRZTDoN7LE
	 lXJI/xRS36Ad7ZcYlgra98TtXg6fH/RH0aVEtljqvNh+GDFux6rJqRBjfKdPG85mf7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374342;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=9mjZu/kenyrPvI4quo1xTb4y/vl9IqyWCjt+RBMgj5A=;
	b=sfkgt/gMtmQ6mxiyMkq6li3x4ffddztpgdZwclvRBByIVP45wmVLw9zTSotFcH1JzwlH
	 bI/I5G6Upe+FFGkx9Djtk/JpSg9meEPL/ZCWhgRKjmWApFIso5vn9PI7tnc8By5Baeiuh
	 dniC38db6dghBK9oJvdr5UFIFO9t64/Fz1Ij98ilxpWSuEZZMmA45Iw0fcQrj5MF8/jMY
	 qMVnxsWWlP0YJQWRG+9zo6nwOO6zY23xlWPEQ9kLeNo8RYE2QoOlxE6UeboyJKULhN+6W
	 cq8scYZbPs+USbZ7nv3logFNFu5k5DOb93dYRsBi1uWMRF4hUKbt6M9ZiOJaxXRbkYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=y8NvGfHU;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D964C606A32C;
	Fri,  4 Dec 2026 08:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D964C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=y8NvGfHU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796374335;
	bh=9mjZu/kenyrPvI4quo1xTb4y/vl9IqyWCjt+RBMgj5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y8NvGfHUBVzGeft/gmewjN4Wtq02bQVYHjSaZWcmOhlpUtHPpIkChxX6VLQSEUKJi
	 u/w2GQd3zUIT9767kl9epXpvZRmQmsqFszGPEjekstPNZZvo1bOR/VIbDGybsvmhtp
	 u2zS5zwAdA7qz2MYAqkbPWGECD5C6qb1VP+YeZsc=
Received: from [127.0.1.1] ([223.66.55.193])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id D0D0AEB8; Fri, 04 Dec 2026 16:52:13 +0800
X-QQ-mid: xmsmtpt1796374333t0owgf62u
Message-ID: <tencent_982B6A46938250B7EEC18DA0B07255C66009@qq.com>
X-QQ-XMAILINFO: OATpkVjS499us+NpyId0kYw07rLfDnP9W5lCwniqFvcAQidMENoN3xSnD3KC7D
	 1rcEunDFpu49mI7ovYKpFEZnXGIqFejbLj5qwMwwSYLMFcSLrcx5W4xGKK7bHjiIbVjgJzUAqWmM
	 m7U7MrW4qcyAgjV/hRYREDuPJELFNV+fducPy1arIPHUK0jUnH1cgd6haHZ79OZTO6gbW7fHCcD+
	 TpLs+KcUX6nLvnuzHcq/M7gpVCK1VtR5TR7DpuED0EItw7hxNIBaNqTZTsu9TORS4muwD0rqQ+OB
	 +PgFjoL9TjzcsfLmCaIs5nIxyA1IzoGpjRuNurazxqD9dDcvp54yLurVvZhZdqXmR3oO8leZyetF
	 73uZtgcZzoQppypgQtZFfMZyjBJRyoR1WpLmVvYIeF0kUXSB3FZg26kabj4oPfSBEYAhSv0xFfFg
	 ix00Udb2O9aDwZAG9SGypwEEjHyjHJ1iSyedWwva48rpB/e70c81hSX0IXoDG7ZtwBwvyxa1WKdk
	 XhUmYjxJQcYbbdmwqMQBWcCwTPX40YvHuYDsyoXZLRKxR4D0Tjvmxx5PYf0m1tKuC2wrf57mIAsr
	 Wo9/YVdUuUKoOPxB5+DTTtPIFwCed4aByoGqPfHnvp0gD+WBy0z3wOiw0HNiYugC6aQ5kx6RU8VD
	 5pf0l2482DOB0QnKlSp+bG68W1i0/V/EfJsWe8uQE6U7Iy3L966I7s092lr70mfeaWoq+wCLx8j0
	 4HCCUNpqdxO1hs1YAshvyGjPXpGiO7k2KoyZRWnvsZsiVqzAxg+XOGbUHODUcZOBagEjTp2p41NQ
	 vvv22kX5FdTAAr7sxinkzJxfyB3qCyEehMUb+aGotAtc1wy0QiLSvGmdrQJQDQlouZ2PfetoESV6
	 yv3IAUEkRKq382fo2OEAOf7xeoak5DimWXXuOSqE0ZtJpbAeUr9Bk3qLI07VyZL8YtE+M3na38Ap
	 8XVFXUYOnkqY++6i3vAy7Z7LdB+En3wBmPlKCp4l73SDWt9jJNUhPHQBTYQSa1NlIsBgszxOvWDN
	 8OKSNqRDHz1Si0rn9r6vfWLdHXf3b8RDUywf2gvr9Txo9BNWjL/cVLQkfLpl+KyeBHNJ8Szc9M2i
	 fQKuBunJ5cSMSMSJsOifRGfXmZwqKtWmS2vNSV
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Wu Zhipeng <zepwu@foxmail.com>
To: Alex Yeo <alexyeo362@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>, Kenneth Chan <kenneth.t.chan@gmail.com>
Subject: Re: [PATCH v5 0/2] platform/x86: panasonic-laptop: add
 platform_profile support
Date: Fri, 04 Dec 2026 16:52:13 +0800
X-OQ-MSGID: <179637433316.226510.11748360150055503274@foxmail.com>
In-Reply-To: <tencent_44855C92B1AF8A9BD1A820DA2D14703EA807@qq.com>
References: <20261203085856.1005881-1-alexyeo362@gmail.com>
 <tencent_44855C92B1AF8A9BD1A820DA2D14703EA807@qq.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Alex,

A correction to my Tested-by: the numbers and the tag stand, but a few
statements were imprecise.

Test environment: Debian 13, 7.3.4+deb13-amd64, built out-of-tree against
that kernel's headers, on AC. sv off, power-profiles-daemon stopped and
masked, thermald not running.

Source identity: pre-image ef2ada1b, post-1/2 06b45043, post-2/2 and the
built .c cb0b9bd4 -- the built file matches the post-2/2 blob.

Mapping (CEFM/EPLE): cool 0x0/0x1, quiet 0x1/0x1, performance 0x0/0x0;
SEFM 1 + SEPL 0 reads back as custom.

Both nodes -- /sys/firmware/acpi/platform_profile and
/sys/class/platform-profile/platform-profile-0/profile -- accept and read
back cool/quiet/performance; they differ only in the errno when rejecting a
value the driver does not support. custom is read-only (EINVAL on the
legacy node, EOPNOTSUPP on the class node); max-power is a valid
platform_profile value but this driver does not expose it, so writing it
returns EOPNOTSUPP on both.

Two scripted s2idle checks (cool and quiet) kept the profile across resume,
and a write after resume still reached the EC; no module, ACPI or resume
errors in dmesg.

The 3x4 AC campaign used direct EC writes (SEFM/SEPL via acpi_call); the
module was loaded only to report platform_profile. Medians of 3 rounds:
cool 10.09 W / 47 C, quiet 9.92 W / 54 C, performance 24.22 W / 74 C,
custom 25.16 W / 84 C -- the fan toggle moves temperature at essentially
equal package power.

Evidence: tag v5-test-20261204 (v5-ac-4state-20261204 for the campaign) in
https://github.com/numuly/cf-sv1-2-platform-profile-evidence

Tested-by: Wu Zhipeng <zepwu@foxmail.com>

