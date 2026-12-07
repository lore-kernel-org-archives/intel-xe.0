Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE1F606A6B1
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kZ5w2Rv2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84C2E10EEC5;
	Mon,  7 Dec 2026 14:37:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FD0110EEC5
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 14:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796654259; x=1828190259;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=JPpq1IOmc9hyRUMTujieLe3Xaj2EKs0HmHuTnw/q7GU=;
 b=kZ5w2Rv24rVDNSrGGWwxQta5d3a3kzhvOSADRurCsyxtikSCNyl8pKH4
 jgDUBvN4fIVTy8r17ZcJreU2FeiX3l1O72FdZR5x8eM5nIC9gc6qzJuWm
 vU9k3uNI4jrs9ryCgESayZ+m5g8/8gFpxqkXvkEh8SoIfpLqvlPsr7t+L
 o71CVl1hPYx8VePo5P5Z6WSH0+AL4QLdoXwTxhAOe11YAuGH7q4v3JYyN
 ZjStjPcm9I6ybFMbBuLKTX0F7Q0wlAsIUtZyw5xV1tbNmj1l6vQ9+lYk5
 ctwFyxVAeKA0wGm2GiFKdHODiaFl32Yqnh2e/FTChdJoS5EwyU8M/HvEc g==;
X-CSE-ConnectionGUID: HTLH1qJYSZWkMxdcPazMIw==
X-CSE-MsgGUID: cTEMD15xSX+EznTekyt9FQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5490858"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5490858"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:39 -0800
X-CSE-ConnectionGUID: qcytR2OZTp2viojEKQM0mA==
X-CSE-MsgGUID: OVC8OkwqQOKY+1tcDgLoqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15015049"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:38 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:38 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 06:37:38 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.53) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ac67DmR8c3nng2sfU8q6kqewpmEtSbqpNRQeQixRsFIVUyLXI8RqwK79k8Qc6CDVobplDMyG1izWIcodWr5cJ7uKzW3DLELRvXatulJ7IKOGYur7SG2LJlh1QHWrLbEZTH5WXtpwDyq3FiD1Bx3fS09WIqwHinUcSgXFigmBqX7mqbVFyEfL5XXFXm6jPFY6AFLpm+gezWZOQ2FDTvCjBph0lrcJzr3SXdJOAIPRaMWnVXFq0uodgSV5+BgYGSn2oG8HDBme6U0tXYW+DaKrukN0sOY9rVX8qIUJJ1foEL+9mwx4E1Ny2jl6/B2H6l7Z6Q5Pw7lQtYcuswD57VwKJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JPpq1IOmc9hyRUMTujieLe3Xaj2EKs0HmHuTnw/q7GU=;
 b=yp79yTbxgQMC/PrYuBKUMXFS6k+wOITIw2lNzsEhh1vl+6a8y4S6+9B27skGbvxh8szll9gIEYtGbRqxni/4hHOPfDs52Ou4+0Y7DNZsqmLy5enrGa4tSAJN92XkqYLB9EvtfEmNdLVzciP3VuaHW50qQYTd/bjVEzHEXztJQdFcMY6hjcsLtugiveff/2xfg0KEmJ/CbND7Ya/Hmd3ozb1iEoBY7XSdcijm9s/Zt7/EHrYPLjsA2tAWOweQJjCCol9XZ0uxrr1dd0MTZZ1S6ab6EI+q5t+Qinof391ShLnnm2wN3gRh68Gu3xEJ4idb1whE6LB+g2OMgCcN5yaCfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SA2PR11MB4890.namprd11.prod.outlook.com (2603:10b6:806:117::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:37:31 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:37:31 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v5 6/8] drm/xe/vram: Allow splitting a region into pools
