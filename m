Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724889;
	b=WbcFGImNps48+EsOYSeLZC2V10/Swx0K3duzUcIn1ebQ8GbvfvoZipa0frZCdfS64V5V
	 /IBB49uDnF7ZBzEhLutm2EGocJnG/YNifRoIBGSzTzoDKNyLPinyBkncGuJ/HQNoYUsUF
	 +GZtiva9IhLluKdTugjZRVdrH8sNdi+2fnkC6k9NvOPsiWzVdeoh5uY1AedoXkrZVngeE
	 zf4JRzY1r9z15RdfSXfAQWNO0Vv0wLITPHZ/gdiwQ9u8+B5uBiKJvzp5KkwzvsGxEHlVB
	 1F0yI8/7mCh2lfQCeUspA0QEl4hy1kKKOj/L6H0iHOEA3joO2xeugAA7Vkmv3xzZvDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724889;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=obqzGcP81K9JJAPDHZkT7NqzAHUHOjFBl/zOLCZ+uas=;
	b=ZXt/U76rFiKWTdyAhDgL6ZM1F2jdcWvNrpSbU06//QuJRJnl6xaYw4/GA5rZhDY5Idpf
	 JcQNXblTEReDUD25LWVKItchzxaAbbbWblakKWq068JaRwcALeYaqEBUu9lyCSmnStFj9
	 uVr0LrS+VA3cZiWuHKeFD5SPrL2S54H/EfyoMrFxpRO+rrPOinei9TXAXLjv4iRcHTJZC
	 5sn61m3rAwRYmDu+IrO2CHOGurWweq0uEwzBHQ3hJMnOoLAw9rZYvpIGbAH5rO7jubpfL
	 Ud/0EholpG3gLYX/Lywd+7nd8yoHDO0VcqLUXLcPkHcrR9FaH4lALVCB/+CIRChBIJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PasnobhS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C44606A32D;
	Tue,  8 Dec 2026 10:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PasnobhS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796724889;
	b=u8LtRshlUrZkkZ5XH1gCauKZerRs1pajVlAP9yRnqUW0dmDJrvwZo3yFgGdbwkz3ZFI9
	 OrLPlTkWUfNv+26RC77G9hyHP/CCGLXYmKBeEhfgk/RSAK5kCUXqvQw79hwUJgasGvcrj
	 9gf0TBTaT1pOrM6K276GT/zfcVGhg9XfZf13YFv8B+Jb0fqC0SOXfXqiKKE0yH5C7Jees
	 S5U25/WFEoM+EiPSb7+DkpBcshaIg3z2m+SYBvjH8d2WDnY/R5E37ek6M4cBbaVcASrzm
	 3xMw7AJ3J0+qQG1MMdCydOjqdglsOCkVXXp3RzwXcp9U2av4wVDMkw54QEUM4hRdhaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796724889;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=obqzGcP81K9JJAPDHZkT7NqzAHUHOjFBl/zOLCZ+uas=;
	b=I8/8kqnvhfbIeQiiUIzooHt8HwgKhFYhV0odmaQXzBjWKPrQOI3kTHEYrUAG4PvL5jMu
	 zVrpTJ4z6KQfynVe3bvZAZH5q7wcDwOfcixwCOdYzdsz5VTinvqiq5vowPQgpRWqhTCCU
	 TbENTl2M8XI8zjgkbME13d+aFVhnLvObZTAbW+R7HOS9DWaOWKwPMTyIPSltEuxDFrt8+
	 N/W3mYFmSUgya0Gf3DZclS7Tyb+bmicouglLkF9Pm/T04SF99l0z6T4kw/ZkXtFRU2rfw
	 a75fAFpYBJUxLNA9iD+8CEsb8vrchtuoXcMK0oZSqDjilaof9odVb5PTXzWlw6v0FMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF0961F00936;
	Tue,  8 Dec 2026 10:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724889;
	bh=obqzGcP81K9JJAPDHZkT7NqzAHUHOjFBl/zOLCZ+uas=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PasnobhSH0E5WiC4OHVUWH+Emljz/yv+tKN/mhn9gluynpAbOPNxAkUSsNgXgE7mr
	 QwabpcpN9bYJLfJTCFadulhnx6r4TjhmgEfByK+ukbcPCZYYQCmJ3bSJKibLrwH6J4
	 dxjPgxY+r+2QaWM+WKvTksOgg8CsndJB+Yg1WSCKAHWDRLzCyvIH5hI347GcLsITuG
	 RkoxsRh/k39Lnd3SwJly2ZlZRWcyFNnptAEgzTo57DDl7tX59bhlylO70ANWn3MV0o
	 1fqUHHSW5dIPKJfs67LZ/nZuFfqcExICov9m6S6x6W1Yneg8Q8sDlp3DkdpJLkkb4X
	 K3pBUcvUYOp2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3AFAF5127A;
	Tue,  8 Dec 2026 10:14:48 +0000 (UTC)
