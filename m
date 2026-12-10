Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B9F606A335
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d0TKQmmJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5945B112FAE;
	Thu, 10 Dec 2026 22:39:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7613112F8D
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942354; x=1828478354;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=+knc1zswTDjGv7uzYWJvoQm/fZDY/eWKKH8YGZfVCFo=;
 b=d0TKQmmJHYghXziUDYY8P4Da/BxFUetYNRKUtRnfnGOdLvtA1s4LIWDa
 /YMZjqN81xa6vn8tfWRGgzY72pl6lFd3MIHdqL0DCJYHa7cSQJyGsQGGD
 2XQ22oORtdhbweuQD0HGhnAghZ89pfL7EfJc5hxXFnEjV7/t3E5dDwJdW
 2hywmPzszrM3/wPyAr6QkVHXGhq8jYMaborUlROxMywEwJ++N0Kn+zyod
 D97eBq6wXzkHs3TArJMSHR5soZLG7jQVAjhHotSGnUpJK5RxXvjex6zQA
 dGz54iLDhMd365bB+5lp6vwHWnq3gd9Je/RCo1bd+h8QKXVXQXzJq17uP Q==;
X-CSE-ConnectionGUID: 2qdGSO9rRlOH4qMeJg1cAQ==
X-CSE-MsgGUID: Fb0UMXvzSMyauX/TEqUV/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5966211"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5966211"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:14 -0800
X-CSE-ConnectionGUID: xJGM1qErRYaeZvE+yhXYLg==
X-CSE-MsgGUID: m8bIUWVNRmeSsWeSjFJvHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17350441"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:15 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:14 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:39:14 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.19) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=le8CTk8mA5okj6FiGWlIcXe4VIcfiaXA8Rx1rlzHBbjW4PLMCTYIn2S6vO0eeqZqSI/VEHg8G4b+S6n/VFj0andCZPrtIfz7PQtr+0PzZ7QLwDjSunxuaHwH33Zh7aXOe+x61JPGCXQxlQFP4oqcXaEcmM48hUEm7BznFmf8YMmE//8GJ7NwbzVtBmia1Unwmikoszp+zX6wUmpatV6BewBatt1fYBuLjSWzXv1qGPlfhKa5kOnEZ1v0dLY//fbdrOvfoPQyfWxhdgGp3MBpZQ9FP0BfGjAs7yh/LOaxx7zy9qqXv4aFUYoaTvdIHzt8ZnAxJdP5u50Lcicbak0Nwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+knc1zswTDjGv7uzYWJvoQm/fZDY/eWKKH8YGZfVCFo=;
 b=Mv33+XEGt0kaDWhqu+b0oMnLx0Qw8zgK8tn26oJ1aj14e4aOA3zNHVOEVnOgCwEMdxvop5reBOLzhLbhrtT9S0PnZy1yWbynok6yzquqtZ/lHtVPmgmeorqK/e3Z5DAytAGOFyX535jIY7o6ZopfPp26dSDiaaYcKE5JAr79mRrz0pPMG96V/PZa+Qo32+0SAqic3vPIPaEw3U+EtYUL+Me7TRrR4ZLqZ+TIIYVyezEmVUOn6d46Jl+8M17voGT3o7dmdCZcF3es99cgKtkVMbcG88IgODMN7Uh6I5UXjUswTrM/L4ttWRyP7Knl0GOAx2LpRosXHt0fob22+sbLLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:39:09 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:39:09 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 10/13] drm/xe/debugfs: Read the residencies as PMT samples
