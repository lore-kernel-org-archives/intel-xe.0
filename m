Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1594606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hpGJenmF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8843A10F3D5;
	Tue, 15 Dec 2026 03:36:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E62F710F3D5
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305769; x=1828841769;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=34JtwO5zVZqDtCLcp0I6gjvKt4TpMH28G2TpF8J3aKg=;
 b=hpGJenmFx+12Pqy/VgKJZ2R7ks2ezvgatY1q/uFIhWNcJj+NGhwzyRe3
 MCFO+aiHT1O+gFImGOXml4/lRvSa5PQdJL6NICEYbbvSknWyVxwO/BbJ7
 J4mmbQh0WerRgZBUrnm7fS0/g+3yD9qwYa9tAHVQ6o1Lw1alV3mbWjJ8k
 TinOiQHKurHemoAxIo2k4BiV02Dn+wOhCzHocjvwZoWxsxCT5Gov6nZ1N
 m7uvQWFimg+WYqAGHR8k0Xv4rXytU3KdvYQwuPQXkKs7nsksiEf/pxlLY
 gXuLkUWXME+AtrZBoZY6ar3iGryUZU6LhyH0YZXab5p8wopEsB/9o2Nmm g==;
X-CSE-ConnectionGUID: Uo2ZL5OBT4yavL52Ba8IHA==
X-CSE-MsgGUID: YyPjL3lBT7mts/g/D5Ow+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6333767"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6333767"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:09 -0800
X-CSE-ConnectionGUID: 5bjJY91+TI61uPHUOtBogQ==
X-CSE-MsgGUID: YRfcATSAQ8+PrSXWMZV9Ug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16639372"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:08 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:08 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:36:08 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.36) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ugtt655tA3RamP/2QOWdy8HIDlbKpqpULkn+eY3jUdTC0kIcmML5dJrhDNT6Q0VZC+p0By6mosWaUryzWNuW8NDF4rGzsVypxOBsoTwgMyDBUm+DBACVvmMRLCygwWV08XQM/if3IXlsn1TT/6XyaJbfccyveBNtmbJWY8rN6q/6UqEIcj14VT+1YyJCtql5kfvZm5kx0LOy3YR70o1YgjUSdsRUWuKDwR8fkiSEIP1lbqB+ItG0lb6ISGDlmsroByaEBwwGNeXZtRUaRLGhpzpXpMAoStf4txh2b9s4CV69MDUKH1TaZAGkNpFglv3D9F7XzFinSDjESlvc0Ofn0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=34JtwO5zVZqDtCLcp0I6gjvKt4TpMH28G2TpF8J3aKg=;
 b=lYoOCJnVN7gFoKhV6oZTv4zq4YSXWL79EfLFiO+bWdHt25NDlTMJy98RJWZ+So8i1g3CYKCb5EyUkmmvpCR31IjvqgbvVpyrKG9C71k7tg5nUCoORrOxK5PtQnicNB2glgqnJlX2sWRB87jqUGEVwd5MdlMFO3kz/h1w29S0MbRgM1oBkZg2FpYOwQgVYWrmJTSk94Xx9iLgqadNI9SHbgiJii6gIWC+ACshR3RLUuhXv22aKrnXlIRhVfbzUCuJo+s8FxPm+KmQGwEHphkIKxkx5ZE2llZJpRW4mp81qcw//Ld1XRJPsoHhuNgZ9LISaesWh2x4N2fuRILpaUERpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:36:05 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:36:05 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 11/14] drm/xe/debugfs: Read the residencies as PMT samples
Date: Mon, 14 Dec 2026 22:35:44 -0500
Message-ID: <20261215033532.2970763-27-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR21CA0028.namprd21.prod.outlook.com
 (2603:10b6:a03:114::38) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: dc8342c4-2669-4475-f3c6-08df5a5c8cb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|11063799006;
