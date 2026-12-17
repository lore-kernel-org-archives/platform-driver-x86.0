Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496347;
	b=0k/IOZwI8cNX9ARemah8uNvJWonXs2i7BudNwRsGx9gNX21aUKgp7FEmuQMYEfBTqzQ1
	 lMoZvebNUO0GYUzY/bUhuewZwFjSG/MpyrXvsy2Pl/5Nopbw8zp86gJ8+HtJUbhR3nNCI
	 RtncWCnBUoxazK5/ftQXo3jP8YRO7puSmRr2eqs5cpS1dFT5vDFE5lqoGApH11rV8y+AT
	 0I6gkod7g8ZZpEe9hAIIYxKyJk5CtxKI4x88BLX6WsrSne1Leot034rhqOB/X3X0h9ZT9
	 OOfUJSU2pYc6JvdOGCSY6ICMEB5JLSoaR8E6QYJED0egEl5S+k7D6qExD//JOo+fPWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496347;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=nPcfIzpvV9XBNB7V5rK8ZdCsZteHVa7eqdJVKOV2XX8=;
	b=2MGYlMfeykL4a2f82zK1aR7BX6TDSpix+egFib5zVvRedM4n0MZwIIBwgStxB2Ma/iol
	 RWByoxmF35ilrwnmfrc3slm2p2xGaE7fDMd33gBp5cvu9fg6Vg6sIibKxbwQ8ACH1tUv7
	 dZdy5ACR7IhsaI+Pv50iw3kU+fMRouROx7WFxYS+cK2gtjJlY8evBaKeSbqmxHWmEila5
	 v0VIgguVpM6R+t3UaNcMDg2eDgQAtixKFuIJ/3HyjgLeJYPdCMAbles89BmWjjCy1nVcU
	 gMbORpCw4hV3HOLP1q5YZCEGx3I7Rpsl41NqHRkFax2jZkHHVg8l6iFWyKGw68hu1gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=z16s3DPf;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6601606A31D;
	Thu, 17 Dec 2026 08:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6601606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=z16s3DPf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1797496206;
	bh=nPcfIzpvV9XBNB7V5rK8ZdCsZteHVa7eqdJVKOV2XX8=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=z16s3DPfHKdIEEjWfV9jm/bTs+IZjgLnNKvP6CpJ2hiU5KPakx6tETpjfDz2Hc4gd
	 DFMkspskNyNamrriSPzmcliIKTVGjRWjTo3/fBhvk4ZN9rM5eeV1lmt4esAXQbC7Wl
	 /OeJZECNemGHbTml21Wn2+F5EA3otxMmhsjWe8UU=
X-QQ-mid: esmtpgz10t1797496198t12e6823b
X-QQ-Originating-IP: ly9HrmTFB9VDgj9OANqZKAs0ceadOtQGCDIzUXSRQQw=
Received: from sakura-NbF-XX.sustech.edu.cn ( [116.7.234.242])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 16:27:57 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5111534585684155808
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	Cian Ruane <cian.ruane1@gmail.com>,
	=?UTF-8?q?Ren=C3=A9=20Fritz?= <rf@colorcube.de>
Subject: [PATCH v6 0/6] platform/x86: huawei-wmi: Expose native firmware power profiles
Date: Thu, 17 Dec 2026 16:27:36 +0800
Message-ID: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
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
Feedback-ID: esmtpgz:mail.sustech.edu.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OHTF91J1Rz8hMEiX/UXLUThAwhA/VBBIgSdHFmdPIoVG1sS4EoKLWZDM
	C0aZwLh4B5uPNhGrf8QD+BOc8KIGj+Y1LngnlMiTQCku+BavbVsfuZV49nrvpTh0l1XLBwa
	tiX+fkaxJS1/28D2HP58RCARwd5lSjNfQDcbPFmvlUGKbJEvPF23lpWRzI7ayJY9+/w5oYI
	haRg0URW7S/F1BhOcYMBhOPCT/92/NSsci31OZxmCpVDq82vik/cXJa67k5ctjXym4uGKQl
	ipqgRK2iBmXLXY4siOlyuY6HS08BBYpS6MSSJqg8g+y0Ygkshr2WzGOibX/6cO825Z9i0ef
	VZPoO0sTtv4CxdX57OWIDUiZogo0uIWj4F5bPKUsS9krnLcFDBd/CPQHuRnDzb6nWJZ/5cH
	Vp7RZFCz69GJ0Vj/xnmJdjRiBPbAXraE2MfXNEDf3+Bqww92vsx7P4hOduXs66qfcX9KE7U
	oM+aN7zYGYlEFcBCW7nwuuQcW/Xa7XFzQhb3sbsACwF3jga7FqTOLKobMvj2n3tOk4z0Ezb
	jHPl/QsD325BepMVaDwijP8+gtwmSZfQcqltHptwIngyv2NQk63zAa8toY3jsNU8VDdfomK
	tXbATnp/MqvQqRhMgXvS0io5Rql1zlj64RXJanotdUc/O+zGFvnjvk+sAvMVlQX6cL+emtg
	ufES6lgEaK8yz0lch5O6ytEa+DQsbD157t28ouJk9fthJTdSUVb94AkmL3Z3kh1coPFMOfw
	CRIqnjjHiFXfiXAmyz9TgjTik7O0xUWENEHaiD1oN4DonJWqsHEPZn1LtAm5yd4bN89mN4B
	3GpA+p6BtN+d/5lorPr31q2MfPdRP5PnCnZwWRdNgRLn09tVJlsPeaNKiR1hp63n5V8qFSg
	8gc2qC1Mg1jgakiaRCGDuMKOzCP3DihyVNwP+QM5CIELTxvea3ntRK843y5Pe9Qi9lX+nCv
	vhf5oUnvnlYcTdCyPJYHJw1KxKiBXe2i1el0iuC8EEaCsaUZPh9nX9gfxD5lOAMHXKuxRi7
	1k5qLkDKRSy1DEv/HaBvq9K9Q2o5dZAkdwucssOA==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

