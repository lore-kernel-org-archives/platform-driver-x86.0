Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367352;
	b=0uCHZjtWREdu0NBWz8cDjufRvdyzakY5u4q40FL0ZM9XSlClnJYKjHGcnKNObplBJ1jq
	 cz6Be4/V1qrDwdFhQf4JmEQqdV3OAywwOAPa+wy8UMWC2UikMbfKm8LG76UJceM382AHx
	 Zirb/AjvjWvJt7rcUz25q4nkK1hLnWuExU3brG3qkOxLmHGMfd7RWeBdCDvhdZCio5rVn
	 0GzRfApHCCSD1y60XZO5Vz9PgCw8jXFuUGjZMIktT8AX8+WDcgComE2+fksSeXVNSG6NS
	 DoWZ4rc81kjdOi75Qf4d5V+Rk5bMguXo2aSDRAt3/10Yt6pFzenNchFtNxatgAuBDSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367352;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=pYGJtk++f68sAYO5GA6XP0lNA6+mQ5ncX4pJ3UeD1N8=;
	b=W2KY4QwgG7tFlzmT/ML9ocrKicDQSDuxEEUp+OJyav07BjOVlPzm5OeB0aBi0pUrm74e
	 3O2Tj+OutcME0RrcxcCl13n7kS8kVBS+D1CjrjmGwjMFwjgXE+lAYvbumPOUWcPCg6bKh
	 xUNqtPKCEspumuionksBldPvQZJguwKIIVvnkKmhRV/6qDiEARzpIXUnwbKHVwbUh2T/h
	 mgeALsE2heEMFphu6Qm1Vs0JER5nMF4eQi73MrBOrgwB/F3+74Y3I2CqSL3i7DezgK3KR
	 n8qudU3pE9U3UREXw6oUxTWJ53qCCwrwYBxrHDIY9NhNjd5J9sLvqu9D1wdmLSxtoZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshuagrisham.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDDD606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 10:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDDD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshuagrisham.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9264e17585dso39002966d6.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 02:29:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367351; x=1798972151;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pYGJtk++f68sAYO5GA6XP0lNA6+mQ5ncX4pJ3UeD1N8=;
        b=PH/HgfngTQRNyMg8YCs74wHTodRPaljH6V10CkxuScJ/GJkte8odjCLwtAVGakFDpP
         h+t7mRL5RbhYmCKSCAZIOluaiVAJJdaNEJv7D0Msd8VrsGCvI9sldYqearxxb9ZdJ6Sy
         v/+QLydBq+2+QlbaAE3t5Fwuvp5W7WmOOA7gNUMrfu3uUiA3mlDurONhZEuV+2f8Xz4v
         Mig0weHRO3nxR2sgyODRaKArrsxh69Yu8O3lk+UzvvRWijBP9hB1H4ZQqRMhDPjkCYuZ
         TTOUyl4a6WTd+E5lR0kbelf75Uu14eb3Sjif3dxWJ02fO1A1aka1xq4BUYbN7GW/PSTX
         g9fA==
X-Forwarded-Encrypted: i=1; AL+hErHzY5/HO9gwvwq5AXyK8Y+wJmyGwFY7AUh6E5ZV5yYfULUu5dz25QSddg42w1llGyqW7h1MGzF8pUxai+sPiJFaQ7c7@vger.kernel.org
X-Gm-Message-State: AB4q+uFGWpTT43vtca+n3lbXrubt1JOuVOb0oIy1X2CyoV87aMCasJLv
	Gs3liOpCZjwVuHrfOthdRCIxHE2Istm7seX1LatK68N178tvtPgsv/yeAxTNw9V2VpA=
X-Gm-Gg: AZFdTZfxXXSB3uBGABO8vkzJWhEdqO2Wn01gNfpFhD9odk3g9qgxy7fCxUdPD8ifZhN
	36FzXF5DuLSzrT3KtcKlqetDm7ZwZi05h1ulRfHF6JwKHIP1vmtChoBPVrOw4D3XNKkmOx6yELS
	JdXKoE/evRdQRF4WILui3kmDeOThicDfTRSEX6N+GY/q00V7QUtzqTxErkRvZjEJVD2zu4mRww+
	6sBoeRzgHBnZmBuA4lZrcri56wDTj+qGSpiJsC8PihLkeaOFzwSV7Dkgv8+NcX5WeL9EaT7uD2q
	iE5yxqIJNbM8i/9yM4nGHViz++Gn2FIxOfGVXQIEKEam+li3lshoD/GO4ar6r4/pT3gQrh/nCnh
	m6hv0WF8s5AXlJnyZbWoAbC6y3vH7WQ73JmkyX015gCAko/waXBE1xNbUq0OJ+9ZrHwF/tkVmbp
	en+76mKXTzQTfoySKMISvqiGmP+P+GGeEhjpn/xEvSnuVGGyjoEMvIKR+DABaG5JaHU81D+B5QN
	xBCBZVc4ZIiz+zdla1lrw/xWYlP30/yWfIpRfEwUKMAtSK8VhmRHc9rU2mheC8WY3s6EPk5BJn1
	/CagPZk92RxvOQ6KzNAS/TShG01vOKu2KcrUn6qTmQfN6i973MW8hWrUbrBwF0QhuE7Qqdpp+Hy
	AVO+fUda0xIJXAqruE5D8wfsqlH7XZ3gw4FQiCAK4
