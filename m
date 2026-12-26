Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280211;
	b=pcm+F1YR7CaXhQ8KzlRhfTrKlM0iz6Ikiv+Cmf3f+v3Y3Wef+PZ+p5ilOJWsOA2/nnwh
	 SPAqvpAnoxokGtRImzVO/Cm078+A5BEP/7e1AB/E02r9+j5spW73KyqTIj1Eo73fUPEZ2
	 C0az3outR5HPyGf4hJ4gZT9b6EYzt/D04N7LkL46t8ljkxP/MZDqGV2l4pvuvUbKoaD3h
	 q2MkEx+WK1SCkjHZTJTQ/YiZPt8ccpS/C/gyy/rF6EDPUKhNwZo9GFKk+7B458/eQ2qHt
	 vAduf5xAh+TtFsR4VX4inLuJGdW6M4p53XKIwKJEbqyJ/ffygFbAyvDw8/A3SuOBGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280211;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Cc:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=g5H7cxpdxlUtFNjI/lxm8GdKZYS5M5efQOvNpU3OS8w=;
	b=xRaN8Vtm1KE6RUCjwsosL+lMzb2mfPXyfr0S/neY6xstluaKEbS7cnkGLYE3XJh/MF17
	 R277DkZ7s3pAHZpN4EZnXJnAfYZTI0DgLExvWPy6ioOP6hdXFPrPiIHioaItPkOr8jlJV
	 d9dWgrGLaSfvdO57fvBOGueHHkmxGYRyS3gG3OOuidTEqK1jPsHOOjaggoYrTJSKe3xHe
	 9xtkyUNqnscjeAxi79XnMuOUth0+MBBBHE4AE1YwuSlnGMYRMEZZkyfTrhhw0jcN2ErJ1
	 bP3/y/JlsaV8NzNxGnd4Hdv70+9p0LdNBCLYF5t2CC3cgzCaGgKt3b43P/HYkGPhR1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6Q9QOTj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E000F606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 10:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6Q9QOTj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B203F1F000D9;
	Sat, 26 Dec 2026 10:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798280210;
	bh=g5H7cxpdxlUtFNjI/lxm8GdKZYS5M5efQOvNpU3OS8w=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=k6Q9QOTjR5UB5mBd/kty7+cCZw69KDod/lTRoWYq8Rtr+jUSBvRhuR8dJdDt3pxgU
	 189DXmFuN9Xf9AVxHO4DIIMhQuOQNsFfFwjtyqSj0IHGe6Rd7J5zaNthY/fvYXGAEX
	 mz108NPBgc7U0cmoY3YYdSXVrtsJQNiD86XLkbLBfqrfICYLwxsFhMuF+BcJ1PLVep
	 oR/9NGLgVRcwzTvET6KD9PLZ7LKd03h1ExA9PolvdVUGsQjdVkJACtueFJSZh7cGu3
	 Coeh5E8IsclitRv4ahDGd+NKY2bDDCeYKts0Qs3sXfz0FXgSV8WrSpezF5MZPB9mwZ
	 1qAQJqOnEw4fg==
Message-ID: <efc302fd-e458-42a3-868d-ef6845f8989e@kernel.org>
Date: Sat, 26 Dec 2026 11:16:47 +0100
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
Subject: Re: Fwd: HTML message rejected: [PATCH RFC] platform/x86: acer-dchu:
 add A715-79G RGB LED driver
To: royalrishiraj123@gmail.com, ilpo.jarvinen@linux.intel.com
References: <16661c6b526d5a9fa7ccb3ad85f7f210@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
Cc: "platform-driver-x86@vger.kernel.org"
 <platform-driver-x86@vger.kernel.org>
In-Reply-To: <16661c6b526d5a9fa7ccb3ad85f7f210@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On 25-Dec-26 09:32, royalrishiraj123@gmail.com wrote:
> Add an experimental, RGB-only platform driver for the Acer Aspire A715-79G using the ACPI CLV0001 (|\_SB.DCHU|) |_DSM| interface (GUID |93f224e4-fbdc-4bbf-add6-db71bdc0afad|). The driver exposes a standard Linux multicolor LED device named |rgb:kbd_backlight|.
> This laptop provides its keyboard RGB interface through the CLV0001 DCHU ACPI device rather than the WMI GUIDs handled by |acer-wmi.c|. Therefore, this RFC proposes a small standalone driver for review instead of extending |acer-wmi|.
> Confirmed findings from static DSDT/SSDT AML analysis of BIOS version 1.07.06RAC1:

Please resend this as a plan text-email to <platform-driver-x86@vger.kernel.org>
with Ilpo and me in the Cc.

Ideally try using "git send-email" to sen the patch that makes sure that all
formatting is preserved properly.

Regards,

Hans