X-Microsoft-Antispam-Message-Info: GXwJI75q3+GvjYB0tRNVGUCLaXY6LmuzLxZEcBwqf8uwNPSoSbCamnp6/wFcehvZJvpVYgM1R3Np3REGhR9PaTVvEc2Ais/mkFpCxM1zvYwQex84XyUTlJUPJKmwHUdOy7CSaUmZeCfbGCmXHJMnlo0kGyiQJSi67ARp0jQtDnOslwjULwm+YsReWiPzxRmfOwbCKDyjegZBlIdm873dwC6f/O65oIywu6Sb5Ff3jQko2MD5CqwlhwQPhii3aYqaP4+cEcB1/oav4mlxJxCTRYf7KNgqoS44xTtCiARtHf9ZGDj0Z5ImSxqhFlDGyjzYbW1uBp1Yhl3Unx1h6IBOc6UKDwuTbnm2ovJqMg8qFh/aGjjGzKIEZKKcnVwVCAhYG+3wMIjLXp2lTvqNGRC0E4JyaTxIvdpd5VlNTFikkwzEZV0Aqn6IfdN+L0Jjia8XNzS3L0N7K74sAJPW7gxI0b53uaTEKQjquRfAclq39o3p26NPTfUxLmHXk/u+SOElLGq6Eklj0eS9jqTp5oICB1qS1VABU2Kk5U7t3KvexDhRKLURbYygvryWCRL79B2GpFSYT4SgcwRVb0a2qxAVlMRdnNHvWj+FkM4zulJFjnQfXOlo6zo+9yoR9DESupyLppB4pwNbADjFQORr4RLUpCCOXnVf10M2YmgRGFSS/sg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?paPXLyI35EHNhRasUK+MPSf5rvme7bKEZg3E5tx3kxLZFTqcOy/TW1I8xHvW?=
 =?us-ascii?Q?EXBFSueleHonWq8dgFmTVz+ROBOUDti1AH6UbJw3PllTTTTw81DPaiKUn3Pz?=
 =?us-ascii?Q?TtFx+rn9HGAHE6bbki5sQFubMmME30RpaEmIEUwkv6gj/2g1wN0JOHcxHbUh?=
 =?us-ascii?Q?o3do3FcuF+o80Ld2uLR+ZH4+o6ekdjg4ilZdfQuW8XqrEL8byPTi1+PRNllP?=
 =?us-ascii?Q?JACMa4whHlzapNdAohu+fOnFMz6EY2nt7tCYqJWOT1H939FK1Tu2K0XxiYR/?=
 =?us-ascii?Q?kJcUW9BQ4sSzMKyRuInqw9P2byvI9GPsIVtUnYFw8ktLh+L9ljJYGnjAR86D?=
 =?us-ascii?Q?UO5FQb3AWujciLsgUZWEyiOvVKWeuF/70lsEzmK7BjodOtLNketocK3cfYle?=
 =?us-ascii?Q?0f5U+2dVPNJPdyGSyN5Wh9XQU1dNR0l6ej3XW7GrNa7RjdcZpxh6483ztplc?=
 =?us-ascii?Q?Zqg1PfMPsGguRor3Zoz4ZacLgdwJ1n6EP2SFQEZl+KXrWN98EKjJY+XWb+u8?=
 =?us-ascii?Q?38665OiQZQ9vuTqVmlEBDXzbNhJNMcrshaB7c8tkSIBve2ebhKjGNIM+k65I?=
 =?us-ascii?Q?E2Qz0iWxmoUgcbPNXSRvi/+IScdblyirMl1s5lyHmcHhxP3VKWzygvgf2GOr?=
 =?us-ascii?Q?jGw8ZeMvqvSesohcih58/PAbAGsn8dFW1vJCEZkhQMUDI178UrPdUM/aDMWP?=
 =?us-ascii?Q?uKSe8H53Vv2v+R0ZJZ07mid6yt2wLhDTrtCLRW8ZxQfhMAqT6ek/fBxnoz2/?=
 =?us-ascii?Q?IbHrrK+P+wQITyj7Yw350IDHgPN6SQoqFh3vNoUFy45fIQc37hrBMXGHyuP0?=
 =?us-ascii?Q?Mx8PQBjFSFoqLVVvOLrUjS5fogAxQnGBHmRAT/6aB9JCmc8emmLxlsXP6jJs?=
 =?us-ascii?Q?nNEZD+DR0nTlWDtsas+d4e+IUgu1tCdBnhHE6EzmxWkfPm4HptFd1957gp6v?=
 =?us-ascii?Q?2OPyOcEsVp6BjJIyoOHU/sA4ALlkTu4MSDi+SkEQULcm39oxiLgB1DkJwc3o?=
 =?us-ascii?Q?wJzzjJxwqilR0IoUWSLv+c/lLBwsBD/eeQbrnUvdqlzgZhk4gBygAi5iseGj?=
 =?us-ascii?Q?/YIU2FcMfMGheA1Bkcjh78rjLIu21YAGAp0DMYdCRQ1ClUuhdEbh1D9VQMsp?=
 =?us-ascii?Q?47xNqgHwBqTCR89wpVACxxmD+mtkGIYTaN8teL3f//8gm18CS9tRhxMOaODT?=
 =?us-ascii?Q?/CiyLiWUyZ7lm9bnWxoT0XmJpQHjFdRBk+geJ9hWTPktbPm35Grh8+tzLMsk?=
 =?us-ascii?Q?D3dx4nLridYhCK8bfPC1hyQx/sOCAtVBlDPseBiIa6TAMhstzUgJ+HCbqET2?=
 =?us-ascii?Q?1UCcqUshlfZQ7a7fLm6ObggSS0VsNdMF2acZk468BifXjpnQpJxj8Vv5fDzt?=
 =?us-ascii?Q?dXkrESzx6w9tOTSJLSnOjIwzdgIiEsQEoGL+YmvQ+USsNqwRVQRxC7wJAx7J?=
 =?us-ascii?Q?B5PkEHKC1wJgJyaZFH/3bfj23oHDLd/bDRA2L+eNQZgcrDOn4hRPgUGFBmC2?=
 =?us-ascii?Q?5slav3Mus1/stC0imwy88R1bku4U2cNDCvNWjfsamv6iktS4gb2iOKKcfskl?=
 =?us-ascii?Q?5FmJ735x54y8/A9WisNwIJ4w8lAvMurVtTWC8kg/hryNNMCXTbj18K3aCPYk?=
 =?us-ascii?Q?V/RyUOCaxLhQqbOAZQvXeWCPDuFHLwDGOf/n0fDbotR/d2n+Tghmevu05kNF?=
 =?us-ascii?Q?fBeJWsc1SBr65YTeU5TeeGOc7p0ngwgFCrtsC1i9lvX+y3boGQ1A1D7ETxYe?=
 =?us-ascii?Q?cxZipxnU5w=3D=3D?=
