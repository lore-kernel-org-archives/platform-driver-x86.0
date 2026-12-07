Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672152;
	b=3eTIY16NtB18hxUV1ZsE6MZh8AzrIvn82Z/d/wpxNUPUj9N+xsaQH4npNLkJgNSznOVa
	 N8vKtu98MDG8J9BuKT0ECoaH2o4w9pUDuWpBvbqZxsLBJY9urjV5k2clsoxllXRTfQsFD
	 VGNkrkj7ex6zhYqYvLr0Lu776U0X0CbYkRxHCn15vezqkr1/1klSo8dN5gmJkWA56c2m7
	 Uu7UW+2WZA9HPboBFRdy5FOrUbzCyZWSNyvpUsy8dCPh5xZUFABG498g1Sh4X1Fadgsae
	 rnkOi5f1OU39Aj4U+t1NRzxwIdvs32YupAluqE6uaRJcBn/G3XVQOUq5az/Wnr9hEVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672152;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=dFkl2bO5QU5V+FD6Z9pSPKcDm8KGeUcB6UUIQBpWR28=;
	b=PHQ/mNGVNIbIGMNiuR2HluwAJTH+EsQJf6qvopbGBw0zjXT+lZwuvHGqKyUawrEZagAF
	 jf4ZJdPX5SjLpen8iJ+I9nyU2Ac5MEc+n4s6AY87sGWxPT5cIqWeg6JfLpUVKxYZcYePB
	 mO0GClvXimiPbw4BCHVy3f6/t3J/P/r3qjgvYbPsZJHFZvGGFXg0cURkXhNRugkB0TpcP
	 zYCFNqnFEkOXEqUOrvmqEL0qgybZDQ0knx11TsbxMzgzQRxFKqXa9F5+XkwnNVhJdwyfx
	 mpGoRSoFJA3it/fErNxKnk0d6B+dpxhwlCtBS9uiXFgAmyjsJrVrNeuBVXXR9JVGEQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=dn+6MofV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pVLcAU1N;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B91606A333
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 19:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B91606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=dn+6MofV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pVLcAU1N
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DCFE77A02DE
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 14:35:51 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 14:35:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796672151;
	 x=1796758551; bh=dFkl2bO5QU5V+FD6Z9pSPKcDm8KGeUcB6UUIQBpWR28=; b=
	dn+6MofVFrNCTdpvZ6pKVNG7+wTX6/Z7GK8KBPkJye0xh3DblOE3PGVT8UaJc6V4
	X5vnQqzCHqiLaF9/qQgD5lFsLutG7ZAZkemiznoARlUXTUU7cEKAKeiF/A4/D7pu
	j28pKzp80b6XJAHDYIH6cLVU20Xal50BoKd9MIqgL32W392P3zE3j1/pTQFsaTym
	rXJiO2oSONO7ZAAagMyACSKqNoOj3SvP4dYZlKai3tSG/GbjP7eJAOxM5OsGgsrq
	Br/hvqeaBTQKgWjMjFLfThNy3PIJ/N/aNBopCZ46vaBEm8gHLSqVD5/1o9t1rYuN
	wwurb1XldDP2HcJdTml0Og==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796672151; x=
	1796758551; bh=dFkl2bO5QU5V+FD6Z9pSPKcDm8KGeUcB6UUIQBpWR28=; b=p
	VLcAU1NRo76gXa7oJdMbJIt/xCjGG9U8lZtkJ3kB/Vx78ohOWhr8FKCBbybCXvQq
	EANQ6A0oq8jLbes/8QkVSMY8hxoA+qPED1ykFirNfgWvkkSj1f81qk+W2GHdl5c4
	h9K0+sFEIQzlcG511IggdRRjrKxRZPBUfWwUjoKQm0tBmUFDeeG7GasBjIWayKba
	L+U8nD/p45oi5xqFJqexr3SL2MLjEOzsjsJvL/3O1F4H9E2HlrssYv3kVmY8cGCR
	voS0Sndqcfrq2W3De/dT4p7K0vUUaHZtjnjJ0cdTcx+CRttn3V7GxZ1GNZJ8aD0y
	7phNe4O7qd3Cgqt6rZ1Ew==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796672151; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:O9nAkbhrR7O7Lj6fVfAiKhT3/BvsoX24UwC5neQjKCJO6LR
	HRFN+OA+SQQNaBYw/M9bvQlqGO4YgQfCrRqWs9/AZjH3AOqyDqT4lQc3iB+sHiPl
	uK/FKsLjNMg9L8p2bUJ5utFWcL9lYYMks+4Cke7YJsVukeh8J61kSGELpKJB2GZc
	Ijf3Q1tU8SZxGMddJkKn7lRhn7eE2bzQTmRRQECq5l/7EhJgJ1DXNfLygQU+D3BT
	1EwfuDOndUVFtwlV0Pr+tYAOPOp9Qf3Cg860ckB1fwT/gKFMKmIlicJVXp0Ofj/1
	ClM/faRiCa2SekgQ2rLdyoTtgevruB8oZEc3yIg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:MnaJzkC/J2t7YId6YbAQnHh2Zm1kJ3SqQUnX8V8n1Lc=:/OgBx3v6j0jaWxy1TVQmsUwIOQSRZndgqOYlmIL45HY=;
