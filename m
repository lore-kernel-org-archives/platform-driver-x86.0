Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732785;
	b=PQAp9fx4BiskAtHW/qk4XXZHDV9XT+KY8Rz+8dXk5sobWR4LQYAdHR1oz54F2zJsuXbe
	 XmxUaJODErdiYZPBJ7h3fD845I4jKRyc0EQsakA0S0qfY5ktXsavQ7xT6NN5d1jPPxYoD
	 Gs4e3mLh3r1MhbagJcgO0tSqcZJRt5iqQIlBngzXXCdwqvtWR4YyZUxEqv+NA4rGMf4NJ
	 jfDteeU1b2RT8S/dHeg2k6LF2LiZwk+0PriUyMKCF7O6liwXJfb/ODB16S7mryjA8r6ev
	 LIPBp34C0RrO0KW9ISx3ZSzs9fqjlB2JOqgV0ISOYhFLjWxWwmesF2EByNDrUVckBEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732785;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VN8py3FXFRubutVyr7kEdkFeRGmVeXQCHH6MXbcJa8w=;
	b=GImWYvxE+aisyv/7dL1b7hAvZdg/2tP7vQmT9GtrTUdd/LiuUAm6SWaDr8C32/QPPbSm
	 YuPnBBwj+k//kYDa2F6nc5mqFSnT+5Fp/JOTN/Bx3fFujjXzNDPf0IE5GP9imAh3tGZo7
	 ELBmAagEWEy6INamPXqytWZJHYq5ldoNjIY+U1XaRzrUbKA2yKmFa0yexG4WTR4rJcfCJ
	 BL/awxOudPs1uD03tX7XvP6Lm8DSwnsWquznvPveF45SFHQYzYyKrsk9r27wjElXAqgVm
	 +/V/TlDb+sGPpWQ/CK7H/8TlJSb71Dxyv5xiiJ9INNvzLvhD4JD91gtKz9qOFyNZ3Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNGjhQyu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBB7606A32D;
	Tue,  8 Dec 2026 12:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNGjhQyu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66AF41F00A11;
	Tue,  8 Dec 2026 12:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732785;
	bh=VN8py3FXFRubutVyr7kEdkFeRGmVeXQCHH6MXbcJa8w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lNGjhQyuZH+KrSgvTjTEiH1RZuDtUEkXGW2kiwpIb5GI4a/vwEx/Jv0h0tOvdQ+wY
	 3yYVS9yH9JZ54OMC9v5E02RWYkazjLD8R4Yq7HTwpWSYApoCWXkgidtr3ucmYOOC46
	 S0/jIkZhC1L24ePEC3mBY8qAj2Ek/dWiYfCgEISZLFkW9Iq7oINUmWeaxFrHhC+vjG
	 lc+PBb03/UoAS9so9f7rT9ypcEWfvGPFNCX/MJc6la0g89qBdXIzvh3XHEbqcWBjUh
	 YmOpGEIn/n9oB96h33MMrJqxWdxw2coDpqhLCQmWbKs8nZZk5PKgQRJXxXupo1Iz/8
	 YMvPeweuv66qA==
Date: Tue, 8 Dec 2026 12:26:22 +0000
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Xi Pardee <xi.pardee@linux.intel.com>
Cc: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
	tfiga@chromium.org
Subject: Re: [PATCH v4 2/3] platform/x86/intel/pmc: Support disabling ACPI PM
 timer during suspend
Message-ID: <axf3boMKRlEYi3Bh@google.com>
References: <20261119030117.3943303-1-tzungbi@kernel.org>
 <20261119030117.3943303-3-tzungbi@kernel.org>
 <9f01ed76-9836-4312-a415-b277ad8890c7@linux.intel.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9f01ed76-9836-4312-a415-b277ad8890c7@linux.intel.com>

On Mon, Dec 07, 2026 at 04:51:48PM -0800, Xi Pardee wrote:
> > @@ -1994,6 +2032,11 @@ static int pmc_core_probe(struct platform_device *pdev)
> >   static void pmc_core_remove(struct platform_device *pdev)
> >   {
> >   	struct pmc_dev *pmcdev = platform_get_drvdata(pdev);
> > +
> > +	if (IS_ENABLED(CONFIG_X86_PM_TIMER) &&
> > +	    pmcdev->pmcs[PMC_IDX_MAIN]->map->acpi_pm_tmr_ctl_offset)
> > +		acpi_pmtmr_unregister_suspend_resume_callback();
> > +
> 
> Could you please add a check to the pointer before dereference
> pmcs[PMC_IDX_MAIN]? Thanks!

Ack, fixed in v5[1].

[1] https://lore.kernel.org/all/20261208122218.1180301-3-tzungbi@kernel.org
