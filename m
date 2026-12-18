Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E866606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 14:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b92v+m4N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 164A411371C;
	Fri, 18 Dec 2026 14:03:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 088DF11371A
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 14:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602620; x=1829138620;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=pUhh9tENXYsgdvcLk2UXU0Q0BOxfZPK1zcXrNUtzJUg=;
 b=b92v+m4NRBNQfGfcF9izDYqCNRBA9jOdVndOQCdZBtWlKtxzKkkTOQ4M
 MR6BrmCZC3rvTFSkGq5x8OS86EAGsTcaSSjd14znMSA3fIp23i7oGEsHO
 KA6PzQV1mQt/Nv23Q0PqTtTZRnUAtZ01wgerHO//vqsHJIKKDH3Twgcfr
 lI8TUrmFjBpyQC/vAGMNy7SJa3ZJ1cq/QZi+x3qA6tyEPeBxYUed5GlsE
 eqdGQcDpnvcHsovxBSqFrrh5YsCYFAxsUGxw6tiENn4HO/VmyEEPfJX//
 CS6XbKY8LySKyHg++g2N3tgLn5C4MWNhRMrL2AvpBjPLXzS4MOaLP5XEw g==;
X-CSE-ConnectionGUID: n0wZ5iRBRGGpNN+dN/L6Rw==
X-CSE-MsgGUID: sc4KPC1qSdyjQ0NgRKFpDA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6653816"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6653816"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:03:39 -0800
X-CSE-ConnectionGUID: H3BsdUHHTAujlStoPAEtUA==
X-CSE-MsgGUID: nnyH7e92R0iWhYEWgS80/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17911913"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:03:37 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 06:03:37 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 06:03:37 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.31) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 06:03:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NVh71IwtjSEek1Rg0QuseiqJVjH6xywV9/pYbVbHOpWjvzAY+Pu8bEihe52Z2cCZHXdKGjPUKt+WLuGw1iEz1+5EQ6pbzgcs9qWEiWGNlp7T4LOwfJN0Js96f5qphlD+C/uvv610qHG+UijbN9WuIOHcIkRJpwGih1TIoUabO7loVdxj+Neg1KRX1U6l2/jzF5JG0fEVgtvDmWxBfL6HtoFOScJ7y5+dy7Nb1YewUzDS9WgnvLaObfZJjxhpAiq+5scYHEyHasb8liXMXJdDDClJE51IYVxVU9Wz/03ZEglGcdBCSeEwhbbzxzIPeJBmaWORuiSx7yanEmN1pUF/5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pUhh9tENXYsgdvcLk2UXU0Q0BOxfZPK1zcXrNUtzJUg=;
 b=ZLgHopCd3PLIa9pqc7V+AU16zLGMAZna6Kot5XAahSf7SbGfsrOw5WP82WeVl/6wOnjy1zLqhiPRqm5c1cten7pIeuFx1JwG+5XcTkRW04NWLKTWwq2+ivrT1eJvfF95p0R8xI+wAOGG3jLA9NCKG0RpTGgnOSNkbiIplEZ/b+BwvkZHDZ3sWQNhH6JFubypmmqAOiZaX5iy6Il96yxIzfrzBj0QwQ+ZswtRQEg0OTp4g4Z7ZLWbfpIrZmsO5ZaNeBZEywjgiD8fVuUthp664Qhl4uumYH80KDNywzknK2Rp5DfUl0saE5h2cWvUsoUG6PHwFJGMuS5NH1oqJTpa1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH8PR11MB9747.namprd11.prod.outlook.com (2603:10b6:510:3a2::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 14:03:28 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 14:03:27 +0000
Date: Fri, 18 Dec 2026 15:03:23 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v2 8/9] drm/xe/guc: Add VF2PF_PAGE_OFFLINE_DONE relay
 action definitions
