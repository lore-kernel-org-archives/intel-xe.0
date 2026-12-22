Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0063F606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fNfTKvZT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADD9610E576;
	Tue, 22 Dec 2026 15:46:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C42610E576
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 15:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797954394; x=1829490394;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Mi0SqM/u3Ffl9f7M9xS1T6RNUHLoK03Y5Sl+VnfUcEk=;
 b=fNfTKvZTzpWZD76ieE5VII3usAXldKfmpPMwTB5gKuuYbgMC6wvs6szo
 YUZhH0hvMXu/OXRP1wU5a+5m5Z+6DccjlDRcnrYWftTs/wohWs6L573jn
 qvrb39OsCkxBZRb7n2KiWrK3RVD9ZUXa45elmXDdZsqA9PGAsajXSlr2l
 LUSRzn5fkR3+lm5Sng2GCHLDHtDNV4NPmZvXaOfXfKVzhpzFTqp9YkKEr
 a7M9YJPA20Zv/+R2p+7FPET0cf2lh8TjwclhUMH6TJBHXesoqMMZT5qX1
 ccOkzobcAzUlXv0S8wHDXEn+f6rGSrmdz1Ndapc4Pa8NStdqKXufLy+uV Q==;
X-CSE-ConnectionGUID: 673VRzz/Qf+l5IAtQgmQhA==
X-CSE-MsgGUID: SYPSmTfUQj6YwRNld9Hb6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7064069"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7064069"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:46:34 -0800
X-CSE-ConnectionGUID: s24bgdPeRwm6EOSzy6EwRA==
X-CSE-MsgGUID: m1l3SgYySA2y6DlPaDRZ1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18791879"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:46:34 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:46:33 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 07:46:33 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.22) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:46:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ANuzpbnDPdSK1cXswefVkJ4gCIr2Mxl5PndyPsatGiGBLsb6ZOJgUjjKQYaJMMsHktib2ZVhH8TQtKM6xsjquf9UZlAhu7kEC/oueRQ5wXxxY5yofdEzevEisYKMFbjDIsSry5zjzwnwPUOJsiNsrlvIV7db5apJeorscFeUHMRIOjMiD4EiR0fzAkMK0nfseZIFIIcAemR7hgVfhmTsQyi0v93BBM99X7cVxGfjedCgNMRcYmoeFzcj8qD1JIxV7fyMGJW0yrG5qi34sp2sPgmDlo8TRiVLBj+4wSoJzh3viuGSJ+iguP6Auph3qdTeNBzT2wShYZOaltebjwxtyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mi0SqM/u3Ffl9f7M9xS1T6RNUHLoK03Y5Sl+VnfUcEk=;
 b=pECFiWLx9Nbbjifw/uDVLZBb1BvLcjNYCxRq6L9xNPQpanvysyTVsxKfi/0R4Rv7uUCzF7n3JDS/ixyeeE/5urXqMBqhTvBTW0k44MGy6mLBu8j+SWJcZkG443r/NR2vWuZVE/k0G/SlrnYtwWXc0+k6n2H6AG/C0+mooViCPFxPTg5yR1OWErjbG71RIVW0S5B/VKN1yvB2yS3r7+7GfQCRqhvFQOC2aLjhcuKw/CuFBP/SSKf3xFTgodnuVD/ixr1t+NQTfWDdHbZzUx4P7UvEejZNpep91ecYSpHy50wRTz9ESsHpJV7YZoY1jm/u9MNcEl2JcPi3Yye6VxGh1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH0PR11MB5395.namprd11.prod.outlook.com (2603:10b6:610:ba::6)
 by PH3PPFE1E3F709D.namprd11.prod.outlook.com (2603:10b6:518:1::d56) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 15:46:25 +0000
Received: from CH0PR11MB5395.namprd11.prod.outlook.com
 ([fe80::2e5f:eb:b663:a490]) by CH0PR11MB5395.namprd11.prod.outlook.com
 ([fe80::2e5f:eb:b663:a490%5]) with mapi id 15.21.0688.018; Tue, 22 Dec 2026
 15:46:19 +0000
