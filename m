Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A708E606A335
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 12:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JMSgoDzH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F41F10FA43;
	Tue,  8 Dec 2026 12:09:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C254310FA25
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 12:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731746; x=1828267746;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=7W63/PI7qKWkGZWHiQGg6ob/l2EsBXbbty27JoDmqb4=;
 b=JMSgoDzHgT7a+3p2Awj0+n7cFPj97HoWSYl2866yRXx3H70QOvhCDnPo
 24VlUGOsTDmwoAmiLMCz3jcAMKnZPe9z0Zt4IXJyCtGqfHN2bl1ABsTo/
 K7dvJS4GN+d+uhCZHXONLDYBxLC7VIYyFdUhb7nBsGgdPq28nJUGQPamu
 4KykGfU0Ki1QB15a9SqFLdQAsDZATyTjQAnGQpbwS5ELp3sY9VIAwhdvE
 gMFLyI2VOsFsZqHsvqwMLzQ39Ul9TGShw8kx+w7zkj21q1o8u7DxWqNJO
 sRAltmmbzuRzw96ldSVaePOpR/9J3aH6RDKeEKHE/h9gnUvUUtAt0PgLC w==;
X-CSE-ConnectionGUID: guilS1DmSPmZrpZILB2z7w==
X-CSE-MsgGUID: 7NaWFxW4Sw+LyTMweV/BOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5596818"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5596818"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:09:06 -0800
X-CSE-ConnectionGUID: HWj7IZSYTrmVjDK8STWYcA==
X-CSE-MsgGUID: 4WXLuwU+Q/mjZFWjfxueSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14906192"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:09:05 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:09:05 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 04:09:05 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.48)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:09:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vR490SSR8I707mrj8IU5caERKG9PtQUIDFM2LPOoLqVTqpJWdex6o2DwMfZ35N3xLU/QPXYjO7pKOPsvPY3rRTost6u5XXDkE3xP6qTvYl6Ozf8k/2V3Vq9kVPtOSk8ajb2ms8bK9ubjIIOhjJHxIjpKQW8CTuNM8UNIjgqZy+rh1dKOfp/bFt54Ix4LoO9d/a3LJ3p6CrcX+iDR14BuwXeT4Ls+d1EX9hi9er+gwtuoZ8zpDgsK0AupV7re5xVhLy9R/fjZOrgdhEeO5SpbXiyQrDc0p5pVC+YgEvKwTHE3CZ6AGXMULKrzxnantP34DbB5ww0Kspo68OSWy9n8Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7W63/PI7qKWkGZWHiQGg6ob/l2EsBXbbty27JoDmqb4=;
 b=sJYt8JMDHLe8hJhQfnmIci2RCl/vkmW+5DZYYYEiPKImE1lFh5d/fKBvvlGMdM5TKWhYx75vjTNBRX16RbVwTPeoYAieafIqEHR4NCjfuxJcCHzPjkm1HO/m8feZx0hJxOohHn4M35osiFnCue1yz9unBlLCKTBjecyHxlZ/iT84dD/eBCg6Ooxgi282mHR1ayQLEA9JQgZ1cZvsd38msg5XtEH6XoxrQzQUDAmrezmuyetU1EGDLv7En50adUZI14nEvc5EeNbA8MEQSBpi2M3+HEtWJiIo1Leg/n7yfJAbH8oypHcAxAJSji/aaRLGtsVQlHCBJ1ufU/J4SatU6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH0PR11MB5949.namprd11.prod.outlook.com (2603:10b6:510:144::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:09:01 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:09:01 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v6 3/8] drm/xe: Define VRAM regions and pools
