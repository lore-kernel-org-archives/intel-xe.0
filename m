Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C0B606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CALzLMKD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AE46112B8F;
	Thu,  3 Dec 2026 20:10:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00CE3112B91
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328646; x=1827864646;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=q+931vRR8HlV/PAllnKHCJB2UgOHqLnRE98U+A7uS5g=;
 b=CALzLMKD0bFUO/smYG+2tOmfT4YTKJ9OVFVzExaJtYTNxkMBX4UBylnA
 Ds5FMAW3pqxlK0hRX5pHSIGmcubEFDV+1AOiL5M3jrM0O67F6r1Vua26b
 mmQVXNQAB1pZR1IUyaf7DZvg9P+n77yez4lXp4RscVlizCh+3bWiIbU/m
 VNPSzs1jUHi12dzgxb4gtKJUOh7zEWkhJJT1pRno+ZafGamDTwXh4yaH/
 tYgk8166C3ryr2KuXnUbTGG2VlqRFo2K8xYdK1H0nh+nH0mdalIQTK9B5
 ONcnCqY/NQwLIm/LS+Uz9158JwTD62WHFuPDMm6i/Lrl0Y5QctQp+QC0l w==;
X-CSE-ConnectionGUID: cYwg45lCRTGgT3oy9yB7oQ==
X-CSE-MsgGUID: 9iubIVJiRk+TADrjncizPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5275084"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5275084"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:45 -0800
X-CSE-ConnectionGUID: LLFBz93JSRSPlIVCn4njvg==
X-CSE-MsgGUID: 6vJWi+ckSDiEA9spzOXBsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13938604"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:46 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:45 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:45 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.50) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rw/rJxW7p6wLIlQrbO6/P3/aYzpCOHRWVNvssp8aLwHj8IDMOoaveXOdPZKFCTxXg3yE+17AxgyQiP6oIw5nhIWlWnK5RfnMw8GLvvM1oXhrK/TJPMOI9SNl7mq4DCnlh5roPdjunZW2mEDtoVW3aDvlUlfs7NiRfZjEbRkFJSfjeHue+Ro+zwzib1RscxUi+winQWl44d1A1B09np1ge85i5EsQ9j0m8gaLl8/OHiIqAYc6xd/O1az9d4Us+TpYpbaHurvV4/T8SBjpHfvkiRmEEmhhWp+h+4E6qr0UTn8sZQLMSaBEXqyUZhhkw68cCVzpPoRT4s0PHxFsYKgFmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q+931vRR8HlV/PAllnKHCJB2UgOHqLnRE98U+A7uS5g=;
 b=eoBcIf3hjBCf+afVHgMq12cpU96bpcRE8/yt5cR+U2v3BsAYxrReINecpBer9D2pKuB9ziQG5scYJRBhjhmTUll61loOg9CCKJUiICFMcvbYhdKH7EQ8LJij8AO+GaEzOTxj8NNTXmfK9y2n4bjC0+dPB0ejMCcdTVqYfywJ1a77WUKeUNPWJJJjWE8yL81IjHWV1acJPqWhjgOHRK0L95/8FPtotw/Xd7rskPGXYj8eTL/KQLTBS39S3Mz7LP6gx/d2pf9OUOBVWe7P9DH6qo8s5oUTPPV0c4fEUwWs2GYsExAyKmPc4o8S756jWxjezOvpFAqwKbwZCTGnAEvz+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9231.namprd11.prod.outlook.com (2603:10b6:208:560::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:28 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:27 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 06/15] drm/xe/vsec: Remove xe_vsec_get_guid()