Hi everyone,

Thanks for the earlier review comments and the FMB-P, DRA-XX and
CREF-XX test reports.

On supported Huawei and HONOR laptops, users can now select
balanced or performance through platform_profile. The desktop
can also show the mode selected with Fn+P. Existing hotkeys and
sysfs paths still work.

I based v6 on pdx86/review-ilpo-next at bc1e05a16227, one commit
after for-next (e3a6a03b2eae). This includes Cian's keyboard
backlight support and Eren's charge mode patch. Eren's later fix
for the MateBook 16s [1] overlaps with patch 3. I'll rebase once
it lands. Until then, please test only power profiles on CREF-XX.
Patches 3 and 4 still have the old charge threshold behavior on
that model. The profile changes are independent of the fix.

Changes since v5 [2]

  - Patch 1 sets the input device's parent once and cleans up if
    registration fails.
  - Fn Lock, battery sysfs and debugfs now have separate patches.
    Patch 4 explains the HWMI status byte and data offsets. Patch 5
    moves debugfs to the bound device and keeps the flat byte list
    from v5. As René noted, honor-fmbp-perf used the older nested
    format.
  - The driver reports HUNTER as performance. It checks the current
    mode with GTUB before skipping a repeated request. This keeps
    HUNTER active.
  - On battery, the driver returns -EBUSY if the firmware rejects
    both attempts to set the mode.
  - If a read fails after a WMI event or on resume, the driver
    notifies listeners once and retries on the next read or write.
    If a write fails, it keeps the last valid mode and any pending
    notification.
  - Normal reads use the cache. The driver does not poll. If a mode
    event is lost, reads can return the old mode until the next mode
    event, resume or a write that rechecks the mode with GTUB.
  - As in the current driver, 0x2bb is logged as an unknown key.
    I don't treat it as a mode event.

Testing

Each patch was built with W=1 and tested in QEMU with simulated
WMI replies. Tests covered the keyboard backlight, both battery
interfaces, Fn Lock, hotkeys and device rebinding. Patch 6 tests
also covered delayed events, failed reads, rejected writes,
multiple readers and device power management.

René tested v5 on FMB-P, Denis on DRA-XX and Christoph on CREF-XX.
Since the patches have changed, I haven't carried over the v5
Tested-by tags.

Could you help retest v6?

  - René, could you check profile switching and the debugfs helper
    on FMB-P?
  - Cian, does the keyboard backlight still work on MACHC-WAX9?
  - Christoph, with CREF-XX running on battery, could you write
    balanced when it's already active, then try performance?
  - Denis, on DRA-XX, does HUNTER stay active if you select
    performance again?
  - Eren, could you retest suspend and rapid mode changes on CREM-WXX9?
  - Zheng, can honor-fmbp-perf read the flat debugfs output on FMB-P?

OpenAI Codex helped with the rebase, code, commit messages, this
letter and QEMU tests. Patch 6 includes Eren's work and his note
about using Claude.

[1] https://lore.kernel.org/all/20261217-charge-mode-fix-cref-v1-1-a9f322259551@protonmail.com/
[2] https://lore.kernel.org/all/C155DF63B372E25F+20261201144116.357623-1-12313607@mail.sustech.edu.cn/

Thanks,
Fuwei

Fuwei Xie (6):
  platform/x86: huawei-wmi: Bind hotkeys and key data on the WMI bus
  platform/x86: huawei-wmi: Share Fn Lock encodings between ACPI and WMI
  platform/x86: huawei-wmi: Pass the controller to battery attributes
  platform/x86: huawei-wmi: Use the bound HWMI device for commands
  platform/x86: huawei-wmi: Use the bound device for debugfs calls
  platform/x86: huawei-wmi: Expose native firmware power profiles

 drivers/platform/x86/Kconfig      |   1 +
 drivers/platform/x86/huawei-wmi.c | 938 +++++++++++++++++++-----------
 2 files changed, 593 insertions(+), 346 deletions(-)


base-commit: bc1e05a16227e9e0dc5bcadc0a47136d9089ee7a
