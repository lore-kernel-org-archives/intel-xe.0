Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462D2606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ab6UnhRf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0272F10E0BC;
	Wed, 30 Dec 2026 09:11:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14CBF10E44F
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 09:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798621883; x=1830157883;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=lV4XDQLQ4q7YvdFClgu/7X+fKffNywWCkeo0OwnZaQg=;
 b=Ab6UnhRfA2XKfwXqTuTyrEn1y4/hSSJ6mSaJkTlcZF1kfmnWvLCp7iDX
 2LTyPfV878MrNy/zEu6JwIpPjba6tkM5asShOFbxQrZY4Aej06Lerjiow
 V6XO+5knlgGRfdqntbPJmjIjQYsq4pR7a2P/alJEFQs9+bfZuWvveJEM0
 yL/FPWA/dWNWsuZu6T45gHX6QpFWJmyIP0rswm1SBwuhOpJU75LYlJyuT
 MZD5xhU23oCZXn0DrHgIXqujLRoMVSlYcrF1qbl0Oe2Bn4c1ZIIs5oOA0
 LIOXyEbM6yPgUxeCyGdY8Mmvkd0LGn8wBtpD5QiVUcLZyNN4hcPWWs85C A==;
X-CSE-ConnectionGUID: /eb1V1UpSSeTfo5VLEKL7Q==
X-CSE-MsgGUID: 6IzuHeodRbeBJ3Cb3lXqrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7508609"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7508609"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:09:34 -0800
X-CSE-ConnectionGUID: 4qqFEMMBTgavtBgOGHDRVg==
X-CSE-MsgGUID: tIzXOcM0QimJciiXfWg49A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="17313218"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:09:33 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:09:32 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 01:09:32 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.19) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:09:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wpdz5Spqx0bM4aBzsC9zljYG+S8MUxu2xAzBpVvzzTo7wxlNxkyOVNyBRSI+6v6zbjju0RnWtbrzxUA6AOoi5MPRv+FEmKUojdpLMhzxUOe/GyDAWyOWvf2cPKzYPrxqAbt9w9Yk2XF8Kz2hTz2QRvEuQumLtl3pItUhNjzCc8xsIrSIAYXfzgJSpWxSGlQHJo7kUSLdwBRBWqngM45htwZZHyyJYUPTsNTKEshDoYgOC4jqMnsg/yU3oKcNbjWcxqr4q1fY/0wo3TqqQpvzdW13jSKp4Th3qsT6ekQ62DpzS+2D7ac3Pm0CxUaGn2tltOUMrzdsqhsvJadSy5qs1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lV4XDQLQ4q7YvdFClgu/7X+fKffNywWCkeo0OwnZaQg=;
 b=RSRB1QKqY6D8PYbS0j2ShebYwyc2IdBzO4OOXOet+N+VoUzRGoTW7o7fccp34DYV2muSHVY9k6zzoMhszLId96tmQeNoMGfCzB+LanWHXkXICZr5oGdev8/Dbg3kjbv7Qp2tT/39O//cUzyt1xbUh6EqdOr283ibMJAv17SYIkaqMs+z8kdGmznb1J6ccsg3DJnXIdPMRC2fla78GlEKnQ5DoDCmA4wCGeddTyWy1zXoplQAjCyj5m/bBeGbmwfBEDiK2chE10na/I1Dv76bI8eRCQifer3A2/MI7GUuP6G6vrz8XK828ggthrrb0FcXxBMawz1S1cXE5U0HAAXiEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SN7PR11MB7603.namprd11.prod.outlook.com (2603:10b6:806:32b::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 09:09:22 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 09:09:22 +0000
Date: Wed, 30 Dec 2026 10:09:18 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
CC: <intel-xe@lists.freedesktop.org>, =?utf-8?Q?Micha=C5=82?= Winiarski
 <michal.winiarski@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>
