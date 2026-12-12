Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797060498;
	b=goV8Jmp7afZxk7u3F9+g2GXTSJALvKblLUqt3ZubnRn1B4shYIPLgUBEYksW29u56WRk
	 ohjyr+lDebEjpaDfUNUlEEtFXlaRZWxNPkyeR/NowjFKkfv3/GQAcMFiEYxEBN6rgTimU
	 lD7mUdsy294g3joAhbH/pN67+d4h/NL1Z6JfZX5jFLnP+v6js+QVBg6bvd7KYmkP2KTuX
	 u1x7WKyo1OjxRsicMxu1zsJ3lMLjl1d2T/Qky5VORRAgtstPbXNeXEBi+d/pOl6hZ4BNA
	 k033Vdys2c08kXJefXKroWv3I10UNPUp9WQ4peru02E6K41LgofH546lsUgK/saMJBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=e3YbR3wDfnma7gyD2eTlDfn15/J73l0/TEM5R0vqfd8=;
	b=vrmCLnWLsZ7yCY0a0jnofMnOk0yY+kHxc9xZrqsJEfWL2kdKhXIzg72cX08csEgCLqSD
	 4+bOa4C26PD00a821WArpUKJ8C6ud8QesY7Zx7tVIeGI8PdsxzjHx/4h/UYvqDe5RLmHV
	 HNFR8bn+uxt9Bry2pVeR+O01TdDCRcs7EUr/OmGzMboD2wk3PgNd9R9f6C7PwaHivmYhz
	 6A3aLrEBLFirQZomAvk9NclS2J0tW4SnPagmBOCF+GM04svncuVUKXQXG0eQBiylgL3pP
	 /q8v0+wNRiTG2IUpwcee7cOyXc+IzIpsdULgFn8EHbYgY5a+mH8sxkYkHB6pFZNfOiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tyQ2Ruxp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D33606A325
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 07:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D33606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tyQ2Ruxp
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso1190816e87.3
        for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 23:28:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797060496; cv=none;
        d=google.com; s=arc-20260327;
        b=d0aNOZaUP/u1EI7QZK1pa/6Tt13zmn1V66Ig0Lg4718TQSzAmoZqxl30w/L1RhAIAx
         q4qVy61x5p4UQmFCLS4QEjDzPup3OfUtcqVepxsuS34qklrbb4yV3TPqhjqk8+11s5HI
         ytENfrvZACSZ9QQW2/VO9YXKKnp6D3fsvOsgDjAlIcxwlfMjkgZnRf7fXGp8JG0CnkS4
         cfEl7/YmmrMHZ/7bEdVXvo1NvP/Ex6Erb7Db+25wmMfsp9Q6I83WKB7NRsnqbt3Qwt1P
         RchKz6UoqJ9k+p2McMON5ggfjBWor8MY8mDndaijUi9dLjUlsIxfX79Pxsp7swjnD+k3
         I/uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=e3YbR3wDfnma7gyD2eTlDfn15/J73l0/TEM5R0vqfd8=;
        fh=LAtpHtVR30q6rinFeyskR7Ff9QyURHB8q3bpp5R7hcA=;
        b=ohgUGk+QeYRRpAF/ARi1I1SU2K4Cv9shti5UZlT3pP1ewOXl1Tt70Gy9B7IFa5FuI1
         RJDGo5qZ8c9sA650hWlroQVfWCR4d5jqNjghUIPiHgpD291k9PWlIFOWk31zV8hwBVci
         /QRrOutfNYd+U6y538BvNFMzRpr0lViOk75zGudD8G1F3b1mj3yboRCsqCe7UmLysJgQ
         sAxSiGb9YGm6oCEBi8gGTdYM+BSDmxk5tltOdU8uE+UpEcNJ900djjPKGPqiac2ohwii
         /G1EQxlYAJNCr+23HKonVdQpsKsf5ldYsvj4igF5/aaYoHoBSrBItGH2ViIMcX0iXedx
         Kv7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060496; x=1797665296; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e3YbR3wDfnma7gyD2eTlDfn15/J73l0/TEM5R0vqfd8=;
        b=tyQ2RuxpD4b9a1oswvX76nPVBZD5jgsQR60y5BKF8ZMZ7VHSBUUrTyZKHx4WN1/ekl
         prvnULgws7y9IFki8J5Anz59K8IMhGxUy94zkqEtU4elgMo4IIIeLpWBzhDeBIUWPABm
         tkPBnHOUqFx/WzxUQKQeLsKl/b6ZtUu8m80OfIf06KmK1jgPyWazznCwMcJVtxK5GZom
         0VM3iX25Fw7bokU1qgKDOKq/lFKFuZaK/lVJCICYHPfrIOH7QKjg4+JfuGlfEU5gCXxa
         NSGg9QMWLmgjAZjJ27JaBbpvVF6Q6ucgsslcWFpb3q1mK/j6QB3Lfm/Un/QYA+HQxia2
         a2EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060496; x=1797665296;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e3YbR3wDfnma7gyD2eTlDfn15/J73l0/TEM5R0vqfd8=;
        b=QX2ovBQf5WKq0lmpJg1OL+qzkYADMN2PfAnfPvVkKeGKOR55YnZZ9tI9PLhWjJky9S
         +CsSTslvA4ougjRim58u4IItkK8G8AcfZAdN+2M9BedNdLFOwz/DQB1eY4iy9HNVb1L4
         +v/r6YqjE/GrxRTBBY47D18LpawASF2EX5pEUXa4pZ99DFFuNVI6lvx5fx3niupwwPwV
         aLZ/eggveylBqNWP9GPZTZYMC3xNKZWiQ7s8o/YTOeJ0QkXT2SMoZ33zOmPaWqyvYllU
         o4Gujvs+NSXMnjS7n+mFnjDAjQljYb0kQF90RnxygyPWrZ1YQvYGwlt5g1E/hcgtrnb/
         BiAg==
