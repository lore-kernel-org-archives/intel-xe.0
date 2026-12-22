Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DDA606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 06:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ReVyN2Nw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C38A10E49F;
	Tue, 22 Dec 2026 06:16:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE1E010E49F
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 06:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797920199; x=1829456199;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=g6gaZFc9cc8QmP4uKl5f8lglL+2xAsdgikWS2WIBRms=;
 b=ReVyN2Nw0JY0t+EsyPwGOD/7OVAMkjIF3Nm8jSG+ehLdYXQidQJjcrsp
 Rttdum59XZqRays0BCBUAtL1armqCbLomAYIQWoKJq6pWGK1Zsuxx76cu
 1cuvSp5q86lJAauN/MX7w3sPlpqDBpy+q9u4pBp5nDaPo2twaD85T3b6e
 ufYkfx6gjDvI5xtkVymwhpkYzfXIF8yumeDxnC4U/osL8rCDUP4qpFRjw
 yeR3SIoJrScDmkFwPfbN+HxB5wgvY7aWJya3o2RKFopJIehLpsPvdwoBS
 AF2wliRg2TOqS12UTii53fqYFCTjgGhmtk7yHEEN1ZmvmZyMUAtFctk30 w==;
X-CSE-ConnectionGUID: VDWnR+bIQKmptkturQxCRQ==
X-CSE-MsgGUID: YiudGOcIQwKHc0Db9IAaew==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6951066"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6951066"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:15:58 -0800
X-CSE-ConnectionGUID: MSAzZs1EQNWxm7TgowztUQ==
X-CSE-MsgGUID: 1Xk+IWgLRiGbqMFE509usQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19061634"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:15:58 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:15:58 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:15:58 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.42)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:15:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OMIdmSNkfEDIS/BdFeeMC4jboyqtzxSfsvsXV2r7Nq2IRf7s4efN61K8liwOqDR+97syKZEGA4hHWZ9dn9t8H1oPZU8ghNTaAvLotbEtEMQxVnjvzQkcfbLOgCgPq06ovlUvqozd+qVTMqCadMBG+iiTMbtUxTrOy6rCh06NId7EX+7uR0MmjsKn5CqFE4QGKjNlD/5bt+6GeX6P7TFuT3vUMI8EQq6X0nK4ibkQRWTy1IWKuf4rwQOghHzkhvHSb9i6X5XYCx+ND679aTDVOqQfBLBGmxSuZWjP82rpfiN7Su9hO9zP/UGodJTPpld4jcaeKTTKl4pycgmJRDuyIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g6gaZFc9cc8QmP4uKl5f8lglL+2xAsdgikWS2WIBRms=;
 b=piLhs6Qt+oBtcqHMXIdcqlcthyc4Hp3x3t9s5Z2CuBORyqJofdmvVksq0Y4VVKQqB/vATx9OFpXNejaDr+/agRvBFTuk60i5JnYOcS+TDOACRqsIrbLD0mDyjh9ZV1GdlkD5TrEx/5XfL23/LoPLworinp1EmmZYzY1W6U37Z1OboQbfwWkWfWHeFO5frfuPeH03x+RmG+/RRuTvudC1YkMSqM+DeVvMke3/+xLlgR9EL58s3Ku9GrximPozre2oeB0mL4IzbIwqd9VmQeT1czyanVxuFqUh967q+5ehcaaaKny8Tv/boaff0PcnTusnecwaMdT0iSE8ZHFsH+57/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by IA3PR11MB455208.namprd11.prod.outlook.com
 (2603:10b6:208:54b::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:15:54 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d%8]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 06:15:08 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Laguna, Lukasz" <lukasz.laguna@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Piorkowski, Piotr" <piotr.piorkowski@intel.com>
