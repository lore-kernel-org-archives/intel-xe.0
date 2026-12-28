Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D929E606A683
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 10:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hZQhijCq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9573010EDC4;
	Mon, 28 Dec 2026 10:51:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9A5410EDC4
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 10:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798455088; x=1829991088;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=hMoJwX1Zbs45qroK3rxUcInoF4GZ6gNZlVGdPvvClKc=;
 b=hZQhijCqnDACUADXrbJDmUiLINrsXXisgdg2vg3/0wsUIYL7xd8Uhw4T
 VaY5eUvB/AT2N/JQp9BXxNSltu2heXiAM3+VScb/6DRPgxDYHlWRtg6A/
 EBxkHzakEWxJtWjvGiQ3lRPE+E4BslYM4FVwnSIwHF3PxrHLHlIl2DUZb
 BAmHKkmm96X7trvmnMYistde+n9okS0wKmV3OTnlVLdUTgAYMbjN3Dnd0
 9z5i6CBOuvaG1g+nSCYXZ714Vf9ZyuuUE7H0POlby/amPQnKT31fP+fLy
 j8Tmpl3GyMfO4I4JNUhA/9PTCmaskRhNgVE7SmIDFyIbnxqpBdYatfA1Q g==;
X-CSE-ConnectionGUID: 4LtNwXmYR96uxvVhNRribw==
X-CSE-MsgGUID: aIFw1/4NSZePBs63JeCBMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7278284"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7278284"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 02:51:27 -0800
X-CSE-ConnectionGUID: P6miFS6IRomel0rHMyibfA==
X-CSE-MsgGUID: fWaOphDgQ12NEcKCAJvLvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20290783"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 02:51:27 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 02:51:26 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 02:51:26 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.45) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 02:51:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A/76bdpUSSpF5ljAJJ4sQ0N5qjIOPx9vjbRr2PZIu9WT9utm4Kz33OwkNsVgVkKNEDtHJ1FoKsqCjoUMEz6g1yRwleJlcNYTp81NRSkaiulVdCP/3hP5dqCyZA1i8cfJkO9w00VJOOOQEqWKgtsFm0/oErjJMBlvDaJM7WhQG7/JT9VJuPGDKe7+NMQgRTixQAaWYX4RN34icysTU5l/gbcH/1IYnj2E6QOp28fSpma+UdlB2W8wGWRYkfXm6fkqCPFMUUbBCuTKCT93mxMXOm8lTkKpr+IfUU3DQf/YkEhSiVU2jawDUetpcsDNmCzhz4Sdq5DxDUTUIsJ5jmH61g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hMoJwX1Zbs45qroK3rxUcInoF4GZ6gNZlVGdPvvClKc=;
 b=m2tOG7gitvUZBzb3AlqXXxQD0uzusVmU1HdHsKFyo6XNyvxUUmuzC+byVkfD+LRr5EMCNFeuYtmP5WveClWwcBJtFus4WxftozOP+KmIj0m9tvYI5rZfj9fxwo9ncGN10frYd7esH8CiIvLWL3AOSrHJJFxEmmRfqiUYF/G28j4hBpUZQ8IOS6e4k044cM9TaOQkM3Ph2HExg5UjDAh7Sto613YxPRtV2e49aEnBahyVkynYBx48MAuKF/+9eiiK7qvtdWiaA5pdBozKC141YuUWAWOiW8ALY7XiJHEgX2cID/dV7/swmB9FVWnin6iQoLiXygZQCXxaWT8sfBOlsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ5PPFD25B21260.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::856) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:51:19 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 10:51:19 +0000
Date: Mon, 28 Dec 2026 11:51:15 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Matthew Brost <matthew.brost@intel.com>
Subject: Re: [PATCH v6 2/8] drm/xe: Define zoned VRAM manager types
Message-ID: <20261228105115.5nxs2va5r55jy6e6@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
 <20261208120838.1094716-3-piotr.piorkowski@intel.com>
 <96d5a613-00ac-4490-bd48-f9626f57af45@intel.com>
 <b02eb270-24a4-4e9d-8c98-75e08d6ce959@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b02eb270-24a4-4e9d-8c98-75e08d6ce959@intel.com>
