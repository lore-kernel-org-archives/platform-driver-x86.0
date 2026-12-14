Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275933;
	b=QwMnt7sGB0ouy4ZdMGmysq7fj6IHCjt8rB+x3vPlLmNgWvCHIY64IafTa3Y6ELacLKQa
	 3ZceYrxhUezDIOKnqc1zCL8lYHvVn66FmW+8EVgArYN5yVLkTLdNcekY12FBQmHnu8B2U
	 SrfWCN7jQCnwhIi9DAuV5EgOQfqg8d9lpSjocB1SR+esZuBUVOrByh0OtTek4SUFV3FDl
	 HVxx1cVp4gYILlXEcARrryhzyLGX9EdKtFesZ/W6sUUI0j9gGPwQEoizVQTmIo9TRhbq2
	 LJGFV3+5Agm9OYhjq+sqfeiZRaEVgEY7yaNp9K88xXdpkYhHtEQzrlxJT5ASCeQDBTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Dy0hhAZ3BEI3XQ/M1ZYIZwFR8Gqa0Djs8ji6VVIX58A=;
	b=Hw+It8fIS33gTQQ22AwCNz2bvvLI+6LA4bTvjHCQmwCSyhC9aXYpxkDHquPBmN0Z0zXN
	 FGDmN2PWhudZz/P4/71LfqC3ll7/jIHj7wZDg5Ge8Uoxl8HPGj+8GUfC/GmTW9mkkzlOx
	 hf2VEuKAo8P6q0KVHp4xPpKprkG4IUCy7PoI5PTofOMg53uglGbTd5kLjug1QFMiC+QJV
	 lJEV0MC8Y04n20obOF8tcRhQyH5at7cZ+EO+2GrM/BlSWdTk7Xuq8kbv77f5yTn6W08W0
	 bCnzSBYvt4XxMs7kNQQcAAPteX1inQcqSdvGxfodK8KHCTMpQ98Xo87MreJGXju9W0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5Mc6K7x;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343A5606A331
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 19:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 343A5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5Mc6K7x
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so2208400f8f.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 11:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275932; x=1797880732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dy0hhAZ3BEI3XQ/M1ZYIZwFR8Gqa0Djs8ji6VVIX58A=;
        b=b5Mc6K7x6yYqCtYTP+4FTSR34ZU6kPbeq2N1SVJLIgtQfIbKWOLzyyJv+46SxkvKTL
         YKlDvEd7KbtU7RzWa66IAy23e0qrp4vWGAFpbU/ohZONKv2/l8/9LEp8NT9KJH6SjSLt
         nWFCi+EfZMAXDoYO64cEC8Y7Vb08Ksv3ZPYPw6GZFNTjgNV4i9QZqRfiWQ3iGY9B770R
         QlqTHwU4u4D4fzV67FSQ7Vw9+b0VATf06URxAVVVVfx2gBTnvi4hHrZTQ+z8JIViHtIl
         LwwRfTKaCanjpoych253+ugcUk1RzCn06SR8ukBui0ouF1jOBc3Q8Oqwnuy7TkYqs+eD
         /Obw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275932; x=1797880732;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dy0hhAZ3BEI3XQ/M1ZYIZwFR8Gqa0Djs8ji6VVIX58A=;
        b=CR7dQeC8gy5PODpJEcEuFTl4xOZzxEuwrHVuGCJ7yQG8z0mcQCraYDhzJVxt9wd6DH
         IhSfPIFtyCWsK8sRMVjITPA3w+boTPw3/X4xd6aWCD51cMJpZ4oayFyGicrl7S4JeV77
         wSi2/jCPgt80D2H2hPkw9FL+2eHRE7RNGf1+S8Qj8U0D3OuxClY36DuYxrncxEnKVl4V
         oNuAFVWJr4Y85IONdHPiHesyPxpeM17TAtz8F0JMBZ1lsSrt4IOFP22MfQz9pXxtP4Un
         /iEBT2QxejP59DBLR+S76EZruyCTFSMo/SWwyh4tvUNVmHjJapaWc3x3RlZcUY/Y3cCQ
         5w8A==
X-Gm-Message-State: APuU4Z97RXySyKjRcPvJ9GwJl0tVA0cQP78vb8VbLjnyoZJ/NQd+qBG/
	ukAz5ivgEBkNwhct7KAe3VmrM/RsYnhJilM/GPzB4V+IwqqWgOE0YzgM
X-Gm-Gg: AZFdTZdWEzqncy1LJj2VIYumQOUJj9EqtkFV7wTqAuwGclGVTIpH+rrnqO8jZKD0AxK
	79WvnCkORpCaEIlBFSDAYHzqX9Buq8VS/IqJBtJiFyWoMUVDYW+AQOfyYqAw0862Sw3u3zUOOqf
	U6JXr2RqO9N2fSjvON2XUEx/TV0VZtXX0mVJRkn1R3AnpWSTsXcFzssRIcE45SUypfsd610Ze7H
	xKiT6VRlCVfWW16fabKGhPuZjqH3ZCRa2kY3lUz6JeggXSNZsr1SzZO0CdITl1WkNkTu65E1o64
	TM+hpxtcqL/AIDpZQzDjoB4fNayiNZlgW7R6bc4uoYTD5VxjpbcuirSCyJpRWCtJc0l+sjgBcsT
	gsV+MGTtnpw4u6xlWv3Ug/y1owp++M0PVXXvOc00R95bvMDpOuGMAGXd3uvt5+G+SE5RKv3QvVC
	rZYeCkuHAf+AiSUlwd1CSy0K0dhfyLxVFgh4lRNj1ieK1SncxtsdV0vF1c7mUlaNROOTzx1Ck8B
	aKS1cGvcpwO6F5Ym6mHegpIfCz7jLf8MQC+UhSETkviVs9e0AglKBt/maYSkOJWyjaUsqcKZzj/
	0wfjKUQ42DE2bSrVKabp3KAVdOM3LFGaui9pB/xqOn8tEtZJ+e3zGc2cvUqNw+IC
