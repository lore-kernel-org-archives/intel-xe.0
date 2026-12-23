Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6ECE606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 08:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dXuoUgOY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0469C10E0C7;
	Wed, 23 Dec 2026 08:40:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AA7A10E0C7;
 Wed, 23 Dec 2026 08:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798015226; x=1829551226;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=uLyIo3rJmmo4xhfsszespqBRlpxa60k6poDqHP1xu1M=;
 b=dXuoUgOYNXwZZcwyVAr08pLsCtyHru6EB0IJAmFsifoRRBpo+/PjXdhP
 qnZGDr7iqA+68IAZIvcGJ9zSNB6QS6ZgefbDaHtrwqVNlyGpxmE5tczkv
 fdQL28G4RBRcm3VjsI3x1T/2tNHWMX6s4KPqCHC/sJCkUrwKpr7lBJrRx
 aUd42BBllJV0l6PjqhgltPVJuPCHI6tBOzq3q/t8pyPDYTwzQSGVbPMUM
 9bdKd8E+3BWGGsaau8obZbgRR3pjzBXyLF0pfW5PWuYiAIFp0MbP1c6T7
 VrCNIheNhK29p7VAdVWTWDVKMPsUoUnRkY9oYywvKIyJeLyxk7MlZej5y g==;
X-CSE-ConnectionGUID: aaBtiAD7QfWIAqfnXk3nAA==
X-CSE-MsgGUID: u8gGR/OaTs+nXn8o7xCvkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6734718"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="6734718"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 00:40:25 -0800
X-CSE-ConnectionGUID: hlf84/UbROeCzEhSiXl0mA==
X-CSE-MsgGUID: AwnyhZ+rQ7+kXV8VpApD/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="16088324"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 00:40:26 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 00:40:24 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 00:40:24 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.34) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 00:40:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MRAfSI3LDWdKlMQolKrkV8D/of1kV9FdtMs7tcm31yslatyiF2Of/00ThL4a0jlDLIQ9D4AP3+eDSN/Hb1dcvlRr16fO0pHJNPO2BhDxlRpfdnqG9XIhDELR4c53LMw2nLDEozAST510rTWrHYEMtcEJuyKMeB3RNKsEGMe1dRxjc6RbXHk6RPKyLKUK0r66hee+9Ia4s3NCymEoMGIGWzhjH0P/AlJpWYzQJwkJ7o8kd9IPMRcpa6csxzrRG7SifkW47CwCesNR+xLxVY/7ygfczr2KWfq9MfWyag3xP986C5Ryu/7ON846cAMM4QFs4Mn8+yETnwLPtFM/BaQQtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uLyIo3rJmmo4xhfsszespqBRlpxa60k6poDqHP1xu1M=;
 b=ROmW/+M2UyjH2O50Ax/IYdzfCb6ODuT/aqeLJrLBMQxqUjA7nCk40us2ZY274pTYRpkavlbL0ZAIhdtBbBca7ispNg6vqxgtwrjTDs0MU/pdJ0fNer30vj/Lp9p1QE1gYXdVEhoai++9z08FtVeIW6uxiWZVTGo7wWasLy7IjvvByvaMxokj5P08Q3gGtKJpDcHptg2myRf55IARMBRXzPIQ6FeV8A7UsO4gMA9pFnxhowC1eLHY78HSiasAaqXx7bblwG/Aq31qpPRRFBS3mFs3mxC7QfzmM/COLLWuoKAKWIrdd0DOg+0P6VadWPf7mHUMtO6SCve0n+q21ADPsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by BL4PR11MB8800.namprd11.prod.outlook.com (2603:10b6:208:5a7::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Wed, 23 Dec
 2026 08:40:22 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 08:40:22 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "Kandpal, Suraj" <suraj.kandpal@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Deak, Imre" <imre.deak@intel.com>, "Nautiyal, Ankit K"
 <ankit.k.nautiyal@intel.com>, "Shankar, Uma" <uma.shankar@intel.com>, "Borah, 
 Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>, "Kandpal, Suraj"
 <suraj.kandpal@intel.com>
Subject: RE: [PATCH] drm/i915/dp: Retry reading the EDID of a connected sink
Thread-Topic: [PATCH] drm/i915/dp: Retry reading the EDID of a connected sink
Thread-Index: AQHdkqg6BdFz4xVSkU+87AexJs9QNLdqS3AQ
Date: Wed, 23 Dec 2026 08:40:22 +0000
Message-ID: <SJ0PR11MB5039A1BFD5AEDEEB570B5FE3BA27A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261223063751.2047775-1-suraj.kandpal@intel.com>
In-Reply-To: <20261223063751.2047775-1-suraj.kandpal@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|BL4PR11MB8800:EE_
x-ms-office365-filtering-correlation-id: 5a6947aa-ab9f-46f1-8524-08df60d06213
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|261028144727099003|261021121427099003|261026140227099003|261021123027099003|261102123227099003|261022105027099003|261026121527099003|10067099003|261009223027099003|261022075727099003|56012099006|5023799004|11063799006|22082099003|18002099003|38070700021;
x-microsoft-antispam-message-info: yG4Vc4UCgM6cdIZkcMPmY+aofRoNKpRJayDtZ7ANsfW0kL7f33F7y/gaPgKnyP1X3SZRI6WLvd0pQBrntQUVQHf6jfmdcpNiH3fOowUaS0IhyjhFhKlGVJJO7JOeaMcZLUgP26T0QTHRxSU19Wn6RCFMoMo598kO3Ka1KIRlUKyd5vj+NG4Nn+jFuqnVAiip1z2jEBKtgPbqcM5KaTK03aii6yyKHjxgy0gsSNdOp19j9B1rBhoN7QKQ0nY6zTUShpUa1Q/is0rBdstHz7tt9PaYsmlWD8840mmz5b2v29Fx5ighU3fSM/+I0f6UVXpA84lkd/7co86GQuKgnLS9g2uNuD9ArR+FetioUi7TjUaQS/grCpquQL++5YVwXulTJoe/UkIsPH/tV79Er863hXvIh0UqiWJY3wM3NyarBObnwBD9Up8OXIdKaRlYdej/6YHDhAXrSIJbjmVyfBkmq1C6qiMsSg2so2CnLG8USFiG5JJCtD6OM5fALlzrppQ9fCRHjxb/XvA09EtogORk3CkLuRS7tYi1cAU+recQHoG/H0mxxbhur0657ah9FXpQFLN79HiLI4iNWKjNfQxhWCobBozfliFJaR3BrEZM+Dc330T0WRQR8zWvqpBqDV3Ow5uOG/X0E8e8yaHObwv79GjkHpR537qHBKtT4o8fRtHEKWv8rcKziPmdtfeoaAlczhKYFlog53359atScwDiCsDGRV3ACpUHUiOFB0hqNkU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261028144727099003)(261021121427099003)(261026140227099003)(261021123027099003)(261102123227099003)(261022105027099003)(261026121527099003)(10067099003)(261009223027099003)(261022075727099003)(56012099006)(5023799004)(11063799006)(22082099003)(18002099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?3/myy4rTZifpS4mK1W50i3RJ4YaVh9JA8xpBqpdKZHedfpzbGOHGqhFpZORH?=
 =?us-ascii?Q?O6S3gD7c7+arj5XIEWjjDX7PjhkqAUQdah/kHhKXUaDLBo2FaVUgoNzVzTzo?=
 =?us-ascii?Q?eZIeEtxSz+Q2BmmtQm4FH2EZltHz/pOoA/NxYjOsptZTKXbOPdwr0KaKk4Op?=
 =?us-ascii?Q?DAQ0Eo0ynpDU3A2gFWt7gn3D0BU2DMcge34kN/8yIpJaxFw+t1Eojso85bOp?=
 =?us-ascii?Q?wptmPt1doB3LML4PS7TTQTcG5LbjIRoNJXYPJTlzDbrPZRiAE2Up0WEz/cGe?=
 =?us-ascii?Q?sQg44q3ksOmMfxyFU1Vz2Jfn+tbl5X40U8HpMZKhtRr+Qi4DPrHQGIw8YvIK?=
 =?us-ascii?Q?C2FLzRTfeqBeqyy7Fg7r1ZHvEipw0+t7idIOr3LNYmZMMNIQ94+bA6kjvudO?=
 =?us-ascii?Q?PAhnfLoDiopVANLFgPtOvULUdod5vh+Onw/KuHNzZHft5GVhNxJJY5Q9f4fl?=
 =?us-ascii?Q?nxHBylxjZKqmGzo9NUBygPixQCP8hYBbaYPjicxKkS7WVPnVBWIRiuBrlUMH?=
 =?us-ascii?Q?aKL3rCHtxq2uXdwUnNRaWRbgmMJeAY//oysYm3+cfGqOvCpMfKr19rIglxVZ?=
 =?us-ascii?Q?+FVdmjNMJMRyHe/0IrYaxpZODXB8CX7VzsKG20A/1BwEoFdDcZGxv7TetTH7?=
 =?us-ascii?Q?C3n1JDClf0OJM4GdQ+Q2Ha8PgM7vMyS0qs0l8YNgL0GGEw1J0cfoUfC4WAAU?=
 =?us-ascii?Q?AGnggO7KuoDdFsXEU0LqZfFbdO8cIyhg6Uj4OQJnZM1mXTUKEApUGQJD1SHJ?=
 =?us-ascii?Q?eT69wgqXeEDei4gL2MRJt3AL5+CsxOFSbcICY9gwvmcjuWSUGhw8cLcfuzvo?=
 =?us-ascii?Q?dYDQwk4D+2kioEXdmdZtGzKB9e1U0yysX1Kkv+eceWzu4c/vmjojLQ9H7qPY?=
 =?us-ascii?Q?cTNENHK0o6UdCrcT83Wc6cEOA9ASrcjD4ZC2DkENOCHg/u4gRRAL9awoW+Mb?=
 =?us-ascii?Q?vfr79a8COHG97AZt3zC0eiH8edypdn2w0kf/BD9JE1vhAM0iAbdAGk8eFL2v?=
 =?us-ascii?Q?cxX57WCUSmM1wbyt8Hl4lsMhoK0VAzLHLgTu1AnSJr4M2HNce6d9C9KKcd4t?=
 =?us-ascii?Q?wtj0TrO1/USOSwQJBm754nozs0hkcFjqwgpRz5wzs/yIbUKpP6rqrLyC8NV2?=
 =?us-ascii?Q?s95NVTzNgPX9ypgCFHtNgLtE4kdSxL7xTuFdFNkrWBBEBXaLuEAONQvPhhhe?=
 =?us-ascii?Q?nw+ieYNfcQt6TwmIMph1NlG4GbkFoETbQk6eVXVv/TNVuonj4aA9TZKFxGkn?=
 =?us-ascii?Q?pbv/iY68nLuMhTB92O/oCy2fouHVl9omD/jAI9jhNqgRBcOMeUxQ+OcJK9KY?=
 =?us-ascii?Q?FgSuOCVJTTuEAzP6eKYxJy2/836aYi7zI+o4gPoT7TT6snpcnIe1ROXcUbY7?=
 =?us-ascii?Q?HW55kl9Aby7KfzOMusoYOoE381csD1MKKlEAzqC579j8gsf6Og43/pFcaWMo?=
 =?us-ascii?Q?1hPd0OVawaoDMrnWtJ/pw1Szc9H5ng3zk/M1VujiwT0+B5ikJ+8ldS8IQUDg?=
 =?us-ascii?Q?yJZ/t9rIGs2oTlaKDEtRlFVG8F/X5pIbZp+M/FmI72D/SW2kxx/aJVBbpt1m?=
 =?us-ascii?Q?XApBW29/PMOGoMAjUYrOL+hBPR8F7jwbLGGoM0O6ZsPu3Gz6cUnMaH4ZtPXS?=
 =?us-ascii?Q?swXsQyGY1bSMxj1pGLqZtpLZspiZhlmEdB0VMTMQPa4fNmEHxfS3h4YTCyHd?=
 =?us-ascii?Q?7WO7v10UDNB4fir9NzzKWseZfgV6uuS4dbyAV3dZ1oES7O84p9vpnThpUKIp?=
 =?us-ascii?Q?0HHMXflQGQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: eF2Dathb7dBdcHqHXP7RCF/oMBfnDjqYwu3kUTuJ5rGka18ob7pR5BBH2DbSb2bylY/xQhHMQBdxd47tFRWNCuax/S+Y3IgzJaXLEsbQEhUqJRIICIZ6mngoG4wDwbpA7VzY7I6XPUIdV1hoSr4rH6iaurGGrtD/hJ36K/B363yEqYRF5ySBpQJq9PLZ1IrCYFBmqmyobuggCaEF6WYQ2u4NWiNhzCG36CHDisURyqI3vh6BDiWU6dJVRfL5Wo5m6aCGV6vZ+wObsb8ev55YFPDNqJVISf2uEd6Qc9dRlRHMsvQsFwlQG89a4auyRD7+SDc+lxVlwlytGmjut8Y1rg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a6947aa-ab9f-46f1-8524-08df60d06213
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 08:40:22.4531 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kpka5FaZMOyp2un11ADOAe+6QLKsjbeqJAPqpcxyzF2IpQGHgEhf1pentWVh+UPiX1zp9CQzVWIi+sHYZ19TqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR11MB8800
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> -----Original Message-----
> From: Intel-gfx <intel-gfx-bounces@lists.freedesktop.org> On Behalf Of Su=
raj
> Kandpal
> Sent: Wednesday, December 23, 2026 12:08 PM
> To: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> Cc: Deak, Imre <imre.deak@intel.com>; Nautiyal, Ankit K
> <ankit.k.nautiyal@intel.com>; Shankar, Uma <uma.shankar@intel.com>; Borah=
,
> Chaitanya Kumar <chaitanya.kumar.borah@intel.com>; Kandpal, Suraj
> <suraj.kandpal@intel.com>
> Subject: [PATCH] drm/i915/dp: Retry reading the EDID of a connected sink
>=20
> Some DP sinks NACK EDID reads for a while after their link was trained, e=
ven
> though they already answer DPCD reads. On some 4K DP monitor behind an
> LTTPR on a DP-alt port, every EDID read about 100 ms after the link was t=
rained
> gets an I2C NACK. The connector then only gets the
> 640x480 failsafe mode until a later probe happens to read the EDID.
> drm_edid_read_ddc() retries the transfers only for a few milliseconds.
> If the DPCD says that a sink is connected, retry a failed EDID read a few=
 times,
> 100 ms apart, before giving up. Sinks whose EDID can be read right away a=
re
> not affected, and for a connected sink without an EDID the detection take=
s 300
> ms longer.
>=20
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_dp.c | 27 +++++++++++++++++++------
>  1 file changed, 21 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c
> b/drivers/gpu/drm/i915/display/intel_dp.c
> index a4c70a8133df..f4c9512590aa 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -6372,11 +6372,17 @@ bool intel_digital_port_connected(struct
> intel_encoder *encoder)
>  	return ret;
>  }
>=20
> +#define INTEL_DP_EDID_READ_TRIES	4
> +#define INTEL_DP_EDID_READ_RETRY_MS	100
> +
>  static const struct drm_edid *
> -intel_dp_get_edid(struct intel_dp *intel_dp)
> +intel_dp_get_edid(struct intel_dp *intel_dp, bool retry)
>  {
> +	struct intel_display *display =3D to_intel_display(intel_dp);
>  	struct intel_connector *connector =3D intel_dp->attached_connector;
>  	const struct drm_edid *fixed_edid =3D connector->panel.fixed_edid;
> +	const struct drm_edid *drm_edid;
> +	int tries =3D retry ? INTEL_DP_EDID_READ_TRIES : 1;
>=20
>  	/* Use panel fixed edid if we have one */
>  	if (fixed_edid) {
> @@ -6387,7 +6393,15 @@ intel_dp_get_edid(struct intel_dp *intel_dp)
>  		return drm_edid_dup(fixed_edid);
>  	}
>=20
> -	return drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
> +	while (true) {
> +		drm_edid =3D drm_edid_read_ddc(&connector->base, &intel_dp-
> >aux.ddc);
> +		if (drm_edid || !--tries)
> +			return drm_edid;
> +
> +		drm_dbg_kms(display->drm, "[CONNECTOR:%d:%s] EDID read
> failed, retrying\n",
> +			    connector->base.base.id, connector->base.name);
> +		msleep(INTEL_DP_EDID_READ_RETRY_MS);
> +	}
Internally in drm_do_probe_ddc_edid() a retry for 5 times is done and on ex=
plicit to that its 4 time so 20time but with a delay after each 5 try which=
 happens back to back. So can adding delay between these internal 5 retry i=
tself help rather than adding an external 4 retry.

Thanks and Regards,
Arun R Murthy
--------------------
>  }
>=20
>  static void
> @@ -6478,7 +6492,7 @@ intel_dp_update_420(struct intel_dp *intel_dp)  }
>=20
>  static void
> -intel_dp_set_edid(struct intel_dp *intel_dp)
> +intel_dp_set_edid(struct intel_dp *intel_dp, bool retry)
>  {
>  	struct intel_display *display =3D to_intel_display(intel_dp);
>  	struct intel_connector *connector =3D intel_dp->attached_connector; @@
> -6486,7 +6500,7 @@ intel_dp_set_edid(struct intel_dp *intel_dp)
>  	bool vrr_capable;
>=20
>  	intel_dp_unset_edid(intel_dp);
> -	drm_edid =3D intel_dp_get_edid(intel_dp);
> +	drm_edid =3D intel_dp_get_edid(intel_dp, retry);
>  	connector->detect_edid =3D drm_edid;
>=20
>  	/* Below we depend on display info having been updated */ @@ -
> 6740,7 +6754,8 @@ intel_dp_detect(struct drm_connector *_connector,
>  	intel_dp->aux.i2c_nack_count =3D 0;
>  	intel_dp->aux.i2c_defer_count =3D 0;
>=20
> -	intel_dp_set_edid(intel_dp);
> +	/* only retry if the DPCD says there is a sink */
> +	intel_dp_set_edid(intel_dp, status =3D=3D connector_status_connected);
>  	if (intel_dp_is_edp(intel_dp) || connector->detect_edid)
>  		status =3D connector_status_connected;
>=20
> @@ -6782,7 +6797,7 @@ intel_dp_force(struct drm_connector *_connector)
>  	if (connector->base.status !=3D connector_status_connected)
>  		return;
>=20
> -	intel_dp_set_edid(intel_dp);
> +	intel_dp_set_edid(intel_dp, false);
>=20
>  	intel_dp_dpcd_set_probe(intel_dp, false);  }
> --
> 2.34.1

