Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252686;
	b=CEY3ksmbAHDUTQra9AvXMjfz0/hGt0VHIiXcgwvrQrua2njicWbw9xKAK8B7sNXO3RW+
	 aI/tfxJF02ND7bw851Mhw1p4WE+tb0RsLX1RPdYuobB6k7gfik49CZw0aeI55hnrdau/Y
	 NnMW37hbksJc6deBhmxoviLj5yO9egbaIkf9/BTdXe1jXPmhgdSjvg52Vj19xt72qIZM+
	 JIQA3XC4Waw8CAnzk/klL1BvJENvGPJxYuQr1l0xMjZudZ6C0Lc4KjIywsaTBczBZ/xK0
	 X2GagBmDKdWTcxezoJKkUdwHQ5eECPxUuI/rgaSHdBr25eITMBv/YIQs3GDMJvQc8aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252686;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=zhu2me5J/ZMmDZXV4QtU95gET0iSwoU+amWoMll2FlY=;
	b=MZftIqbKtmLSZdJSXvtMiJwdvz/0L9B/gVHvEI1oOeUdaryqxYei5XG+ooSlr3q6YU8u
	 6gDOE7Aqki3qkZhJcsGpBHAkuxMmcFDIl7PJU7BVpBK54TWTld7jPb4sQHYZ3k6BJ22FQ
	 xCqerFqHdWnFZECHegEUXRydEUQeUwDC89TJCkUHztkOKyZg0HxMOhKnAdfSR/og3wfzL
	 B2XX2laBHDY1kgAHAjCegy76UUjv4gQGWJcZawDKz1JVKOjRP+tOImEFkuxycH7cpJSer
	 1zNFvrgF0vW3mz2DTa0GlSmXIWqoPQpxPnkMIMlEhsqXY9cWBypr6VOcaCUJ6ZDLnfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=CSHzkpLO;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED717606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 12:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED717606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=CSHzkpLO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797252682; bh=zhu2me5J/ZMmDZXV4QtU95gET0iSwoU+amWoMll2FlY=;
	h=From:To:Subject:Date;
	b=CSHzkpLOdtrQ8/DmX8hVC/3BSMYzWpzYb43UpnqqaEztGamvCNcHP6aYvoAuIUe2r
	 N2BrsBWZrYO3wcqDHUqvrL43cwDpfqefmTTmawKl0xbZ1IllLXTZ3anJ0P4dwrzJWh
	 CEMYzlGlmPTi2UfLVm2p3NNVyvC7qrvHNQO1kZl4=
