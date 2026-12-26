Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248427;
	b=137h1e/S+ndZ0lGIQIChNzc5EQ4eXak0Cwo1+fWQhZyENIBQi85zWQ7l8kBoXNA/sANi
	 e6k6x1TQUksEuhoSw3IqBg4X+FuxO5AidQUeMbj5XSMXI1yRb3GjhNBPh14U/F9gX2Kjs
	 eaWBte33FyoyQMggRnVQVcDO7B76OM2DT1ak6/I78kyi3nUQ47UJzv2WEbp8ZkvkmcJ2Y
	 qk+/UlfSNw6UM6XSxNZtOBPIfGUUEFjx9nMi8TIXKa7x/yDg4b2IDSOZHZXQSUoL0Og3Z
	 KroFhvr1Ni+fZYczcfjQTMZk/uwsmJOwFvPRKyEzZ6JmD5NsqVCoiN3hkV0DmCeB6uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c24ouE+M4pJ96XvH92gm4ur6WHRLeG5ExowyMqLAatQ=;
	b=W1d1475wLQ8kW19/KuxHAr5mytMz+CkowXzotAxaDTsjRsiPdVSTq+puFXcjT7afPmJU
	 bjBmaa935UKdvasxqDRdtZIdJgzANwd3I+wgQwB25fQeprhNn4H0wIShfsU0ee2TSXPC/
	 zW/aD4P6eIZvvou6UdLfgUK1V1vlVUlIrJBHAZkO+HbGhOIqTLfUkGEu7dYKMuAIIHVuk
	 fz0NuqoPGwEXIyXuRa49mw9n7/H9oqyI1wjBUhQXbMDytpnrkMHHO6f/vW61swOi/ljEV
	 v8D2rylK8Msj76qOPMS/0ZdPueRB2hpwmALOmbk0IvWmLxYzMvfz24WB1yjeHMmeTYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ILsbzXtj;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4D2606A321
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 01:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F4D2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ILsbzXtj
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92106d5371dso51402216d6.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 25 Dec 2026 17:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798248426; x=1798853226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c24ouE+M4pJ96XvH92gm4ur6WHRLeG5ExowyMqLAatQ=;
        b=ILsbzXtjasNOZ2SIO1irWUvNGjhisA81jgISjXuCMm87T/eHk85gx25M2gOTNQ/9r0
         OoxS4h0khIDgCT9Bt8JOjpb9rQmrwj/cocuBBRz0ou5155mebXgBMOx7hPqbaJn0fzcT
         joXqRpgM8fPbD8NRsZmXcJ80JQM8DLih8EEGkpFKrHOTrMwX40hVKC726WOGVA5NPPkS
         voeS6hjwBgZ3LVRbSUR38LEmNwaslVDlnZqknl/0iBG5lAJWi0RNmBBuA+vAbtclgI7d
         zE40VfcNqiv61Znv7yseFGrldosN8U69bG9/fsvfEqxk3I85f1lK5o7u/tTbaQH8mLmY
         fN9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248426; x=1798853226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c24ouE+M4pJ96XvH92gm4ur6WHRLeG5ExowyMqLAatQ=;
        b=hWB+QjmnTaIXXprsFz+NwseFHM6DJyO0HuXtAbJNVWSkjhn3hoMfOCJr/xs8ZcG0Jo
         eFe9XeWj0WGbaXfXLdrNUtkBkL031zRmKkCthzIY2eefkMOWtNfveCwKyu84J0Fs2ZC3
         zryEJZxIKMZj9MOp6qPUeHgWt5WqiKPzDen3yLhPvc3S36qSJBKCT8rxqHEUZ1RgsoRN
         QGtgmfFNxcymXMjCjbyqtQQKkonu983/B/BJr120SjkSXWo7/bxa2Gsv/+0MeErxpX97
         HwjPvelqwds3Uh2VHO/CPwpbOphRQ45vtLY1otR3NBpOoxyIMcNUAEFftJSLoQAUh/9m
         yTDQ==
X-Forwarded-Encrypted: i=1; AL+hErFrW0ondXaQcu8hp+Amqq/ajLon9WUlMQKJnYWvby9bi1r+BW22V0C+JqoemdMnwv/CYhWi4uL/tFwFp49hUXWvzaEv@vger.kernel.org
X-Gm-Message-State: AB4q+uEm6HQp4lJeSs6Sx2xrECOZIIXUYr7puaRNroFIHqu49udywrA0
	hhwdbjy45ZPPpSwmGMuUsVDV2uZ0GAzX9XnSxFyLdW9caSzejmjI4Ezjdht+OiRlVog=
