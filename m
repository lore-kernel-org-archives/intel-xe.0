Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB611606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 12:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SanFR6Fb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92ECB10FE71;
	Tue, 15 Dec 2026 12:42:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 113AF10FE71;
 Tue, 15 Dec 2026 12:42:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797338567; x=1828874567;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=SPgJxJoJeKIg7pKNZADDkYytGdS5KYgnCyakR99b12c=;
 b=SanFR6Fb8tDli9ZQcPb1bkfmuJ8Y0ZNybh28NoJH6rHZYTfVqT2UzEtH
 ZyUxU9iDOs+eEuGZGkoybBhWv+Yi+4ZF4iRxFj9T5o/Hbg34MOYhXMJnm
 pS163zQNUFuwigQ/08bW1ZVqUZUu0ARQ910/aoOE2eaz4Ff6mKwMrahsZ
 i2tUbESalh64Ai+Ync6nWJrlg61e1jRzIQC+2ynas4Ghe4uP6hP+Ho16n
 s3uFvFQMDdIdHSNzQyytAYSaWLr7KDEdrkdjOX4Cf31psQy7E+iPUy7JY
 cKn1IW/r8fvyf610Sp8AVAlxU376Zwurf+liBwlqGQx9LZCpP5nEYPe/W w==;
X-CSE-ConnectionGUID: mgV+l0vhRRmZgmMuOYYCfg==
X-CSE-MsgGUID: 2BFZdeOtT4qY/p5rjiQUDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6409578"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6409578"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:42:46 -0800
X-CSE-ConnectionGUID: bHNANnmoQFewhcMgAykiSw==
X-CSE-MsgGUID: zggHAw3dTDK69iVfz+zMvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18735618"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:42:45 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 04:42:45 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 04:42:45 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.22) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 04:42:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h/YSskatbqqwMF7zRdTVU+cKRL+Lw9ZSzZQRruFdgLffpk1BJ+Az0W1glUAKPD0Yb3Hytn5BK9o9/QfG3t9HtjhGih8K5nj50aQPqeGAWBiFYTcGFGF9wK6r3z98+L7rDBs/sgERWWVBGUPlqVMXrpD4Y3/6P19qvilGVFfYN+ZsnKiL5XZCZJyflnmyHzSegLAsevYVvgmn5gstnk4PopQKTd14pcFSV7COnEWsnZr9YI/NUVShewQvXle3XEFFsyU1hDTAhZo8T5/bpWXv4Kw0MaviLn+rR6t6/J14wsJVx8iHlsfRQwVLMeTFtTcl2oeczJil33WfpRTi/xshAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SPgJxJoJeKIg7pKNZADDkYytGdS5KYgnCyakR99b12c=;
 b=JGHQWUN8wlhlvwZb4EuB7yVTTKZeriXSN9rAGjmGs1uSMcBmUG5n9hwHDUOnQVOSuBij+Yc5wXoAserawSneKKWuzt4dNT0AFUiBl2fOpandwq9eWjexfasmZ4cH8dPClYA3/U0HLzOQa5yX9FNayrJpqu145n3TyLwmk/7T4Cj7JzUU9/9BBckwSSk4NYv0JVbvRwzVC44XaEhIkLBtgNKv+WqAjj3WF2LqtZOfwWONSQqxWhicO7byIOoegdrvqjcpuLx8CmuADSKpyi5F61Wr2sKTqZM6YH9zW5deAPC3IoOlv2DE0XnPlhZGUYlKc8rxzoyhDpnB99+maus6Rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CY8PR11MB7777.namprd11.prod.outlook.com (2603:10b6:930:71::14)
 by MW4PR11MB6909.namprd11.prod.outlook.com (2603:10b6:303:224::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 12:42:42 +0000
Received: from CY8PR11MB7777.namprd11.prod.outlook.com
 ([fe80::5a6:cd7:969c:fa41]) by CY8PR11MB7777.namprd11.prod.outlook.com
 ([fe80::5a6:cd7:969c:fa41%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 12:42:42 +0000
From: "Govindapillai, Vinod" <vinod.govindapillai@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "jani.nikula@linux.intel.com" <jani.nikula@linux.intel.com>
CC: "Shankar, Uma" <uma.shankar@intel.com>, "Chen, Antony"
 <antony.chen@intel.com>, "Lankhorst, Maarten" <maarten.lankhorst@intel.com>,
 "Syrjala, Ville" <ville.syrjala@intel.com>
Subject: Re: [PATCH] drm/xe: Share frontbuffer tracking per BO
Thread-Topic: [PATCH] drm/xe: Share frontbuffer tracking per BO
Thread-Index: AQHdjIgb7n0KUigAP0aXKeUCGzt1s7deBzUAgAADRQA=
Date: Tue, 15 Dec 2026 12:42:42 +0000
Message-ID: <2284d2d0fa1e82e9d81d0708c6d328d409bd91d5.camel@intel.com>
References: <20261215113255.446291-1-vinod.govindapillai@intel.com>
 <3efbc473e3614c4326905808780bf720a3444113@intel.com>
In-Reply-To: <3efbc473e3614c4326905808780bf720a3444113@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY8PR11MB7777:EE_|MW4PR11MB6909:EE_
x-ms-office365-filtering-correlation-id: f25ad2d3-5725-410a-9209-08df5aa8e914
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|10070799003|376014|23010399003|1800799024|56012099006|11063799006|4143699003|6133799003|38070700021|18002099003|22082099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022113327099003|261009223027099003|261022075727099003|261021123027099003|261028144727099003|10067099003|261022105027099003;
x-microsoft-antispam-message-info: n/ETlO1bBGNezY/uB1ekLxnlkS+/qaueHn2gcARvhD/YlNQhzC0vV5L30OyPUAY8RTwwM1kVCER0GL/3Z/nsTXduc3W65Vyfta5fC5+RD3bQ9hCi+F4pjiniWkDinUBEH+KTJzyZJvZyo8pQJim1V5mB6NLgZV2C8uVWeXE4TRcHeYnCG4uHS24ePB9HONyJXSe+TmaiDhLWYXa25FJ3mOqMnLUkacUpIuIgIEVcndq6z6v+KSw1dSndowUB0iTizSXHm7KHUyZDUouQ4u9zc1zUgJ7qkboWFJMZ5w1z1gY1IJjKcd2QeYabQmZyH8TMTP4codk1O8ZiNkQO7AtQvCoOgUb/isfrhs2RsrkhbQnkfYGjy/Z8fQkptnWpa0BM5012qWzCbNK/AYNxDLsi+btfCBDTQZ+vAFExjCNf7ywnQtU9LuET0RtZHt/dI+yN1I0T6MYNWhFh1MY54W2VNoL93QqRqubURhp0QGTzGCzfBnolg8kS71b8FXFaPZT+VUCdKhg0QXNMTGTZCFfGd7NMs5lzmB8pk3sWUqjoiT2ddUN07qgR0BaDirh25DnHRUaaqQryZlCZEMZAYBFqb3NG1h2it2iHgv+9U1Bw0Qlr07rxOHFqMsqkg9cyiRyPd/txWjuD+2s6a9J0RAYwrv1HoJxgSn2hOIw3ScPFqE8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR11MB7777.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(10070799003)(376014)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(38070700021)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022113327099003)(261009223027099003)(261022075727099003)(261021123027099003)(261028144727099003)(10067099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZG1FcVcwenZ2RC9PcWxLTUV2Sk03MXU4MFRQNEJkbGVPWm50ZDVxbzk5V01L?=
 =?utf-8?B?Z1lyOGdJZjV2YW9WUHlnWEVaYmF5MUhzcG0zTWlMek9yeU00NlNpam9vT1dB?=
 =?utf-8?B?TVhBeVZ6bERNR0dta2FFT0dsMkpqSk5KdFlONnY3R00zTUVCTDBodUc1ZVVk?=
 =?utf-8?B?ejRNVmxSYzNMc282SW1wbVc5QllxUmxaK0FQTmkrT0EzVlBVWUdNalJqNmR1?=
 =?utf-8?B?Z2pVR2x2dnNKNEg0ckpiblVWTGthc3MyZWpUMjNQOVFVdG1rUS9mcXBRTkFP?=
 =?utf-8?B?dzFVOW92cXcxOUlUNFQzSjc1YVRnZUdTWksvK1Joek0yV3BKREozTjVtUGRL?=
 =?utf-8?B?dmI1clYrOFlmd1F6N3creVh5YXBBcVRnNFl4VCt3eFR0dzZWMGxCaEN4VVNs?=
 =?utf-8?B?cVRLczFZdkhocHdPbmEzYVZ6bktTbld2Y3RkRWlvOUlzajBjQjd5VkI0YjRK?=
 =?utf-8?B?OWk5QVB0RUpBR3BRTHJzQkx3enhJSkJwNHNxNmQzcHN3ajZQakprOTF2MjlE?=
 =?utf-8?B?MitJcjVkSlhUM2ZHdTE1SDJQVlZ1YTRoYzlZQ3ppcVllb0xIRVRGNUlVa2Zk?=
 =?utf-8?B?V0kyTTMrWG4vK3puMUhuNEZUT3o0Nm9ibHpzZ01lZGZTd1krZFpubUlOMmFo?=
 =?utf-8?B?cnlBc1ZXYWVwLzFESktkSkhWSzNTbWxaendsZGV1ZEE1V2ZoeEdMT0dwTXdD?=
 =?utf-8?B?S3MyQUFjRll6WENLQ0NFRWpTczVRbmExbmxKc0VSTU5hUDV2eVUrQ3RBRmNY?=
 =?utf-8?B?ZFFyRzRoOHdGNGRKYVVaa1NIRG02dWl4Y3pUOFhScXFMQ2owMWZmNG9NSTFB?=
 =?utf-8?B?T0lUcDVXZmUydGxqZ0lFUEJaUTEwb2ZYZHI3dEJaWGtvL3NIamNTOGc4Qnkw?=
 =?utf-8?B?T09MTXczcERLbkh5RFE0bnFzMlc4YVFlUHNIbkpPUUtyK053RjlkMnJTZVIv?=
 =?utf-8?B?ZUVyb21kbmUrVFlXZTdnOThiaHAzN1V2VXN4OGVrQlV3dXJ6T292L1lyTjUr?=
 =?utf-8?B?emN4bE15VVdSZUVUQkt2YjhGRGFtcEJGVWZobUFkajhIMTNWN2JTWXhRczFM?=
 =?utf-8?B?c21VcUxYVTdPeFpmTWhJYjdneVU1bWsreThEUUNNbDhNd1IvYzlTaVhGKy9W?=
 =?utf-8?B?OXl6elFjU1l1dHJWdGxNUlU0a1FOYmhOOGtEaDBhMGg5dEJBZm84SThiSzY3?=
 =?utf-8?B?UFZPT2tTdU5LcEg5RVVnRko3R3RhN0RLMGkzT0FTNnNVQzFwNktTcFk4b1gw?=
 =?utf-8?B?c1dpOG9DWjNmZDFUMld1T1NqMWd3WFhjNCtyZGROYUpETVRBSjBTQUNNbVBO?=
 =?utf-8?B?b0pVd21yUExOMmxjSVordXllaVo3dDMxSDRRRUxESGFDeTE0Mmh0dklUVGlZ?=
 =?utf-8?B?M0pTbG5SenpWR2k1T1k3cU5QOEcxWWdwQnpIM1daTmNRckVsMzBobStCaFVi?=
 =?utf-8?B?M25Mclk1ZnI1OFh4c0l0VTBveEpVY1MwY3FMSDlwMWhiTXJkL3dMVGRDUVFu?=
 =?utf-8?B?dzJGS1R3UDNoR2hydFZ1dHFvMDAvTjg1cjh1cm9iVUZUR0tYcHo3QkVUZGdJ?=
 =?utf-8?B?ZGsveHdOVU90a2tUdjA3eUdMcFcyaG5lS0RBc1RGSHphMmc0dnQ3M0R3ZWl3?=
 =?utf-8?B?R2ZUNEFOQUI1MUQwUzdNOHhaSUU2QzB0bDkrNTdmZGV3bDlTaTdVNEtZWXMz?=
 =?utf-8?B?SmhiNW1IbU5ndkNFNzVVN3dXajdEdjFJMEorUU9RQ1psNldNUlY2NGNOczhn?=
 =?utf-8?B?OVhPdzNIU084ZmJPeVpvbWxkRmVoTC9zRkg4dWJPbi9zNVF1SlJpekt6NE94?=
 =?utf-8?B?SUw0cTFIVGlpdjZvcGN0U0pnalVBNlp0UU5lWTc0RE1TanluM1p1d3hPVzFr?=
 =?utf-8?B?SEtUemxVbEU4bHBmRUlPYytkTGFVMDZRRkhORjh0aUpwcmJZNHNqVXVsY3RF?=
 =?utf-8?B?NTVMa3RTU3pRMGJldng3bmFsbnVFMWg5b2I2TlV4QVl6SU9jZEtjSVFocFBP?=
 =?utf-8?B?MWZDVWJNNWs2eFNtVGNDczRkTEhVbUVhME5SSjFKOWJCa0daOEgzV1FKOWZP?=
 =?utf-8?B?WWU0WFVOdlRqZjBiTW1IQnBKZndBMWhnOG9lZ09oTkNCTW00cDFmQTRyNlMy?=
 =?utf-8?B?QzNIZTVYMm54ODRwMVc0QW5XOUlrTGNQbS9UZHlOWi9pVlRhcHNGanFiTzZ6?=
 =?utf-8?B?VVNzQ2luclJZdWd6eEtxR1FOM1lScUlHN3lIRGQrK0xCUG00VnRPTjRjNEJv?=
 =?utf-8?B?U042QkJEWElxS1V3bWFkZkZtUGNsRlJaK3NEaENnOVFxY1BmNFRwd1F2S2tQ?=
 =?utf-8?B?UlcxdDVERVRmNjhVam02L1JKOFhtbU9VWm9UNEVoMGgxU0JXYnd6ZkZ3WDlZ?=
 =?utf-8?Q?fCkXpLvrfBImMfLtz4AxNlt3uZ0o3+ocxLSWkH3hUspu/?=
x-ms-exchange-antispam-messagedata-1: RPEiooenkBTxYlTSHmoR7H6S+gT56m1+gI8=
Content-Type: text/plain; charset="utf-8"
Content-ID: <EB90E22F3ACA634789364DEBDA02B6BE@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: dAMNPxGTbRa6rHrAbVAkOoJvDPe7nKHOgmzO9xlvQhlSq9Rf77RUNyWgVW29O1lqspJWWtUfxzSVLV3yGUVTrgs+1+ynId0BNh98YcTjZAZwiHIIp7Yfr2FMtCiw6xJ6YFOn52P5AqwEKzX9XVhtI48uI2D529aZjpctrdkUg39fE16R6ulrWwNg9cn4BsBFA8S4krJcAmlyK1Blm8ey9jUxLxzq2vPim8b7YBWyWy3K9r16ZHsI8Js2XgPwiRjiTzcR/zZCzE8SJy4PuMmRuZvmeuBmOSLW3zwc9KnYHsmtZ8fIRnKq3T+xaPs7kt7O05U8bo715qsQnlQa7veclA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7777.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f25ad2d3-5725-410a-9209-08df5aa8e914
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 12:42:42.1035 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zGAhsEHsMGqWQdbggE9FxAH7tf4rQsVmi5pdiG+4Gxbwqh4MeSDsen7y6ElKkY4ZCvbhJOkNSjin7KuOGD5Q1+u9Q6BRuQfUaiZIjdPuW0s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6909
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

T24gVHVlLCAyMDI2LTEyLTE1IGF0IDE0OjMwICswMjAwLCBKYW5pIE5pa3VsYSB3cm90ZToNCj4g
T24gVHVlLCAxNSBEZWMgMjAyNiwgVmlub2QgR292aW5kYXBpbGxhaQ0KPiA8dmlub2QuZ292aW5k
YXBpbGxhaUBpbnRlbC5jb20+IHdyb3RlOg0KPiA+IE11bHRpcGxlIGZyYW1lYnVmZmVycyBjYW4g
cmVmZXJlbmNlIHRoZSBzYW1lIFhFIGJ1ZmZlciBvYmplY3QuDQo+ID4gVHJhY2sNCj4gPiBmcm9u
dGJ1ZmZlciBwbGFuZSBiaXRzIG9uIHRoZSBCTyByYXRoZXIgdGhhbiBzZXBhcmF0ZWx5IGZvciBl
YWNoDQo+ID4gZnJhbWVidWZmZXIsIHNvIERJUlRZRkIgbm90aWZpY2F0aW9ucyByZWFjaCBGQkMg
YW5kIFBTUiBjb3JyZWN0bHkuDQo+ID4gDQo+ID4gQ2xvc2VzOiBodHRwczovL2dpdGxhYi5mcmVl
ZGVza3RvcC5vcmcvZHJtL3hlL2tlcm5lbC8tL2lzc3Vlcy84MjgyDQo+ID4gU3VnZ2VzdGVkLWJ5
OiBVbWEgU2hhbmthciA8dW1hLnNoYW5rYXJAaW50ZWwuY29tPg0KPiA+IFNpZ25lZC1vZmYtYnk6
IFZpbm9kIEdvdmluZGFwaWxsYWkgPHZpbm9kLmdvdmluZGFwaWxsYWlAaW50ZWwuY29tPg0KPiA+
IC0tLQ0KPiA+IMKgZHJpdmVycy9ncHUvZHJtL3hlL2Rpc3BsYXkveGVfZGlzcGxheS5jwqDCoMKg
wqAgfMKgIDIgKw0KPiA+IMKgZHJpdmVycy9ncHUvZHJtL3hlL2Rpc3BsYXkveGVfZnJvbnRidWZm
ZXIuYyB8IDQ0DQo+ID4gKysrKysrKysrKysrKysrKysrKy0tDQo+ID4gwqBkcml2ZXJzL2dwdS9k
cm0veGUveGVfYm9fdHlwZXMuaMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfMKgIDMgKysNCj4gPiDC
oGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9kZXZpY2VfdHlwZXMuaMKgwqDCoMKgwqDCoMKgIHzCoCA0
ICsrDQo+ID4gwqA0IGZpbGVzIGNoYW5nZWQsIDUwIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25z
KC0pDQo+ID4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS9kaXNwbGF5L3hl
X2Rpc3BsYXkuYw0KPiA+IGIvZHJpdmVycy9ncHUvZHJtL3hlL2Rpc3BsYXkveGVfZGlzcGxheS5j
DQo+ID4gaW5kZXggOWY0NTJhMTMxN2Y4Yi4uMDEyMThkN2ZhZWQwMiAxMDA2NDQNCj4gPiAtLS0g
YS9kcml2ZXJzL2dwdS9kcm0veGUvZGlzcGxheS94ZV9kaXNwbGF5LmMNCj4gPiArKysgYi9kcml2
ZXJzL2dwdS9kcm0veGUvZGlzcGxheS94ZV9kaXNwbGF5LmMNCj4gPiBAQCAtNTAzLDYgKzUwMyw4
IEBAIGludCB4ZV9kaXNwbGF5X3Byb2JlKHN0cnVjdCB4ZV9kZXZpY2UgKnhlKQ0KPiA+IMKgCWlm
ICgheGUtPmluZm8ucHJvYmVfZGlzcGxheSkNCj4gPiDCoAkJZ290byBub19kaXNwbGF5Ow0KPiA+
IMKgDQo+ID4gKwlzcGluX2xvY2tfaW5pdCgmeGUtPmZyb250YnVmZmVyX2xvY2spOw0KPiA+ICsN
Cj4gPiDCoAlkaXNwbGF5ID0gaW50ZWxfZGlzcGxheV9kZXZpY2VfcHJvYmUocGRldiwgJnBhcmVu
dCk7DQo+ID4gwqAJaWYgKElTX0VSUihkaXNwbGF5KSkNCj4gPiDCoAkJcmV0dXJuIFBUUl9FUlIo
ZGlzcGxheSk7DQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS9kaXNwbGF5L3hl
X2Zyb250YnVmZmVyLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS94ZS9kaXNwbGF5L3hlX2Zyb250
YnVmZmVyLmMNCj4gPiBpbmRleCAxMTNmYzAxN2VlOTQ4Li43NGNkNGI2ZGQyOTcwIDEwMDY0NA0K
PiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS9kaXNwbGF5L3hlX2Zyb250YnVmZmVyLmMNCj4g
PiArKysgYi9kcml2ZXJzL2dwdS9kcm0veGUvZGlzcGxheS94ZV9mcm9udGJ1ZmZlci5jDQo+ID4g
QEAgLTEsMTAgKzEsMTMgQEANCj4gPiDCoC8vIFNQRFgtTGljZW5zZS1JZGVudGlmaWVyOiBNSVQN
Cj4gPiDCoC8qIENvcHlyaWdodCDCqSAyMDI2IEludGVsIENvcnBvcmF0aW9uICovDQo+ID4gwqAN
Cj4gPiArI2luY2x1ZGUgPGxpbnV4L3NwaW5sb2NrLmg+DQo+ID4gKw0KPiA+IMKgI2luY2x1ZGUg
PGRybS9kcm1fZ2VtLmg+DQo+ID4gwqAjaW5jbHVkZSA8ZHJtL2ludGVsL2Rpc3BsYXlfcGFyZW50
X2ludGVyZmFjZS5oPg0KPiA+IMKgDQo+ID4gwqAjaW5jbHVkZSAiaW50ZWxfZnJvbnRidWZmZXIu
aCINCj4gPiArI2luY2x1ZGUgInhlX2JvLmgiDQo+ID4gwqAjaW5jbHVkZSAieGVfZnJvbnRidWZm
ZXIuaCINCj4gPiDCoA0KPiA+IMKgc3RydWN0IHhlX2Zyb250YnVmZmVyIHsNCj4gPiBAQCAtMTUs
NyArMTgsMTggQEAgc3RydWN0IHhlX2Zyb250YnVmZmVyIHsNCj4gPiDCoA0KPiA+IMKgc3RhdGlj
IHN0cnVjdCBpbnRlbF9mcm9udGJ1ZmZlciAqeGVfZnJvbnRidWZmZXJfZ2V0KHN0cnVjdA0KPiA+
IGRybV9nZW1fb2JqZWN0ICpvYmopDQo+ID4gwqB7DQo+ID4gLQlzdHJ1Y3QgeGVfZnJvbnRidWZm
ZXIgKmZyb250Ow0KPiA+ICsJc3RydWN0IHhlX2JvICpibyA9IGdlbV90b194ZV9ibyhvYmopOw0K
PiA+ICsJc3RydWN0IHhlX2RldmljZSAqeGUgPSB4ZV9ib19kZXZpY2UoYm8pOw0KPiA+ICsJc3Ry
dWN0IHhlX2Zyb250YnVmZmVyICpmcm9udCwgKmN1cjsNCj4gPiArDQo+ID4gKwlzcGluX2xvY2so
JnhlLT5mcm9udGJ1ZmZlcl9sb2NrKTsNCj4gPiArCWN1ciA9IGJvLT5mcm9udGJ1ZmZlcjsNCj4g
PiArCWlmIChjdXIpDQo+ID4gKwkJa3JlZl9nZXQoJmN1ci0+cmVmKTsNCj4gPiArCXNwaW5fdW5s
b2NrKCZ4ZS0+ZnJvbnRidWZmZXJfbG9jayk7DQo+ID4gKw0KPiA+ICsJaWYgKGN1cikNCj4gPiAr
CQlyZXR1cm4gJmN1ci0+YmFzZTsNCj4gPiDCoA0KPiA+IMKgCWZyb250ID0ga21hbGxvY19vYmoo
KmZyb250KTsNCj4gPiDCoAlpZiAoIWZyb250KQ0KPiA+IEBAIC0yOCw3ICs0MiwyMyBAQCBzdGF0
aWMgc3RydWN0IGludGVsX2Zyb250YnVmZmVyDQo+ID4gKnhlX2Zyb250YnVmZmVyX2dldChzdHJ1
Y3QgZHJtX2dlbV9vYmplY3QgKm9iaikNCj4gPiDCoAlkcm1fZ2VtX29iamVjdF9nZXQob2JqKTsN
Cj4gPiDCoAlmcm9udC0+b2JqID0gb2JqOw0KPiA+IMKgDQo+ID4gLQlyZXR1cm4gJmZyb250LT5i
YXNlOw0KPiA+ICsJc3Bpbl9sb2NrKCZ4ZS0+ZnJvbnRidWZmZXJfbG9jayk7DQo+ID4gKwljdXIg
PSBiby0+ZnJvbnRidWZmZXI7DQo+ID4gKwlpZiAoY3VyKSB7DQo+ID4gKwkJa3JlZl9nZXQoJmN1
ci0+cmVmKTsNCj4gPiArCX0gZWxzZSB7DQo+ID4gKwkJY3VyID0gZnJvbnQ7DQo+ID4gKwkJYm8t
PmZyb250YnVmZmVyID0gY3VyOw0KPiA+ICsJfQ0KPiA+ICsJc3Bpbl91bmxvY2soJnhlLT5mcm9u
dGJ1ZmZlcl9sb2NrKTsNCj4gPiArDQo+ID4gKwlpZiAoY3VyICE9IGZyb250KSB7DQo+ID4gKwkJ
aW50ZWxfZnJvbnRidWZmZXJfZmluaSgmZnJvbnQtPmJhc2UpOw0KPiA+ICsJCWRybV9nZW1fb2Jq
ZWN0X3B1dChmcm9udC0+b2JqKTsNCj4gPiArCQlrZnJlZShmcm9udCk7DQo+ID4gKwl9DQo+ID4g
Kw0KPiA+ICsJcmV0dXJuICZjdXItPmJhc2U7DQo+ID4gwqB9DQo+ID4gwqANCj4gPiDCoHN0YXRp
YyB2b2lkIHhlX2Zyb250YnVmZmVyX3JlZihzdHJ1Y3QgaW50ZWxfZnJvbnRidWZmZXIgKl9mcm9u
dCkNCj4gPiBAQCAtNDAsOSArNzAsMTUgQEAgc3RhdGljIHZvaWQgeGVfZnJvbnRidWZmZXJfcmVm
KHN0cnVjdA0KPiA+IGludGVsX2Zyb250YnVmZmVyICpfZnJvbnQpDQo+ID4gwqB9DQo+ID4gwqAN
Cj4gPiDCoHN0YXRpYyB2b2lkIGZyb250YnVmZmVyX3JlbGVhc2Uoc3RydWN0IGtyZWYgKnJlZikN
Cj4gPiArCV9fcmVsZWFzZXMoJnhlLT5mcm9udGJ1ZmZlcl9sb2NrKQ0KPiA+IMKgew0KPiA+IMKg
CXN0cnVjdCB4ZV9mcm9udGJ1ZmZlciAqZnJvbnQgPQ0KPiA+IMKgCQljb250YWluZXJfb2YocmVm
LCB0eXBlb2YoKmZyb250KSwgcmVmKTsNCj4gPiArCXN0cnVjdCB4ZV9ibyAqYm8gPSBnZW1fdG9f
eGVfYm8oZnJvbnQtPm9iaik7DQo+ID4gKwlzdHJ1Y3QgeGVfZGV2aWNlICp4ZSA9IHhlX2JvX2Rl
dmljZShibyk7DQo+ID4gKw0KPiA+ICsJYm8tPmZyb250YnVmZmVyID0gTlVMTDsNCj4gPiArCXNw
aW5fdW5sb2NrKCZ4ZS0+ZnJvbnRidWZmZXJfbG9jayk7DQo+ID4gwqANCj4gPiDCoAlpbnRlbF9m
cm9udGJ1ZmZlcl9maW5pKCZmcm9udC0+YmFzZSk7DQo+ID4gwqANCj4gPiBAQCAtNTUsOCArOTEs
MTAgQEAgc3RhdGljIHZvaWQgeGVfZnJvbnRidWZmZXJfcHV0KHN0cnVjdA0KPiA+IGludGVsX2Zy
b250YnVmZmVyICpfZnJvbnQpDQo+ID4gwqB7DQo+ID4gwqAJc3RydWN0IHhlX2Zyb250YnVmZmVy
ICpmcm9udCA9DQo+ID4gwqAJCWNvbnRhaW5lcl9vZihfZnJvbnQsIHR5cGVvZigqZnJvbnQpLCBi
YXNlKTsNCj4gPiArCXN0cnVjdCB4ZV9ibyAqYm8gPSBnZW1fdG9feGVfYm8oZnJvbnQtPm9iaik7
DQo+ID4gKwlzdHJ1Y3QgeGVfZGV2aWNlICp4ZSA9IHhlX2JvX2RldmljZShibyk7DQo+ID4gwqAN
Cj4gPiAtCWtyZWZfcHV0KCZmcm9udC0+cmVmLCBmcm9udGJ1ZmZlcl9yZWxlYXNlKTsNCj4gPiAr
CWtyZWZfcHV0X2xvY2soJmZyb250LT5yZWYsIGZyb250YnVmZmVyX3JlbGVhc2UsICZ4ZS0NCj4g
PiA+ZnJvbnRidWZmZXJfbG9jayk7DQo+ID4gwqB9DQo+ID4gwqANCj4gPiDCoHN0YXRpYyB2b2lk
IHhlX2Zyb250YnVmZmVyX2ZsdXNoX2Zvcl9kaXNwbGF5KHN0cnVjdA0KPiA+IGludGVsX2Zyb250
YnVmZmVyICpmcm9udCkNCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2Jv
X3R5cGVzLmgNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9ib190eXBlcy5oDQo+ID4gaW5k
ZXggYmVhZTI1ZDNhZDRiZS4uNDZmZmVlYjE4NDUwOCAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJz
L2dwdS9kcm0veGUveGVfYm9fdHlwZXMuaA0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS94ZS94
ZV9ib190eXBlcy5oDQo+ID4gQEAgLTIxLDYgKzIxLDcgQEAgc3RydWN0IHhlX2RldmljZTsNCj4g
PiDCoHN0cnVjdCB4ZV9tZW1fcG9vbF9ub2RlOw0KPiA+IMKgc3RydWN0IHhlX3ZtOw0KPiA+IMKg
c3RydWN0IHhlX2V4ZWNfcXVldWU7DQo+ID4gK3N0cnVjdCB4ZV9mcm9udGJ1ZmZlcjsNCj4gPiDC
oA0KPiA+IMKgI2RlZmluZSBYRV9CT19NQVhfUExBQ0VNRU5UUwkzDQo+ID4gwqANCj4gPiBAQCAt
MzksNiArNDAsOCBAQCBzdHJ1Y3QgeGVfZXhlY19xdWV1ZTsNCj4gPiDCoHN0cnVjdCB4ZV9ibyB7
DQo+ID4gwqAJLyoqIEB0dG06IFRUTSBiYXNlIGJ1ZmZlciBvYmplY3QgKi8NCj4gPiDCoAlzdHJ1
Y3QgdHRtX2J1ZmZlcl9vYmplY3QgdHRtOw0KPiA+ICsJLyoqIEBmcm9udGJ1ZmZlcjogU2hhcmVk
IGRpc3BsYXkgZnJvbnRidWZmZXIsIHByb3RlY3RlZCBieQ0KPiA+IHhlX2Zyb250YnVmZmVyX2xv
Y2sgKi8NCj4gPiArCXN0cnVjdCB4ZV9mcm9udGJ1ZmZlciAqZnJvbnRidWZmZXI7DQo+ID4gwqAJ
LyoqIEBiYWNrdXBfb2JqOiBUaGUgYmFja3VwIG9iamVjdCB3aGVuIHBpbm5lZCBhbmQNCj4gPiBz
dXNwZW5kZWQgKHZyYW0gb25seSkgKi8NCj4gPiDCoAlzdHJ1Y3QgeGVfYm8gKmJhY2t1cF9vYmo7
DQo+ID4gwqAJLyoqIEBwYXJlbnRfb2JqOiBSZWYgdG8gcGFyZW50IGJvIGlmIHRoaXMgYSBiYWNr
dXBfb2JqICovDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9kZXZpY2Vf
dHlwZXMuaA0KPiA+IGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2RldmljZV90eXBlcy5oDQo+ID4g
aW5kZXggYjE2NzRhOWU2YzhjMi4uZjQ1ZTNkM2NiYTcwZSAxMDA2NDQNCj4gPiAtLS0gYS9kcml2
ZXJzL2dwdS9kcm0veGUveGVfZGV2aWNlX3R5cGVzLmgNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9k
cm0veGUveGVfZGV2aWNlX3R5cGVzLmgNCj4gPiBAQCAtNyw2ICs3LDcgQEANCj4gPiDCoCNkZWZp
bmUgX1hFX0RFVklDRV9UWVBFU19IXw0KPiA+IMKgDQo+ID4gwqAjaW5jbHVkZSA8bGludXgvcGNp
Lmg+DQo+ID4gKyNpbmNsdWRlIDxsaW51eC9zcGlubG9ja190eXBlcy5oPg0KPiA+IMKgI2luY2x1
ZGUgPGxpbnV4L3dvcmtxdWV1ZS5oPg0KPiA+IMKgDQo+ID4gwqAjaW5jbHVkZSA8ZHJtL2RybV9k
ZXZpY2UuaD4NCj4gPiBAQCAtOTksNiArMTAwLDkgQEAgc3RydWN0IHhlX2RldmljZSB7DQo+ID4g
wqAjaWYgSVNfRU5BQkxFRChDT05GSUdfRFJNX1hFX0RJU1BMQVkpDQo+ID4gwqAJLyoqIEBkaXNw
bGF5OiBkaXNwbGF5IGRldmljZSBkYXRhLCBtdXN0IGJlIHBsYWNlZCBhZnRlcg0KPiA+IGRybSBk
ZXZpY2UgbWVtYmVyICovDQo+ID4gwqAJc3RydWN0IGludGVsX2Rpc3BsYXkgKmRpc3BsYXk7DQo+
ID4gKw0KPiA+ICsJLyoqIEBmcm9udGJ1ZmZlcl9sb2NrOiBQcm90ZWN0cyBCTyBmcm9udGJ1ZmZl
ciBsb29rdXAgYW5kDQo+ID4gbGlmZXRpbWUuICovDQo+ID4gKwlzcGlubG9ja190IGZyb250YnVm
ZmVyX2xvY2s7DQo+IA0KPiBXaXRob3V0IGxvb2tpbmcgaW50byB0aGUgcHJvYmxlbSBvciB0aGUg
c29sdXRpb24gKmF0IGFsbCosIHRoZSBjb2RlDQo+IHNtZWxsIGZvciB0aGlzIGxpbmUgaXMgYmFk
Lg0KPiANCj4gV2UndmUgd29ya2VkIHNvIGhhcmQgdG8gbWluaW1pemUgYWxsIGRpc3BsYXktcmVs
YXRlZCBzdHVmZiB0byB0aGUgb25lDQo+IHBvaW50ZXIgYWJvdmUsIGFuZCBhZGRpbmcgbW9yZSBm
ZWVscyBsaWtlIGEgc21hbGwgZGVmZWF0LiBUaGlzIHN0aWNrcw0KPiBvdXQgbGlrZSBhIHNvcmUg
dGh1bWIuDQoNCk9rLiBTb3JyeSBhYm91dCB0aGF0ISBXaWxsIGxvb2sgZm9yIGFuIGFsdGVybmF0
aXZlIQ0KDQpCUg0KVmlub2QgDQoNCj4gDQo+IA0KPiBCUiwNCj4gSmFuaS4NCj4gDQo+ID4gwqAj
ZW5kaWYNCj4gPiDCoA0KPiA+IMKgCS8qKiBAZGV2Y29yZWR1bXA6IGRldmljZSBjb3JlZHVtcCAq
Lw0KPiANCg0K
