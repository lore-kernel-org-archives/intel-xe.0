Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416BF606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F+OnP+Y0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCC2410F632;
	Mon,  7 Dec 2026 19:25:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A549B10F61C;
 Mon,  7 Dec 2026 19:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671502; x=1828207502;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=JL8XNBbNuGqcaTQQXyv27+aypx7Nk5uao9hNzuR0Ssg=;
 b=F+OnP+Y0snFGZvvjjIRBpq/fq+PVCRAaJx57w5GXqoQgFTXRs5pwWjTW
 VWRbYT5fQmnxSduaYy3doV2Ek/naMM0H4A5Io3WVWcCc4m1wiY01uV7Db
 JU3mgLMgND4j5yb7pKscHghv6fThwzf7ag/2BCi7ot+eLCfXFHYgUdpOh
 MBypwmDw0rGf7Zic8Gbd9umgaXNpzqG8IYSB9RkXSm+GSVBbVK8Xg8dHi
 zhFVqZVLoD6TYJ0yFW8eDa/k56uPAK0nBI6YGTiZ/L0J1cTmuYvYqZgPC
 ic5XGaRiBE2DhvgqUbqnFbxWPQo4pwx4SsogDOhXzcuoB2lrbnMgS16Cp w==;
X-CSE-ConnectionGUID: OvcI8NpEQZ+lJmHjg6IDWw==
X-CSE-MsgGUID: e1WFs86yRJ+s+v1u0OTBqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5514155"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5514155"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:25:01 -0800
X-CSE-ConnectionGUID: BVI1m9dnS2+pgvH2V1xS2w==
X-CSE-MsgGUID: aIrfRqQORgaDfUtS0GnyOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14571097"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:25:00 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:59 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:24:59 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.61) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b08Csb0GXl5Pif6T8orHb0PgXtTq8Ch20FISwu8B9vKyLcQuYLsvMNCkSenNqHuBiQnZj7wg4ykh8Xx4ImwJ0s8/2nQnx4gdD4xkCvvfYaQHDmpp7BxySf+AE6YHUVbUSCdmGSTf9dEeP6lkRIMlUJtpr1yuA0nrMfUBRMy9TcsBU0cli40WyxSibq72V8nvmwEsov47JR7PMC9tuXCjwni5Uat+Y5kxSEd9CIEUOWT0uLbc9XZyDgtqnQDeWYmfSKdxKc1fIgc97viMLT2SBdjOzrjdlbXM98MBnZHeBMYjEhI05KUUpjG/BbIN+VTwdHzaLnX6Vmx007+0GBc7dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JL8XNBbNuGqcaTQQXyv27+aypx7Nk5uao9hNzuR0Ssg=;
 b=yT+hGdskyVDQ+5p/4tvZtzRShjgq7ZTklGFNnz6Smqoe75GCv9i6fl25I0CFTmN9m7MUDcR0fQEyl53ujpSTVbGbxgq20gBb4JhEgv5y3eOahRRE3zFsCCkrcbQzbhViEuli06OLGSXWvUBN+LvXuPTX+MHXjTq2PSrMvt7fCMdqE0PYhoHIs4FprVabWVl+AaIYfBAxiHC9tkzOj+/fqptlodebWuSlEG8201+5LBUsY5wRuFNrKEvd6qmLeaz8+9aCriadBPPUQUYuK6pVXU1ZaM2WWuSrVepJAhIBL6yIVrH2ORWD7NcCwve9AqH31zOMbNrQSSVR97+OJapoqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by SJ0PR11MB4912.namprd11.prod.outlook.com (2603:10b6:a03:2ae::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:51 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:50 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH v2 11/13] drm/i915/ddi_mgr: Verify and restore DDI allocations
 after runtime resume