From: "Cavitt, Jonathan" <jonathan.cavitt@intel.com>
To: "Charles, Daniel" <daniel.charles@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Wang, X" <x.wang@intel.com>, "Yao, Jia" <jia.yao@intel.com>, "Brost,
 Matthew" <matthew.brost@intel.com>, stable <stable@kernel.org>, "Cavitt,
 Jonathan" <jonathan.cavitt@intel.com>
Subject: RE: [PATCH v7 1/3] drm/xe: Read scheduler message opcode under lock
Thread-Topic: [PATCH v7 1/3] drm/xe: Read scheduler message opcode under lock
Thread-Index: AQHdh4GGO2iURuKC70eS0X740seKlbdpPePg
Date: Tue, 22 Dec 2026 15:46:19 +0000
Message-ID: <CH0PR11MB5395639CFA4C3DB8B51620E1E558A@CH0PR11MB5395.namprd11.prod.outlook.com>
References: <20261209015854.144585-1-daniel.charles@intel.com>
 <20261209015854.144585-2-daniel.charles@intel.com>
In-Reply-To: <20261209015854.144585-2-daniel.charles@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR11MB5395:EE_|PH3PPFE1E3F709D:EE_
x-ms-office365-filtering-correlation-id: ce4abd01-cdd5-47f2-7362-08df6042b8b1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|261022075727099003|261028144727099003|261021121427099003|261022105027099003|261009223027099003|261021123027099003|261026140227099003|261102123227099003|261026121527099003|4143699003|56012099006|11063799006|38070700021|18002099003|22082099003;
x-microsoft-antispam-message-info: C/iHwR+cntiUIc7myVfbS8ZwMvAN19YGfOe+oX60R2Vs845gyUEUY0wnLNk1zSPrYDcYvAWWKY6idz5mqlwi+CuYnShM0UghJ4rbvcBZ4t6x+qxQ8THBc66YJBTRPkCxbsgnRTYG/KfwE84hDLoB4OauLsEdToyq+AnQohX3iDBSVZ5lL0ERAPIafPl4kdD2+sPbYyIqlnz8xHAvt9Lir20VPRT+X2RJnenzdZ2r7e3u3x0m4Dx1hU7SXC/6y/j01XmMz3BaR+8QGZQiBsXT4lN3+eSdO3eN7BxmazGNxA4zfYYPGs0IGALFUUuAEB2xQaeqPawILW+bTsGIIYyI31RlKyF3/0kCF0n1eM2aoG0bvhy/JmMDtlh0+sWYq44sEdacuwdnvmqvCFcebSQ75b0/8XfGhckli+nizBc7s5mh6mz876PZXAcS/XA+E1WSWUmWGJNG5slm4axhB1zTOqBXw5VQm8zR0qFiFKXWxvbHKWwUwHbJOIOytam91XsZHmFaKdA7XpE94kjibZJHuZLQDMNajKVWbQmL2YcrOe918TNnLO3fu2UglLOl+Z26ddonmvs+Y3cCpdYBqHJjZ0XyHuwynRe6AEmRXgIB+24pyeQHJtBY0L1j1xeDYIX8G34icXRGxmDkhH1E8JopWV6qrVBBbrSADpkUpmGL7wKrqJN1IROK03KrZighWmAdn6B1sg2TkCsogE57Sfs24ZZQ8NmS7MS5z2azNbM67Ac=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH0PR11MB5395.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(261022075727099003)(261028144727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261021123027099003)(261026140227099003)(261102123227099003)(261026121527099003)(4143699003)(56012099006)(11063799006)(38070700021)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?vCRR5EEfZw/iFtkv0j/sAwvP3tE9uPBSFSSM6ZyXaXqE1pRZDy0BXQM5lnYc?=
 =?us-ascii?Q?CSWVi+nHoSLz4WO3nDLbv1CTl7g+lMwsvBqPy0tmz7mvsERhk+imXq9xYney?=
 =?us-ascii?Q?3nWOAsFYRrkF5KYKN2/4fqR2CiOcBLUzX793k1MzfUprDxrrBhnio+t+VZv4?=
 =?us-ascii?Q?EiyFejHj6Z7O16doHPRBgPydH3fSdd5iH5t/rL9tw4Uf4/nCJarH4jyn1azE?=
 =?us-ascii?Q?XIrlCazrS5M88Euu5gWjeinVrVeizRiKyjKxo8u9Qjv0LE8nsAxMb0C2c0Qd?=
 =?us-ascii?Q?GUWT6ThBaD9LX/sG3q64HNrOHEXGpZs4iaAC7Y3GqwoFMc1mCW8pPbH0PsbF?=
 =?us-ascii?Q?nV1WP13clyP0HvQCnpu34QJlhsqCSKplQX5739JS9CIvYiLc9OY2T9S4944C?=
 =?us-ascii?Q?aJNjpZMlHXpgqlNY3nfEeCKY01Cr6TQPXEucOVwnDm9/jr+08pYQDcaXG72C?=
 =?us-ascii?Q?qCSUzOQKdqZgjicYhxdm9b1sHZO6sUFn4bAwPmbgbkLhUuY9J892HTajlKSy?=
 =?us-ascii?Q?X4eUZ7mKLUnaJE+jPx+eM9PtM7gkUjoPfjDTWfhBHoadfpBtWOIhWdMte1gU?=
 =?us-ascii?Q?yvixG/gAJuvJO/OEBE/fFvXolmW+8DrpVnHbPXM3foMfMJn2X7EtVzbezYHs?=
 =?us-ascii?Q?ty3IyZeD1WlEa4azTcTNACBRd9yhptDvleypxIu6DeezVo5uDbDo1m1/sTpJ?=
 =?us-ascii?Q?vSvUCiP1t3/BvVigUGnP6FyCGNk6RgM1r4C/LJ1R/nRHUFOto+UNWnQ9TTbx?=
 =?us-ascii?Q?de8gHBTvmSPdsRYM27vi2CbxODfIKrgAH59vu5D4ScrJauLsGghrJXQciusj?=
 =?us-ascii?Q?iDrX7sVg6uDtm0Qs00i1RTpaO8t06OOg4pD+u1KSaup1y6jICi01MZbgq6nP?=
 =?us-ascii?Q?7tekGIeAD0CawPYfZVsk9fjFc4y9VGWW2TO12a2tGW/RDJsBDleKfRRsRxre?=
 =?us-ascii?Q?+6Mmxi4REhqFDidvfkmYtMth9zYYF1JiwGsWl3iKimv1QjiOvRu1gtxE0jXF?=
 =?us-ascii?Q?eeuciyRocnFsAmcKuvVXYnQcpxHWkok4DknkIXj9Abc3+7LGI6BpM9LMY9TV?=
 =?us-ascii?Q?dWB6E4wbnW6abthVx1fr3hWnB8X0TpPqLoR+uLRXZ+VvWsUNQECwW1Virtw3?=
 =?us-ascii?Q?08RsLX7NfdFXrSf/ReNjQ1punaiEZ8upHpo576OTdRJHEd71UlDAOnV1inzX?=
 =?us-ascii?Q?TbwkMPIlNJ+RHJtj1L/DciJdXD8oU02hyNVet8wlGSdIUK57odLzVFsiOOeQ?=
 =?us-ascii?Q?e7YvQShka7ciNgaxKZf0Ik1vS5RkoRZ5DLkl7+ovOOFYh+kaTYLFHFUFyo6t?=
 =?us-ascii?Q?tuVO9uDXvsnkn3VnLQHQsFezdTtTqchMQoOGtPe3DWCFJpULl3Ser3UbcmOC?=
 =?us-ascii?Q?QKObV+aWJgN0NCXavYUNnMCJ8sWOlcWiCVJX6fYN4NXIlQl75YpbMPiyQeWc?=
 =?us-ascii?Q?5GpzLbu8GjLhYVbToLxRgBZ0ONJnSckd1s5aEOERwgO6dPdgQTrPRho3YM6D?=
 =?us-ascii?Q?jJ2CN/OclEpIrLU1B4f6uZCuNRej0gZCV/ySbz3kbV6im064fdGxqUIdmbMo?=
 =?us-ascii?Q?vfSakifW/4qxDS91zPjP7Ql3/kVGri2Sf3AAj2G7omOmDIVQNHiS9F4lKOYI?=
 =?us-ascii?Q?pshYVp4iuu1ML1xZ7QZz9fmT4iIasOuHhszcJcLS+hTSJx99NUgbIvH1xikF?=
 =?us-ascii?Q?unwXDdEo3KQYo+mq37rU5ZVuNtJ4W3cCgkqHHTEiDQnS2ZhtpYfTHC7JeAO5?=
 =?us-ascii?Q?GikrPSZEWQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: HgcqKjh3uV8PklIB49+buSpEVORpotIjJ8FDrQo1ngZ/mLxGrfOPeKQ62VXh0/MZ/MLim7pK5oiwmZI8tyUHFU9p2mH/9Yc9aFBbXPNdrEsar4q3YzS9AsBOJCAv/cKSNW4slzpUpZznqIZ5+BLCiYvsDPOBMVqSM3+SIrYWxNVMYrTfXKpucrHEYLLH+NNmpXkKtz3K8Q+NoqjmqRv6MZwL74jf/yVRa2uM0EYA3z+6KXjE1f+pDr87w/TDjKLmR+otktUU6ktu/wdJjHl1DyYuS5ZKHhMEj+cSwDg4s3MuoMpPOLbpRcHTPX6W3oplo8z+MNNP+/yR57wgNkHq/Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR11MB5395.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce4abd01-cdd5-47f2-7362-08df6042b8b1
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 15:46:19.2463 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: x1qNdRW7sDiZR7YIzUyOGbs8/Mq5BT6eszKnEeB5k3S1GH6PK/5SXsuCdEPVa3LhE7/Zuihnrh9D67ZtLRn79Eo/5TW2NTTy3zNg9ehOLUs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFE1E3F709D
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

