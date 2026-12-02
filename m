Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A969606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 16:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ScQH5MbL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48A221123A6;
	Wed,  2 Dec 2026 16:30:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC8ED1123A2
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 16:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796229043; x=1827765043;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=8Dg9vjlHv+RLBYh1BbygiqNtXtXlkkgrlQitBKadnyc=;
 b=ScQH5MbLmoizM4aKD1wiZWEu83UUFFOJ5KksTUYCbBNU+nDfNiTeYLXZ
 Z6jlYJOgppLmlPazituU4Xx9GLBWyrNUtI5JeOvtf0F+ZACayiJHKzFC6
 Gy2G/Idu/GLZFht1jULLotBMmvu85m4oKl2zoTZDrx+MfuXLAxQZrfmKo
 /YQUtqx5KLSniw8ymaEQ9Dqp+Qjn3KSaF7rppLhqHC+5eYcPJ5AKEZVQc
 vpsYIXu7pWc8gb3S2y98B5pBqAqyYnfd+o4zAb2IxpOE8zVpCsdibRC/t
 LNAGpWCKy+otmNCOJZ8rIDRSP/Q1NKtNkB6IwARVxXbfFs3R30krqhZu2 A==;
X-CSE-ConnectionGUID: FY8tmvtURfiwt1oSO0GLFQ==
X-CSE-MsgGUID: 33GbHEVNTWqRv4Rsoar3SQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5043273"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5043273"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 08:30:43 -0800
X-CSE-ConnectionGUID: A80kY0l3RDmirx79TPyf+Q==
X-CSE-MsgGUID: bdaasLzaQL+OE2UWGkhV1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13517872"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 08:30:42 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 08:30:41 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 08:30:41 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.10) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 08:30:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zi273JiGvHz6ne0Xg9IrxDeHlIPV7QqAUdz+otghakDgS8OupiQZtCsev6IQNObmxY8EcjWmCkAiC0ZHLCPXO80IKVezjexqLR9KDWttpOeSjiwd43sX9mCYRkD5CkMeIWkm2Tdkf0zO+VHweZpIkUkDmnvcpc13NdK0N5OOACBNzX10CISe4OiObpNIiKuoXSqYRxrb82j9qmzl79pZdBXrOdA5n1x8lB952NEoklIIIsqigxK5yED1D5t8K34L1ArSfBQPOk/wdbGR99j2ylmLiDTCTHuf3Dss1UGe29kSMgL5TDMa4aeSkxhogQNsh0X/k8zuPF9tZwt49Xg7Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8Dg9vjlHv+RLBYh1BbygiqNtXtXlkkgrlQitBKadnyc=;
 b=JK4lsHJQVgcBip4y0jt76Cg0Sa7MVexX9+goP6iwLy3F4yYdzpa2pg06VK4yWv8egJwx+msxvW+AuFqNjt3KK909fubQrojW5uJOR7N6ozLUBnfbYq6Q2YDZ5yWrOe+E9UIAlZakRaLCYvSeC228O+aNLJ6kLCB3lcPCxA/Bzcz+cKydkJCxNfu+YT7nkFBPKhI3pVkeTMEaIPZNhx0ptDqGVHlSKnm149ODnNkc+7Db46vVul58dk2HL3hqVAoKIDQ5ZZVKvwTXLFYQnZJalTuHKLhPAbIVxBrAYcUtM6FFqZnLDmb2zGle7doLZtqQ4HHe5UkCcIV1Q1xuO7/tLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by CH3PR11MB7391.namprd11.prod.outlook.com
 (2603:10b6:610:151::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 16:30:36 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%6]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 16:30:36 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Roper, 
 Matthew D" <matthew.d.roper@intel.com>
