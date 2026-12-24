Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8957606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 05:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HUHfPQG8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6644810E04F;
	Thu, 24 Dec 2026 05:52:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB4A210E622;
 Thu, 24 Dec 2026 05:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798091517; x=1829627517;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=wCQ4ecqkCQqvH2Y/BrA8l76LjZoZcMADkrcNuHke+08=;
 b=HUHfPQG8MOxdoSr/NtPlV4BGbQ1SK4pNwU1otihiaoAJUkf85tTHnKWd
 XMhb65vnasrXo/Iwf3tteCJPKfMxBfZA8wGT6eHPNa7TBqu9TMCzYdTdx
 gmK77jgtvSzHSs2ZpLYPZw8NC7x8XprBLK+pnj26XFZyDvjfBX/BFTjBB
 uCw96IkX/uF++pCiWkzqSSLpH6jKMn3CkTGSaZ9vg8If6wJCOYLHxgTEg
 JBuuCPPlXn1SEOUUk/ASZTHb9/L3vngha0wkGegK6snohdoklc4EqIL1z
 /QXkJbC9MHX6qt0zvefbPAS8TSAAv7gCTlBGshbqWij0SHQJySdcJF2O1 Q==;
X-CSE-ConnectionGUID: rQbmZq9aQgetE/E5Xb//tw==
X-CSE-MsgGUID: h1XQjJh6Sc6qFv61cuOroA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7093698"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7093698"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 21:51:56 -0800
X-CSE-ConnectionGUID: D20JAprfQ3yHdI4VslzQhQ==
X-CSE-MsgGUID: F+YXe7OKSfKJcFLenAfkUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19791507"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 21:51:56 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 21:51:55 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 21:51:55 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.61) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 21:51:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=voDhePoYLjqszHewWjM6ufp2CWFrJeonIbyNmgeFDBrhsasqEMWMckZI7jbkbvocFZDTMmTJNbG8G62dr2m08OZoi1wwBi9Jsdgv3GK4+bTyFkrFQQHiFPAMk8evFZN0VMaH4noLRECfDTBxktWrZiQ7mnCiY6HlQHduOo07dm+5jtnradgk5TxUG3/F7v+V0XOSHNTNDCv3pt7107U3oGdVUOdXeqW7DTrikxqZ87AHpE35Smycw2UP9t09CZ9BKGfBZuXmkUPuR60wCeHA/gVM7VMl1ITFjKO/ZcZ0VbDhyaKZVMDd3QtOZQ6nXFHliLYQrvHYg7itxKRbrf52fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wCQ4ecqkCQqvH2Y/BrA8l76LjZoZcMADkrcNuHke+08=;
 b=Hgv+K2TZYGGkZOFvrCsLnb2Xvw6QuGSP7QrviLZLTEErIRlgHBKO9DcEhWWJAwfxJGpUj5/7PX1DUvoHFzIC4wbpFDul6SU9TsX6FqkEmxeipLr1lEm7urhoL4yQNgZ0mE0XlD68BNo3ebM10pInIs8BnmocbJMy8vXWLWC0em5PX9kdwFDisboZgeGaScjmZ5/1IMIuGhWa2eE9XUWV1qXNy8pT2mtA2tkarDL4r27NfsdjkMD6vSb7hQoU5dvvITqk27z2Q5p2Vx4k3+iD03NYcVmhgiX5s8MO7Ln2LnmdXeEmHKVvAEgQK7k19j4nWJ3ZMSzittBEPih6yrTlhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by PH3PPF7A88A980A.namprd11.prod.outlook.com (2603:10b6:518:1::d32)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 05:51:53 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 05:51:53 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "Kandpal, Suraj" <suraj.kandpal@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Deak, Imre" <imre.deak@intel.com>, "Nautiyal, Ankit K"
 <ankit.k.nautiyal@intel.com>, "Shankar, Uma" <uma.shankar@intel.com>, "Borah, 
 Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
Subject: RE: [PATCH] drm/i915/dp: Retry reading the EDID of a connected sink
Thread-Topic: [PATCH] drm/i915/dp: Retry reading the EDID of a connected sink
Thread-Index: AQHdkqg6BdFz4xVSkU+87AexJs9QNLdqS3AQgAACXQCAAWCwMA==
Date: Thu, 24 Dec 2026 05:51:52 +0000
Message-ID: <SJ0PR11MB50393111716F9F320F32E0C0BA26A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261223063751.2047775-1-suraj.kandpal@intel.com>
 <SJ0PR11MB5039A1BFD5AEDEEB570B5FE3BA27A@SJ0PR11MB5039.namprd11.prod.outlook.com>
 <DS4PPFE901A304F3FEE1DCE57AE4A903ACEE327A@DS4PPFE901A304F.namprd11.prod.outlook.com>
