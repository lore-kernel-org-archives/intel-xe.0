Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB55606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 21:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bsaoISBb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FC8B10E192;
	Thu,  3 Dec 2026 21:58:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D55EB10E192
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 21:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796335104; x=1827871104;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=spusfybEZwUr6pjlFu8APKqEY6X9TT/wZ3AwXmn6Yro=;
 b=bsaoISBb3dVFcwAqFvic6UTlinVG32oNXHUyS4KUVLJ5v3BhhvT5U3y3
 2uZz4lz7rz7o3Mp6A1EVzTcvVUPfEXpmtcrwk2OU3UqA7wPAt2FmtedGL
 lkfczpXEdxTxnt5rtmmLvDuDRXztrnRb+/R36vXA98Nhj4Gc/KjqEiV1D
 N18goS7zUiQoR9+aNW+d0o+xsCe/aYYt47l3t5xJCo/ILiIaNAPSGQfeg
 kHBWn5+lraBUWI8aUz+VzK0L19mWfGtJJ0iCoPP9GC9yBhvrUcIOCEscl
 TmANzsfgB/YOUufP5xFms6KYOD54a6Yu8CCaMK5T7kkRP9w6gDHIc7+sf Q==;
X-CSE-ConnectionGUID: aoUPqna/QKyb8t1Wx55RWw==
X-CSE-MsgGUID: SBWy8vFiSQC0UDTSf+iABg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5317609"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5317609"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:58:24 -0800
X-CSE-ConnectionGUID: yV5VJjY0SXqIKGUm2IO9OA==
X-CSE-MsgGUID: 8jl1lgVOQOeLSPJnoHmJtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14125537"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:58:23 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:58:23 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 13:58:23 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.42) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:58:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w58U8ij8KunUekpyWq1HU0ap5uRKYuTOuQX7ezbvGL+OZh0iwFJTKn2HAzRrvcLBMzCS6hz9BeKP0McPXleEX6/WvNz0wthCNEbIOMcnIEmYHj8wd9bP5hiURbUZcNiWD2gW+nrfe/ucFD28w9lpw+Tid7Bon1X/3mVm5gFA92gyTWSaz6dbDfk0VpWwSh45ihyBmOfJofqiuhhe3RCVy8rveZmbvnmHfnsv75KmpsJ1gYm7FtrASYB/YTJdmboYBdkvUZ+5ICNT1ZAzIoJU6QMa+qdjgz8dJBafChoyQ14N24cDVJQDcHwlqlyUR1BOiODjWKQt3r9SLU9NO6bx6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=spusfybEZwUr6pjlFu8APKqEY6X9TT/wZ3AwXmn6Yro=;
 b=cFJJxLhqehiFKXiOLwLoPuYzbHvb3UmSZoTlfL9xuhv6I/dPLT5IpTnzbnZRtcl3xyt3DmWJ7M1nfVBLfdng6qOQCW5/2tc369KYo6jWr0Ap3GnFIWCR2vEemo/zFA71+XIVTapRQfXw1vsU+lxUpr6zZX69FB7kXHNSnz7zJhMMYkpjJ4uloPi9EOUZodictuF8cGX7pQJc3v6xkMqIlK6Vvx0y1AU6IYnrD556DxFDgtVwm+oPk6JnSnSZWRjHo4SfyiZbDAMFUjij4k0CQx0wF3FZz0307KMyz9KjQmFlRKafE40CWdq1OyCusIELnuNdxST24/Qid3k1ICiDQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by CH9PR11MB944095.namprd11.prod.outlook.com
 (2603:10b6:610:338::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 21:58:21 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:58:21 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Gupta, Anshuman" <anshuman.gupta@intel.com>, "Poosa, Karthik"
 <karthik.poosa@intel.com>
Subject: RE: [PATCH 04/15] drm/xe/pcode: Use xe_pmt_read() for the pcode
 version
Thread-Topic: [PATCH 04/15] drm/xe/pcode: Use xe_pmt_read() for the pcode
 version
Thread-Index: AQHdg2JX8dzTbTwAakGnY2wW9Tzht7dL2+rg
Date: Thu, 3 Dec 2026 21:58:21 +0000
Message-ID: <CH3PR11MB046149A60DB1957EF35B1870E2C14B2@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-21-rodrigo.vivi@intel.com>
In-Reply-To: <20261203201003.2301159-21-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|CH9PR11MB944095:EE_
x-ms-office365-filtering-correlation-id: 3677fdd4-90d0-4288-e365-08df51888c04
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|38070700021|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|10067099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info: XMGPXsvWQNUbESPmWK70s5mKyheny6UOfsCyCrWxGHVK6XHzs0tQ6AsW6ji7O111JZcN9Qu/tu33wmgtqgyaE7L1mNJtXJQPDS2fGQT4VGlPL3vxma9OyoNEveghwNkSVKUwvo0bAGVJJu/I255nZmwLPfk8iO1jqEIh/D+b9PeBumRTa95lY63y5fenikTzKOlyIZh275utY0yGR1MpXItJKqk0X9xKHspJGc1263oRLiYoCJPzc7gU3iK0ALFkpBMVlgWhWXF4OU3dHZh36JlDk70o4KVHjrrzyjuW5QY9IzCuD6a5gwjqvoEbK+3DxZP8VYEy8d979SCrIHvmSTIIxX6f1ReJwzKF6GGNeWL8kGGOjB9oIcSA1+smQZs1c2Lsb0+rme/sM+8gNsNlLcR7u7li9LT+gvcFtht+MFqqr2wRaX3lAhRMApO/JQ01RXoMwjLqfw8TKXjD/twxWCq9kmNiRQ4+jvPuEY4/V533ndpD8KqnPzu7oTLmFw19NJBHuvKKptM5Qh0Ulm1UhlFl7px3FKMbeFSedyNc/verX0M2VIwq+jnhgCAnOgk4rn6+QxKWW+fRzObSbCpmy1Qpcuo9J1mXQFMwOmhPO8cOj8hR8oS+F3ijlTW2BZ3rGCzqX4io0hDQZ/qExZKwXBw0kgiLPS4BlNGkITUPZYoyX236Mi1OSM76uQDDEWQ4m5rKKEKhmES7fO3MH3ZRbT1HNJ/y897oUe1n6ZZXwa8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(38070700021)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(10067099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?PfKDRkp//uYh6feZhUPs3nSb6BD/q1KLiYe8rVhAvsDAdcNT4N8HHyznuOIK?=
 =?us-ascii?Q?GtXYxq86riL2+Nmlpw8Vab7b5pP//of78vk0RBSrTUQr/tEx+3luIc5QZR3q?=
 =?us-ascii?Q?Kqgt8+VHuLowYQJRdkVmpxg7HYzM7AHPeXkeOelQ3lbcG91ngCf3GznOOlRq?=
 =?us-ascii?Q?nuElxejRdeSzz6af/cx7zLPP6luqLlrKZthQ+e/jY42/2Tcd6kHAQbQl6DlE?=
 =?us-ascii?Q?9W5ni1EgGClhHilq+Y67bayOYZVy7czT5vs8kII1qcZXDU8YUzULjh1kN7NK?=
 =?us-ascii?Q?XpPLH8sAPZ9wiBiiqmlelHMWhT1BVbt1/i/GsGfMdhwPpC06+p7tekAkpO3O?=
 =?us-ascii?Q?yeW2pOrtPsNdnt5nk80PIU/0afl7Rqry9nEVuhX2s+6OC6yJ+4GZocer5jKQ?=
 =?us-ascii?Q?JNc+/njLZknD8POL+I3n+vYrKRRmzSqhqws8N7vq72VZ+y4IHB7ma3vnPJP0?=
 =?us-ascii?Q?jiYUtuQLe+7mF2X47hR457FujDf9Nicds8xdaR+4fQm2gQa8DgjGQ0BJJO2C?=
 =?us-ascii?Q?bSYM/t2wA6P2Upm7CB45GA7Pz1vAC3BfrOwcv14FlMbRPiUXsNwJJ4W88FEE?=
 =?us-ascii?Q?kauAg8KUv5PppxPIw+bv28/W4K6fOTnLhb/Lxkwt4RW7A0ppRIBOlREO+jK1?=
 =?us-ascii?Q?nQAokgBhUFP8ZzAbtaImQpcC/TNIx9r/u4GUtb+BAwRMBibUHBIGRKIviAU/?=
 =?us-ascii?Q?WadmEelPkKuxP4VFVSxXyl9WWMLej2SsIbXjcKMxlogvk9s2C6Ply/n2t+xP?=
 =?us-ascii?Q?D0D9NX4m3N/4f/QKBy8eNJL+wu8z6XCKxZy00owbF3zolnzW2t/u9uC3X2BM?=
 =?us-ascii?Q?wCMZakRtsfzvShMqkqEV3P5Q8k7qd64BQDo5ok0IqwkknVDohibMxiBxoDDE?=
 =?us-ascii?Q?QkW6z8dPF+E3bvwjQdvFlYngDoR3ByVVUmMSjPdhKymapinvunNKPgMX2j/f?=
 =?us-ascii?Q?VRUFIf3pOuEtbgEqQ8uJErrVM70Oc2cRUvl70FckrSxRoNxUMCijsjYGvk8L?=
 =?us-ascii?Q?QdTEWDJYwVxdHJXgbvB00TWfBUwda2DIoSz/rYgX8wmCkV4FsnxusWp1NxLr?=
 =?us-ascii?Q?BI/q5JlmcUL+7X3VO5RLan1ITpnT4D3ICMAJHPoQSFzKgmlVSzHi1SqxZuHa?=
 =?us-ascii?Q?+9Stkh+TiTgTq8JZXUZYqCNC7VjT2tuxlyco5K93B4YPIIoE/4VE8kqOs9HY?=
 =?us-ascii?Q?WeVfNCusFG+Z0g7QjKrxseFAOGCcSAynEOnAHP/Gc44y7pVNk2ZXAF7FpDQk?=
 =?us-ascii?Q?+bezvr+YO8zTcCvOGkdcL3P6a9cUlAYglwqkg2NCWO7OHjPuFCE1FIEi3TrO?=
 =?us-ascii?Q?s9t8NeYVN7WQRPm9HewJZZr61xNBY9l0QHxDOF9DToBSekWjjso4NNP+t7H2?=
 =?us-ascii?Q?koOVkXi2Jk0lCo0h5aQihaXgW5pjRbNVBj6Cv0fq+7rIHNQn9MYf4cb8zMfR?=
 =?us-ascii?Q?KCOzyNiS+cQnljrCSEH7znMEovYKWGJIpkAa/OCPJXmaybAtqKrbzS0bdaqe?=
 =?us-ascii?Q?MANP4h5XvHzlB+4EYA2mTomL+t6ZTEtL1XTNBKqJxGuKFSUd3w7lGigOtaP+?=
 =?us-ascii?Q?aBXPoTloJgfdHf8vW1GHuWy8mG9oUjWaS90ddp6IywgYD9czYKCsFyty07iL?=
 =?us-ascii?Q?p2eZnhRMa0rwDYg19+pBP3hkhRA9NTP2Evh6xSdnyOU4CI4uOmqvvxJ9vUfd?=
 =?us-ascii?Q?vRR0iYM07JtIOOyyPm4T6pHVItgWgfMaMtpM5hh5W1DL6cWxQTRNgiJVOtcF?=
 =?us-ascii?Q?xZSSslvo+g=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YUN9BCXbpH3TIqsaSU1ZVf1mbTszv+0URDBQdQO6Jspyyi9jYaTg6zi+wuRPqNKTalWC2LtvXsuvWQ7hfou02myQ67Li9sJ//xdOw/tcFSOk0zEzYFN90ljZ8BbtFpoUQ0kvGZI73YBtIr6/MaCZRJTzsfYtYri/SNRm5CkNe8TGaZEa/Qsg5TL6exup1Te6pxVigdVMKL0FDHhr71gQElYLKfixEy9HraOcP91IpuDg6TbbqKX4lEFGcLB9jmt3+8zKMrxS7HByM+AZsDngEziOnsyzTR1gU7tcLJDK0zfUhLL2oopRONcSPCAdtjb3dxRbQWj5/hjov8v6lBm52A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3677fdd4-90d0-4288-e365-08df51888c04
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 21:58:21.5910 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: T/APISvsjs0Fb4OHZ9iim5V95iX+lQLOAoFpBaBFCAKRbP3bJpzFj/7aguMGqfl1AzvDFGj1IIy5XIQ50wg7N+qy2uH1j8yjnXykeKgQR00=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR11MB944095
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



>-----Original Message-----
>From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
>Sent: Thursday, December 3, 2026 3:10 PM
>To: intel-xe@lists.freedesktop.org
>Cc: Gupta, Anshuman <anshuman.gupta@intel.com>; Poosa, Karthik
><karthik.poosa@intel.com>; Ruhl, Michael J <michael.j.ruhl@intel.com>; Viv=
i,
>Rodrigo <rodrigo.vivi@intel.com>
>Subject: [PATCH 04/15] drm/xe/pcode: Use xe_pmt_read() for the pcode
>version
>
>Read the pcode version from the PUNIT telemetry with xe_pmt_read(),
>instead of getting the GUID first with xe_vsec_get_guid() and then
>calling xe_pmt_telem_read().
>
>No functional change.

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>


>Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/xe_pcode.c | 11 ++---------
> 1 file changed, 2 insertions(+), 9 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
>index f465decbf946..7d4901780d7f 100644
>--- a/drivers/gpu/drm/xe/xe_pcode.c
>+++ b/drivers/gpu/drm/xe/xe_pcode.c
>@@ -414,18 +414,11 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early,
>ERRNO); /* See xe_pci_probe */
> int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version
>*version)
> {
> 	int ret =3D 0;
>-	u32 guid;
>
> 	guard(xe_pm_runtime)(xe);
>
>-	ret =3D xe_vsec_get_guid(xe, &guid);
>-	if (ret) {
>-		xe_warn(xe, "PMT device is not available: %d\n", ret);
>-		return ret;
>-	}
>-
>-	ret =3D xe_pmt_telem_read(xe->drm.dev, guid,
>-				(u64 *)version, PUNIT_VERSION_OFFSET,
>sizeof(*version));
>+	ret =3D xe_pmt_read(xe, XE_PMT_PUNIT, 0, PUNIT_VERSION_OFFSET,
>+			  (u64 *)version, sizeof(*version));
> 	if (ret !=3D sizeof(*version)) {
> 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n",
>ERR_PTR(ret));
> 		return ret;
>--
>2.56.0