Date: Mon,  7 Dec 2026 15:36:58 +0100
Message-Id: <20261207143700.833625-7-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207143700.833625-1-piotr.piorkowski@intel.com>
References: <20261207143700.833625-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU7P190CA0010.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:10:550::29) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SA2PR11MB4890:EE_
X-MS-Office365-Filtering-Correlation-Id: 086581b9-830a-423c-02c3-08df546fa007
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: UjlecdmDq/OiOZHSAjJEoGGCHM3NRlr5IrFvC3ruAimryW5Xc4Pi5v+rCipE5MkvCp1nFLTrMopIQmWtmT+ClWL9HPjTh/1GvyKbOLXqVjKNiRPpEvK+HWQxk/iCpojq6zrWPC9vlCVndl9S8TN/KpYaf0FveR1sKWEtqN4SnJv8KOvE0SfZPvgU64Imwn7ZQ1SQMQ0d8Cg1NZHlCgNLw6yfUxaTbuwvx9VcO1UhSghA4Ge5qb2N8/MEsYJRK7vkNvgaA1eiEHY4wQ8hY7+Bti388OX+0J89y/Ht6EyOvHhpJh9HXcma8ECr9hqHyz3H3ZY1bRtsKAGVTw3KWeiAZm41IecXJTuVMRiDPGxA94DTc6r8N+XBlodEGtoKTsnWyxpq2cSkywv0CyGP3JKp5S/uuvR4e37CT+X741RFveLj3Wa7yJVosa9WCasY84sM6mTIa271TnjBDqHYXVCSjKLJ0nkgdaUvAIryK5ZPtEhzBFHRJcwVQC0cmDpVj5SuWKWFW/2wZdXhzzibskmWU2QOm0O9qJOh19uXlCAK0iFiykCc9OrAe2MNUaMF4XLO3W3Wk2kKmWEaHkTHB991Y0skT9wFGDGFHPyz72d78aeKXrhLvy+wiNVzJdx0466LKbjQv1BMkEAdklNXdPLeZWlJITkVQVsCHbxnKzdETTA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b2p2eEdYbjNUTU5IR3V4RkJLVlpteGFMZWViSHErWkFIZ2JzY3N4UkJIellq?=
 =?utf-8?B?UHJlVHNlekx0NXJtREFzZGxaTzd5Q0NtbVdNYkxCZUd5aHNRRFBmSDJuRHJJ?=
 =?utf-8?B?L2J1bklZbWFzTlg2Z2tqNjF0cUR0YnA3aGd0NnVaZFNqakZSWjA3bXpteEpJ?=
 =?utf-8?B?alVBTHZKRW11WFN5Z1FJYmpsVG9Kb0M0WXBWM3BlbzI4TjMwWUtJZ1dnL2p1?=
 =?utf-8?B?azc0QkM1eTBVVFluS040bXoyOFRWLzN2SGxYVlZiNEFUYUtIR2FaTlpKQXZV?=
 =?utf-8?B?WFlMOVNJVEdvY1FDUW1mUE1JanQ2KzBDOXFtRkFnbEZXOFlIdXB3aGhoUStI?=
 =?utf-8?B?QmtDSkxVOHA1M2xmVkhZb1RXcG9heXJmZlFVWGJMMlJnM0E5NVhrdVhPNzVj?=
 =?utf-8?B?VG10WXNwRlJjZFVaSzNnTnk0Q3JjWUZoTGJocExISkpBaE5ZeFNNWXNMd3NM?=
 =?utf-8?B?T0tjUTlSRmpxcDVVbXBwdFdESnNiZ2Q3dFA0L3lxT0JMSlhZYlh5R09KbGEz?=
 =?utf-8?B?U3o3eU55alRVaVZkeVNmL3RXQWhFVkhDSE5hVmdoZHh3Y3p3aGN3RkxmTEVO?=
 =?utf-8?B?NitoTzRraEpPRkJ5WnAySDF5ZHMvbUtQS3R6UURyR0Y0MG42QmlEU2UzOGk5?=
 =?utf-8?B?bnJiVmdlVWFTaUZwYXFRQmFDby96ZXdwT1Z0TjJLY1AzcUNBNTVQTUozbDAz?=
 =?utf-8?B?aEF6WEpWUDM1MzNzWEs4ZmRDWWdtREptUmhiTEpGK2NrdUpCMzJhcE16WUd5?=
 =?utf-8?B?dmVVeHlmT3lnU29IQWljQ0srTlEyZjZya0E3TGg3cDZEaWNnbjJIWGtDcWF4?=
 =?utf-8?B?eklIdklqY25Cak9TWk9FNGtQcFBXWVgyM2FlOHhwa3RxZXZ3L2R0Zm4wT3NB?=
 =?utf-8?B?ZEp5dXhTcENPUllSVUR6NWlZV0hvUkF2WEVLYzNIRE13S2Npb3hlTzNVTU5z?=
 =?utf-8?B?MDFqakwxYTF3aWtXU1Z2SXg0OEFGRVo5aUNIbkN4YmlCeTVTYThmekpzYUV5?=
 =?utf-8?B?bGFqZEJwNTMzMlNDa3V0Wkk1ZmFWZDJabHRjVUU0NTN1bnNubzFHdnBnS3VS?=
 =?utf-8?B?SDdiSXZjVDBsQmZ1cFJkUHJDeFk4TWJtUHZTRldVMXFMUEtzTVlPZzNkNmVi?=
 =?utf-8?B?QkRYdnFmTm5xWEZsWlVtNzF5VmFyc1BZOXBMQUczaElNUVQvSGxwNmVCL3Vq?=
 =?utf-8?B?RlJqTVRuUitCb1F3UDkrbU96TzFnQmhxam1SUjVjTDZDcUFjRnQzbXgrNHFq?=
 =?utf-8?B?QVdJNjI1QzdzSGFHSklqUmcxWE16TnRIM2RiTlk1OEhTeWFpaGJvOUlyTlFt?=
 =?utf-8?B?UjlWRVZySXVLbjB4QUovemJnRVlLOTI3bmJ1R1NqUE5IdWlrcTNBU0MrR2N3?=
 =?utf-8?B?RUZnQUp3UkVlYVFXR1Fua2d5aFdmbFpQZExCcGNlSWtJNllZNklLWWFOMGU4?=
 =?utf-8?B?eTNlVDBKNk1hUG9qUHNXZXBDMkd1aGc1a1ZvaTVoVGVncTdTMzB5K2ViNm5i?=
 =?utf-8?B?bTFZVWN3Z2VQaC9IdXhqU1pCbkIrZFExcXUzOUNWZUVOcUN3YU40R2gxU0VV?=
 =?utf-8?B?OFFoWldhWnhDaHVTK0VuZDZQamtuemkvVlpZUzdpR1N1MHRsZ1JaV0plUG1a?=
 =?utf-8?B?R0hpWll2RFBzRFNBVEdoQm12dG0vMWVBQW1lZFNzSDdKY1lRMXFZK2E5Vzcy?=
 =?utf-8?B?QUVLS1lMZEJGQVRVc0xsTklSTEc3WVR5dHpLZnFFb0tsM2svYmRkT3ViK3ZY?=
 =?utf-8?B?N2VFYWUwcDFyWjg0TkN3VXRRdGxDNUFCZUtocTAwemJnRG16b3lTYk5rNmdm?=
 =?utf-8?B?UDlKN2hoOUdwb0R1SWZuR29sRkRUYUwzTmVnNzhhdDRaaStXRGlRQzVKQThX?=
 =?utf-8?B?ZjRwalV6ZmhtbmJYUWpoSXI4N1JHNVNUUkNrUE0yeitDeVU2M0ZWaUYyaFc0?=
 =?utf-8?B?c1RadmNEMkVDTUZia2VpS29mMGM5MDZRN1JsWlBjMWV1ZElkYWFEOFBiMFFp?=
 =?utf-8?B?ekpUdjNhbXM1cDd6TEMyV0tQdVRuamV5WFp2K2NKY1M5RTRJUGVVWm9qb2pj?=
 =?utf-8?B?SEhuSlllY2EzVDR0OGVsaGtDZXkrOEVJSjBrdVU2Q3EwVXozMUt3ckJra0Vv?=
 =?utf-8?B?c2kvbEQ4c056M1Rpb2VJUFJlWHJwK2VrUU4rc05CNDF1UjhuSVdVZjU5SEp2?=
 =?utf-8?B?VjVYYzEycnZKWHdNSCtwSGxPQWNWVkthd2dXM1BITFA3Y2F3dW96RXI5ckxX?=
 =?utf-8?B?ZjNhMUhKWFpaa1UxTnl3dzVjMy96K2Jra2VNY1hsNTRzaVlwaXdhYkdDOUtv?=
 =?utf-8?B?OEpEV2p5ZGd2L0EzNXdGTG9yeVdkUFdrYS9wYnBjQWVrcUhkYmhrNVNpUU9p?=
 =?utf-8?Q?P5nOg+Oj2HwtSWTo=3D?=