In-Reply-To: <DS4PPFE901A304F3FEE1DCE57AE4A903ACEE327A@DS4PPFE901A304F.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|PH3PPF7A88A980A:EE_
x-ms-office365-filtering-correlation-id: f8c0237b-d271-4b7d-e6f1-08df618202c7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|1800799024|23010399003|22082099003|261022075727099003|261026121527099003|261022105027099003|5023799004|4143699003|10067099003|11063799006|261026140227099003|56012099006|261021123027099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|18002099003|38070700021;
x-microsoft-antispam-message-info: 0jAiaDsSy04/sV0B56MQ3rWCRbVDQr98WzilzXWZYLPZjC1BjpGaPsl82FbHu90W42YJDkSwiGT0au/yZuAjkS8wNbbsuIPv0nXttnwc0xwpECMIA33Ul7HsBSWh32ksekBVMP8eSh9BcLs9jpWYXm4l7mo2plqwZdGuLC3vEJqvTBCGQIsH9CC6ASUDNRZk7FsSSE31GAOf6RordsikoNsxZAgEkp7GDenj8URYLcWxtxqb47dDi9cPyjcZkjFHGOMm/+ooAgC3JuATmPxzni8M1s2GTc7FapUIBjUWBjeprZDHKNmBYEyyyyppocEkJk5N+ClfCe86wkMLVqLjodbjYK2nEFP6hPgRI92OvNqMr6ZOhifXcPC4NQF8UGC7BzB+zpV+964gn7q9QLHClDNxs8oFD1Zo8+GolDhpr54W0kWXJmrl6knLEl6KLThRmPzq+kUIeo2TZoemznUJJAAYiey2f6tzIvGnohHAqXrYYCpZ+9BJkDH31rj+Y0rQ7FJYZM6Q8f6xFR6ONB9eY3L4+W87rXVI5fXEpjzI8wyCTqeBCTdTk5PKSOk06tMp8SAkN1QJYUNDYi2DOLoQPgq62BQyJQrNpS7T2u8hmeTDddSCtaC3SBb7upZdAe4uWJ9dRrT7QVoiVRDRWVBg2e1XWC9169cvEMf2lYWGn0CUR8mf7nRV7mOLDvb6Qy2mEJnppp+vGjh8m2tNg0tU7EdLscaeNLRKREpNmaZMD1A=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(1800799024)(23010399003)(22082099003)(261022075727099003)(261026121527099003)(261022105027099003)(5023799004)(4143699003)(10067099003)(11063799006)(261026140227099003)(56012099006)(261021123027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(18002099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?SyfkixjcVCThgacrshA1uD32pDluBYC/WrsV7+lIGXlMyWGo7P9Dax862Lbv?=
 =?us-ascii?Q?RbUnFRz1p7yeTwxdR9+vWgl8yt4gO5NRzzOzP6WlbH1OSwCQYpojax23Vh+d?=
 =?us-ascii?Q?+mda9TNjjqDl24hzSe25hyjoZe74vnhG5BBcS4DO9PPv2IDi8KuxxqqGo/Pq?=
 =?us-ascii?Q?NJUM8yZRa4bKWPydBSCAr5olKK0S2HApEjKE6OddESbYR+zyWBkvfjYgiUUG?=
 =?us-ascii?Q?UpO0xvenVmuapEE+OKXjJofIwdFZhAlzj0uNru2K4zor28hQeq2dpuHx/YwO?=
 =?us-ascii?Q?+nRV5eki8pMEbVbubnEeNvbPzHCxaNEqfRN9uJnL3K/Im1JAUF/7XPtFqp8R?=
 =?us-ascii?Q?Um5eqFo+TiNGx/p0fr3mZXpqHLoEqBN8+EUDCpE2jmqzdbdkbTi2f8Z4ifkY?=
 =?us-ascii?Q?Y/1qI0Vv0DgY23l/0kks0TTC9kbi9+Wp3X3KCbXhU4LU1DWpz1XIzYACOcO5?=
 =?us-ascii?Q?F8wBFUM7RfwERTJwH3X00A+o5XNGBSXKJCscqEexCxbHSb+tn0IZheh+lhSa?=
 =?us-ascii?Q?+bQuE5hJne8TLYQhxxSJ4IkYEdFk3mNb1Y/Cif/brU/KlXGJEqiHrGUnMWOz?=
 =?us-ascii?Q?/36slhvpBNSrTnXrVBrqjnHyJ5eoLxvubJ8Nv36jM6t22UhAgGE6hmHnNt9v?=
 =?us-ascii?Q?691qzD/cWrl/35tqzIKYxQA1NIOZ38teq0UhSjBM5lH2JLcqYfmmUZPZd+50?=
 =?us-ascii?Q?U+jwXPfCgnC+CkoQwiWV0a/wGUsbU0nz3tGZr+EmeQ4EtFxW9YRl0cnnhemK?=
 =?us-ascii?Q?Z2CyQDYBAA41FLzq4RFMricziMKruFsirVAy3rjKuyyJbIh9fiSr7Xq5BCI0?=
 =?us-ascii?Q?DdmzugLoOLOCQ501yCKkvOjh3RgttA816ThRvNLBTJZBajxR112WO3LQ+ZxV?=
 =?us-ascii?Q?Hus1qKCuP9mW5fuizAfqChc+uRpFedXo4VDhMl/zGkmLWx8eWOOYB0GRLkx7?=
 =?us-ascii?Q?HSiwV6Y1uB4FRxWnMFgUMYeeN2IftEmvSWdncJA497VxPUx0jHTRc4qq/oCJ?=
 =?us-ascii?Q?IkbbIghcgkuUmuW5hteyA7pQN11NPGUncLRH/N5BdyQ7fgF0d3v0n3zWNtBZ?=
 =?us-ascii?Q?GJiTZ/mhDskhKNlWM62IfxdSzfzxkiEjK4uSePtvHW3E2sOEr+jQ7DfuChiI?=
 =?us-ascii?Q?n/wl4MMI+1nEWZC+gaL4bZrq1sNjGVzYhn8sSsRYp48t8gTdm8rB1K2BtCZy?=
 =?us-ascii?Q?RpUK0m9GS5vQyG1qr0fpYoFQEpPr9fQTX8X8r/be5gplE5doCmpxMFnziRy0?=
 =?us-ascii?Q?dcTeK9d2JUrfSEoSKopLiMxK+g/DnrOZkYGgBLsoY5rq3d9/x/NlbEE8+sjc?=
 =?us-ascii?Q?Sv7HI+5nfTS55dwC7JFWI6k6tLM35AEdfGINvStj+buKYxQQamAO3Zo7rE+K?=
 =?us-ascii?Q?KnAjcqpgrTaBvOd+5nmhYzqsp7rBB9ekDnzn3UAl9wJLhdVWFdnzc24qc7Ev?=
 =?us-ascii?Q?QCSpj0MbmFHw+GWU8pW9L0Jykm9hcIvhgLzTgjiTulXMjhLILgQHb/0YYRPI?=
 =?us-ascii?Q?eNrqzt+/Laju9iVRW8m1G1mhVb8gPhrprY52OSBrtBxAuhFQWKO8xnMQ9MSd?=
 =?us-ascii?Q?ByVVzTcNvMgqUBBgB96WGR/+YMTbTfcseRvcGRIuUYK7s0eem7dHemzLgJN9?=
 =?us-ascii?Q?6eXK7dac2++x1VmdO8WcY+6oWcV853HkgXNbBA/7gF/rbPxZ/psKIfBjhfmD?=
 =?us-ascii?Q?ygeut3tdlzaKSkx24e1se78a6u3xGCq5EAAdOhUL7NHhT25q6s+M0VIHYL+V?=
 =?us-ascii?Q?Nru5LApL+w=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Qe9+GoN2JKWHdt5p/5Fo8M7YTol/Zx4DK0Z/IAWuSJrbLoUxQWscEMNcvkSl9T36WB9VL/DA0lkXoRpzkUdtl/Dq4ZSp6IePM1i2ys51tGcbJIrgBJESu1eVNQiXbZJ99gaG20aqQ942l/Sh4vf1xj9exUaPRN+xDu1dgymQswlP7qrAQHeSUMKNmbvB/lX2uYXtSBAwtDfOAmdrcAix8aYJVBtZ6sLsgemaepKNaGKkHkAzLLOs0Nm56v9JruLlMnvxsBlmMHKsjSGbLE2yXKIzVmByiCDZVGb6wckOTWe7WG/NAb4wDXt3iAPvM53wAaCuxhUcJPCzsXuRQ9yH+A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8c0237b-d271-4b7d-e6f1-08df618202c7
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 05:51:52.9787 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Rpj+fbMpWa2dYTOwHpjOgJZvoDabyclJcfAJcX/MwEbzHqrBlzKOIuwIGF2+7iMDXCQnMBmoEMnRINrsiBC/zg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF7A88A980A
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
> From: Kandpal, Suraj <suraj.kandpal@intel.com>
> Sent: Wednesday, December 23, 2026 2:13 PM
> To: Murthy, Arun R <arun.r.murthy@intel.com>; intel-gfx@lists.freedesktop=
.org;
> intel-xe@lists.freedesktop.org
> Cc: Deak, Imre <imre.deak@intel.com>; Nautiyal, Ankit K
> <ankit.k.nautiyal@intel.com>; Shankar, Uma <uma.shankar@intel.com>; Borah=
,
> Chaitanya Kumar <chaitanya.kumar.borah@intel.com>
> Subject: RE: [PATCH] drm/i915/dp: Retry reading the EDID of a connected s=
ink
>=20
>=20
>=20
> > -----Original Message-----
> > From: Murthy, Arun R <arun.r.murthy@intel.com>
> > Sent: 23 December 2026 14:10
> > To: Kandpal, Suraj <suraj.kandpal@intel.com>;
> > intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> > Cc: Deak, Imre <imre.deak@intel.com>; Nautiyal, Ankit K
> > <ankit.k.nautiyal@intel.com>; Shankar, Uma <uma.shankar@intel.com>;
> > Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>; Kandpal,
> > Suraj <suraj.kandpal@intel.com>
> > Subject: RE: [PATCH] drm/i915/dp: Retry reading the EDID of a
> > connected sink
> >
> >
> > > -----Original Message-----
> > > From: Intel-gfx <intel-gfx-bounces@lists.freedesktop.org> On Behalf
> > > Of Suraj Kandpal
> > > Sent: Wednesday, December 23, 2026 12:08 PM
> > > To: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> > > Cc: Deak, Imre <imre.deak@intel.com>; Nautiyal, Ankit K
> > > <ankit.k.nautiyal@intel.com>; Shankar, Uma <uma.shankar@intel.com>;
> > > Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>; Kandpal,
> > > Suraj <suraj.kandpal@intel.com>
> > > Subject: [PATCH] drm/i915/dp: Retry reading the EDID of a connected
> > > sink
> > >
> > > Some DP sinks NACK EDID reads for a while after their link was
> > > trained, even though they already answer DPCD reads. On some 4K DP
> > > monitor behind an LTTPR on a DP-alt port, every EDID read about 100
> > > ms after the link was trained gets an I2C NACK. The connector then
> > > only gets the
> > > 640x480 failsafe mode until a later probe happens to read the EDID.
> > > drm_edid_read_ddc() retries the transfers only for a few milliseconds=
.
> > > If the DPCD says that a sink is connected, retry a failed EDID read
> > > a few times,
> > > 100 ms apart, before giving up. Sinks whose EDID can be read right
> > > away are not affected, and for a connected sink without an EDID the
> > > detection takes 300 ms longer.
> > >
> > > Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> > > ---
> > >  drivers/gpu/drm/i915/display/intel_dp.c | 27
> > > +++++++++++++++++++------
> > >  1 file changed, 21 insertions(+), 6 deletions(-)
> > >
> > > diff --git a/drivers/gpu/drm/i915/display/intel_dp.c
> > > b/drivers/gpu/drm/i915/display/intel_dp.c
> > > index a4c70a8133df..f4c9512590aa 100644
> > > --- a/drivers/gpu/drm/i915/display/intel_dp.c
> > > +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> > > @@ -6372,11 +6372,17 @@ bool intel_digital_port_connected(struct
> > > intel_encoder *encoder)
> > >  	return ret;
> > >  }
> > >
> > > +#define INTEL_DP_EDID_READ_TRIES	4
> > > +#define INTEL_DP_EDID_READ_RETRY_MS	100
> > > +
> > >  static const struct drm_edid *
> > > -intel_dp_get_edid(struct intel_dp *intel_dp)
> > > +intel_dp_get_edid(struct intel_dp *intel_dp, bool retry)
> > >  {
> > > +	struct intel_display *display =3D to_intel_display(intel_dp);
> > >  	struct intel_connector *connector =3D intel_dp->attached_connector;
> > >  	const struct drm_edid *fixed_edid =3D connector->panel.fixed_edid;
> > > +	const struct drm_edid *drm_edid;
> > > +	int tries =3D retry ? INTEL_DP_EDID_READ_TRIES : 1;
> > >
> > >  	/* Use panel fixed edid if we have one */
> > >  	if (fixed_edid) {
> > > @@ -6387,7 +6393,15 @@ intel_dp_get_edid(struct intel_dp *intel_dp)
> > >  		return drm_edid_dup(fixed_edid);
> > >  	}
> > >
> > > -	return drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
> > > +	while (true) {
> > > +		drm_edid =3D drm_edid_read_ddc(&connector->base,
> > &intel_dp-
> > > >aux.ddc);
> > > +		if (drm_edid || !--tries)
> > > +			return drm_edid;
> > > +
> > > +		drm_dbg_kms(display->drm, "[CONNECTOR:%d:%s] EDID read
> > > failed, retrying\n",
> > > +			    connector->base.base.id, connector->base.name);
> > > +		msleep(INTEL_DP_EDID_READ_RETRY_MS);
> > > +	}
> > Internally in drm_do_probe_ddc_edid() a retry for 5 times is done and
> > on explicit to that its 4 time so 20time but with a delay after each 5
> > try which happens back to back. So can adding delay between these
> > internal 5 retry itself help rather than adding an external 4 retry.
>=20
> That changes the behaviour for all drivers using this drm core helper.
> I am aiming for this to be a i915/xe driver fix.
>=20
Would a TODO/FIXME help in keeping track of this out of spec WA to get thin=
gs working and not leaving the display in a bad state ?

Thanks and Regards,
Arun R Murthy
--------------------
> Regards,
> Suraj Kandpal
>=20
> >
> > Thanks and Regards,
> > Arun R Murthy
> > --------------------
> > >  }
> > >
> > >  static void
> > > @@ -6478,7 +6492,7 @@ intel_dp_update_420(struct intel_dp *intel_dp)
> > > }
> > >
> > >  static void
> > > -intel_dp_set_edid(struct intel_dp *intel_dp)
> > > +intel_dp_set_edid(struct intel_dp *intel_dp, bool retry)
> > >  {
> > >  	struct intel_display *display =3D to_intel_display(intel_dp);
> > >  	struct intel_connector *connector =3D intel_dp->attached_connector;
> > @@
> > > -6486,7 +6500,7 @@ intel_dp_set_edid(struct intel_dp *intel_dp)
> > >  	bool vrr_capable;
> > >
> > >  	intel_dp_unset_edid(intel_dp);
> > > -	drm_edid =3D intel_dp_get_edid(intel_dp);
> > > +	drm_edid =3D intel_dp_get_edid(intel_dp, retry);
> > >  	connector->detect_edid =3D drm_edid;
> > >
> > >  	/* Below we depend on display info having been updated */ @@ -
> > > 6740,7 +6754,8 @@ intel_dp_detect(struct drm_connector *_connector,
> > >  	intel_dp->aux.i2c_nack_count =3D 0;
> > >  	intel_dp->aux.i2c_defer_count =3D 0;
> > >
> > > -	intel_dp_set_edid(intel_dp);
> > > +	/* only retry if the DPCD says there is a sink */
> > > +	intel_dp_set_edid(intel_dp, status =3D=3D connector_status_connecte=
d);
> > >  	if (intel_dp_is_edp(intel_dp) || connector->detect_edid)
> > >  		status =3D connector_status_connected;
> > >
> > > @@ -6782,7 +6797,7 @@ intel_dp_force(struct drm_connector
> > *_connector)
> > >  	if (connector->base.status !=3D connector_status_connected)
> > >  		return;
> > >
> > > -	intel_dp_set_edid(intel_dp);
> > > +	intel_dp_set_edid(intel_dp, false);
> > >
> > >  	intel_dp_dpcd_set_probe(intel_dp, false);  }
> > > --
> > > 2.34.1