Date: Thu,  3 Dec 2026 15:10:10 -0500
Message-ID: <20261203201003.2301159-23-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0061.namprd05.prod.outlook.com
 (2603:10b6:a03:332::6) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: 89318ffd-fea9-409a-eeb1-08df51797843
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261021123027099003|10067099003|56012099006|11063799006|261026121527099003|261009223027099003|261022115727099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: sWOQvL/T0i7QxZ1SQ+gd2qEpG1sRoQ2z1mS9ry68FeiMvhzq5liy+s32jYjpP84jucOMsuqQQtaz3D3nMUsXEQ2k7JNfJFDaq+LGLOoLcU0uxq1U95Zmo3nDPLhtdrG/e8kq5TPIOxxmnXDMLhR44edmB/3TfoIyIX0e0BVQ0SHWzsZoOEb18gS8/EQyaKuOHFh//bcIhd7V3Henlyw1c6CZmxpFqiwN5GyhCTsHGHyS7a4nQ4yAOoEk0zaGQRGlklPcFx2hUX53S1JF602h5lKg/vl0casFkk7UKlFPENJswNqRuP17k6SV76PHkENWcUk2tlL/EFyLlZP0zLMUHRwoAciosaHgTf4UuOIE2qVCab41CFsdAI3lPcqnZYj3kiexf6PSO14y+tNipbVJNrZvcm7eCFEs7fOp1Kg6YKx9DVFwQ68IKFOOIeDiU41eR1hiNpcQEPvc8R9i9BUd4GxXkpI8VzloIqAH5SRn51O5eAxNdHlfJVUAuaIaJj6BmU5Y2AxvE9yfqTneiR01QDJraiVuJTNXg3+2Rk4xgQ6EE95ouhqg04iqj9SXdgnYs9yjj75dcy9mXmPtne/A8Bj6SKLRjIFxqYFj/6B99U1P9zG2DD9HAiijMtpDgQ5E8F+1cFdH3XHabzjafmXNbcCStjcvGqFzpqhAbnfq1EM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021123027099003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261009223027099003)(261022115727099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?A6fPQakZsuqdIz4z85wF4CQShav76kG+WUb1DocjcM5KG32ao4eriy5U/qSx?=
 =?us-ascii?Q?4Hbl8aTfBYdp9lxDKI11C+NE2w1cnHzAGjWLiqAvx3kSiCfHl6M2dbG50KEz?=
 =?us-ascii?Q?DSQezlDas56jBVgB3XnS4EASS8mQFZWyGhGyfGUPEs5rFuhs06oux3Np6FOE?=
 =?us-ascii?Q?BMjctNyV/F6lzO7CYbIpeExS+t6lrSRLgxHCKcsMCbAIddo7r75Sju+FbWNn?=
 =?us-ascii?Q?GKQTteuW1QMdNkLohMHiTkSUY1nC1r7wSeT/CkEG1++5jTKXROaQkDi7eD1W?=
 =?us-ascii?Q?VfHcq2vNOeeMm6Lq10VMAwC/fsxIcDo0U+GqkNtw+pniI5GBxsKJsnOSDSpu?=
 =?us-ascii?Q?6uns+rcXTvIPUasgNx3WNud95VDBTI5KckW6H9pMApMlsa/Jo/f+KxiBncdS?=
 =?us-ascii?Q?693joqFMydnX0Igadl0ESq6xxRLgKNbZWLNuFdhnmpI063XF9jC0an1+NBQx?=
 =?us-ascii?Q?VFpElk7rskbJIvwUJVOQfQOyUewwsc//1x7FRJkwxK4s8bMgXCFsi0LgM3cr?=
 =?us-ascii?Q?f8ilEd/BUh5AAndNOTUpeol5ze2/RFbVMIWz9Uq49Q+pAFIxMw7+I9hIeZ2k?=
 =?us-ascii?Q?G/ZeKIoBFdU7USHR1ka9p8BP+htOq9eBhYwMBHf5wBC8Y4JPEWAK32yKMFtG?=
 =?us-ascii?Q?9vQrrmgPq6FOSAaAkkvkf+43kJlqS+mB2lqthKu+g4MyNbR7aKe6ysQKUOkr?=
 =?us-ascii?Q?R+AOAqMS2h95qmJngip920hvOco2nv6iDllBc50q+wM9GEClLMvN7kLx0iGM?=
 =?us-ascii?Q?itGF7AVEZUPD08zFQpAbOXqCgX+JKvC24kfSM5qUY9cie36Lt7j/qVKAHa5Y?=
 =?us-ascii?Q?zV/cfJU6YIEvf6TX6nCBhx9YpDEz+HTbOMY3Y7YicOJ9f4T5GlAh84BN5BzQ?=
 =?us-ascii?Q?bo9wtTQgGwkM55IObC8glx+S+pBNjKwrVDN/52LVrJsNP3ld7pw4K6yFrXUi?=
 =?us-ascii?Q?nmWqjWstH9f77N/7l/K5XuDBLdx8OSA1djii+D7hXlgrumnZuXfpczMR1E6E?=
 =?us-ascii?Q?FnCcWCcbgk48SI4mDWzsKhQfQ3GN3I/+KNgKmf6J7odKuRDl1A9qUrFkC0Gx?=
 =?us-ascii?Q?wSR9gA3/i4kPzXa+oBX7d0O347XSYTdUoxdaMKrhoER7NFNmnRoFPdsOd06b?=
 =?us-ascii?Q?+OH3r/i2CJ2RmulrJfB9Zysr/EudywXkTf+q5UyEe9q9DxVLjfXXquVOhGSv?=
 =?us-ascii?Q?bWEwOTdN7FcyLIzzFYeb6i5EqrxtMyAGek4o4CyNv5syOzKdS2b/AFKMfWQ5?=
 =?us-ascii?Q?vKm5e1cwyo4Z2IELh8z2JJWpD3+swBBf8oo+ZV7v55fISaPUzAUZo0rec0ia?=
 =?us-ascii?Q?COwwYfdGA9qWh/s3TJlQV73J9chlkwIzqb1CAnuBjYLoMP+/XWA6yrOunfAb?=
 =?us-ascii?Q?/6WPIK2mqCn7yRysAeXaRXRKQ5YtKj0zCd+x9Z62QV4tt87IiCfXEwMcX/i/?=
 =?us-ascii?Q?g+QlR13V4L/BGfsVP36tweoseGiOFjOvsqg/uJdNcIZImelya1i1wuhY7A1Z?=
 =?us-ascii?Q?Jzi7YfhvDFmVhS9jJ+zv4J1IpHK6sJpYzHpKFLg2PCvyDl3qsPO8byuUYHf0?=
 =?us-ascii?Q?gijRBtit+UjYmKDincykexsJn2p3yAcl6CMCH/mr8TwRIx1/fIA35w4bv2Pj?=
 =?us-ascii?Q?gvX8uFaA4xWzML3SqsLDISSM5AUHVFpxDjzWqvLBXm/bgWVR/HzXTu9SZ/na?=
 =?us-ascii?Q?lA2tq7bwq91pmKv86Qg+phSTwEcWxNhE7IM/j98BSD0C2BVm2JBNi2fHk1+c?=
 =?us-ascii?Q?DdmwLQ9tRw=3D=3D?=
