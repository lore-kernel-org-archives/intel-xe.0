Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9D2606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 13:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iAb4IND+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D666110E3F6;
	Fri, 18 Dec 2026 13:53:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FBA510E3F6
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 13:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602023; x=1829138023;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=+KYwycBwPGBoSAAt0MdfXt7wt1c4cJPCoKBYUUC12TA=;
 b=iAb4IND+2AQgGFAJKLv9zEgsM/mhd9s7jkzAVeeOh9c4aNwTZmXvRnel
 IqLO2nEi/2Xl18/a1v5XQo1oCsoofspXGfcCW7BPWXir4x5KdCgGdWEpC
 dujkgr8d+Qstr/q6pVgSBbmEUL05t02t446suSpTSP3t81OpoiG6KIyoP
 kVjURsrNcQ1xU8B/EsudSFRUyFkZe9vGs/fMLpSd1U9cn5EvjRqWNmLzA
 85P6lubvwZKMDGN8mo8K5Q7fuapOI1njZUU/+O2qf5NZ+HyTnpLLKrkCF
 wXQZ9ncxdb1iSN9ayUteFGWc0vfps4cSsVRunFEuyrOrKqNEEY2sroWK1 w==;
X-CSE-ConnectionGUID: SAQ7aO8MSxyjM6X39c5qTQ==
X-CSE-MsgGUID: EJFjVOerT5CXGfnn0t6CYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1520943"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1520943"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:53:42 -0800
X-CSE-ConnectionGUID: 3BA3Ztu9QNWk1Gx6G1wUXA==
X-CSE-MsgGUID: GVDHzkYySkSt2mKKg/SSaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17925931"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:53:42 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 05:53:41 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 05:53:41 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.6) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 05:53:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JpBtND8aDwRWj1ubxW4gkgLURnCOUNcq+pAMJhcneIfin9VNlEsW/5qWY0Qu45xH9ygJLiAKoCpqWgKvS9l2YX/A0QUcIqFM44Z+Evb9BqcFzdrkk0rR6hXp+KkoQgVkPh4s6rGQ9jzR+AJmJo1XQ2OzKw4WW6Wrj4byByiph+4dDwM/b+0Ga+e02uwardSLnouJh0qE+JpClEGaLtWxMtUmf1LjiVdtOHdUL136knvU54LqUb07tqoi5rGe3Ik/PGCI0wc4F6RUISfI1ELVsT8piJvwOMDWYElGhmHx/z9WRwB5Vbc/srhLECXShrskF5JxciqHSbn1TMSBVe3gAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nCVryxPurTKzWiFQm7+slgPS1zQ4A7FrnFJe8t8tV/g=;
 b=Lbkznms1mLzNTOMOmqUGIDATHdA5ZzipxkMBEZEx2Bh/WFdLtmFqAOr17cmxVyTosmTc3VvVfkc4VgI8l7p4614M2pU5AnNI0q6facs8jOzgxHByymbHTSCHZjMJCgF6s2f48A5pluiCKilJv5ZvkdIKuS2IcooGOmhLIZYKCoGfbTm/JAwiT4pujSghWAM+X2t73syRO09S/0UvpF46bGY9pt8xwtlTuIaO5wwmGxqOE9vAW4uL6sq0RKPTdnDk8PbgUe00/YfboOswYWXaZHhDcRFbloYDF8z9IRxQtE0bFWGQC72KxqLE81VWYruyWtgLypQB22Ruv329/QRyVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV1PR11MB8819.namprd11.prod.outlook.com (2603:10b6:408:2b3::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 13:53:35 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 13:53:35 +0000
Date: Fri, 18 Dec 2026 14:53:31 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v2 7/9] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
Message-ID: <20261218135331.3guofslrzpt74h2y@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-8-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217164428.4126895-8-lukasz.laguna@intel.com>
X-ClientProxiedBy: WA2P291CA0030.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::26) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV1PR11MB8819:EE_
X-MS-Office365-Filtering-Correlation-Id: 409621bb-0130-41ff-6433-08df5d0e4f86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|261009221227099003|261009223027099003|261102123227099003|261022105027099003|261022113327099003|261021121427099003|261021123027099003|261026121527099003|261028144727099003|261026140227099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: qm4GE+vdiuZy4LxtoI2SX/uBOGHBYib3yxYDSAwpxTUIDq3a9r0BuNoCSwAHoVDNIREE7V+d93ARSq0LfOTo7FQGyYCxslGLptzsxQtwPv7zE8lV+Ulp+J94XXMba7q4eUwZw12M4j24VJOdUazFNVsSqKWPmkt9sBMefnLrVFk7LjjbkSTSAcgMmvB+Z4gP0sFIE9snYNEeVdi+KoXCtnRfBm+2On2hdxBVoTcQSexzesNSZgqPPVRXaP92i424RYlH7QVqDDeDZ53WTSTzTWfb1Jo6j1GLm127uMtKOe2UIS1/TB+xNdVDDoF2cb9ip5JKcmbm9Rp9JL7DuR3zRyF3dFE6J33PMq2wQ7pdknzrCziFP8ckU2/324ubGu370o5IrpUsa0h8CSTIiIfkEdPXUlKHYh3p0W9Uyspsj/oP//UpEtaRlTc87gpJO71mftanwGRqdOBvHVxZrDKSIfJJwmbJRe9hkxHpk7EtLdA2xjG+4lshrcZDGWi1UK2P+JHyn1VN1Wd8W9QBFf0MPHEo8wg0U7tJlp75QhQhswl5F4BdCOFmAPxs5fwtTkqxFuG0uxBJseO86R4qNi9ADvAxvm7x1TJiR74F0h5qVHZkv1xaBfGAcFRuwi5NDezjPOUkC/MHPj65Z1zUPlF0FAcrd6UeF3Tpm/Hbm+p0OA8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261009221227099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022113327099003)(261021121427099003)(261021123027099003)(261026121527099003)(261028144727099003)(261026140227099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?REo5Z1NITTg2T01Ma01kMVY1MzZEcW44ellVaTdTWjdhWVVKdUZFMzc0NjZs?=
 =?utf-8?B?VjB4eEtLMU8zN3BzemFQczFGMUFrSUdCdFBoY3JqQUROVzkzdlZUdGtsQzhE?=
 =?utf-8?B?aWdQWVJseWJEM0QvK1JXNDAxYXUxakR1b3JJUU1Cb1p6NzZtR3plMWx3aE16?=
 =?utf-8?B?N1J1MEVEeUE5R1VDNUZ2UGF2Skh1aGxQUE0rTzFFT21QYjAxT2xoVXMvK2Jn?=
 =?utf-8?B?ZzhnVHRTNk5OZi9DRkovUUF0bGdnMjd2ZXNkeUhackI3S2lFSW5nYTY2Y3d5?=
 =?utf-8?B?aU15eG4xRWUvK1N5bnRzUVFpcG5mRFJjVm9IRWsweUVBdjhwakt0ZGo5SDVa?=
 =?utf-8?B?VGI5VGNiQmtKejlaQ2ZiWmJLamtHVTlZTFN2VnpoWi9mdUszMWJqRVB4c2N0?=
 =?utf-8?B?NXJHR29aWHJPNExQN0hHWGYremZ6U2tqeEs1RWdUZVZYUHlUaUpsN3haSWVt?=
 =?utf-8?B?aDZLbzRyNlp0Uy9ZSFdmeGE2T1RTMXUxb0FhNjFiRVd2SFNtSkpXUGVhZndJ?=
 =?utf-8?B?dE1hbTZMcVo2ZTdac1VXZHVyRnBEb1NNQTdudjZtMGk5aDdMVVVJd250YmR3?=
 =?utf-8?B?cHFMd05tMmgvTCs1Rmh2aXRvTmluQkxmS291RkVPWU1TenpaYStEbGpjTzl5?=
 =?utf-8?B?R0V3RENLVmlXT2xGTnNDdjFnVXB0SzZyZHMzODJRR2FVcVpYcmRxWjdFWkRy?=
 =?utf-8?B?b090YzI5aWorQlBaY1R6dU15NzNwRUcySE5rSG5uTzlKRTVlV1RES09aVDNh?=
 =?utf-8?B?b08yT2I0TU9UMjMwZXZSeE1sZWsxSEJveXcwb1RVbmNQQzFuTW85cEt6MEpi?=
 =?utf-8?B?alJzWW94QVJ1UjI1UVlta2VjYm80UnJSeEViZmwyT1BQajVEeW82TDM3QTNn?=
 =?utf-8?B?WURBU1RaQVMyQ3FKRWszbTNkVzZkYjZCcUtIbDdYMXc1MEEwN1FFRjMxL2Nx?=
 =?utf-8?B?bjZqM0diZWlZUkl0Q2s2OHVjUEEyNWJCaERIVzV1NVR4UTlxbU5ZYlh4NVE0?=
 =?utf-8?B?RXdic1Z3b1ZNNXpHc0VDMVU4ZmNUY21Zd2lTczZDS0V0a1BvOXJFNkhZSTNy?=
 =?utf-8?B?Z1FjZGRoZU5GdFU4RGhmVm44Y3IxWWpWV28rVDhLb3N3VHk2ZGVwTVVmbGth?=
 =?utf-8?B?cGd4TVhoVTQ4dm8rS3d6WHpPOHRvOUYxR3NudFVEaVBsRmZUVlNVS21Oc0h1?=
 =?utf-8?B?K0QwQThYcStONE02WmFRc2ZYYnRodjlDRVZHTGlZOHNwa3hVUVEwazBBU0RQ?=
 =?utf-8?B?WVJ3RjdKL2FzSXJRUFNzRTkyM1d3S1R6Um1PS2NQQ1pEWmtHdSs5d0IvVkZM?=
 =?utf-8?B?cE56VDJsYkJQbjEzY3RYdmpmemZ3bVVKSTM5Z0NEMWo5SFJPcGVEK1lhL1hH?=
 =?utf-8?B?VXI4aVNNM3lVbHltQlNtOUNjaVlaUGxmTHhZR0EyVWlIbkZsbUxNeTF4MC9u?=
 =?utf-8?B?blVlT0xDTUZ3YWp0emVPby9keEpwOHc5MERiL3c3V2JnZVNvUC9xQ1FoMndR?=
 =?utf-8?B?TDV2OGJQZ0s1L29XSUl1Mk1KWmh3cGJoSHpXVDA4QmdXWTF6azFGa0tqMFNW?=
 =?utf-8?B?SHFLUUZ4NktVSkpuaWQ5ZlhicGFJcy8wM0o4enRDWS94andXaUVDRHBGczkw?=
 =?utf-8?B?dG1XY2RPbjdhOEpINDYrODNraUh3bTJNOWlXTm42QktyeFlOT2Fwd24yNlZ6?=
 =?utf-8?B?OHB5MDQxdWVlZkpVd1FkV2JLSjM0LzJ6ejNrTnVibE1KUnlBQzRWb1lMYVpl?=
 =?utf-8?B?ZWZES1h1QVFBSFBBV3pObnZUOHpObVIxUkRITytMTlYyeDZPeDhPNDRaRTNV?=
 =?utf-8?B?d3lCd002RmU5SG0xRklVb1JQRzEyVFVBak9aS2pwY0l4Z0RYeXkyMzlGM1l4?=
 =?utf-8?B?bFEvY3N3YzhFRnZGMVNaRlZiYUxFSUNCZ2s4VUhvdUk2NjUzTXoxVGhRQVpu?=
 =?utf-8?B?ZUlvV1kyRXpKQXFMaUFaZVVkR0U3VGVOTnFQR1YvK1lkeEg1dmJBOGtkbU41?=
 =?utf-8?B?UHFHU3hhUkllWXNaeGpSMmdJbnBXQzNDcmU4dys0dExVZzFtVTY1UkNOT1R4?=
 =?utf-8?B?b2tQeXBaL1ErWW9sMjBNUDF5QmtvQjZtTUdjOHc1U0t5VVhSeEhaTThOWlRj?=
 =?utf-8?B?NDM2SDR1ZmZQYXFZdmhtS2Y1OFJNS3R0Y1ptVWhoTkE3NlhHeUpBZ0U2Wkpj?=
 =?utf-8?B?N3hPRzdBeDdlR056dndwblZCM21odUhSOUtKZHduRlNGdktON252ak5DeStO?=
 =?utf-8?B?Z0NFZzFjN2t6UU5HNUI1djBIaERYbWNmdkF3YWN4Umh1aTZiMWJVWC9FRkRQ?=
 =?utf-8?B?cG5OdlExc0NtdTkwdlg2MXIxUXRMMTlMejZsbUtxcUFWckVoVjdUNThSa2Rv?=
 =?utf-8?Q?IZWUzPPoQBJ7SAdQ=3D?=
