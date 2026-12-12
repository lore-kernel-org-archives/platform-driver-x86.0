Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102256;
	b=ug1Ol17aKnZSBEBFFK7JyTZnj5UHvP7wzCrNfFof9zPoHHcG0wG0kY4ofkCbHR/6EvLY
	 7Ht57tyHr7gw2C8QgnoU5B899nCxydcmd0pQ3wIZ4LB1pSgcbNLEmtnU6IfQtFwyMeSr2
	 NsYB4vwb7PZtj3ufyAyXFHqPYU9gmg7wNYgyS3aDY4A9KssQcrMn2oGM9GE9lBUAbB62W
	 SljrIAFrWs8keuVplmeuZyNNv2eVJb5d6lgpKR7bjgiFIkc0whytxzCdLi+VwDmgzwIm+
	 0Pkuh7/K75bgYlH22NQ4genYZs8pO0S61r8Bpx0fCwO/qaVIaXKAODsAq8WDsNw0rSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KhKwVQag/gnWdZ2m4MngxkehGXHBizA1hzya6Xsnzwo=;
	b=Nt8vwfEl8AgXtjX/LLDnRX6SA85ROSM5nl+tiZYrx+MBEL/bj7yxnY95mHkq24Q/Yegz
	 QJFy+BYQL6BJyVVrxXmfUksXrBPvKCW0/R7fmbcy5TbJicLP7YS4Aa2xFjuPF+o4osLC4
	 /HnABKuZE4X/G85Ijuz0FfXx4wKzcISmO67z4KCtNHWEp/cbjawxjGRh2/A68RCEhxHQf
	 b3TavHrQRgAp8tlFM8En+UKq7HMiVBEeMWYKsVaHQKO1nmALWzU3EkPSqQpvNGhwhH3V5
	 Iemo/2OfUDFvq7cSBdct4lR67JWiamDfYkHiIUmKZYvKWR7mKgyH/BZmP9axhPZ4pHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVCLf90z;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768C3606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 19:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 768C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVCLf90z
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1423584f8f.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 11:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102255; x=1797707055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KhKwVQag/gnWdZ2m4MngxkehGXHBizA1hzya6Xsnzwo=;
        b=wVCLf90zZYXrgjv3dcHHUkvVGS0KhyhHZwUWXypHmte9K3QoG+HOpv//Woa1XZ68B7
         Oq0XCY8snD9IkJ9BCpV8cO41Pe0DhgtgPfv90nYWgR5WFSZc+LttHZ6MDyOQ47cPuhC9
         80fvpw4kHay7w4FfqFjY0f4lI/5zViluzRIRK/mNcOKLICik+zO2xQ+ztoCvqMl2gsb/
         7sOnP2W7q/VygVSBgRONu9Nom2J6tVcSbf6O+eOyyxDCUG7UbjpBt2j6WLvBnNzljdlk
         QnaAqhhrpeF15r+1qx19LtddMYsDpiREhIU0CTWqrygmdUlgV9/pM2bBIZYotDLVfDBO
         FCzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102255; x=1797707055;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KhKwVQag/gnWdZ2m4MngxkehGXHBizA1hzya6Xsnzwo=;
        b=vXdFCrqWqpadoAe77tqDFQf5uzkbjm7eQ+TW6nGMvCrIolBim+RtpLVWake8srOIq4
         LdkuJQSzUWbojCFwqqm7aeEFXj96iJ6GKcgdBJAZsB4pWzK00AGkurUSaCSKH5H9nMZj
         ltazUnyc4whI/kwRKNWDY5r3XwlKE8cv6j2ZA2miLzgeOurYP8g8CS6mhiWxIl1CrnIE
         raXiXxUl4TatV8XWyavD942d+2CMiRkke9jvvuK1wfJZut/q+qkGri6orS8U3yXiRtDs
         I4r70S9YW9KutPzr/qBBXa51ZSVPJwDWmC1MRwvfJZZsrsTdxVPVG3tCoXxAy9BG+P84
         oTtw==