X-ME-Sender: <xms:lwoXazTIVg8zrJ7yZrdpYBlVOZt2XyOp3RlSkTNTazUhFwr5pe9VyQ>
    <xme:lwoXa_nJUAOwruSiKpNf-aaQL2QOJhjyl9v6g03lBVXdWgv0sfTkepoD6YCQqxTnX
    Ocv-q5NBrLKeUUCJTePv6MkL1T-0XqlpndZlS3h3raT-6eD42msWFY>
X-ME-Proxy-Cause: dmFkZTGkUuD733gyeM71z31st4LC7MLIkcew0LPCP9XrORLmNpcjEoIL9I71nWnLXkmUIH
    p/SdcApg5K+f33Tp1Kg3NjMCvDpJwvYNUXk42uSCOintqkZwBzMMCby/UkPaKIxpM0wSvI
    62dNA0wJ+thoVAEvJWVoRngqAPBS1fxK/DPYd+RkAw8+KvKWZhs8LIJoRuNAyrT5CJWTOs
    iZCsY0S3mQ2FMy/eBQP8Vz/AB/q2GN8IvOWhkaTH8GHma/u5EYIIjTGyFNPjgZsQaW50yK
    GiYzqw4X8eCg4G+shsWfGq7pmEP6h/Pz2x3n85oqbAEVPZAVLJdelN+tmY94CEKTo34GSw
    qCa8ijaKom5bpSqHPDPKeaadOZ55hJKIGlWNuBzR3XDUVIX9oFmIX0rrXXeXwPc9Txvqww
    myfnxZzmH0EI7PMot8HqwWmj4pbbwrueoCm5SlXR7m5QWe3dRr4Q2mdQ03Nb1WvsPO9fRr
    l4uAYkKUXvBNkC9oGbcg4Ncd1uxA2OAbq2ipjBzp7U6JRXh9FwiVZt/oV26ej73lAasYYg
    BrJSQVKXQnzqFXhe4aXjXZSOZ6SCLWAzvvSl+Sr8c+a3J3K6eLs+Jc8wSCt9tScEGkMTCs
    jtEI9u8mQ7oK5NbrKizpuUF6CPONa62FBnrd7fD3CHOkxpMORvo3hoH1Mtwg
X-ME-Proxy: <xmx:lwoXa63rmbpPO1YAI2IHybfigd47Ok_yJJ9DVC9pMmCmP-US2M29ng>
    <xmx:lwoXa1TXNMlkWIUydxrpg_-RJg9RrfWh7gEehtoao9VC6TcCkTYe8Q>
    <xmx:lwoXa-fo3wcW6cknbimfAxWE9WENdQD7oeJaKsTBLs60MaK7VO14-g>
    <xmx:lwoXa2c6Au-BQUPsi6iKKGWZVWctAkJnlNwUZNfROMSFwVNiiwqSiw>
    <xmx:lwoXa7VxjPc-kfSO67OJnr1lIgyV7VNq27zmcy4pr-YiKnJ8UTv3db3d>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 2BE5E2C0008C; Mon,  7 Dec 2026 14:35:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A8oNAhoHgctk
Date: Mon, 07 Dec 2026 14:35:31 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Rong Zhang" <i@rong.moe>, "Ike Panhc" <ikepanhc@gmail.com>,
 "Derek J . Clark" <derekjohn.clark@gmail.com>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: "Punnay Sharma" <punnaysharma805@gmail.com>, Artem <temmi556@mail.ru>,
 "Arnav Kapoor" <kapoorarnav43@gmail.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org
