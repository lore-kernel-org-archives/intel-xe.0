Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8DD606A321
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VJReNf5j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A26A910EEBB;
	Mon,  7 Dec 2026 14:37:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED0BA10EEBB
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 14:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796654257; x=1828190257;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=VihRu/BtzjGaC8hk367x/08dGMil8UvkUoM9zra+rgE=;
 b=VJReNf5jXbpO6qQE308i3axNO5OZfRlg4CAwlSyEUPhGehC9M7gawrhI
 1lqE8LeULeDRbYhzzNdpzMlCA+Is7J4hjQloTsbtvnXeNSm1kNGNyjs4R
 bvJWNefe4aid0a9FyUGp0Y/ooWp84KxkxnlQTnLFTOI0aj+DZ/r78VdmK
 8kw7iw5TRzrDyjoQb/8LLfGHocLSPG4uJV2sxSBXgcKJI5/eYpHMckKId
 f+uDuCe9NjRssXdB6WrIfS73JxTEffu+mTL49fuhjVL5RtL53mWI8hbuU
 7qO50kGBxOzsTJs8UUTF049K3r8001FR6doLjjiEJhjAN07Wwc9X99wZc A==;
X-CSE-ConnectionGUID: hn3nVVwlTkafbzAi8F5z5g==
X-CSE-MsgGUID: 4L8nVZ+ASmuaNXRChpNWgg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5580471"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5580471"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:36 -0800
X-CSE-ConnectionGUID: n0pgMmjAQzCiA1zCvB1ucw==
X-CSE-MsgGUID: I6i/7nbPQtKH5OvgSO+/DQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14737481"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:37 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:36 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 06:37:36 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.53) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OQa8tTu/XwTopqXX5tiIt71nT48Ub1/yI82h0lC/zvnNbgT8NYm2Un4H3WAb9Kl/VyOtkATL2K8Zwdm/fAsy08RZ3o+bBUWBY5ESXpx8jfF8ftE6wEHfCmSWvanvdM1W0jLhjGM2HokdpvCCKhyj/cap7mojDRaHAXZqvbKVKJnLOdGg+/1ELee8zz4dAK/XPw+npx6EnSs/6jrwusLemroTUSON106lvil1nmh/bEVXsxA0eVSxcWH/vJZPJhcZoW5qb/zENgDIz+9YiV3SMbRKWpAeOp6jvKQubuEUFsbJ0vQxBZ/Czmvd/lIkLjZPsu9dKGjKCdzSgNev1p339w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VihRu/BtzjGaC8hk367x/08dGMil8UvkUoM9zra+rgE=;
 b=xNia3LWUJ6V2mUCw6Vk/08IAVR56b3CwysYd1NoWeZ+tAma0k7hJuP2nPyF+OBR8W8kGviqquGbgS0Rrp6gsxEXgu7nvfhblUN+uM5T0rJGxGMTaCnofFz8jJ6We4+3VYl2rRcPtqV2Sy355H03o0Eo/l5JUKCLgs+KjNs/aPQ4bnW0nc+Gi0ejNhCOd1ruYGwJAq+GTVc0q/oVSnt6aSeP472fbNwDMFcZcCC5PN/0qRODTPaRrS/gj6zSOgdWi1pm62c6jL7q6nrGtJpdiXfCoJO7R+d0k2DY0azmWAa5/2baZ4BjUcol2kNWLcO2CiT0Hnffc7iG537YWPfSP1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SA2PR11MB4890.namprd11.prod.outlook.com (2603:10b6:806:117::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:37:27 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:37:27 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Brost" <matthew.brost@intel.com>, Matthew Auld <matthew.auld@intel.com>
Subject: [PATCH v5 5/8] drm/xe/ttm: Back each VRAM zone with its own buddy
 allocator
Date: Mon,  7 Dec 2026 15:36:57 +0100
Message-Id: <20261207143700.833625-6-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207143700.833625-1-piotr.piorkowski@intel.com>
References: <20261207143700.833625-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU7P251CA0002.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:10:551::26) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SA2PR11MB4890:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a3f3620-3c77-4e2e-a88b-08df546f9d64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261102130727099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|261009223327099003|261009221727099003|261009220027099003|261009221227099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: e0aydIpaQ0xDjYNI3iZLdI3mpd/8mRtnY3OqWt5/1R3dgAHaelwRGaRTGqLJUcPVmKhorwyvGxMCaw4hs9Ewk8Nlyiuoh9/o9XZV+UdsDh/+q4jNjLPT8KEVeW9f81E0Epkn/1GxxTBOoMIyEoxMBsBnHtilbrf8Yin2pV472WJ4lyDjVTtHykgd8N2NBpuUh56CndquCfYsWcLV8mE5FUpY+mgIvw33moRdrKOHEyuIswq10sgMKVYGu/ygo342TfLc4NiKu6Zh80B6sgLDG1MTkVt5XtG4rpmtrPXPqk59vnzXe5H0N/ATNkXPXWWqW+2/AEhDEat58Rsu/crMuE43Ku+hOWYH/BnBoAkhrI4jmrP9VqfWTRzsWOha+8V82dHBjf4PbrS3ONld6zSOxhgYp+g48w7+VepPdMr+8arS3Otpvp/+LsjFY6eTDBjiGPdXx9L/mrIXqb3mUIbe0pEkkjU7ax+J8zwBYZ+9h2u/CJQZjU+lfsHiKlCaYekaloXzA+hcDD/rmdPMh+kleT16jJNBhExQzGvWe57AbAhwpvZfqAdspdZ5/3PtZv7fIdBpTZsux5IrJJGaYjGesFqF9lOkCiKKLAhfrMyrjlgd04D9xrTwwYEgoYMZ3lEGNsIzReVITACsUNiUs+19J/FL7V/HXjzC/grDvax7f5E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261102130727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261009223327099003)(261009221727099003)(261009220027099003)(261009221227099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2YwZlJTZVZjU1lscG9pVzI2Z3loZTRpSUpIZGFEYzlQdXBvbXBEVXFudE9i?=
 =?utf-8?B?WEd5RUtydysxbEZoTkJaOC9vb2QxNXhLajMvdWpBSjJFQWh3bWFLV1RnTVBY?=
 =?utf-8?B?NDN5MHFwYStnWi9kUDJGU1JISnlNV1Q4YnFMQ2ZqRWcrOFN1YStOekI3azNK?=
 =?utf-8?B?a1N3YmZaelh1aGxFb1VESmV4RHhpZmc0RW5MbkNFcXN2bHFING5DaWpXZnpU?=
 =?utf-8?B?ckJNalJaOXVndnhjZHJQNnJVYlozL3RscWtyKzR2ZVFwWGttSldXcitwTG16?=
 =?utf-8?B?eGw3WnlMUC9TNWJ3cGhRRklwdGFuQS9XTExKRlAyOEswS1BaMlp3SC91WVJi?=
 =?utf-8?B?MHVjbkVGOVpGL0VpeTV3bU8yOWtJa0ZTc1liV1AvM2ZudjU1L2tjMUZTbk5v?=
 =?utf-8?B?Z1JTbUJOV3dha2tZbkRkTjN1SXJCb3A5WW1nOERCdU1UVE9Za3FjdWtSQklt?=
 =?utf-8?B?SWtucmN4b0NxUmtySzBjdk01L1RRRWVyMnpTZUViYnAvNHN4V2FkN1BWYWlH?=
 =?utf-8?B?VXJnYVFXekh4akxJbXZpanZaZS95cVg2a3QvRXJBOUhRdFR3cUxJN3M5dkdl?=
 =?utf-8?B?bERseGJhd044RTNmaytlM3JPeXJtYjNJTlVvMC9TSU5xNVVsZzM3aVV4bTZt?=
 =?utf-8?B?eVVUT2E0MG83YUNwU01Xd1MwUnJzWEVaNHNySVJDZ3hTTHMrMHFnTzVjbElJ?=
 =?utf-8?B?WWhPOXZPQ01OZVdOSG5tTEkrNldDZlV0OENwUGtQU0hyU2xwREFFSThxNnMy?=
 =?utf-8?B?cjQwQlVlTmVTUnFVR2srdlFEQTI2RjhhOEU2N0NvOGZXVlNPeEhkb3hncEc3?=
 =?utf-8?B?dS8zcUE5UExJeXhZNnFkanNUUXIvUVNYWVZiZXMvSU8yeURGL0N0UEk0SnYz?=
 =?utf-8?B?TmgrcmpQYmY4djd0U1dsYS9EY1BtTmczZnYvSUp4TGZCVHE0NkZHWWJOUmsx?=
 =?utf-8?B?OEpaVTNnYzJTS3E2cmRTL0xEMktGVmdWVFkrTlgrMmFoR0hWcW1NWFNPekhz?=
 =?utf-8?B?Nm1kU2VXN2ZyWUpEY3oyYjhWcmVnU1FRbVB2WXZ4dGlVOE5TZSsvYzIxc04z?=
 =?utf-8?B?OFdrSVRST0ZiSnFxb2hiV2R4aGVFQ0FWZkwxMm1VSWlWcDFkQk9DbkMrM084?=
 =?utf-8?B?dG5qZk1SMmtxWnRCZFFMM2s5US9FY2NhblYyc2FXK1BjQ2ltZXFnRlBwaWMz?=
 =?utf-8?B?a0VNL2xvaFVXanJYeGxEYkNieERITGUrVThlQWsvenNkN0F4VDMrWmtwQ3RY?=
 =?utf-8?B?RW9ocHJtUjI1TTZCZ084YW1qcUFxbUdQaVJReWluTWtRWHFhRHZIL2s2YU9N?=
 =?utf-8?B?YWMwSE1TcForZHBxWXJPT3Y0U3VGU3R0S1lHaUhLVDdUdjBBeXNPTk8xZWhN?=
 =?utf-8?B?YTBSa1lOSW1iSE1xT1R2S05Sc0hwRlkwVk84dWNpSWNWcWkxai9HRUtBamlS?=
 =?utf-8?B?RTB1NjZBYlFPOXpGSlBCSEpQQlYzRUVQUkhob2V5b3BPQTdkZk9LMkVxL3JL?=
 =?utf-8?B?Sm5MOElNVzgxazJ3bGVEcmFhaEVsRVduZnBvcUtxU2cxT3IwVXpjaE5GeGg0?=
 =?utf-8?B?NFRvZm1tZkI0T3BtWmNvL3Y4WXVoZEJhOHZ4M3dDMWZxVjFONDkyMU1HcU44?=
 =?utf-8?B?SG0rZnhWcUpKNS9IR01PNW9LTjAzSlA3Qm4wL3hUWjZPVDE3Y3NwQ1hiOUdF?=
 =?utf-8?B?NitVR3VmMElPKzE5ZVcrZUpTeVc2YWF5T05YZ1M4RlJwS2laRURuNVBTQldz?=
 =?utf-8?B?azc4dUhPOXIzV3MwWTJlQ0xLR2tjZ0tWWUhsSXNocktoQlZXeDFmY1FsaFJU?=
 =?utf-8?B?RWFNZjhWNSt6SGRhejZRd3BjU0lML2p0QlJUdVZIUUROQk5vK1B6OVRhdGht?=
 =?utf-8?B?Wllxd0wxS3BlSFloMTRiazFWSmVuWmtuOHUrRG9nSG12N0l5S2U2c0UvN01a?=
 =?utf-8?B?eVZDVUVWQnFQdGtVZ1g3Wkw5OGZ2R1daOUdZaHprNHF4bC9TV2tPelk1cjhJ?=
 =?utf-8?B?WTFTdlVYd2lGQmR5ajZRRk9QcGdIdlBkZWFMYjYxdlcwamdTMmVLencvWjJG?=
 =?utf-8?B?QXdRYVJDY2J0ZXVrcFd0SHBpaDRRMmlHcHZOeVhoRFVSMG9KOFhNT3pySGtR?=
 =?utf-8?B?WFkvVDM3Z1Z3UVBGWkE4bzQyYjNGNzdvTWRKeEhhUFVOM3RQWGdBYlNxWTdo?=
 =?utf-8?B?VE9aNnhqN0I1OEdmME1nOEI3UmdkSDVxUVc5MFJ2Z05BSWRwK0NTbzcwd0Ux?=
 =?utf-8?B?NmhTOEVqUU9vS3QwcEVHTTRITVgvM2pUVGgyTzhCMmZLOVRWek45dFJPczdV?=
 =?utf-8?B?NU5HaHpVWG1qNzFRcjUyMGxiWkNYdnZ6ZzdnSmtKd2RBMUNXeTNlUE1xTEdK?=
 =?utf-8?Q?bb2Od00S6Qe4h7sU=3D?=
X-Exchange-RoutingPolicyChecked: Ptz62wENDX+2Tz+5Ahb/kXrAVbcaUxLv8ks+jbbFF2wjq+dkfMuEyYp53ezUXKf5f2o6cNzSoC+Y9xXFRdi4qkvFebRxi8uJA8o/Y3MRiSpNVUKwXYwCqcr3UKMWxIv4q8ODHRDB6+XNL+15OV3cDJVIzcPXJwI7Pai+7+CHvHZpm73CULmSWU5v76GwUyzLDb4m9MIqxJc21qE32Imai2FZjMQEJwzVQaDaZ6ywlpNT9llbcEpDXf4oUJJY0Iow1iM/faRhjowZ2ILOrfnR4go5eGbGyaQ7ETjeuyR71KM9CgHhZQtnswod4azRRVjbij/JZ+qxi8MXkUl8NiYG/g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a3f3620-3c77-4e2e-a88b-08df546f9d64
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:37:27.1322 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jC6QatPXZPkqw4Sha9iu8JzOAcLsdEJuIbfozx9j59ssamZPyj2fEJ9/h/cIWgC2TSvL6MaKmeW7gScLgLfxwwTJ71MQhomLkbRmQaTUQZE=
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

Replace the region-wide mgr->mm with one gpu_buddy per
xe_ttm_vram_mgr_zone. An allocation whose [fpfn, lpfn) covers a whole
zone is now served by that zone's buddy without
GPU_BUDDY_RANGE_ALLOCATION, while narrower ranges (e.g. CPU visible
allocations on small BAR) still use range allocation inside the zone
that contains them.

Buddy block offsets become zone relative, so add
xe_ttm_vram_mgr_block_offset() and xe_ttm_vram_mgr_block_size() and
carry the zone through xe_res_cursor, SVM pfn population and RAS page
offlining.

Clamping a placement to a zone can leave an empty range, e.g. when the
CPU visible range on small BAR ends below the zone. Reject it early with
-E2BIG instead of underflowing the size check and the zone relative
offsets.

DRM_XE_DEVICE_QUERY_MEM_REGIONS and the PF free LMEM accounting now take
size and usage from the tile's general pool rather than from the whole
TTM manager, and CPU visible usage is tracked per zone.

All zones of a region still share one TTM manager and LRU, so eviction
for one zone walks BOs of the other zones as well. They are skipped by
xe_ttm_vram_mgr_intersects() and xe_ttm_vram_mgr_compatible() by
comparing the place with the zone of the resource, without walking its
blocks. An allocation larger than the free space, or the free CPU visible
space, of its zone fails early.

Every tile still has a single zone, so no functional change is expected.

v5:
 - Take the zone layout from the manager instead of the region pools, and
   report usage per pool through its zone (Matthew Auld).
 - Reword commit message (Matthew Auld).
 - Move the zero lpfn fix in intersects/compatible to a separate patch.
 - Find the zone for a range in a single pass.
 - Compare the place with the zone of the resource in intersects/compatible
   before walking the blocks, and fail early when the zone has not enough
   free space or, for a CPU visible allocation, not enough free CPU
   visible space.

Suggested-by: Matthew Brost <matthew.brost@intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_query.c              |  24 +-
 drivers/gpu/drm/xe/xe_res_cursor.h         |  44 +--
 drivers/gpu/drm/xe/xe_svm.c                |  16 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c       | 350 +++++++++++++++------
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h       |  51 ++-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h |   2 -
 6 files changed, 342 insertions(+), 145 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_query.c b/drivers/gpu/drm/xe/xe_query.c
index 231a4bfe6eece..368cc42515301 100644
--- a/drivers/gpu/drm/xe/xe_query.c
+++ b/drivers/gpu/drm/xe/xe_query.c
@@ -284,6 +284,17 @@ static int query_mem_regions(struct xe_device *xe,
 	for (i = XE_PL_VRAM0; i <= XE_PL_VRAM1; ++i) {
 		man = ttm_manager_type(&xe->ttm, i);
 		if (man) {
+			/* Only the general pool of a tile is available to userspace */
+			struct xe_vram_pool *pool = xe->tiles[i - XE_PL_VRAM0].mem.vram;
+			u64 total_size;
+			u64 visible_size;
+			u64 used_visible;
+			u64 used;
+
+			xe_assert(xe, pool->region->placement == i);
+			xe_ttm_vram_get_pool_sizes(pool, &total_size, &visible_size);
+			xe_ttm_vram_get_pool_used(pool, &used, &used_visible);
+
 			mem_regions->mem_regions[mem_regions->num_mem_regions].mem_class =
 				DRM_XE_MEM_REGION_CLASS_VRAM;
 			mem_regions->mem_regions[mem_regions->num_mem_regions].instance =
@@ -292,16 +303,13 @@ static int query_mem_regions(struct xe_device *xe,
 				xe->info.vram_flags & XE_VRAM_FLAGS_NEED64K ?
 				SZ_64K : PAGE_SIZE;
 			mem_regions->mem_regions[mem_regions->num_mem_regions].total_size =
-				man->size;
-
-			xe_ttm_vram_get_used(man,
-					     &mem_regions->mem_regions
-					     [mem_regions->num_mem_regions].used,
-					     &mem_regions->mem_regions
-					     [mem_regions->num_mem_regions].cpu_visible_used);
+				total_size;
 
+			mem_regions->mem_regions[mem_regions->num_mem_regions].used = used;
+			mem_regions->mem_regions[mem_regions->num_mem_regions].cpu_visible_used =
+				used_visible;
 			mem_regions->mem_regions[mem_regions->num_mem_regions].cpu_visible_size =
-				xe_ttm_vram_get_cpu_visible_size(man);
+				visible_size;
 			mem_regions->num_mem_regions++;
 		}
 	}
diff --git a/drivers/gpu/drm/xe/xe_res_cursor.h b/drivers/gpu/drm/xe/xe_res_cursor.h
index c3a037e5f34e2..f3f0d8841f4e5 100644
--- a/drivers/gpu/drm/xe/xe_res_cursor.h
+++ b/drivers/gpu/drm/xe/xe_res_cursor.h
@@ -57,8 +57,13 @@ struct xe_res_cursor {
 	struct scatterlist *sgl;
 	/** @dma_addr: Current element in a struct drm_pagemap_addr array */
 	const struct drm_pagemap_addr *dma_addr;
-	/** @mm: Buddy allocator for VRAM cursor */
-	struct gpu_buddy *mm;
+	/**
+	 * @zone: VRAM zone @node was allocated from
+	 *
+	 * Needed to get the region offset and the size of a buddy block, see
+	 * xe_ttm_vram_mgr_block_offset(). Only valid for the VRAM memory types.
+	 */
+	struct xe_ttm_vram_mgr_zone *zone;
 	/**
 	 * @dma_start: DMA start address for the current segment.
 	 * This may be different to @dma_addr.addr since elements in
@@ -69,14 +74,6 @@ struct xe_res_cursor {
 	u64 dma_seg_size;
 };
 
-static struct gpu_buddy *xe_res_get_buddy(struct ttm_resource *res)
-{
-	struct ttm_resource_manager *mgr;
-
-	mgr = ttm_manager_type(res->bo->bdev, res->mem_type);
-	return &to_xe_ttm_vram_mgr(mgr)->mm;
-}
-
 /**
  * xe_res_first - initialize a xe_res_cursor
  *
@@ -107,16 +104,18 @@ static inline void xe_res_first(struct ttm_resource *res,
 		cur->size = size;
 		cur->remaining = size;
 		cur->node = NULL;
-		cur->mm = NULL;
+		cur->zone = NULL;
 		break;
 	}
 	case XE_PL_VRAM0:
 	case XE_PL_VRAM1: {
+		struct xe_ttm_vram_mgr_resource *vres =
+			to_xe_ttm_vram_mgr_resource(res);
+		struct xe_ttm_vram_mgr_zone *zone = vres->zone;
 		struct gpu_buddy_block *block;
 		struct list_head *head, *next;
-		struct gpu_buddy *mm = xe_res_get_buddy(res);
 
-		head = &to_xe_ttm_vram_mgr_resource(res)->blocks;
+		head = &vres->blocks;
 
 		block = list_first_entry_or_null(head,
 						 struct gpu_buddy_block,
@@ -124,8 +123,8 @@ static inline void xe_res_first(struct ttm_resource *res,
 		if (!block)
 			goto fallback;
 
-		while (start >= gpu_buddy_block_size(mm, block)) {
-			start -= gpu_buddy_block_size(mm, block);
+		while (start >= xe_ttm_vram_mgr_block_size(zone, block)) {
+			start -= xe_ttm_vram_mgr_block_size(zone, block);
 
 			next = block->link.next;
 			if (next != head)
@@ -133,9 +132,9 @@ static inline void xe_res_first(struct ttm_resource *res,
 						   link);
 		}
 
-		cur->mm = mm;
-		cur->start = gpu_buddy_block_offset(block) + start;
-		cur->size = min(gpu_buddy_block_size(mm, block) - start,
+		cur->zone = zone;
+		cur->start = xe_ttm_vram_mgr_block_offset(zone, block) + start;
+		cur->size = min(xe_ttm_vram_mgr_block_size(zone, block) - start,
 				size);
 		cur->remaining = size;
 		cur->node = block;
@@ -152,6 +151,7 @@ static inline void xe_res_first(struct ttm_resource *res,
 	cur->size = size;
 	cur->remaining = size;
 	cur->node = NULL;
+	cur->zone = NULL;
 	cur->mem_type = XE_PL_TT;
 	XE_WARN_ON(res && start + size > res->size);
 }
@@ -311,15 +311,15 @@ static inline void xe_res_next(struct xe_res_cursor *cur, u64 size)
 		block = list_entry(next, struct gpu_buddy_block, link);
 
 
-		while (start >= gpu_buddy_block_size(cur->mm, block)) {
-			start -= gpu_buddy_block_size(cur->mm, block);
+		while (start >= xe_ttm_vram_mgr_block_size(cur->zone, block)) {
+			start -= xe_ttm_vram_mgr_block_size(cur->zone, block);
 
 			next = block->link.next;
 			block = list_entry(next, struct gpu_buddy_block, link);
 		}
 
-		cur->start = gpu_buddy_block_offset(block) + start;
-		cur->size = min(gpu_buddy_block_size(cur->mm, block) - start,
+		cur->start = xe_ttm_vram_mgr_block_offset(cur->zone, block) + start;
+		cur->size = min(xe_ttm_vram_mgr_block_size(cur->zone, block) - start,
 				cur->remaining);
 		cur->node = block;
 		break;
diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index 1f6159e97d910..aafdbea2ecb74 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -804,28 +804,22 @@ static u64 block_offset_to_pfn(struct drm_pagemap *dpagemap, u64 offset)
 	return PHYS_PFN(offset + xpagemap->hpa_base);
 }
 
-static struct gpu_buddy *vram_to_buddy(struct xe_vram_region *vram)
-{
-	return &vram->ttm.mm;
-}
-
 static int xe_svm_populate_devmem_pfn(struct drm_pagemap_devmem *devmem_allocation,
 				      unsigned long npages, unsigned long *pfn)
 {
 	struct xe_bo *bo = to_xe_bo(devmem_allocation);
 	struct ttm_resource *res = bo->ttm.resource;
-	struct list_head *blocks = &to_xe_ttm_vram_mgr_resource(res)->blocks;
-	struct xe_vram_region *vr = xe_map_resource_to_region(res);
-	struct gpu_buddy *buddy = vram_to_buddy(vr);
+	struct xe_ttm_vram_mgr_resource *vres = to_xe_ttm_vram_mgr_resource(res);
 	struct gpu_buddy_block *block;
 	int j = 0;
 
-	list_for_each_entry(block, blocks, link) {
+	list_for_each_entry(block, &vres->blocks, link) {
+		u64 offset = xe_ttm_vram_mgr_block_offset(vres->zone, block);
 		u64 block_pfn = block_offset_to_pfn(devmem_allocation->dpagemap,
-						    gpu_buddy_block_offset(block));
+						    offset);
 		int i;
 
-		for (i = 0; i < gpu_buddy_block_size(buddy, block) >> PAGE_SHIFT; ++i)
+		for (i = 0; i < xe_ttm_vram_mgr_block_size(vres->zone, block) >> PAGE_SHIFT; ++i)
 			pfn[j++] = block_pfn + i;
 	}
 
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index bc01feb005f29..0c7954eaaa4f2 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -37,8 +37,9 @@ xe_ttm_vram_mgr_first_block(struct list_head *list)
 	return list_first_entry_or_null(list, struct gpu_buddy_block, link);
 }
 
-static inline bool xe_is_vram_mgr_blocks_contiguous(struct gpu_buddy *mm,
-						    struct list_head *head)
+static inline bool
+xe_is_vram_mgr_blocks_contiguous(struct xe_ttm_vram_mgr_zone *zone,
+				 struct list_head *head)
 {
 	struct gpu_buddy_block *block;
 	u64 start, size;
@@ -48,28 +49,61 @@ static inline bool xe_is_vram_mgr_blocks_contiguous(struct gpu_buddy *mm,
 		return false;
 
 	while (head != block->link.next) {
-		start = gpu_buddy_block_offset(block);
-		size = gpu_buddy_block_size(mm, block);
+		start = xe_ttm_vram_mgr_block_offset(zone, block);
+		size = xe_ttm_vram_mgr_block_size(zone, block);
 
 		block = list_entry(block->link.next, struct gpu_buddy_block,
 				   link);
-		if (start + size != gpu_buddy_block_offset(block))
+		if (start + size != xe_ttm_vram_mgr_block_offset(zone, block))
 			return false;
 	}
 
 	return true;
 }
 
-static int xe_ttm_vram_buddy_alloc(struct xe_ttm_vram_mgr *mgr, u64 start,
+/*
+ * Find the zone containing the [start, end) range of the VRAM region. Zones
+ * do not overlap, so at most one zone can contain the range. exact is set if
+ * the range covers the whole zone, in which case the caller does not need
+ * GPU_BUDDY_RANGE_ALLOCATION.
+ */
+static struct xe_ttm_vram_mgr_zone *
+xe_ttm_vram_mgr_select_zone(struct xe_ttm_vram_mgr *mgr, u64 start, u64 end,
+			    bool *exact)
+{
+	unsigned int i;
+
+	for (i = 0; i < mgr->num_zones; ++i) {
+		struct xe_ttm_vram_mgr_zone *zone = &mgr->zones[i];
+		u64 zone_end = zone->offset + zone->size;
+
+		if (start >= zone->offset && end <= zone_end) {
+			*exact = start == zone->offset && end == zone_end;
+			return zone;
+		}
+	}
+
+	return NULL;
+}
+
+/*
+ * Allocate from the [start, end) range of the VRAM region in zone. The range
+ * must be inside the zone and is converted to zone relative offsets for its
+ * buddy allocator.
+ */
+static int xe_ttm_vram_buddy_alloc(struct xe_ttm_vram_mgr *mgr,
+				   struct xe_ttm_vram_mgr_zone *zone, u64 start,
 				   u64 end, u64 size, u64 min_page_size,
 				   struct list_head *blocks, unsigned long flags,
 				   struct ttm_resource *res, u64 *used_visible)
 {
-	struct gpu_buddy *mm = &mgr->mm;
 	struct gpu_buddy_block *block;
 	int err;
 
-	err = gpu_buddy_alloc_blocks(mm, start, end, size, min_page_size, blocks, flags);
+	err = gpu_buddy_alloc_blocks(&zone->mm,
+				     start - zone->offset,
+				     end - zone->offset,
+				     size, min_page_size, blocks, flags);
 	if (err)
 		return err;
 
@@ -88,10 +122,11 @@ static int xe_ttm_vram_buddy_alloc(struct xe_ttm_vram_mgr *mgr, u64 start,
 		*used_visible = size;
 	} else {
 		list_for_each_entry(block, blocks, link) {
-			u64 blk_start = gpu_buddy_block_offset(block);
+			u64 blk_start = xe_ttm_vram_mgr_block_offset(zone, block);
 
 			if (blk_start < mgr->visible_size) {
-				u64 blk_end = blk_start + gpu_buddy_block_size(mm, block);
+				u64 blk_end = blk_start +
+					xe_ttm_vram_mgr_block_size(zone, block);
 
 				*used_visible += min(blk_end, mgr->visible_size) - blk_start;
 			}
@@ -99,9 +134,20 @@ static int xe_ttm_vram_buddy_alloc(struct xe_ttm_vram_mgr *mgr, u64 start,
 	}
 
 	mgr->visible_avail -= *used_visible;
+	zone->used_visible += *used_visible;
 	return 0;
 }
 
+/* The CPU visible range starts at the beginning of the region */
+static u64 zone_visible_size(const struct xe_ttm_vram_mgr *mgr,
+			     const struct xe_ttm_vram_mgr_zone *zone)
+{
+	u64 end = zone->offset + zone->size;
+
+	return zone->offset < mgr->visible_size ?
+	       min(end, mgr->visible_size) - zone->offset : 0;
+}
+
 static int xe_ttm_vram_mgr_new(struct ttm_resource_manager *man,
 			       struct ttm_buffer_object *tbo,
 			       const struct ttm_place *place,
@@ -109,17 +155,20 @@ static int xe_ttm_vram_mgr_new(struct ttm_resource_manager *man,
 {
 	struct xe_ttm_vram_mgr *mgr = to_xe_ttm_vram_mgr(man);
 	struct xe_ttm_vram_mgr_resource *vres;
-	struct gpu_buddy *mm = &mgr->mm;
+	struct xe_ttm_vram_mgr_zone *zone;
 	u64 size, min_page_size;
 	unsigned long lpfn;
+	bool exact;
 	int err;
 
 	lpfn = place->lpfn;
 	if (!lpfn || lpfn > man->size >> PAGE_SHIFT)
 		lpfn = man->size >> PAGE_SHIFT;
 
-	if (tbo->base.size >> PAGE_SHIFT > (lpfn - place->fpfn))
-		return -E2BIG; /* don't trigger eviction for the impossible */
+	/* don't trigger eviction for the impossible */
+	if (place->fpfn >= lpfn ||
+	    tbo->base.size >> PAGE_SHIFT > (lpfn - place->fpfn))
+		return -E2BIG;
 
 	vres = kzalloc_obj(*vres);
 	if (!vres)
@@ -135,13 +184,21 @@ static int xe_ttm_vram_mgr_new(struct ttm_resource_manager *man,
 
 	INIT_LIST_HEAD(&vres->blocks);
 
+	zone = xe_ttm_vram_mgr_select_zone(mgr, (u64)place->fpfn << PAGE_SHIFT,
+					   (u64)lpfn << PAGE_SHIFT, &exact);
+	if (!zone) {
+		err = -ENOSPC;
+		goto error_fini;
+	}
+	vres->zone = zone;
+
 	if (place->flags & TTM_PL_FLAG_TOPDOWN)
 		vres->flags |= GPU_BUDDY_TOPDOWN_ALLOCATION;
 
 	if (place->flags & TTM_PL_FLAG_CONTIGUOUS)
 		vres->flags |= GPU_BUDDY_CONTIGUOUS_ALLOCATION;
 
-	if (place->fpfn || lpfn != man->size >> PAGE_SHIFT)
+	if (!exact)
 		vres->flags |= GPU_BUDDY_RANGE_ALLOCATION;
 
 	if (WARN_ON(!vres->base.size)) {
@@ -154,23 +211,35 @@ static int xe_ttm_vram_mgr_new(struct ttm_resource_manager *man,
 	if (tbo->page_alignment)
 		min_page_size = (u64)tbo->page_alignment << PAGE_SHIFT;
 
-	if (WARN_ON(min_page_size < mm->chunk_size)) {
+	if (WARN_ON(min_page_size < zone->mm.chunk_size)) {
 		err = -EINVAL;
 		goto error_fini;
 	}
 
+	/*
+	 * Buddy offsets are relative to the zone, so an allocation aligned
+	 * within the zone is only aligned in the region if the zone offset is
+	 * aligned too.
+	 */
+	if (!IS_ALIGNED(zone->offset, min_page_size)) {
+		err = -ENOSPC;
+		goto error_fini;
+	}
+
 	if (WARN_ON(!IS_ALIGNED(size, min_page_size))) {
 		err = -EINVAL;
 		goto error_fini;
 	}
 
 	mutex_lock(&mgr->lock);
-	if (lpfn <= mgr->visible_size >> PAGE_SHIFT && size > mgr->visible_avail) {
+	if (size > zone->mm.avail ||
+	    (lpfn <= mgr->visible_size >> PAGE_SHIFT &&
+	     size > zone_visible_size(mgr, zone) - zone->used_visible)) {
 		err = -ENOSPC;
 		goto error_unlock;
 	}
 
-	err = xe_ttm_vram_buddy_alloc(mgr, (u64)place->fpfn << PAGE_SHIFT,
+	err = xe_ttm_vram_buddy_alloc(mgr, zone, (u64)place->fpfn << PAGE_SHIFT,
 				      (u64)lpfn << PAGE_SHIFT, size,
 				      min_page_size, &vres->blocks, vres->flags,
 				      &vres->base, &vres->used_visible_size);
@@ -179,7 +248,7 @@ static int xe_ttm_vram_mgr_new(struct ttm_resource_manager *man,
 	mutex_unlock(&mgr->lock);
 
 	if (!(vres->base.placement & TTM_PL_FLAG_CONTIGUOUS) &&
-	    xe_is_vram_mgr_blocks_contiguous(mm, &vres->blocks))
+	    xe_is_vram_mgr_blocks_contiguous(zone, &vres->blocks))
 		vres->base.placement |= TTM_PL_FLAG_CONTIGUOUS;
 
 	/*
@@ -191,7 +260,8 @@ static int xe_ttm_vram_mgr_new(struct ttm_resource_manager *man,
 								 typeof(*block),
 								 link);
 
-		vres->base.start = gpu_buddy_block_offset(block) >> PAGE_SHIFT;
+		vres->base.start =
+			xe_ttm_vram_mgr_block_offset(zone, block) >> PAGE_SHIFT;
 	} else {
 		vres->base.start = XE_BO_INVALID_OFFSET;
 	}
@@ -208,6 +278,7 @@ static int xe_ttm_vram_mgr_new(struct ttm_resource_manager *man,
 }
 
 static void xe_ttm_vram_buddy_free(struct xe_ttm_vram_mgr *mgr,
+				   struct xe_ttm_vram_mgr_zone *zone,
 				   struct list_head *blocks,
 				   u64 used_visible)
 {
@@ -215,8 +286,9 @@ static void xe_ttm_vram_buddy_free(struct xe_ttm_vram_mgr *mgr,
 
 	list_for_each_entry(block, blocks, link)
 		block->private = NULL;
-	gpu_buddy_free_list(&mgr->mm, blocks, 0);
+	gpu_buddy_free_list(&zone->mm, blocks, 0);
 	mgr->visible_avail += used_visible;
+	zone->used_visible -= used_visible;
 }
 
 /*
@@ -239,7 +311,8 @@ static void xe_ttm_vram_retry_queued_pages(struct xe_ttm_vram_mgr *mgr)
 	lockdep_assert_held(&mgr->lock);
 
 	list_for_each_entry_safe(pos, n, &mgr->queued_pages, queued_link) {
-		if (xe_ttm_vram_buddy_alloc(mgr, pos->addr, pos->addr + PAGE_SIZE,
+		if (xe_ttm_vram_buddy_alloc(mgr, pos->zone, pos->addr,
+					    pos->addr + PAGE_SIZE,
 					    PAGE_SIZE, PAGE_SIZE, &pos->blocks,
 					    GPU_BUDDY_RANGE_ALLOCATION, NULL,
 					    &pos->used_visible_size)) {
@@ -266,7 +339,8 @@ static void xe_ttm_vram_mgr_del(struct ttm_resource_manager *man,
 	struct xe_ttm_vram_mgr *mgr = to_xe_ttm_vram_mgr(man);
 
 	mutex_lock(&mgr->lock);
-	xe_ttm_vram_buddy_free(mgr, &vres->blocks, vres->used_visible_size);
+	xe_ttm_vram_buddy_free(mgr, vres->zone, &vres->blocks,
+			       vres->used_visible_size);
 	if (unlikely(!list_empty(&mgr->queued_pages)))
 		xe_ttm_vram_retry_queued_pages(mgr);
 	mutex_unlock(&mgr->lock);
@@ -280,7 +354,7 @@ static void xe_ttm_vram_mgr_debug(struct ttm_resource_manager *man,
 				  struct drm_printer *printer)
 {
 	struct xe_ttm_vram_mgr *mgr = to_xe_ttm_vram_mgr(man);
-	struct gpu_buddy *mm = &mgr->mm;
+	unsigned int i;
 
 	mutex_lock(&mgr->lock);
 	drm_printf(printer, "default_page_size: %lluKiB\n",
@@ -290,7 +364,13 @@ static void xe_ttm_vram_mgr_debug(struct ttm_resource_manager *man,
 	drm_printf(printer, "visible_size: %lluMiB\n",
 		   (u64)mgr->visible_size >> 20);
 
-	drm_buddy_print(mm, printer);
+	for (i = 0; i < mgr->num_zones; ++i) {
+		struct xe_ttm_vram_mgr_zone *zone = &mgr->zones[i];
+
+		drm_printf(printer, "zone %u: offset %lluMiB size %lluMiB\n",
+			   i, zone->offset >> 20, zone->size >> 20);
+		drm_buddy_print(&zone->mm, printer);
+	}
 	mutex_unlock(&mgr->lock);
 	drm_printf(printer, "man size:%llu\n", man->size);
 }
@@ -303,24 +383,32 @@ static bool xe_ttm_vram_mgr_intersects(struct ttm_resource_manager *man,
 	struct xe_ttm_vram_mgr *mgr = to_xe_ttm_vram_mgr(man);
 	struct xe_ttm_vram_mgr_resource *vres =
 		to_xe_ttm_vram_mgr_resource(res);
-	struct gpu_buddy *mm = &mgr->mm;
+	unsigned long zone_fpfn = vres->zone->offset >> PAGE_SHIFT;
+	unsigned long zone_lpfn = zone_fpfn + (vres->zone->size >> PAGE_SHIFT);
 	struct gpu_buddy_block *block;
 	unsigned long place_lpfn;
 
 	if (!place->fpfn && !place->lpfn)
 		return true;
 
-	if (!place->fpfn && place->lpfn == mgr->visible_size >> PAGE_SHIFT)
-		return vres->used_visible_size > 0;
-
 	/* A zero lpfn means no upper limit */
 	place_lpfn = place->lpfn ? place->lpfn : man->size >> PAGE_SHIFT;
 
+	/* The blocks of a resource never leave its zone */
+	if (place->fpfn >= zone_lpfn || place_lpfn <= zone_fpfn)
+		return false;
+
+	if (place->fpfn <= zone_fpfn && place_lpfn >= zone_lpfn)
+		return true;
+
+	if (place->fpfn <= zone_fpfn && place->lpfn == mgr->visible_size >> PAGE_SHIFT)
+		return vres->used_visible_size > 0;
+
 	list_for_each_entry(block, &vres->blocks, link) {
 		unsigned long fpfn =
-			gpu_buddy_block_offset(block) >> PAGE_SHIFT;
+			xe_ttm_vram_mgr_block_offset(vres->zone, block) >> PAGE_SHIFT;
 		unsigned long lpfn = fpfn +
-			(gpu_buddy_block_size(mm, block) >> PAGE_SHIFT);
+			(xe_ttm_vram_mgr_block_size(vres->zone, block) >> PAGE_SHIFT);
 
 		if (place->fpfn < lpfn && place_lpfn > fpfn)
 			return true;
@@ -337,24 +425,32 @@ static bool xe_ttm_vram_mgr_compatible(struct ttm_resource_manager *man,
 	struct xe_ttm_vram_mgr *mgr = to_xe_ttm_vram_mgr(man);
 	struct xe_ttm_vram_mgr_resource *vres =
 		to_xe_ttm_vram_mgr_resource(res);
-	struct gpu_buddy *mm = &mgr->mm;
+	unsigned long zone_fpfn = vres->zone->offset >> PAGE_SHIFT;
+	unsigned long zone_lpfn = zone_fpfn + (vres->zone->size >> PAGE_SHIFT);
 	struct gpu_buddy_block *block;
 	unsigned long place_lpfn;
 
 	if (!place->fpfn && !place->lpfn)
 		return true;
 
-	if (!place->fpfn && place->lpfn == mgr->visible_size >> PAGE_SHIFT)
-		return vres->used_visible_size == size;
-
 	/* A zero lpfn means no upper limit */
 	place_lpfn = place->lpfn ? place->lpfn : man->size >> PAGE_SHIFT;
 
+	/* The blocks of a resource never leave its zone */
+	if (place->fpfn >= zone_lpfn || place_lpfn <= zone_fpfn)
+		return false;
+
+	if (place->fpfn <= zone_fpfn && place_lpfn >= zone_lpfn)
+		return true;
+
+	if (place->fpfn <= zone_fpfn && place->lpfn == mgr->visible_size >> PAGE_SHIFT)
+		return vres->used_visible_size == size;
+
 	list_for_each_entry(block, &vres->blocks, link) {
 		unsigned long fpfn =
-			gpu_buddy_block_offset(block) >> PAGE_SHIFT;
+			xe_ttm_vram_mgr_block_offset(vres->zone, block) >> PAGE_SHIFT;
 		unsigned long lpfn = fpfn +
-			(gpu_buddy_block_size(mm, block) >> PAGE_SHIFT);
+			(xe_ttm_vram_mgr_block_size(vres->zone, block) >> PAGE_SHIFT);
 
 		if (fpfn < place->fpfn || lpfn > place_lpfn)
 			return false;
@@ -408,7 +504,7 @@ static void xe_ttm_vram_decay_gc_worker(struct work_struct *work)
 		}
 
 		list_del(&pos->offlined_link);
-		xe_ttm_vram_buddy_free(mgr, &pos->blocks, pos->used_visible_size);
+		xe_ttm_vram_buddy_free(mgr, pos->zone, &pos->blocks, pos->used_visible_size);
 		--mgr->n_offlined_pages;
 		drm_info(&xe->drm,
 			 "decay: reinstated soft-offlined page 0x%llx\n",
@@ -465,19 +561,28 @@ static void xe_ttm_vram_free_bad_pages(struct xe_ttm_vram_mgr *mgr)
 
 	list_for_each_entry_safe(pos, n, &mgr->offlined_pages, offlined_link) {
 		list_del(&pos->offlined_link);
-		xe_ttm_vram_buddy_free(mgr, &pos->blocks, pos->used_visible_size);
+		xe_ttm_vram_buddy_free(mgr, pos->zone, &pos->blocks,
+				       pos->used_visible_size);
 		--mgr->n_offlined_pages;
 		kfree(pos);
 	}
 	list_for_each_entry_safe(pos, n, &mgr->queued_pages, queued_link) {
 		list_del(&pos->queued_link);
 		/* queued entries have no buddy reservation yet */
-		xe_ttm_vram_buddy_free(mgr, &pos->blocks, 0);
+		xe_ttm_vram_buddy_free(mgr, pos->zone, &pos->blocks, 0);
 		--mgr->n_queued_pages;
 		kfree(pos);
 	}
 }
 
+/* Tear down the buddy allocators of the first @count zones */
+static void xe_ttm_vram_mgr_fini_zones(struct xe_ttm_vram_mgr *mgr,
+				       unsigned int count)
+{
+	while (count--)
+		gpu_buddy_fini(&mgr->zones[count].mm);
+}
+
 static void xe_ttm_vram_mgr_fini(struct drm_device *dev, void *arg)
 {
 	struct xe_device *xe = to_xe_device(dev);
@@ -496,7 +601,7 @@ static void xe_ttm_vram_mgr_fini(struct drm_device *dev, void *arg)
 
 	WARN_ON_ONCE(mgr->visible_avail != mgr->visible_size);
 
-	gpu_buddy_fini(&mgr->mm);
+	xe_ttm_vram_mgr_fini_zones(mgr, mgr->num_zones);
 
 	ttm_resource_manager_cleanup(&mgr->manager);
 
@@ -542,18 +647,61 @@ xe_ttm_vram_mgr_addr_to_zone(struct xe_ttm_vram_mgr *mgr, u64 addr)
 	return NULL;
 }
 
-int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
-			   u32 mem_type, u64 size, u64 io_size,
-			   u64 default_page_size)
+/*
+ * Create a buddy allocator for every zone of the region.
+ *
+ * Buddy offsets are zone relative, so zone offsets must be aligned to
+ * XE_TTM_VRAM_MGR_ZONE_ALIGN for aligned buddy blocks to stay aligned in the
+ * region. xe_ttm_vram_mgr_new() rejects allocations that need a larger
+ * alignment than the zone offset provides.
+ */
+static int xe_ttm_vram_mgr_init_zones(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
+				      struct xe_vram_region *vram)
 {
+	unsigned int i;
+	int err;
+
+	xe_assert(xe, mgr->num_zones);
+
+	for (i = 0; i < mgr->num_zones; ++i) {
+		struct xe_ttm_vram_mgr_zone *zone = &mgr->zones[i];
+
+		xe_assert(xe, IS_ALIGNED(zone->offset, XE_TTM_VRAM_MGR_ZONE_ALIGN));
+		xe_assert(xe, zone->offset + zone->size <= vram->usable_size);
+
+		err = gpu_buddy_init(&zone->mm, zone->size, mgr->default_page_size);
+		if (err) {
+			xe_ttm_vram_mgr_fini_zones(mgr, i);
+			return err;
+		}
+
+		gpu_buddy_driver_set_lock(&zone->mm, &mgr->lock);
+	}
+
+	return 0;
+}
+
+/**
+ * xe_ttm_vram_mgr_init - initialize TTM VRAM region
+ * @xe: pointer to Xe device
+ * @vram: pointer to xe_vram_region that contains the memory region attributes
+ *
+ * Initialize the Xe TTM manager of @vram, with one buddy allocator per zone
+ * of the region.
+ *
+ * Returns 0 for success, negative error code otherwise.
+ */
+int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vram)
+{
+	struct xe_ttm_vram_mgr *mgr = &vram->ttm;
 	struct ttm_resource_manager *man = &mgr->manager;
+	u64 io_size = xe_vram_region_io_size(vram);
 	struct dmem_cgroup_region *cg;
-	const char *name;
 	u32 decay_secs;
 	int err;
 
 	man->func = &xe_ttm_vram_mgr_func;
-	mgr->mem_type = mem_type;
+	mgr->mem_type = vram->placement;
 	err = drmm_mutex_init(&xe->drm, &mgr->lock);
 	if (err)
 		return err;
@@ -563,17 +711,17 @@ int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
 	decay_secs = xe_configfs_get_bad_page_decay_secs(to_pci_dev(xe->drm.dev));
 	/* secs_to_jiffies() multiplies in u32 and would overflow */
 	mgr->decay_interval_jiffies = (unsigned long)decay_secs * HZ;
-	mgr->default_page_size = default_page_size;
+	mgr->default_page_size = PAGE_SIZE;
 	mgr->visible_size = io_size;
 	mgr->visible_avail = io_size;
 
-	ttm_resource_manager_init(man, &xe->ttm, size);
-	err = gpu_buddy_init(&mgr->mm, man->size, default_page_size);
+	ttm_resource_manager_init(man, &xe->ttm, xe_vram_region_usable_size(vram));
+
+	err = xe_ttm_vram_mgr_init_zones(xe, mgr, vram);
 	if (err)
 		return err;
 
-	gpu_buddy_driver_set_lock(&mgr->mm, &mgr->lock);
-	ttm_set_driver_manager(&xe->ttm, mem_type, &mgr->manager);
+	ttm_set_driver_manager(&xe->ttm, mgr->mem_type, man);
 
 	/*
 	 * Register the fini action before the cgroup region so that devres
@@ -584,10 +732,9 @@ int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
 	if (err)
 		return err;
 
-	name = mem_type == XE_PL_VRAM0 ? "vram0" : "vram1";
-	cg = drmm_cgroup_register_region(&xe->drm, name,
+	cg = drmm_cgroup_register_region(&xe->drm, xe_mem_type_to_name[mgr->mem_type],
 					 &(struct dmem_cgroup_init){
-						.size = size,
+						.size = man->size,
 						.ops = &xe_ttm_vram_mgr_dmem_ops,
 						.reclaim_priv = man,
 					 });
@@ -600,23 +747,6 @@ int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
 	return drmm_add_action_or_reset(&xe->drm, xe_ttm_vram_mgr_set_unused, man);
 }
 
-/**
- * xe_ttm_vram_mgr_init - initialize TTM VRAM region
- * @xe: pointer to Xe device
- * @vram: pointer to xe_vram_region that contains the memory region attributes
- *
- * Initialize the Xe TTM for given @vram region using the given parameters.
- *
- * Returns 0 for success, negative error code otherwise.
- */
-int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vram)
-{
-	return __xe_ttm_vram_mgr_init(xe, &vram->ttm, vram->placement,
-				      xe_vram_region_usable_size(vram),
-				      xe_vram_region_io_size(vram),
-				      PAGE_SIZE);
-}
-
 int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
 			      struct ttm_resource *res,
 			      u64 offset, u64 length,
@@ -711,38 +841,59 @@ void xe_ttm_vram_mgr_free_sgt(struct device *dev, enum dma_data_direction dir,
 	kfree(sgt);
 }
 
-u64 xe_ttm_vram_get_cpu_visible_size(struct ttm_resource_manager *man)
+/**
+ * xe_ttm_vram_get_pool_sizes - Size of a VRAM pool
+ * @pool: the VRAM pool
+ * @size: returns the size of @pool
+ * @cpu_visible_size: returns the CPU visible part of @size
+ *
+ * The CPU visible range starts at the beginning of the region, so only the
+ * part of the zone of @pool below the end of that range is CPU visible.
+ */
+void xe_ttm_vram_get_pool_sizes(const struct xe_vram_pool *pool,
+				u64 *size, u64 *cpu_visible_size)
 {
-	struct xe_ttm_vram_mgr *mgr = to_xe_ttm_vram_mgr(man);
+	const struct xe_ttm_vram_mgr *mgr = &pool->region->ttm;
+	const struct xe_ttm_vram_mgr_zone *zone = pool->zone;
 
-	return mgr->visible_size;
+	*size = zone->size;
+	*cpu_visible_size = zone_visible_size(mgr, zone);
 }
 
-void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
-			  u64 *used, u64 *used_visible)
+/**
+ * xe_ttm_vram_get_pool_used - VRAM allocated from a pool
+ * @pool: the VRAM pool, its region manager must be initialized
+ * @used: returns the number of bytes allocated from @pool
+ * @used_visible: returns the CPU visible part of @used
+ *
+ * Only the zone of @pool is counted, e.g. VRAM allocated from a zone kept
+ * for the kernel is not counted for the general pool.
+ */
+void xe_ttm_vram_get_pool_used(const struct xe_vram_pool *pool,
+			       u64 *used, u64 *used_visible)
 {
-	struct xe_ttm_vram_mgr *mgr = to_xe_ttm_vram_mgr(man);
+	struct xe_ttm_vram_mgr *mgr = &pool->region->ttm;
+	struct xe_ttm_vram_mgr_zone *zone = pool->zone;
 
 	mutex_lock(&mgr->lock);
-	*used = mgr->mm.size - mgr->mm.avail;
-	*used_visible = mgr->visible_size - mgr->visible_avail;
+	*used = zone->mm.size - zone->mm.avail;
+	*used_visible = zone->used_visible;
 	mutex_unlock(&mgr->lock);
 }
 
 /**
- * xe_ttm_vram_get_pool_avail - Free memory of a VRAM pool
- * @pool: The VRAM pool, its region's TTM manager must be initialized
+ * xe_ttm_vram_get_pool_avail - Free VRAM of a pool
+ * @pool: the VRAM pool, its region manager must be initialized
  *
- * Return: the number of bytes still available for allocation from @pool.
+ * Return: the number of bytes that can still be allocated from @pool.
  */
-u64 xe_ttm_vram_get_pool_avail(struct xe_vram_pool *pool)
+u64 xe_ttm_vram_get_pool_avail(const struct xe_vram_pool *pool)
 {
 	struct xe_ttm_vram_mgr *mgr = &pool->region->ttm;
 	u64 avail;
 
-	/* A pool still spans the whole region of its manager */
 	mutex_lock(&mgr->lock);
-	avail = mgr->mm.avail;
+	avail = pool->zone->mm.avail;
 	mutex_unlock(&mgr->lock);
 
 	return avail;
@@ -913,10 +1064,10 @@ static struct xe_bo *xe_ttm_vram_block_owner_get(struct xe_device *xe,
 }
 
 static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
-					    struct xe_ttm_vram_mgr *vram_mgr, struct gpu_buddy *mm,
-					    bool permanent)
+					    struct xe_ttm_vram_mgr *vram_mgr, bool permanent)
 {
 	struct xe_ttm_vram_offline_resource *nentry;
+	struct xe_ttm_vram_mgr_zone *zone;
 	struct xe_bo *pbo_to_put = NULL;
 	struct xe_bo *pbo = NULL;
 	struct gpu_buddy_block *block;
@@ -926,7 +1077,11 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 	scoped_guard(mutex, &vram_mgr->lock) {
 		if (xe_ttm_vram_page_already_processed(vram_mgr, addr))
 			return -EEXIST;
-		block = gpu_buddy_allocated_addr_to_block(mm, addr);
+		zone = xe_ttm_vram_mgr_addr_to_zone(vram_mgr, addr);
+		if (WARN_ON(!zone))
+			return -ENXIO;
+		block = gpu_buddy_allocated_addr_to_block(&zone->mm,
+							  addr - zone->offset);
 		if (WARN_ON(IS_ERR(block)))
 			return PTR_ERR(block);
 
@@ -936,6 +1091,7 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 		INIT_LIST_HEAD(&nentry->blocks);
 		nentry->status = XE_PAGE_RESERVE_PENDING;
 		nentry->addr = addr;
+		nentry->zone = zone;
 		/*
 		 * Pages reloaded from firmware's non-volatile permanent list are
 		 * already confirmed bad by a prior boot; never let them decay back in.
@@ -966,7 +1122,8 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 		} else {
 			/* Immediately offline unoccupied pages */
 			/* Queue free(to-be-reserved) pages */
-			ret = xe_ttm_vram_buddy_alloc(vram_mgr, addr, addr + size,
+			ret = xe_ttm_vram_buddy_alloc(vram_mgr, zone, addr,
+						      addr + size,
 						      size, size, &nentry->blocks,
 						      GPU_BUDDY_RANGE_ALLOCATION,
 						      NULL, &nentry->used_visible_size);
@@ -1076,7 +1233,6 @@ int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent
 {
 	struct xe_ttm_vram_mgr *vram_mgr;
 	struct xe_vram_region *vr;
-	struct gpu_buddy *mm;
 
 	/* Assert that the address is PAGE_SIZE aligned */
 	if (WARN_ON_ONCE(!IS_ALIGNED(addr, PAGE_SIZE))) {
@@ -1100,7 +1256,6 @@ int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent
 		return -EIO;
 	}
 	vram_mgr = &vr->ttm;
-	mm = &vram_mgr->mm;
 
 	if (!xe_ras_get_enable_vram_page_offline(xe)) {
 		xe_err(xe, "0x%llx is reported as corrupted address by HW\n",
@@ -1109,7 +1264,7 @@ int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent
 	}
 
 	/* Reserve page at address */
-	return xe_ttm_vram_reserve_page_at_addr(xe, addr - vr->dpa_base, vram_mgr, mm, permanent);
+	return xe_ttm_vram_reserve_page_at_addr(xe, addr - vr->dpa_base, vram_mgr, permanent);
 }
 EXPORT_SYMBOL(xe_ttm_vram_handle_addr_fault);
 
@@ -1134,7 +1289,6 @@ int xe_ttm_vram_inject_fault(struct xe_device *xe)
 	struct xe_tile *tile = xe_device_get_root_tile(xe);
 	struct xe_vram_region *vr = tile->mem.vram->region;
 	struct xe_ttm_vram_mgr *vram_mgr = &vr->ttm;
-	struct gpu_buddy *mm = &vram_mgr->mm;
 	u64 addr;
 
 	/* Stay within the buddy-managed range; CCS/GSM/DSM sit beyond usable_size */
@@ -1143,13 +1297,19 @@ int xe_ttm_vram_inject_fault(struct xe_device *xe)
 
 	addr = ALIGN_DOWN(vr->usable_size - PAGE_SIZE, PAGE_SIZE);
 	while (addr < vr->usable_size) {
+		struct xe_ttm_vram_mgr_zone *zone;
 		struct gpu_buddy_block *block;
 		bool found = false;
 
 		scoped_guard(mutex, &vram_mgr->lock) {
-			block = gpu_buddy_allocated_addr_to_block(mm, addr);
-			if (!block)
-				found = true;
+			zone = xe_ttm_vram_mgr_addr_to_zone(vram_mgr, addr);
+			if (zone) {
+				u64 offset = addr - zone->offset;
+
+				block = gpu_buddy_allocated_addr_to_block(&zone->mm, offset);
+				if (!block)
+					found = true;
+			}
 		}
 
 		/*
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
index 6efed1df5c712..5d100759a9727 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -14,9 +14,6 @@ struct xe_device;
 struct xe_tile;
 struct xe_vram_region;
 
-int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
-			   u32 mem_type, u64 size, u64 io_size,
-			   u64 default_page_size);
 int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vram);
 void xe_ttm_vram_mgr_setup_zones(struct xe_ttm_vram_mgr *mgr, u64 size);
 struct xe_ttm_vram_mgr_zone *
@@ -31,10 +28,11 @@ int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
 void xe_ttm_vram_mgr_free_sgt(struct device *dev, enum dma_data_direction dir,
 			      struct sg_table *sgt);
 
-u64 xe_ttm_vram_get_pool_avail(struct xe_vram_pool *pool);
-u64 xe_ttm_vram_get_cpu_visible_size(struct ttm_resource_manager *man);
-void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
-			  u64 *used, u64 *used_visible);
+u64 xe_ttm_vram_get_pool_avail(const struct xe_vram_pool *pool);
+void xe_ttm_vram_get_pool_sizes(const struct xe_vram_pool *pool,
+				u64 *size, u64 *cpu_visible_size);
+void xe_ttm_vram_get_pool_used(const struct xe_vram_pool *pool,
+			       u64 *used, u64 *used_visible);
 int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent);
 int xe_ttm_vram_inject_fault(struct xe_device *xe);
 
@@ -50,4 +48,43 @@ to_xe_ttm_vram_mgr(struct ttm_resource_manager *man)
 	return container_of(man, struct xe_ttm_vram_mgr, manager);
 }
 
+/**
+ * xe_ttm_vram_mgr_block_offset - VRAM region relative offset of a block
+ * @zone: Zone @block was allocated from
+ * @block: The buddy block
+ *
+ * The buddy allocator of a zone works with offsets from the start of the
+ * zone, so a &gpu_buddy_block alone does not say where its memory is in the
+ * region. The caller has to pass the zone the block was allocated from,
+ * which is the @zone of the &xe_ttm_vram_mgr_resource owning the block.
+ *
+ * Use this instead of gpu_buddy_block_offset() wherever an offset in the
+ * VRAM region, i.e. a DPA relative to the region base, is needed.
+ *
+ * Return: Offset of @block relative to the start of the VRAM region.
+ */
+static inline u64
+xe_ttm_vram_mgr_block_offset(const struct xe_ttm_vram_mgr_zone *zone,
+			     const struct gpu_buddy_block *block)
+{
+	return zone->offset + gpu_buddy_block_offset(block);
+}
+
+/**
+ * xe_ttm_vram_mgr_block_size - Size of a buddy block
+ * @zone: Zone @block was allocated from
+ * @block: The buddy block
+ *
+ * Wrapper around gpu_buddy_block_size() taking the zone @block was
+ * allocated from, see xe_ttm_vram_mgr_block_offset().
+ *
+ * Return: Size of @block in bytes.
+ */
+static inline u64
+xe_ttm_vram_mgr_block_size(struct xe_ttm_vram_mgr_zone *zone,
+			   struct gpu_buddy_block *block)
+{
+	return gpu_buddy_block_size(&zone->mm, block);
+}
+
 #endif
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
index 73eb05d9ed0df..fda17b74aa3c9 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
@@ -62,8 +62,6 @@ struct xe_ttm_vram_mgr_zone {
 struct xe_ttm_vram_mgr {
 	/** @manager: Base TTM resource manager */
 	struct ttm_resource_manager manager;
-	/** @mm: DRM buddy allocator which manages the VRAM */
-	struct gpu_buddy mm;
 	/** @zones: Zones the VRAM region is split into */
 	struct xe_ttm_vram_mgr_zone zones[XE_TTM_VRAM_MGR_MAX_ZONES];
 	/** @num_zones: Number of valid entries in @zones */
-- 
2.34.1