Date: Mon,  7 Dec 2026 21:24:13 +0200
Message-ID: <20261207192418.1584765-12-imre.deak@intel.com>
X-Mailer: git-send-email 2.49.1
In-Reply-To: <20261207192418.1584765-1-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: GV3PEPF0001DBC7.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::6b3) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|SJ0PR11MB4912:EE_
X-MS-Office365-Filtering-Correlation-Id: 931225f8-e6e9-4837-8296-08df5497c37a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261009221227099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: hOZ/WBblIbn6rOAQRu1wwvLqHNu7CB1bMf3b4PDHG9/ap8A7ilmwA14jhK3ayL59BDfNVPk1Yco4yDD1HWBchhSE9wtwWhzSZCl+0HMqv/1QpzKayf9FtMc48vNLxHcWq7DyDvJ1RCqh0mFcoA6aXUApdCXXLfNFijMLlP8nwXw62ezj8CBRCukLusO6lCNGWMn4Ho8yqWsanPsQSHx4PuXzfJCoizTmmhsYbhakA5rCKg7z0LRCMFWf6EkMwwc4ZsftS/AzL0oUyqag+i5RvaHDS6nikG8bP773TavejNSBmKrX0+JCcc2ceKdLrTutlpLZciK302eImj/G8lR6WvmiQZN434gFxmjOVGcrRIHFtxfuAjqoKR0/2S5UdiV829S1fWe4Qw85E3QJ2zgHBoPrtWvVHwf4MDASF8CYBjlI72AIUHEY+HMgD66u87qnsl0xklotx+hOC7C7doF5HkRlR2HSrEM+M4bTR2fSQjB3p3aMC5hVfTQIfuJ6iTQeVn9Vap2pM5EL+VtqGgNKz6u/49cl+iaE43yilrcmcN0Kfd9MC43481SzKVtHaugpXvBOdvunbxih1gMJghJnCH9MNVjso8KzyCJjZpu8GWgU7UA6jVUku1sqQHt/SxqtecYqqwKSJiFmvpTvVdXTuH8eGXLIBgiNOkI0tXjcuHM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261009221227099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3HWRKQ8Vx9YVmN0tHZcToikrBQd46KNmOlaIdhVF9sXuvttDa+tdrhPCbZV3?=
 =?us-ascii?Q?H5gYx53Icv0JLE6/ltpcEQYu94Bd12yD7jvcXeMQwaAs+RJHSy00mD3LrgxN?=
 =?us-ascii?Q?3FJujUU7zxD3C2sMu4NOOQm4A/0kgPiZ22o7kuXzGV4CZo0p6Cg3I38vCxJI?=
 =?us-ascii?Q?hgMk2IdsmNbiuNM91A/sogs1QlWouuOwYwIRpDc00+Uz0KBQf7DuUTcHt/uT?=
 =?us-ascii?Q?elxzpnJ1Jk/2RcM6t/GfIqqMqbpeFGWNNzxh6IFN1vXZoBrZrdq39Ubyhhb3?=
 =?us-ascii?Q?bk5kXZDb3yQ4C4aAdNj7ynxhogdG82213kJMF3A1mpDTq3/rw+xduLgoSqIr?=
 =?us-ascii?Q?Qmx5RQlI47TB9BEhk6u1Bd1ZE4emEAB1vdowVNxswCPxn4Yqlu4DzLvVXuHP?=
 =?us-ascii?Q?2iZD/yWT8VOgEFxN2mMMtARajn1pOLkihR4qJToH4M6wiVE6lJkH10IfL+Xp?=
 =?us-ascii?Q?elEt+K3WriVpYAYE3ZCzmvSZs96zXfTmjUUZsQZx2KfRDRPnyzaHFPqUh17s?=
 =?us-ascii?Q?hoyb4MLFVAehjJlKwMHxdX16rjYJQUQfwlpJ6O+ukNq4kQLR9lzCUVA0m7mf?=
 =?us-ascii?Q?p/Kidjk+Lff62Ghej2xxp5liyHoWP8YfkOO5rKFfblEhbvNSMD5/ROwZ8qRi?=
 =?us-ascii?Q?hC8X7mx+r6QypfZM3jnFe1BFFkUaGr2BD907SQ5C/uMmXOQrHWax3euXzuVc?=
 =?us-ascii?Q?xrhj8CkWDEs+hkvEDsWuqqmFgZKfrbAj35nLcym/NgJ36Os3/9TFy9en4xlX?=
 =?us-ascii?Q?7CeOZZNeS8WnGsXW2O22MWrLXsddPkSjvTlKk00vy1z7uJ7NHJT2/VXxK7sa?=
 =?us-ascii?Q?vUpF53Lw312YlKAfSzO9Bq+R1uSJ3YCm0aRyeXgq7kyzqaIUEHtl3DJNudMB?=
 =?us-ascii?Q?Wy/N6PIAAQuGKYslgaFGn8cq7j2hgtNlXvxFcqLp+5zwhFLptM5qAiXWKrha?=
 =?us-ascii?Q?UVUsC4Vr0yg/Oat6eFt0bAlnf4wSulSX4PjWCxkwAffY9lbvPDz1eFPdBIgU?=
 =?us-ascii?Q?kbUhKdWXCwMTDSR+xLtMSz/4+2n7ftaQg5grK3JwaTSwqLAIFuxYqTqknM9h?=
 =?us-ascii?Q?YL4PG3oWEYfiTrEylpHK41Pdy7zMnuIMXDsTM2MPusxmZUf/K/ezn2zIkfGX?=
 =?us-ascii?Q?nez3tf8sEN9gS8UzNkEiI/KnilfQpLmHLzRrkAgD2v4tmSq66Vrv0CGk5h4C?=
 =?us-ascii?Q?sgzkub3r9iy5ThmGlqLZAg4qVbBxnQ6libC8zTRZQjTqthPAcVXRilZgJNyQ?=
 =?us-ascii?Q?kEfBSLyLt/WIab+d4iHFvFQnXTsKsR+FlJ+eqXF2PqPP0FkY0z0a6T6x6/f1?=
 =?us-ascii?Q?nGFQdzM7dOeksag2vmGRDIJAiTREYB6sqJ1BnDXo64xLKum3W0IL9X500wT7?=
 =?us-ascii?Q?WMjblxDjRsXPCW/V1A+3t1K44MsnWnQNbnukyPTuIQdRbf0Y6XA2wIO46c31?=
 =?us-ascii?Q?GCjLU++dE2923hjPuGCywZ3BfYW+ERqE3yOMVHXHjdjWg9J4CrPMQLy8+mPC?=
 =?us-ascii?Q?5JuO0MgEay4N6B1viInsigpKCSE0awadMkBHt/PvO3KIpeAue0V+ybr7AH3s?=
 =?us-ascii?Q?FbBK1CTfDHLH7BNoALtuL3UE2eQoimpA8apC7h9AiraR5wsBXa0mu8H6grUB?=
 =?us-ascii?Q?6yzpdusB/EvCckH9aWa8QaG3p7f78mRv+8WH+8qtQabaQJIeZqjI6hQiUk3z?=
 =?us-ascii?Q?P5jvh79rsOpZEC/IrBvDy8DwHr7ALZSYHxauiXIDpsybbQFnpNpAG9NuUFXM?=
 =?us-ascii?Q?9yrZATv/Nw=3D=3D?=