Date: Tue,  8 Dec 2026 13:08:33 +0100
Message-Id: <20261208120838.1094716-4-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIUP296CA0082.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:349::12) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH0PR11MB5949:EE_
X-MS-Office365-Filtering-Correlation-Id: afb761a5-9dbb-4092-0d8b-08df55240b7a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|11063799006|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 1k40h4TZXOwem5JiAeuX2KrZaCbIuPFDDox3Kkuy6vvRJbA6q6YhOzlJMI6SWv4M32cfNodKqtH47H6kDCPNxnO6g3sTEjVhthUygNgVHfbUxd0ooCRzO6omfrWfhzvrvMEj3ysn0MsNX4KbXNcjFeX9hZ0e8+FipOKwl9v20kf6OnTflilL4H8eAN5PA28Tr2d0h8imWYBLMHW8xgSWD2SPe7a51QexDUbBL+tsZry1erdCJAc5qlBMDg8B0FLcH/dqVXrcUv6tN7hYqepLLeYHxxHk5kVnwkvAPjgED7OFKv/8bJhd1TJmESM9LXFq9Y7t+qHrtEhSa4g+n0qwlknT0CB14Ok8paF9Sj7ZdDZ4X8Vm8iUf/I8+pX49/JyqVzB8KvB351E+swal5IqZPaWQ4meQ8mT+Wk2+wKBks59H3NSC7lPvPGu/H7ZkG4ZC3ljdNZSDnucClux7/Hq92HbPOQpekgE3hC+xVb+qNJ3JfIWByMiwj51rVKp4AYZmgGfAimEvik0Cus7w5NtJIBp3WVtqeZGzfD1c5L/Y3MX+hjvrWUXh88jPmy5iEGYE2kki8EFGg3JhWAMjQ01b7/UysXCHTylLEyW4J4TxPegzezWmgXjMYeq5KSNiCz4jUmQ9W8ip56YgmxpsNDzTWCdGfpH6m4iqzWuLz/darfY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(11063799006)(5023799004)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VEtWdkY3MGQ3NER6aGZPNHNEejhnMUZnd2lBNnFaY3pubERYRnp1WGhNWFBs?=
 =?utf-8?B?cEx1cnZ3SFNXeEowQTcwK2lOTVYzRnlXdzI0RmtNTjRYTFFwdGVQMUFYeGFk?=
 =?utf-8?B?RFBwSis5QVZrRzNYcUp4NUhVTEdqYmJUL3J6cVVGbjB2RVA5NE9tTGZyTkVq?=
 =?utf-8?B?QXNpd1kwVmNlWDFyNTkwZ1dwSGRMNmEvOEs4VHpBWDRKWk9LQWZYMXVsZ2J5?=
 =?utf-8?B?ejdla3dmeEFvZ1M2OVlWVU5vSkFZdENOVUNha3huZDdicVhGQWtUblErMjQ0?=
 =?utf-8?B?RVV6cThyaVo0K2lTQ0VDYmVHcGprNC9IMXBvdlFFZGFYUGVZM1pjb3J6bDhJ?=
 =?utf-8?B?eHBJRmJQMjFlcGNZcGtyUm0rbWx2MUp1clkwTCtsQmNHeTNpUzd1U24rTGxM?=
 =?utf-8?B?M00yNEQybFgzbWdPRUp3TzlOeS9qNEF1dGxQZ3BaamFYNC9WTUJ5TkgvTzdH?=
 =?utf-8?B?Y1dNSjhxeCszdmtWek9BY0JmbURuYnpJYldhaTRvOTROTHE2WHhYNXViNWdV?=
 =?utf-8?B?YzZkaklmeFZjUGZTUndLRXcwU1Q4RDlMQSttUFNUTkVBcEtTUHlrOEMxc1Jp?=
 =?utf-8?B?Sys0eVpkUzdheUt0Q2J3OWV3dlZnd2Z1UVNwK2c1SjVpdFFJZ29wajdDQlg0?=
 =?utf-8?B?bWY1cEU3d29EeG1UcUFocnRFWGNhc1lUR2IxMzVNdlRWcThjT2ttQ0N6RUFP?=
 =?utf-8?B?TTRkeVFwWC9PVGlOZVJUZE0yZnVDU2pkNENYSTkrTDJSQ0hKenM1VmQyVEU0?=
 =?utf-8?B?QXJvUGlRbGk5QUhZL3lUQXRPb2ZhT1VkNC9qU0lScXExOG4xUDBCVU8yUzVV?=
 =?utf-8?B?czFuRWFFVStPR3gyM3I2VW1Rc2ZhejBialcwUk94WGMrMGozVEJZanhvSGRt?=
 =?utf-8?B?Z1NGaW9tZGk3SGQ5Si9VR01rZ1lEY01XVTlTSVQvUHhuVjJaMzJYSFdXcWFN?=
 =?utf-8?B?YXdHcDVEOG9RVXVSZzJoS0ZJdVk1MHRDeWxLYnZwcGlKQ3dNQ0c4clJXaGpV?=
 =?utf-8?B?T2ROajQvMHc5SGJ3c1JkMXFYaUJ3a0RSL25sWEFSbE1HNFEzamQzMU9yZlM4?=
 =?utf-8?B?Tm5qdnBBSUVFd2xCYnc1aUNFdG1ZWCtKOEJFd3FrTnVPNGxDaFJ4cUFHNTZs?=
 =?utf-8?B?RmV5U2s4S2FRVEh1T0RhblZHb29FYmIyVTlWRnlkci8yM29ZelAyYWhFWnRT?=
 =?utf-8?B?WkY4VTZwMmVqc1JDN2M4Um5NQ0pxZEg3QlpzdFBNRk1hT1p2Snk0eEUwVWs2?=
 =?utf-8?B?V0JLTGQyM2ZrWlRzMnpiTzZBMTNrOXAwY1dMMDBzU0RINEcxblJZMlkyVUNL?=
 =?utf-8?B?WGsrejhsY3dVTUE3amJlUjlsV3VQMjdUdjFCRFB2QWFiT0F6Sld3enMxYmNU?=
 =?utf-8?B?TU1mM3VlRC9iR2RCNTdJeExmSVJTWW0rY1I4aEdIZUdjcEt2eHFzQUlIbDV3?=
 =?utf-8?B?M1h4a094NUtlc2JqY0puUUpFTkNmMVE2ejRBemhBQUI1dEEzQVhJMkt4emZj?=
 =?utf-8?B?bXBEZGxObi9VbmN0ZUtINXBSU1BzQSs3eTAyTVFoRlFoU2ZLK3lmeDJvbmQ3?=
 =?utf-8?B?QWpiK0hmZzgzdjlUb1hQdEozVkkyRjdjdHF5YVc5SitkN2o1NUJQYUFvcHlJ?=
 =?utf-8?B?WmJJLzVsWkE5anlYV05URStQam9yM2E5T1NtVFBJSXE3Sit6RWxmVFNKc2dW?=
 =?utf-8?B?L0J4dmxEQTNicHp3dEZYR2ZzKytkOHh2Nk03bXVLRlkxTHlmZlppSk55ZVp4?=
 =?utf-8?B?N2VXOUV0Sll0QVZCM001WUdKNVdIc3ptcHM1eUJlSElWUHdLY1J3aEc3YTlB?=
 =?utf-8?B?Sy9pR2JFY1FScHY1VUpBSFN6U3hzRnV5T1RTbWJ2K29uTUduWkdHWW93cVpL?=
 =?utf-8?B?dWkxUEdlbVQrcWJXNkw2b251RmpvZDYzTkNtc3B3SFV0aUxzNG0wTUhTT1l4?=
 =?utf-8?B?M1o2UDhSUmdFcVQvcWZQaExBeXIzOHBQMTBpZUhWOC9MVFhxRktPdXZaL3JB?=
 =?utf-8?B?Wlhad2ZUQXVYck1nN3NLcVhXY1JpVzNBaXowbkhKSk5wczBYWXhRanNiaWta?=
 =?utf-8?B?M0hGbFFiaXNIMjJ6YWZOWUoyRXhrdnV0WTdROHBFZzNkYnRZQm1NZGNnM1JL?=
 =?utf-8?B?dk9zV29LQXhJRzIzTzVCV2R0T1o0RUdGVDZmektzTmRaenplZjFTNlVNTkE1?=
 =?utf-8?B?NTZUeXBKbDVVOHl1bFc3MjJtalVjRTNmc1BnWUlCWXplZmdzanJOd0pFVlZV?=
 =?utf-8?B?NExKMmVEblJ5OSt0RUJ5eE8vYTZsWkJPUHA0S0VxaFBEVE9kRlJ6S1ZBeTNT?=
 =?utf-8?B?d0VYV2o0WXpjdVNZZExGQlhCVGZOemxna29tQkhUVWtMNTJjVGxES3lVRHdJ?=
 =?utf-8?Q?8l8618DGblttbKlU=3D?=
