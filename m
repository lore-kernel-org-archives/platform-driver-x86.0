Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215134;
	b=KawvXnrqNDjC4WUOMblFdrXUyXdqDJBADnU/4IySy43qpNAZjekg0059RuVYzDLtYiju
	 pX1Uk8Hy5NWGTvI158MP10DPgBXWZjVBjzqOfoFmsvY06BRCKn84uf5fyDAgHW9cBoZh+
	 lsrrNScjmDIbWmS9J35+earb0b1xk+Me1oKop6cV9LnHZlomRmU1cfZrZR3kex6DJbcxo
	 elC5iPn33p7I2Y2GlwdgleeXgf1YXsheckOgpEfcgLudtAyWJ7WvVa2fuEzxSz9gX/ii0
	 mjMiVdFxQzyFjpRFUn6kwDqWuUITqUBgM295NDtPYKpqQqKvnj918PvZc+Sce5y8PGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2mSwP6ExQfZIGNM+Syig0y88oaqkX9mEeOZEc300Mow=;
	b=KRTu9QUVzA/xgSPoSIFwbvE2HueHonx1ynkAOWYya+tE34i6ACsWBpqeZNJbqx9coIKV
	 mweM6Try0JBaOV1BPtDLVu1IHxlEzujyYzl/pSrEQVEe0lJ4kpPkOfLPrLcXQrVtUo05A
	 be94INvBrIR/SboAP8zZUZf0EN+dG+GfK3GVl5QyEsm+6QilZt7OjzMp+UVmef4UC5C/Q
	 5OFw1KO5CnumsbPXa999PUBrNioUTtFam1pdCE5UYmY6a0HGUPy5gI7fIfeF6HbM5J2TV
	 yOQXMuyaG5F1duDjNBPAqdpr8UWO3vJd/styEEA8G5Xk+5aTTReZ8j/tEnAeyZT6knQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmTT+9s3;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8E5606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 02:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE8E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmTT+9s3
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so6650719eec.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 18:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215133; x=1797819933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2mSwP6ExQfZIGNM+Syig0y88oaqkX9mEeOZEc300Mow=;
        b=JmTT+9s3bgg20Z9+2hpXjBUTK8YRvI53cA136oir5zACcAL+QfcRv3wLfVK72UTPVb
         apOMqZqxDNq6QSC+kBbLVkZZDCl9U4XARHyg4zJYv1mI/dvKRwrtrSSQkSPmxYEyy9iE
         uj2l/AYvPlMjkqhAZX6lggvJnJrMNGHgWzJP4hD+VtVLWd13dSV/jrrY8rqeuFKZbpjA
         W+46PYuUbAhCSN7cMxrrKTE0GytABJQKIO1xp6PiZdn94QxFNckzEVxrBmaNgT1MNm7K
         ZWG73RoE6dauRrzKzYNOyy+4hX5p2ec47fI/Kb3/k0GYTlFVVdiayw2F6SrI4Vq+hAEz
         sf3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215133; x=1797819933;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2mSwP6ExQfZIGNM+Syig0y88oaqkX9mEeOZEc300Mow=;
        b=GNAtXqm8Aj52Qfwe7rAByPbEILTmFcEGAcHuL8FWlwhZamZx7fzQd4uiC/o3OU0FLb
         b+yfHlGSGPMJ8ymZp/VjRBpj/moeG17swZY2B7llBC3jfTeKVh1u5wZB3pTiETxcmojo
         ojsA1JxUPZACy7KG71h7UBTjoobxvz/CZ6O+CFDY15dYwCScsG5B7tfUtm3UxGffyxyk
         qsTUtPYnpbRoYbPpnyOov+UnkwacnuTz3EOJoEYCENRHhg7WRD7O6ORI4GRs7i1mbKoB
         CxmHm42YPXcSwBVPtjBgcxhAgR7UxRBzMkbMIj1WWjRVQl9HDMxm6b2gLIioFIsD9Opd
         lIog==
X-Forwarded-Encrypted: i=1; AL+hErFXpbmaxZX2QrMo5NIYOUabWeh5EQQg18ZtngyOYdgtqF0KHIavZSucSpTYxifFKg4yZkeHbEqXsTokuPLHMa3BS0/U@vger.kernel.org
X-Gm-Message-State: AB4q+uFR+1/BjGrlkqMOOe97sIo5Xa8jUqyhwl/hgyFIcj9LlOMVC5Sk
	d3L6Lz62mxCP/0M8IfvNu8Y8/vZ/Mbob3uFNckZobhtV2QI63vxfFavl
X-Gm-Gg: AZFdTZds1z6ZZh7e8ccGihrA6XHlvGfomZ17dKdwaUpoeBmDj9W4qG63q2Td6mSAHTn
	LISqMADFtbq8AX6/1TzoUjbYGER3U3Q6XQAyityosIgaFH+Y2ySckPX1zpohngnBGO9J80i6aLf
	Z9l6pkOTKHR+yzeDnofVGPPNgWgzfsZdSNrg5ZseMwPBCJj8eVv8aAI4g9+VewFfEKK9AQTnHRW
	7cM+YdydMgHTzvQcfBqCuot+TnYmt43ubr51/WAK1+2GNrTPsYkcA6KI5Kl4N0sRrl0f78rKqoC
	nnkVYv07fyXV2yt76ha6pX6NuOgzub6EQW1NFa3k/5OgpDHiYwb7tUPVeUig2saWsm2tra/8A92
	cPeHyjSqGdbccsl7qNyiqI8z0ob2e+loIVyL65WAiphXDQyktwuCwbQy6b8i5Fl0sz7xAI7jxE5
	7zyS82ue2h4qWDeJH0dONSxvBwxsCMZJTeuTThAk7JPsM8QUBRqq7tjMgce47/7K/aXZgnL9uuj
	HjHfkyZ+NSH+WbHtzEFsTpcXKRkJONML8CfLwNTyMKuAJL4iipKZTUsbmTGy/n5dPbWn5a7M45D
	kdjsSeRrlb7ks9AkHecbhm7/dYbvbt50481fzHHCSUvpAZZUMtkTiXyv+kzjiJMjpJwPWQRnrMQ
	TyCvB1Bw7h69svxZMRyRAiuhbUX9b4tdmx94QfiDuRnomkL4Jrae31d0gVfGb