X-Exchange-RoutingPolicyChecked: lKAYPyD2AuJPZm54Kt2QIsj1QWj65TkUOobQ6MIASnc2ZyjEHwtHr9xp7vD7Qjr/sD3V+1jlodt0Q3Beyp/KyRs6x8oOTOfxDvadqMy5mApXCHl3s3vT5S0GdvPA58Ew29uzls2nn1kNB2du3slIe4Zlwps0JSZw/jCvPZxMAKtclc/ztiPCKaEytWeVkgH+ETccSOTdY9w0nL2Z54MRLvgNZdlwQxoG4MXAP1CrZugZeGKbWsZj45tqqz8L0i8xLIg3gH4h0LO9x0FaMVcuGmzwfvq/FtUzLN80R2HbYb/smXHAAiXwu1Khrj4WEe1XbE37ue2+6MpjtIUuJC6ZQA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 086581b9-830a-423c-02c3-08df546fa007
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:37:31.4441 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GHxO8MVEJmPssTKZyuX13VjImcTXikbHgYxgTjz/hs1Y4UWBgwi4pAxX+F9Yxurp+yOb43OtWixRaZavv/Jw8KGmLbSQcNt5WX5uY2/pe1s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4890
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Add xe_ttm_vram_mgr_add_zone() and xe_vram_pool_create() to carve a
dedicated zone out of the bottom of a tile VRAM region before its
manager is initialized. zones[0], and with it the general pool, is
shrunk from the bottom by the same size, and the manager later creates
a separate buddy allocator for the new zone.