X-Gm-Message-State: AB4q+uFid9hwZqnkpqdIpzr5fyu5lW7ttn8U97SzR1w9AC01clICt7fI
	1y08Y8TKjL1rHLfo4PVmCIfoo7wLAD3/7bGYquWJbobgNLCnuauKP01VCa1s8nllAu5aSnti8iz
	y9Ibv7LnNxaFLoxTl8ULr3aa2x5jvQYFnCZSDj4xxkw==
X-Gm-Gg: AZFdTZdI/tAJpXPrNOrvrjzTU61eqQnKfHzNQoSdamQVZE6MNOfY6m/WjeTz9wYbZpi
	Ee+PmJn/ZETci0woC6KP2q+SH27ILBBGdNvj5KR2oHO5Y1eCtT6v9K0O5QnzMTkZqCN0ZpeTOtb
	x8mDzx14AFijZqw/G1YNQud13M8t+DbMPIi54pHsahGs95ZIQVQc5EvcugSOQj7//YgMCnZPd0k
	bVu0Wuo6HU0NwjINsI5oSvw6tmBgt7K/fUHqEil+N3fcd4WyeHJzes4XOYVDZ0cX1Dp4in39Ezo
	pgtJotmCylAqJReTur6QnXzTGEFOMEIIr2KnWLa7OsNJhEsqt/WpuJnYk6WvhImr9++HusTEQ1j
	QuwiCVChGKlxLWsqDI3/aIUGC8ltGcQ0344kiKBdYjDalpx7fdlhxrG16zgY=
X-Received: by 2002:a05:6512:2507:b0:5c1:5c55:2d38 with SMTP id
 2adb3069b0e04-5c51891f69fmr66571e87.25.1797060496137; Fri, 11 Dec 2026
 23:28:16 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?0JDQu9C10LrRgdC10Lk=?= <korn3r@gmail.com>
Date: Sat, 12 Dec 2026 10:28:05 +0300
X-Gm-Features: Aa3M54q_HqV5rrYxfxeqYbv067EnYcQIhRSH1Zy0_N-SZjiMHOFc51yf9zAwXuE
Message-ID: <CADnoEWT9myZ2Jexn_EZbApYnJSmCWJ2etnXPUxOSwq9BZPFNjw@mail.gmail.com>
Subject: [PATCH] platform/x86: intel/pmc: Set substate requirements fops for TGL
To: platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Greetings.

While trying to do research related to acpi on my laptop, i found out
that for some reason /sys/kernel/debug/pmc_core/substate_residencies
is empty despite everything else related to low-power modes seemed to
be fine.
Im not an expert in anything, so im not able to actually check if its
a mistake, or there was a specific reason not no enable this in tgl.c
My cpu is actually rpl-u, but it uses tgl.c

i actually dont know what im doing, but after applying this patch
substate_requirements is not empty anymore.
Everything below this line is absolute AI slop.

The TGL PMC device definitions do not initialize the sub_req_show
callback, although tgl_core_init() retrieves the low-power mode
requirement registers through ACPI _DSM.

As a result, debugfs creates the substate_requirements file with
NULL file operations, making it appear empty.

Assign the existing pmc_core_substate_req_regs_fops handler to
both TGL PMC device definitions.

Signed-off-by: Local ACPI research

---
 drivers/platform/x86/intel/pmc/tgl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/intel/pmc/tgl.c
b/drivers/platform/x86/intel/pmc/tgl.c
--- a/drivers/platform/x86/intel/pmc/tgl.c
+++ b/drivers/platform/x86/intel/pmc/tgl.c
@@ -300,12 +300,14 @@ struct pmc_dev_info tgl_l_pmc_dev = {
  .map = &tgl_reg_map,
+ .sub_req_show = &pmc_core_substate_req_regs_fops,
  .suspend = cnl_suspend,
  .resume = cnl_resume,
  .init = tgl_core_init,
 };

 struct pmc_dev_info tgl_pmc_dev = {
  .map = &tgl_h_reg_map,
+ .sub_req_show = &pmc_core_substate_req_regs_fops,
  .suspend = cnl_suspend,
  .resume = cnl_resume,
  .init = tgl_core_init,
 };
