Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798565023;
	b=o+sfbi+iRMxUmaLsNsSvtWgaNlqw6h7xT0+h21KrNmpSBOdo05z36YfKKGzKqFSgrwyw
	 /qGcyOtQH8uLi/p0mm0B+rwI65j4exUP8sPnj5UnRRGKhemQSa9BZmRl6aEeg9XcHWN2C
	 mRUEoQrtu7795wIP9Zb5AilEahIwnIxcEoTOVdYZE/w1waicrtgauWZefXmRoR6m4C9nW
	 tfTKUqQ9tKzm6IJc98iWeWOxU1X8S6vFdc9KYZRhjg5Xed2c27euMZve1InUgHuFc61+M
	 i1miF0SO2q710OjGXobfHeybfwSN3HnhL560BRHUqf+63mhrwnUPciWqiMHyhi4Qz/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565023;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=cAioJIR9cEdvj/Hl9LNW5NpYNXWNcl9nCDW9JF2wcEk=;
	b=bp4xL2C9GYS5+XDhor9ar3LQ43NTHnGiYKdl9dNfUficyM2QGjabHwNFJe0sGv/C4NWm
	 LnD9oKd1Ic6hH3luruCcIdFGNEc3ilFkKpmE1IGVsMTyRS+kOiDtFXMNjvRByszcStZ+B
	 BNYzg6IGGzhIK9zlWSMPO32KQUFNU+oAMLBHba/hGu8q3zSQtNzCRi+lkLXEk7qZvtk4x
	 S6ruqvYERr0AxKW1WegONg4KayKimAq9Fe4BM84lEWkSjhwNK7OFK59bVOwYJ+mykO5K5
	 g2jBUAwjWdA2RAkgXo3PH4heN7LC3TMIeYioZu+Mo0WmMUPCjOF5IwmglEy+vbolYCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b="QUp/HZXe";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F21606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 17:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F21606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=QUp/HZXe
ARC-Seal: i=1; a=rsa-sha256; t=1798565015; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=YKOoWSrNnfM4lZaW2thNZsaJrSI2isAeKIe7YhjCXlv0kBlhqwQs4AIwjn9oQtiq4PVTJKfpKCYcF75yrgCpBpZ2Y58UnN5J79H1jP86C4WfvSsG346pq52xleQAHftgziIqUJ3dk226B6eGYy0DnLHKAnmkAmzHhwBynINIt2w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798565015; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=cAioJIR9cEdvj/Hl9LNW5NpYNXWNcl9nCDW9JF2wcEk=; 
	b=VbTnbwE2pXwnIXgJ5fxnqXVONT6BdScxAuuhNYXrkaaDYOAZvX+lYaEiRd/87+ty0MxcyOfxn4SgY0ZIUAfhxXBCyqlyH/o30WnH+eWYC2xRLJc7h6GudKkTq65dKFjsxErDCn+XOsRnmJmEIUIyV8gvDzHqlDza1XTyD1vQI9c=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=QUp/HZXeeKyaWofNzVrbFVpz3BRclz5PToxYzDpeHWuU/4uRX1JjlkVksTmMg3q8Y5GkLBPPUt5xzawq8Bds7MraUoH+wAUnwwSWOrG7mrHFEHyabqQT9i87AjTEuJH3JIK2ofxKHwLmkMU8wsyiDKEllz8pgoaLTkF2Kj7CsJ6tGzoMEYjSuUjEoes0ETWyU/ApoTu5g/2zKjrd1ZPEzLG+2yNWapEXGPBTDYNZUX+LqESjsoqZafP4aK/8cr7OAhqHCGru9IDc6pScmLWohlKz2lSFZMa7kElxmLtiSgI+ktOQiOJktqYd7Ta6s7d+vHLPy+2MD2g72zH1Ho/Pjg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=cAioJIR9cEdvj/Hl9LNW5NpYNXWNcl9nCDW9JF2wcEk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798565013432284.94201396324354;
	Tue, 29 Dec 2026 09:23:33 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] platform/x86: x86-android-tablets: Associate GPIO
 nodes with suppliers
From: Rong Zhang <i@rong.moe>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
 platform-driver-x86@vger.kernel.org, i@rong.moe, dmitry.torokhov@gmail.com, 
 bartosz.golaszewski@oss.qualcomm.com, dakr@kernel.org, 
 andriy.shevchenko@linux.intel.com
In-Reply-To: <20261229112119.738412-2-mauriziocasciano7@gmail.com>
References: <20261229112119.738412-2-mauriziocasciano7@gmail.com>
Date: Wed, 30 Dec 2026 01:23:27 +0800
Message-Id: <179856500743.638923.9395947799678708726.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Maurizio,

Thanks for working on this.

On Tue, 29 Dec 2026 12:21:20 +0100, Maurizio Casciano wrote:
> GPIO controllers are already registered when the tablet driver
> attaches secondary software nodes. Setting the secondary pointer
> alone skips software_node_notify(), so fw_devlink cannot resolve
> the supplier device for GPIO references to those nodes.
> 
> On a Yoga Book X91L with the two actuator clients described by
> software nodes, both probes remain deferred waiting for INT33FF:00
> and INT33FF:01 even though both controllers are bound.
> 
> Use device_add_software_node() to notify the software node core and
> pair it with device_remove_software_node() in the existing cleanup
> action. Keep the node group registered until all nodes are detached.
> 
> Fixes: 37e586675993 ("software node: add fw_devlink support")

Does the patch need to be backported to stable/LTS? If so, add
Cc: stable.

> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
> ---
> This prerequisite is separate from the Yoga Book board descriptions.

Since this is a prerequisite, why sending it in a separate patch?

Please arrange dependent things together, so that maintainers can track
patches easier.

Other than these:

Reviewed-by: Rong Zhang <i@rong.moe>

-- 
Thanks,
Rong