Message-ID: <20261218140323.myj3bclcub4bs6gy@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-9-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217164428.4126895-9-lukasz.laguna@intel.com>
X-ClientProxiedBy: DU7PR01CA0038.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50e::20) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH8PR11MB9747:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e4f7a7c-32cb-40e1-5ccc-08df5d0fb065
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|56012099006|11063799006|4143699003|6133799003|22082099003|18002099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: j4KdZstMGxFutZeAHgfVxZ92nbgAIhhA/MWIY1nacnOrF1gP0szZOtDO/GSi6PKSwKgyWnxfas5kl/T3BHzQrzZ3pJynSCBs2CsU8lZCUthFctfXTxkSOzcrDBABflOHUmZ059p73o33FO7IqoN+nU07PYafeWvzPDGA+DDckqWtJqt3xuoEHUcZ73UIDJD1fY2EqP2zoSTwWcZA6KsuXAvGhgW+/gno7N1PidxHMYr5SwqIKQXEi/Fn8m3hflqyEyMzYe0clbMO25f/Dhb8JZs2w0MRETFOUrpLpcs5rWntCDz7UjbFAqwWw70hWPiMec+0RzBqO+IEyfKkwehBl5BZTjL0IFBDm+tlq+KzwYiy6gUtNUL2G3+1pqjnI38LlVLxKnJL/yC/uTcRqEFlxGRBXl7J0HLuN38YYDXxZYBp7Co/HWZdFZwSNOFLcdsWjw0cR6n8wwyJgNDX4KrS/4AhRS0dHcPHtNaDiMd5UacBt3NMPQHsqrfRqeao3cWyDljkDDSAT1yZc61+7hUBJbr7uC3nknwxEZmIXolVqW4I0XN1+/oviQO16JhD4TPdJyGADw+IrA5KdQyhpqA9ur+NfxPT5pWD+bNSbkQi88kJIshh/+o5WpzgONjDkMs7c+XmQckdiBJP/4Z7HRgCC6H2y89XkaroAOdhHn0cm4I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SWF5aGpqN3MzaElUdlIxL2NvVVVoeDVDSDlIRVNMK005Z0NENVU2TWp6bytP?=
 =?utf-8?B?R3psWGtlSWFMZ013cGNaMEc2N2ZORitXaXQrVEEvU0k0cndEcXhLVWlrL0NE?=
 =?utf-8?B?SHlNdFkrcHlqdlJweERqL213cjFaVk1sS3ZyVXZkVWMydjF1dmd4bDNLS3F0?=
 =?utf-8?B?eGkwVFNmR0JiMXNTaE96YUVBZ3RrVGlaTHF0aTcxMWZTOW5BanhMQllvYUFT?=
 =?utf-8?B?a0Y1d09iUWdlaW42dkFoU1VVR1ZDbVFIZktuK2UrTXZJM1ZNVTZlMGhYWXh6?=
 =?utf-8?B?MTZ5d3BTVjR3TU1OR1FDek5HS1pRY1FHOXFsQnoyeWhZVmFEeGVpN3Ftd2R2?=
 =?utf-8?B?aU5WY012dTkwODBmaDhGSkRzMUo0OFk1ODRSQTVMdlEzeTNZWnJLTHVKblZX?=
 =?utf-8?B?bkdIYklha0lTS2JmaUczbWlGY0laeHNlM2FzbzNoWDBUaE0wc0JCQWVnOG5w?=
 =?utf-8?B?WU14bXg3YnNSd2htbG9wZUNUaTBHOE9pN3NzazFkZ3JNQkFDaXBadVU4ZVVR?=
 =?utf-8?B?MTNZWm1GVDBoeDY3ckkxNGN3dVAzVDd5dnJpb1MwM2N0Sk9NcTVMYjF1ZkNH?=
 =?utf-8?B?WGQ0eExPcE10Sk02R3k1RTFGdEE3aDV4amtMTHFUUUlmdE12N1ZrbEdrenJU?=
 =?utf-8?B?RnZmbCtVYUFLV294STVUWk5Md2RxbXB1Rm41dHMreXBwV1F6OGs1T0Q3NFpt?=
 =?utf-8?B?ZzdmRURIek5WK3FxaXNXQzB5NkU4WkZhUGJ1QzRMSGhqdldrM3lmRmFvYWpm?=
 =?utf-8?B?TWVvQVVXcDlZaUNjSGVpaUJHQ2h5S2xIbnRxTCtPSGhndU9nK2J0KzNyUU1y?=
 =?utf-8?B?VDBtWnBoOUZqWHBOM1Q3blFrZXpZWGlBL2FXaVU2MlB6MXVkamdzUHVtUWds?=
 =?utf-8?B?NmdqZVZ0UHlzNDlkUitYN0xzcW1yUENtclFMYjB6WmMyTWVMaUNQSW5qWDEx?=
 =?utf-8?B?WkQ0WDlkYWJCOFRjbjBGTC85ck03TWx3bzFrU2J1cmpSUExUS1lQOEJYdmcz?=
 =?utf-8?B?d0ZMVjh1QzNIb3hPTE1nWWJSVmd4RHRKTkNLUXNQUzRxbDVmVENiVHR0SzhI?=
 =?utf-8?B?SGhaODFmUEp0UDV3Z0p4Ny9LU3B5ME9yQUdWdTRaOG1JSE5iYTRqTnQ2N0hW?=
 =?utf-8?B?K1RTTUVRc2FrS2ZqaUpVY3ZsZGl3T2pZVWQyYXc0LytOdWRQd0xZVUFGOENp?=
 =?utf-8?B?eFVBWnRqbTI5MUlyM0x0UnVhYkc3cG1vQ1BhSEF3QlVHZnZiazAyOTkyeXVZ?=
 =?utf-8?B?bCsxOXF0QkQ0MmxVRXNjVEV6MFUxcS83OHdnUVJubThTVThlNmVHaFlyS3gy?=
 =?utf-8?B?cXpBVEhJVE1RTlQzQVVIcVRwK2pmVG1KU1hJM3BrK09LWERzdGNHZkNHVGRm?=
 =?utf-8?B?anV1VkowaENJZ2pxR1V0MVVEakF6eEhsOXRBc2paTHZMaThzSlVNYS91Ui9W?=
 =?utf-8?B?QmdtdUMrU3paUk1FS1FJcVdyV0crbjB5QlAvZVloSzhPMnNja0Zvc2lRZTVI?=
 =?utf-8?B?N085MGtySGNZUDJ0YThIQ01kejFQQ3VGM2dJeDhncmhtaitUSEd5OE9iU1Ay?=
 =?utf-8?B?blFyTFl6VjNUblRzU25PYUkzTFh2UTZ2SUpNUkZ0N21yVXp1eWxVSzRxcUNa?=
 =?utf-8?B?WlpWdWlCU3lVV0twTjRrTTRHWVZ4SGtYWVhxQXpsbDRjTnI4dzR6Q3IyR0xS?=
 =?utf-8?B?NlM2VkdYRjk3M0FRczZELzNNbGhMb2RacVdvRkRISFlONWpmNnBkRS90bVZU?=
 =?utf-8?B?bEd4aTBDOFZlT1BIYVo3bXN6SXpEbFZZMWxZMUlBeGpUMjVMY2lUamFRTndQ?=
 =?utf-8?B?cXA0QW9EWkpYSUhKSmdsbU9UdlF0cmV0K2UrLy9Wdkgwb2hXeENOaXZRUHZo?=
 =?utf-8?B?WWFNTjdIdmw5Y0dIQlZzQ0drdTBJcTRmMmxkK0pmMUhEbkdqcklsaFRMUEUz?=
 =?utf-8?B?SzFDNzN5UWtjc3lTUXd0NzlJZkhVV3dLS1FqYkc0cHQ2enoySW56Wm9UTzA3?=
 =?utf-8?B?Wk9WOC9QN1FkTnNSRFJEckZFSGl2bVRmNHRIdkQyaFJkMWcwVkdoUjhWK1pl?=
 =?utf-8?B?N0RBVXZlQlB4aXB1dC9yTnBwdWpXeU1LSDh4NVFPUkRTMUNRVmY1Umo5WHh0?=
 =?utf-8?B?am0wVS9Pemo1eDN6cWdhMHc2eFN5dFgrQk9DdE5POTVIUm83RklwVlJVK1ps?=
 =?utf-8?B?V0d3Mkl1by9oaTlTR0l0ZWFoM1BkWUxwVmZ3MlFzaWRMOGVtQ1NvUTVXOGxD?=
 =?utf-8?B?SjVUc0VWUENHN2pPWjZSb0NENnY5K04vVFNZblROZmRvNXdqV3d3K0JlQ1J6?=
 =?utf-8?B?NjAzalFzQzNla2RQd1QzWDgxZWoxWDRXeWFFcHZoanRBaVpQbDFLcUErSDVE?=
 =?utf-8?Q?scVRNV8bwnWQVXJY=3D?=