The BAR maps a region from its bottom, so on small BAR only the bottom
is CPU visible. A zone is a single range, so only one zone can span both
the CPU visible and the non-visible part. Keep that zone the general
one: a new zone has to fit in the CPU visible range and leave some of it
to the general pool. Kernel allocations need CPU access, so this also
keeps a kernel pool CPU visible.

The general pool always exists, so only a kernel pool can be created.

The new pool is not used until the caller publishes it in the tile,
e.g. in tile->mem.kernel_vram. Nothing calls xe_vram_pool_create() yet,
a follow-up change will use it to reserve kernel-only VRAM.

v5:
 - Do the split in the VRAM manager zones, the pool only points to the
   new zone (Matthew Auld).
 - Reword commit message (Matthew Auld).
 - Log the new pool with xe_log_info() like the rest of the VRAM setup.
 - Keep only the general pool across the end of the CPU visible range,
   a new zone has to fit below it.
 - Only allow creating a kernel pool.

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 41 +++++++++++++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  2 +
 drivers/gpu/drm/xe/xe_vram.c         | 90 +++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_vram.h         |  2 +
 4 files changed, 134 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 0c7954eaaa4f2..e9824eae1f5b1 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -625,6 +625,47 @@ void xe_ttm_vram_mgr_setup_zones(struct xe_ttm_vram_mgr *mgr, u64 size)
 	mgr->num_zones = 1;
 }
 