X-Exchange-RoutingPolicyChecked: bEfd8qV4dno+lGTw5iy+LjZ2rR12WshoOvQhWL+H0wrCA0JfUPzNtuEYcP1sruynXVH7JzzF8e9onSD4KKwEjJUPQex3f0kP/VJDsb5bfjK8bUIstIdrqFpsRB7+QSRcFIZ5UWvWOhiv19mZVHy8HSwwky9f3EAiTxce9WOczjhx15IohCiOg/IhjKPasUK7rMFDmcCkaJGeY/vG5FBDFaNVFUwornvIOZHKACGp4VwbfAbXJYZU69HvbuEbsctTXeLx6Ug9o02RliN2GE9OwYH1TFVco3TTemX/G44KMjA9axCMipIATs5DLM24AkbYiHN3hFbWJXiThIOk7N/BcA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 931225f8-e6e9-4837-8296-08df5497c37a
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:50.8998 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RJ/rO5LgpA7bhmwduK/+zAF5Y+mAf4uYEKEvPu1XU5Bd1ArRLFStCG+Faq3zzGyKC3813psQGLbtX+yHj/tXyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4912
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that the IOM resource pool and recorded legacy PHY assignments are
preserved across runtime suspend. Restore missing legacy assignments to
their original DDIs when those DDIs are free and the PHYs have no other
assignment.

