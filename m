Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617CD606A32C
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 21:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MM/E0KHW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2998310EDC8;
	Tue, 15 Dec 2026 21:00:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 134AD10EDCA;
 Tue, 15 Dec 2026 21:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797368418; x=1828904418;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=RCE2RNBlxJ+sDcGvUO5W0+r7tZxVjqOfVdYlaoZuRqc=;
 b=MM/E0KHWGVlfBco7qaZy6EgpSmzw4Gaie56+qn6X0bwov/0SbtBMDJ+s
 PVdUg5ymr781y4KS8Ypt8jlMQa2x+J2ukMJUk5J3f4xh/TopgmJFJLMLa
 ocYOqyYZspkuzHHiyWy+ObG4F2Auw/yLnHeIsTnMvh88Tb0JURsUZePhX
 btZKhwmECFOhLi2yQnNCmMciImhc9sJUR9kllLSIMiZ3yYD/NIxQ6v2mi
 1M3rjTwm19r64sWi4L3CGi6Ql0mnnb+FdR9rbzyZFIiJxyaFwBGhsLElY
 3TRjgxw4JuXWYng6ZoYsqmkOyQWl3YYogeI1irSofiqrHPGtqP9Xlnn0Y g==;
X-CSE-ConnectionGUID: cmtoMK9WTIe9CHsTwRMmDQ==
X-CSE-MsgGUID: aOW5dN4pSwu3uf2DN7wM5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6319085"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6319085"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:00:18 -0800
X-CSE-ConnectionGUID: sG6+CA2bQtu8xYbua8TpYA==
X-CSE-MsgGUID: V4lBw1O3SOyNJuz2zzN3Qg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="18851933"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:00:18 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:00:17 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 13:00:17 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.26) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:00:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=isArXoiN+PzG2zsI7Xk/+zONgCXJdjYfEGED86M2kWLvlvTgKqiJsBlppn4gaK67SbSQBGxTjgMHWCYMcr2ju0dCgrqXS9kLlgduhCbD4E/E6jdtvTC/EuMrX3uBk52IjO0jspm0EIDVB/v5TwB8oDC5KPZAHW3VCDdKm4qsWWI42oyKoLDYoeMViQH7m0DyFjuzQL0ORFcLmYlMahakz45LgpZ2oB3r7WMT5lk47QZgGEfMrjP73Fo2/NTUjKsfiULvRKarCzycdcO/Dd4gAMjgQec4LVKu9SlNbMBj+GTqeE4dVxNxDQP5qVLLZ54+klFJ3Kq6s/T/ukcUXMEjAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RCE2RNBlxJ+sDcGvUO5W0+r7tZxVjqOfVdYlaoZuRqc=;
 b=RHg00Z7LrLLqxcpTr4vxlPzm0g+u90VTtKL/vGXPxDzvdEWZOB2U6JYBTA4D1QfkztRFd5ziynl9IeclCgSurq+UqcQrvI5bzcy0Xh/fEzgHPKFE5OZNSOrKWFxGGXCw2O4WcYxbuGR0gn4ZEfAYpbA1I6d1aeUNNpl/7pGRyjCopP2IluIcASRzNb5DLI7r5hyfQ1z96SGv1i72JNttHgWlFfJLIb9g47ZZqzUrzVoBA1z1V4KgzJLDzuAuIFT3YVwiG5GSdXdVfvsiWJAZ2aUouF8AUHYQEFHZRDRRFxXTYYSw8mBxjZTCa6Q6n6Vjbd3khp1nO4hAThZCPKRo4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5383.namprd11.prod.outlook.com (2603:10b6:208:318::20)
 by SJ0PR11MB4863.namprd11.prod.outlook.com (2603:10b6:a03:2ae::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 21:00:11 +0000
Received: from BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1]) by BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1%7]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 21:00:11 +0000
From: "Shankar, Uma" <uma.shankar@intel.com>
To: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>, "Samala, 
 Pranay" <pranay.samala@intel.com>, "Sharma,
 Swati2" <swati2.sharma@intel.com>
Subject: RE: [PATCH v1 3/8] drm/i915/color:
 s/plane_color_changed/need_plane_color_dsb_space
Thread-Topic: [PATCH v1 3/8] drm/i915/color:
 s/plane_color_changed/need_plane_color_dsb_space
