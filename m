Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24385606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 10:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W3hitQ9t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEB8210F7AF;
	Tue,  1 Dec 2026 10:58:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC8FD10F7AF
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 10:58:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796122695; x=1827658695;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=KdUghNuGENGkwnvI6b60QeSnm+3jB+xx2y6nv0PBuRI=;
 b=W3hitQ9teppXJTpSW25X3d0GMeCn+sp5a2JJQErDgiHQR6xfF0I1k2xN
 U10QSWvPzLqY2GzHfwDP1vumvU968rEAW+RjUT4JDQ09ylKh7dzDo2vXy
 tpScw/vEoSVRFZBNMoIlLpdbYWT8I2q8TfUjgusXtR6V/LK7a5F3bBRIC
 E3g2rOn6BaO5x+BB4CjayXi6X3nR0D0/3lxrICZsU3NhLLmHtkDvKOiU9
 YAvdb9aYinaDfx5xm+CJ7+apLr9OaQd1qEvSzMds2QvbS+P2tTtEZPdUF
 JOCl/AAZok6m5KA8fewgU/NqWQlX174leXAxNjkmcJ3pi6DM/Mh9hRuvv Q==;
X-CSE-ConnectionGUID: CZRkRKtRQBGxV1GxPGkS1Q==
X-CSE-MsgGUID: fWNL8onxQ82gTZ+e9xziFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4876682"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4876682"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 02:58:13 -0800
X-CSE-ConnectionGUID: vBFXvH00Q3q3m8Knx76LYg==
X-CSE-MsgGUID: WJ0hcerZRTCNdfzCmhanTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13081047"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 02:58:13 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 02:58:12 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 02:58:12 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.21) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 02:58:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jCdLtzKAHGe6eVYYlqsSRnF/sFLIj6Od+3JBZPiRUJyI8N43d/0H6rfiHbs9nTHnLFpTi8z+KeqvpOcnYhBA52HP0HYgOLRKamARjL0PKqhveuExwMBi3kP2ZV36uTuKahQfI4l5yDzNKOM8MmijSBg7//1SEvzTaHGM37xyAiEIKWnxXVsKAJ5snMEx4K7mLlk1gwhmTnRTlarXRmvULQWiaRf2nqexTv2tec2zcqUt8VceANHb1e7ueIQRtNlH7xZnAdMrVS7NDyeIA6/tc9+GMD7O796TILRD1TPzTgF2YSyu5koU+/ZiR2B+vkJSiUDW89lv8Xx+ejFfwWt6kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KdUghNuGENGkwnvI6b60QeSnm+3jB+xx2y6nv0PBuRI=;
 b=vGA4yrFILh2vPmTVRkn5jD+mnq1LuaTkvLeK54mnhK3M0KR59v8mrfkLNeM2/2Wx+XjtNm6MFrUczYKh0lmgjG8cy/1TlZfmY/X3DcBwuuHHZEJqKOdamvEu9RVjyKgrImozyJVUyPVUs0IYpliu0Y1r8x3mK/O1ksBKZED4LPS882bF8WF3hyNHTDQdqedIomJJ3yY3kExw8MWWySlAr3GsPFAWAH0FMYJHTF947EqSXpw0AfEdqU77qhaLV6Mtn99+LiSDUDdUE0Gvh/1kyvnTxOrFcTWr0lFbgoaUa36fwm/myWtPPv9zvlC9oRHpBrPliUuVM+mE1dRt++GOIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CHBPR11MB250747.namprd11.prod.outlook.com
 (2603:10b6:610:408::12) by CO1PR11MB5204.namprd11.prod.outlook.com
 (2603:10b6:303:6e::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 10:58:08 +0000
Received: from CHBPR11MB250747.namprd11.prod.outlook.com
 ([fe80::554b:b2f8:6717:77bd]) by CHBPR11MB250747.namprd11.prod.outlook.com
 ([fe80::554b:b2f8:6717:77bd%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 10:58:07 +0000
From: "Gupta, Anshuman" <anshuman.gupta@intel.com>
To: "Nilawar, Badal" <badal.nilawar@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "Jadav, Raag"
 <raag.jadav@intel.com>, "Tauro, Riana" <riana.tauro@intel.com>, "Koujalagi,
 Mallesh" <mallesh.koujalagi@intel.com>, "Iddamsetty, Aravind"
 <aravind.iddamsetty@intel.com>, "heikki.krogerus@linux.intel.com"
 <heikki.krogerus@linux.intel.com>, "Ghimiray, Himal Prasad"
 <himal.prasad.ghimiray@intel.com>
Subject: RE: [PATCH v2 1/5] drm/xe: Request cold-reset recovery on AMC thermal
 trip alert
Thread-Topic: [PATCH v2 1/5] drm/xe: Request cold-reset recovery on AMC
 thermal trip alert
Thread-Index: AQHdgXPzsozdTFFmW0CfOEoSma2A4LdH/wpg
Date: Tue, 1 Dec 2026 10:58:07 +0000
Message-ID: <CHBPR11MB250747C8529FF37F86A929D437954D2@CHBPR11MB250747.namprd11.prod.outlook.com>
References: <20261201091109.1343470-7-badal.nilawar@intel.com>
 <20261201091109.1343470-8-badal.nilawar@intel.com>
In-Reply-To: <20261201091109.1343470-8-badal.nilawar@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHBPR11MB250747:EE_|CO1PR11MB5204:EE_
x-ms-office365-filtering-correlation-id: 91ff99d5-a6ed-4e0e-4345-08df4f99fb7b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|261009223027099003|22082099003|56012099006|10067099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: hW+WTaAcjFuXfAjkEVv98wvddTMQvd61KSWP0trmCflrcR79fs3s5ewxig+jAk1Ta8vq1rQDttWDaQDA+MBnVXVScZ9wxja3ClqeEna2JUIiTKpwRvf/leh/bWY3decH+Ou04nFWUxVKKzTpTQkjYbhVkmiBRIJ0oEJ9YheqCkwNHVdeDmf92aH3Q/ziZRUDCLIDcSfn9lC/sstMmHXzaNBF7xrXicgHWtdNX/pRJ24RvNiC286z8WqVqB19S2UYNc0DLoTW8ys/h01cmtjCDIJSDLBQGIIP4xkdQ86ApFQ8EEhO5nv6MdY0FHkgLDGXe+unlWmZndfcHJ9tyRLVWpmTg4CKU5SU/r6YF48yo0hvZaAsS8W4z8IZVMfkxPHJfiN3RL1R1V25/xKVTb36wCoWCPUUftjSWT8XBTqUzrpgR/Lu3nZxKzyTPemcY44W+fGwaRH5SZoWFmqplOQSwrhCl4Yx2UTzI25d6ZUIr0450Cu/QtChzKYTZ4MnM+Cm9LtuWQrmH/VqbhMyDzE3XeS21hNt8+GXiam4PlqeFvMP0WVZ/iw67etR0Gv91sR0IBrIwbw70r183jFBtDOiMYNvTJu5wMLbeYIp5Z4FzEEc9EF1UD4Mf8Za6zTznn0bctR40U1oZEBae33H4xfjWCqumGJyZiWqJvwKNELpfDEHZ1g6AYzupEYQDtPm/35JeTrmwiSOz5N3gCK3+UhEc18uls3Y1/5BOlkyS4Dh1WQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHBPR11MB250747.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?b5sevPZzDR14rvSul+ivIdckQqXqvAzJuOuj0IkYCwWrfwmNx8dxWRhqEUNl?=
 =?us-ascii?Q?fZVCFtDosTFKbaJa5fuiNLbnFTIQas/RYqTixQ9bW/yQEy6uPBRAx7yHbZbZ?=
 =?us-ascii?Q?U0wz7Cih6dnJt2idNQbOF7uZM4uleSG+NmmflJIK36wXNKxNxrV/bQ3XR5vO?=
 =?us-ascii?Q?LAyERJfP/p3af+eYmWkyUcHU0R0sSJfNA5NU7gEBMt5sZS4Q88r9gjWt6sWQ?=
 =?us-ascii?Q?/UNhTQnp9hwFfkVP5J47pvFxpPpTZL+iXkaHgxoTstwL9loa/4i8QZcEA/9h?=
 =?us-ascii?Q?sla0qzoILncy1ugHDQSz2SNmIvh2B7w1XbrXHeWKLmG7rWQgNhF/zZZEa5lh?=
 =?us-ascii?Q?McEkiuPrquFKa7MiQsOz79spVTarEVtyt4P4fJU7sfBJHm1UeyYjnvfi8CcN?=
 =?us-ascii?Q?BGUs8SAQT4CRRRP0yTtbq2Dlm92ymBJzGesnzvAuDRxLu6S7UEp+jNcSNTQJ?=
 =?us-ascii?Q?2v4O4NVNfYiKHbJ0rSAG8X8/LXXbnKY6PPH0cEc3c3pmkX8PSwsZCKMo+Dpw?=
 =?us-ascii?Q?I54aEZHYHAgoC0RO/Px7QjM81+dgjMeY6ifx5X7nA5VFmDYZYwfThJ+TmfDL?=
 =?us-ascii?Q?MyCdC9fL8GtJTZvDauwFPU4DM8DU1Yd6k3uoQhXaDXTfUQEisFt12/AmO1gZ?=
 =?us-ascii?Q?D3PPmhI6ghZmMKe4136dFfLkTI5TpmAV6zfdugDbINnI42iQqIfv6ZnNiFe/?=
 =?us-ascii?Q?+o0CUejuRGEgqHBrg5ZTjJy0tyBZJJjw3Xyy1C9t2SEyqDZz/O2jx4cRicFt?=
 =?us-ascii?Q?2VNTHswvSK90M4DBngLv7nx9YRMEdvjKJ2GdDEunjmjRoOqy/zgD/r+BRfzO?=
 =?us-ascii?Q?vbh+FbX/zt46WLrHE1464Q50wjyrlqzEYwXY6pw/odw1Q8NSPKVtzv+CKY1z?=
 =?us-ascii?Q?upCAYexTUILLV9nINDJucWr8n2afWhBEmn+BZy8DAqu9SP1M7Dza+0WJ4mBJ?=
 =?us-ascii?Q?eBwGNWYbR37GH4gLjBpep5FIi4M72EGxvA7iIDxCmlmC/5SFfO167axP/4Y0?=
 =?us-ascii?Q?lPr0AyMpbDq+1ntjOH4PMvH/tqsqP022TR64zaaTDchkwYfkzP9U/kC+g3+w?=
 =?us-ascii?Q?zON4/uWru/mJlOwWcsIjt19HIAwMLDixLIsaeQxlDIT3hKoFW/cOPmzj+oI+?=
 =?us-ascii?Q?DHzr64RHlnfWz2Dbg9hs46ivDorHUjyBvzvUbwkZF2JnPtrFn5xD98R41Ceq?=
 =?us-ascii?Q?V5PJzBc1ShzPt6A1W4RktX+8vK80gXFyFf0nHSBn5eboKa2boNggmPLcGk5c?=
 =?us-ascii?Q?Nyk6+YsWEU6I+179SES4NAWysdgjK4R1sXmGGUMyaNVQEeU6SlzRuwK6CTix?=
 =?us-ascii?Q?D499pprwHTjlE3zMqCPnKecy+zOr5Azxn5ab4Xgw+6/9mHc7Yr5v8ym/RiSE?=
 =?us-ascii?Q?hA0vNuLyZC7DwIPhhR2hXYLhq6MyrrdaGVJJm8HAp1k1IuO0uZFA5u64opCo?=
 =?us-ascii?Q?5CP53AbCnQFlrmLkTlfv9ihHpt3KV7SqE+TF8k7DNVktjLPGpwHGBpZzMIV4?=
 =?us-ascii?Q?l52ev3SEshGS/ikUz5SRKHWboIPTbYFSGiJlgEC19maRPR2kXlvJCHLUhMwd?=
 =?us-ascii?Q?q1s6bl/Cr6kblU7Onpz8Ah/S4MRwchQTqXBGBPrMHgL+/voVhXAbQLz2KQc/?=
 =?us-ascii?Q?YOdRKqTDgGhuZ80WG+b2hjGl2ysBSrh6kx7lVfEjQ9qTU1XE2QyGm0ZKaJTc?=
 =?us-ascii?Q?LMnjYgEXQ9VmjA0lV7xsDzPmJgMfArvq1zuvJVCpTqAdOOyUnFtLKyabjxFB?=
 =?us-ascii?Q?won3ocx1lw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: W4ARXCQxGdHJktCACs0gwgo0p9m7wOlIhHsHrsDaI+7sRkyOHrYkVZzyAhb73mvhVsqJWzMwhRz44PIaSNMjrH+2tJmMnYqM034z+JAfwZfrT2Q7A522c7oxjHFdXGsqKtUg+0zPyQLj+ooOSilJTruLanbpDiaMN/0g1FnpKXiPn94SEAFQYofE48G7lhcZkE9hFOSNLE8SHs77ebS+pozrRCbOrJEwz+D+T+S/ZgFTvc+Pu5ethmqbMA4GBsF0fgFMo1euHnjNw7d5ZEmKsg6VSQjCUsg3G/q5IrY0RyzFnLgP/FbnukGybTedzHnVY6M9jDn/ui/YT7y4Vd/bJg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHBPR11MB250747.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91ff99d5-a6ed-4e0e-4345-08df4f99fb7b
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 10:58:07.7411 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XQZCLoqyQqgUxCXEckShioUeRyuG90KNbEHrNNK/zD6an/I4w+bGuZBj6VRNe9o/ndkwnIbvQLCmcdY2+EYG2LX6BXcup/MYmDgOW/FxEKc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5204
X-OriginatorOrg: intel.com
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Nilawar, Badal <badal.nilawar@intel.com>
> Sent: Tuesday, December 1, 2026 2:41 PM
> To: intel-xe@lists.freedesktop.org
> Cc: Gupta, Anshuman <anshuman.gupta@intel.com>; Vivi, Rodrigo
> <rodrigo.vivi@intel.com>; Jadav, Raag <raag.jadav@intel.com>; Tauro, Rian=
a
> <riana.tauro@intel.com>; Koujalagi, Mallesh <mallesh.koujalagi@intel.com>=
;
> Iddamsetty, Aravind <aravind.iddamsetty@intel.com>;
> heikki.krogerus@linux.intel.com; Ghimiray, Himal Prasad
> <himal.prasad.ghimiray@intel.com>
> Subject: [PATCH v2 1/5] drm/xe: Request cold-reset recovery on AMC therma=
l
> trip alert
>=20
> AMC powers down the SoC after reporting a thermal trip. Notify userspace
> through a uevent to attempt cold-reset recovery after the SoC cools down.
>=20
> v2: Use DRM style logging (Anshuman)
>=20
> Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_amc.c | 33 +++++++++++++++++++++------------
>  1 file changed, 21 insertions(+), 12 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
> index 37694e34271a..a673d56ad673 100644
> --- a/drivers/gpu/drm/xe/xe_amc.c
> +++ b/drivers/gpu/drm/xe/xe_amc.c
> @@ -4,7 +4,6 @@
>   */
>=20
>  #include <linux/delay.h>
> -#include <linux/dev_printk.h>
>  #include <linux/err.h>
>  #include <linux/i2c.h>
>  #include <linux/pci_ids.h>
> @@ -12,6 +11,8 @@
>  #include <linux/string.h>
>  #include <linux/workqueue.h>
>=20
> +#include <drm/drm_print.h>
> +
>  #include "regs/xe_i2c_regs.h"
>=20
>  #include "xe_amc.h"
> @@ -115,6 +116,8 @@ static void xe_amc_work(struct work_struct *work)
>  	u8 alert_reason =3D AMC_ALERT_UNKNOWN;
>  	struct amc_response response;
>  	struct i2c_client *client;
> +	const char *alert_str;
> +	unsigned long recovery =3D 0;
>  	int ret;
>=20
>  	xe_pm_runtime_get(xe);
> @@ -125,7 +128,7 @@ static void xe_amc_work(struct work_struct *work)
>=20
>  	ret =3D i2c_master_send(client, (u8 *)request, sizeof(*request));
>  	if (ret < 0) {
> -		dev_err(&client->dev, "failed to send request (%d)\n", ret);
> +		drm_err(&xe->drm, "failed to send request (%d)\n", ret);
>  		goto out_reassert_interrupt;
>  	}
>=20
> @@ -134,46 +137,52 @@ static void xe_amc_work(struct work_struct *work)
>=20
>  	ret =3D i2c_master_recv(client, (u8 *)&response, sizeof(response));
>  	if (ret < 0) {
> -		dev_err(&client->dev, "failed to read response (%d)\n", ret);
> +		drm_err(&xe->drm, "failed to read response (%d)\n", ret);
>  		goto out_reassert_interrupt;
>  	}
>=20
>  	if (!response.header.len) {
> -		dev_err(&client->dev, "empty response from AMC\n");
> +		drm_err(&xe->drm, "empty response from AMC\n");
>  		goto out_reassert_interrupt;
>  	}
>=20
>  	if (memcmp(&response.message, &request->message, sizeof(struct
> amc_message))) {
> -		dev_err(&client->dev, "response does not match the
> request\n");
> +		drm_err(&xe->drm, "response does not match the
> request\n");
>  		goto out_reassert_interrupt;
>  	}
>=20
>  	if (response.error) {
> -		dev_err(&client->dev, "AMC error 0x%02x\n", response.error);
> +		drm_err(&xe->drm, "AMC error 0x%02x\n", response.error);
>  		goto out_reassert_interrupt;
>  	}
>=20
>  	alert_reason =3D response.value;
> -	dev_dbg(&client->dev, "Alert reason: %d\n", alert_reason);
> +	drm_dbg(&xe->drm, "Alert reason: %d\n", alert_reason);
Please move the unrelated diff to separate refactoring patch.
>=20
>  out_reassert_interrupt:
>  	xe_mmio_rmw32(amc->i2c->mmio, I2C_CONFIG_CMD,
> PCI_COMMAND_INTX_DISABLE, 0);
>=20
>  	switch (alert_reason) {
>  	case AMC_ALERT_FW_DOWNLOAD:
> -	case AMC_ALERT_THERMAL_TRIP:
>  	case AMC_ALERT_OOB_REQUEST:
>  	case AMC_ALERT_OOB_RESET:
>  	case AMC_ALERT_CATERR:
> -		dev_warn(amc->i2c->drm_dev, "AMC Alert: %s\n",
> amc_alert[alert_reason]);
> -		xe_wedge_declare(i2c_client_to_xe_device(client),
> -				 DRM_WEDGE_RECOVERY_REBIND |
> DRM_WEDGE_RECOVERY_BUS_RESET);
> +		alert_str =3D amc_alert[alert_reason];
> +		recovery =3D DRM_WEDGE_RECOVERY_REBIND |
> DRM_WEDGE_RECOVERY_BUS_RESET;
> +		break;
> +	case AMC_ALERT_THERMAL_TRIP:
> +		alert_str =3D amc_alert[alert_reason];
> +		recovery =3D DRM_WEDGE_RECOVERY_COLD_RESET;
>  		break;
>  	default:
> -		dev_warn(amc->i2c->drm_dev, "unknown AMC alert: %d\n",
> alert_reason);
> +		alert_str =3D "unknown";
>  		break;
>  	}
>=20
> +	drm_warn(&xe->drm, "AMC Alert: %s (%u)\n", alert_str, alert_reason);
> +	if (recovery)
> +		xe_wedge_declare(xe, recovery);
> +
With that LGTM
Reviewed-by: Anshuman Gupta <anshuman.gupta@intel.com>
>  	xe_pm_runtime_put(xe);
>  }
>=20
> --
> 2.56.0