Firmware may reuse a legacy DDI while the device is suspended. Track
allocations that could not be restored separately from the saved routes,
and report their connectors as disconnected until the allocations can
be restored.

During atomic check, reject a connector state that assigns or keeps a
CRTC on a connector whose DDI is unavailable. Recheck DDI availability
in the atomic commit's prepare phase because taking the commit's runtime
PM reference can reveal that an allocation was lost after atomic check.
Skip this check when the new connector state has no CRTC, so userspace
can still disable the output.

v2:
- Document why xe must verify DDI assignments before
  drm_mode_config_reset() on D3cold resume (Jani).
- Clarify in the commit message why atomic prepare rechecks DDI
  availability after taking the runtime PM reference.
- Reuse the DDI mask helper to check whether a DDI is disabled.

Cc: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_ddi_mgr.c  | 122 ++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_ddi_mgr.h  |   2 +
 drivers/gpu/drm/i915/display/intel_display.c  |  12 +-
 .../drm/i915/display/intel_display_driver.c   |   3 +
 drivers/gpu/drm/i915/display/intel_tc.c       |  33 ++++-
 drivers/gpu/drm/xe/display/xe_display.c       |   7 +
 6 files changed, 177 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
index 3792ca9394f2e..5c8f985ff3a60 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
@@ -56,6 +56,7 @@
  * the pool.
  */
 
+#include <linux/compiler.h>
 #include <linux/iopoll.h>
 #include <linux/minmax.h>
 #include <linux/seq_buf.h>
@@ -103,6 +104,7 @@ struct intel_ddi_mgr {
 	const struct intel_bios_encoder_data *alt_devdata;
 	u8 ddc_pin[INTEL_DDI_MGR_NUM_PORTS];
 	u8 pool_ddi_mask;
+	u8 disabled_ddi_mask;
 	u8 legacy_phy_mask;
 	u16 ddc_pins;
 	bool has_hdmi;
@@ -157,6 +159,13 @@ bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi)
 	return mgr && ddi_mask_has_port(mgr->pool_ddi_mask, ddi);
 }
 
+bool intel_ddi_mgr_is_ddi_disabled(struct intel_display *display, enum port ddi)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+
+	return mgr && ddi_mask_has_port(READ_ONCE(mgr->disabled_ddi_mask), ddi);
+}
+
 bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display)
 {
 	struct intel_ddi_mgr *mgr = display->ddi_mgr;
@@ -225,6 +234,11 @@ intel_ddi_mgr_get_devdata_for_ddi(struct intel_display *display, enum port ddi)
 
 bool intel_ddi_mgr_aux_available(struct intel_encoder *encoder)
 {
+	struct intel_display *display = to_intel_display(encoder);
+
+	if (intel_ddi_mgr_is_ddi_disabled(display, encoder->port))
+		return false;
+
 	return !intel_ddi_mgr_is_legacy_pool_encoder(encoder) ||
 		intel_bios_encoder_supports_dp(encoder->devdata);
 }
@@ -250,6 +264,9 @@ bool intel_ddi_mgr_connector_available(struct intel_connector *connector)
 		return true;
 
 	encoder = &dig_port->base;
+	if (intel_ddi_mgr_is_ddi_disabled(display, encoder->port))
+		return false;
+
 	if (connector->base.connector_type == DRM_MODE_CONNECTOR_HDMIA)
 		return intel_ddi_mgr_is_legacy_pool_encoder(encoder) &&
 			(intel_bios_encoder_supports_hdmi(encoder->devdata) ||
@@ -966,6 +983,111 @@ static void update_hpd_sources(struct intel_display *display)
 	}
 }
 
