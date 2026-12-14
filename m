Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276327;
	b=Z/TImg9rvLd3s3eCe0QSwrry6tJNkdqp7ZoSSJ5IptItkatt6oAG233eNk4a03nE713s
	 36HsNfX96AWk0EvNcn2wxuUlD76diW1X+gGuIwJLsRK63GBRG8btwJmJiaWDnXMayN2Bo
	 BtWKihjyYGjckIgOMhEWOmuIN5rs9DBNX01bvIRYPJ3GxPLuR4tgq7x0q/p5Ad4qBbv50
	 kCho9Upzw8Qf2oAFc+yH3ksU3UNtoht1kWvAtTFF14OryAm/kokGLS8D+ZUTdhzCQ6Kpz
	 mZ+f2/FiJs7YBbrY6+RP+mwg3VAr46DF8ITBJb7TsMLIvARvXyoGwGACL9OD0RmEKWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276327;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PI+e6kG/hflP6mtwstxOrsOn/r5x9lOttRgMN5svVFU=;
	b=vDqnCfePaj+/RCj6hgwBo4WD/Qo51NeJcg5qs6M1KozBOUpjZLuJh3BqpcfPO9gw6PcN
	 d7VQpgiexKQVxljBSxBRuieMPJze/2wl+vjx7y+8pURleX/QAiE/jJUx7AByDGNA6yCKp
	 95p1QK/9VcbNFuopI0UPKu1iYOqCxOo0NEUQgfXRvfLH8NtQJgeI+lYLs6BWCWeW4cwvv
	 i+fl1fUvm5s0PrpIAvMNRQE3lnxzfpUvKUmORh/Pd7aHWQzA12M15KLDkokhpQASCgVF/
	 M8/6G0qFkTXsw/NcjVckWnrwq/xjJCWUaLWlcoImwEF2H+DGrO8l/8ETnTFj5v9eu6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjJ6taVM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF6F606A31D;
	Mon, 14 Dec 2026 19:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjJ6taVM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE841F01564;
	Mon, 14 Dec 2026 19:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797276326;
	bh=PI+e6kG/hflP6mtwstxOrsOn/r5x9lOttRgMN5svVFU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UjJ6taVMlsJmii8wdbX9wmgQ9rPzSr8Tzx8jbZvrNYZsN3RF4CfdVB2YiZkSRsnu+
	 P4mmCJQiatV37DMherc43FJIwTfSvnAKlnzKaUL/JXjKWYmxvzOrhhA1d3koRH/IB3
	 KjFhjOqFg4GCprYTyYGTuTtgy9aDOmk048stVK3C94ifagaeL37vmFOcJr7GwbcNAP
	 dICYw2rQRZoU6JkP63kwhm5eyEZFbYK8MO8sAC20/Yx/JDJ+r/4NkK4zsXU+DbD+9b
	 78QJWJWoJD6MDw41iao+DDPvaSlzv2LAq/94mFi5WKB8bVSQIbAvcXaBLO9Wq62Xop
	 0wCpDrQCge4xw==
Message-ID: <44f92269-fc38-44d7-91f2-045e72852953@kernel.org>
Date: Mon, 14 Dec 2026 20:25:23 +0100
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
Subject: Re: [RFC PATCH 0/1] platform/x86: nvidia-wmi-ec-backlight: Support HP
 OMEN hybrid backlight via CBL1 quirk
To: Ivan Sharavuev <shriwand@gmail.com>, Daniel Dadap <ddadap@nvidia.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214191639.58031-1-shriwand@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261214191639.58031-1-shriwand@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ivan,

On 14-Dec-26 20:16, Ivan Sharavuev wrote:
> Hello,
> 
> This RFC proposes a quirk in nvidia-wmi-ec-backlight to address broken
> backlight control on recent HP gaming laptops (specifically tested on
> HP OMEN MAX 16-ah0097nr, board 8D41, BIOS VERSION: F.22 ).
> 
> Problem summary:
> On this platform with hybrid graphics (Intel Core Ultra 9 275HX + NVIDIA
> RTX 5080), acpi_video_get_backlight_type() properly selects
> acpi_backlight_nvidia_wmi_ec. However, calling WMI brightness SET methods
> has no visual effect.
> 
> Reverse-engineering the DSDT revealed that the OEM AML implementation of
> the LEDB / WMI method disregards the brightness value provided in the WMI
> input buffer. Instead, it unconditionally fetches the target brightness
> percentage from the Intel Graphics OpRegion Mailbox 2 field CBL1 (offset
> 0x208) before signaling the EC:
> 
>     // Simplified AML logic from DSDT:
>     Local0 = \_SB.PC00.GFX0.CBL1 & 0x7F
>     \_SB.PC00.EC0.ECPW = ... (derived from Local0)
> 
> Because neither i915/xe nor nvidia driver writes to CBL1 when display mux
> is in hybrid mode, the EC always sees stale or default brightness.