X-Exchange-RoutingPolicyChecked: hRCm7YFU1/5Xml8DkaOEJipNSrMk+dZDoL1cjUmrfWO/5y/0/ZvtzfWveUy6/hALvOdedkY0ud8bGpditj22mvvk2bH6kqLazPiO22k5Tr00m6z//OZ2WiLkTS2qj+l77P/ZoNnUGSkRe1J/104iv6oaqRWUyueX2mLKBCkNIkLYcc0mO7lIf9eUfs/WDK075zu+N/5NZ0Bn0jlmqje+S6M6DI+iX6QfgHmDBLghehk0Y27GEl/67iFPGzv3gFDPHkVnQ4lm3Zt6hPjbrDLpwOcD9ZRPcPKdKRaf/hppD6RcqREFcUDC6bSClIn2X6v846HU8XQfmLquMXJeVDIhnw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 89318ffd-fea9-409a-eeb1-08df51797843
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:26.2662 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4pKw3cbsaBgKt2DkusG3vWGbY82huLwyhyFTe260NypNIDzLFtIzXMaLGYRiPJ3xP7Vfnyu0Zq9oF1HMSZHciQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9231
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_vsec_get_guid() has no users left, as xe_pmt_read() finds the GUID in
the discovery entries. Remove it, with its cache and the PUNIT GUID
registers.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h     |  3 --
 drivers/gpu/drm/xe/xe_device_types.h |  2 -
 drivers/gpu/drm/xe/xe_vsec.c         | 59 ----------------------------
 drivers/gpu/drm/xe/xe_vsec.h         |  1 -
 4 files changed, 65 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index 2a55a10be37a..bf4c3959a91f 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -10,7 +10,6 @@
 #define BMG_PMT_BASE_OFFSET		0xDB000
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
-#define BMG_PUNIT_TELEMETRY_GUID	XE_REG(BMG_DISCOVERY_OFFSET + 0x4)
 /* PMT telemetry sample offsets, see xe_pmt_read() */
 #define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
 #define	ENERGY_PKG			REG_GENMASK64(31, 0)