Message-Id: <879267c7-32de-414d-830e-29322b0d3962@app.fastmail.com>
In-Reply-To: <20261205-ideapad-refine-kblc-v1-1-21a42513cae2@rong.moe>
References: <20261205-ideapad-refine-kblc-v1-1-21a42513cae2@rong.moe>
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Unify keyboard backlight handling
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Fri, Dec 4, 2026, at 2:41 PM, Rong Zhang wrote:
> There are multiple ACPI methods controlling the keyboard backlight:
> HALS/SALS and KBLC. The former pair are legacy ones, while the latter is
> present on modern models. Their divergences lead to inconvenience and
> scattered code snippets.
>
> Collect most KBLC code snippets together into a new helper method called
> ideapad_kbd_bl_kblc(). HALS/SALS ones are collected into
> ideapad_kbd_bl_legacy(), which is called by the former to simulate KBLC.
>
> The KBLC code path is rewritten to transparently handle the type of
> keyboard backlight, return value and success status.
>
> Also rename and rearrange the pre-existing macros for KBLC to improve
> readability and consistency. Based on my analysis to the DSDT tables of
> different devices, some bit fields are added or changed. Particularly,
> BIT(0) means success, the type parameter takes 12 bits instead of 4, and
> the value parameter takes 16 bits instead of 4.
>
> Since BIT(0) is now checked before returning from ideapad_kbd_bl_kblc(),
> a QUERY_TYPE failure no longer prints a warning on devices with a
> stubbed KBLC method, and the warning message itself now prints the
> correct type (with only the relevant bit field).
>
> Reported-by: Arnav Kapoor <kapoorarnav43@gmail.com>
> Closes: https://msgid.link/20261126073107.765676-1-kapoorarnav43@gmail.com
> Signed-off-by: Rong Zhang <i@rong.moe>
> ---
>  drivers/platform/x86/lenovo/ideapad-laptop.c | 165 ++++++++++++++++-----------
>  1 file changed, 97 insertions(+), 68 deletions(-)
>
> diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c 
> b/drivers/platform/x86/lenovo/ideapad-laptop.c
> index b225dfee18c5..a28e7f8dfb90 100644
> --- a/drivers/platform/x86/lenovo/ideapad-laptop.c
> +++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
> @@ -147,9 +147,11 @@ enum ymc_cmd {
>  };
> 
>  /*
> - * The enumeration has two purposes:
> + * The enumeration has multiple purposes:
>   *   - as an internal identifier for all known types of keyboard backlight
> - *   - as a mandatory parameter of the KBLC command
> + *   - as a mandatory parameter of the KBLC GET/SET command
> + *   - (the latter two) as the return value of KBLC QUERY_TYPE command
> + *   - as the max hardware brightness
>   *
>   * For each type, the hardware brightness values are defined as follows:
>   * +--------------------------+----------+-----+------+------+
> @@ -173,25 +175,27 @@ enum ymc_cmd {
>   * | Write                    |      off | low | high |
>   * +--------------------------+----------+-----+------+
>   */
> -enum {
> +enum kbd_bl_type {
>  	KBD_BL_STANDARD      = 1,
>  	KBD_BL_TRISTATE      = 2,
>  	KBD_BL_TRISTATE_AUTO = 3,
>  };
> 
> +enum kbd_bl_op {
> +	KBD_BL_OP_QUERY_TYPE		= 1,
> +	KBD_BL_OP_GET_BRIGHTNESS	= 2,
> +	KBD_BL_OP_SET_BRIGHTNESS	= 3,
> +};
> +
> +#define KBD_BL_PARAM_VALUE	GENMASK(31, 16)
> +#define KBD_BL_PARAM_TYPE	GENMASK(15, 4)
> +#define KBD_BL_PARAM_OP		GENMASK(3, 0)
> +
> +#define KBD_BL_RETURN_VALUE	GENMASK(15, 1)
> +#define KBD_BL_RETURN_SUCCESS	BIT(0)
> +
>  #define KBD_BL_AUTO_MODE_HW_BRIGHTNESS	3
> 
> -#define KBD_BL_QUERY_TYPE		0x1
> -#define KBD_BL_TRISTATE_TYPE		0x5
> -#define KBD_BL_TRISTATE_AUTO_TYPE	0x7
> -
> -#define KBD_BL_COMMAND_GET		0x2
> -#define KBD_BL_COMMAND_SET		0x3
> -#define KBD_BL_COMMAND_TYPE		GENMASK(7, 4)
> -
> -#define KBD_BL_GET_BRIGHTNESS		GENMASK(15, 1)
> -#define KBD_BL_SET_BRIGHTNESS		GENMASK(19, 16)
> -
>  #define KBD_BL_KBLC_CHANGED_EVENT	12
> 
>  struct ideapad_dytc_priv {
> @@ -240,7 +244,7 @@ struct ideapad_private {
>  				  * >0: initializion finished
>  				  * <0: unregisteration ongoing/finished
>  				  */
> -		int type;
> +		enum kbd_bl_type type;
>  		struct led_classdev led;
>  		unsigned int last_hw_brightness;
>  		struct mutex mutex; /* protects brightness tracking */
> @@ -412,11 +416,6 @@ static int exec_sals(acpi_handle handle, unsigned long arg)
>  	return exec_simple_method(handle, "SALS", arg);
>  }
> 
> -static int exec_kblc(acpi_handle handle, unsigned long arg)
> -{
> -	return exec_simple_method(handle, "KBLC", arg);
> -}
> -
>  static int eval_kblc(acpi_handle handle, unsigned long cmd, unsigned 
> long *res)
>  {
>  	return eval_int_with_arg(handle, "KBLC", cmd, res);
> @@ -1820,9 +1819,61 @@ static void 
> ideapad_backlight_notify_brightness(struct ideapad_private *priv)
>  /*
>   * keyboard backlight
>   */
> -static int ideapad_kbd_bl_check_tristate(int type)
> +static int ideapad_kbd_bl_legacy(struct ideapad_private *priv, enum 
> kbd_bl_op op, u16 value)
>  {
> -	return (type == KBD_BL_TRISTATE) || (type == KBD_BL_TRISTATE_AUTO);
> +	unsigned long res;
> +	int ret;
> +
> +	switch (op) {
> +	case KBD_BL_OP_SET_BRIGHTNESS:
> +		return exec_sals(priv->adev->handle, value ? SALS_KBD_BL_ON : 
> SALS_KBD_BL_OFF);
> +	case KBD_BL_OP_GET_BRIGHTNESS:
> +		ret = eval_hals(priv->adev->handle, &res);
> +		return ret < 0 ? ret : test_bit(HALS_KBD_BL_STATE_BIT, &res);
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
> +static int ideapad_kbd_bl_kblc(struct ideapad_private *priv, enum 
> kbd_bl_op op, u16 value)
> +{
> +	unsigned long cmd = 0, res;
> +	int ret;
> +
> +	switch (op) {
> +	case KBD_BL_OP_SET_BRIGHTNESS:
> +		if (value > priv->kbd_bl.type)
> +			return -EINVAL;
> +
> +		cmd |= FIELD_PREP(KBD_BL_PARAM_VALUE, value);
> +		fallthrough;
> +	case KBD_BL_OP_GET_BRIGHTNESS:
> +		switch (priv->kbd_bl.type) {
> +		case KBD_BL_TRISTATE:
> +		case KBD_BL_TRISTATE_AUTO:
> +			cmd |= FIELD_PREP(KBD_BL_PARAM_TYPE, priv->kbd_bl.type);
> +			break;
> +		case KBD_BL_STANDARD:
> +			/* KBLC does not define KBD_BL_STANDARD, simulate it. */
> +			return ideapad_kbd_bl_legacy(priv, op, value);
> +		default:
> +			return -EINVAL;
> +		}
> +		fallthrough;
> +	case KBD_BL_OP_QUERY_TYPE:
> +		cmd |= FIELD_PREP(KBD_BL_PARAM_OP, op);
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	ret = eval_kblc(priv->adev->handle, cmd, &res);
> +	if (ret < 0)
> +		return ret;
> +	if (!(FIELD_GET(KBD_BL_RETURN_SUCCESS, res)))
> +		return -ENXIO;
> +
> +	return FIELD_GET(KBD_BL_RETURN_VALUE, res);
>  }
> 
>  static int ideapad_kbd_bl_brightness_parse(struct ideapad_private 
> *priv, unsigned int hw_brightness)
> @@ -1844,26 +1895,7 @@ static int 
> ideapad_kbd_bl_brightness_parse(struct ideapad_private *priv, unsigne
> 
>  static int ideapad_kbd_bl_hw_brightness_get(struct ideapad_private *priv)
>  {
> -	unsigned long value;
> -	int err;
> -
> -	if (ideapad_kbd_bl_check_tristate(priv->kbd_bl.type)) {
> -		err = eval_kblc(priv->adev->handle,
> -				FIELD_PREP(KBD_BL_COMMAND_TYPE, priv->kbd_bl.type) |
> -				KBD_BL_COMMAND_GET,
> -				&value);
> -
> -		if (err)
> -			return err;
> -
> -		return FIELD_GET(KBD_BL_GET_BRIGHTNESS, value);
> -	}
> -
> -	err = eval_hals(priv->adev->handle, &value);
> -	if (err)
> -		return err;
> -
> -	return !!test_bit(HALS_KBD_BL_STATE_BIT, &value);
> +	return ideapad_kbd_bl_kblc(priv, KBD_BL_OP_GET_BRIGHTNESS, 0);
>  }
> 
>  static int ideapad_kbd_bl_brightness_get(struct ideapad_private *priv)
> @@ -1886,23 +1918,13 @@ static enum led_brightness 
> ideapad_kbd_bl_led_cdev_brightness_get(struct led_cla
>  static int ideapad_kbd_bl_hw_brightness_set(struct ideapad_private 
> *priv,
>  					    unsigned int hw_brightness)
>  {
> -	unsigned long value;
> -	int type = priv->kbd_bl.type;
> -	int err;
> +	int ret;
> 
>  	guard(mutex)(&priv->kbd_bl.mutex);
> 
> -	if (ideapad_kbd_bl_check_tristate(type)) {
> -		value = FIELD_PREP(KBD_BL_SET_BRIGHTNESS, hw_brightness) |
> -			FIELD_PREP(KBD_BL_COMMAND_TYPE, type) |
> -			KBD_BL_COMMAND_SET;
> -		err = exec_kblc(priv->adev->handle, value);
> -	} else {
> -		value = hw_brightness ? SALS_KBD_BL_ON : SALS_KBD_BL_OFF;
> -		err = exec_sals(priv->adev->handle, value);
> -	}
> -	if (err)
> -		return err;
> +	ret = ideapad_kbd_bl_kblc(priv, KBD_BL_OP_SET_BRIGHTNESS, hw_brightness);
> +	if (ret < 0)
> +		return ret;
> 
>  	priv->kbd_bl.last_hw_brightness = hw_brightness;
> 
> @@ -2684,18 +2706,25 @@ static int ideapad_check_features(struct 
> ideapad_private *priv)
>  	}
> 
>  	if (acpi_has_method(handle, "KBLC")) {
> -		if (!eval_kblc(priv->adev->handle, KBD_BL_QUERY_TYPE, &val)) {
> -			if (val == KBD_BL_TRISTATE_TYPE) {
> -				priv->features.kbd_bl = true;
> -				priv->kbd_bl.type = KBD_BL_TRISTATE;
> -			} else if (val == KBD_BL_TRISTATE_AUTO_TYPE) {
> -				priv->features.kbd_bl = true;
> -				priv->kbd_bl.type = KBD_BL_TRISTATE_AUTO;
> -			} else {
> -				dev_warn(&priv->platform_device->dev,
> -					 "Unknown keyboard type: %lu",
> -					 val);
> -			}
> +		int ret = ideapad_kbd_bl_kblc(priv, KBD_BL_OP_QUERY_TYPE, 0);
> +
> +		switch (ret) {
> +		case KBD_BL_TRISTATE_AUTO:
> +		case KBD_BL_TRISTATE:
> +			priv->features.kbd_bl = true;
> +			priv->kbd_bl.type = ret;
> +			break;
> +		/* KBLC does not define KBD_BL_STANDARD. */
> +		default:
> +			/*
> +			 * Stubbed method. The device either has no keyboard
> +			 * backlight or exposes it via a non-ACPI interface.
> +			 */
> +			if (ret < 0)
> +				break;
> +
> +			dev_warn(&priv->platform_device->dev, "Unknown keyboard type: %d\n", ret);
> +			break;
>  		}
>  	}
> 
>
> ---
> base-commit: fea9dfe6c4d93dc3f4b4b3534dc25bf283eaef08
> change-id: ff0c0f96-ideapad-refine-kblc-b84742028289
>
This looks good to me.
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Mark