Right so the problem is that Windows deals with multiple backlight handlers
by simply calling them all. And likely also in a specific order so that
the Intel Graphics OpRegion Mailbox 2 field CBL1 gets set before the
nvidia WMI handler is called even though the Intel GPU is not controlling
the backlight at all.

I've been discussing a generic solution for all these bugs with Daniel
by copying what Windows does and just calling all backlight handlers
(but only on these laptops to avoid causing unexpected side effects
elsewhere).

See:

https://lore.kernel.org/platform-driver-x86/352e7d7f-637f-48c0-8764-260d9da0c788@kernel.org/
https://lore.kernel.org/all/b8b4fc94-6aae-4558-a4bb-13c26cae186f@oss.qualcomm.com/

I'm sorry but your current approach is just too hacky for my taste and
we really ought to fix this in a generic way as is clearly shown
by getting 2 fixes for bugs surrounding this in a short period.

Please coordinate with Daniel to see what you can do to help with
implementing the solution which I outlined in the second email
linked above.

Regards,

Hans






> 
> The DSDT method handling WMI Brightness (under WMNB / LEDB) shows:
> 
>     Method (LEDB, 2, Serialized)
>     {
>         // Arg0 = mode (1 = SET), Arg1 = brightness level from WMI buffer
>         // Notice that Arg1 is completely ignored here!
>         If ((Arg0 == One))
>         {
>             Local0 = (\_SB.PC00.GFX0.CBL1 & 0x7F)
>             If ((Local0 == Zero))
>             {
>                 \_SB.PC00.EC0.ECPW = 0x02   // Backlight completely off
>             }
>             Else
>             {
>                 // Scales CBL1 directly to PWM duty cycle
>                 \_SB.PC00.EC0.ECPW = (((Local0 * 0xFA) / 0x64) + 0x05)
>             }
>         }
>     }
> 
> Hardware behavior matrix across BIOS GPU switches:
> - Hybrid (MSHybrid):
>     acpi_video selects nvidia-wmi-ec-backlight.
>     intel_backlight and nvidia_0 are exposed by DRM/NVIDIA drivers but have
>     no physical connection to the panel PWM.
>     Only writes to CBL1 + WMI SET actually alter the display brightness.
> - Discrete (dGPU-only):
>     Display mux wires panel directly to RTX 5080.
>     acpi_video falls back to native; nvidia_0 works out-of-the-box.
>     WMI EC quirk does not bind (no Intel GPU at 00:02.0 or not selected).
> - UMA (iGPU-only):
>     Display mux wires panel to Intel Arc GPU.
>     intel_backlight works out-of-the-box; WMI EC driver does not bind.
> 
> Why nvidia-wmi-ec-backlight?
> We considered three architectures:
> 1. A vendor-specific driver in drivers/platform/x86/hp/ coupled with
>    video_detect quirks. However, in Discrete mode native nvidia_0 works,
>    and in UMA mode native intel_backlight works. Unconditional video_detect
>    quirks break discrete mode.
> 2. An i915/xe OpRegion helper export. This feels like cross-subsystem
>    overkill for what is fundamentally an OEM firmware bug.
> 3. Adding a targeted ~125-line quirk to nvidia-wmi-ec-backlight.c guarded by DMI
>    (HP / 8D41) and ASLS validation.
> 
> This patch implements option 3. Tested behaviors:
> - Brightness levels 0 to 100 tested (0 blanks backlight cleanly, 1-100 scale).
> - 3 consecutive s2idle suspend/resume cycles verified without brightness spike.
> - Verified in UMA, Discrete, and Hybrid BIOS graphics modes.
> - checkpatch.pl --strict passes with 0 errors and 0 warnings.
> 
> Questions for maintainers:
> 1. Is nvidia-wmi-ec-backlight.c considered an acceptable place for an
>    Intel OpRegion quirk, given that this driver is already the one selected
>    by acpi/video_detect for this specific hardware configuration?
> 2. Should the OpRegion mapping logic be abstracted into a helper if other
>    OEMs (e.g. newer Victus or Lenovo Legion models) exhibit the same AML pattern?
> 
> Looking forward to your feedback.
> 
> Ivan Sharavuev (1):
>   platform/x86: nvidia-wmi-ec-backlight: Add Intel OpRegion CBL1 quirk
>     for HP OMEN MAX 16
> 
>  .../platform/x86/nvidia-wmi-ec-backlight.c    | 161 ++++++++++++++++--
>  1 file changed, 143 insertions(+), 18 deletions(-)
> 