X-Received: by 2002:ad4:5d61:0:b0:924:987e:fd70 with SMTP id 6a1803df08f44-9249fe623f8mr304718856d6.39.1798367350962;
        Sun, 27 Dec 2026 02:29:10 -0800 (PST)
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com. [209.85.160.170])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef23208sm208109066d6.24.2026.12.27.02.29.10
        for <platform-driver-x86@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 02:29:10 -0800 (PST)
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56077e737d8so51000781cf.3
        for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 02:29:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFis4jNL6X2GVkfyV0fDsBbvHY1f+7z0Ju0s+TA8/P96SAQ5Mu8aWpS54rgE3jxJEUEPCxfNw9MUt7kqE2QB7SNg6ZX@vger.kernel.org
X-Received: by 2002:a05:622a:1922:b0:560:75eb:2ef2 with SMTP id
 d75a77b69052e-5608f488dffmr275518321cf.73.1798367350118; Sun, 27 Dec 2026
 02:29:10 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <12b6193a-c0a8-40f7-a7f3-b6f5fea9a8e9@jcenatus.net>
In-Reply-To: <12b6193a-c0a8-40f7-a7f3-b6f5fea9a8e9@jcenatus.net>
From: Joshua Grisham <josh@joshuagrisham.com>
Date: Sun, 27 Dec 2026 11:28:58 +0100
X-Gmail-Original-Message-ID: <CAMF+KeaCT5wKPQ=dQebioa661snWLe-QipLRvWm7JNhEKNNmfw@mail.gmail.com>
X-Gm-Features: Aa3M54rAXM6gWqXZCLjcOIxcyQnOG9JvFM2UMKR2jD9yZq1aaA_xgBa1M2tZSHM
Message-ID: <CAMF+KeaCT5wKPQ=dQebioa661snWLe-QipLRvWm7JNhEKNNmfw@mail.gmail.com>
Subject: Re: [BUG] thermal: intel: SoC Power Slider masks OEM quiet platform
 profile on Panther Lake
To: Jean-Luc Cenatus <contact@jcenatus.net>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, linux-pm@vger.kernel.org, 
	rui.zhang@intel.com, lukasz.luba@arm.com, josh@joshuagrisham.com, 
	hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, rafael.j.wysocki@intel.com
Content-Type: text/plain; charset="UTF-8"

Hi Jean-Luc,

Thank you for the clear report!

I believe this is already fixed in mainline by 995c3787255d ("thermal:
intel: int340x: Add 'quiet' to hidden choices of SoC power slider"),
which will be in 7.5. With that, "quiet" should show up in the global
platform_profile_choices again.

Could you test it when 7.5-rc1 is out? Feel free to reply here with the
result if you would like.

From what I can tell the link to your issue was here:
https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/120

Thank you again!

Best regards,
Joshua

Den tors 24 dec. 2026 kl 17:08 skrev Jean-Luc Cenatus <contact@jcenatus.net>:
>
> Hi,
>
> I would like to report an interoperability issue between the Intel SoC
> Power Slider and the samsung-galaxybook platform profile driver on a
> Panther Lake-based laptop.
>
> I have also reported this issue to the samsung-galaxybook driver maintainer:
>
> https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/95
>
> System information:
>
> - Device: Samsung Galaxy Book6 Ultra
> - CPU: Intel Core Ultra X7 358H (Panther Lake)
> - ACPI HID: SAM0430
> - Distribution: Fedora 45
> - Kernel: 7.3.9-300.fc45.x86_64
> - Power management: TuneD / tuned-ppd 2.29.0 (KDE Plasma)
>
> Both drivers register a platform profile handler, but expose different
> sets of supported profiles:
>
> ```
> $ grep -H . /sys/class/platform-profile/*/{name,choices}
> /sys/class/platform-profile/platform-profile-0/name:samsung-galaxybook
> /sys/class/platform-profile/platform-profile-1/name:SoC Power Slider
> /sys/class/platform-profile/platform-profile-0/choices:low-power quiet
> balanced performance
> /sys/class/platform-profile/platform-profile-1/choices:low-power
> balanced performance
> ```
>
> As a result, the global platform profile interface exposes only:
>
> ```
> $ cat /sys/firmware/acpi/platform_profile_choices
> low-power balanced performance
> ```
>
> While this is consistent with the platform profile framework's
> intersection semantics, it prevents userspace power management services
> from selecting the OEM-specific quiet profile through the global interface.
>
> This issue appears to be related to the following commit enabling the
> SoC Power Slider on Panther Lake:
>
> https://github.com/torvalds/linux/commit/018d046a1a
>
> I have not performed a kernel bisect to confirm this.
>
> The Intel handler is registered by proc_thermal_pci:
>
> ```
> $ readlink -f /sys/class/platform-profile/platform-profile-1/device/driver
> /sys/bus/pci/drivers/proc_thermal_pci
> ```
>
> The processor_thermal_soc_slider module is a dependency of
> processor_thermal_device and does not appear to expose a parameter for
> selectively disabling its platform profile handler:
>
> ```
> $ modinfo -p processor_thermal_soc_slider
> slider_balance:Set slider default value for balance
> slider_offset:Set slider offset
> ```
>
> A possible userspace workaround is to configure TuneD to bypass the
> global platform profile interface and target the Samsung handler
> directly. However, this requires system-specific configuration and does
> not address the underlying interoperability issue.
>
> Would it be appropriate to:
>
> - Provide a mechanism to selectively disable the Intel SoC Power Slider
> platform profile handler while preserving the remaining Intel thermal
> management functionality?
> - Allow OEM platform profile handlers to take precedence where appropriate?
> - Address this through another mechanism in the platform profile framework?
>
> I would appreciate your guidance on the intended coexistence of these
> handlers and the preferred upstream solution.
>
> I am happy to provide additional diagnostic information or test patches.
>
> Thanks!