X-ClientProxiedBy: LO4P123CA0269.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:194::22) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ5PPFD25B21260:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b176f7c-8b4b-44be-76c6-08df64d080dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|10067099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261009223027099003|6133799003|11063799006|5023799004|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: uEAAsciCFR5qePLhL2/mbse5zW3cn2LKdDiRMrFIk6BCWX/40J4ziluE7M4ZFkmte+GiuRo4lFylpKS0ePWSTQGxsOjXO7bLoj7pU2qdk5VFkMcgSuMkyqm0JE+PTTyL1XtTzRmrjl9b/ZvPXULb2KJzDWPQb14LIeABcp4lwgxjfiPQ+9IBA+yiNi5aKde3xiyYYjiUAp3QxeOZt//rxIe2aIGv7w1Hsbd+TipEN28uknVVfYDA0EzE6juMSAxicH0/iD7uO/d+u8pSqsfbeLoGIJPihMVdwGufsyFM14/8ub4jf621x7P2K5R0+wLBgvFAU0T7oMMMgzL9HqCUajU/sRWdxJuDyLgUuPr3eOwQQ6ACJLxb5E3C62fXEHZi39TJgi0rwh63/284cYroz8RZvFWiOYcQR9pLnIM7+0zjD034QiZ+7x68gFHoHEFZE/EORraIpxitZbGVCiSlBtzk8i7kRNbp8EPc4Aslkk30eKFnz4vvcz/hamj3zP/L5gz4PEiH/qR/969Ucta4yd1/xO3riPWfDMx5vpVrjJdDa1+3M2my4MZhUCaJ8lpFdG7d1B+q2PX49k6kkYy9EgLWHDqB4kpH+EKHfsSrY6MUVUzzn5KuCWZ98LD8dnPHJKlT/LRilM2bNyQ97plMWOMeRUibklzKE4BcWr61Dq0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(5023799004)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UmtmbCtHdTlFSXdlOWswQWNmckNabjBzSm9mYWlmaGV3WWNJOVJwODg0MWhN?=
 =?utf-8?B?ajY4dmEvaisvN1lsNU5qZmlxaGtNWWpibEN0b0xQa1NieCtYQTd4c29STlF4?=
 =?utf-8?B?anBxd09ROE1CSWpnWFJTa1ZtcnNQUWJPMDdHMmhwZ2NESk5mKy9vcS9OelR0?=
 =?utf-8?B?SnFaZ1BheXdWYWx6bEdtWlZhblIrVFdWRFJuZnV4MnBackhSOGdqMjhFWS9R?=
 =?utf-8?B?M1RQOGFFUldzTVRnWDhEOHNuNlk3R0kxUk9xMGgwVnlKdHE0VjBlay9QRkZO?=
 =?utf-8?B?K25rRE80Q0h6MnRjdnB5bkoxWTA5czZnRDFVdm1xQWZPei9HQzNuQVNxVzI4?=
 =?utf-8?B?U3M4WFFPOGRJd1BuRjVrby8xUnh1OGRsc0Z4TmtkY3d4Zm5WZjdyakZGcmpF?=
 =?utf-8?B?QlZBT2dmbjgyWU5SdDVQZTJncmIyR0JDRjVhUGtFNVpsYUxRMFNaNkVxckly?=
 =?utf-8?B?Y2dzc051YUhXdzZNdzZrRnVMNDNwQlNYVTZpVXdhMEwxWVRrdUdCODJuejdj?=
 =?utf-8?B?Yy9tVmtmQnpaU1dQclJ2WnlmcmtJd2Zoa0Fqa2lIRVdMWHd3ZGJtazUrUUk4?=
 =?utf-8?B?YmFOaTJVb2k3TVErSEVrbFplTVhDTk56azdzN0Y3K3ZIcStEdzFSSFNiM0Mw?=
 =?utf-8?B?N0ZNMkFPYU5YU1RCcnhZdWJ4RDIwazFRblBoOERjNW9MYk5aQUg3U3dTZWNa?=
 =?utf-8?B?UjBsNXpxeWRZZmg0MGRoYXN6ay9RMFNNdDlKQWJpV1BMWGRTUllrOGN6S3U4?=
 =?utf-8?B?TyszeEJEbGEvQzg5SGVRNHF5QXMwY2lHZWp5dFZST2lJVDVKNW9jd2F4TUUw?=
 =?utf-8?B?b0o5NkcwUFhQSnZvSVhHMTEySXd3U2ZlN1ZHK1E3blpQRnJHT0lQNE1tTEt4?=
 =?utf-8?B?dXF5R1lnYVJiQVVsdDJMc1hXUy9Oamh6SzYwcE1MYVBYRnBZVjEzNUNuYnBa?=
 =?utf-8?B?OWdOSWpBVlQ2UDlVSVIxcC9SOUcrS29yZzJEL2Z0Y0pFM1doQkZTSGRhWmFi?=
 =?utf-8?B?RjdPbGwvcU9UMmFPVk5SRjArTlZ0dVdlQ2h6dUcxT0NENTVmSTFJUURqT0k3?=
 =?utf-8?B?Y3NTdjdzQ1VtemJ1eXRNUnBCUkFKcnNUc3JjQmFkK0hGMXoyL3ZqTVRqMWZY?=
 =?utf-8?B?V1dPL05sS3JWS1JPOFc2Y09CSXg5ak8rVklPRldnRmRPVFN3aGt2QmEvWmVQ?=
 =?utf-8?B?cUh3ak9ZYUhHVFdWQ2FIeSsxYWMvV0xzMko5MjVUYzJRQStpL2NFMDhNcUJq?=
 =?utf-8?B?SStYZHJMYWRjNEV2NEJKbUwyYmNDeHEzTm5EWGI2NEp0ZVJBSXRaK0pLWFNp?=
 =?utf-8?B?N2IyZEtxaHpYa21NWDFnclpuWDhWVG1xeEhMLyt5cFliM1Y3dzFhVld3T2dU?=
 =?utf-8?B?S0hpb3lhUVo2U3A3NExoTE9sYjhVdjhsR2hxbzNsMnZGd2RTemgyUnN6bUZu?=
 =?utf-8?B?TC9WRDBPTHhVT1BCY2h1YWY1RDNFM05iVGpPSDhPVm01amVMcjd1WUlzcUxG?=
 =?utf-8?B?azRWeG02Vmd6aUhGWmlMeDFkZjdLbElCdXdQT3hmNXZONGZ6QytkRlNkSldD?=
 =?utf-8?B?dTlaWUlSNis5L0NMbmxCOWNKbm5kbXN5cHk5dHFLems5RmIxckE2MzFpR1Q0?=
 =?utf-8?B?bTRJT2V5NnNBREpJWW53U2MwcWxWeW16MkJhRDIxaUQ0dkd0dmNNNERkRlRL?=
 =?utf-8?B?bnJ5UGZXNStTZWtGS0Jxa0ZMZVU3ZFJOMy8waDdROGtwZ01DSW1NMU5VYXY4?=
 =?utf-8?B?VHlIcCtrcG5qVWcvZEFLNGRtQmxRZnloMnZhRUtCck5NekJpK0ViMGU1ZUtN?=
 =?utf-8?B?R3FvREZxZndqWkIydC9Sd1FENzBiVitBRVpHdjBuVEFmc0lGT0xsa0htL0lm?=
 =?utf-8?B?VTR5QWhvWjB0aUt5RStlWFRlYktXeUlWbXlLd0tleUgrUXB3M2pKWnVBRDFB?=
 =?utf-8?B?R0QzMURpellHakFlTDl1dHM1WEdnVkJabllVeTcvYTFMKzdSS0E4dnVRMFcr?=
 =?utf-8?B?UzBqTjZXWkQ3c3BlWEZNZ3JSM0hvTXNhOXBQbmJNb3VRRVRCMURBdVc4NElD?=
 =?utf-8?B?cnlSRS80K2U1L1NHUlYxMFVCTjJWVi9ma2RFTEhuQk5JTFlmZmZ5dUs0bnht?=
 =?utf-8?B?V1RaSE94MEduSy83YlFXSHU2d0trR3ZzNUg3VVRvSWk3a0hDdDJ1Z3ZORWtU?=
 =?utf-8?B?Qnd4T3RxUGoybkdpdkpERlBzaWhWaVNHRDVIa1lUanVNU1VWWWNMSFJhQUh5?=
 =?utf-8?B?SUliM2NKUDE1WnNiMXFsQlZNeWQ2c1A2NDRncHpGRnZBbEJIbFF6Y25jcjhO?=
 =?utf-8?B?YVo2OWQ1Smg0ektlaFQ4N1luYWUvRFFteHpYZndmVjNVM083d0VhakVXVVhs?=
 =?utf-8?Q?DaaQfcrm2Obv28R4=3D?=