Subject: Re: [RFC v3 06/11] drm/xe/pf: Add sysfs controls for VF debug error
Message-ID: <20261230090918.dfvo6tfiwa5jbucq@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-19-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229112745.3342836-19-satyanarayana.k.v.p@intel.com>
X-ClientProxiedBy: DUZPR01CA0134.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bc::9) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SN7PR11MB7603:EE_
X-MS-Office365-Filtering-Correlation-Id: ef67544e-f306-4333-2217-08df665497d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|4143699003|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: EsYg33z/UX1QnDfHs4wYO9KeDBMXOgYTe6I7ZFQ5fMfiVycQf6dHFm6P7cvTRNC1MTm4nkpwXggBW/QMYsYlXIHFgHu+FWbgeOcgLXMGXDz9Ci50HuscG9L8uEAkgTw8RcWswKeS8pwNzWeEhCcGd6op/ZySume6YjJgx1lDc8aWaQv1nOZIIT26/GzrwoBVWr+AqNRflkaCu6SUlB6XiXanTA1/LpAiotAltyrbVCpaXQ66pfpdcjqU/0mIrO/+XZ/OJ3cBoDiV/JZsHFVYw533md777W2DVGJVAz1hS8wogGbnSs9r8SwSrtkVX9RRvxtrro3K2gDLT81Gnvm6ErD0+l1a//qtZnTYuxuaGQIKGAZL646t5ve4v6kU6B08hQSJBTBntLQi+g+n0vexG2DSFc2e1sxGUiGwOnt6+K11fd4rzK8m2zFSPlN4Fr8oIr7pNAjwMo/GPZwBJXumTHxYNI+MAyTRX/UQd3sbkq3HjswvinW6xlder+qxGTx2sgHZx78YDBe+pE2VYRiselOxgce9/2/RSYWtsmHpultR1ld+T1uyULqONaOvoRTPeDoghC9V+xVzLkVMSvTIdiThh+moKpfoddz1EXLoipvP2lgstv44COnGSLl3B8ps+liCOBWGURojW6DOW8RESAV/dENAlchuGo90n/w9/zc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U2hFdUVoZ0NFMW1BZUdzYi9uNHFkYytoM0lNOGlaMEJZSVlJakZCK082SDZS?=
 =?utf-8?B?cjBwWFpFN0VjeVBzNExkZHRWU3ZhY2QvVFRwZGZ1NnlRQWxWMERZN0ZHRDRy?=
 =?utf-8?B?a2xOYmgzMVc0QlpLVU9tOUQrd0g4ZE1KUWQ5MjRjcllVSk0renVDRGJXeTBT?=
 =?utf-8?B?NHBLQThTaUVrNlZOSVA4Q0JJdGFOTjFmMjRGaDk0Q0NoQUVjS2tnbWZLTjYz?=
 =?utf-8?B?OEJYZzBqaUhtaXFwVGUwb0RFNFNqcmxrcmFNNW9xY0k4N21ycTdvZjFiOTI5?=
 =?utf-8?B?ZS9rMWp2bHRNWklHd0ozbkVGYlV4ZGJPL2hqZFdNYy81K2haK2hzMnF0eUxW?=
 =?utf-8?B?eGFGNlBxUGxLblV6aVBYaHNhUXg1cDZVWWxJaEhMejg0QkdCaDZkdlRFSkUr?=
 =?utf-8?B?UnpGeDAxdkphaWVHeEFSNTgzbUpjTXBpL2crU0tGRUxIenJwcEltaVYvN0Mz?=
 =?utf-8?B?dytZdjJDcEV0ZHhJMkhUYzlTcUYrSi82eUNvM0RpazlqRHdtQng3MW9qVkt6?=
 =?utf-8?B?L240d0d2NUJnanBndVAyNGJvSnh3UnZuT0hBT0gyUmtYNVdlM0xSZ2pRM09P?=
 =?utf-8?B?MTBqR2w4clB3QVRXWWloaURoMjE5U0hNTE44Wld4L2cvZkE0WUlrRFdtaHIy?=
 =?utf-8?B?L3pkZkN6SFdma3hydytpTXgxYWhpZGtyb0lxQVc4alQ5NkZDaHpmTjJqVC9G?=
 =?utf-8?B?ZUFBclRvSFhKMXhDM3A3YXVBekZ3MDVqNVhSSjU5Rkc4N0h3Sk43S1JSdGhu?=
 =?utf-8?B?TG9PRndwSjJTb2RuTkNDRk45N3pMSGl6c3hkdHRUcVFqaEpKR0hLeHEwWERG?=
 =?utf-8?B?V2dKZmw0ZFFydGNmSElJYmxmTlAwdVZqdENrbjJ5MjNRbnZKNndwTmNIM3Fs?=
 =?utf-8?B?bDVDVFNVc3FsSGlYVEZjQzk5TXBoaUNkV0IrREVtSnhqWW9IeWpFcjhSOVZ2?=
 =?utf-8?B?eDY0NVROdldaTWF3dE1CZW9LOWtISEl2cTllWXRJUW11NGRnWG5idzhORGRW?=
 =?utf-8?B?Uk1tbEhGU0RmaGw4UG1QbHdJMEkrUkVSTWZ2QjUwOENkRlJ6NVhvdklMZVNE?=
 =?utf-8?B?OWVGVTRMeWd6bHM0K1VGbTc0cUFTZUNFQ1Z6cUQ1THA0R3FDNFNNamVXTito?=
 =?utf-8?B?OHJCUTErYk9GU2FITnVoRG1meU5FTXZ6Vk9mVzBTMXlkSlZQT3o1ekNFNHpq?=
 =?utf-8?B?WmNwUjVEZDNJVjhEUTFGdGdabUdpYWp5cHFmejNXd29IdzNucEptS1ZkTEtG?=
 =?utf-8?B?aFVLUFgrc05sSmZtK1h3V0dvcUltRURTdzVLaVFURENpbUlkNk9mNmFSODdn?=
 =?utf-8?B?U085TVJnZkE3Y1h3VG5yS0pDZlRvQmlsNlRrZDlIYlpSQUxLRCtzWlpRTXU0?=
 =?utf-8?B?bmo3MnBGMjV6MUNMQS9ZbC82ZVJKNUFVSW5ZVGY2Y0pvYjQ0L2VDUW8vdXk5?=
 =?utf-8?B?THVkdW9EWlJ4OE5qTHhmeXBPREh2ZExtZjlvbXlvYU1JdFNvUGJzZFRqTlZR?=
 =?utf-8?B?RTRIWWFlUHJZdElxVTQweGRWZGpqbUxQcjRpYnhjaFRhNnhMMCtFVHovSEZm?=
 =?utf-8?B?WWl2ZTVKMlR4MXJZeFlVSFdRbXFTK04wU3AySlVNVWlmTkVuY284ek1Namda?=
 =?utf-8?B?dUtOUVExVzFUKyt5cldGSFV2NVFCajRzOFBVSk9RSllKVzFHZm85WXF5aWlO?=
 =?utf-8?B?RVFYdHEvUkdPR3l5UFV5LzVzWHQrdzMzRUNrVzhldlI4NFJHbDJTTmp2ZzZ6?=
 =?utf-8?B?OGlBRFNVWHV4QkhmSVpOOTBGZVFQSHpXR3RQQkNCbFdJNS9HUDRQNTk3KzVE?=
 =?utf-8?B?Wk0vOWxOamtTN20yeGVoUTlQYWhycXl5ODgxb3JMZGpNeEVKd2gyQkJJVTBu?=
 =?utf-8?B?dXlYOXlMVUhkN2Z1bGtXZTFwQThENll4dDlFMGdTMjhoS2ZKK1kyWllIWlRB?=
 =?utf-8?B?Z1B2U3lLeG5xNWNCdWI1S3lDMGtIY0Q1L0Z0d3p0RHZHcThhczVVRHFHNDBw?=
 =?utf-8?B?SVRqRFpxTFA4a0xObk5nU3dwQko4RUpVZ3RjWGtOaWdDL2FGUUhIQmJSbHFS?=
 =?utf-8?B?dGNXcS9NazdpZ3pSRGVkMUpLTUhQZnBnRndPY0FIdndHUVBFeUFGTzFVZTRE?=
 =?utf-8?B?TFJtbE11and2N1lobHgxV2dDUi93TmVvYm5PblBNd2VaeisxS2dSQU1zQ3Fm?=
 =?utf-8?B?TWFVZWhCclVCcHFmVnY1Zi9STkxaRVczQ0JrbnNiaUE2bTlRQWk0YVV1aHRS?=
 =?utf-8?B?S2M4U1I4d0Izc0QzZUhIU1poUlRRbEZyUmtQT3ZJSWVDNnZvS1l1bzJDYkxU?=
 =?utf-8?B?WlFDRHR4R1R5eFlpR09hekpkM0d2bWJjb3JWNU9yalB0TVNDZnB1Mkp6Y1FU?=
 =?utf-8?Q?3wXDPEFpm/CnH0fA=3D?=
