Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033595;
	b=xTp2DGQS0K/Ehc+MKgqxRTswnzOUzClWx+Xcru7CH5HMr/cCcZSydXunGWKs4J7MGQJu
	 8W1NW25xMEd5/WdBthEpYX1eQWr2ivQSbmaAj9tLawc8snYipESXu+tCn56XiOPKF9c7+
	 J9uv6+KBEErpzB2seRCdsQsKhJunrr8YQW08V3WsI20ZzuEeRQxQfFkPSdA+e+ASJ4Pi9
	 eagoU6C/RLHK2mGq02ua4oMN6VdQwD9Do/CGK8wO8/HEF4Gg1CCMaDgAFCb5KShHaataq
	 2BIMYSrlM8iu8krq3dnmQaqhnL7xQt7njqRUvMo1hykcXs1+IHW89O6ey7f9fxX7hOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033595;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=C2y19k3L2n0zpdZRZScrCkXHpJWxyalWG7eSLtKPba4=;
	b=gJB4ydXdKsVGVWIl9OWVLvAe7YsJT1PvKuUyh5AFAuuxyqcCz/SakpdXqYXHkTZlwrcf
	 4zrhFgYA+GqUmEcvtNlrmIil4H1ezjTiT0tfc2iQ2n8F5a9g3nH+tBWLSWbJcdLTBr+M+
	 hJ4Tor8mOLWQrbRkWmV+bMbM790aNXN5/P/NxV9aMp+T0uea7M0VUYm3kImRF0wsTL6Ds
	 aQyXcO+6+ga4oJdMBZz0L/JJo3XSeUFhDV8FNEzflNdq+JyUC/LPyEw4qJPi1ZWgeofY9
	 I9u07aLDdqwzHQGVqoX0yD43PdkycvNEZ76BZ0+DQiCCcpEZP5EbXibsHslxrjBfd1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=G3Ug7Nmc;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBDB606A31C;
	Mon, 30 Nov 2026 10:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DBDB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=G3Ug7Nmc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1796033549;
	bh=C2y19k3L2n0zpdZRZScrCkXHpJWxyalWG7eSLtKPba4=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=G3Ug7Nmc8FR0TntELHqGuFQw2FhNxFGsIIiC3oGHNKHIbTrXt7h/GN33myUpz6LJk
	 bm2Pf1H+c6WncVZZeMkWa8Fds21wcmEctVhggzijMIHlFNKsjhA5WCfaNpWhG7tmpT
	 vVIG9gJCorR1WAyjFRnw0TwftfJ/M+GEM7KtLeno=
X-QQ-mid: zesmtpgz5t1796033543t56fbc460
X-QQ-Originating-IP: /ls6OszJBKf4mucud9iiCbOVNss8rSNXL64uf1b8ZF8=
Received: from sakura-NbF-XX.sustech.edu.cn ( [116.7.234.244])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 18:12:21 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8163461072338279742
EX-QQ-RecipientCnt: 7
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>
Subject: [PATCH v4 0/5] platform/x86: huawei-wmi: expose native firmware power profiles
Date: Mon, 30 Nov 2026 18:12:09 +0800
Message-ID: <5556899A230C78D1+20261130101218.243426-1-12313607@mail.sustech.edu.cn>
X-Mailer: git-send-email 2.55.0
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mail.sustech.edu.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NcfXIs+Ms1qHq+yLmdm59AsRFtDWxP5SQxSla7JNFwxsudq2/xS69Qa2
	ZhuyLnLpov6smD9DH4tpGb7PqQCzoUNUotW88C63QrwUWCC5LVVRgPNG/+2Zsrc1hsC0zru
	2s43cbFhjRXONSIu0Cv2t5K5QjDKiDtMElO4TFjfXwO4UdubQRIwST6FYTiA1LYErRbXEEX
	E+0w7SLcIn8QWNLgvY54A2mnT1ZjbNgwEaxWs/x3fT7dGqPr1yGOiixEALeTrg5e/VauaLl
	GZZWsrcLbzz29qrakF7ADg+8V0pzDxPky9Zwy0ofhF2I0BisqN+RUj27t3BrSm5U5bpsIA8
	BAVvyJFWavTF2Sl7PGUSNz/9JgTbRg5xUn7nD+lFB778RY+gsvJ8mWu+qg18dQnNDd8Qs2F
	+25CdMEoMOlSq7FzWStii4sgiGJYIIWVlbHGNMQr2QvNtx4zYXFtweUvo/CPY1TUFByMdOd
	H+jiWouCNQITslHDHwhu6aS1rN9wFozitc6jQXyPfq2R1GUaI51vzOO/jE844h31N/n3wbn
	iaztpkuHIErDBgZXVXRmP3Do5d90p5gWqmyse9r9nbjpq9Fs37qvNP2jPv5SDv7icsucoZa
	4jL+1a4NmFmQIuBTUNOqJ1tl92CerwjMf6RaPuS2GgFgjph3i3n9StFy1DJ2hIFnjGSEwIz
	F1yclK8qNe18XY8DTHDukmUU+eVMUOEXA4nnYJGx6xxMM04ahbRftDN0ViZ+8Hjfl4D+BSM
	OvDd69rFw+sQX4hXf1gPfTJUcdA2M9iniLMX2Xd6gg/ACP/qQoQesURKP7C6pqeKUJuXBzu
	C13AM6XEnZvYszdmwjY0vGfFevzT+eHL3TUInmfg+zXqGUdatWYhRC9cSQQJTZ9sx+obira
	SLSjHFZuYxYI8M1TY+qbPKCPu3O767IuM1Zn/hi9jBIfMjhWDyoiAYuirrs0R0p9y79BJl9
	kIvXq6PKY2Apc6u9Z8S7NCdkBzphbcagXxzJS3Nhz4L5RANoF2e60Ywlo3nT2klQ3qSfIVS
	SWpxfSLDkDtlgSUN51fDJC+hMscTMDc7OidrHV2w==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