X-Exchange-RoutingPolicyChecked: Zmhdo89s1vrYY0d44jMJrGmBZTSqQ3Qmffb8LGVLTr8aq9yrPi1TOsxShVSmG9lP68CE4ESSXbw8f4ro0LMGJt0QD3XIV5Zm2lAtKRAZRGkBxjHGdYv6GwvoxOWJGkO6a/zepa9flR+VI484kIaetC4YjX4dFTsuGOJQH3G/9FiIvmDoIwN19HW7ZebxQLOHFuAgpGvxtERS8GiFkSycRkdlfOfNUUXIj6vVjTNIdsh9PQKg3ooHuBKaR17iFeZBjx9FiYZaUjYE4XkmQjmJbVjTIK1ty6XfEh+lRJq7g8PpEBfkwq2XpHeDuVN+3Iguw+mkvw8SucdXtva/eLb/ug==
X-MS-Exchange-CrossTenant-Network-Message-Id: dc8342c4-2669-4475-f3c6-08df5a5c8cb1
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:36:05.5640 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Z/ybQCfSf/26Zw3R7osgYe2GJAxUPZvf4C9UHiOLpWBYKWicn7zxvs4GNex/AykTmZsVeXwCOC+oRmYKfc9lQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6822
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read the package and PCIe link residencies with xe_pmt_read_sample()
instead of reading them at fixed offsets. Add their definitions to the
PUNIT GUIDs, at the offsets read today, and remove the fixed offsets.

No functional change.

v3 (Rodrigo+LLM):
 - Drop the include of regs/xe_pmt.h, not used anymore.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h | 12 ----------
 drivers/gpu/drm/xe/xe_debugfs.c  | 41 +++++++++++++-------------------
 drivers/gpu/drm/xe/xe_vsec.c     | 39 ++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h     | 18 ++++++++++++++
 4 files changed, 74 insertions(+), 36 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index b9e2edb38a50..a736146edf90 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -17,16 +17,4 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
-/* PMT telemetry sample offsets, see xe_pmt_read() */
-#define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
-#define BMG_G2_RESIDENCY_OFFSET		(0x530)
-#define BMG_G6_RESIDENCY_OFFSET		(0x538)
-#define BMG_G7_RESIDENCY_OFFSET		(0x4B0)
-#define BMG_G8_RESIDENCY_OFFSET		(0x540)
-#define BMG_G10_RESIDENCY_OFFSET		(0x548)
-
-#define BMG_PCIE_LINK_L0_RESIDENCY_OFFSET	(0x570)
-#define BMG_PCIE_LINK_L1_RESIDENCY_OFFSET	(0x578)
-#define BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET	(0x580)
-
 #endif
diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 25c3f6dcb666..c51b21a0d599 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -15,7 +15,6 @@
 #include <drm/drm_file.h>
 #include <drm/drm_print.h>
 
-#include "regs/xe_pmt.h"
 #include "xe_bo.h"
 #include "xe_device.h"
 #include "xe_force_wake.h"
@@ -149,20 +148,14 @@ static void xe_fault_inject_debugfs_register(struct xe_device *xe,
 	}
 }
 