+/**
+ * xe_ttm_vram_mgr_add_zone - Carve a new zone out of a region
+ * @mgr: the VRAM manager, not initialized yet
+ * @size: size of the new zone
+ *
+ * Carve the new zone out of the bottom of zones[0] and shrink zones[0] from
+ * the bottom by the same size. Previously added zones stay below the new one.
+ *
+ * Return: the new zone, or NULL if it cannot be added, e.g. because the
+ * manager is already initialized, all zones are in use, @size is not aligned
+ * to %XE_TTM_VRAM_MGR_ZONE_ALIGN or zone 0 is not larger than @size.
+ */
+struct xe_ttm_vram_mgr_zone *
+xe_ttm_vram_mgr_add_zone(struct xe_ttm_vram_mgr *mgr, u64 size)
+{
+	struct xe_ttm_vram_mgr_zone *zone0 = &mgr->zones[0];
+	struct xe_ttm_vram_mgr_zone *zone;
+
+	/* The zones can only change while nothing can be allocated from them */
+	if (ttm_resource_manager_used(&mgr->manager))
+		return NULL;
+
+	/* A manager without zones, e.g. of the device aggregate, cannot split */
+	if (!mgr->num_zones || mgr->num_zones >= XE_TTM_VRAM_MGR_MAX_ZONES)
+		return NULL;
+
+	if (!size || !IS_ALIGNED(size, XE_TTM_VRAM_MGR_ZONE_ALIGN) ||
+	    size >= zone0->size)
+		return NULL;
+
+	zone = &mgr->zones[mgr->num_zones++];
+	*zone = (struct xe_ttm_vram_mgr_zone) {
+		.offset = zone0->offset,
+		.size = size,
+	};
+	zone0->offset += size;
+	zone0->size -= size;
+
+	return zone;
+}
+
 /**
  * xe_ttm_vram_mgr_addr_to_zone - Find the zone containing an address
  * @mgr: the VRAM manager
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
index 5d100759a9727..09e1aa9c75168 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -17,6 +17,8 @@ struct xe_vram_region;
 int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vram);
 void xe_ttm_vram_mgr_setup_zones(struct xe_ttm_vram_mgr *mgr, u64 size);
 struct xe_ttm_vram_mgr_zone *
+xe_ttm_vram_mgr_add_zone(struct xe_ttm_vram_mgr *mgr, u64 size);
+struct xe_ttm_vram_mgr_zone *
 xe_ttm_vram_mgr_addr_to_zone(struct xe_ttm_vram_mgr *mgr, u64 addr);
 void xe_ttm_vram_debugfs_init(struct xe_device *xe, struct dentry *root);
 int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index e6b64faab824f..79e6dfc6b884c 100644
--- a/drivers/gpu/drm/xe/xe_vram.c
+++ b/drivers/gpu/drm/xe/xe_vram.c
@@ -42,6 +42,18 @@ static const char *stringify_vram_binding(enum xe_vram_binding binding)
 	return "Unknown";
 }
 
+static const char *stringify_vram_pool_purpose(enum xe_vram_pool_purpose purpose)
+{
+	switch (purpose) {
+	case XE_VRAM_POOL_GENERAL:
+		return "General";
+	case XE_VRAM_POOL_KERNEL:
+		return "Kernel";
+	}
+
+	return "Unknown";
+}
+
 static bool resource_is_valid(struct pci_dev *pdev, int bar)
 {
 	if (!pci_resource_flags(pdev, bar))
@@ -308,7 +320,8 @@ struct xe_vram_pool *xe_vram_region_alloc_general_pool(struct xe_vram_region *vr
  * xe_vram_tile_alloc_kernel - Initialize the kernel VRAM pool of a tile
  * @tile: the &xe_tile, with its general purpose VRAM pool already allocated
  *
- * Kernel allocations use the general-purpose pool by default.
+ * Kernel allocations use the general pool by default. A kernel only pool with
+ * a zone of its own can be created with xe_vram_pool_create().
  *
  * Return: 0 on success, negative error code on failure.
  */
@@ -382,6 +395,81 @@ static int vram_region_init(struct xe_device *xe, struct xe_vram_region *vram,
 	return 0;
 }
 