-----Original Message-----
From: Charles, Daniel <daniel.charles@intel.com>=20
Sent: Tuesday, December 8, 2026 5:59 PM
To: intel-xe@lists.freedesktop.org
Cc: Wang, X <x.wang@intel.com>; Yao, Jia <jia.yao@intel.com>; Brost, Matthe=
w <matthew.brost@intel.com>; Cavitt, Jonathan <jonathan.cavitt@intel.com>; =
stable <stable@kernel.org>
Subject: [PATCH v7 1/3] drm/xe: Read scheduler message opcode under lock
>=20
> From: Matthew Brost <matthew.brost@intel.com>
>=20
> For static scheduler messages, the opcode is only guaranteed to remain
> stable while the message is on the pending message list. Read the opcode
> under the message lock before removing the message from the pending list,
> and pass it through the processing pipeline.
>=20
> Fixes: ff796870f5dd ("drm/xe/guc: rework exec queue teardown PM/unplug ha=
ndling")
> Cc: stable <stable@kernel.org>
> Signed-off-by: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Jonathan Cavitt <jonathan.cavitt@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_gpu_scheduler.c       | 13 +++++++++----
>  drivers/gpu/drm/xe/xe_gpu_scheduler_types.h |  2 +-
>  drivers/gpu/drm/xe/xe_guc_submit.c          |  7 ++++---
>  3 files changed, 14 insertions(+), 8 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_gpu_scheduler.c b/drivers/gpu/drm/xe/x=
e_gpu_scheduler.c
> index 0ef77cdec51d..0acee928cb70 100644
> --- a/drivers/gpu/drm/xe/xe_gpu_scheduler.c
> +++ b/drivers/gpu/drm/xe/xe_gpu_scheduler.c
> @@ -26,15 +26,19 @@ static void xe_sched_process_msg_queue_if_ready(struc=
t xe_gpu_scheduler *sched)
>  }
> =20
>  static struct xe_sched_msg *
> -xe_sched_get_msg(struct xe_gpu_scheduler *sched)
> +xe_sched_get_msg(struct xe_gpu_scheduler *sched, unsigned int *opcode)
>  {
>  	struct xe_sched_msg *msg;
> =20
>  	xe_sched_msg_lock(sched);
>  	msg =3D list_first_entry_or_null(&sched->msgs,
>  				       struct xe_sched_msg, link);
> -	if (msg)
> +	if (msg) {
> +		/* The opcode is only stable under lock for static messages */
> +		*opcode =3D msg->opcode;
> +
>  		list_del_init(&msg->link);
> +	}
>  	xe_sched_msg_unlock(sched);
> =20
>  	return msg;
> @@ -45,13 +49,14 @@ static void xe_sched_process_msg_work(struct work_str=
uct *w)
>  	struct xe_gpu_scheduler *sched =3D
>  		container_of(w, struct xe_gpu_scheduler, work_process_msg);
>  	struct xe_sched_msg *msg;
> +	unsigned int opcode;
> =20
>  	if (drm_sched_is_stopped(&sched->base))
>  		return;
> =20
> -	msg =3D xe_sched_get_msg(sched);
> +	msg =3D xe_sched_get_msg(sched, &opcode);
>  	if (msg) {
> -		sched->ops->process_msg(msg);
> +		sched->ops->process_msg(msg, opcode);
> =20
>  		xe_sched_process_msg_queue_if_ready(sched);
>  	}
> diff --git a/drivers/gpu/drm/xe/xe_gpu_scheduler_types.h b/drivers/gpu/dr=
m/xe/xe_gpu_scheduler_types.h
> index f40764aa78e0..37948406cb7d 100644
> --- a/drivers/gpu/drm/xe/xe_gpu_scheduler_types.h
> +++ b/drivers/gpu/drm/xe/xe_gpu_scheduler_types.h
> @@ -34,7 +34,7 @@ struct xe_sched_backend_ops {
>  	 * @process_msg: Process a message. Allowed to block, it is this
>  	 * function's responsibility to free message if dynamically allocated.
>  	 */
> -	void (*process_msg)(struct xe_sched_msg *msg);
> +	void (*process_msg)(struct xe_sched_msg *msg, unsigned int opcode);
>  };
> =20
>  /**
> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca3464..bf04a6b186d1 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -2103,16 +2103,17 @@ static void __guc_exec_queue_process_msg_cgp_sync=
(struct xe_sched_msg *msg,
>  #define MSG_HEAD	BIT(9)
>  #define MSG_PM_REF	BIT(10)
> =20
> -static void guc_exec_queue_process_msg(struct xe_sched_msg *msg)
> +static void guc_exec_queue_process_msg(struct xe_sched_msg *msg,
> +				       unsigned int opcode)
>  {
>  	struct xe_device *xe =3D guc_to_xe(exec_queue_to_guc(msg->private_data)=
);
>  	int idx;
> -	bool pm_ref =3D !!(msg->opcode & MSG_PM_REF);
> +	bool pm_ref =3D !!(opcode & MSG_PM_REF);
>  	bool bound =3D drm_dev_enter(&xe->drm, &idx);
> =20
>  	trace_xe_sched_msg_recv(msg);
> =20
> -	switch (msg->opcode & OPCODE_MASK) {
> +	switch (opcode & OPCODE_MASK) {
>  	case CLEANUP:
>  		__guc_exec_queue_process_msg_cleanup(msg, bound);
>  		break;
> --=20
> 2.43.0
>=20
>=20