-static void read_residency_counter(struct xe_device *xe, u32 offset, const char *name,
-				   struct drm_printer *p)
+static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample sample,
+				   const char *name, struct drm_printer *p)
 {
 	u64 residency = 0;
-	u32 record;
 	int ret;
 
-	if (xe->info.platform == XE_CRESCENTISLAND)
-		record = XE_PMT_CRI_PUNIT;
-	else
-		record = XE_PMT_BMG_PUNIT;
-
-	ret = xe_pmt_read(xe, record, offset, &residency, sizeof(residency));
-	if (ret != sizeof(residency)) {
+	ret = xe_pmt_read_sample(xe, sample, &residency);
+	if (ret) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
 	}
@@ -307,19 +300,19 @@ static int dgfx_pkg_residencies_show(struct seq_file *m, void *data)
 	guard(xe_pm_runtime)(xe);
 
 	static const struct {
-		u32 offset;
+		enum xe_pmt_sample sample;
 		const char *name;
 	} residencies[] = {
-		{BMG_G2_RESIDENCY_OFFSET, "Package G2"},
-		{BMG_G6_RESIDENCY_OFFSET, "Package G6"},
-		{BMG_G7_RESIDENCY_OFFSET, "Package G7"},
-		{BMG_G8_RESIDENCY_OFFSET, "Package G8"},
-		{BMG_G10_RESIDENCY_OFFSET, "Package G10"},
-		{BMG_MODS_RESIDENCY_OFFSET, "Package ModS"}
+		{XE_PMT_G2_RESIDENCY, "Package G2"},
+		{XE_PMT_G6_RESIDENCY, "Package G6"},
+		{XE_PMT_G7_RESIDENCY, "Package G7"},
+		{XE_PMT_G8_RESIDENCY, "Package G8"},
+		{XE_PMT_G10_RESIDENCY, "Package G10"},
+		{XE_PMT_MODS_RESIDENCY, "Package ModS"}
 	};
 
 	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
-		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
+		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
 
 	return 0;
 }
@@ -334,16 +327,16 @@ static int dgfx_pcie_link_residencies_show(struct seq_file *m, void *data)
 	guard(xe_pm_runtime)(xe);
 
 	static const struct {
-		u32 offset;
+		enum xe_pmt_sample sample;
 		const char *name;
 	} residencies[] = {
-		{BMG_PCIE_LINK_L0_RESIDENCY_OFFSET, "PCIE LINK L0 RESIDENCY"},
-		{BMG_PCIE_LINK_L1_RESIDENCY_OFFSET, "PCIE LINK L1 RESIDENCY"},
-		{BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET, "PCIE LINK L1.2 RESIDENCY"}
+		{XE_PMT_PCIE_LINK_L0_RESIDENCY, "PCIE LINK L0 RESIDENCY"},
+		{XE_PMT_PCIE_LINK_L1_RESIDENCY, "PCIE LINK L1 RESIDENCY"},
+		{XE_PMT_PCIE_LINK_L1_2_RESIDENCY, "PCIE LINK L1.2 RESIDENCY"}
 	};
 
 	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
-		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
+		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index da4f92c8c47c..3fb7eb51458d 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -832,6 +832,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	/* ADM_C6_RESIDENCY in this revision */
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
@@ -843,6 +853,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	/* ADM_C6_RESIDENCY in this revision */
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
@@ -854,12 +874,31 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
 static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	/* The BMG offsets, not the ones of this revision */
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 static const struct {
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 8b87ec959a0e..a99e62d7c5a1 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -16,6 +16,15 @@ struct xe_device;
  * @XE_PMT_FAN2_PWM: PWM of fan 2
  * @XE_PMT_FAN3_PWM: PWM of fan 3
  * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
+ * @XE_PMT_G2_RESIDENCY: package G2 residency
+ * @XE_PMT_G6_RESIDENCY: package G6 residency
+ * @XE_PMT_G7_RESIDENCY: package G7 residency
+ * @XE_PMT_G8_RESIDENCY: package G8 residency
+ * @XE_PMT_G10_RESIDENCY: package G10 residency
+ * @XE_PMT_MODS_RESIDENCY: package ModS residency, ModS_RESIDENCY
+ * @XE_PMT_PCIE_LINK_L0_RESIDENCY: PCIe link L0 residency
+ * @XE_PMT_PCIE_LINK_L1_RESIDENCY: PCIe link L1 residency
+ * @XE_PMT_PCIE_LINK_L1_2_RESIDENCY: PCIe link L1.2 residency
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -29,6 +38,15 @@ enum xe_pmt_sample {
 	XE_PMT_FAN2_PWM,
 	XE_PMT_FAN3_PWM,
 	XE_PMT_PUNIT_VERSION,
+	XE_PMT_G2_RESIDENCY,
+	XE_PMT_G6_RESIDENCY,
+	XE_PMT_G7_RESIDENCY,
+	XE_PMT_G8_RESIDENCY,
+	XE_PMT_G10_RESIDENCY,
+	XE_PMT_MODS_RESIDENCY,
+	XE_PMT_PCIE_LINK_L0_RESIDENCY,
+	XE_PMT_PCIE_LINK_L1_RESIDENCY,
+	XE_PMT_PCIE_LINK_L1_2_RESIDENCY,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