X-Exchange-RoutingPolicyChecked: nm8ppeiIucCjnttf5GwTsuQIX7cy8zBIOZG4SI312o1FNxRiJ/ERWv4RFd+AR6IKq68O1ChTXNAwnPKybNoR8ajVcUqTjmPNg7vqQZYeXWJKQU9RwEgWUXTWNjQ9wFKXLZ6OZ4QoxG9sUv3V0n8TpwF8qWAIKxXycodhJ6IAr7LSH13inMnNK4cl80pU1iNB8M3TWs7THYZMuitOs4EbquzjwjaC29MgGf15o2TmAE2xciz7j9MEopVKQHWVfbQj8SkwRj6NFkjseRY3BNbvViXLu/K3r2d4FvhNvrwufrqDBPfS54ln4e7aMynQhVL8FVKvtj5GlxHFjZbeV0rwAQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ef67544e-f306-4333-2217-08df665497d8
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:09:22.2734 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tT8khbEURSqUgeMxqG6TyY274SgdZYMp+pxuBENxQ5+eCoxkxscP27Cx7HUGYmJo5cNiWc4PM3MkKRFCtnIrgZ2LVSfMQxiQDQz4goG1aRs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7603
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

Satyanarayana K V P <satyanarayana.k.v.p@intel.com> wrote on wto [2026-gru-29 16:57:52 +0530]:
> Allow PF administrators to enable or disable debug error state capture
> for individual VFs or all VFs through sriov_admin sysfs.
> 
> The VF debug error state capture can be configured with
> echo <0/1> | sudo tee
> /sys/class/drm/<card>/device/sriov_admin/<vf>/profile/error_capture
> 
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> ---
> V2 -> V3:
> - Fixed review comments (Daniele, Sashiko).
> - Squashed 2 commits.
> 
> V1 -> V2:
> - New commit (Daniele).
> ---
>  .../ABI/testing/sysfs-driver-intel-xe-sriov   | 29 ++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 77 ++++++++++++++-
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |  3 +
>  .../gpu/drm/xe/xe_gt_sriov_pf_config_types.h  |  5 +
>  drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 93 +++++++++++++++++++
>  drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |  6 ++
>  drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c        | 14 +++
>  7 files changed, 226 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> index 6a5430d411d0..43568d68f2cc 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> @@ -194,6 +194,35 @@ Description:
>  		log access.
>  
>  
> +What:		/sys/bus/pci/drivers/xe/.../sriov_admin/.bulk_profile/error_capture
> +What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/profile/error_capture
> +Date:		January 2027
> +KernelVersion:	7.5
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:
> +		These attributes control whether a VF can access its own GuC debug
> +		state capture. They are visible only when all GTs support VF engine
> +		error capture.
> +
> +		profile/error_capture: (RW) unsigned integer
> +			Enable or disable capture for this VF. Reads return 0 or 1,
> +			or fail with -EUCLEAN if the GTs disagree. Non-zero inputs are
> +			treated as enable. This attribute is not available for the PF.
> +
> +		.bulk_profile/error_capture: (WO) unsigned integer
> +			Enable or disable capture for all VFs. Non-zero inputs are
> +			treated as enable.
> +
> +		Writes accept unsigned integer values and may fail with:
> +			-EACCES if VFs are already running,
> +			-EINVAL if the value is malformed,
> +			-EIO if FW refuses the change.
> +
> +		If a write fails, changes already applied to other GTs or VFs
> +		are not rolled back. Releasing the VF configuration disables
> +		engine error capture.
> +
> +
>  What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/stop
>  Date:		October 2025
>  KernelVersion:	6.19
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> index bf9273bde93c..e85677c36ca6 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -375,6 +375,11 @@ static u32 encode_config(struct xe_gt *gt, u32 *cfg, const struct xe_gt_sriov_co
>  			cfg[n++] = PREP_GUC_KLV_TAG(VF_CFG_GUC_LOG_ENABLE);
>  			cfg[n++] = 1;
>  		}
> +
> +		if (config->engine_error_capture) {
> +			cfg[n++] = PREP_GUC_KLV_TAG(VF_CFG_DEBUG_STATE_CAPTURE_ENABLE);
> +			cfg[n++] = 1;
> +		}
>  	}
>  
>  	return n;
> @@ -2950,6 +2955,67 @@ static void pf_reset_debug_log(struct xe_gt *gt, unsigned int vfid)
>  	pf_pick_vf_config(gt, vfid)->debug_log = false;
>  }
>  
> +/**
> + * xe_gt_sriov_pf_config_set_error_capture_locked - Set GuC debug state
> + * capture for a VF.
> + * @gt: the PF GT, with the master mutex held
> + * @vfid: the VF identifier (not PFID)
> + * @enable: whether to enable capture
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_config_set_error_capture_locked(struct xe_gt *gt,
> +						   unsigned int vfid, bool enable)
> +{
> +	struct xe_gt_sriov_config *config = pf_pick_vf_config(gt, vfid);
> +	struct xe_device *xe = gt_to_xe(gt);
> +	int err;
> +
> +	xe_gt_assert(gt, IS_SRIOV_PF(xe));
> +
> +	if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +		return -EOPNOTSUPP;
> +
> +	if (xe_sriov_pf_num_vfs(xe)) {
> +		xe_gt_sriov_err(gt,
> +				"VFs are already running. So, error capture can't be %s\n",
> +				str_enabled_disabled(enable));
> +		return -EACCES;
> +	}
> +
> +	err = pf_push_vf_cfg_u32(gt, vfid,
> +				 GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY,
> +				 enable);
> +	if (!err) {
> +		config->engine_error_capture = enable;
> +		xe_gt_sriov_notice(gt, "VF%u: engine error state capture %s\n", vfid,
> +				   str_enabled_disabled(enable));
> +	} else {
> +		xe_gt_sriov_err(gt, "VF%u: Failed to %s engine error state capture\n", vfid,
> +				str_enable_disable(enable));
> +	}
> +
> +	return err;
> +}
> +
> +/**
> + * xe_gt_sriov_pf_config_get_error_capture_locked - Get provisioned GuC
> + * debug state capture.
> + * @gt: the PF GT, with the master mutex held
> + * @vfid: the VF identifier (not PFID)
> + *
> + * Return: true if capture is enabled for this VF on this GT.
> + */
> +bool xe_gt_sriov_pf_config_get_error_capture_locked(struct xe_gt *gt, unsigned int vfid)
> +{
> +	return pf_pick_vf_config(gt, vfid)->engine_error_capture;
> +}
> +
> +static void pf_reset_engine_error_capture(struct xe_gt *gt, unsigned int vfid)
> +{
> +	pf_pick_vf_config(gt, vfid)->engine_error_capture = false;
> +}
> +
>  static int pf_provision_threshold(struct xe_gt *gt, unsigned int vfid,
>  				  enum xe_guc_klv_threshold_index index, u32 value)
>  {
> @@ -3058,6 +3124,7 @@ static void pf_release_vf_config(struct xe_gt *gt, unsigned int vfid)
>  	pf_reset_config_sched(gt, config);
>  	pf_reset_config_thresholds(gt, config);
>  	pf_reset_debug_log(gt, vfid);
> +	pf_reset_engine_error_capture(gt, vfid);
>  }
>  
>  /**
> @@ -3247,7 +3314,8 @@ static int pf_validate_vf_config(struct xe_gt *gt, unsigned int vfid)
>  
>  	/* also check optional EQ/PT/PRIO */
>  	valid_any = valid_any || pf_non_default_sched(gt, vfid) ||
> -		xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid);
> +		xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid) ||
> +		xe_gt_sriov_pf_config_get_error_capture_locked(gt, vfid);
>  
>  	return valid_all ? 0 : valid_any ? -ENOKEY : -ENODATA;
>  }
> @@ -3354,6 +3422,13 @@ static int pf_restore_vf_config_klv(struct xe_gt *gt, unsigned int vfid,
>  			return -EKEYREJECTED;
>  		return xe_gt_sriov_pf_config_set_debug_log_locked(gt, vfid, value[0]);
>  
> +	case GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY:
> +		if (len != GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_LEN || value[0] > 1)
> +			return -EBADMSG;
> +		if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +			return -EKEYREJECTED;
> +		return xe_gt_sriov_pf_config_set_error_capture_locked(gt, vfid, value[0]);
> +
>  	/* auto-generate case statements */
>  #define define_threshold_key_to_provision_case(TAG, NAME, VER...)			\
>  	case MAKE_GUC_KLV_VF_CFG_THRESHOLD_KEY(TAG):					\
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> index c037aaf79531..4aec86bdfd5c 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> @@ -90,6 +90,9 @@ int xe_gt_sriov_pf_config_set_sched_priority_locked(struct xe_gt *gt, unsigned i
>  
>  int xe_gt_sriov_pf_config_set_debug_log_locked(struct xe_gt *gt, unsigned int vfid, bool enable);
>  bool xe_gt_sriov_pf_config_get_debug_log_locked(struct xe_gt *gt, unsigned int vfid);
> +int xe_gt_sriov_pf_config_set_error_capture_locked(struct xe_gt *gt,
> +						   unsigned int vfid, bool enable);
> +bool xe_gt_sriov_pf_config_get_error_capture_locked(struct xe_gt *gt, unsigned int vfid);
>  
>  void xe_gt_sriov_pf_config_force_sched_priority_locked(struct xe_gt *gt, u32 priority);
>  
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> index 642a37d52084..383eaea99654 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> @@ -40,6 +40,11 @@ struct xe_gt_sriov_config {
>  	u32 thresholds[XE_GUC_KLV_NUM_THRESHOLDS];
>  	/** @debug_log: Whether GuC log access is enabled for this VF. */
>  	bool debug_log;
> +	/**
> +	 * @engine_error_capture: Whether GuC debug state capture
> +	 * is enabled for this VF.
> +	 */
> +	bool engine_error_capture;
>  };
>  
>  /**
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> index 90c38f8a2615..43ac5fce3b3d 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> @@ -978,3 +978,96 @@ int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe,
>  
>  	return count ? 0 : -ENODATA;
>  }
> +
> +static int pf_apply_vf_error_capture(struct xe_device *xe,
> +				     unsigned int vfid, bool enable)
> +{
> +	struct xe_gt *gt;
> +	unsigned int id;
> +	int result = 0;
> +
> +	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> +
> +	for_each_gt(gt, xe, id) {
> +		int err = xe_gt_sriov_pf_config_set_error_capture_locked(gt, vfid, enable);
> +
> +		result = result ?: err;
> +	}
> +
> +	return result;
> +}
> +
> +/**
> + * xe_sriov_pf_provision_bulk_apply_error_capture() - Set GuC debug state
> + * capture for all VFs.
> + * @xe: the PF device
> + * @enable: whether to enable capture
> + *
> + * Return: 0 on success or the first error, without rolling back earlier
> + * changes.
> + */
> +int xe_sriov_pf_provision_bulk_apply_error_capture(struct xe_device *xe,
> +						   u32 enable)
> +{
> +	unsigned int totalvfs = xe_sriov_pf_get_totalvfs(xe);
> +	unsigned int n;
> +	int err;
> +
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	for (n = 1; n <= totalvfs; n++) {
> +		err = pf_apply_vf_error_capture(xe, VFID(n), !!enable);
> +		if (err)
> +			return err;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * xe_sriov_pf_provision_apply_vf_error_capture() - Set a VF's debug state
> + * capture on all GTs.
> + * @xe: the PF device
> + * @vfid: the VF identifier (not PFID)
> + * @enable: whether to enable capture
> + *
> + * Return: 0 on success or the first GT error.
> + */
> +int xe_sriov_pf_provision_apply_vf_error_capture(struct xe_device *xe,
> +						 unsigned int vfid, u32 enable)
> +{

nit: missing xe_assert(xe, IS_SRIOV_PF(xe)), same in the query function,
also missing info about PF only in doc.

Thanks,
Piotr

> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	return pf_apply_vf_error_capture(xe, vfid, !!enable);
> +}
> +
> +/**
> + * xe_sriov_pf_provision_query_vf_error_capture() - Query a VF's provisioned
> + * debug state capture.
> + * @xe: the PF device
> + * @vfid: the VF identifier (not PFID)
> + * @enable: returns the setting shared by all GTs
> + *
> + * Return: 0 on success, -EUCLEAN if GTs disagree, or -ENODATA if there are
> + * no GTs.
> + */
> +int xe_sriov_pf_provision_query_vf_error_capture(struct xe_device *xe,
> +						 unsigned int vfid, u32 *enable)
> +{
> +	struct xe_gt *gt;
> +	unsigned int id;
> +	int count = 0;
> +
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	for_each_gt(gt, xe, id) {
> +		bool value = xe_gt_sriov_pf_config_get_error_capture_locked(gt, vfid);
> +
> +		if (!count++)
> +			*enable = value;
> +		else if (value != *enable)
> +			return pf_report_unclean(gt, vfid, "debug error capture", value, *enable);
> +	}
> +
> +	return count ? 0 : -ENODATA;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> index 8e08c02caba3..36b0c6a12f8b 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> @@ -40,6 +40,12 @@ int xe_sriov_pf_provision_bulk_apply_debug_log(struct xe_device *xe, u32 enable)
>  int xe_sriov_pf_provision_apply_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 enable);
>  int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 *enable);
>  
> +int xe_sriov_pf_provision_bulk_apply_error_capture(struct xe_device *xe, u32 enable);
> +int xe_sriov_pf_provision_apply_vf_error_capture(struct xe_device *xe, unsigned int vfid,
> +						 u32 enable);
> +int xe_sriov_pf_provision_query_vf_error_capture(struct xe_device *xe, unsigned int vfid,
> +						 u32 *enable);
> +
>  /**
>   * xe_sriov_pf_provision_set_custom_mode() - Change VFs provision mode to custom.
>   * @xe: the PF &xe_device
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> index 9494a5547907..65652f839962 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> @@ -44,6 +44,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
>   * ├── sriov_admin/
>   *     ├── ...
>   *     ├── .bulk_profile
> + *     │   ├── error_capture
>   *     │   ├── exec_quantum_ms
>   *     │   ├── preempt_timeout_us
>   *     │   ├── sched_priority
> @@ -61,6 +62,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
>   *     │   ├── device -> ../../../BDF.1
>   *     │   ├── stop
>   *     │   └── profile
> + *     │       ├── error_capture
>   *     │       ├── exec_quantum_ms
>   *     │       ├── preempt_timeout_us
>   *     │       ├── sched_priority
> @@ -140,6 +142,7 @@ DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(exec_quantum_ms, eq, u32);
>  DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(preempt_timeout_us, pt, u32);
>  DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vram_quota, vram, u64);
>  DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vf_debug_log, debug_log, u32);
> +DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(error_capture, error_capture, u32);
>  
>  static const char * const sched_priority_names[] = {
>  	[GUC_SCHED_PRIORITY_LOW] = "low",
> @@ -206,6 +209,7 @@ static struct attribute *bulk_profile_dev_attrs[] = {
>  	&xe_sriov_dev_attr_sched_priority.attr,
>  	&xe_sriov_dev_attr_vram_quota.attr,
>  	&xe_sriov_dev_attr_vf_debug_log.attr,
> +	&xe_sriov_dev_attr_error_capture.attr,
>  	NULL
>  };
>  
> @@ -222,6 +226,10 @@ static umode_t profile_dev_attr_is_visible(struct kobject *kobj,
>  	    !vf_debug_log_supported(vkobj->xe))
>  		return 0;
>  
> +	if (attr == &xe_sriov_dev_attr_error_capture.attr &&
> +	    !vf_debug_log_supported(vkobj->xe))
> +		return 0;
> +
>  	return attr->mode;
>  }
>  
> @@ -272,6 +280,7 @@ DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(exec_quantum_ms, eq, u32, "%u\n");
>  DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(preempt_timeout_us, pt, u32, "%u\n");
>  DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vram_quota, vram, u64, "%llu\n");
>  DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vf_debug_log, debug_log, u32, "%u\n");
> +DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(error_capture, error_capture, u32, "%u\n");
>  
>  static ssize_t xe_sriov_vf_attr_sched_priority_show(struct xe_device *xe, unsigned int vfid,
>  						    char *buf)
> @@ -320,6 +329,7 @@ static struct attribute *profile_vf_attrs[] = {
>  	&xe_sriov_vf_attr_sched_priority.attr,
>  	&xe_sriov_vf_attr_vram_quota.attr,
>  	&xe_sriov_vf_attr_vf_debug_log.attr,
> +	&xe_sriov_vf_attr_error_capture.attr,
>  	NULL
>  };
>  
> @@ -343,6 +353,10 @@ static umode_t profile_vf_attr_is_visible(struct kobject *kobj,
>  	    (vkobj->vfid == PFID || !vf_debug_log_supported(vkobj->xe)))
>  		return 0;
>  
> +	if (attr == &xe_sriov_vf_attr_error_capture.attr &&
> +	    (vkobj->vfid == PFID || !vf_debug_log_supported(vkobj->xe)))
> +		return 0;
> +
>  	return attr->mode;
>  }
>  
> -- 
> 2.53.0
> 

-- 
