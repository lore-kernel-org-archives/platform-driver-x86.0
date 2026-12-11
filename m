Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009266;
	b=jkoY69rRyEY5k9duA7uSXZaoUerVB4WGouKcYY3tqKJf5axGjYqS/WZ9CbpoBt6ZkVs7
	 zUK7juOMNdl30vVWoADeQoheYesHwM37Nchm2W4TQh8NheszM/LdvidplCFI1ij8V2huX
	 QG7xdpcJ6g7CbAC8Qa8zgmhWKoo1LRPtnMo8ahr3Se4JVySEPEv6qaLboINAaNQ5ufJT/
	 4G4g0fEcQfTrRrYRI1rS9rGqICAUy125eXiQ6yunhpZUqAj+B5Stmk2zKkr0Mm2eSL3fV
	 iRM6IRlMhiXGRH5JiFLTRJrwjVZ4KJdu/vbisXJGBvaj5chcqY4M8aR+Y3RZnrYG7Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009266;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=0InRgYU6ZwgBFSJwJ5kgTroa0oHV45Y8Rn3A7gYggxo=;
	b=Vhu7Qhkt1tioBKIWrF9PV+nSLPfehy2Q5JRfRshgKN8SXzGZLn39sZlj2cGGKl0LpDsI
	 VDbv6Srsi5i4kx2bjnBS0CuiVacS/OLcMTdZ4cKJnlvGWfV0O/l5+e3G+c5PJoCHozPWr
	 k+wDPIVqI/p7I7k4wtidfffLgPjRiOXLOuqskZR/6JFX24W56GNHxjf+1cnDwGz/UscPV
	 Eu77nPbxCdiAeVOQwph/EKowbbjY2uqDp7pQXsgQlwFv94Tvm2w4ptysRykefSrXsue/Z
	 yBDbeaR1G/1tZgdWlk+efzu0aDPa2xeZcMTgw8DMzSIRQXEvsjdn4RJwxca7pxkWzmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=KiHMeJMA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69522606A325;
	Fri, 11 Dec 2026 17:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69522606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=KiHMeJMA
ARC-Seal: i=1; a=rsa-sha256; t=1797009257; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=KduHzWtln4pM0215csj/6yCBfE6ux28RPfAzP8bMx2f3zPMAz8JnJRzwRP2HyB9zIwEt5FZk+DA1RK/esFN3JsWUI4fYzOlbEOEJZmSSYF6E0fIhPAy/6x4zeYmQZ77HzmwYvTLDppZZ5F1besPR4A6IG9VyqrASwzHpHoK60eE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797009257; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=0InRgYU6ZwgBFSJwJ5kgTroa0oHV45Y8Rn3A7gYggxo=; 
	b=FDVUmvGn6s9f3IbmTfL+SwkVHpx4g+fM0HZB7mk0bb3TOhMIjPvnBWytV7dwW2Pvg9Jzpn/Q26W/hPCoKPo8RYtoJvr7WbodHSuXVg7x55u9QDwjDCtM5DkszTZfryYAxi6FeyXxLKTED35BqDj6lJv8rs0nGJmSng32Oj83zvY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=KiHMeJMAV7WHgDuX6wQxzVOPpOZ/fLML4or+CrGE9ORNIxTdbWsiL1+ZRykE5BxypBSspNAGHWWFMiwywu5VIX3rgw+cbBOWRsxvBUSFhGrT7jL0pDoRyPuP13aSG0uNcXaaXvX12s/diK4N2sZJBCIYBZXNtJeA1GqNlgJM56ZRMGGJsUK7CP2dw3m0Qr2oHbCXrXkpsya2JzTUUYzhToAlBl+2JwMLHQazFvpHYMNuz/NkMleg92qmRqJXauPwONKYAD17bXBECMa60pGCEI9ibzCB43ZjUx1hFlH1OR6Z9nRaXHax2uhP6odUIhNBKHRmyo0hS1CzPJVbxRx+Lg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=0InRgYU6ZwgBFSJwJ5kgTroa0oHV45Y8Rn3A7gYggxo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17970092554535.248675151312227;
	Fri, 11 Dec 2026 09:14:15 -0800 (PST)
Message-ID: <12b1c51a0989bcb4fa0b1ed8e118c82905796fe1.camel@rong.moe>
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Expose fan sensors
 without Fan Test Data
