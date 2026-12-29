Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474E9606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 06:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FK7oeVrH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C4BE10E802;
	Tue, 29 Dec 2026 06:23:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 598FE10E574;
 Tue, 29 Dec 2026 06:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798525410; x=1830061410;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=FLGOQ3QsKp3KEOXsgdc1B7rOKFjORLnPC5hnqluQPIs=;
 b=FK7oeVrHDsoPRdXBZvjg/yQbotDaHnysojZ/co/FrIBnurV0eEamtI4K
 TIpGhZnrTgCQHVPTM6lxa8JbJDVCfoOGw3ZdU9jrIKQ1xVIvkUvDjp/hh
 RvlMS7gHASzfQZISmqbSRBlSbtePT2KwKmyAH0GQ/r0dsBHJf2rpCTOAo
 v+eGHVhFGJWKnlu0m98bIGb33Q+zntolrFoMUnPYpeewLpOhU6TlWHQnv
 Lo083ImukABqo5+EjF70+y5Pp5WF+73mZB6WTDScgU4YkZ7UNmo1OpYjD
 +Wiw435uo5q6vwU552q0V6iWICESIvWs9pQ+Lj7JWuznZDJbGijJi1fp9 w==;
X-CSE-ConnectionGUID: qf8AuzfYT+ywOo8T/gFUow==
X-CSE-MsgGUID: Tcs4up1XTPaN4RBpH/323w==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7352480"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7352480"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:23:22 -0800
X-CSE-ConnectionGUID: 0oau7DP/TBuT8rei+ZsZBg==
X-CSE-MsgGUID: 2MfucwkAR2u59npBmDbTSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20478979"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:23:22 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:23:21 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:23:21 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.27) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:23:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PrFTrJtmYCzSWNQ3DwlBxVMBicZO16/agfJq590cWPsIVKJAqamrX0jUdZ9EIoh/btlcvhQ8XH0ndSOPb5GCr3JVeqwBTpKb+wfQhZu6CuoPnD2YYcNG/L8sU74C7PPUpuFk6b1NDm3xoLBXmqytBnWBHhsLJ1XyPBabxyXULp9ZaaObJrBKrGgnvPS+wI2E0z9SzDwL50ghaSLvGBgyw5rSzlbKwetVbRVJHHnQTAXAs+vsvHtHbNzXJxmJOj+1+L6iu7x4uSXzxG17mpxgrumMwzTj0UHTMNpcvgbUVuhPglPdtnK5TpweoEoOwCrPOPBRcSWPpsEzRZrvgXMBfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FLGOQ3QsKp3KEOXsgdc1B7rOKFjORLnPC5hnqluQPIs=;
 b=Z9txqh08GopvPK4VCSYSOJ00z3E4xULVp8Oh5oL8pd7BOePM+v2+QV9SeF7sSKVcwUsEqOUAPH8F3fY0a40n1/1E8GofL+MnPdkwLlCas62Z/VyMBvQ3yDMIcOw8oCV2moRSn4CLXoQ+DFxEJmcDXNpy5kuwFRtAOl3plGn62YikrLJsMJJTVJu5T7pxOzo96qWrxA9j0hDWgM0xjUHvKrGDqOA/7CKj7OZIZgdkOaOzfCeCEDHfiXx/Vg0ES4ZAB+kFVnT7jo8xW2XmBIttXKWjg0okR5XDy3KoXQDJXKhwhw/E6Vd5fmHPVl4iZL+U3T7CYTZLNmKTbevKevI/Mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by SN7PR11MB8065.namprd11.prod.outlook.com
 (2603:10b6:806:2de::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 29 Dec
 2026 06:21:12 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:21:11 +0000
Message-ID: <0d7b47f8-b248-4f97-846d-1bdf17300a98@intel.com>
Date: Tue, 29 Dec 2026 11:51:03 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/16] drm/i915/dp: Move intel_dp_has_audio() and
 intel_dp_port_has_audio() up
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-9-chaitanya.kumar.borah@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214093829.2227331-9-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0226.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f3::12) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|SN7PR11MB8065:EE_
X-MS-Office365-Filtering-Correlation-Id: e160127c-b702-4698-1197-08df6573eece
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|261223233116899003|376014|1800799024|23010399003|18002099003|22082099003|261021121427099003|260925021911599003|260925021311599003|260925022911599003|261022105027099003|261022075727099003|261022113327099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261009223027099003|6133799003|11063799006|4143699003|10067099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: JLezNKFF48cdF8M8Qgb4MD+e6Xp6/lyesymcDs1Ok9/wxAYi0pYTiQqNkjk5v1adbNfvqeEnBx5x3WNHXJQyESWFA0LSEmWesvk2Mv9qj9Zxhv6nj8nAEFjAIB/LO7aQ9Cdy0f1bE0vx+zL8e8MccJK5CxRDX7oJ30FfGvkbcIpY1jdFSO29WVkBzFgSPKgVelQd/n5/yDAF/Es/Qgdv9kikehHkPUiwow2kc2eF+1GbNlSa3ZrltQRl6WRVKfzBiWFC87bjYgl9htYP+YvTWIHtPd9MX3Zop+8kNLluI4LcoCwdITA7hnGpc0Qc61v37eVpLoyKZE6uLJdP/eks3BooZBw7f/hku6P04ADLWhLDQiQ79XcfopVYJtfoDop/wznGfK1xH7rmYbQ9l+z5U2/sxBaKzJ+cOJ5c2Tu7wQXSiTpFGDnvu7hfNls9XjgYbcV4L7rAagc+o52VoXq6SAeuE51nQ0PmBRCVBcxowdZsPc2YYq63V+Q03gAqAkm+J8KfSiKqQ+lFw++RBPZZED9atfFom9mRFXbBAQI+EBy9/zXDt+G0cG1lmymedkrVulruPDm2uzEjVRgqeC4zdaTPA2s/Xlu6yZTNjrpkEAXUTcu6rxJ1KLPyuQm8jpzXkOttVkGbLUF/4PNfQcZfS+PGcRXleXUymNaqgXdln+g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(261223233116899003)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(261021121427099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022105027099003)(261022075727099003)(261022113327099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(10067099003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QjhWWWV6SXR3eDJjWnE1aCtlK1JuTjhoTHNKWktxU2ZUY21EZktqUzFyQlpk?=
 =?utf-8?B?RWU4Tlg1NVhDREQ0S0pld01WbFVzUVZpRUU1cHQzTDBwcTdrdlBhV21KUmM5?=
 =?utf-8?B?MXBVQ3AvVGQ5QithdEJ2SHdMQ0pvNGpWRnpQdTVISkJIYkJBdkNaMUU3NmFt?=
 =?utf-8?B?cFBjdVU3UW9aSERzSTdDc0ZhaTdaZ29tM1EwcWs4azBlMWN4YmxFeHVFN1VU?=
 =?utf-8?B?dWFBU1dEUHZuUVlLS0hCZlBMZXNBS3BFTjJtM3FITVRaU2pRWnpNZGtVc3F1?=
 =?utf-8?B?eHc5NDFyQjZmbHgzRmJXNjdYSURDdkhIVEM2aEVWRlhOR0MzN01OODJVWThi?=
 =?utf-8?B?dDUzWkJvVDNyeDFqNFFnYzg1bGZROHFMZml1aE1EcXZhUEVqUWRQaGo5bUFn?=
 =?utf-8?B?bWowNW5pcS93eWJKdGFCajBlUk56bUNubERGZXNmcDFQTWIvaGpPY0JaUDFn?=
 =?utf-8?B?dE5pR0NhcHhoYjB6ZFhnQzFkL3QzUndCTG1EbkZTU3Q0N1o4UHI3WnRuMmZs?=
 =?utf-8?B?VTlXeW43N3gxNjhXVlVCdi9HTTIydXRGVEdSdUVEcFNEcEEyYjBUbUZka2xw?=
 =?utf-8?B?cmo0cUl2WUIvN3g0UzZWVUpnZzN0ZmR4Qndaa2p6VGZPZmt2bTVQQzRBOTBC?=
 =?utf-8?B?TnAyR0QxUlA0eklMUzkzVUlnbVRVMCt1cmQrTkZ5MW1XZXViS3crMFd2RXJP?=
 =?utf-8?B?b2dGVGJRdkkxeFIwVUhOQnU0UUxlTTFiUldCMUdlbEVjMFh0M3NyR2R0VXJC?=
 =?utf-8?B?RFBtbllhTGEvRVhkYU9ocERYMnpjTDdDZkZ4YWU2dWxHZTlrYUd3Yk5BczE4?=
 =?utf-8?B?N0hub0pjSVRXdWJjVUY2SGxKdEl3QW9BV1NyT1poMlVia280bHFOVUFXSUQ2?=
 =?utf-8?B?blc1akJ3SCs2S0RsWWZzS0ZLY2xwaGFhU3V2WjQ4ck5LYm45Ry8xT01kb3hr?=
 =?utf-8?B?c1ZJZDNVd0tEOW56elpMUUdOdE9JK1VVVW0zbVRZWitUK2lpMXNENEFYUjJZ?=
 =?utf-8?B?b3Z2dUw2MDB4VzVpZzY4aFVubXZXWm5VUTJBc1lVZjlKS2JQYXo5MkE0Y0Zj?=
 =?utf-8?B?VEExVUd4UU1HczFnSXk4OWh5Z3dTaTJ2MWs3Z2pVQ0tkTlZoWU05Q3BONFZ3?=
 =?utf-8?B?eWkzNG1RcWg3Y2txU0llaDNuWnVZazFiQUJTWVBYeDVSQTZQZ01XcnVBMllU?=
 =?utf-8?B?K0p6MFBQQmIydVVHd2dDU3M3Qjk1RDFlVCtMQ3BzRkFTc2JtYTRtMzQrT1lB?=
 =?utf-8?B?Y2dxUDEyVnBreTdQaXMvZEc5QngyLzZxbGFNYTI3UUpScE4xUnFnMXgzN3hI?=
 =?utf-8?B?ckhUM3B1Y254YmZDOU9WTnR1M3ZUZTZ2TytOaUpCTmIxNDZFMzB2TU9LNUgw?=
 =?utf-8?B?Tk1QQVFYeXRvWWtXdktHbDFaSi91T3ZMNFlKc2R2LzZrbjExY1ZMWks4UUFh?=
 =?utf-8?B?SFBvMmpZaFZjdGFWaW1MQzBWZWVWaTIyblBVWnVyTllaVWM5K045Rzk4WU5o?=
 =?utf-8?B?YkhWdTZoUG5iM01MbFFLazZJbXcyYW9FY2xwMUNSYnQyWEM0MlFVdTlWSG0v?=
 =?utf-8?B?S3VPR01YY2Z4RGFhWHhlUndaZkg4TkQxbmJieDdDVW9jUmpvYjhqZE1pb1pF?=
 =?utf-8?B?VklDbi9nNm1PUFNXZW10MlpyL08zUlQrbVh0VnFYbjh0blByQjJ1Yy91ajAv?=
 =?utf-8?B?dlVKaHM5N3U2akhObUEvMm5DdmJza3NQaC81aCtQRDRaQjE0TFlZWU1DU0Zy?=
 =?utf-8?B?aTYyS3gxR25SMzlrYTVDVDZncmdiVFZVYTJLeEhlTkVVc2hXaFNySDlWWWpG?=
 =?utf-8?B?S0RSVVhYa2NjMXNqK1hFaGc3S084RFBhaC8xc1FBREZzYjUwWlhyVkd6dEFS?=
 =?utf-8?B?di9IOHEydXNITE1FYlFmODM2a1daRFJpODdCaEp0alJ5MW83Q3Z2bm9DcTBi?=
 =?utf-8?B?VHNpVHBPaVNHdnZ6SUpRVEQ5K2kxdXFUWVBHdG9FK0dRRXNicGx6b3RQajh4?=
 =?utf-8?B?S1JSOEc3VXZkV3pIY0JaRU5LMXQ1Rm1EdFZUcGI5N3MrMTdpR0xuTThpK1pG?=
 =?utf-8?B?WG9QRVZac1ZwcER6V0lud2dSZ2QyU0g0NUxIZVhjcWdCVS9nSnhtNXY0VnhH?=
 =?utf-8?B?N3hDU09oS0taRG9JUDdiYU5tc2pYcDdVOGRmbUhpZTZ3TTBhdHUrYWU3YXlm?=
 =?utf-8?B?T2pBcDNNNWhqOEFzNlArQmRIdHlHczhsd2dCcWJLWEdNZUx0VURTcEtxSGpR?=
 =?utf-8?B?bkNrdUR6VDd2Qy83dUMrUHpadGN1NUl0elVhSEUzT3kvTHNoZXhiVjIvZDUr?=
 =?utf-8?B?RWMrSzl1c3M3NzkrRlJiWUJ4UTh3UEpONFJlVUIvZUJOMUM1Mm04Nmk5OEcy?=
 =?utf-8?Q?L7nu05QjbvYbJnhw=3D?=
X-Exchange-RoutingPolicyChecked: QupjaorYxhIyGlmcH56g0/0MrynsRaWd06xsNj2b4PHGG18oGyA8AZp7l1SGDJhfesADAYAQISReASQBUcYdHtGmIZNJo0qLvj5V/S7t57GIFCzeUR/wkvQc4Wd+J6hOY2R1u3zYNHO0TO9Hh0N4bop66zw3CX+ymlkfcZB9yrE8Gu6N3dyxIIHGdYYqB1ks9uQJwfHKzcJTRv9ou5BMIY+o1Tm3Fx/Xya3jLHwgCVTdsbv8GBN3CPDD4yJAODWp2wxaigfPz0rjtQeDAvnqLpyD9ILviRf8LxMehJc6MsBbotlbbhKREeGY+H464k88TUPUghM2/xirvhx9BBc1AQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: e160127c-b702-4698-1197-08df6573eece
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:21:11.4879 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R5tf6+G8dVDuGYJoLtCWLtKgGUKv93lCqqy78lH/+YbY6iOl3KvfNFEV+ngdhDCdsPirfGa9ny+h2ELB9FnAikDU3J3cEO+UgVymumRiaw8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8065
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 3:08 PM, Chaitanya Kumar Borah wrote:
> Move intel_dp_has_audio() and intel_dp_port_has_audio() before the MSA
> placement WA helpers, so that the follow-up changes can use them while
> selecting the link configuration and validating modes.
>
> No functional changes.
>
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_dp.c | 56 ++++++++++++-------------
>   1 file changed, 28 insertions(+), 28 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index 9fb284c7d5d4..9504cf1bca4e 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1388,6 +1388,34 @@ void intel_dp_check_m_n_ratio(const struct intel_crtc_state *crtc_state,
>   		    m_n_ratio, max_m_n_ratio);
>   }
>   
> +static bool intel_dp_port_has_audio(struct intel_display *display, enum port port)
> +{
> +	if (display->platform.g4x)
> +		return false;
> +	if (DISPLAY_VER(display) < 12 && port == PORT_A)
> +		return false;
> +
> +	return true;
> +}
> +
> +static bool intel_dp_has_audio(struct intel_encoder *encoder,
> +			       const struct drm_connector_state *conn_state)
> +{
> +	struct intel_display *display = to_intel_display(encoder);
> +	const struct intel_digital_connector_state *intel_conn_state =
> +		to_intel_digital_connector_state(conn_state);
> +	struct intel_connector *connector =
> +		to_intel_connector(conn_state->connector);
> +
> +	if (!intel_dp_port_has_audio(display, encoder->port))
> +		return false;
> +
> +	if (intel_conn_state->force_audio == HDMI_AUDIO_AUTO)
> +		return connector->base.display_info.has_audio;
> +	else
> +		return intel_conn_state->force_audio == HDMI_AUDIO_ON;
> +}
> +
>   /*
>    * Wa_14027342164: MSA placement Data M/N workaround
>    *
> @@ -3653,16 +3681,6 @@ bool intel_dp_limited_color_range(const struct intel_crtc_state *crtc_state,
>   	}
>   }
>   
> -static bool intel_dp_port_has_audio(struct intel_display *display, enum port port)
> -{
> -	if (display->platform.g4x)
> -		return false;
> -	if (DISPLAY_VER(display) < 12 && port == PORT_A)
> -		return false;
> -
> -	return true;
> -}
> -
>   static void intel_dp_compute_vsc_colorimetry(const struct intel_crtc_state *crtc_state,
>   					     const struct drm_connector_state *conn_state,
>   					     struct drm_dp_vsc_sdp *vsc)
> @@ -3990,24 +4008,6 @@ intel_dp_drrs_compute_config(struct intel_connector *connector,
>   		pipe_config->dp_m2_n2.data_m *= pipe_config->splitter.link_count;
>   }
>   
> -static bool intel_dp_has_audio(struct intel_encoder *encoder,
> -			       const struct drm_connector_state *conn_state)
> -{
> -	struct intel_display *display = to_intel_display(encoder);
> -	const struct intel_digital_connector_state *intel_conn_state =
> -		to_intel_digital_connector_state(conn_state);
> -	struct intel_connector *connector =
> -		to_intel_connector(conn_state->connector);
> -
> -	if (!intel_dp_port_has_audio(display, encoder->port))
> -		return false;
> -
> -	if (intel_conn_state->force_audio == HDMI_AUDIO_AUTO)
> -		return connector->base.display_info.has_audio;
> -	else
> -		return intel_conn_state->force_audio == HDMI_AUDIO_ON;
> -}
> -
>   static int
>   intel_dp_compute_output_format(struct intel_atomic_state *state,
>   			       struct intel_encoder *encoder,