X-Exchange-RoutingPolicyChecked: l0wMlsdwAwtxCZV9qTvIqd7NbBKWnlYCj6PyDCam142YpkBCsF3u6uAK6XLXhzm4CA2aXduMs7Y28bvRwnQNNlGcrPbpgS4jL02RVmP1g0LkLFFmOVdM0abQCPbgFvKbBhLgp65IDh3P2JF55TnxFLisGaqOpsWHkDZhUYQ9vq3/dT+HhTE6rrIir+qY8+wcSzFXETDUgTyHyddXHhcvr/GUcVDbY7QB+DoQ/jbk9yDU3I/ekw5Jb+OacjLoBpgkO7okedIDGnDXzSBLlzm1cVWnceY3CNHRf0P0QgeRcQRL/TsWoSsivjCWBKZnC6IGHMS3Tky6DPuqafHPU8/mYg==
X-MS-Exchange-CrossTenant-Network-Message-Id: afb761a5-9dbb-4092-0d8b-08df55240b7a
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:09:01.0820 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +u5KtD7bTt7lye1yITEefckCOXySlLBTDyUZBwmvUgOUrOZOosrc7ySY5ipGQuwLHbJ5b1q7UjQLdaCmuh7g8FE+UYOI+wkMAND9NhxW6Yw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5949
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

