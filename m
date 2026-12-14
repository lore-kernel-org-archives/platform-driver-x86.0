Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280719;
	b=mYYfGiq3quoHK4MwL/5UxJD14KF9I9EjwSrwlSUWon3g2An7llZ9pvzXD5xdyNBD0EtY
	 YiJQGe7iUUq353RoZUTB2eeYaOeH0b0uVPHFWGOwlr3EnNFkUY4Mf9lULzhX8Oq+IyJ2V
	 dXkbBvn7p1GUCgX5YWM1j2ugIy8wIZ4xBYdcXkg0IkvK7/I4+Mg4CIdNYfpRspu6mHRel
	 XSXeUjpDiDFhij1N0GDveDz661d5CCz6do3PiVkBLxTpFI2nTmPsE5AXQ5Sf/d7hfGwnR
	 BC42ULxaK+opNm+XJPuLMfrqejtFnya/Vulb07ZFapQCUwwe0JkaOXk3qmhuSb1WZBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UW/njZVu46DIxKTwbHlvj2nfQ6I/QD2NkZMkikLuUVs=;
	b=n9O3mFwEYAlQX+Dwbp28OZ5Drq0RyNbDyQ48DQhgQrYHBHamaZPfoj0/CfnJMyTekwq+
	 y9bHnHS0illgSMmWuCJpDIPmga2zEUmPNpJXPdEfha4E7tVt1EF/SD4YvJAeoB4lfMc/+
	 5Jaf2NC2OM/upFb4eeJQd/g3HxhIDyOF7nbToVtpMux2Gzw25F2BmECkM63+df6oQUfoO
	 53D9D9K115cd7KaFj/tz5gE5QL3VRTw31cQsMlI8+1rVQfBAqqxmA4Tvh8Lj37uVP8aTN
	 PElgY3Z7X68FFK1qL6zn+Y81LdDKi1l5x8xTItnEmHWHuDKA7jvoatBDFDr9p26ZYeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eP9hFpcD;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197E6606A322
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 20:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 197E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eP9hFpcD
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so424995e9.3
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 12:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280717; x=1797885517; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UW/njZVu46DIxKTwbHlvj2nfQ6I/QD2NkZMkikLuUVs=;
        b=eP9hFpcD31NcAlJSTorEVIvOOZslNLt3Koc08Vtuycld8yjp7ih1taKzjWa8oMNLH6
         Aydpgd0YSEDAT9PUnmXYkbXHbhmJkA72bTpG6ULN5jwrm+YMEpknS0w5Wm9dIg0/a9b7
         xVaVHG/ZvzcZj8iQyZaD7ANzePbkesW+jV8wEDAzmyVbvXPKekhN8d9cikkJiWmVC8Kz
         gPRzGN0f1iFy0oogGVLs38Z+Xdip69p1h4BkEStMYlrtke3/wAnad2YbVf43VK6MdY1q
         lOMOPBywoW4LtG1mIceY2bS10Z6UEwidf9/5Xay1FrqFAiipnyBRxBRJex8NRAhi/bCX
         Ma5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280717; x=1797885517;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UW/njZVu46DIxKTwbHlvj2nfQ6I/QD2NkZMkikLuUVs=;
        b=0rYoPbCu3aC3DACfxPhkigFXqwoZJGs09J6SGq+dcWe0Jf+tnAPIchxNDfOSrSDwIs
         oy1hurp7sJ6njruXuiXd2k+6XyA2fpZWT77YrvLQDm7NkbwE6w4ME/0Uo1qCnXrV3aPP
         lVBTa54qN2PcSCOFSN1Qt+8dnxkrPtlgg73Y/QbMDFxQriIvLS9bm9uV8U9WGWfHMk8Z
         SAgNor5yrx8yQUDSah4B8qAH/2a5JFWNlTISVAfhGE5iI5RFZz/B9QBshDtSOWCh2ghI
         zGaPNVi4cOrF2CL2HD/hB+IN/RvaOhdZgi51aogPFc7rPcdqKbL7+fGtCETU8RzUms8P
         8lHQ==
X-Forwarded-Encrypted: i=1; AL+hErFFjo8oOnO7Fctt2Xbr+vF3u80aFJRJLTfqQI99a/Vq5JMVmoMcc4oqOe+G3aQxUYj8cZtqXlhwXXjOES1lt5JlWlBX@vger.kernel.org
X-Gm-Message-State: APuU4Z9g9UdYlJptpcAHiEW/c6tVORwLdShi4eqQsHvCHFJ4Vfb2473+
	9nBMVU5kiUd7VC9iKP/jCXe/b+9JyYLIoxie9d6A8Lpucq/2gnhViKfOmPqNkfe02wI=