Thread-Index: AQHdiIn9hV6O6IJTQ0C5CGP6aKzxB7denMCQ
Date: Tue, 15 Dec 2026 21:00:11 +0000
Message-ID: <BL1PR11MB5383D2D6D15481C9074E57A7F45F2@BL1PR11MB5383.namprd11.prod.outlook.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-4-chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210091340.1257377-4-chaitanya.kumar.borah@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5383:EE_|SJ0PR11MB4863:EE_
x-ms-office365-filtering-correlation-id: 4b0b1b09-a319-4bcd-d1f7-08df5aee68ca
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|38070700021|10067099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261028144727099003|261021123027099003|261102123227099003|261022075727099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: Te3k5lx4UBHlD/OZYh4QxnMiSrcao9AGAHd3Vdnv5YObEglii06sUktN3pjFrT/130cF2CZGjcHMcYSt8msKWwuMSN3Qiyw03iXlTJLffCkb0Cox5GHS5yP8pFFRMBNJ4x12Xt2eOz6dicL5/n2q/mTcAiBnZq39tOCS05vsqaUBxrnnf1M5puXRvd7P6aNzAHE88pl43TIu7xIZ2BK2G2y9o8uEXsn2wKTHRIEPgbrYRBCyQ8e62TnQ545TOtMNW0lL+/7kGebyUtMvKAb2iovCJ9Uz6/6KDfp7vHwM4/EJclSXfGeSzu5AnNF3hiWeXzUevYeUNg6rl3HJkMZAoXRbgOnaTihnFdcb7Snfe5kfQ9NGWlKW0qO33RKe6mI9RW7T1nEq9UiG+R01+D0gbI26IIiI0d78qXhYcGKjRgzVMJx7wJKsCOpqRrTt9avZNcfcwwIVOnvQtg5arU/L1UK4kSz9QN5nIqW08bS+LVZadifhMeou5zQt6NiDYwQLcGVo0uTn+7F0rnD6Ws1Zuptbahwz3UGgr3Cr7tpCiSRqWC4xHuN3uvbYa8nvE+R2Urd0xx2vcnUuX5MfU6IwBzkKmqt2cdo69/PWPm+koCxvKfPLX95alZUlRPif2FlfD7sXzAcNwQV3po76wVY6p9gJajryKhFwHZgwV3vYLHbDGsQ2HT98yLyLetZZO/N6tqnMcEzDLl7xma8sbTRzs+nkw69FsaTPeSvJKh5NX7s=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR11MB5383.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261028144727099003)(261021123027099003)(261102123227099003)(261022075727099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?O4tgbRC55Ltq/oUiGXoz8WeMn8zoAIuDYIeukx0VWf3GMZUF6S8aUk+MQE88?=
 =?us-ascii?Q?HU096Swrd8IzRlokMgAjy15jyxqe8QseVIOAKozosyX6VaDRbBjO+thvdaRT?=
 =?us-ascii?Q?xQiHS6v6Mr+WmRJ13ptunnEBTj1CntoUe2yJUptYa2HD+kqWCQ7AmscJJ60Y?=
 =?us-ascii?Q?qoqa0nghZ+91P6Y49BcATtigFdYZ9EwDZW9SFCa+RxZLF0aSmQxr/oEnVBGj?=
 =?us-ascii?Q?kupn/vSzzNrYux99tKLtelHN3ucj8lGHH+dOv0wyr8J9gTwMcmNt1hhJvauP?=
 =?us-ascii?Q?Q2uwQThG807E02CQxJ7x5GPCxzbacZp/wKTPhU+YUyHOY5CMX8TnphClHxQr?=
 =?us-ascii?Q?3TuMsx642I59N9LCIfwi5xNJQQyZ+n742enz5jfFFD1kd3r7ggFT8fmxrKwd?=
 =?us-ascii?Q?z/mluzojAPmvDZvD/rolbIUevRBVWsDYHiFlnHPf1SVbmwAIo9XB5uLWjfxg?=
 =?us-ascii?Q?VJDXmy8D7EwdgzbPxKuR/R4krw9mt/JmSsja5axh1i2WUwamoTU37Z1bXNoV?=
 =?us-ascii?Q?HZtoFFfaJxZC0LQJNv0y16UpMv5leKBYhuny7Xn62nHPIp4aFa8w7ymewf6H?=
 =?us-ascii?Q?iIyLPHGT5Xg7JPqMi4YinO2I6Y7R6Gq/y9LcxMb8Fsr1YBp9IxrUbcGG3OiW?=
 =?us-ascii?Q?8dbopI9QTrHqxe0YTNZklxwXUuKfvUJWNhL/mvmBJUY5uvs5VfNTCRoNvibe?=
 =?us-ascii?Q?n6vGVjNz2lDr2C/6GSjuS1o7m1MP0EgfAYdGtOhtUprSn6K1uBfCjGH58t2X?=
 =?us-ascii?Q?9SNSiwXOU63fGL0b9aYojp7V4XJZl5pWYXe3pS6BMB4Sk/gr5sqxhzEJe3vZ?=
 =?us-ascii?Q?MdUcX4Z9xix9RDck0HMODZBB8w9y4nhEn9IjGX/vcGmcEs3mar4oD7puxQ8+?=
 =?us-ascii?Q?KTumCDhuZSk5snb3cyl1+quLevfMkc5E3uSlVEE/dRuH57KZxmEUtHblQi/3?=
 =?us-ascii?Q?S1Ut+pWyDuB+4zLqxAq0yPi9wA5F1dFo70DSQx+XZ46717BdYGDat0j8O3Ch?=
 =?us-ascii?Q?kIAXwAVrPnTNk4avL1gb6ZKMVu6yLEd8N7GVrqxK0XCj0tsNmrnQZk1K5dhU?=
 =?us-ascii?Q?wTTas5Ni5+GSq/mPkQOP1MY+6E6f2Dx0hp/uBCshuqrwD763fw+9lRJhIi3D?=
 =?us-ascii?Q?uDePCXAq/FT26qazntClxBzGpZnW4aak7r6T/JmKrkM2/McUxuDdVoBEqyHr?=
 =?us-ascii?Q?C3rVUk5UYmDVGhQeOJjNvT0TKRk5AJEO8LDexjgf7hWn+uzhSM4rRjkIOdPh?=
 =?us-ascii?Q?I/qdEk+PQqNLjZXUvVmMwIoo6hlMA8w/jh+1B2fzwImijarpEZFWq3ld0RPT?=
 =?us-ascii?Q?Zsa3RLlSo2w/aLVFiEGWxpmt8mKdgs0Q5VdJ7XQLJPQlm/cRQrefjIeRN6g0?=
 =?us-ascii?Q?C2Zol7NPJC5XGL4hpFhaISHyLk77ZX5RwQO+XdWSOufLU+6Ql9OuRWr2GWor?=
 =?us-ascii?Q?fMjTjH7vrglgUUeImUUiOGfHuePQ7dnw50OYqbvcrwH5SBBD8oE9U6lDDiUM?=
 =?us-ascii?Q?jlGvmdS42m53igA2caMRbcndNx5g7GZ1cfGhoObnadOBXqNQtiCT+kHwJi3w?=
 =?us-ascii?Q?vfixmecjWkiyeXQBTqU2FWaOcL6kFUA3DzgKIuUYQLNXT25Aw68sf40zpY4g?=
 =?us-ascii?Q?JbdVqKqEwLLMzmR5K5mAYdvf8fG8kefdf0BFoc4JtAexfrdbWf5GKOdeaqwp?=
 =?us-ascii?Q?uLmx/3NFX4YImWqloIVhrmsEGsPlRtwIZeAe2/Rkn8KcdGuXogKBSvB2B4fK?=
 =?us-ascii?Q?ukTREV38Iw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: pAIKeamq2aGQEiwC7qVvX6mWcJYA9ZwDbNTnRQMmHyqpyuhO7uwd9LjX0g+tBqszBcLgouKHZKsb0TCxStTafrQnw/uLmdBgpOvykGHDg+/KKi8/BHm5WQQyiC7zvLRTqWFi49CT9eThe2RHcfaPYKPKkJdkxpbimmfrtF7yiCC8+JkAyoBVfBnWxkl5nUfYdBCS78R6BDq488+jPWdgYMWwZAc0u+DwM2vNGJ/m/yPfKIID4eInVSpyDbIOOFOf3cxxXjJs384TlqOjejExoTRJbwQRbhHcdQdvd8mo7vYu2KVTw+FAag7oltc56km7Bac4uCJngh9EPtjT/V0Gng==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5383.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b0b1b09-a319-4bcd-d1f7-08df5aee68ca
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 21:00:11.6178 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QnRWuq2VguFYjpmel9BYKwlFIdA8lEEmnvC0dWHRkYsQWBdEpT4//u6Me7psndmapNusLsW4skewKCw5O9ZvBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4863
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>
> Sent: Thursday, December 10, 2026 2:43 PM
> To: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> Cc: Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>; Gil Dekel
> <gildekel@google.com>; Sean Paul <seanpaul@google.com>; Shankar, Uma
> <uma.shankar@intel.com>; Samala, Pranay <pranay.samala@intel.com>;
> Sharma, Swati2 <swati2.sharma@intel.com>
> Subject: [PATCH v1 3/8] drm/i915/color:
> s/plane_color_changed/need_plane_color_dsb_space
>=20
> plane_color_changed is only used to pick the size of the commit DSB, so t=
hat it
> has room for the plane LUT and CSC writes. Rename it to say what it is us=
ed for.
>=20
> Not every plane color change needs the extra space, e.g. the fixed matrix=
 CSC
> only changes bits in a register that is written anyway, so the flag track=
s only the
> color blobs.
>=20
> No functional change.
>=20
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_atomic.c        | 2 +-
>  drivers/gpu/drm/i915/display/intel_display.c       | 2 +-
>  drivers/gpu/drm/i915/display/intel_display_types.h | 4 ++--
>  drivers/gpu/drm/i915/display/intel_plane.c         | 2 +-
>  4 files changed, 5 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c
> b/drivers/gpu/drm/i915/display/intel_atomic.c
> index 0f810461d3fd..396d8a0c49e8 100644
> --- a/drivers/gpu/drm/i915/display/intel_atomic.c
> +++ b/drivers/gpu/drm/i915/display/intel_atomic.c
> @@ -269,7 +269,7 @@ intel_crtc_duplicate_state(struct drm_crtc *crtc)
>  	crtc_state->update_wm_post =3D false;
>  	crtc_state->fifo_changed =3D false;
>  	crtc_state->preload_luts =3D false;
> -	crtc_state->plane_color_changed =3D false;
> +	crtc_state->need_plane_color_dsb_space =3D false;
>  	crtc_state->wm.need_postvbl_update =3D false;
>  	crtc_state->do_async_flip =3D false;
>  	crtc_state->fb_bits =3D 0;
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c
> b/drivers/gpu/drm/i915/display/intel_display.c
> index 19caae633d29..55470ce93e5c 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -7559,7 +7559,7 @@ commit_dsb_max_cmds(const struct intel_crtc_state
> *crtc_state)
>  	 * ~4913 registers for 3DLUT
>  	 * ~200 color registers * 3 HDR planes
>  	 */
> -	if (crtc_state->plane_color_changed)
> +	if (crtc_state->need_plane_color_dsb_space)
>  		return 8192;
>  	else
>  		return 1024;
> diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h
> b/drivers/gpu/drm/i915/display/intel_display_types.h
> index 514ca067e139..8ca8038b1c64 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_types.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_types.h
> @@ -1461,8 +1461,8 @@ struct intel_crtc_state {
>  		u8 lfps_half_cycle_num_of_syms;
>  	} alpm_state;
>=20
> -	/* to track changes in plane color blocks */
> -	bool plane_color_changed;
> +	/* commit DSB needs room for plane LUT/CSC writes */

Nit: the 3D LUT (~4913 writes) is the main reason for the larger size,  so =
please mention
it: "plane LUT/CSC/3D LUT writes".

Also +1 to the earlier comment about the HDR input CSC wording in the commi=
t message.

With that:
Reviewed-by: Uma Shankar <uma.shankar@intel.com>

> +	bool need_plane_color_dsb_space;
>  };
>=20
>  enum intel_pipe_crc_source {
> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c
> b/drivers/gpu/drm/i915/display/intel_plane.c
> index 6e122eaf0b06..8fe51418e107 100644
> --- a/drivers/gpu/drm/i915/display/intel_plane.c
> +++ b/drivers/gpu/drm/i915/display/intel_plane.c
> @@ -558,7 +558,7 @@ intel_plane_color_copy_uapi_to_hw_state(struct
> intel_atomic_state *state,
>  	}
>=20
>  	if (new_crtc_state && changed)
> -		new_crtc_state->plane_color_changed =3D true;
> +		new_crtc_state->need_plane_color_dsb_space =3D true;
>  }
>=20
>  void intel_plane_copy_uapi_to_hw_state(struct intel_atomic_state *state,
> --
> 2.50.1