X-Exchange-RoutingPolicyChecked: gZzQSc80mBk2RZ2lb6JQNHw3a6CknSuuRfsZq+8e1VgGWoCmXK+OwYxoBNsLR6a3nebfyHAwG5wkIiVi/mNqMicBGxO8m/ry2w4gqcSq6JTDb5qT1bVVXJ31jxuj8WQ2J8rnsw64rbktdAH94P1zPm4HmMw8DhtNamkV7HLiqYoqhHoEjnu4KlWMYqyk4sJf1iaO82przoKg5plbkIFRIQHTpvcdptQjYF2VGrjNGdvmLeyAO7VCOEVbtNQh/v2qqpIvC39wBpRntcKdDrN1A/O5RK8b9GrwOGcd/CbE+RBbgd+5Iixs7Fl7bYkyxzViD4L2IXtQCSG5vRStqtVrVA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e4f7a7c-32cb-40e1-5ccc-08df5d0fb065
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:03:27.6564 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jdUF46As2wYknK+kQucdWHWaoPRk7ykiGim2HQ/hHsz6xdrze5RdKTki0KIm7eJrSulXc7rJ1xLy+9lSI+VBb45OkI/gRVy8rMl/3Kwx9k0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB9747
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on czw [2026-gru-17 17:44:11 +0100]:
> Add the VF2PF_PAGE_OFFLINE_DONE relay event, available from VF/PF ABI
> version 1.1, which allows the VF to notify the PF about the final status
> of the page retirement, either when a pending retirement completes or
> when retirement of a page obtained at initialization fails.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v2: Change subject prefix from drm/xe/abi to drm/xe/guc (Piotr)
> ---
>  .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 47 ++++++++++++++++++-
>  1 file changed, 46 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> index fad1c652b475..d3a9026896c4 100644
> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> @@ -39,6 +39,7 @@
>   *
>   *  * `VF2PF_QUERY_BAD_PAGES`_
>   *  * `PF2VF_OFFLINE_PAGE`_
> + *  * `VF2PF_PAGE_OFFLINE_DONE`_
>   */
>  
>  /**
> @@ -310,11 +311,55 @@
>  #define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN		GUC_HXG_MSG_MIN_LEN
>  #define PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS	GUC_HXG_RESPONSE_MSG_0_DATA0
>  
> +/**
> + * DOC: VF2PF_PAGE_OFFLINE_DONE
> + *
> + * This `Relay Message`_ is used by the VF to notify the PF about the final
> + * @STATUS of the page retirement, see `GUC_RELAY_OFFLINE_PAGE_STATUS`_.
> + *
> + * The VF driver shall send this message:
> + *
> + *   - when retirement of a pending page is retried later and finalizes to
> + *     either `GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED`_ or
> + *     `GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED`_,
> + *   - during VF driver initialization, only when retirement of the page
> + *     obtained with `VF2PF_QUERY_BAD_PAGES`_ fails.
> + *
> + * The VF driver shall use @VF_PFN field to identify the page, using the same
> + * value as was used in the `PF2VF_OFFLINE_PAGE`_ or returned by the
> + * `VF2PF_QUERY_BAD_PAGES`_, and shall send this message using the same GuC
> + * that relayed the original message. The @VF_PFN is always in 4K page units.
> + * The PF driver shall drop the message if the page is not known to it.
> + *
> + * This message definition is supported from ABI version 1.1.
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_EVENT_                                   |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = **STATUS** - final page retirement status            |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE`         |
> + *  |   |       | = 0x0202                                                     |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 1 |  31:0 | DATA1 = **VF_PFN** - PFN of the bad page (0-based offset     |
> + *  |   |       | within the LMEM range assigned to the VF)                    |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +#define GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE	0x0202u
> +
> +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN		2u
> +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS	GUC_HXG_EVENT_MSG_0_DATA0
> +#define VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_VF_PFN	GUC_HXG_EVENT_MSG_n_DATAn
> +
>  /**
>   * DOC: GUC_RELAY_OFFLINE_PAGE_STATUS
>   *
>   * The page retirement status, as reported by the VF driver in
> - * `PF2VF_OFFLINE_PAGE`_:
> + * `PF2VF_OFFLINE_PAGE`_ and `VF2PF_PAGE_OFFLINE_DONE`_:
>   *
>   *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED` = 0 - page was retired
>   *   - _`GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING` = 1 - page can't be retired now,


Before sending GUC_HXG_TYPE_EVENT over the relay, we need a small fix in
relay_process_incoming_action() in xe_guc_relay.c. Currently, when
relay_action_handler() returns ret < 0, it unconditionally sends back a
GUC_HXG_TYPE_RESPONSE_FAILURE message — even if type == GUC_HXG_TYPE_EVENT
(which per HXG spec must never get a response).

For example:
 - VF sends VF2PF_PAGE_OFFLINE_DONE (EVENT, rid = 5). Because it is an EVENT,
   relay_send_to() does not add it to relay->pending_relays and frees txn
   immediately.
 - PF fails to handle the event (e.g. returns -EOPNOTSUPP or -EPROTO) and
   relay_process_incoming_action() sends RESPONSE_FAILURE (rid = 5) back to VF.
 - VF receives RESPONSE_FAILURE (rid = 5), looks it up in pending_relays, fails
   with -ESRCH in relay_handle_reply(), and process_g2h_msg() calls CT_DEAD()
   on the VF.

Skipping prepare_error_reply() / relay_send_transaction() when
type == GUC_HXG_TYPE_EVENT (in a preparatory patch) will prevent this.


Thanks,
Piotr

> -- 
> 2.43.0
> 

-- 