Subject: RE: [PATCH v4 10/13] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
Thread-Topic: [PATCH v4 10/13] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
Thread-Index: AQHdkYhXaX7m0u1isEK4KXmI5tnKurdok89g
Date: Tue, 22 Dec 2026 06:15:08 +0000
Message-ID: <DM3PPF4C596432847EFA253880DF7C855B08158A@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-11-lukasz.laguna@intel.com>
In-Reply-To: <20261221201453.691515-11-lukasz.laguna@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|IA3PR11MB455208:EE_
x-ms-office365-filtering-correlation-id: 2f80f818-3384-47fa-4b5f-08df5ff2edb0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261102123227099003|261009223027099003|261009221227099003|10067099003|3023799007|4143699003|11063799006|56012099006|261021121427099003|261021123027099003|261022105027099003|261022113327099003|261026121527099003|261026140227099003|261028144727099003|6133799003|38070700021|18002099003|22082099003;
x-microsoft-antispam-message-info: P6jiQxFE3mWWHtVNWLOxlZe1bXGIHXgtxsw1UlfI/gmLGIXbEuhvXfb8U+ob7Scx9t1bkcvuVJQs5zvYc2p3bA6BahiGgc/hhYKVOfdHUmqySRT8vVe/m4FHQ1FxE9caPuk4XmUkP7Eks479HfdyigLikkzn4HW+xkPoCYuVBXap3ayAK+4LZQfKjVUJpeCSLkBtncPlZBa34mMEW2gJJfulob1cr/IzlHlVFLgdPgWgVSVqrXBg8AQJk6NYjCd0OJqtB89y/cGC+SWgpuOVR79aTanI/+Infzm+Xeqw50wcfDEqqu/avyOUpisa6HlU6S45771CuY7P1hr1g7Ee2JEvEp4H65h0P1FfXzWuCcAUwT71gUd/m1JvSXEY18pyJrREeP+mcTGS6QoecLCTSzNw6ylEjXml657cbcRZdRsPHZF3oF0HEJGldc2Xo9ukJMUuE+ZUb9zEYZ37J0yIBihkeSEDBjoog3MGh037erZymtWJcawJU5sexH24TkupjDaibrVNpZAEx/QitT3q1AVqjYIpvEOtOhddsXtBtFR+GYMreLkcYSjTGi/NBgPfPRSKSTLZ1bAA8exVPEoXx7oQs2QdhIZT0cnQAfWV3fA4vJSh6FLm3Y4DZ4u0gJYyn9L6oYdqVoLtD1MqIBgzja2EEc+hshe5+Pwa8+inw95ntGODTN2lxN6L2/rJsuPYOuEYYJ+ZEsus8AQxhEinjpMKn7ZjE00CidnVfDi0gac=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261102123227099003)(261009223027099003)(261009221227099003)(10067099003)(3023799007)(4143699003)(11063799006)(56012099006)(261021121427099003)(261021123027099003)(261022105027099003)(261022113327099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(38070700021)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?rrzNUpTsbvZb6CmkXVk2oRK/o9Oe1w+EndyoxsvbEMmer1Q4eFLwRvSmqu?=
 =?iso-8859-1?Q?Eqj7bO+yVl6QitBZiHECZ9ik//Vhend1Se5UDlbmaUIA2VlrxfLnqQczBz?=
 =?iso-8859-1?Q?6l8Z6b9UHvXFBqFc5FTTu+ZLbsFCTnFzd6ExY8b/nvk1oV2GP7FZloAtwg?=
 =?iso-8859-1?Q?upGr5nGV+E34sRuLv+sNDmW4umOOd4Gqc3TBxchNtzj8dHAVtD+Lz76d18?=
 =?iso-8859-1?Q?6ylACbsZqSjAUTUJgW+5H2Wl+px8bRwmE4JIOMXQ2jVzXmreLZS9qPjF52?=
 =?iso-8859-1?Q?1gzhgyzcrwX4/orxCAKb8dT+I2YW5VeJqu126i6lYn0Ul+ukyVOOgj79J9?=
 =?iso-8859-1?Q?hq4dlkKC48haysV+mVscu75iPzEJ38/jxOrzST2o3PubfU9s66r4IrPaHM?=
 =?iso-8859-1?Q?bM9zzKbq3w8Mn7hPGxSHzZDJq7fgESOR+qgSoPRnRZ6C+2eGMeIS7SBuuN?=
 =?iso-8859-1?Q?SC1jDQJxy2SWw4GkBZOo6TiT5WZ7Mayn8AMzPsg0OmM/Vt9v7ZrBgDs/74?=
 =?iso-8859-1?Q?YVHr0Pm5V4DJY46nFB2fVzAmoM4K/F1gbqvNmc9tCuh/Q7lCISKqOyCcET?=
 =?iso-8859-1?Q?zqcgWaJFBK1oV1yBjXWRuRu7g18FCK6PSJZcAlDcwDxLOM5RwohFp6Zs8O?=
 =?iso-8859-1?Q?BVmwqG9epdMbS+nEBe8m5cnBpm0OSVRtc97f0hMaxPTMIX5RB6oE/lxVvi?=
 =?iso-8859-1?Q?cXaOoICWn/d4ey6SuoTnesjJAlSjO665oPxgpLHDYjx/F+0qHMMdqmkxV6?=
 =?iso-8859-1?Q?y8BwpGwJU//dTzdpHBvjw8fsCDv1cTE/E4gbaHggGTviw+Md8aod8CJkEy?=
 =?iso-8859-1?Q?v9jg/sJFBQI4tBJsZtyUQEknps/kwkllqFUAC+t4uOzOGNP9FS3e0qtZC9?=
 =?iso-8859-1?Q?ZjdJW2MfB813SIT/STGBmiJHLwHnPBdioPXAhzYB+WjrXdCsU757/Mo2Lj?=
 =?iso-8859-1?Q?9SsnMreQnpHwalKKzhUAocvguPZRPYL6OchmHDp5Rw1bMSVA1N5hV311CX?=
 =?iso-8859-1?Q?Hf+pPsXEHhe/6qBPp1vS53lL8yrO6POBMeHLfM1nReYLkbCiEp2maKareR?=
 =?iso-8859-1?Q?2XcuTPiIO4+ncTCqL/BcBCW4AM9UUVz1RtgPDmwKwDnMwklOHUn0Xgtcfj?=
 =?iso-8859-1?Q?KgJcwJ+ez4Q6NnJxXva8x4tPcDpHhbwpLQcJA9teMqrpEtv39Pg3fSkbn4?=
 =?iso-8859-1?Q?8g8UHk0dC/Z7xN0F1roDqfqcAobGJU1fSSjn0iLZTdkeGbSC2awpQVtG5q?=
 =?iso-8859-1?Q?OX0qAunAVsTOmh9/whGr5T9qPOQc62EGczKq8i8bqKbmvqGuzcotyeLvhk?=
 =?iso-8859-1?Q?3d7AXyVmcp2t9l8fM3DnPcZoXoylOVbnURGRe//TJEh8zoK+xEbDNXu02h?=
 =?iso-8859-1?Q?M4fajhVKMW8/y+1wlxYegiRLrbc0Gi463re8Dw543OHMkRaz9BRI6L1A1a?=
 =?iso-8859-1?Q?kkXwn4mf0O0Dw5Vc48q5zh1foeI0nGUdUJ1lrqCEFe3U+4B/Tzd0TWDPQz?=
 =?iso-8859-1?Q?zxKzPUArOZ7r8nRx48+fV6/UHR2wspd4dbhClI+CFGan4dd8r3iKSzXDYz?=
 =?iso-8859-1?Q?KONphjC2V8J1wumn0KQeAizZlr+oFpKXvCAFfIjd+qHNfhguKEV/ZfJ9ut?=
 =?iso-8859-1?Q?Og3LORsipXm1zyosiH72esvvKGvoaetAylIlsBIGvJYBAlO59jm/Qo6wpt?=
 =?iso-8859-1?Q?yJc2urAPrDDYMV5DsFn9rb0cWdspWLhc/U34wSJMIWYFp8ZSTw8GV0kJmL?=
 =?iso-8859-1?Q?XB57HuUl/7r9m31SJ/tSjSE3Sgxp2LN04RzjXsuiZAU0CJY+8PVSANoqnk?=
 =?iso-8859-1?Q?3IKqsPy8hg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Ji8uyiAoSkIXzhL7XY3Hbf1PDqsgLUf0SSlvT6ESr3z9kyyqhzEF2aahFGP3wJdG/dmhK4qzPWDCg5fGLoxBh0inSwRhHJQGAsNMFI0nSrr28qG4GGk3UrCmqqKFlREhfectgBn7Kkuxo11bzE95EB0SZFpklCzV+T3sa4pF9h02fFX/+mGRgc5OcGw8lFd3Zk4DD/uWK89++HcyD5IFGvksxBX4tSg+ZdRS0LZnFjz6R/AghhY8AVvpg3yrcL3V2xh66TU1GPOLF3o09EZkHhEgz6qLTgyyhyL3ZmL5cJ5GTCJnu7q0TFaojB49PVuxXiL9nPhLIUw8gUNL5D6kpQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f80f818-3384-47fa-4b5f-08df5ff2edb0
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:15:08.4353 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BUtuxAEh+YEUFnmI2NRXXC0kNB1+ZQ4uWN3sUQG0euDTzJSyAF9IUxQLfdjwLtTkndGgX3Wx3d4ZHOChcmLVk2BiFtKY5IqFYo3+1xcHy6k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB455208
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



> -----Original Message-----
> From: Laguna, Lukasz <lukasz.laguna@intel.com>
> Sent: 22 December 2026 01:45
> To: intel-xe@lists.freedesktop.org
> Cc: Piorkowski, Piotr <piotr.piorkowski@intel.com>; Upadhyay, Tejas
> <tejas.upadhyay@intel.com>; Laguna, Lukasz <lukasz.laguna@intel.com>
> Subject: [PATCH v4 10/13] drm/xe/vf: Add relay service and handle
> PF2VF_OFFLINE_PAGE
>=20
> So far the VF rejected all relay requests sent by the PF. Add a VF servic=
e that
> processes them, and use it to handle PF2VF_OFFLINE_PAGE.
>=20
> On PF2VF_OFFLINE_PAGE with the RESERVE flag, reserve the reported page
> and reply with the retirement status: RETIRED if the page was reserved, F=
AILED
> otherwise.
>=20
> Reporting PENDING is not supported. The page reservation helper returns
> success both when the page is reserved immediately and when its reservati=
on
> is deferred, so the caller has no way to identify the deferred case and t=
he
> existing flow treats both as retired. Follow the same approach on the VF.
>=20
> On PF2VF_OFFLINE_PAGE with the RESTORE flag, release the page reserved in
> the VRAM manager, or cancel its reservation if it's still pending.
> Reply with RESTORED, also if the page was not reserved, FAILED otherwise.
>=20
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>

The protocol handling and validation in `xe_gt_sriov_vf_bad_pages_process_r=
equest()` and `xe_gt_sriov_vf_service.c` look clean and well-structured.

Below Sashiko comments worth to check :
. [Medium] drm/xe/vf: relay worker not quiesced on suspend, FLR, shutdown, =
remove
. [Medium] drm/xe/vf: relay worker races with device remove, suspend, and s=
hutdown

Otherwise:
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>

Tejas

> ---
> v2: Clarify in the commit message why PENDING is not reported (Piotr)
>     Add explicit IS_SRIOV_VF() check in relay_action_handler (Piotr)
> v3: Handle restoring pages
>     Reject requests sent to the non-primary GT (Piotr)
>     Treat wrong PFN as a malformed requests (Piotr)
> v4: Check for DGFX the GT type earlier (Piotr)
> ---
>  drivers/gpu/drm/xe/Makefile                   |  1 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 89
> +++++++++++++++++++  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |
> 4 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   | 56 ++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   | 16 ++++
>  drivers/gpu/drm/xe/xe_guc_relay.c             |  7 +-
>  6 files changed, 171 insertions(+), 2 deletions(-)  create mode 100644
> drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
>=20
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile in=
dex
> 01dcdb087609..8bac6f2a14a3 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -176,6 +176,7 @@ xe-$(CONFIG_UEFI_CPER) +=3D xe_cper.o \  xe-y +=3D \
>  	xe_gt_sriov_vf.o \
>  	xe_gt_sriov_vf_bad_pages.o \
> +	xe_gt_sriov_vf_service.o \
>  	xe_guc_relay.o \
>  	xe_memirq.o \
>  	xe_sriov.o \
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> index fadde0fa1eca..87e41977580d 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -50,6 +50,24 @@ static int vf_reserve_bad_page(struct xe_tile *tile, u=
32
> pfn)
>  	return err;
>  }
>=20
> +/* Return: 0 on success, also if the page was not reserved, or a
> +negative error code. */ static int vf_restore_bad_page(struct xe_tile
> +*tile, u32 pfn) {
> +	struct xe_vram_region *vram =3D tile->mem.vram;
> +	u64 offset =3D (u64)pfn << XE_PTE_SHIFT;
> +	int err;
> +
> +	xe_tile_assert(tile, vf_is_valid_pfn(tile, pfn));
> +	xe_tile_sriov_dbg_verbose(tile, "Restoring bad page %#x\n", pfn);
> +
> +	err =3D xe_ttm_vram_restore_page(tile_to_xe(tile),
> +				       vram->dpa_base + ALIGN_DOWN(offset,
> PAGE_SIZE));
> +	if (unlikely(err))
> +		xe_tile_sriov_notice(tile, "Failed to restore bad page %#x
> (%pe)\n",
> +				     pfn, ERR_PTR(err));
> +	return err;
> +}
> +
>  /* Return: 0 on success or a negative error code on failure. */  static =
int
> vf_query_and_reserve_bad_pages(struct xe_gt *gt)  { @@ -143,3 +161,74
> @@ void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
>  		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe),
> continuing without it\n",
>  				ERR_PTR(err));
>  }
> +
> +/**
> + * xe_gt_sriov_vf_bad_pages_process_request() - Handle
> PF2VF_OFFLINE_PAGE.
> + * @gt: the &xe_gt that received the request
> + * @msg: the PF2VF_OFFLINE_PAGE request message
> + * @msg_len: length of the request message (in dwords)
> + * @response: placeholder for the response message
> + * @resp_size: length of the response message buffer (in dwords)
> + *
> + * Depending on the request flags, either reserve the bad page reported
> +by the
> + * PF and reply with the page retirement status, or release the page
> +and reply
> + * with the page restore status.
> + *
> + * This function is for VF use only.
> + *
> + * Return: length of the response message or a negative error code on fa=
ilure.
> + */
> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32
> *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size) {
> +	struct xe_device *xe =3D gt_to_xe(gt);
> +	u32 status;
> +	u32 flags;
> +	u32 pfn;
> +	int err;
> +
> +	/* this action is available from ABI 1.1 */
> +	if (!xe_sriov_vf_is_negotiated(xe, 1, 1))
> +		return -EACCES;
> +
> +	if (unlikely(!IS_DGFX(xe)))
> +		return -EOPNOTSUPP;
> +
> +	if (unlikely(!xe_gt_is_main_type(gt)))
> +		return -EPROTO;
> +
> +	if (unlikely(msg_len > PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
> +		return -EMSGSIZE;
> +	if (unlikely(msg_len < PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
> +		return -EPROTO;
> +	if (unlikely(resp_size < PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN))
> +		return -EINVAL;
> +
> +	flags =3D FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS,
> msg[0]);
> +	if (unlikely(flags & ~(PF2VF_OFFLINE_PAGE_FLAG_RESERVE |
> +			       PF2VF_OFFLINE_PAGE_FLAG_RESTORE)))
> +		return -EPFNOSUPPORT;
> +	if (unlikely(flags !=3D PF2VF_OFFLINE_PAGE_FLAG_RESERVE &&
> +		     flags !=3D PF2VF_OFFLINE_PAGE_FLAG_RESTORE))
> +		return -EPROTO;
> +
> +	pfn =3D FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN,
> msg[1]);
> +	if (unlikely(!vf_is_valid_pfn(gt_to_tile(gt), pfn)))
> +		return -ERANGE;
> +
> +	if (flags =3D=3D PF2VF_OFFLINE_PAGE_FLAG_RESERVE) {
> +		err =3D vf_reserve_bad_page(gt_to_tile(gt), pfn);
> +		status =3D err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
> +	} else {
> +		err =3D vf_restore_bad_page(gt_to_tile(gt), pfn);
> +		status =3D err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED;
> +	}
> +
> +	response[0] =3D FIELD_PREP(GUC_HXG_MSG_0_ORIGIN,
> GUC_HXG_ORIGIN_HOST) |
> +		      FIELD_PREP(GUC_HXG_MSG_0_TYPE,
> GUC_HXG_TYPE_RESPONSE_SUCCESS) |
> +
> FIELD_PREP(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, status);
> +
> +	return PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> index c62ab3e880ad..b854970a1e54 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> @@ -6,8 +6,12 @@
>  #ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
>  #define _XE_GT_SRIOV_VF_BAD_PAGES_H_
>=20
> +#include <linux/types.h>
> +
>  struct xe_gt;
>=20
>  void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32
> *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size);
>=20
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> new file mode 100644
> index 000000000000..3a10bf4e061f
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright =C2=A9 2026 Intel Corporation
> + */
> +
> +#include <linux/bitfield.h>
> +
> +#include "abi/guc_relay_actions_abi.h"
> +
> +#include "xe_assert.h"
> +#include "xe_device.h"
> +#include "xe_gt_sriov_printk.h"
> +#include "xe_gt_sriov_vf_bad_pages.h"
> +#include "xe_gt_sriov_vf_service.h"
> +#include "xe_sriov.h"
> +
> +/**
> + * xe_gt_sriov_vf_service_process_request() - Process GT level SR-IOV
> request message from the PF.
> + * @gt: the &xe_gt that received the request
> + * @msg: request message
> + * @msg_len: length of the request message (in dwords)
> + * @response: placeholder for the response message
> + * @resp_size: length of the response message buffer (in dwords)
> + *
> + * This function processes `Relay Message`_ request from the PF.
> + *
> + * This function is for VF use only.
> + *
> + * Return: length of the response message or a negative error code on fa=
ilure.
> + */
> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *=
msg,
> u32 msg_len,
> +					   u32 *response, u32 resp_size)
> +{
> +	u32 action, data __maybe_unused;
> +	int ret;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_assert(gt, msg_len >=3D GUC_HXG_MSG_MIN_LEN);
> +	xe_gt_assert(gt, FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]) =3D=3D
> +GUC_HXG_TYPE_REQUEST);
> +
> +	action =3D FIELD_GET(GUC_HXG_REQUEST_MSG_0_ACTION, msg[0]);
> +	data =3D FIELD_GET(GUC_HXG_REQUEST_MSG_0_DATA0, msg[0]);
> +	xe_gt_sriov_dbg_verbose(gt, "service action %#x:%u from PF\n",
> action,
> +data);
> +
> +	switch (action) {
> +	case GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE:
> +		ret =3D xe_gt_sriov_vf_bad_pages_process_request(gt, msg,
> msg_len,
> +							       response,
> resp_size);
> +		break;
> +	default:
> +		ret =3D -EOPNOTSUPP;
> +		break;
> +	}
> +
> +	return ret;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> new file mode 100644
> index 000000000000..d2a0864c234e
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> @@ -0,0 +1,16 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright =C2=A9 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_VF_SERVICE_H_
> +#define _XE_GT_SRIOV_VF_SERVICE_H_
> +
> +#include <linux/types.h>
> +
> +struct xe_gt;
> +
> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *=
msg,
> u32 msg_len,
> +					   u32 *response, u32 resp_size);
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c
> b/drivers/gpu/drm/xe/xe_guc_relay.c
> index 742db99c7dc5..145bbb30b41b 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -20,6 +20,7 @@
>  #include "xe_device_types.h"
>  #include "xe_gt_sriov_printk.h"
>  #include "xe_gt_sriov_pf_service.h"
> +#include "xe_gt_sriov_vf_service.h"
>  #include "xe_guc.h"
>  #include "xe_guc_ct.h"
>  #include "xe_guc_hxg_helpers.h"
> @@ -691,10 +692,12 @@ static int relay_action_handler(struct xe_guc_relay
> *relay, u32 origin,
>  	type =3D FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]);
>  	relay_assert(relay, guc_hxg_type_is_action(type));
>=20
> -	if (IS_SRIOV_PF(relay_to_xe(relay))) {
> -		if (type =3D=3D GUC_HXG_TYPE_REQUEST)
> +	if (type =3D=3D GUC_HXG_TYPE_REQUEST) {
> +		if (IS_SRIOV_PF(relay_to_xe(relay)))
>  			ret =3D xe_gt_sriov_pf_service_process_request(gt,
> origin, msg, len,
>  								     response,
> size);
> +		else if (IS_SRIOV_VF(relay_to_xe(relay)))
> +			ret =3D xe_gt_sriov_vf_service_process_request(gt, msg,
> len, response,
> +size);
>  		else
>  			ret =3D -EOPNOTSUPP;
>  	} else {
> --
> 2.43.0

