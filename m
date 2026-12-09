Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.61.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831537;
	b=KoSO8GA26+zt83xY9T0Qw0D7DfJej5SoEAOq3uQcBNCnhBFDN258aRPpqxlxVTWBjpoh
	 vWtyFK2tSnwhB+yr3dgdKGY/M55RVZDfzT9SD1u8ITXLrQp9Cdqa0d+7GnZ1NccT4AHG8
	 68EvWHSyl6kHnwM/n0ewk2sAaWbyZD9yp1Px7FZJ6GsHwpnfWZVI/dCSun/wwgfpsD7fD
	 M5h19GUWyVouqVtpEgbaL0ep3p3yy011XnkyCAsrfIdREiVuM8EfMOQRhV3fWkNDhyfmA
	 KRw9+EvyI5T32WU25FcNPkR9mK+nxfklFyveF0bUO5uHTjybnefhAHwEL8C+bbLB6Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:Organization:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-PPP-Message-ID:X-NC-CID;
	bh=GJHMmONmkUS9WLhL6P9gHRKL/EM2kiZwU0+jlp4jJIg=;
	b=h6H1tdOKbqf5dbBURX1RaoR9JcUIIchimdMoMZHS2FM/Z72sgG5WcD/RvHHGaYehUjZ8
	 89FATDmNzhj6iGiFs1eLO9vSbOHpGUvTQEMfnnQV9Z3BtSkL1/7WWOQfS6hPSdeemnkR9
	 EcyriLDAQ2dU5HarQYGzsvBk9zr3cegmFQOPw/EfKhYqO+SO/5Y/Xjutu3WETBOUzlS9V
	 0zberYEDFTCzuQ1DWBb/v8vH5FyihyH1KpXEcJF/kzw3B2KmfSVjqHMNs/a0iAbfpJwuw
	 Ph4X0gtoiXkVHmz5CqaCFk4UdmzEG1JtnUG9g2Yg+uMMsSMSa/4fmz4cQfPMU0FoaHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=colorcube.de;
	spf=pass smtp.mailfrom=colorcube.de;
	dkim=pass header.d=colorcube.de header.i=@colorcube.de header.a=rsa-sha256 header.s=key2 header.b=k2G4+azR;
	arc=none smtp.remote-ip=188.68.61.103
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.61.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3333606A32D;
	Wed,  9 Dec 2026 15:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3333606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=colorcube.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=colorcube.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=colorcube.de header.i=@colorcube.de header.a=rsa-sha256 header.s=key2 header.b=k2G4+azR
Received: from mors-relay-8403.netcup.net (localhost [127.0.0.1])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jl0hY3r76z8dgn;
	Wed,  9 Dec 2026 16:52:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=colorcube.de; s=key2;
	t=1796831533; bh=ye8N25zJXHPHgONExsMGgi2PtaPqjpH156Ej/wABc80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=k2G4+azRbbHjI+E2C6VaSAJtDMDbnSHdcF7o2JJ7wfcD1blPiys64LdRvW81QSo3W
	 4Mhrgb8CB/sutvASqlx+Wv/MAKREC+f8/+fkJz/LO0Ip/5/hryiph6WXWs/+bKaXNo
	 on+3Jae3t787n2cXhTSqrGiy+w4I/OEXjJGji4fsYBRFgDgs58+nmbkbqnfgTxfiNp
	 I0UHM7MGkOXSdt/HTqRV20UXZqZRiHZYxquSYFh8bje3ajvLaPnsT6zilg82X4QTYQ
	 VDJQr2QL5IOkSz/GwkU6VZwPTLxEBpoBgMyfGCE5YIALwsxSs8pjWJEqBx70xa4TK3
	 PGkbL7JWokYQA==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8403.netcup.net (Postfix) with ESMTPS id 4jl0hY36h5z8dbH;
	Wed,  9 Dec 2026 16:52:13 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.898
X-Spam-Level: 
Received: from mxe8c3.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jl0hP0Gggz8vLW;
	Wed,  9 Dec 2026 16:52:05 +0100 (CET)
Received: from eiron.localnet (unknown [IPv6:2001:9e8:6c68:fb00:496f:4b68:85f8:b96b])
	by mxe8c3.netcup.net (Postfix) with ESMTPSA id 706931C64E0;
	Wed,  9 Dec 2026 16:51:14 +0100 (CET)
Authentication-Results: mxe8c3;
        spf=pass (sender IP is 2001:9e8:6c68:fb00:496f:4b68:85f8:b96b) smtp.mailfrom=rf@colorcube.de smtp.helo=eiron.localnet