+static u8 legacy_ddi_mismatch_mask(const struct intel_ddi_mgr *mgr, u32 resources)
+{
+	u8 ddi_mask = 0;
+	int ddi;
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
+		const struct intel_ddi_route *route = &mgr->route[ddi];
+
+		if (!(mgr->pool_ddi_mask & BIT(ddi)) ||
+		    route->mode != INTEL_DDI_ROUTE_LEGACY)
+			continue;
+
+		if (IOM_DDI_CONSUMER_GET(resources, ddi) !=
+		    IOM_DDI_CONSUMER_PHY(route->phy))
+			ddi_mask |= BIT(ddi);
+	}
+
+	return ddi_mask;
+}
+
+static u32 restore_legacy_allocations(struct intel_display *display, u32 old_resources)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	u32 new_resources = old_resources;
+	u32 readback;
+	int ddi, slot;
+
+	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
+		const struct intel_ddi_route *route = &mgr->route[ddi];
+		u32 consumer = IOM_DDI_CONSUMER_GET(old_resources, ddi);
+
+		if (!(mgr->pool_ddi_mask & BIT(ddi)) || route->mode != INTEL_DDI_ROUTE_LEGACY)
+			continue;
+
+		if (consumer != IOM_DDI_CONSUMER_FREE)
+			continue;
+
+		for (slot = 0; slot < IOM_DDI_NUM_SLOTS; slot++)
+			if (IOM_DDI_CONSUMER_GET(old_resources, slot) ==
+			    IOM_DDI_CONSUMER_PHY(route->phy))
+				break;
+
+		if (slot < IOM_DDI_NUM_SLOTS)
+			continue;
+
+		new_resources |= IOM_DDI_CONSUMER(ddi, IOM_DDI_CONSUMER_PHY(route->phy));
+	}
+
+	if (new_resources == old_resources)
+		return old_resources;
+
+	intel_de_write(display, IOM_DP_RESOURCE_MNG, new_resources);
+	readback = intel_de_read(display, IOM_DP_RESOURCE_MNG);
+	if (readback != new_resources)
+		drm_err(display->drm,
+			"DDIMGR: DDI restore mismatch: requested 0x%08x, read 0x%08x\n",
+			new_resources, readback);
+
+	return readback;
+}
+
+void intel_ddi_mgr_verify_state(struct intel_display *display)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+	u8 old_disabled_ddi_mask, disabled_ddi_mask;
+	u32 resources;
+	int err;
+
+	if (!intel_ddi_mgr_is_enabled(mgr))
+		return;
+
+	old_disabled_ddi_mask = READ_ONCE(mgr->disabled_ddi_mask);
+
+	err = iom_lock(display);
+	if (err)
+		return;
+
+	resources = intel_de_read(display, IOM_DP_RESOURCE_MNG);
+	verify_ddi_counts(display, resources);
+
+	err = verify_ddi_pool(display, resource_to_pool_ddi_mask(resources));
+	if (err)
+		goto out;
+
+	if (!legacy_ddi_mismatch_mask(mgr, resources))
+		goto out;
+
+	drm_dbg_kms(display->drm,
+		    "DDIMGR: Legacy DDI allocations changed during runtime suspend: 0x%08x\n",
+		    resources);
+
+	resources = restore_legacy_allocations(display, resources);
+
+out:
+	iom_unlock(display);
+
+	disabled_ddi_mask = legacy_ddi_mismatch_mask(mgr, resources);
+	if (disabled_ddi_mask == old_disabled_ddi_mask)
+		return;
+
+	WRITE_ONCE(mgr->disabled_ddi_mask, disabled_ddi_mask);
+	drm_dbg_kms(display->drm, "DDIMGR: Disabled DDIs: 0x%02x -> 0x%02x\n",
+		    old_disabled_ddi_mask, disabled_ddi_mask);
+}
+
 static int init_ddi_resource(struct intel_display *display, int ddi)
 {
 	struct intel_ddi_mgr *mgr = display->ddi_mgr;
diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
index db10d0e8b3a97..fddd69564b84d 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
@@ -14,8 +14,10 @@ struct intel_display;
 struct intel_encoder;
 
 void intel_ddi_mgr_init(struct intel_display *display);
+void intel_ddi_mgr_verify_state(struct intel_display *display);
 
 bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi);