From: Rong Zhang <i@rong.moe>
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans de Goede
 <hansg@kernel.org>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>, Mark Pearson
	 <mpearson-lenovo@squebb.ca>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
In-Reply-To: <20261211141553.762523-1-karpenkovladyslav227@gmail.com>
References: <20261211141553.762523-1-karpenkovladyslav227@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sat, 12 Dec 2026 01:09:08 +0800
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

Hi Vladyslav,

Thanks for working on this.

On Fri, 2026-12-11 at 15:15 +0100, Vladyslav Karpenko wrote:
> Currently lwmi_om_hwmon_add() hides every fan channel that lacks
> min_rpm/max_rpm from LENOVO_FAN_TEST_DATA unless expose_all_fans=3D1 is
> passed. This hides dummy fans on devices that provide Fan Test Data
> and broken fan entries on devices where GetFeatureValue() fails, but it
> also hides working read-only fan RPM telemetry on laptops without
> usable Fan Test Data.
>=20
> For example, on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW),
> LENOVO_CAPABILITY_DATA_00 advertises fan RPM attributes 0x04030001 and
> 0x04030002 with capability 0x07 (VALID|GET|SET), and GetFeatureValue()
> returns live RPM values (EC0.FA1S * 100 and EC0.FA2S * 100). However,
> capdata00 does not advertise Fan Test (0x04050000), the
> LENOVO_FAN_TEST_DATA GUID is absent, and SetFeatureValue() for those
> attributes is a no-op returning 0. As a result, fan monitoring is
> hidden by default and the driver logs:
>=20
>   fan reporting/tuning is unsupported on this device
>=20
> Track whether a non-empty Fan Test Data list was delivered.=C2=A0
>=20

You are talking about emptiness here but your code checks against
NULLability. Please rephrase the commit message.

> When it is
> present, keep hiding channels absent from it so dummy fans remain
> hidden. When no usable Fan Test Data list is available and
> expose_all_fans is not set, probe readable channels via
> GetFeatureValue():
> - Also treat U32_MAX (0xFFFFFFFF) in lwmi_om_fan_get_set() as -EIO,
>   since some Lenovo firmware signals unavailable fan RPM with all-ones.
> - If the probe fails, hide the channel as before.
> - If the probe succeeds, clear LWMI_SUPP_SET and expose the channel
>   read-only (fanX_input and fanX_div only). Clearing LWMI_SUPP_SET
>   preserves the existing module parameter contract so that
>   relax_fan_constraint=3D1 alone cannot expose an unverified or stubbed
>   fanX_target without expose_all_fans=3D1.
>=20
> Note that the GetFeatureValue() probe only filters WMI/ACPI evaluation
> errors and U32_MAX sentinel responses; it cannot distinguish a firmware
> returning 0 as a stub from a legitimately stopped fan, so this relies
> on capdata00 GET capability when Fan Test Data is unavailable.
>=20
> Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
> ---
> Notes:
> - Independent of the zero-valued firmware_attributes patch (both apply in
>   either order on pdx86/review-ilpo-next f5982feac39a; this patch also
>   applies cleanly to for-next).
> - Live-tested on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW, capdata00 has
>   0x04030001/0x04030002 =3D 0x07, no 0x04050000, no FAN_TEST_DATA GUID) w=
ith
>   an equivalent v7.3.6 backport across all parameter combinations:
>     * default: RO fan{1,2}_{div,input} (live 1900->2900 RPM), no warnings
>     * relax_fan_constraint=3D1: RO only, no fanX_target (only the expecte=
d
>       unconditional "fan RPM constraint relaxed" warning)
>     * expose_all_fans=3D1: RO + "fan tuning disabled due to missing RPM
>       constraint" warning
>     * expose_all_fans=3D1 relax_fan_constraint=3D1: fan{1,2}_target (0644=
)
>       exposed (note: SetFeatureValue is a no-op returning 0 on this BIOS)
>     * sysfs unbind/bind cycle of DC2A8805-...-25: clean re-registration
>   Compile-tested with W=3D1 on review-ilpo-next.
> - Question for Rong Zhang / Derek J. Clark: are there known models withou=
t
>   LENOVO_FAN_TEST_DATA whose capdata00 advertises dummy fan channels that
>   return 0 on GetFeatureValue()? If so, happy to narrow this fallback
>   (e.g. DMI allowlist) instead.