X-Exchange-RoutingPolicyChecked: XFvcacL7dVS4nfAkDR8vX0VIGUdCFye4iK7XHRD1cXoiw0sel7qIEjm0lnnJFtmTAFIzX++DjuixpxoVIZP3lyTv3YOnJ9lWlWpdiI1KvNVoCp7TtURBlUVm5e80s7Gh2+0gK7hgGoOh9sb8a6sYJoPXzcHRidMG2HzLfdJi8M2ya8RWVI/iShBO73aPN12F30MwZSPdF4S6RbgHZiFkRmgAlS1hBZ1iH8quwzqx8YsIyEWG08oS9BWwZCo9OyqAoPR/DU3/237wQNxLmVpR4DmGqmykbdO7iwPBACSjzfClpHKC/Pa0aEICiq9SPNmFlHQ0cL0vmhwKG3yQ4TdqJg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 409621bb-0130-41ff-6433-08df5d0e4f86
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:53:35.6485 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tFp75Y25SOtkj9KKf/b8CdBVCwnr7ayYo8ZWXuEtqs1YOlkSuMK4gbB7lrJGMLZZP3wUB87VDLj+oT9SGwuvIhPlz6OmTm8X1rPSEgVgvd8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB8819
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

Lukasz Laguna <lukasz.laguna@intel.com> wrote on czw [2026-gru-17 17:44:10 +0100]:
> So far the VF rejected all relay requests sent by the PF. Add a VF
> service that processes them, and use it to handle PF2VF_OFFLINE_PAGE.
> 
> On PF2VF_OFFLINE_PAGE, reserve the reported page and reply with the
> retirement status: RETIRED if the page was reserved, FAILED otherwise.
> 
> Reporting PENDING is not supported. The page reservation helper returns
> success both when the page is reserved immediately and when its
> reservation is deferred, so the caller has no way to identify the
> deferred case and the existing flow treats both as retired. Follow the
> same approach on the VF.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v2: Clarify in the commit message why PENDING is not reported (Piotr)
>     Add explicit IS_SRIOV_VF() check in relay_action_handler (Piotr)
> ---
>  drivers/gpu/drm/xe/Makefile                   |  1 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 53 ++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  4 ++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   | 56 +++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   | 16 ++++++
>  drivers/gpu/drm/xe/xe_guc_relay.c             |  7 ++-
>  6 files changed, 135 insertions(+), 2 deletions(-)
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> 
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index b669cdb4c976..a0533d1c4583 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -176,6 +176,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \
>  xe-y += \
>  	xe_gt_sriov_vf.o \
>  	xe_gt_sriov_vf_bad_pages.o \
> +	xe_gt_sriov_vf_service.o \
>  	xe_guc_relay.o \
>  	xe_memirq.o \
>  	xe_sriov.o \
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> index 8af684caf2fa..cf8817e8ca2d 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -138,3 +138,56 @@ void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
>  		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe), continuing without it\n",
>  				ERR_PTR(err));
>  }
> +
> +/**
> + * xe_gt_sriov_vf_bad_pages_process_request() - Handle PF2VF_OFFLINE_PAGE.
> + * @gt: the &xe_gt that received the request
> + * @msg: the PF2VF_OFFLINE_PAGE request message
> + * @msg_len: length of the request message (in dwords)
> + * @response: placeholder for the response message
> + * @resp_size: length of the response message buffer (in dwords)
> + *
> + * Reserve the bad page reported by the PF and reply with the page retirement
> + * status.
> + *
> + * This function is for VF use only.
> + *
> + * Return: length of the response message or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size)
> +{
> +	struct xe_device *xe = gt_to_xe(gt);
> +	u32 status;
> +	u32 pfn;
> +	int err;
> +
> +	/* this action is available from ABI 1.1 */
> +	if (!xe_sriov_vf_is_negotiated(xe, 1, 1))
> +		return -EACCES;
> +
> +	if (unlikely(msg_len > PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
> +		return -EMSGSIZE;
> +	if (unlikely(msg_len < PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
> +		return -EPROTO;
> +	if (unlikely(resp_size < PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN))
> +		return -EINVAL;
> +
> +	if (unlikely(FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS, msg[0])))
> +		return -EPFNOSUPPORT;
> +
> +	if (unlikely(!IS_DGFX(xe)))
> +		return -EOPNOTSUPP;

Should this also reject !xe_gt_is_main_type(gt) with -EOPNOTSUPP, or at least an assert?
> +
> +	pfn = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN, msg[1]);
> +
> +	err = vf_reserve_bad_page(gt_to_tile(gt), pfn);
> +	status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +		       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
> +
> +	response[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		      FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_RESPONSE_SUCCESS) |
> +		      FIELD_PREP(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, status);
> +
> +	return PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> index c62ab3e880ad..b854970a1e54 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> @@ -6,8 +6,12 @@
>  #ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
>  #define _XE_GT_SRIOV_VF_BAD_PAGES_H_
>  
> +#include <linux/types.h>
> +
>  struct xe_gt;
>  
>  void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size);
>  
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> new file mode 100644
> index 000000000000..3a10bf4e061f
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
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
> + * xe_gt_sriov_vf_service_process_request() - Process GT level SR-IOV request message from the PF.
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
> + * Return: length of the response message or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					   u32 *response, u32 resp_size)
> +{
> +	u32 action, data __maybe_unused;
> +	int ret;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_assert(gt, msg_len >= GUC_HXG_MSG_MIN_LEN);
> +	xe_gt_assert(gt, FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]) == GUC_HXG_TYPE_REQUEST);
> +
> +	action = FIELD_GET(GUC_HXG_REQUEST_MSG_0_ACTION, msg[0]);
> +	data = FIELD_GET(GUC_HXG_REQUEST_MSG_0_DATA0, msg[0]);
> +	xe_gt_sriov_dbg_verbose(gt, "service action %#x:%u from PF\n", action, data);
> +
> +	switch (action) {
> +	case GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE:
> +		ret = xe_gt_sriov_vf_bad_pages_process_request(gt, msg, msg_len,
> +							       response, resp_size);
> +		break;
> +	default:
> +		ret = -EOPNOTSUPP;
> +		break;
> +	}
> +
> +	return ret;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> new file mode 100644
> index 000000000000..d2a0864c234e
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> @@ -0,0 +1,16 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_VF_SERVICE_H_
> +#define _XE_GT_SRIOV_VF_SERVICE_H_
> +
> +#include <linux/types.h>
> +
> +struct xe_gt;
> +
> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					   u32 *response, u32 resp_size);
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
> index b37f71cf4a57..a0d5e484a492 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -21,6 +21,7 @@
>  #include "xe_device_types.h"
>  #include "xe_gt_sriov_printk.h"
>  #include "xe_gt_sriov_pf_service.h"
> +#include "xe_gt_sriov_vf_service.h"
>  #include "xe_guc.h"
>  #include "xe_guc_ct.h"
>  #include "xe_guc_hxg_helpers.h"
> @@ -698,10 +699,12 @@ static int relay_action_handler(struct xe_guc_relay *relay, u32 origin,
>  	type = FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]);
>  	relay_assert(relay, guc_hxg_type_is_action(type));
>  
> -	if (IS_SRIOV_PF(relay_to_xe(relay))) {
> -		if (type == GUC_HXG_TYPE_REQUEST)
> +	if (type == GUC_HXG_TYPE_REQUEST) {
> +		if (IS_SRIOV_PF(relay_to_xe(relay)))
>  			ret = xe_gt_sriov_pf_service_process_request(gt, origin, msg, len,
>  								     response, size);
> +		else if (IS_SRIOV_VF(relay_to_xe(relay)))
> +			ret = xe_gt_sriov_vf_service_process_request(gt, msg, len, response, size);

Now that VFs both send outgoing relay messages and handle incoming requests
from the PF, having only 1 element in relay->pool on VF (XE_RELAY_MEMPOOL_MIN_NUM + 0)
seems too small — on PF we reserve 1 for outgoing plus totalvfs for incoming, whereas
on VF we also have 1 remote peer (the PF) sending requests now.

Maybe relay_get_totalvfs() should return 1 instead of 0 for VFs (possibly
renamed to reflect the number of remote peers), so VFs get 1 + 1 = 2 reserved
pool elements? 

Otherwise, under memory pressure, if the single pool element is
in use, an incoming G2H relay message will fail.


Thanks,
Piotr
>  		else
>  			ret = -EOPNOTSUPP;
>  	} else {
> -- 
> 2.43.0
> 

-- 