struct xe_vram_region currently describes both the physical VRAM range
(DPA, BAR mapping, TTM manager) and the target that BO allocation paths
ask for. Allocations carry no intended use, so there is no way to keep
part of a tile's VRAM for kernel-only allocations such as page tables
and LRCs, or for VRAM provisioned to VFs.

Add struct xe_vram_pool, a stateless allocation handle that ties an
intended use (general or kernel-only) to the region and manager zone
backing it. The split of a region stays in the manager zones only.

Also add enum xe_vram_binding to tell the device-level aggregate region
from the tile0 region, as both use id 0, and add a DOC section
describing how regions, zones and pools relate. Hook it up in xe_mm.rst.

v5:
 - Make the pool a small handle, drop the pool array from the region and
   keep the split in the manager zones only (Matthew Auld).
 - Reword the documentation (Matthew Auld).
 - Drop the claim that a pool can be backed by a region of its own, BO
   placement does not support that.
 - Include the DOC section in xe_mm.rst.

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 Documentation/gpu/xe/xe_mm.rst     |   6 ++
 drivers/gpu/drm/xe/xe_vram_types.h | 139 ++++++++++++++++++++++++++++-
 2 files changed, 144 insertions(+), 1 deletion(-)

diff --git a/Documentation/gpu/xe/xe_mm.rst b/Documentation/gpu/xe/xe_mm.rst
index 95864a4502dd9..0a1b83486d92f 100644
--- a/Documentation/gpu/xe/xe_mm.rst
+++ b/Documentation/gpu/xe/xe_mm.rst
@@ -22,6 +22,12 @@ GGTT Internal API
 .. kernel-doc:: drivers/gpu/drm/xe/xe_ggtt.c
    :internal:
 
+VRAM
+====
+
+.. kernel-doc:: drivers/gpu/drm/xe/xe_vram_types.h
+   :doc: VRAM regions, pools and zones
+
 Pagetable building
 ==================
 
diff --git a/drivers/gpu/drm/xe/xe_vram_types.h b/drivers/gpu/drm/xe/xe_vram_types.h
index 646e3c12ae9f7..4e64db4aedd7a 100644
--- a/drivers/gpu/drm/xe/xe_vram_types.h
+++ b/drivers/gpu/drm/xe/xe_vram_types.h
@@ -15,6 +15,141 @@
 struct xe_device;
 struct xe_migrate;
 