X-Received: by 2002:a05:600c:871a:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd89173967mr30905625e9.22.1797275931501;
        Mon, 14 Dec 2026 11:18:51 -0800 (PST)
Received: from 192.168.1.8 ([109.245.171.206])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm180177035e9.4.2026.12.14.11.18.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:18:51 -0800 (PST)
From: Ivan Sharavuev <shriwand@gmail.com>
To: Daniel Dadap <ddadap@nvidia.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ivan Sharavuev <shriwand@gmail.com>
Subject: [RFC PATCH 0/1] platform/x86: nvidia-wmi-ec-backlight: Support HP OMEN hybrid backlight via CBL1 quirk
Date: Mon, 14 Dec 2026 20:16:29 +0100
Message-ID: <20261214191639.58031-1-shriwand@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hello,

This RFC proposes a quirk in nvidia-wmi-ec-backlight to address broken
backlight control on recent HP gaming laptops (specifically tested on
HP OMEN MAX 16-ah0097nr, board 8D41, BIOS VERSION: F.22 ).

Problem summary:
On this platform with hybrid graphics (Intel Core Ultra 9 275HX + NVIDIA
RTX 5080), acpi_video_get_backlight_type() properly selects
acpi_backlight_nvidia_wmi_ec. However, calling WMI brightness SET methods
has no visual effect.

Reverse-engineering the DSDT revealed that the OEM AML implementation of
the LEDB / WMI method disregards the brightness value provided in the WMI
input buffer. Instead, it unconditionally fetches the target brightness
percentage from the Intel Graphics OpRegion Mailbox 2 field CBL1 (offset
0x208) before signaling the EC:

    // Simplified AML logic from DSDT:
    Local0 = \_SB.PC00.GFX0.CBL1 & 0x7F
    \_SB.PC00.EC0.ECPW = ... (derived from Local0)

Because neither i915/xe nor nvidia driver writes to CBL1 when display mux
is in hybrid mode, the EC always sees stale or default brightness.

The DSDT method handling WMI Brightness (under WMNB / LEDB) shows:

    Method (LEDB, 2, Serialized)
    {
        // Arg0 = mode (1 = SET), Arg1 = brightness level from WMI buffer
        // Notice that Arg1 is completely ignored here!
        If ((Arg0 == One))
        {
            Local0 = (\_SB.PC00.GFX0.CBL1 & 0x7F)
            If ((Local0 == Zero))
            {
                \_SB.PC00.EC0.ECPW = 0x02   // Backlight completely off
            }
            Else
            {
                // Scales CBL1 directly to PWM duty cycle
                \_SB.PC00.EC0.ECPW = (((Local0 * 0xFA) / 0x64) + 0x05)
            }
        }
    }

Hardware behavior matrix across BIOS GPU switches:
- Hybrid (MSHybrid):
    acpi_video selects nvidia-wmi-ec-backlight.
    intel_backlight and nvidia_0 are exposed by DRM/NVIDIA drivers but have
    no physical connection to the panel PWM.
    Only writes to CBL1 + WMI SET actually alter the display brightness.
- Discrete (dGPU-only):
    Display mux wires panel directly to RTX 5080.
    acpi_video falls back to native; nvidia_0 works out-of-the-box.
    WMI EC quirk does not bind (no Intel GPU at 00:02.0 or not selected).
- UMA (iGPU-only):
    Display mux wires panel to Intel Arc GPU.
    intel_backlight works out-of-the-box; WMI EC driver does not bind.

Why nvidia-wmi-ec-backlight?
We considered three architectures:
1. A vendor-specific driver in drivers/platform/x86/hp/ coupled with
   video_detect quirks. However, in Discrete mode native nvidia_0 works,
   and in UMA mode native intel_backlight works. Unconditional video_detect
   quirks break discrete mode.
2. An i915/xe OpRegion helper export. This feels like cross-subsystem
   overkill for what is fundamentally an OEM firmware bug.
3. Adding a targeted ~125-line quirk to nvidia-wmi-ec-backlight.c guarded by DMI
   (HP / 8D41) and ASLS validation.

This patch implements option 3. Tested behaviors:
- Brightness levels 0 to 100 tested (0 blanks backlight cleanly, 1-100 scale).
- 3 consecutive s2idle suspend/resume cycles verified without brightness spike.
- Verified in UMA, Discrete, and Hybrid BIOS graphics modes.
- checkpatch.pl --strict passes with 0 errors and 0 warnings.

Questions for maintainers:
1. Is nvidia-wmi-ec-backlight.c considered an acceptable place for an
   Intel OpRegion quirk, given that this driver is already the one selected
   by acpi/video_detect for this specific hardware configuration?
2. Should the OpRegion mapping logic be abstracted into a helper if other
   OEMs (e.g. newer Victus or Lenovo Legion models) exhibit the same AML pattern?

Looking forward to your feedback.

Ivan Sharavuev (1):
  platform/x86: nvidia-wmi-ec-backlight: Add Intel OpRegion CBL1 quirk
    for HP OMEN MAX 16

 .../platform/x86/nvidia-wmi-ec-backlight.c    | 161 ++++++++++++++++--
 1 file changed, 143 insertions(+), 18 deletions(-)

-- 
2.56.1