Hi Ilpo, Hans, Eren and Zheng,

This is v4. Thank you for the review of v3 and for the tests from Eren
and Zheng.

1. What this series does

   Huawei firmware on some MateBook and HONOR machines has a
   balanced/performance mode behind the WMI methods \GTUB (read) and
   \STUB (write). This series exposes it through platform_profile, so
   the desktop power mode control can switch it. Reads return the
   cached mode; writes request a mode change through STUB. The driver
   does not write RAPL limits or force a wattage.

2. What changed since v3

   2.1 Resume.
       The driver now re-reads GTUB on system resume. CREM-WXX9 can
       clear Turbo during s2idle and send no WMI event. FMB-P can keep
       Turbo on AC. The driver reports whatever the firmware chose.

   2.2 Mode events.
       All four mode events now re-read GTUB. 0x2a0 and 0x2a1 join the
       existing 0x2a5/0x2a6 path. On CREM-WXX9 the same switch can be
       reported twice, and a delayed event can describe an earlier
       switch. The event code is read from one shared ACPI variable, and
       ACPI notifications can arrive out of order. The driver samples
       the mode under wmi_lock, updates the cache, and notifies only
       when the mode changes. A successful write updates the cache, so
       the firmware's echoed event no longer sends a second notification.

   2.3 Events and detach.
       The profile event codes are handled in the hotkey path. Access
       to the method device's profile state is serialized with detach,
       so a hotkey cannot touch a removed profile. The notifier chain
       stays for legacy keycode lookup. 4/5 handles resume on the
       platform device; 5/5 moves it to the method device.

   This series is based on c339f4010dea. I will rebase it once the
   charge-mode fix lands.

3. What I tested

   On NbF-XX (BIOS 3.07), the integrated series passed six rounds of
   50 fast balanced/performance write pairs; each round ended with the
   cache matching the firmware. Zheng's tests on FMB-P (BIOS 1.16)
   also showed no stale profile, with v3 or with v3 plus the changes.

   We believe the problem is CREM-WXX9-specific: it can report the
   same mode switch twice, a delayed event can describe an earlier
   switch, and it can clear Turbo during s2idle without sending an
   event.

   I tested Eren's charge-mode patch on NbF-XX: writing 75/80 moved the
   EC from smart-charge mode 4 to mode 1, the thresholds read back as
   75/80, and charging stopped as expected. Eren, could you test the
   combined v4 + charge-mode tree on CREM-WXX9?

4. Questions

   1. Is it right to keep the platform device for the existing sysfs
      ABI while the method, event and data devices are bound on the
      WMI bus?
   2. Is it acceptable to re-read GTUB for every mode event? It costs
      one GTUB query per event, but the event code is not reliable on
      CREM-WXX9.

5. AI assistance

   OpenAI Codex helped me with the code, test tooling and drafting.

Thanks,
Fuwei

Fuwei Xie (5):
  platform/x86: huawei-wmi: scope method responses to each call
  platform/x86: huawei-wmi: bind the Huawei method device
  platform/x86: huawei-wmi: use the sized WMI method interface
  platform/x86: huawei-wmi: expose native firmware power profiles
  platform/x86: huawei-wmi: bind hotkeys and key data on the WMI bus

 drivers/platform/x86/Kconfig      |   1 +
 drivers/platform/x86/huawei-wmi.c | 764 ++++++++++++++++++++++----------------
 2 files changed, 454 insertions(+), 311 deletions(-)


base-commit: c339f4010dea8b0d754f84ace70cd1b089878ef8
-- 
2.55.0
