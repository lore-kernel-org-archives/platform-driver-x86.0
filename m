Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457070;
	b=1/JkOqKGNnRHt5gtzJcgQh421noy8OpOiRzNLDxM9ENuDW8/g5ZDLzUlY+/VH2HlnfkM
	 4emDHUZJ2ZRcmQPCDUFIuAtQqf6ToFWzIbcHPavjXjCuCJRymJ4UkZjTTEmTJI0rwIGX+
	 NB+aku68MSW6hTRW2n/NoGx1mobySzO3FAca2LTxLfCnmUZDATpayqMx4pMfE5gRePINq
	 ZjpMtYUbpNz9FOsEqjaZtK+YSkfaLYguC3Wk+yLsH+kepCRyXYtKaEOPW5PnE07X4y0H7
	 m1xKXGIBG4B4hyxw8VsgXo6sxzGm263oEziPzmHNHD0w66t9VLjo/aAJKzGkgkezmIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457070;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kIbDYLRC73yZmPLNZP0nNUzDkNP+5Rfml6RUTG6SHKc=;
	b=0J6OfGcFzED9cwilfWZ6ZMqQK53Dg2oh4hYoCZ2RGVzNPI71SOv6AEWqgyhA+yYM5vHY
	 /yTrEVCP89QHOvI6cmUysWDzGELFcPt177/AqLFmKCHj7C7tP8QX5zGQ0MM7xVCx+/704
	 lIOjZX8gUzokFnPmkocdKVqdLJmVnH+du+ialaN6LyzPY7zrHJ/H7YftGoDv32/u0iZ/7
	 r8a7QlWo0wtjP/UiliiUg+mC1PdASQuJOwFOlsewd8vK20hEqsn2nAObvY1bLc7x9Hxs4
	 69Wvo1wyOdD6PaY5LtxOgi14OOes+1xrNPORitEULuqedarMDgMUO3CeCB4PhhnKNcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KVYZmw4F;
	arc=none smtp.remote-ip=91.218.175.30
Received: from out-30.mta0.migadu.com (out-30.mta0.migadu.com [91.218.175.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B13606A31F
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 11:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B13606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KVYZmw4F
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5llRh7hiluYxZH3EPmK9kwJ03iuH1Z4Zdpi3HF8Vffg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798457066; v=1; x=1799061866;
 b=KVYZmw4F6ymvSRJ3OP/dQyBae3Yr683dbJu9ldb48v1dJjYHzV/vy/0eE9rzmxkwFmYAy4t7
 TTgcgxBv9n8kQrSXV7SZJdASWA2Mm2Ockldeat7HCQxFO3yHiJiadnHwCcaEvTOQO0YTaIg+NW7
 d4k2lVqYuw/hGOJBPcq+H8/E=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a43b1f5f684989a8;
	Mon, 28 Dec 2026 11:24:26 +0000
X-Mizu-Trace-ID: a43b1f5f684989a8
X-Migadu-Flow: FLOW_OUT
From: Marco Giunta <marco.giunta@linux.dev>
To: hansg@kernel.org
Cc: guanlan@awinic.com,
	ilpo.jarvinen@linux.intel.com,
	marco_giunta@outlook.it,
	marco.giunta@linux.dev,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v2] platform/x86: serial-multi-instantiate: Do not request IRQ for AW88399
Date: Mon, 28 Dec 2026 12:23:45 +0100
Message-ID: <20261228112345.42295-1-marco.giunta@linux.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <75113c87-6d9f-40b5-bf28-5fa82a5638a3@kernel.org>
References: <75113c87-6d9f-40b5-bf28-5fa82a5638a3@kernel.org>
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

Hi all,

Privately, Tao sent me more details about this problem. Apparently, this
laptop does have a GpioInt node, but due to a bug in older BIOS revisions,
IRQ resolution wouldn't work. Here is an excerpt from Tao's emails,
overriding a former plan for a v3:

> We have found the root cause together with the BIOS team: the GPIO
> pad numbers in the _CRS of the amplifier ACPI node were wrong. The
> interrupt and reset GPIOs were declared with pad numbers 0x001E /
> 0x001D, while the actual pads wired on this board are 0x0006 /
> 0x0005. That is why acpi_dev_gpio_irq_get() could not resolve the
> interrupt on this machine.
>
> The BIOS has been corrected. With the fixed BIOS, IRQ_RESOURCE_AUTO
> resolves the GPIO interrupt fine, both amplifiers are instantiated
> and speaker playback works with an unmodified kernel.
>
> For reference, the corrected GPIO resources in the BIOS ASL:
>
> Device (AMP1)
> {
>     Name (_HID, "AWDZ8399")
>     Name (_CID, "AWDZ8399")
>     Name (_DDN, "Awinic AWDZ8399 Smartpa")
>     Name (_UID, 1)
>
>     Method (_STA)
>     {
>         Return (0xF)
>     }
>
>     Method (_SUB)
>     {
>         Return ("17AA380A")
>     }
>
>     Method (_CRS, 0, NotSerialized)
>     {
>         Name (RBUF, ResourceTemplate ()
>         {
>             I2CSerialBusV2 (0x0034, ControllerInitiated, 0x00061A80,
>                 AddressingMode7Bit, "\\_SB.PC00.I2C0",
>                 0x00, ResourceConsumer, , )
>             I2CSerialBusV2 (0x0035, ControllerInitiated, 0x00061A80,
>                 AddressingMode7Bit, "\\_SB.PC00.I2C0",
>                 0x00, ResourceConsumer, , )
>             GpioInt (Edge, ActiveLow, Shared, PullUp, 0x0000,
>                 "\\_SB.GPI0", 0x00, ResourceConsumer, , )
>             {
>                 0x0006
>             }
>             GpioIo (Exclusive, PullUp, 0x0000, 0x0000, ,
>                 "\\_SB.GPI0", 0x00, ResourceConsumer, , )
>             {
>                 0x0005
>             }
>         })
>         Return (RBUF)
>     }
> }
>
> So no kernel change is needed after all. Please drop this patch;
> I will not send a v3 of it.

Sharing this here in case people wonder what happened to this patch.

Hans, would you still recommend going forward with an iteration of this
patch on the basis that a) AUTO|OPT doesn't break anything currently, and
b) that this would "future-proof" the driver in case further problematic
BIOS images show up later? Or do we worry about that only if/when such
a laptop is actually confirmed to exist?

Best regards,
Marco