@@ -30,8 +29,6 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
-#define CRI_PUNIT_TELEMETRY_GUID	XE_REG(CRI_PMT_OFFSET + 0x4)
-
 #define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
 #define BMG_G2_RESIDENCY_OFFSET		(0x530)
 #define BMG_G6_RESIDENCY_OFFSET		(0x538)
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 62ca5c645179..2dd18c274827 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -507,8 +507,6 @@ struct xe_device {
 		struct delayed_work work;
 		/** @pmt.retry_count: late-bind probe retry */
 		u32 retry_count;
-		/** @pmt.punit_guid_cache: cache of the PUNIT GUID */
-		u32 punit_guid_cache;
 		/** @pmt.survivability_mode: cache of survivability mode state */
 		bool survivability_mode;
 	} pmt;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 3d20065dd269..cb62179e48c9 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -666,65 +666,6 @@ static void cri_late_bind_probe(struct xe_device *xe)
 	intel_vsec_register(dev, info);
 }
 
-/**
- * xe_vsec_get_guid - Get and cache the PUNIT guid value
- * @xe: valid xe device
- * @guid: returned guid
- *
- * Return:
- * * -ENODATA device is not active
- * * -EINVAL unsupported platform
- * * 0 success
- */
-int xe_vsec_get_guid(struct xe_device *xe, u32 *guid)
-{
-	struct xe_mmio *mmio = xe_root_tile_mmio(xe);
-	int ret = 0;
-
-	xe_assert(xe, !IS_SRIOV_VF(xe));
-
-	if (!xe_pm_runtime_get_if_active(xe))
-		return -ENODATA;
-
-	mutex_lock(&xe->pmt.lock);
-
-	if (xe->pmt.punit_guid_cache) {
-		*guid = xe->pmt.punit_guid_cache;
-		goto unlock;
-	}
-
-	switch (xe->info.platform) {
-	case XE_BATTLEMAGE:
-		*guid = xe_mmio_read32(mmio, BMG_PUNIT_TELEMETRY_GUID);
-		break;
-
-	case XE_CRESCENTISLAND:
-		xe->soc_remapper.set_telem_region(xe, CRI_IDX_TELEM_DISCOVERY);
-		*guid = xe_mmio_read32(mmio, CRI_PUNIT_TELEMETRY_GUID);
-		break;
-
-	default:
-		*guid = 0;
-		drm_err(&xe->drm, "Unsupported platform: %u\n", xe->info.platform);
-		ret = -EINVAL;
-		goto unlock;
-	}
-
-	/* the GUID is static, read once and cache for all requests */
-	if (*guid) {
-		xe->pmt.punit_guid_cache = *guid;
-	} else {
-		drm_err(&xe->drm, "Invalid GUID: 0x%x\n", *guid);
-		ret = -EINVAL;
-	}
-
-unlock:
-	mutex_unlock(&xe->pmt.lock);
-	xe_pm_runtime_put(xe);
-
-	return ret;
-}
-
 static u32 xe_guid_instance(struct xe_device *xe, u32 guid)
 {
 	return xe->info.platform == XE_CRESCENTISLAND ? FIELD_GET(CRI_GUID_INSTANCE, guid) : 0;
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 20f45b890c70..14d57374678f 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -25,7 +25,6 @@ enum xe_pmt_record {
 
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
-int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
 int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
 int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32 instance,
 		u32 offset, u64 *data, u32 count);
-- 
2.56.0