From: Nick Dowsett via B4 Relay <devnull+nick42d.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 18:13:39 +0800
Subject: [PATCH v3 1/5] platform/wmi: document ZERO_SIZE_PTR for empty
 output buffers
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-rust-wmi-v3-1-d9a4439612ed@gmail.com>
References: <20261208-rust-wmi-v3-0-d9a4439612ed@gmail.com>
In-Reply-To: <20261208-rust-wmi-v3-0-d9a4439612ed@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: platform-driver-x86@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Nick Dowsett <nick42d@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796724886; l=1825;
 i=nick42d@gmail.com; s=20261127; h=from:subject:message-id;
 bh=LmrFIP5giug2UO8Z0y+WhKIpk/wxvRzS2k859xGNEts=;
 b=T33BTIc1damIZMaujj5zf5u4ngmmha3YG8n3udffERxbiEboaftXi8T4RP9vbt2jfO3UfUnWh
 wxHXF4yqGf1Dmz9YbTiKwwRd8wOwfpJBVHIFe3MgT8Eeo2K/DiCbAH4
X-Developer-Key: i=nick42d@gmail.com; a=ed25519;
 pk=rewGRrQm8GTjt8ii+wLiI2tUWP5gtTF4pntVEMNXrj8=
X-Endpoint-Received: by B4 Relay for nick42d@gmail.com/20261127 with
 auth_id=1660
X-Original-From: Nick Dowsett <nick42d@gmail.com>
Reply-To: nick42d@gmail.com
Content-Transfer-Encoding: 7bit

From: Nick Dowsett <nick42d@gmail.com>

Documents the invariant on output wmi buffers that data pointer is set to
ZERO_SIZE_PTR when length is zero. This assists with Rust safety proofs.

Signed-off-by: Nick Dowsett <nick42d@gmail.com>
---
 drivers/platform/wmi/core.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/wmi/core.c b/drivers/platform/wmi/core.c
index ec1a51f08e02..f316274518e6 100644
--- a/drivers/platform/wmi/core.c
+++ b/drivers/platform/wmi/core.c
@@ -373,8 +373,9 @@ EXPORT_SYMBOL_GPL(wmidev_evaluate_method);
  * @min_size: Minimum size of the method result data in bytes
  *
  * Invoke a WMI method that returns values, the caller must free the resulting
- * data inside @out using kfree(). Said data is guaranteed to be aligned on a
- * 8-byte boundary. Use wmidev_invoke_procedure() for WMI methods that
+ * data inside @out using kfree(). The data pointer is guaranteed to be 8-byte
+ * aligned and non-null, even when length is zero (in this case, %ZERO_SIZE_PTR
+ * is returned). Use wmidev_invoke_procedure() for WMI methods that
  * return no values.
  *
  * Return: 0 on success or negative error code on failure.
@@ -570,8 +571,10 @@ EXPORT_SYMBOL_GPL(wmidev_block_query);
  * @out: WMI buffer to fill
  * @min_size: Minimum size of the result data in bytes
  *
- * Query a WMI data block, the caller must free the resulting data inside @out
- * using kfree(). Said data is guaranteed to be aligned on a 8-byte boundary.
+ * Query a WMI data block, the caller must free the resulting data inside
+ * @out using kfree(). The data pointer is guaranteed to be 8-byte aligned
+ * and non-null, even when length is zero (in this case, %ZERO_SIZE_PTR is
+ * returned).
  *
  * Return: 0 on success or a negative error code on failure.
  */

-- 
2.56.1


