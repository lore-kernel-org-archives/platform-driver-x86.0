Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168232;
	b=RrUfOmhBMsw5t+A/+26tjiU/2G9zrxML1EbQ9/LhMN9M7IG2N/f03WIjkPvHf46Q5X6A
	 viYRxkUbvlannWyyShgvLvQAJ5vH52lba8z0FrM3+3aalfIIQaDf/pd70bLz4UhKx4g7v
	 pdgoMibFQoErTbSDHmh6gfUJmfES7sguooUTh47V1XfgiYXbwTokPJZ2v8eX2Yao96xaN
	 dtu/P8W7GDu5gZFsvqkSauPBZyjsATH3blq8L6elb5USTcZ8Z3guasTn35/1jhKfgRxNA
	 vhikEpFsNsXjlhM16KftrUtPZrtkuzFCeq8/gExR4T2qzelA9HNXEU7T+5ZfPK/OlYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=nVKa0OsJZEwmfPYhCP3hsnXzM9V3HtHbQSjRfSb5PPo=;
	b=D1vqae7KSWBw0eTUyETBjVTyBnZE/RuSfoQoJBiXFQhuOctbuf1BwGAOFQ8glTUScDX3
	 Nf+hzEk9t69E+obwBdbxx90Q9Jq79keR0yBtK5uDrmFBHadRjkcfcQDeNGdv6bZ1bQi7f
	 QmETkvTVVNq64TvWk9paXGRR1Lc8EzTUm7zMEEpdsVMESfjGoSebk0eplBXVFEteFwWj7
	 vv2wV2xSxv70O/7gw9fTGj3pzY0ZSBzlirXt98p+L4D8adXR9ELNueJs0/N5S06xareva
	 JQyuFzmBsR2h+uNTtS7Jr8XiPCSv1qKo+aAwlYxOx7oqzxGzSvhGMz62oWCdpYD6Szw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dROQ8FPt;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7BB606A698
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 13:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C7BB606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dROQ8FPt
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386ab9ab619so3940739eec.1
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 05:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168231; x=1797773031; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nVKa0OsJZEwmfPYhCP3hsnXzM9V3HtHbQSjRfSb5PPo=;
        b=dROQ8FPtgfbfUk1bqeSqKPdo2K9ZjBN7aV/Nj7nXXibg4+gQCdsw2/74VlTAFte7LX
         bBAl5w3mHLtwTeTOcsvj8NBG/AImc0HW09oGjOKH9NvlM0zKdB0a+CWQzBV4Ixc7aZWt
         Yaoa+kJ5MBrmTZNve+fpUnIuXi8AeSP6OIRNhvfY1aG95VKuSksMHGU4b5IA+4qcALZL
         6kAIHJ1h5RKeIm8XbpbKdaSC2HRlubGd2oQ0lz/9VgJVL/tnqWJRVhslD5+QNGPaAiVN
         vmmFjPOvrOJT2AhkjqAed4ndSSHas/SFMbht8U+jlNKiEsCinON4X+cKdxmxTYj1Kg/Z
         hr9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168231; x=1797773031;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nVKa0OsJZEwmfPYhCP3hsnXzM9V3HtHbQSjRfSb5PPo=;
        b=UsJhZlW7WDmKVZxaKXxo0LeQ6Fee64yUa6mEVu6j3zs5Y0aFoQ49I6mESukyoMiLgv
         29Qc5tVPgL4V30Q+RGOGP1M1whZ/5OVFZ0y7dcgahX+5cB9xkf1cuCsOD0w+tgYXMamg
         bEy7otmsUzBDUWLLGry+uGrj7Nu0+4RBd0M5+Zv8Mb83RdiCXvo1XZ5oP1np2PoTtt0X
         vLodsh7cbxK/1rFxIFK90NmDDG69x1rWZO3QRdHxM5Zo+1PpcscJf4NpAhSBlzzv6XOh
         gnvyL70ZtTqdgO24asJCCRj4/CrWcLei2SOAp8rDKUuI+/BBWNVvomFhQvpJVV3pCL4D
         AFQw==
X-Forwarded-Encrypted: i=1; AL+hErEOCJL2cVcBmXKI57FYaMLViEwzpGuH3P965dDx6bgDIPMD2KpPqhk/2gSL4GCy1YQzjbS8Fm5LfizdBstT/2I6inPi@vger.kernel.org
X-Gm-Message-State: AB4q+uHoR1ndQaCTAklAWFSq1be40YjoKw4rsZnENWYAqpX4XhVWfhQ/
	iY6vAxxb81Jcb+lI9lMQcNRDQRlHASlBun5X1f0YCym5ULx6vtfa+TI6
X-Gm-Gg: AZFdTZfkU76Yok6KeNf0B24Mo2hLMvaGpA0nX2FyXcW+22usoidnaYJ+Y4V0xNmoRFf
	qa26HlvFM2Eu1W9Cibi4Sg8yuw2LeNcZAF7zo/fqST4FJRHWuT/k3O8lXsmwRWZRk5UKjWDXwdo
	5hRfFkO0yhX8zKv0/WrScoAEtGyLx2ThYx/VNKx7Xi4NRxOocJc655q99IsUmdGWiS3s3VQD7TS
	CjByzZyjJBGEnb3tBfJZ1scPykbg8KGG28WD6wN9/BOGe1NeUqc56q0SXuPWt1s5EdNKzFLcg+v
	2Pjv8vgPHHxfaHC21AsLSF0LWS27wdHYKhiZ0umCbx1uIeKySl3GfA6ZGFqGz6a2GawW8dVBu7Z
	rZ74cLpDlcz8MXNlqcHOoRNvcuXgTrY6oAMZlDYNQdKOZounMfRBT7WUBvPH+IPyp2Pn7GbGUom
	nuVPWbekMTWOPFYbxteCimSPmd4Xuw2H3dtia2OCz4JSX8zH8OAqUipbR+0odDQoEgxUTXtTFnr
	9EhYMGJz/PVKEjlvcr8QQk9OBGuBpqL3RDtgfH0V+p8xuivkJPGN6IP2HveIFyNJEc5xWHtZ2Wg
	nUxfmi5xPcJuv9HvmhSizZI=
X-Received: by 2002:a05:7300:6c2b:b0:384:df31:69fd with SMTP id 5a478bee46e88-389f6343d26mr5160893eec.14.1797168231172;
        Sun, 13 Dec 2026 05:23:51 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm17745257eec.5.2026.12.13.05.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:23:50 -0800 (PST)
Date: Sun, 13 Dec 2026 21:23:43 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: =?utf-8?B?44OE44OQ44Kt?= <tsubakui39@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/4] platform/x86: bitland-mifs-wmi: Skip platform
 profile on echoed GET
Message-ID: <ax6a0ngjf6o-lwEd@qby-laptop>
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com>
 <ax6LQPkMqt4zK7uH@qby-laptop>
 <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com>

On 26/12/13 08:58PM, ツバキ wrote:
> Hi Mingyou,
> 
> Thanks for the review. I've seen others contribute without using their
> real names, and "tsubaki39" is what I go by publicly. Does that work,
> or would you still prefer a real name in v2?

Yes, the kernel community doesn't accept anonymous or handle-based
contributions -- the Signed-off-by tag needs to use a standard personal name.

Also, please avoid top-posting on the mailing list.