X-Exchange-RoutingPolicyChecked: CGyKVkShDa0CYfi+XJ3VTWAxwgT9SbFLSAWzn04MlHNbYjSGn5MpFDF8TGErXfcfI3RET+ArpqGj9m1wMcwNaHO7ZVRJvPRAAlwyTcNW0K594nu4XMG0HJzaU2Ni8WqHdKlFHRqJnXLBXPYotMaliNoGqgdYTJBwhuADm7FTTB7ZNAql5gdCMuFHGlKNX/doC1kLCHxiucTKQ7iozwzWhoIPepRL1a+yAvbRRDpbT6tOWJZ35IOX4HaXmP1CaaDynUNfAYv0lL6DUGNkROlG+Z4VI2p6fvKgAm9NOPzK7fF10inOV+czRvFKqwr7yKr66wHrZiagGSa39QkGIHIJFQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b176f7c-8b4b-44be-76c6-08df64d080dc
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:51:18.9390 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qOaBX4VZNAuEm5kUgvX56ocRKgaiN4uanCD5KLQesTkN8KJtOeDgDLIhQZ8W8z1IYDD3NDA1nIYfDpZDX9CAuH+rwUnhzuzsbTH81k+KOq4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFD25B21260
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Matthew Auld <matthew.auld@intel.com> wrote on wto [2026-gru-08 17:57:31 +0000]:
> On 08/12/2026 16:51, Matthew Auld wrote:
> > On 08/12/2026 12:08, Piórkowski, Piotr wrote:
> > > From: Piotr Piórkowski <piotr.piorkowski@intel.com>
> > > 
> > > We want to reserve a fixed part of a tile's VRAM for a dedicated use,
> > > e.g. kernel-only BOs. Doing that with fpfn/lpfn on every allocation
> > > would push all VRAM allocations through GPU_BUDDY_RANGE_ALLOCATION, even
> > > though the split is static and known at probe time.
> > > 
> > > Add struct xe_ttm_vram_mgr_zone so that one xe_ttm_vram_mgr can divide
> > > its region into up to XE_TTM_VRAM_MGR_MAX_ZONES non-overlapping zones,
> > > each with its own buddy allocator and CPU visible usage counter. Buddy
> > > offsets become zone relative, so xe_ttm_vram_mgr_resource and
> > > xe_ttm_vram_offline_resource now record the zone their blocks belong to,
> > > and zone offsets must be aligned to XE_TTM_VRAM_MGR_ZONE_ALIGN.
> > > 
> > > No functional change, nothing uses the new types yet.
> > > 
> > > v5:
> > >   - Rename partitions to zones (Matthew Auld).
> > >   - Keep the zone offset and size in the zone and drop the pool pointer.
> > > 
> > > v6:
> > >   - Document that zones with an offset not aligned to 1G can't use 1G
> > >     pages, which is why new zones are carved out of the top of the region
> > >     unless on small BAR (Sashiko).
> > > 
> > > Suggested-by: Matthew Brost <matthew.brost@intel.com>
> > > Cc: Matthew Auld <matthew.auld@intel.com>
> > > Cc: Matthew Brost <matthew.brost@intel.com>
> > > Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> > > ---
> > >   drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h | 52 ++++++++++++++++++++++
> > >   1 file changed, 52 insertions(+)
> > > 
> > > diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
> > > b/drivers/gpu/ drm/xe/xe_ttm_vram_mgr_types.h
> > > index 0a6d8f8c2aa83..ba2f87b805423 100644
> > > --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
> > > +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
> > > @@ -7,6 +7,7 @@
> > >   #define _XE_TTM_VRAM_MGR_TYPES_H_
> > >   #include <linux/gpu_buddy.h>
> > > +#include <linux/sizes.h>
> > >   #include <linux/workqueue.h>
> > >   #include <drm/ttm/ttm_device.h>
> > > @@ -17,6 +18,49 @@ enum xe_page_offline_mode {
> > >       XE_PAGE_OFFLINE_HARD,
> > >   };
> > > +/**
> > > + * struct xe_ttm_vram_mgr_zone - Non-overlapping part of a VRAM region
> > > + *
> > > + * Each zone is backed by a separate buddy allocator, so an
> > > allocation is
> > > + * always served by exactly one zone and never crosses a zone boundary.
> > > + * Allocating a whole zone does not need
> > > %GPU_BUDDY_RANGE_ALLOCATION, which
> > > + * has to walk the buddy tree looking for free blocks inside the range.
> > > + *
> > > + * The zone layout is set up before the manager is initialized and
> > > is fixed
> > > + * afterwards. The buddy allocators are created by
> > > xe_ttm_vram_mgr_init().
> > > + */
> > > +struct xe_ttm_vram_mgr_zone {
> > > +    /** @offset: offset of the zone from the start of the VRAM region */
> > > +    u64 offset;
> > > +    /** @size: size of the zone in bytes */
> > > +    u64 size;
> > > +    /** @mm: DRM buddy allocator which manages this zone */
> > > +    struct gpu_buddy mm;
> > > +    /** @used_visible: CPU visible bytes allocated from this zone */
> > > +    u64 used_visible;
> > > +};
> > > +
> > > +/**
> > > + * define XE_TTM_VRAM_MGR_MAX_ZONES - Maximum number of zones in a
> > > VRAM region
> > > + */
> > > +#define XE_TTM_VRAM_MGR_MAX_ZONES    2
> > > +
> > > +/**
> > > + * define XE_TTM_VRAM_MGR_ZONE_ALIGN - Required alignment of a zone
> > > offset
> > > + *
> > > + * Buddy offsets are relative to the start of the zone, so a block
> > > aligned
> > > + * within the zone is only aligned in the region if the zone offset
> > > is. Align
> > > + * zone offsets to 2M, which keeps 64K and 2M pages usable in every
> > > zone, as
> > > + * a zone that has to fit in the CPU visible VRAM can't be 1G aligned.
> > > + *
> > > + * In a zone with an offset not aligned to 1G, blocks are not 1G
> > > aligned in
> > > + * the region, so they are mapped with 2M PTEs instead of 1G PTEs,
> > > and the
> > 
> > Do you have some idea for how this will be split up in practice? The
> > kernel zone or similar is at the end somewhere and the user portion is
> > at the start (offset=0) so we still benefit from 1G VRAM pages for user
> > allocations?
> 
> This is answered later in the series.

Yes. Just to have it in this thread too: zones[0] always backs the general pool.
By default xe_ttm_vram_mgr_add_zone() carves the kernel zone out of the top of the region,
so the general pool stays at offset 0 and keeps 1G pages. The only exception is small BAR.
There the kernel zone has to be CPU visible, so it goes at the bottom and the general pool
loses 1G alignment.


> 
> Only comment is maybe give each zone a name, instead of plain 0/1?

I'd like to keep the zones as plain indices for now. The manager doesn't know what a zone
is for, only its range. The purpose (general/kernel) lives in struct xe_vram_pool, which
points at the zone. Later we may need splits other than general/kernel, e.g. for sub-drivers,
so I don't want to tie zone names to the current pool purposes. If more zones show up,
maybe I'll add names (or let the pool owner set one) then.

> 
> Anyway,
> Reviewed-by: Matthew Auld <matthew.auld@intel.com>

Thanks!
Piotr
> 
> > 
> > > + * allocations that need 1G alignment are rejected by
> > > xe_ttm_vram_mgr_new().
> > > + * Hence a new zone is carved out of the top of the region, unless
> > > it has to
> > > + * be CPU visible on small BAR, so that zones[0] keeps starting at 0.
> > > + */
> > > +#define XE_TTM_VRAM_MGR_ZONE_ALIGN    SZ_2M
> > > +
> > >   /**
> > >    * struct xe_ttm_vram_mgr - Xe TTM VRAM manager
> > >    *
> > > @@ -27,6 +71,10 @@ struct xe_ttm_vram_mgr {
> > >       struct ttm_resource_manager manager;
> > >       /** @mm: DRM buddy allocator which manages the VRAM */
> > >       struct gpu_buddy mm;
> > > +    /** @zones: Zones the VRAM region is split into */
> > > +    struct xe_ttm_vram_mgr_zone zones[XE_TTM_VRAM_MGR_MAX_ZONES];
> > > +    /** @num_zones: Number of valid entries in @zones */
> > > +    unsigned int num_zones;
> > >       /** @offlined_pages: List of offlined pages */
> > >       struct list_head offlined_pages;
> > >       /** @n_offlined_pages: Number of offlined pages */
> > > @@ -59,6 +107,8 @@ struct xe_ttm_vram_mgr_resource {
> > >       struct ttm_resource base;
> > >       /** @blocks: list of DRM buddy blocks */
> > >       struct list_head blocks;
> > > +    /** @zone: Zone @blocks were allocated from */
> > > +    struct xe_ttm_vram_mgr_zone *zone;
> > >       /** @used_visible_size: How many CPU visible bytes this
> > > resource is using */
> > >       u64 used_visible_size;
> > >       /** @flags: flags associated with the resource */
> > > @@ -85,6 +135,8 @@ struct xe_ttm_vram_offline_resource {
> > >       struct list_head queued_link;
> > >       /** @blocks: Buddy blocks reserved for this page */
> > >       struct list_head blocks;
> > > +    /** @zone: Zone @blocks were reserved from */
> > > +    struct xe_ttm_vram_mgr_zone *zone;
> > >       /** @used_visible_size: CPU-visible bytes consumed */
> > >       u64 used_visible_size;
> > >       /** @addr: Faulty DPA reported by HW */
> > 
> 

-- 