X-Received: by 2002:a05:7300:b214:b0:385:cf42:9b9b with SMTP id 5a478bee46e88-389fc912834mr5926861eec.8.1797215132689;
        Sun, 13 Dec 2026 18:25:32 -0800 (PST)
Received: from lenovo (r167-58-115-135.dialup.adsl.anteldata.net.uy. [167.58.115.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7729041sm26966749eec.27.2026.12.13.18.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:25:30 -0800 (PST)
From: =?UTF-8?q?Luis=20Felipe=20Dom=C3=ADnguez=20Vega?= <ldominguezvega@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] Add Bitland EC driver for Lenovo ThinkBook 16p Gen 2
Date: Sun, 13 Dec 2026 23:25:19 -0300
Message-ID: <cover.1797215076.git.ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213145730.1770845-1-ldominguezvega@gmail.com>
References: <20261213145730.1770845-1-ldominguezvega@gmail.com>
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

The Lenovo ThinkBook 16p Gen 2 (AMD) keeps its fan and battery charge
control state in Bitland EC RAM that ACPI does not expose. This series
adds a platform driver that sets the battery charge thresholds and
creates an auxiliary device for the fans (patch 1), and a hwmon driver
that binds to it to report fan speed and duty and to switch each fan
between the EC fan curve and full speed (patch 2).

Both drivers bind only to the BIOS and EC firmware release whose EC
firmware was analysed (GXCN50WW, the final release). They share inline
EC RAM access helpers from <linux/platform_data/x86/bitland-ec.h> and no
state: each fan access is a single ec_transaction(), and only the
battery code uses the EC command mailbox, under its own lock.

Changes in v4:
- Split the hwmon support out of the platform driver into an auxiliary
  device driver in drivers/hwmon/ (Sashiko review of v1 to v3, hwmon
  subsystem policy); the platform driver now only sets the charge
  thresholds and creates the auxiliary device
- Move the EC RAM access helpers to a shared header
- Probe check now reads only the RPM high bytes, so a reading the EC is
  updating cannot fail it
- Add Documentation/hwmon/bitland-ec-hwmon.rst; linux-hwmon added to
  MAINTAINERS for the new files

Changes in v3:
- Reject an out-of-range end threshold read back from the EC before
  deriving a new start threshold from it (Sashiko review of v2)

Changes in v2:
- Clear the mailbox status byte before each command and verify the limit
  flags as well as the thresholds after setting a limit (Sashiko)
- Only clear a user limit, and verify the clear; writing only the start
  threshold without an active limit no longer touches the EC (Sashiko)
- Clamp the end threshold to 50 before deriving the start threshold, so
  end=49 gives 45/50 instead of 44/50 (Sashiko)
- Block pwm_enable writes from shutdown onwards under the hwmon lock, so
  a racing write cannot leave a fan at full speed across a reboot (Sashiko)
- Move the Makefile entry out of the WMI drivers section (Sashiko)

v3: https://lore.kernel.org/all/20261213145730.1770845-1-ldominguezvega@gmail.com/
v2: https://lore.kernel.org/all/20261213142924.1736593-1-ldominguezvega@gmail.com/
v1: https://lore.kernel.org/all/20261213014233.901273-1-ldominguezvega@gmail.com/

Luis Felipe Domínguez Vega (2):
  platform/x86: bitland-ec: Add driver for Lenovo ThinkBook 16p Gen 2
  hwmon: Add Bitland EC fan driver for Lenovo ThinkBook 16p Gen 2

 .../admin-guide/laptops/bitland-ec.rst        |  54 +++
 Documentation/admin-guide/laptops/index.rst   |   1 +
 Documentation/hwmon/bitland-ec-hwmon.rst      |  45 ++
 Documentation/hwmon/index.rst                 |   1 +
 MAINTAINERS                                   |  11 +
 drivers/hwmon/Kconfig                         |  12 +
 drivers/hwmon/Makefile                        |   1 +
 drivers/hwmon/bitland-ec-hwmon.c              | 281 ++++++++++++
 drivers/platform/x86/Kconfig                  |  18 +
 drivers/platform/x86/Makefile                 |   3 +
 drivers/platform/x86/bitland-ec.c             | 427 ++++++++++++++++++
 include/linux/platform_data/x86/bitland-ec.h  |  42 ++
 12 files changed, 896 insertions(+)
 create mode 100644 Documentation/admin-guide/laptops/bitland-ec.rst
 create mode 100644 Documentation/hwmon/bitland-ec-hwmon.rst
 create mode 100644 drivers/hwmon/bitland-ec-hwmon.c
 create mode 100644 drivers/platform/x86/bitland-ec.c
 create mode 100644 include/linux/platform_data/x86/bitland-ec.h

-- 
2.56.1