> 
>   * Device |\_SB.DCHU| has |_HID| "CLV0001", |_UID| 1, and |_STA| returns |0x0F| on the audited host. No SSDT table references DCHU, CLV0001, or this GUID.
>   * |\_SB.DCHU._DSM| matches GUID |93f224e4-fbdc-4bbf-add6-db71bdc0afad| and ignores Arg1 (revision).
>   * |_DSM| omits |Case (0x00)|: function 0 falls through and returns integer |0x80000002| instead of a capability bitmap buffer.
>   * Function |0x67| is present and dispatches to SCMD. SCMD reads |Arg3[0]| as a Buffer and extracts bits 0..31 using |CreateField(ARGP, Zero, 0x20, BINT)| (little-endian in ASL). Therefore, the driver passes a 4-byte |__le32| ACPI_TYPE_BUFFER inside a one-element ACPI_TYPE_PACKAGE.
>   * SCMD unconditionally returns integer |0x67|, even if |^^PC00.LPCB.EC.ECOK| is 0 or ECMD skips execution internally (FLSH != 0 or mutex timeout). Checking |ret_val == 0x67| confirms AML dispatch only, not successful EC execution.
>   * Subcommand payloads observed in AML:
>       o |0xE007F001| / |0xE0003001| -> EC |{0x03, 0x00, 0xC4, 0x0C, 0x3F|0x20, ...}|
>       o |0xF4000000 | brightness| -> EC |{0x05, 0x00, 0xCA, 0x06, val, 0, 0, 0}|
>       o |0xF0000000 | packed| -> EC |{0x05, 0x00, 0xCA, 0x03, b, r, g, 0}|
> 
> Design highlights:
> 
>   * Uses |devm_led_classdev_multicolor_register()| and registers |devm_add_action_or_reset()| to disable the backlight if probe fails or the device is unbound.
>   * Uses |DMI_EXACT_MATCH()| for both the driver DMI gate and the narrow function-0 bypass quirk. All five audited DMI fields must match exactly: SYS_VENDOR, PRODUCT_NAME, BOARD_NAME, BIOS_VENDOR, and BIOS_VERSION.
>   * Rejects |_DSM| fallback error values by requiring |ret_val == (u32)func|, while documenting that this confirms AML dispatch only.
>   * Clamps brightness and sub-LED intensity to 0..255.
>   * Serializes |_DSM| evaluations and state mutations under a single mutex, with |lockdep_assert_held()| in internal locked helpers.
>   * Intentionally excludes fan monitoring/control, FlexiKey, FlexiCharger, custom |/dev| nodes, custom IOCTLs, and direct EC access.
> 
> Testing status — hardware testing has NOT been performed:
> 
>   * Physical hardware testing has not been performed.
>   * This unsigned out-of-tree module has not been loaded on the host, which currently runs with Secure Boot enabled and only distribution/vendor keys enrolled.
>   * The following runtime behaviors remain UNVERIFIED pending future hardware testing:
>       o Physical RGB LED output and actual color response.
>       o BGR channel ordering and inherited one-zone scaling (180/255, 200/255).
>       o Brightness-zero behavior: setting brightness to 0 and then writing a color issues two independent EC commands (|0xCA 0x06 0|, followed by |0xCA 0x03 b r g|). Whether the EC firmware keeps the LEDs off or re-enables them is unknown.
>       o EC execution stability, runtime ECOK state, and suspend/resume behavior.
>   * Verified statically only: a previous isolated kernel module build against Fedora 45 kernel |7.3.9-300.fc45.x86_64| completed with 0 errors and 0 warnings. |checkpatch.pl| was also run.
> 
> MAINTAINERS note:
> A MAINTAINERS entry is intentionally deferred until maintainers confirm the driver's placement and designated maintainer identity.
> Feedback requested:
> 
>  1. Should this remain a standalone driver, or should it use a shared Clevo/Insyde DCHU helper?
>  2. What is the preferred approach for handling the missing |_DSM| function-0 bitmap quirk?
>  3. After runtime testing, should the brightness-zero path skip the subsequent color-write command?
> 
> Signed-off-by: Rishi royalrishiraj123@gmail.com <mailto:royalrishiraj123@gmail.com>
> 
> drivers/platform/x86/Kconfig | 13 ++
> drivers/platform/x86/Makefile | 1 +
> drivers/platform/x86/acer-dchu.c | 386 +++++++++++++++++++++++++++++++
> 3 files changed, 400 insertions(+)
> create mode 100644 drivers/platform/x86/acer-dchu.c
> [The complete patch diff follows unchanged.]
> 
> ---------- Forwarded message ----------
> From: platform-driver-x86+owner@vger.kernel.org
> Date: Fri, 25 Dec 2026 at 13:56
> Subject: HTML message rejected: [PATCH RFC] platform/x86: acer-dchu: add A715-79G RGB LED driver
> To: royalrishiraj123@gmail.com
> 
> Greetings!
> 
> This is the mlmmj program managing the
> <platform-driver-x86@vger.kernel.org> mailing list.
> 
> Your message to <platform-driver-x86@vger.kernel.org> was not delivered to
> the list because it contained a HTML part. Only text/plain messages are
> allowed on this list.
> 
> Please configure your mail client to only send plain text mail.
> 
> For your reference, the rejected message follows below.