+/**
+ * xe_vram_pool_create - Create a VRAM pool backed by a dedicated zone
+ * @vram: the tile VRAM region
+ * @purpose: what allocations from the new pool are for
+ * @size: size of the new pool
+ *
+ * Carve a zone of @size out of the bottom of @vram, see
+ * xe_ttm_vram_mgr_add_zone(), and create a pool backed by it. Only possible
+ * before the region manager is initialized.
+ *
+ * The BAR maps the region from its bottom, so only the general pool, which
+ * spans the rest of the region, may cross the end of the CPU visible range.
+ * The new zone has to fit in the CPU visible range and leave some of it to
+ * the general pool. This also keeps a kernel pool CPU visible, as kernel
+ * allocations need CPU access.
+ *
+ * The general pool always exists, so only a kernel pool can be created.
+ *
+ * The caller has to publish the pool in the tile, e.g. in
+ * &xe_tile.mem.kernel_vram for a kernel-only pool, before any allocation
+ * uses it.
+ *
+ * Return: the new pool, or NULL if it cannot be created.
+ */
+struct xe_vram_pool *xe_vram_pool_create(struct xe_vram_region *vram,
+					 enum xe_vram_pool_purpose purpose, u64 size)
+{
+	struct xe_ttm_vram_mgr_zone *zone0 = &vram->ttm.zones[0];
+	struct xe_device *xe = vram->xe;
+	struct xe_ttm_vram_mgr_zone *zone;
+	struct xe_vram_pool *pool;
+
+	switch (purpose) {
+	case XE_VRAM_POOL_KERNEL:
+		break;
+	default:
+		xe_log_err(xe, VRAM, -EINVAL, "%s[%u]: cannot create a %s VRAM pool\n",
+			   stringify_vram_binding(vram->binding), vram->id,
+			   stringify_vram_pool_purpose(purpose));
+		return NULL;
+	}
+
+	/* Rejected by xe_ttm_vram_mgr_add_zone() as well, checked first for the math below */
+	if (!vram->ttm.num_zones || !size || size >= zone0->size)
+		return NULL;
+
+	/* Only the general pool may cross the end of the CPU visible range */
+	if (zone0->offset + size >= vram->io_size) {
+		xe_log_err(xe, VRAM, -ENOSPC,
+			   "%s[%u]: no room for a %s VRAM pool of 0x%llx bytes in the CPU visible range\n",
+			   stringify_vram_binding(vram->binding), vram->id,
+			   stringify_vram_pool_purpose(purpose), size);
+		return NULL;
+	}
+
+	pool = vram_pool_alloc(vram, purpose, NULL);
+	if (!pool)
+		return NULL;
+
+	zone = xe_ttm_vram_mgr_add_zone(&vram->ttm, size);
+	if (!zone) {
+		drmm_kfree(&xe->drm, pool);
+		return NULL;
+	}
+	pool->zone = zone;
+
+	xe_log_info(xe, VRAM,
+		    "%s[%u]: created %s VRAM pool in zone %u: offset=0x%llx size=0x%llx\n",
+		    stringify_vram_binding(vram->binding), vram->id,
+		    stringify_vram_pool_purpose(purpose),
+		    (unsigned int)(zone - vram->ttm.zones), zone->offset, zone->size);
+
+	return pool;
+}
+
 /**
  * xe_vram_pool_place - Fill in the TTM placement of a pool
  * @pool: the VRAM pool
diff --git a/drivers/gpu/drm/xe/xe_vram.h b/drivers/gpu/drm/xe/xe_vram.h
index 904a52c54d578..62de2abb0a172 100644
--- a/drivers/gpu/drm/xe/xe_vram.h
+++ b/drivers/gpu/drm/xe/xe_vram.h
@@ -21,6 +21,8 @@ int xe_vram_probe(struct xe_device *xe);
 struct xe_vram_region *xe_vram_region_alloc_device(struct xe_device *xe);
 struct xe_vram_region *xe_vram_region_alloc_tile(struct xe_device *xe, u8 id);
 struct xe_vram_pool *xe_vram_region_alloc_general_pool(struct xe_vram_region *vram);
+struct xe_vram_pool *xe_vram_pool_create(struct xe_vram_region *vram,
+					 enum xe_vram_pool_purpose purpose, u64 size);
 int xe_vram_tile_alloc_kernel(struct xe_tile *tile);
 
 void xe_vram_pool_place(const struct xe_vram_pool *pool, struct ttm_place *place);
-- 
2.34.1