X-Forwarded-Encrypted: i=1; AL+hErF82Ud5BR3/Ef0TOk8iGSkDz/iJ3iqdn6b8ZEj7Uk5fwi+Nj0LRyngm1I6JJqTjzLX7PpXvfiFLVf4txa2mOodNkT48@vger.kernel.org
X-Gm-Message-State: AB4q+uG8kN7/gvINSWc6c0n7jPUgV4Lq6n47IVYIyK5M6Qnpya3ETt79
	ZmHmYH/rX+mH2WXqi4d4xwgOBsIyjrt+4zt+U4744nlGHg3e/EpxMRGev+v5plOp
X-Gm-Gg: AZFdTZfB7qdqN6Ck3uUT/vNcfoTnfxz1GbZd3FsiOAm40dG2NKMHwtn3y2btUmCKv7F
	eCmqWQQpZn4yVR8HuKhDE15f7lSJjQ/dapRT3nwVdwvabiFFUWaHmJ/BnXDRs84IRiORj5m0vI7
	nBw99V5Urn9kDuULcKq8gRbYvmXlv6SfLmDjIATD1Q0fuwLXhA17/nM1oFIJboynBGfZg0W84fz
	lSYPY0yoETuueUJftpV3JElocKkrTYoT69qC4RuPfby/68qvcfaHHdpRunvdTApDfU7PMvht3yF
	+MRhH8gjCLsCkXRHTLkKTn8M55R6Q+ZN198kgVVJxcqnR1KdrIciQqqLHvqIF4GuUDMqMYBb4Y4
	KNkHM/slcW2rNYsNEyQLZw3MwdVvLBfWykKDzagdizieZiZfcRl1Bv/oGfz4oNfK50KVeKdcs0J
	zZM4ukGL0kIJ4H6f2mUiGWFfwxrferQEZmPLXJUiIaTaj7/vim+XGD4aTtoraXZ+5uLniuGtwAE
	4RJOQLIrtM4mGAM0CkhUO9gsUoXUvOK4bwGflO4/9A4JmeJNcI2NSn2L9pplhIX7f0TiNzatpr7
	p3bICVA4XxRKB5fvJRJU9oAjWdPpiPWfcxN1m0QoeJ1TYlO7TI6qUHZv9hUmss98L8uPVMhAz1/
	yeY1e
X-Received: by 2002:a05:6000:491d:b0:4a7:e4c7:2795 with SMTP id ffacd0b85a97d-4e559d47495mr3065598f8f.36.1797102254687;
        Sat, 12 Dec 2026 11:04:14 -0800 (PST)
Received: from [172.20.10.2] ([212.163.32.123])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61c92c5easm83789f8f.57.2026.12.12.11.04.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 11:04:13 -0800 (PST)
Message-ID: <a1d7513c-9a96-40b6-8441-9c535f0d3a8f@gmail.com>
Date: Sat, 12 Dec 2026 11:04:10 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] platform/x86/amd/hsmp: Unify per-socket sysfs
 metrics
To: Erwan Velu <erwanaliasr1@gmail.com>,
 Naveen Krishna Chatradhi <naveenkrishna.chatradhi@amd.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: Carlos Bilbao <carlos.bilbao@kernel.org>,
 Muralidhara M K <muralidhara.mk@amd.com>, Suma Hegde <suma.hegde@amd.com>,
 Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Erwan Velu <e.velu@criteo.com>
References: <20261116155147.769630-1-erwanaliasr1@gmail.com>
Content-Language: en-US
From: Carlos Bilbao <carlos.bilbao.osdev@gmail.com>
In-Reply-To: <20261116155147.769630-1-erwanaliasr1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hey Erwan,

