Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797427678;
	b=w97JSOL5W+svA5Yo0+6/P0WLKB7zg10WtYgy7PF7EpAklrf5iycTsAPQ+gnop90diHI9
	 hmaiF7gN6nyi37NVqqpux1CtxLCH90CKcy7o1S3Gwuuux2Dwo6++C0TFWiBmiz4419Tmo
	 tqhiH4SgcMaLc0vr+DZEbMjqBySEOIXrPOUunsOV8xHlG3LTwj0nyMgulcQ4ys0tmE/mH
	 9iRqIftxwLencNUqNFtDZ4x1XapRHrfJYNF9hPT1JGnnnZMn4G9lcX4q3D47P2FueaYrU
	 RvvlGWclR8tRFp6YeJgB21jiy0ToD3KuqGMz4m034nWu51rgzDM4G6vj2G9owH+Zc0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427678;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=n2rSOoMcL7KE6MIOdQVqx+cuOMaFmj0/mZ9dmkmMa2s=;
	b=yz76TPWntUQZIIg0xCUG5s8XpbF4qCbGQoBlJXHQmo4dya+ycInVvWeGYMc0dTyY7wup
	 GURRB+C+bK84SnLVQR7QfQsDWHsiZgfj+jdLHej6qQCobaOm9gc0dSQC8DhB35HFJ2oPn
	 ZFNY+E5nqo3+zZSJvR5KIoKhLuz3J4rYYvRx6dH2tOEugpHyCnXNtnM8eEtT/KAPxVo5U
	 vl2fvI9aYdz8QWkTV7CsGEs0tidIHCbI8294Hixzno2QfjOlFabh9uRewPnbdXAab3prd
	 JYJfc4d7AHP2QkTh7PLsYUO3hFHlKuBrRr6amzIKyCGDGcF3LVO/zASMF/F+vpcdAhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=pGxUmFMA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A450F606A332;
	Wed, 16 Dec 2026 13:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A450F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=pGxUmFMA
ARC-Seal: i=1; a=rsa-sha256; t=1797427666; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=N9uxKEBN1jpkLoxOzCFuwzw0ILLnZw9Nsq9RJ5QC9vlX6N4ZuC9DyJAHJ++3EoDY3k16/M3Nru+/353nnU4CJ4yu1mNXTo5jcQp7sq3RgRo2bgiBdh9GU+4GeqDSVELrywsxTfDY+e3ZAg3uR94jDV/8Hb9vhbjwznTMPcELMPQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797427666; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=n2rSOoMcL7KE6MIOdQVqx+cuOMaFmj0/mZ9dmkmMa2s=; 
	b=gHGGTfsC37aLaBZFp/eon/jxYmA90bkG6CBO0r0CuAZxT5ct62yWorPNjIAAmZ/VxO6ux6FqIohg0K+tIey0aX+Iib3j2BV+LyZT+RcCFdEjc0FLtR/5QS1pz1eMB0ExsPWjVuxu5u/VnrCsEJFYByQmx0hGaEB4WORxLjsyxHw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=pGxUmFMAG5rdkgXIvtYNHaOEYkvd0fQ00+NZ2Di5MEMD2BpRCo4Nw56O9LNY0H87Xc/vkyYzLxzgztoUqPjZBhsPE2E4hr/zelmM+YAYbSRSsOG1neQqtgI8/NnWwmw30W2jYM0XI4T816BVt1kwjtRN0igxi4FCb3sF+qAEivgEgJeDCG4Rn6RsvZWOo3EYXvwuZz15evEtuRSWj9gnc42swG5/gd71/0NCFShvPEwI/K6nBUnEcZBoj9RpcglZj/6LDigBJ960e+p/UlAtovcF9kRaA1yxFea8OYCLNkZ3GHve1cCe9LgQDAxfTZm96vc/Fp4u5opt1qOn+A39aQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=n2rSOoMcL7KE6MIOdQVqx+cuOMaFmj0/mZ9dmkmMa2s=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797427663512876.617056951686;
	Wed, 16 Dec 2026 05:27:43 -0800 (PST)
Message-ID: <7a9f8312efeded305a32dbd480a3ad81e475e3a6.camel@rong.moe>
Subject: Re: [PATCH 0/2] platform/x86: ideapad-laptop: Add battery
 temperature and manufacture date
From: Rong Zhang <i@rong.moe>
To: wiz28@protonmail.com, Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek
 J. Clark" <derekjohn.clark@gmail.com>, Ike Panhc <ikepanhc@gmail.com>, Hans
 de Goede <hansg@kernel.org>,  Ilpo =?ISO-8859-1?Q?J=E4rvinen?=	
 <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213-ideapad-battery-temp-v1-0-af629d1e50ba@protonmail.com>
References: <20261213-ideapad-battery-temp-v1-0-af629d1e50ba@protonmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 16 Dec 2026 21:27:17 +0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi all,

On Sun, 2026-12-13 at 23:20 +0530, Sourajyoti Basak via B4 Relay wrote:
> The GSBI ACPI method on some IdeaPads reports battery details which the
> ACPI battery driver does not show. This series exposes the temperature
> and the manufacture date through a power supply extension.
>=20
> I added a second extension instead of adding variants of the existing
> charge_types ones because the two depend on different ACPI methods. I am
> happy to change this if you prefer a single extension.
>=20
> Tested on a Lenovo IdeaPad 3 15ALC6 (82KU) with the pdx86 for-next
> branch.

FWIW I've started to test this series since yesterday. It overfit BAT0
and hence didn't work on my device whose battery is BAT1. I am not in
favor of adding an additional battery extension either.

As a byproduct of making this series work on my device, I will take over
the series and resolve all concerns from Sshiko (they crashed my kernel!)
as well as refactoring the existing battery extension to make it scalable
by taking the advantage of commit 23159023ab66 ("power: supply: Enable
struct power_supply_ext to be construct dynamically").

Thanks,
Rong

>=20
> Signed-off-by: Sourajyoti Basak <wiz28@protonmail.com>
> ---
> Sourajyoti Basak (2):
>       platform/x86: ideapad-laptop: Add battery temperature reporting
>       platform/x86: ideapad-laptop: Add battery manufacture date
>=20
>  drivers/platform/x86/lenovo/ideapad-laptop.c | 179 +++++++++++++++++++++=
++++--
>  1 file changed, 168 insertions(+), 11 deletions(-)
> ---
> base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
> change-id: 20261213-ideapad-battery-temp-e77fc51110cd
>=20
> Best regards,
> -- =20
> Sourajyoti Basak <wiz28@protonmail.com>
>=20
