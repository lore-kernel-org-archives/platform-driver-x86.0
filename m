Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854197;
	b=Lmgy1hgQvEMkagB3SuBuoLX9eLCyMWJEyL3sG+ZMmEK/HyLS84p7Z2PzJbAhzfmANjhR
	 z+A6V+JctiKuG3pJEGfdiO8zgB0X/ElnorgSlY7et8gleBXo8SOc2k9Je7zq1i2RJyXks
	 ExKlg9hw0/ICMrRv8+69vDrbGcxigx0mnfW8dGZk1K/N6Eu/vRJ+BiTDUzBdm71Wdbg38
	 YOuh92rLp8vIfoeRk3W0t29W5ZmqXiEY2LngAe9wvVqWDj6wrwbR0FpLfGcY6N1CqHbqH
	 v5VtDvZnYwtVVt//pmrvQhzKnuB5RO0QJbqvb3ibTLPhWWbikPdJjypTEvmmpNeLX5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854197;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=aQR6mPKHa80Ev2sJrRQdiTfIeEVIGngNxMUpRe30e0Y=;
	b=tct8hH+GpTri2kmd2UKNyfvMcpJSLfDIzwJV7Gdetl4p0sVFgN5DP0x9mRSISedbnWMY
	 CHTT6rIXmSHfmJfxKP6q/Eh2g0Swg2sUWHwpwAzmlF+Kl2kL4r7yiD3lBSX946OR5OPcM
	 3A66tnY08N1z9pyQ5IZz0yHaPTMl1mxnCFTEan/DkNdyWNLW44Og/LouhCXZuF2x4aXBP
	 bkH3Svi9TR0BxggYQ+CHR6HoE5i+7zwH+qA0EzCpzBtHq442V5Wy9gpBxb7WXjxDbZK+F
	 whqYW6PXvbiCqjH3QEEFXduap2nA5WPhGCj5MKKN11KTpK9QmI6CTnPNCsp42RySqBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uOcvJnLp;
	arc=none smtp.remote-ip=91.218.175.123
Received: from mta0.migadu.com (out-123.mta0.migadu.com [91.218.175.123])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B118606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 22:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B118606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uOcvJnLp
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=amul02oMYreFsMjiY4PxMf0AhtWjyFuTU3LW3mHIr1U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796854194; v=1; x=1797458994;
 b=uOcvJnLp9ujK0RwPVPKp7pXPU4KKuQq/2cEq7+jEwGmsx2fpbiTa+MLXS3MFlqgdLYoP1wuk
 RdQlrq7NG1ilmAWjvGNw+cfa9hs3uDFi3RwZ5rySkdkJUFatxg63VILULNVvxEjnzjFSMmKxnRK
 fuJv2DCSzF2Gsrgmlvtye2aQ=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6860fac956002239;
	Wed, 09 Dec 2026 22:09:53 +0000
X-Mizu-Trace-ID: 6860fac956002239
X-Migadu-Flow: FLOW_OUT
Message-ID: <c9abd863-30e2-4805-bc52-cf4d3c6f93e1@linux.dev>
Date: Wed, 9 Dec 2026 23:09:53 +0100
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
Subject: Re: [PATCH 1/2] platform/asus: asus-laptop: Use the GPS rfkill
 callback context
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, corentin.chary@gmail.com,
 luke@ljones.dev
Cc: ilpo.jarvinen@linux.intel.com, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206015613.3417733-1-202300460064@mail.sdu.edu.cn>
 <20261206015613.3417733-2-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261206015613.3417733-2-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/6/26 02:56, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> asus_rfkill_setup() passes struct asus_rfkill to rfkill_alloc(), but
> asus_gps_rfkill_set() treats the callback data as struct asus_laptop.
> This makes the GPS callback read the ACPI handle from the wrong address.
>
> Retrieve the parent from struct asus_rfkill, as the other callbacks do.

Hi Tian,

Thanks for this!

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Fixes: 774b06780be2 ("asus-laptop: control how BLED and WLED should be exposed")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/platform/asus/asus-laptop.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/platform/asus/asus-laptop.c b/drivers/platform/asus/asus-laptop.c
> index e4f20ab52..b45ae8d7e 100644
> --- a/drivers/platform/asus/asus-laptop.c
> +++ b/drivers/platform/asus/asus-laptop.c
> @@ -1290,7 +1290,8 @@ static DEVICE_ATTR_RW(gps);
>   */
>  static int asus_gps_rfkill_set(void *data, bool blocked)
>  {
> -	struct asus_laptop *asus = data;
> +	struct asus_rfkill *rfk = data;
> +	struct asus_laptop *asus = rfk->asus;
>  
>  	return asus_gps_switch(asus, !blocked);
>  }