X-Gm-Gg: AZFdTZeZ8JdDDLIiMsr003QYb6fUGFaGgC+AoySn8/5RuwvN2bNEujbiNrQ8f3o41Xk
	8I8K7N4LELmQoqZD6ZwYnD1Q/xH8Ig3IJHYVX9PZyGVRoow7oyuWXDZcmFTjeN1zCxmPb2RKJlu
	RebPahmuLzc1ACg9OePamOe14A9Z3HYI1GBmUV4J0H2FhIGT8Qcuc2AqrVoYpIrh8Tqo8OcrEfE
	VdX48RaYR4N/e8e+p1lgMHEDNuAbICb44Ie960Hrahn5j84s21wuQ5nT/MKiNwgtzugCqA/DfC8
	wZsZT4IA7y+GCHgZ4ZBdV+JBVouuxGJzoq4C36gs2vpjEjC4R23XdeR0129zLTI+JvrowLtnqx+
	AUeEg97PazuK673xR/JbnB6VmqGo8Oii4IYvM2yY28CeuiLOJbVB5GztWIqtGgBWbu2FspH7T65
	41OuaFSdMc7+bachYUVu9mUm0OcqGK4QS5VijJoyYu3FdjhPsshKyI0Kss++Ey+VNRBL/MqPTdU
	kCSBwHOO96Y1SRuTJrzRNR1/iDFSIsEy8VffbJG7CXrO9VXwJzen4n6tvNablCeNyfRH3RV0Wz9
	A+AAINDbMIg8fDeBmfTtUoSp8Dp2SJhRBb9mZgGfv2wO0rL4QtQwMXQ=
X-Received: by 2002:a05:600c:620a:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bc36878633mr129091945e9.11.1797280717468;
        Mon, 14 Dec 2026 12:38:37 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc393c6576sm100244185e9.0.2026.12.14.12.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:38:35 -0800 (PST)
Date: Mon, 14 Dec 2026 21:38:32 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Luis Felipe =?utf-8?Q?Dom=C3=ADnguez?= Vega <ldominguezvega@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Guenter Roeck <linux@roeck-us.net>, 
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] hwmon: Add Bitland EC fan driver for Lenovo
 ThinkBook 16p Gen 2
Message-ID: <ayBTBmvj9kaD476z@monoceros>
References: <20261213145730.1770845-1-ldominguezvega@gmail.com>
 <cover.1797215076.git.ldominguezvega@gmail.com>
 <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="2mgnnbza62ay37vn"
Content-Disposition: inline
In-Reply-To: <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com>


--2mgnnbza62ay37vn
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] hwmon: Add Bitland EC fan driver for Lenovo
 ThinkBook 16p Gen 2
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 11:25:21PM -0300, Luis Felipe Dom=EDnguez Vega wrot=
e:
> +#include <linux/array_size.h>
> +#include <linux/auxiliary_bus.h>
> +#include <linux/cleanup.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/errno.h>
> +#include <linux/hwmon.h>
> +#include <linux/minmax.h>
> +#include <linux/mod_devicetable.h>

auxiliary_device_id is already provided by <linux/auxiliary_bus.h> and
<linux/mod_devicetable.h> adds several *_device_id more that result in
unneeded build dependencies. So please drop <linux/mod_devicetable.h>.

Best regards
Uwe

--2mgnnbza62ay37vn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgU8UACgkQj4D7WH0S
/k73VQgAlhoOpoOxIqythogyGI+KhmXRypkBHXvZQZcOb/sm0nKhiCZeNP3nkDou
KhZrDp3mEs+95hlMgYLC2w8KQLlr+RvYzInZDBvCkzJD2FUUujLTQlJcJFlhlOVV
QBBjr6asvojz3qhXTdbaN6PgLm6K2yU4Z2UchMUtCSskBWPsYztMo6Piabrn1Ffb
0zN8dZTPbJTZCcjlbgriOM2LTsK/8/x8cHXF63QLALTcradTo3UBfRAJY0Y9eg63
rbkUwOLPf/AL9td5H7YwLu0dXNqTAIa/RKfapzJ8qkCz0NR3xdDcGNP0MmCuvG81
cMuPzrYDeLOEo48yvL2HotzAIckjWA==
=ZCBN
-----END PGP SIGNATURE-----

--2mgnnbza62ay37vn--