X-Gm-Gg: AZFdTZceZh5wnExCnXi57ks6ixmGKAptGHeZQrO0UuKJ1NsebQ1NCcWJ2hV4nsh1e4C
	g5kn5rAjjv8rLi+nOmj7Zg8fMtkCzUlEOksMV6b2IBXi47aBKf4k5qn58jQZvLp4xqy+MDIGI5H
	dH41mtNwC8qcswdor95hcM920HhLJhVi0Nur8eYqPetl9x62nOgVKxIsY30gBwoooj2smEi9j3d
	T6C7odq99l9J286uxssNGEcrG1kEyyBUbQTX5CYmKABZQFs+rlz1JssxzPPkPxjJp7eVaO1if7t
	ZovwgolAdZT/UH8mlBeq4TEx17rZPGF9jiThd/yDiIFBNovcfUJYicBShW/LrEbugIWSfyHRm17
	m57NabrvNndYZgPyHAmDuhAVV4Ghq5JRpaFDsM56wYk1FXLYWV3sSGwp0kM/kZhc8UE+qr+j2jj
	le7OVyRHJTUn8dbKKtE4ae6JwW0svDHKvjocVmHmi8vi9dYPm8DVC2vtXx4IWwGU4M0Gnp9Lq8i
	xwAH45V7M4QttfS/KGg7O2OIjOemu8iAelygAiIntD+sHD4nMXi+/roqof/HUbxaRU2ecrmxWU5
	D8zIXQHCAjKdao0MRmIAOYnD2Mc=
X-Received: by 2002:ad4:5de1:0:b0:924:729e:afba with SMTP id 6a1803df08f44-9249fdc7b36mr221170586d6.10.1798248426152;
        Fri, 25 Dec 2026 17:27:06 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92490207a86sm139087596d6.37.2026.12.25.17.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:27:05 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Aleksandrs Vinarskis <alex@vinarskis.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Tobias Heider <tobias.heider@canonical.com>,
	Val Packett <val@packett.cool>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v9 0/3] Introduce EC driver for Snapdragon X1E based Dell XPS 13 9345
Date: Fri, 25 Dec 2026 20:27:02 -0500
Message-ID: <20261226012702.13779-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
References: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 07 Dec 2026 12:07:09 +0900, Aleksandrs Vinarskis wrote:
> This series adds Embedded Controller (EC) driver for Dell XPS 13 9345.

Thanks for doing the teardown and settling the thermistor map.

I tested v9 on my XPS 13 9345 (BIOS 2.15.0) on v7.4-rc5 with the merged
board thermal zones (1738fe52e5fd) carried alongside; 1/3 and 2/3
applied verbatim and 3/3 applied after re-contexting the pinctrl hunk
against a local camera carry.

1. Probe, IIO labels, and thermal zones: clean.

   dell_xps_ec probes and binds to i2c5 (0x3b) with no dmesg warnings
   or missing-thermistor messages, and b94000.i2c polls steadily
   (~90-100 IRQ/s). All seven in_temp*_label entries match your
   teardown table and read within 0.025 C of sys-therm1..7:

     in_temp330  lpddr5_therm             40.241 C  (sys-therm1: 40.266)
     in_temp331  sys_therm2               35.114 C  (sys-therm2: 35.108)
     in_temp324  vph_pwr_therm            41.534 C  (sys-therm3: 41.541)
     in_temp325  usb_charger_right_therm  35.084 C  (sys-therm4: 35.090)
     in_temp326  ssd_conn_therm           36.309 C  (sys-therm5: 36.303)
     in_temp327  vreg_rtmr0_1p8_therm     32.295 C  (sys-therm6: 32.283)
     in_temp328  keyboard_therm           40.228 C  (sys-therm7: 40.228)

2. Lid-close interrupt on TLMM 66 (IRQ_TYPE_LEVEL_LOW + IRQF_ONESHOT):
   not an infinite storm, but a tight burst on every lid transition.

   With handle-lid-switch inhibited and /proc/interrupts sampled every
   second across a 14 s lid-closed hold:

   - lid closed:  0 -> 856 in < 1 s, then flat at 856 while closed;
   - lid opened:  856 -> 1330 (+474) in < 1 s, then flat.

   By comparison, gpio-keys on TLMM 92 counted 2 interrupts total (one
   close, one open). A later lid-closed suspend/resume cycle counted
   1,169 on the EC line. So the EC deasserts EC_INT_N on its own after
   a short active-low pulse, which keeps it from locking up the system,
   but returning IRQ_HANDLED from the stub handler without clearing the
   EC event causes Linux to re-enter the threaded handler several
   hundred times per transition. Either acknowledging the event in the
   handler, switching the trigger type, or deferring the IRQ request
   until event handling is implemented would avoid that.

3. Suspend/resume and key-wake behavior:

   The 0xb9 suspend/resume command works well: the capacitive touch row
   goes dark in deep suspend and comes back cleanly on resume (0.31 s
   suspend, 0.71 s resume). Over a 29-minute lid-closed deep-sleep run
   on battery (with USB host wakeups disabled and local RPMh clock
   fixes), adding dell-xps-ec cut total drain by ~0.18 W (0.78 W down
   to 0.60 W, 290 mWh over 1747 s asleep).

   The key-wake shutdown from v6 is unchanged on v9: waking from
   lid-open deep suspend with spacebar delivers no event on the i2c-hid
   keyboard, while pm8941-pwrkey emits a short KEY_POWER press/release
   that triggers logind's default HandlePowerKey=poweroff when no
   desktop holds the power-key inhibitor. Holding
   "elogind-inhibit --what=handle-power-key" blocks the shutdown and
   resumes cleanly; lid-open wake via SW_LID is unaffected.

Holding off on Tested-by for now because of (2) and (3), but happy to
retest v10 once those are settled.

Best,
Liviu