CC: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>
Subject: Re: [PATCH 0/2] Reduce duplicate code for simple configfs attributes
Thread-Topic: [PATCH 0/2] Reduce duplicate code for simple configfs attributes
Thread-Index: AQHdgfOAfguckzl7G0yqh7Xm0OTHZbdJ8QEA
Date: Wed, 2 Dec 2026 16:30:36 +0000
Message-ID: <3487a0434dd7bcf8797cc87fce19364323dfd10d.camel@intel.com>
References: <20261201-configfs_simplify-v1-0-c90660854833@intel.com>
In-Reply-To: <20261201-configfs_simplify-v1-0-c90660854833@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|CH3PR11MB7391:EE_
x-ms-office365-filtering-correlation-id: 4008d908-c3fd-47c3-53b6-08df50919840
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|38070700021|10067099003|56012099006|261026121527099003|261021123027099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
x-microsoft-antispam-message-info: lMYIALGEdIRdkM7YMVE2jUblQYSw9y5Yqe8oO/M6lVXrrk74alcOF1N+ua/WvTiN53UYeWgYQtDUKdv5iFX6rGOZNhbuPnA/73/TYgAD4NArZ9aYR/+CWVhZj/5csALVMmCRR4Wlv5G1DEmyfNWNKRN4+qFMvY3WVglfl0Lx0GL0U1cTFP+vkEWIURB3bizMnX2FTfj5nh3Sx/7KgERq7ZIOMpV9STjc8opf7cxWVLjgp/eCghXXHFxvq8nbhrzk7IwJtYG/bWpFClN/77Gi4iSUoW3bg9PDUmDvkl7vMcPH224qsseeqZJ5Q3D0nw22bo5xNQhfgiMmEr5zNam2ox7c/IUnEngGwbKlW16N3RgQNCNoGP4MtqyK/BfOY8Z4T8Mb4xoarUK9d6E2oUUHVQQvUkrslX4rgyeTsiPwbz2IRuwLEZXkNjF5hSuo2ZCinD3WDUCEr5TCy/FBdRC5bE+nO0FzaiwmqbvUrf5ouMzWdJi+3+noyBofqo7aCHGhFb9/byRvKkKsie38b9P72/Emldx8kxsswQY3++BpEJazxfa561Azm+cBClcLANtJq38H/ht6xVkOvl/V3P9TJ1mOJ4eF85zqCravr8g4iXbhiRNoW//rZb24HZEGswxgIGy/te0mR3YIAy7PXkszXvTw1hUXEzswSndme7wQ5Kw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OWpWZ3lmbVArYU9NNWg0dTlnTnJPQlFKM2JyM3orakNvOFVpYkFadm9wZlg0?=
 =?utf-8?B?QnFLZ0ZLd0dMMHVkRnRwSnJ0TTNpMG9KSVIxcy9pNno4Q1Rka1VYNmpGcFRV?=
 =?utf-8?B?QlpGR0ZUenZ6cVkzUXdTZXFKUnhaR2dsQVdaRTRoZGZ4Mytqd3UvUkxCRW9p?=
 =?utf-8?B?N005UG05RTVnZGxnejFrRDBrQ1hsVWw2a2VXRjgrWk43YUU3RnJaZUVmWkll?=
 =?utf-8?B?WWFoNldpTHpDWkFGWVhhM2p0V0J5SnA1T3BuWjZ4WDBXYy9taFppRWdXR0U0?=
 =?utf-8?B?L2F1dk1lWjNBam5nSWhTVXdkMVdmZzd1cTZtN1ozaUFUUXcvMGhaMHhyY2xU?=
 =?utf-8?B?YjhtNVFsZ3QyVm1PZ2NxV3FFaTNkS2N1U2UwOHQzcVFRWVQzNDFPRHYwbWNJ?=
 =?utf-8?B?OU5zMndpQk5INkw4b3ZHMWZuZ29UR25LQk8rZVNLY0Y0MWxyQnJqMGpFYzJn?=
 =?utf-8?B?Zi8xUjJWSTZ2VDNuaFplUkM5SVFSQm1UZ25oQUgvUU5EWVJlMi9tcmpsYXlN?=
 =?utf-8?B?dk1wRGt4UnNoNXZjQkJ0TlNqMTJ0TmRZU3FnMlhxWEdIL0E2enVrOHVNb0hh?=
 =?utf-8?B?N3RUbFQvMEI2dHNJSzdsZElBVlVnQ0pDaDdKcGhQczNhTmVWU0NyRDRpS1Ba?=
 =?utf-8?B?ckpycUdrQkw4UlYzQ2kzQnhJVWg4R1pxZFlBYUY4Q1p6WUxNeGxISXF6UWlK?=
 =?utf-8?B?LzU5djUvZHJ3Y2NTM0NHb0ZYUmdSZkdBOFVIa3kyaFZ5SE44VGtNWmZVUUVU?=
 =?utf-8?B?OTZSRzlVNGZZSmtsdFM2ZW1UZzdXb0ZNSmNnQnZWRGp2NmE2SlhhL2RpTkIv?=
 =?utf-8?B?YngrMkJ2NlRGaXRqU0REdkVTVDYrSTdIRERtTyt1eUhjQ2ZHaGRBdjNNV082?=
 =?utf-8?B?UVVITnhpSFZyMlMzWlQvSW5FbUw5YXVlM05lS2NPTkkvTjVyUnRuMUlEK1dV?=
 =?utf-8?B?VGhSVFUyNHhCQ0o0MmtlWWhNMHJKR29EbGxkS0dzcDcxU25LYTEveEVlZDZq?=
 =?utf-8?B?SWx1ZXBuaVdVTENqQW5qUERYdFIrL2tzT3UzcUpvSG41S0RGTHJTbmg3WTQr?=
 =?utf-8?B?cHdvYjVjL2RVWXNidmdqZTBYVFVmUHJtc2xtbTNCNm9jcXgzNEZuUURKbC9E?=
 =?utf-8?B?TGpFZGZ3aHI4ZkszTWs4KytEdFRGUXk2QVk2U0hENng5bk55emJhWXhiRm90?=
 =?utf-8?B?UUtZYjdnODBwdzgza0xxSk92NEFUTGVuR1Vlb2FmMk5hdzRUOW5DODMrb09I?=
 =?utf-8?B?YjNnbUpQRDkwY2krdVJmYWN5Ymh3djhmZW12T3dKUEl4cHp5Y3cyUzY4bHB4?=
 =?utf-8?B?WU15dVNFN3ZWMmNqdWxUYnYvTXcyZ0p1VEwrK0srbis4ZktkVldidTRGUVdK?=
 =?utf-8?B?eHh0N0tjenl2eWluNkpybEdVTWxHdHR0U25EY05UQlhqNE50aWx6QnNZOTB0?=
 =?utf-8?B?dTR1M0FMY0FyMWxVRlNLNE4wczVaUDA1dENKUTA4MGFQY295eTZnbjRQZnB2?=
 =?utf-8?B?YytTbkIza2NEZ2NDWHZhWjVuNEV2cVJQMncwTHNJS3l6UFZwRlAxQVJ1N3Z3?=
 =?utf-8?B?M2RnbnNpOEhRVWovZlZmRldHRCthUVdyeU1YLzY1Q2lJR1g3aG1SSHhzTTNi?=
 =?utf-8?B?YnZzN3dQQjUzYTl1QVJld2NoWEkvakJJVEpxT2o3MlFrWkdQWjl3WE5VZVNl?=
 =?utf-8?B?cmdRcmVhRHErUTdJZEc1MURSTE1YZmt6RUNJNjlEeExwRzVZZzgzN2tPdjZn?=
 =?utf-8?B?MW5Xd200VXppUFZFYzVwVUprZHgvbUlBSnV3b1F2czh5NGM0bURNTVRpMnVG?=
 =?utf-8?B?RlE5RjlOdnN0N3IxU0RCaHEzT3p6VkFncGlHUHMxTHVCcGVxMHlpcW9OSExY?=
 =?utf-8?B?NEhsbE5iVUdkUHIzMUJrcjB6elJMVVRSUXVNSW0ycnU5aFh2VWcvRWc5SklJ?=
 =?utf-8?B?a2VwNkVlbmdXU2dYN1J1MmZibHloTVk3TVhiZ3FJeFI3cExNS3kwOXhaT2tz?=
 =?utf-8?B?a1pJeXB2RHBjUEdQeFBpT0VkOGNLbWp1VzdLV0hmUVpVY3lnZzA4Nk5la3hP?=
 =?utf-8?B?YVJ4eUxhdXl0OVBPWll3TWc4bGx6cGE2Zlk4VXIyek1vS0xPMUY2alo0Nmd0?=
 =?utf-8?B?b0hvT2xKeUsrRCtjT2MvWlZvM2t5OUVoU2JOOThvZ0VKV3NiOE1QQmZjVlhC?=
 =?utf-8?B?dCt2SEtYMVNFZmZ1RDc3UDBXM0wyekZhWkoyeUE5OHpJQlI4YmRxK3FoUzlJ?=
 =?utf-8?B?dGZyYjNNTUQ5KytjVndjeFo2NzlUK2lHZEFXNlNZdStTUnJ6MTVHOThyZVdO?=
 =?utf-8?B?ZHdHdGpDaXJocWhYRmR6ZUI2SDc5ZEtBOFlwbHhUUVFlc3VzQ00vME14ZEpW?=
 =?utf-8?Q?EuQ5drfm6144Djv8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D7F7368CB9CD9B4F8293F3A7C0F68D26@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: mmD2FuAD7xSUTxZw+Z3UrvPfli/s8bOFup96rpjP87GOT0JWXvcBgXf59VGvUw3+SDwxOTEuPJ5GBUshUc/BLeAkrh5Hkcq3QefEoKnEakbkiS8xJnV6G/6PHS+d3HLrTBDrv5+U1Bt0/ugdFBBlVfuxjf6O0J05FITJGlCO3yBDeafZnBYHlX/KZSU0YJhbrf8Fmx+D2WpVi757wNJJqUg4PZiJ5p9rGk1SSchD4iQXcqpbyO33YTatvPgeV+WhybDo3m+KseUR6lMqCT34iFhP5S5YuPOQtyC4ElQBikB8vPxGbUkg3VxDWmp1F+gGF9fCpxIYWxOZoMhumdOnvA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4008d908-c3fd-47c3-53b6-08df50919840
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 16:30:36.4316 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: u7d3pfeKWYxE0fq2rOSHQlodSPf0NXlCc37GVzh6CtdaTyszNippSuS952dUsjtY8QzN9buMvWkWLPCnep3h/2QLSwPP9kR6cfZX9t4DxI0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7391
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