+/**
+ * enum xe_vram_binding - VRAM region binding types
+ * @XE_VRAM_BINDING_NONE: no binding assigned, default value of a zeroed region
+ * @XE_VRAM_BINDING_DEVICE: device-level region aggregating all tile VRAM regions
+ * @XE_VRAM_BINDING_TILE: VRAM region bound to a tile
+ */
+enum xe_vram_binding {
+	XE_VRAM_BINDING_NONE = 0,
+	XE_VRAM_BINDING_DEVICE,
+	XE_VRAM_BINDING_TILE,
+};
+
+/**
+ * enum xe_vram_pool_purpose - Intended use of a VRAM pool
+ * @XE_VRAM_POOL_GENERAL: general use, available to userspace
+ * @XE_VRAM_POOL_KERNEL: kernel only, never exposed to userspace
+ */
+enum xe_vram_pool_purpose {
+	XE_VRAM_POOL_GENERAL = 0,
+	XE_VRAM_POOL_KERNEL,
+};
+
+/**
+ * DOC: VRAM regions, pools and zones
+ *
+ * VRAM is described by three objects:
+ *
+ * - struct xe_vram_region: a physically contiguous range of VRAM with its
+ *   DPA range, BAR mapping and TTM resource manager.
+ * - struct xe_ttm_vram_mgr_zone: a non-overlapping part of a region, backed
+ *   by a separate buddy allocator.
+ * - struct xe_vram_pool: the handle used to allocate VRAM. It carries the
+ *   intended use (general or kernel-only) and points to the region and zone
+ *   backing it, so allocation paths never deal with regions or zones
+ *   directly.
+ *
+ * Regions
+ * -------
+ *
+ * A VRAM region is the physical representation of a piece of VRAM. It holds
+ * the hardware properties of that memory: its DPA range, the part mapped
+ * through the VRAM BAR and its usable size. It also owns the TTM placement
+ * and resource manager, so TTM sees every region as a separate memory type.
+ *
+ * Each tile has at least one VRAM region. A region is identified by the
+ * (binding, id) pair. For tile regions the id is the tile id, which the uAPI
+ * relies on.
+ *
+ * The device-level aggregate region only sums up the tile regions for
+ * reporting. It has no resource manager and no zones, and nothing is ever
+ * allocated from it::
+ *
+ *         xe_vram_region "device" (VRAM region id 0, binding DEVICE)
+ *         ,-------------------------------------------------------------.
+ *         | ttm:   unused, no resource manager                          |
+ *         | zones: none, nothing is allocated from this region          |
+ *         | size:  total VRAM of all tiles                              |
+ *         `-------------------------------------------------------------'
+ *
+ * Zones
+ * -----
+ *
+ * The VRAM manager of a region holds its zone layout. An allocation is
+ * always served by a single zone and never crosses a zone boundary.
+ *
+ * By default a tile region has a single zone, zones[0], spanning the whole
+ * usable range. zones[0] always backs the general pool. Before the manager
+ * is initialized, a dedicated zone can be carved out of the bottom of the
+ * region. It takes the next free index, and zones[0] is shrunk from the
+ * bottom by the same size.
+ *
+ * The VRAM BAR maps a region from its bottom, so on small BAR only the
+ * bottom of the region is CPU visible. A zone is a single range, and only
+ * zones[0] may cross the end of the CPU visible range. A dedicated zone
+ * therefore has to fit in the CPU visible range, leaving some of it to
+ * zones[0].
+ *
+ * Example of a region split for a CPU visible kernel pool and of a region
+ * with the default layout::
+ *
+ *         xe_vram_region "tile0" (VRAM region id 0, binding TILE)
+ *         ,-------------------------------------------------------------.
+ *         | ttm: struct xe_ttm_vram_mgr (one manager)                   |
+ *         | .---------------------------------------------------------. |
+ *         | |  zones[1]                 |  zones[0]                   | |
+ *         | |  offset 0                 |  offset zone_size           | |
+ *         | |  size   zone_size         |  size   usable - zone_size  | |
+ *         | |  own buddy allocator      |  own buddy allocator        | |
+ *         | `---------------------------------------------------------' |
+ *         `-------------------------------------------------------------'
+ *                  ^                               ^
+ *                  |                               |
+ *             kernel pool                     general pool
+ *
+ *         xe_vram_region "tile1" (VRAM region id 1, binding TILE)
+ *         ,-------------------------------------------------------------.
+ *         | ttm: struct xe_ttm_vram_mgr (one manager)                   |
+ *         | .---------------------------------------------------------. |
+ *         | |  zones[0]                                               | |
+ *         | |  offset 0                                               | |
+ *         | |  size   whole usable range                              | |
+ *         | |  own buddy allocator                                    | |
+ *         | `---------------------------------------------------------' |
+ *         `-------------------------------------------------------------'
+ *                                     ^
+ *                                     |
+ *                                general pool
+ *
+ * Pools
+ * -----
+ *
+ * BO placement takes the pools from the tile (&xe_tile.mem.vram and
+ * &xe_tile.mem.kernel_vram) and turns them into a TTM placement restricted
+ * to the pool's zone.
+ *
+ * A full zone never spills into another zone or another region, otherwise
+ * the reservation would be meaningless. Until a dedicated kernel zone is
+ * carved out, &xe_tile.mem.kernel_vram simply points to the general pool.
+ */
+
+/**
+ * struct xe_vram_pool - VRAM allocation handle
+ *
+ * Stateless handle tying an intended use to the VRAM region and zone that
+ * back it. See the DOC above.
+ */
+struct xe_vram_pool {
+	/** @region: VRAM region serving this pool */
+	struct xe_vram_region *region;
+	/** @zone: zone of the @region manager serving this pool */
+	struct xe_ttm_vram_mgr_zone *zone;
+	/** @purpose: what allocations from this pool are for */
+	enum xe_vram_pool_purpose purpose;
+};
+
 /**
  * struct xe_vram_region - memory region structure
  * This is used to describe a memory region in xe
@@ -26,9 +161,11 @@ struct xe_vram_region {
 	/**
 	 * @id: VRAM region instance id
 	 *
-	 * The value should be unique for VRAM region.
+	 * The pair (@binding, @id) must uniquely identify a VRAM region.
 	 */
 	u8 id;
+	/** @binding: VRAM region instance binding */
+	enum xe_vram_binding binding;
 	/** @io_start: IO start address of this VRAM instance */
 	resource_size_t io_start;
 	/**
-- 
2.34.1