I haven't seen such devices.

>  .../wmi/devices/lenovo-wmi-other.rst          |  5 ++
>=20
>  drivers/platform/x86/lenovo/wmi-other.c       | 69 ++++++++++++++++---
>  2 files changed, 65 insertions(+), 9 deletions(-)
>=20
> diff --git a/Documentation/wmi/devices/lenovo-wmi-other.rst b/Documentati=
on/wmi/devices/lenovo-wmi-other.rst
> index 011054d64..d39bfae3d 100644
> --- a/Documentation/wmi/devices/lenovo-wmi-other.rst
> +++ b/Documentation/wmi/devices/lenovo-wmi-other.rst
> @@ -46,6 +46,11 @@ The following HWMON attributes are implemented:
>   - fanX_input: current RPM
>   - fanX_target: target RPM (tunable, 0=3Dauto)
> =20
> +When LENOVO_FAN_TEST_DATA is unavailable or provides no usable data,
> +readable fan channels are exposed read-only (fanX_div and fanX_input)
> +by default; fanX_target remains hidden unless both expose_all_fans and
> +relax_fan_constraint are set.
> +
>  Due to the internal RPM divisor, the current/target RPMs are rounded dow=
n to
>  its nearest multiple. The divisor itself is not necessary to be a power =
of two.
> =20
> diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x=
86/lenovo/wmi-other.c
> index 60c8a03f6..32562d70a 100644
> --- a/drivers/platform/x86/lenovo/wmi-other.c
> +++ b/drivers/platform/x86/lenovo/wmi-other.c
> @@ -202,6 +202,7 @@ struct lwmi_om_priv {
>  =09struct {
>  =09=09bool capdata00_collected : 1;
>  =09=09bool capdata_fan_collected : 1;
> +=09=09bool has_fan_test_data : 1;
>  =09} fan_flags;
> =20
>  =09enum power_supply_charge_behaviour charge_behaviour;
> @@ -211,19 +212,25 @@ struct lwmi_om_priv {
>  };
> =20
>  /*
> - * Visibility of fan channels:
> + * Visibility of fan channels (assuming required GET/SET capability bits=
):
>   *
> - * +-------------------+---------+------------------+-------------------=
----+------------+
> - * |                   | default | +expose_all_fans | +relax_fan_constra=
int | +both      |
> - * +-------------------+---------+------------------+-------------------=
----+------------+
> - * | canonical         | RW      | RW               | RW+relaxed        =
    | RW+relaxed |
> - * +-------------------+---------+------------------+-------------------=
----+------------+
> - * | -capdata_fan[idx] | N       | RO               | N                 =
    | RW+relaxed |
> - * +-------------------+---------+------------------+-------------------=
----+------------+
> + * +-------------------------+---------+------------------+-------------=
----------+------------+
> + * |                         | default | +expose_all_fans | +relax_fan_c=
onstraint | +both      |
> + * +-------------------------+---------+------------------+-------------=
----------+------------+
> + * | canonical               | RW      | RW               | RW+relaxed  =
          | RW+relaxed |
> + * +-------------------------+---------+------------------+-------------=
----------+------------+
> + * | -capdata_fan (RO probe) | RO      | RO               | RO          =
          | RW+relaxed |

s/ (RO probe)//

> + * +-------------------------+---------+------------------+-------------=
----------+------------+
> + * | -capdata_fan[idx] / err | N       | RO               | N           =
          | RW+relaxed |
> + * +-------------------------+---------+------------------+-------------=
----------+------------+
>   *
>   * Note:
>   * 1. LWMI_ATTR_ID_FAN_RPM[idx].supported is always checked before expos=
ing a channel.
> - * 2. -capdata_fan implies -capdata_fan[idx].
> + * 2. When no usable Fan Test Data list is delivered, readable channels =
that pass a
> + *    GetFeatureValue() probe are exposed read-only by default (LWMI_SUP=
P_SET cleared).
> + * 3. When a Fan Test Data list is delivered, channels absent from it ar=
e treated as
> + *    dummy fans and hidden unless expose_all_fans is set.
> + * 4. expose_all_fans bypasses the GetFeatureValue() probe.
>   */
>  static bool expose_all_fans;
>  module_param(expose_all_fans, bool, 0444);
> @@ -279,6 +286,8 @@ static int lwmi_om_fan_get_set(struct lwmi_om_priv *p=
riv, int channel, u32 *val,
>  =09=09return err;
> =20
>  =09if (!set) {
> +=09=09if (retval =3D=3D U32_MAX)
> +=09=09=09return -EIO;

This needs a dedicated patch beforehand. Please submit a series in the
next revision.

>  =09=09*val =3D retval;
>  =09=09return 0;
>  =09}
> @@ -488,6 +497,39 @@ static const struct hwmon_chip_info lwmi_om_hwmon_ch=
ip_info =3D {
>  =09.info =3D lwmi_om_hwmon_info,
>  };
> =20
> +/**
> + * lwmi_om_fan_probe_ro() - Probe a fan channel for read-only reporting
> + * @priv: Driver private data
> + * @channel: Fan channel index (0-based)
> + *
> + * When no usable Fan Test Data list is available, verify that reading t=
he
> + * channel via GetFeatureValue() succeeds before exposing it read-only.
> + * Note that this filters WMI/ACPI evaluation errors and U32_MAX sentine=
l
> + * values, but cannot distinguish a firmware returning 0 as a stub from =
a
> + * stopped fan.
> + *
> + * Return: true if the channel can be exposed read-only, false otherwise=
.
> + */
> +static bool lwmi_om_fan_probe_ro(struct lwmi_om_priv *priv, int channel)
> +{
> +=09u32 rpm;
> +=09int err;
> +
> +=09if (!(priv->fan_info[channel].supported & LWMI_SUPP_GET))
> +=09=09return false;
> +
> +=09err =3D lwmi_om_fan_get_set(priv, channel, &rpm, false);
> +=09if (err) {
> +=09=09dev_dbg(&priv->wdev->dev, "fan%d read probe failed (%d)\n",

"fan%d read probe failed: %d\n"

With these fixed:

Reviewed-by: Rong Zhang <i@rong.moe>

Thanks,
Rong

> +=09=09=09LWMI_FAN_ID(channel), err);
> +=09=09return false;
> +=09}
> +
> +=09dev_dbg(&priv->wdev->dev, "fan%d read probe succeeded (%u RPM), expos=
ing read-only\n",
> +=09=09LWMI_FAN_ID(channel), rpm);
> +=09return true;
> +}
> +
>  /**
>   * lwmi_om_hwmon_add() - Register HWMON device if all info is collected
>   * @priv: Driver private data
> @@ -521,6 +563,12 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *p=
riv)
> =20
>  =09=09if (!expose_all_fans &&
>  =09=09    (priv->fan_info[i].min_rpm < 0 || priv->fan_info[i].max_rpm < =
0)) {
> +=09=09=09if (!priv->fan_flags.has_fan_test_data &&
> +=09=09=09    lwmi_om_fan_probe_ro(priv, i)) {
> +=09=09=09=09priv->fan_info[i].supported &=3D ~LWMI_SUPP_SET;
> +=09=09=09=09continue;
> +=09=09=09}
> +
>  =09=09=09dev_dbg(&priv->wdev->dev, "missing RPM constraint for fan%d, hi=
ding\n",
>  =09=09=09=09LWMI_FAN_ID(i));
>  =09=09=09priv->fan_info[i].supported =3D 0;
> @@ -592,6 +640,7 @@ static void lwmi_om_fan_info_init(struct lwmi_om_priv=
 *priv)
> =20
>  =09priv->fan_flags.capdata00_collected =3D false;
>  =09priv->fan_flags.capdata_fan_collected =3D false;
> +=09priv->fan_flags.has_fan_test_data =3D false;
>  }
> =20
>  /**
> @@ -630,6 +679,8 @@ static void lwmi_om_fan_info_collect_cd_fan(struct de=
vice *dev, struct cd_list *
>  =09if (!cd_fan_list)
>  =09=09goto out;
> =20
> +=09priv->fan_flags.has_fan_test_data =3D true;
> +
>  =09for (i =3D 0; i < LWMI_FAN_NR; i++) {
>  =09=09err =3D lwmi_cd_fan_get_data(cd_fan_list, LWMI_FAN_ID(i), &capdata=
_fan);
>  =09=09if (err)
>=20
> base-commit: f5982feac39a9181dfacf83bd3ee93b6ec79c14c