SSBzdGlsbCBuZWVkIHRvIGxvb2sgb3ZlciBhbGwgdGhlIGRldGFpbHMsIGJ1dCBpcyB0aGVyZSBh
IHJlYXNvbiB3ZQ0KZG9uJ3QgZ28gd2l0aCB0aGUgc29sdXRpb24gSSBoYWQgcG9zdGVkIGEgd2hp
bGUgYmFjayBvbiBzaW1pbGFyPw0KDQpodHRwczovL3BhdGNod29yay5mcmVlZGVza3RvcC5vcmcv
cGF0Y2gvNzU4MTUxLz9zZXJpZXM9MTY1ODc5JnJldj0xMA0KDQpJIHRoaW5rIHRoaXMgaXMgZXNz
ZW50aWFsbHkgZG9pbmcgdGhlIHNhbWUgdGhpbmcgeW91J3JlIGRvaW5nIGhlcmUgd2l0aA0KbWF5
YmUgYSBmZXcgbW9yZSBmdW5jdGlvbnMuIEkgd2FzIHBsYW5uaW5nIHRvIHJlcG9zdCB0aGF0IHRv
ZGF5IG5vdw0KdGhhdCB3ZSd2ZSBtZXJnZWQgdGhlIGJhc2ljIGRlYnVnIGJhc2VkIGZpbGVzLg0K
DQpUaGFua3MsDQpTdHVhcnQNCg0KDQpPbiBUdWUsIDIwMjYtMTItMDEgYXQgMTY6MjMgLTA4MDAs
IE1hdHQgUm9wZXIgd3JvdGU6DQo+IE1hbnkgb2Ygb3VyIGNvbmZpZ2ZzIGF0dHJpYnV0ZXMgcmVw
cmVzZW50aW5nIHNpbXBsZSBpbnRlZ2VyIG9yDQo+IGJvb2xlYW4NCj4gdmFsdWVzIGhhdmUgbmVh
cmx5IGR1cGxpY2F0ZSBpbXBsZW1lbnRhdGlvbnMsIGJvdGggZm9yIHRoZQ0KPiBnZXR0ZXIvc2V0
dGVyDQo+IGZpbGVzeXN0ZW0gY2FsbGJhY2tzLCBhbmQgZm9yIHRoZSBnZW5lcmFsIGxvb2t1cCBm
dW5jdGlvbnMgd2hpY2gNCj4gZXhwb3NlDQo+IHRoZSB1bmRlcmx5aW5nIHZhbHVlcyB0byB0aGUg
cmVzdCBvZiB0aGUgWGUgZHJpdmVyLsKgIFdlIGV4cGVjdCBtYW55DQo+IG1vcmUNCj4gInNpbXBs
ZSIgY29uZmlnZnMgYXR0cmlidXRlcyB0byBzaG93IHVwIGluIHRoZSBmdXR1cmUsIHNvIGxldCdz
IG1vdmUNCj4gc29tZSBvZiB0aGUgY29tbW9uIGJvaWxlcnBsYXRlIGludG8gbWFjcm9zIHRoYXQg
Y2FuIGdlbmVyYXRlIHRoZQ0KPiBjb21tb24NCj4gY29kZSBpbiBhIGNvbnNpc3RlbnQgbWFubmVy
LsKgIFRoaXMgd2lsbCBhdm9pZCBtaW5vciBiZWhhdmlvcmFsDQo+IGluY29uc2lzdGVuY2llcyBv
ciBjb3B5L3Bhc3RlIGVycm9ycyBsaWtlIHdlJ3ZlIGhhZCBpbiB0aGUgcGFzdCB0aGF0DQo+IGFy
ZQ0KPiBlYXN5IHRvIG92ZXJsb29rLg0KPiANCj4gVGhlc2UgcGF0Y2hlcyBhcmUgbW9zdGx5IGp1
c3QgcmVmYWN0b3JpbmcsIGJ1dCB0aGVyZSBpcyBvbmUgc2xpZ2h0DQo+IGZ1bmN0aW9uYWwgY2hh
bmdlIGludHJvZHVjZWQgaGVyZSAtLS0gdGhlIGVuYWJsZV92cmFtX3BhZ2Vfb2ZmbGluZQ0KPiBh
dHRyaWJ1dGUgbm93IHByaW50cyBvdXQgYXMgMC8xIGluIHRoZSBzYW1lIG1hbm5lciBhcyBvdXIg
b3RoZXINCj4gYm9vbGVhbg0KPiBhdHRyaWJ1dGVzLCByYXRoZXIgdGhhbiBicmVha2luZyB0aGUg
cGF0dGVybiBieSBwcmludGluZyB5ZXMvbm8NCj4gc3RyaW5ncy4NCj4gDQo+IFNpZ25lZC1vZmYt
Ynk6IE1hdHQgUm9wZXIgPG1hdHRoZXcuZC5yb3BlckBpbnRlbC5jb20+DQo+IC0tLQ0KPiBNYXR0
IFJvcGVyICgyKToNCj4gwqDCoMKgwqDCoCBkcm0veGUvY29uZmlnZnM6IFJlZHVjZSBhdHRyaWJ1
dGUgZ2V0dGVycy9zZXR0ZXJzIGR1cGxpY2F0aW9uDQo+IHZpYSBtYWNyb3MNCj4gwqDCoMKgwqDC
oCBkcm0veGUvY29uZmlnZnM6IENvbnNvbGlkYXRlIGR1cGxpY2F0ZWQgY29uZmlnZnMgbG9va3Vw
DQo+IGJvaWxlcnBsYXRlDQo+IA0KPiDCoGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9jb25maWdmcy5j
IHwgMzE4ICsrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tLS0tDQo+IC0tLS0tLS0tLS0NCj4gwqAx
IGZpbGUgY2hhbmdlZCwgODUgaW5zZXJ0aW9ucygrKSwgMjMzIGRlbGV0aW9ucygtKQ0KPiAtLS0N
Cj4gYmFzZS1jb21taXQ6IGY0MWU3NzQxN2ZhNDg3NzI3M2ZiZDY3M2I5NjdlMDU3MWUxNDIxYzYN
Cj4gY2hhbmdlLWlkOiAyMDI2MTIwMS1jb25maWdmc19zaW1wbGlmeS1kMGUyMjI1YmU2YjMNCj4g
DQo+IEJlc3QgcmVnYXJkcywNCg0K