Received: from thinkbook.localnet ([122.97.136.105])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id CD4812F1; Mon, 14 Dec 2026 20:51:20 +0800
X-QQ-mid: xmsmtpt1797252680tlp3nfraf
Message-ID: <tencent_9A2E89933F5F7556AE54F1CFE1843D954505@qq.com>
X-QQ-XMAILINFO: NVJ0hJNx7N5S8nWC4PnqKbI1zViudn0YrESTiycH1cDKFWx9tZjQmoytPDpWIC
	 cgJoYnOGq9MEbnieeyIDkNCHroHQVds574n5y0J0QkrLUvUceiRNbHhL120OE2U1nhyqTjhnfxm1
	 E2ttl1Hmz8eC1NQN2BVHBBMYKyNUKs9agshXovSR/Bfko+w69V6uYl3wXy4db9KKrsb3SDeMEoOQ
	 3hypwq8KNbRD6OpaufPZcZsz8DD1GONsPnpYkhv7xm28dQZZC1quNn6LM5KzBuzSCTFBHcR6jSr6
	 /RRu7qJu9qaNKmoHI3nwEyg4ts2Jfp0cBP3ukiVZ7QXbfeKTNu9oXcOYmgbcuhdu9FtxTU6FsBVE
	 VOgqkIiAqCqqjITOO+eSmQAQ7RtG2ZroogXs+M95IDmQaZ1x9OtU+Uto/RpuRRqhBUnIy6jhTCtu
	 OxLKa+s7vzLZlpuSpoC8Gewn5657uB0RBM9WZ343i6TlW78CtGiNF0eJOEpKMbpr6qwPnjQDmh+X
	 ykvaXJfHzKd4imwfnyNkcW0CGFCGFrM17d65pe/ZIY5CM2kVzSZCYl5HKWx+CbXw83hNAUsIOenT
	 oVAuGIhyrv2K3rvcslQjl/QCpd3zoRURvFyNZOJJUcZEI7ELef1DME6fc3xqwrMQyCiAJu4nOC0P
	 8nUI/JaLVnwtcKaXr6+TuDd9DCgFBeyKVa7hdKxL9eFQxB2/psvQokUj9VKWvx7lad4KGsdzOb/C
	 EG37H9WPpZyjUiZmtZKkwroQ+zW+vih0D0ANQvIZLNY/8nFTnj0iYSAK2fLKQLHMvVBA4ApcCx9W
	 KKExo9jMESWbH6isc4URULQSDJEO+0129nTmR7xqPqDnF/sDDJyiMzHWYGTQoaA/SVmMLhBxScsi
	 csj0Ju2i1sUBhdSNUvfnZK8oPjk2jcSki1LOK5ZkNmsoZ/LEp9KzeVVPT80lZlWHkV61X0uJKxM+
	 KmiNBd9few9Ybn8FxaSCzPQW/Pjae3
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: huxeon <3362883150@qq.com>
To: ikepanhc@gmail.com, platform-driver-x86@vger.kernel.org
Subject:
 [BUG] platform/x86: ideapad-laptop: MMIO PL1 stays at 15 W after balanced ->
 performance  on ThinkBook 14 G7+ IAH
Date: Mon, 14 Dec 2026 20:51:20 +0800
X-OQ-MSGID: <sXuwOVbYTpijQLuwJnDCmg@qq.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi,

On my Lenovo ThinkBook, switching the ACPI platform profile from
performance to balanced and back leaves the MMIO package power limits
at their last balanced values. Is this expected on battery, or should
switching back to performance cause firmware to reapply its policy?

Hardware and software:
- Lenovo ThinkBook 14 G7+ IAH (21TK), BIOS R6CN27WW
- Intel Core Ultra 5 225H, Fedora, kernel 7.3.8-300.fc45.x86_64
- Platform profile provider: ideapad-laptop
- AC disconnected throughout the test; CPU EPP: balance_power
- TuneD running with its ACPI plugin disabled. No direct RAPL writes
  during this test. thermald 2.5.13 was inactive after reporting
  "Adaptive policy couldn't create any zones" at boot.

To reproduce, start on battery in the performance platform profile.
Monitor /sys/firmware/acpi/platform_profile and constraint_{0,1}_power_limit_uw
under /sys/class/powercap/intel-rapl-mmio:0/. As root:

  p=/sys/firmware/acpi/platform_profile
  for mode in baseline balanced performance; do
      if [ "$mode" != baseline ]; then echo "$mode" > "$p"; fi
      sleep 15
      stress-ng --cpu 0 --cpu-method sqrt --timeout 40s
  done

Observed in a 1 Hz trace (package power from MSR RAPL energy deltas):

  Platform profile   MMIO PL1          MMIO PL2   Avg package power*
  performance        85 W              80 W       13.6 W
  balanced           8 W idle, 9-17 W  70 W       13.9 W
  performance        15 W              70 W       13.8 W
  * Last 10 seconds of each 40-second CPU load.

MMIO PL1 was 8 W at the first one-second sample after selecting balanced.
It was 15 W just before returning to performance and remained there for
at least three minutes after the test. The profile read back as performance.
MSR package PL1 stayed at 85 W. The workload did not show a material
change in sustained package power in this battery test; I am reporting
the persistent limit change, not a proven throughput regression.

The driver uses DYTC_CMD_RESET for balanced and a different command for
performance. Could you advise how to tell whether the performance command
was accepted by firmware and whether a separate DPTF policy is expected
to restore the limits? I can provide the full trace and test script.

Thanks!