Date: Thu, 10 Dec 2026 17:37:44 -0500
Message-ID: <20261210223733.1780862-25-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0091.namprd13.prod.outlook.com
 (2603:10b6:a03:2c5::6) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f5d67dd-b8c0-4525-1d49-08df570e6801
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: FyxhOdiubvbL90F/i3GZFC51pHKINMPGFlYdPjca1KTLdPjQ/jbsmMLi9twTqtC7otLq82TiNTm5QUkUsAS493CnR7JLMYfsV2omyyg4KBMaoUlwEStPBQEiJuoiOu93BZC6EdKaKD49HdkCcvmdYVgovYNkSiLgwRfXeDOrD1yYhO9k/4BCQsaCurTSCpclOf0ZY76mcliAfuLGue4y+yw74Z+khKS/JQMcjCZw/3u47fbvX4FBo3xgtdSFjNt3QijPxtiDqKRv7Muwpc9gkIYaAELgba2THi6RcdS+YnbD2EVhWawxCwRHI+WYKWSQd38yPz70kLp+bYYgAOPMpiT4PmpbSKLjZKdOzIWb2vlURIiyd5+Hg/4aG91f1sL7dKPanyQJQdEWaTLx1ZADw+7WCtjhMZM8QNlAJMn/3UlbyfuKjMT6tWijeJjr2Ack+pZdGfI1Br0jFc5GVH+V64M16s66VvRyYkElNR7nWqDWY+akw3z6T4Tz96x21OByyOAWyKaagcrgzJM/zBT3cOALm3tgM7bUm9OokBjNFokJEQQasNZZUHF43dYNCCmPvtnT7PRdsVDRClM1ULakNzLcRlcSaomX8wt1CrpboXWzwkInzOtSf1Dqs3ygXqADHTBV3C5PXb/kWletbkpUouLS46af2jPhExBCZWMWGLc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:vi; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?o8H7cytGGjNQlnzkC3CBTPwiik3RB4+jJ8K2FE2ehmulG3YhgLzySyY0rDo6?=
 =?us-ascii?Q?Wf34jhW+OsgI+0OvcjpMJ5pyE/ENHcz0OqHeei467mXxbKhRGaretDWxerDZ?=
 =?us-ascii?Q?xeK0NbIkNvErmzyse63b/C9EbIGqKQ2p4wyGCV3OL/YWV5DlZpK3eKKwTAIY?=
 =?us-ascii?Q?U0kZXOlFUVEocEv8NtLWYK8xqn/2ajieoiRux6IwwyeNs7JT5G/RgG9P2NBG?=
 =?us-ascii?Q?ec0kQYHlNk9CGr+CgWS1oCoPv85inn0uExWlEt7AU2XqIMJmkiFTVSx8G5Zo?=
 =?us-ascii?Q?ohvrlFsvhJhVm+hkV5jiPn3RI5fT2XqhvNsWJhueVYB0CY3d4p2Bm/ovxzl0?=
 =?us-ascii?Q?uRxCJQVlq/Qy2KGAIh+Osvbt8kWIlTQ+7kCZ0HW4p0TNNRniFKhk+lzdsW4x?=
 =?us-ascii?Q?cSHIk9OGNgP2dqLwonEA1XYXGy8XYFJ63A0AU39Bb7SmTOWfQJ1zavY+TEAa?=
 =?us-ascii?Q?Z8nsa7TILlRwIYN8ogRRzLv1NosyihZL3/P88EC2Onei2hFnDWGfAbavNe3R?=
 =?us-ascii?Q?SLliOImwyrJxiNbB2MfbJLTbbftqVRqdoBZTNZXaavic8yIH/gyFEmxjSIHi?=
 =?us-ascii?Q?TgER729m3a+T4SFJGyCyBFbmogcZibv38vsyNVt6wP8v+DqV2MN4FrESjhro?=
 =?us-ascii?Q?g/CvtSPByouI5QTlSmZCyl1U8U9Iv5oQHRLoTpq7VS+lSi2gTYpc54yhnyxK?=
 =?us-ascii?Q?3VxGKQG6CQJmv95qZTF6hNpoXrM8zyHc1bizfO33Cng4XWZXYJC5kgtEAcqP?=
 =?us-ascii?Q?9GFdKdwnFr5LYS6l42wvNoJERpct9s7ECKZz2SJ+iAJN07b6cMaWYJ3CNdyf?=
 =?us-ascii?Q?aa7G/Q0kHYfBYs0YM4aKCCTUYteJiu+N6OcRI8KYTi9uhaukoiQeT/zDyrlE?=
 =?us-ascii?Q?Pz8yR9a3KKYSph5JkM6tPfDpmuTu/2YGPe8WdO01AtdSGb9VGmjz4u/CkhiM?=
 =?us-ascii?Q?k1mU0wECBk9wLzcGg8h7eKLXMmlcj01ZLA4OSBABNUOrisguQbMJBPeL0eg5?=
 =?us-ascii?Q?vua1oYZusLBhmZdpN2Mg2LPa+O4ox/8wOOhLV9O8/7PS9T5lMn2yapPbWeEg?=
 =?us-ascii?Q?hrZGKCyqEnUJB2+MmBWeax0syDnnja1NuECJwpwms/EkPVEbvNFLtgGd3N9r?=
 =?us-ascii?Q?B2nny4TKPdSd0UbVyOLtHwYGV/qm30+vPekN6GBBXBnUhfd9sH4gCuLSGWpc?=
 =?us-ascii?Q?9CpqFHGPvTHGiPdWfU02ghdaM6hiJ4BgwegKlM4UuDdQXUwho4rvSftfVEJe?=
 =?us-ascii?Q?QuX0/w1zppknYPoa70Oz4CBcnTwCC+nkuargRFhK+uuSAsrK0BblHXDoW+SF?=
 =?us-ascii?Q?VZJ3rIaXPufgrorenAqRqebMpGAI2VVmTZXz8WcPbXnkVgX43uDrvYARF4PU?=
 =?us-ascii?Q?Ot+ZUDT3lgjumxwJuyt3cldUWCjuD1LG3IVUhd5Hy1X2J83h604iFUj5vVVh?=
 =?us-ascii?Q?+QuqYO15ooCWQpmQCKbeEDoF4fiTK5WoL9ne6w61wDwRjg8wniLqbYTlPfCO?=
 =?us-ascii?Q?2jLJ5iRfgz65HmYjitYR+jxq8je9ppsqUux2K0AnpDe3pEbaUJmGzunkjIQe?=
 =?us-ascii?Q?97954r9XIq69Wkk4uMKImkvKWWffPagXqzztxkHg4hx0yA+VAvpcd+JlT+8A?=
 =?us-ascii?Q?X1IsTH/qR8ifuOAwYjb0sjJn60LPD4TBeB9tejtB7s+DQPlx4/WbQCawhPhc?=
 =?us-ascii?Q?uOl4fxLVyVNI2Tuc7MnCbp4+gexRqs+AlZis68MTDj70CselvmzzFZIdEuMS?=
 =?us-ascii?Q?Db30bvVvQQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: XAgf2Lnc2tG+ia9MR0UkzryDz86jeOc9oJXvpNBPCVnWDFMJTevOUPcKlu6oPskAyTL0Y1grRZdujWzd8qu9rOSuxkCeCAq1GzQ5UZ3VZ3nQ6kbhG66/O+09j2WhvvaLUkl0Nsn2F7BR819HHNnLTUkv6C1Thq79SaBu2ljE6OT57302MSEXDp2/b8PFIg9Ax+8Cj2oTxDtjcQMa+wAUzcYVC2vpHyhkpyHG2oSKArsN5Blw13AZfrOnURPF9FAoYWL+To0zQLv2nMgRaOcmFuZADWzwGmo7OjsU3avFH4cbnYJngIAgKTfiYyLsc+6Iuh0m5u1ORDpDsH18uMFXkA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f5d67dd-b8c0-4525-1d49-08df570e6801
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:39:09.8383 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XjCy2o4FOEAyNd3CPkBs/BGHmITezuFfUfu25G3cQbWWMi/w2JtxYd4hrX2Ym45PdC8IyCMlibHVbgEtBK8/ng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7518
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

Read the package and PCIe link residencies with xe_pmt_read_sample()
instead of reading them at fixed offsets. Add their definitions to the
PUNIT GUIDs, at the offsets read today, and remove the fixed offsets.

No functional change.

v3 (Rodrigo+LLM):
 - Drop the include of regs/xe_pmt.h, not used anymore.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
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
index 6c8850774a56..1c75dc173c60 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -820,6 +820,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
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
@@ -831,6 +841,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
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
@@ -842,12 +862,31 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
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
index f99d6f4a2213..14ebfd0b7bf3 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -17,6 +17,15 @@ struct xe_device;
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
@@ -30,6 +39,15 @@ enum xe_pmt_sample {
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

