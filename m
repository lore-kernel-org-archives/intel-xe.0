Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FEA606A32F
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 21:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H5fXuRS2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4ED4110EB6D;
	Thu,  3 Dec 2026 21:59:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E76010E192
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 21:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796335136; x=1827871136;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=XzBs5+SkT0XHaZ2b/Wm5sz9QDosdb/PRVLSXHRRh+bw=;
 b=H5fXuRS2nvf6ti+LCy2zPt+FXJD8To9CekzHcKrpiFkwUupkxPxN1Eal
 14PDcU5V9u5PNSVlSvhA6G648HiAoS3lG/mU7bhUv+F4wn0mE4AyQmoty
 l/7J92fHu/bZutrZt0atPF2mNrbu9zphixGZYcg4ROsB9ULyd9UNLXEmM
 0fdareTq7s4TMmvzHw6ziGV8AasKH4QdokdMOeY+TQUIEDLW4+CNg2PPy
 ftpiDG72lKMeUHQt175pZDV2ZPk0r+XlNcmi2/11ZgT+clSvkAIxrYqB4
 WDd1k/fhpaX8TTO4yDMtju1b3RqHAazHU0WmniEs42DqibSjWifGC8IWS w==;
X-CSE-ConnectionGUID: bP51fP7dRemjNyRme0gK4Q==
X-CSE-MsgGUID: sDt75ZLdS6+t+oEdrrM+AQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5220005"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5220005"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:58:55 -0800
X-CSE-ConnectionGUID: Zocxy2XcSVCESSlDgJBxPA==
X-CSE-MsgGUID: U3z2tXboTsmO+QeYOCEXSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5408136"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:58:55 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:58:54 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 13:58:54 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.60) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:58:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TZ03Y7zQVef/s4DoAHtk/LBzreogmAJCEzEFBqDJF+Ch5kke5QtkqZtQNDzsDb9/ciJfuWkDy5zOuIdOpgVsKbmnffL//DsX4jYd4jt2BCijlTRu35/47+on/3XuHyH0vCwCnFL5Qs+pODVRPgk+D0DFO4mN8SHkFa2dyYKGPqoBraWMRzrJBdg4fuppdvyaCyWexfqfAmml1+FOmhHcDHOxBvCeDnRWWHsn+78OwjcB6URcQK23RT2ZIknJ+vLf/JHNFOwhfzCnUNtarlfKcLkZJNLVpLfxu/p64U5ErUNiaNpRuc6W1KuyNoTPrVv0PcOFyEW//3ePa/kBTF0IKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XzBs5+SkT0XHaZ2b/Wm5sz9QDosdb/PRVLSXHRRh+bw=;
 b=ZtAHO9huLEuTQ9EwDT3rauq1VAzWb36f2QY8yKfRXjkA74E3mrvcusRXv5i+nh43vC0o352xiydlWkTvQCxJGq9G2ZFVMNvpsYIdfwDXSF9nB+WHjbq0R8UNw64SEnRvchr52GZLbg6ypxgtw++JuNMixVpNgQOFQR7QXKL25DgSI/VT7LWakmrX6DnK6qQ6CH3FzprXqGkzokK1enpPriPq4eVr9T5HXO7d/l2Cg0N37PQtTXylKIDV6eqtml9rRRddGLvtpZo56RMfNh/Uuwd00dSsQHxu9bexN8YFw9Z8ZAyjJa2jDrbxrDgO6J6rj8oVDYFZ1SCxGxAuxTp6xQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by CH9PR11MB944095.namprd11.prod.outlook.com
 (2603:10b6:610:338::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 21:58:47 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:58:47 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Gupta, Anshuman" <anshuman.gupta@intel.com>, "Poosa, Karthik"
 <karthik.poosa@intel.com>
Subject: RE: [PATCH 05/15] drm/xe/debugfs: Use xe_pmt_read() for the
 residencies
Thread-Topic: [PATCH 05/15] drm/xe/debugfs: Use xe_pmt_read() for the
 residencies
Thread-Index: AQHdg2JXKV2tpygqXUSIHd3fT07burdL3CEA
Date: Thu, 3 Dec 2026 21:58:47 +0000
Message-ID: <CH3PR11MB04614910F4BC97F34B6D6E0D52C14B2@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-22-rodrigo.vivi@intel.com>
In-Reply-To: <20261203201003.2301159-22-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|CH9PR11MB944095:EE_
x-ms-office365-filtering-correlation-id: bed2f652-08be-4ca8-5d58-08df51889b91
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|38070700021|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|10067099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info: 3JHjknRvfFRSz4AxN1Wa0lVOd0ReBD/2M1oXuCsfwCLD/YCYhRR/48ysbuTGJk1ih+X+daJ+BjGTcwuQhZZd8+ZzDrMHXyq2XOI3efc70XNourdKJjv26/Bm9DP4QIH2aq0plduG8K8fcOPQvEXexrBB6jqJLZoP7vj+hm8ejcL95Y2uDitn9ZlbiKj/kFxcKQzN6zr/r24QW+tPXHhYodArDZV5F07CaY7kcM9OSla66ChDrg/S3E5yledkaQwTUFa0JHsbb00CJDYE/kHK83KnNFVWrTiwC/E4rhFB9IDbOs2DFuMeKG+qgVuuq4lTr/Fm1n2bRgXp8XmSbduZwHkicslzbGLgED/F2imBf2sCR+53zsWrtCuP30xa4/v6RfkkA0hk1gByHqnsnJVa0/SGObX9SqOwdt2l1b9lZj6wFU8lkxm10GsUpQwG2ozkULZeprS5ktVzOV8InKexEYbjXMeFhZyArd3ssAQ4ZX/eS5uMivqEw7fjkVHxwAKcQj0AAyJEvNCBsHg3kiWLaXSjyJYNF2TVpZWVIWYnsl+qcfEUGHm1WY2nALE1HLtI4qXjrPGZc2PV23cLh6YmOQxrbyDeyJGOwJ1+ub66PkRI4OZz+Ue95No6tFIyGQx6WRkfAtNuIelX2AonKGDbamgob08fj5bdaxykrYYyYVQ0lyodfeWk4SWwpwquhQSF6sIBLUXtZm7p3y/L1cSwokYjSfneewqMWsU+bg9MMwE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(38070700021)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(10067099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?rD9dOq3fQ/q/fqpKkBce+vAz82KhecQ0fZxc1y18bRjU6Iy8thVQFBDg+maW?=
 =?us-ascii?Q?22iQ8v+Ap9hsC/mGsE9839qEesXJN5Pttki2fwm4/oejBUPGTF4+Vvyh0IeU?=
 =?us-ascii?Q?tW1Toa8Jb7NjlEmQI+ytsSl2l4Il0uTdYhnErN8WYAYN9W0M/BZFHSBDy+yG?=
 =?us-ascii?Q?4nRiQVm6ARFP5J3swaLgagDAtnfUChnxCPzvj5i1CSirP0SVE6cra+TnzZL0?=
 =?us-ascii?Q?PEyzkoSb+aPNtupOBREQ3pkF5XJYUiLALwUI3EprPfZ33TCh/xc/Isq2gofl?=
 =?us-ascii?Q?WH/+bCQk+CLmpct6sfLES/XAIp3ilOJ11TUnsbOXfnlWYuqZ3x7XM8e9eat9?=
 =?us-ascii?Q?tj20I7UfaG0edqD4iuABD0bxRyi9uUTC/s/2TR72F1u9FCVMKTKqLI1DM1A5?=
 =?us-ascii?Q?z0OcyGoDdnhAYILMO4klhXmYFuX2fbc2ofgHtsmAq/p8RFZJxV1XbAmXo7Sw?=
 =?us-ascii?Q?b3KUDy/eXdR2nD6siL9GNH6XAflmERhcNRW5kM8XfvrdZ4p7jz5KUL5UcO6L?=
 =?us-ascii?Q?bmmsIfGPx86ISJW0FL7mmGg1R8y9fNzqJRX/wDaMopWpQg4eX6oAWo/68KE+?=
 =?us-ascii?Q?V2NDSilzRPdj3NN90kP+0hVmRxkb1EyICfUr8bOljM48xqYjD3T2WNGhJAhx?=
 =?us-ascii?Q?lr7Qz0eaKQq1Jr6b1qWOWy5ts/uBpvVvViRYUNcPLtQynWKK9qfBPLzWCvaX?=
 =?us-ascii?Q?NGZTHXt3YO5sCEd6xUOr2HWJxLPbPd16A08kZyYGtEXlDRrlucYnaTLHvWUX?=
 =?us-ascii?Q?SHLkoJWTGEpSYk3a2kYx+wQlzGgRLpDyYGn34BsmK1ZjdJ3BlTxfJmWN8rVj?=
 =?us-ascii?Q?Mcyhajmu52srM86ASe7yUZ84Y5V3RS+WbJpPShxCzAR2MoJWJhXc5rUys0fU?=
 =?us-ascii?Q?8fGpDWLzc5BF6pJeaUIHEOSc8ayeqFhWUe5ZQEzghKwpBUXrbk64plBpKu5+?=
 =?us-ascii?Q?cLyJuZfQgmkrmiOxAQzDNyI7kb+205awbSq2iJdeEpVdk0bmDSgiXJ2AoblY?=
 =?us-ascii?Q?mBl9b4Oy6+igfLUFhDV1xnU41VQyRZN9S9f9LlTwD6tmKlvyCCHzb8wJXQdy?=
 =?us-ascii?Q?T6G00+zZUac5kdDeA4V3cPsVTTtKUYojQ9YG1VwsswnFRBt3MDeAuZp4GSVc?=
 =?us-ascii?Q?b2yA1X66xCPm56rDCRpX5n5Yanoelzf1cihNHtP16TFWdv8W98Y2p00i82Ly?=
 =?us-ascii?Q?9Eto9LbwPmu3VkoyWCOrjYE7mFqKmEuoWXL3/gq0FOm3ozgyfKW5kzdMhLvD?=
 =?us-ascii?Q?g+bOIvO425sW983IEkB2VGV2HsPXjls/sjQZagn/dPrPiPRbTuA3NqqJaMix?=
 =?us-ascii?Q?NU8O2Z1S7iR+7ReC4wbYz3ezOLvyWX8ZAriObrIhPcJ1Gi1uQ7vib7TTDCrO?=
 =?us-ascii?Q?wvW4VjzFFhIqAfLy6A3qDY78RO2Bea9LKH9AQuFpBH7n7lq0nDEu8nIv0UDe?=
 =?us-ascii?Q?XIbT59t+po8f2deZTYyc9uT8mAcf0MEmXJILW7HjR3v9SpyCHo44zNcQGuT7?=
 =?us-ascii?Q?s9178WtjKwvM5GEnStsawltvh9Q51E6e+Wp6pqWe9k7oIQFUH5eZU59qXhIq?=
 =?us-ascii?Q?rc41/1rFqv7ha0VJwz//aNX24wx5/37qMT0ircLuR1lTJKbgM+FR0pq21f06?=
 =?us-ascii?Q?NKirmXiqhGv76Q3mLuaubptQew/8gcCacj5lWyQN7ZChz72fRJKM/eNXzqxV?=
 =?us-ascii?Q?auRyct/bWRxZAn7milVbHtRQbwshGByRHug/aroIygOGSiXtErmUhaZy1ZAQ?=
 =?us-ascii?Q?xv96i6yzSA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Dd++tJ69UJf1j9WuEchHjW2krOtVJrrOH+QDM9NJJf/Y1OHyku7Z+fWgcGF0eYVf4wa8uGyW0OB05Am0JgoMeL0ykGzF3eXuvoGiiNd2vpdKuIaaN5gy3aeOBu98qF7GCywQ9PYk7e5fCTq8hw6hVrawkC9IfPnGkIQipF7h7F82T5ww57f5Btln3CIst/YO4s+eYP90sbzH6y+P5UlgTeXStZeakfbngBY2kInw7pP7BnsTr1qcocyaH2mbhc67nWXzf0VqDZyYpmZmuPyAyK2Q1wlLXc8/CaEejILe2dvKl+bMKB6ZGqJEUbN2Gwq4FgqETyJaG1iQBdYjWiTFCA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bed2f652-08be-4ca8-5d58-08df51889b91
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 21:58:47.6712 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nX3FrQV0wwmnrssaEAzbFyAmo/B2HuoGu5AItYIgxDNrQJKUx+2MNHzy1S0ElFcuHOYBbD+ECQoz7CUxdUuNZpp4fVQSvLrQjURpYGvVfvE=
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
>Subject: [PATCH 05/15] drm/xe/debugfs: Use xe_pmt_read() for the
>residencies
>
>Read the package and PCIe link residencies from the PUNIT telemetry with
>xe_pmt_read(), instead of getting the GUID first with xe_vsec_get_guid()
>and then calling xe_pmt_telem_read().
>
>No functional change.

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>

>Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/xe_debugfs.c | 9 +--------
> 1 file changed, 1 insertion(+), 8 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_debugfs.c
>b/drivers/gpu/drm/xe/xe_debugfs.c
>index 52c50496fa35..8b7f6d3d7cd0 100644
>--- a/drivers/gpu/drm/xe/xe_debugfs.c
>+++ b/drivers/gpu/drm/xe/xe_debugfs.c
>@@ -153,16 +153,9 @@ static void read_residency_counter(struct xe_device
>*xe, u32 offset, const char
> 				   struct drm_printer *p)
> {
> 	u64 residency =3D 0;
>-	u32 guid;
> 	int ret;
>
>-	ret =3D xe_vsec_get_guid(xe, &guid);
>-	if (ret) {
>-		drm_warn(&xe->drm, "PMT device is not available: %d\n", ret);
>-		return;
>-	}
>-
>-	ret =3D xe_pmt_telem_read(xe->drm.dev, guid, &residency, offset,
>sizeof(residency));
>+	ret =3D xe_pmt_read(xe, XE_PMT_PUNIT, 0, offset, &residency,
>sizeof(residency));
> 	if (ret !=3D sizeof(residency)) {
> 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n",
>name, ret);
> 		return;
>--
>2.56.0