+bool intel_ddi_mgr_is_ddi_disabled(struct intel_display *display, enum port ddi);
 bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display);
 bool intel_ddi_mgr_is_legacy_pool_encoder(struct intel_encoder *encoder);
 bool intel_ddi_mgr_encoder_has_lane_reversal(struct intel_encoder *encoder);
diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 19caae633d29f..1c03e801e21cd 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -68,6 +68,7 @@
 #include "intel_cursor_regs.h"
 #include "intel_cx0_phy.h"
 #include "intel_ddi.h"
+#include "intel_ddi_mgr.h"
 #include "intel_de.h"
 #include "intel_dip.h"
 #include "intel_display_driver.h"
@@ -6812,7 +6813,16 @@ int intel_atomic_check(struct drm_device *dev,
 
 static int intel_atomic_prepare_commit(struct intel_atomic_state *state)
 {
-	int ret;
+	struct drm_connector *connector;
+	struct drm_connector_state *conn_state;
+	int i, ret;
+
+	/* Runtime resume may have invalidated a DDI after atomic check. */
+	for_each_new_connector_in_state(&state->base, connector, conn_state, i) {
+		if (conn_state->crtc &&
+		    !intel_ddi_mgr_connector_available(to_intel_connector(connector)))
+			return -ENODEV;
+	}
 
 	ret = drm_atomic_helper_prepare_planes(state->base.dev, &state->base);
 	if (ret < 0)
diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.c b/drivers/gpu/drm/i915/display/intel_display_driver.c
index c13471a5a10e7..b018608eae032 100644
--- a/drivers/gpu/drm/i915/display/intel_display_driver.c
+++ b/drivers/gpu/drm/i915/display/intel_display_driver.c
@@ -30,6 +30,7 @@
 #include "intel_crtc.h"
 #include "intel_cursor.h"
 #include "intel_dbuf_bw.h"
+#include "intel_ddi_mgr.h"
 #include "intel_de.h"
 #include "intel_display_clock_gating.h"
 #include "intel_display_core.h"
@@ -962,6 +963,8 @@ void intel_display_driver_pm_runtime_resume_early(struct intel_display *display)
 /* after irq resume */
 void intel_display_driver_pm_runtime_resume(struct intel_display *display)
 {
+	intel_ddi_mgr_verify_state(display);
+
 	/*
 	 * On VLV/CHV display interrupts are part of the display
 	 * power well, so hpd is reinitialized from there. For
diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
index f878494bcb388..e01f367007424 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.c
+++ b/drivers/gpu/drm/i915/display/intel_tc.c
@@ -10,6 +10,7 @@
 #include "intel_atomic.h"
 #include "intel_cx0_phy_regs.h"
 #include "intel_ddi.h"
+#include "intel_ddi_mgr.h"
 #include "intel_de.h"
 #include "intel_display.h"
 #include "intel_display_driver.h"
@@ -1173,6 +1174,17 @@ static void xelpdp_tc_phy_get_hw_state(struct intel_tc_port *tc)
 
 	tc_cold_wref = __tc_cold_block(tc, &domain);
 
+	if (intel_ddi_mgr_is_ddi_disabled(display, tc->dig_port->base.port)) {
+		tc->mode = TC_PORT_DISCONNECTED;
+		drm_dbg_kms(display->drm,
+			    "Port %s: skipping PHY readout, legacy DDI allocation unavailable\n",
+			    tc->port_name);
+
+		__tc_cold_unblock(tc, domain, tc_cold_wref);
+
+		return;
+	}
+
 	tc->mode = tc_phy_get_current_mode(tc);
 	if (tc->mode != TC_PORT_DISCONNECTED) {
 		tc->lock_wakeref = tc_cold_block(tc);
@@ -1195,6 +1207,8 @@ static void xelpdp_tc_phy_get_hw_state(struct intel_tc_port *tc)
 
 static bool xelpdp_tc_phy_connect(struct intel_tc_port *tc, int required_lanes)
 {
+	struct intel_display *display = to_intel_display(tc->dig_port);
+
 	tc->lock_wakeref = tc_cold_block(tc);
 
 	if (tc->mode == TC_PORT_TBT_ALT) {
@@ -1203,6 +1217,10 @@ static bool xelpdp_tc_phy_connect(struct intel_tc_port *tc, int required_lanes)
 		return true;
 	}
 
+	/* AUX transfers and modesets reject DDIs without their legacy allocation. */
+	if (intel_ddi_mgr_is_ddi_disabled(display, tc->dig_port->base.port))
+		return true;
+
 	if (!xelpdp_tc_phy_enable_tcss_power(tc, true))
 		goto out_unblock_tccold;
 
@@ -1227,6 +1245,14 @@ static bool xelpdp_tc_phy_connect(struct intel_tc_port *tc, int required_lanes)
 
 static void xelpdp_tc_phy_disconnect(struct intel_tc_port *tc)
 {
+	struct intel_display *display = to_intel_display(tc->dig_port);
+
+	if (intel_ddi_mgr_is_ddi_disabled(display, tc->dig_port->base.port)) {
+		tc_cold_unblock(tc, fetch_and_zero(&tc->lock_wakeref));
+
+		return;
+	}
+
 	switch (tc->mode) {
 	case TC_PORT_LEGACY:
 	case TC_PORT_DP_ALT:
@@ -1733,6 +1759,9 @@ bool intel_tc_port_connected(struct intel_encoder *encoder)
 
 	drm_WARN_ON(display->drm, !intel_tc_port_ref_held(dig_port));
 
+	if (intel_ddi_mgr_is_ddi_disabled(display, encoder->port))
+		return false;
+
 	if (tc->mode != TC_PORT_DISCONNECTED)
 		mask = BIT(tc->mode);
 
@@ -1880,7 +1909,9 @@ static void __intel_tc_port_lock(struct intel_tc_port *tc,
 					  false);
 
 	drm_WARN_ON(display->drm, tc->mode == TC_PORT_DISCONNECTED);
-	drm_WARN_ON(display->drm, tc->mode != TC_PORT_TBT_ALT && !tc_phy_is_owned(tc));
+	drm_WARN_ON(display->drm,
+		    !intel_ddi_mgr_is_ddi_disabled(display, tc->dig_port->base.port) &&
+		    tc->mode != TC_PORT_TBT_ALT && !tc_phy_is_owned(tc));
 }
 
 void intel_tc_port_lock(struct intel_digital_port *dig_port)
diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
index 0f35105b7d29c..795eee2537b9d 100644
--- a/drivers/gpu/drm/xe/display/xe_display.c
+++ b/drivers/gpu/drm/xe/display/xe_display.c
@@ -13,6 +13,7 @@
 #include <drm/intel/display_member.h>
 #include <drm/intel/display_parent_interface.h>
 
+#include "intel_ddi_mgr.h"
 #include "intel_display.h"
 #include "intel_display_core.h"
 #include "intel_display_device.h"
@@ -337,6 +338,12 @@ static void xe_display_disable_d3cold(struct xe_device *xe)
 
 	intel_dmc_resume(display);
 
+	/*
+	 * TODO: Move this to display code, keeping it before
+	 * drm_mode_config_reset().
+	 */
+	intel_ddi_mgr_verify_state(display);
+
 	if (intel_display_device_present(display))
 		drm_mode_config_reset(&xe->drm);
 
-- 
2.49.1