On 11/16/26 07:51, Erwan Velu wrote:
> From: Erwan Velu <e.velu@criteo.com>
>
> The goal of this series is to ease server monitoring, by exposing the
> HSMP metrics the same way whatever the driver, in a format that is
> straightforward to integrate in metrics exporters.
>
> The per-socket HSMP telemetry attributes (c0_residency_input,
> ddr_max_bw, pwr_current_active_freq_limit, ...) are only implemented by
> the ACPI driver, although they are plain HSMP messages the platform
> driver can send as well. Systems probed by the platform driver therefore
> only get metrics_bin.
>
> Their location also depends on the driver: AMDI0097:0X with the ACPI
> driver, amd_hsmp/socketN with the platform one. "modprobe amd_hsmp"
> picks the right driver, but userspace cannot know in advance which tree
> it has to read.
>
> This series moves the attributes to common code and adds an amd_hsmp
> class with one socketN device per socket, registered by both drivers.
> /sys/class/amd_hsmp/socketN/ is then the same path whichever driver
> probed. The existing ACPI and platform sysfs paths keep working.
>
> Patch 1 is a pure code move. Patch 2 adds the class and wires it in the
> ACPI driver, patch 3 does the same for the platform driver. Patch 4
> exposes the pwr_current_active_freq_limit_source bitmask as a single
> hexadecimal value, whose interpretation can be centralized in the
> monitoring stack (e.g. Grafana value mappings). Patch 5 documents
> /sys/class/amd_hsmp in Documentation/ABI/testing.
>
> This v2 reworks patches 2 and 3 following Carlos' review of v1, and is
> meant as a basis for discussion: I would rather know early whether this
> is heading in the right direction, in particular for the class approach
> and the AMDI0097:0X ABI question raised in the v1 thread, before
> polishing it further.



Thanks for the v2, Erwan. The move to a class-based approach addresses my
main concern from v1.


>
> Changes in v2:
> - Replace the separate /sys/devices/amd_hsmp tree, its root device and
>    its hand-rolled refcount by an amd_hsmp class, as suggested by Carlos.
>    The kref.h remark from Ilpo no longer applies, as there is no shared
>    object to refcount anymore.
> - Platform driver: the socket devices replace the bare socketN
>    attribute groups. As class devices land in an amd_hsmp glue directory
>    below their parent, a socketN symlink keeps the existing
>    /sys/devices/platform/amd_hsmp/socketN/metrics_bin path working.
> - New patch 5: Documentation/ABI/testing/sysfs-class-amd_hsmp.
>    Its content depends on the AMDI0097:0X ABI discussion with Carlos in
>    the v1 thread, and can be dropped or reworked accordingly.
> - Collected Acked-by from Carlos on patches 1 and 4.
> - Rebased on v7.4-rc3.
>
> Tested on a Zen4 (Family 19h, HSMP protocol 5) server with the platform
> driver, and on a dual socket Zen5 (Family 1Ah) server with the ACPI
> driver: attributes read through /sys/class/amd_hsmp, legacy paths
> still working, and 20 unload/reload cycles of the driver while reading
> the attributes in a loop.
>
> v1: https://lore.kernel.org/platform-driver-x86/20261007125908.321186-1-erwanaliasr1@gmail.com/
>
> Erwan Velu (5):
>    platform/x86/amd/hsmp: Move per-socket sysfs attributes to common code
>    platform/x86/amd/hsmp: Add amd_hsmp class with per-socket devices
>    platform/x86/amd/hsmp: Expose socket attributes from the platform
>      driver
>    platform/x86/amd/hsmp: Add pwr_current_active_freq_limit_source_raw
>    Documentation/ABI: Add sysfs-class-amd_hsmp
>
>   .../ABI/testing/sysfs-class-amd_hsmp          | 120 +++++
>   Documentation/arch/x86/amd_hsmp.rst           |  24 +-
>   MAINTAINERS                                   |   1 +
>   drivers/platform/x86/amd/hsmp/Makefile        |   2 +-
>   drivers/platform/x86/amd/hsmp/acpi.c          | 345 +-------------
>   drivers/platform/x86/amd/hsmp/hsmp.c          |  19 +
>   drivers/platform/x86/amd/hsmp/hsmp.h          |   8 +
>   drivers/platform/x86/amd/hsmp/plat.c          | 155 +++----
>   drivers/platform/x86/amd/hsmp/sysfs.c         | 435 ++++++++++++++++++
>   9 files changed, 681 insertions(+), 428 deletions(-)
>   create mode 100644 Documentation/ABI/testing/sysfs-class-amd_hsmp
>   create mode 100644 drivers/platform/x86/amd/hsmp/sysfs.c
>
>
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