Received-SPF: pass (mxe8c3: connection is authenticated)
From: =?UTF-8?B?UmVuw6k=?= Fritz <rf@colorcube.de>
To: Ilpo =?UTF-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org
Cc: Fuwei Xie <12313607@mail.sustech.edu.cn>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Eren =?UTF-8?B?w5Z6ZW4=?= <erenozen@protonmail.com>,
 Zheng Shuyang <yhshzh0@gmail.com>, Fuwei Xie <12313607@mail.sustech.edu.cn>
Subject: 
 Re: [PATCH v5 0/3] platform/x86: huawei-wmi: expose native firmware power
 profiles
Date: Wed, 09 Dec 2026 16:51:12 +0100
Message-ID: <EXdzov-6TNKTInoS2KjQ8Q@colorcube.de>
Organization: Colorcube
In-Reply-To: 
 <C155DF63B372E25F+20261201144116.357623-1-12313607@mail.sustech.edu.cn>
References: 
 <C155DF63B372E25F+20261201144116.357623-1-12313607@mail.sustech.edu.cn>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-PPP-Message-ID: <179683147479.1907268.884365685504161351@mxe8c3.netcup.net>
X-NC-CID: fDt76LBI6/377nteklA4Gho6baf+to/+oHepI0wHag==

Hi Fuwei,

I tested v5 on a HONOR MagicBook Pro 14 2025 (FMB-P, global unit,
Core Ultra 9 285H, BIOS 1.13), Fedora 45, kernel 7.3.6. The series was
applied unchanged to v7.3 drivers/platform/x86/huawei-wmi.c and built
out of tree with W=3D1 (no warnings), together with a small FMB-P hotkey
keymap addition.

=2D platform_profile_choices is "balanced performance"
=2D writing the profile switches the EC between Smart Mode and High
  Performance (\GTUB confirms it, PL1 65 -> 75 W)
=2D Fn+P updates platform_profile, and tuned-ppd / the KDE power applet
  follow it
=2D unplugging AC drops back to balanced; Fn+P on battery is refused and
  the profile stays balanced
=2D charge_control_thresholds are unaffected

Tested-by: Ren=C3=A9 Fritz <rf@colorcube.de>

One note on patch 2/3: the debugfs "call" output changes from the ACPI
object dump (two buffers) to the raw reply as one flat buffer. debugfs
is not ABI, but a userspace helper for this laptop parses it
(honor-fmbp-perf by Zheng Shuyang, in Cc), so this is just a heads-up.
It is easy to handle on that side.

Thanks for working on this!

Ren=C3=A9


> Hi Ilpo, Hans, Armin, Eren and Zheng,
>=20
> I am truly sorry for the v4 series. It was badly split: 1/5 cleaned up
> code that 3/5 replaced, and 2/5 introduced an intermediate
> platform-device path that 5/5 removed. I wasted your time reviewing
> code that did not survive, and Armin was asked about a design that was
> already gone by the end of the series. I should have caught this before
> posting; that was my mistake, and I am sorry.
>=20
> Armin, the v4 pdev question is moot: the final v4 tree already had no
> legacy_pdev, and the new three-patch repack has no such intermediate
> state in any commit. No need to look at it anymore.
>=20
> This is v5. It exposes the firmware's balanced and performance modes
> through platform_profile, binds the WMI method, hotkey and optional
> key-data devices, and keeps the existing platform sysfs paths.
>=20
> 1. What changed since v4
>=20
>    I fixed the order in this repack: hotkeys first, the HWMI method and
>    sized interface second, and platform_profile last. Each commit is a
>    coherent step.
>=20
>    - The old decoder cleanup is not a separate patch. The sized
>      interface patch replaces that code directly.
>    - The method patch uses wmidev_invoke_method(), names the result
>      data size, the battery threshold pair and the Fn Lock wire values,
>      and keeps each reply for one attempt.
>    - Profile event handling is added after the hotkey path, in
>      input_notify, instead of adding a temporary hook to process_key.
>=20
> 2. Base and related change
>=20
>    This is based on c339f4010dea. Eren's charge-mode series also changes
>    the battery helpers; I will rebase after that fix lands, as discussed
>    in the charge-mode thread.
>=20
> 3. AI assistance
>=20
>    OpenAI Codex helped me with the code and drafting.
>=20
> Thanks,
> Fuwei
>=20
> Fuwei Xie (3):
>   platform/x86: huawei-wmi: bind hotkeys and key data on the WMI bus
>   platform/x86: huawei-wmi: use the bound HWMI device for laptop
>     controls
>   platform/x86: huawei-wmi: expose native firmware power profiles
>=20
>  drivers/platform/x86/Kconfig      |   1 +
>  drivers/platform/x86/huawei-wmi.c | 804 ++++++++++++++++++------------
>  2 files changed, 488 insertions(+), 317 deletions(-)
>=20
>=20
> base-commit: c339f4010dea8b0d754f84ace70cd1b089878ef8
>=20



