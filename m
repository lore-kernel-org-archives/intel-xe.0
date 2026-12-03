Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D701D606A336
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kfKQX5Zj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9425E112BA8;
	Thu,  3 Dec 2026 20:11:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53BEA112B91
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328651; x=1827864651;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=KA6B2okjWqKGssgHlkfEK98TkghSbmO8scfHkataL3g=;
 b=kfKQX5ZjanTlISsxxf9x+GINang0CCI5JJ4WW161n69RjnRdW0HaIO0b
 JK8lHVHr8vMYAaqUjDHc4U7oqleuBCm8CffKJ/6xF8I/sPh2/MUMCya+t
 VHIcsIn99l9JPTMRkFGuKd6794q0/syzzX+8N2b0/FCWEak7kNpAgqRXQ
 f1SjGbn3XL7ALgP6sv9TY/lcxKYJTv4oc9YdB8f2q3Sjm9T8SiYDL7h2F
 uohsQAioSkkaJZo++X5ACpysMj045gdgCA5dGahD8EGssMENAJoR8y1DV
 d3oDqBWlFB+zZvhj6Lih8DK5TUX/qfTstzgydV0WH9vFxloiZFE+hgX4E w==;
X-CSE-ConnectionGUID: fOkDghpLTO2OgvnELEYnbw==
X-CSE-MsgGUID: 8feuKJioS9C5YUXB3drq5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5275090"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5275090"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:48 -0800
X-CSE-ConnectionGUID: udKJiU1sRJWdyf1KQhSf4A==
X-CSE-MsgGUID: aCzDq8K9SZac/XRbmmwUAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13938612"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:49 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:47 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:47 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.41) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MxKSaOisqiK8zU9Ly1gePwbVmid2KPNzBgUNhtt2Ttv3TegqVfIg2IDp0HgqA9b5en0Hfw1jb82SKKnkx7+n2yEm7tGs6epFdT+m2XAzfDXK6abZGo/aXM8VbMJVEJHpXWO3zeTOxTVGHEeK+yc2CYtWnmcN581MuzE+CWjN4Xvddf8kG5anVkUecXY/lfkAX9LOKGcG6JZvi5UAMNclclp4+okiCoqFjQHvr0xfMrd9bzTYtizACFAX4h6H5yP8c5f7hAlnZmEsgj3Y0rXLe8awhhjldwCLNLPjMupd5DzIDXyiFMxveGLmZD7aFrXA9VckRFcOKJT2P6V/5/fiDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KA6B2okjWqKGssgHlkfEK98TkghSbmO8scfHkataL3g=;
 b=InjJ1JMHQ6X0V5PeK+xKrSKSLaCA/93ednk2MQUH8KMbxhd5vNhTyyJXZCbF9pKnj9G5Xgnxz3ORslF5CpmVp8/u3jWU6dw6bOv7jlrAtPrlISX+DnpZx+nScjNwWXexIBv8w+bvMzsC15V0rR7RqnEb0vvPSfLz3hp5gfYazI7aJqrTFni028kCTUOX+RWPSAlwFGcd+DAV83UGd2wmgj4Px1ZsIAl/DPevscgpN96rQ4wBxmml0KZpyemRWJQOG2EzJs7M9V24BS+EeLuijkegvWoP6XDU2QdgwsFTZbNz6yuAI2KUsJHN2uUEbQnmUagPeONUvZqf184LSU7ooA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9231.namprd11.prod.outlook.com (2603:10b6:208:560::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:38 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:38 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 10/15] drm/xe/debugfs: Read the residencies as PMT samples
Date: Thu,  3 Dec 2026 15:10:14 -0500
Message-ID: <20261203201003.2301159-27-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0247.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::12) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: a96010b5-c205-4c7f-cb6a-08df51797f5d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261021123027099003|261022105027099003|10067099003|56012099006|11063799006|261026121527099003|261021121427099003|261009223027099003|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: oGNtKpb8pwxA+zVl7lFqhsd2EAc9VRrXZ+g4of3iDnjm68CHX0Tc3KELvPtlgmEYTCUguqWM9v9isL15m5h5O/JUD/EKLUyuKJhQZAfUAaztre4TVauleefjEW+UvFhbnXtD2GB26/d+UAKdxdbg4JazfsvUvV5AXf3UBEG5SEx9td7q73U43vohrwmdoa+CDhOOwKCJYBkPRf9OiaUgxNhiqYi2y6iJR8fNJHC35V1a8C7+g5SIs+ePnPUoVPTbeHInG3Bb4tMG3tFEvAVxAZUXxFaeWUz1l4VDZhjWke1COrdzrzOSLSVQksJQOt0LXKd+oNxlCDPcWoJZit53B+s5lF95AYoDKVSoCRMq3a5K/S3z7oRDatBWuj6QJUpOGmX+mvjm4nMb7nKw16M0C58TUhMeTOTwk2s3dwnCIYIiYUTnRQOWOnHvGhe0sfZHtnY29L4qIaMPKjOrwubaYFMf/iSR7w7UnCoP0h4pXn4525i1dyXsWUlRrb1aC+f9dDBYjNLpOxt8JgZRD8dWYihOxiqDsVJJoTXm7G/Ccjnj3W5u62IAeh9ay5FygCWaqB1HiFHJkcCtuzDAXpcAfF9cXD8DlzEGjzCOzuLkAJiC27g0uVl71w2CSlrRCuvZHn0Qmrw0sjDCsJCY/n+BvwOvE2+/vNDc6t91jdur5Oo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021123027099003)(261022105027099003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261021121427099003)(261009223027099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7/bkx5rWdoQhUr2kalPt46THLJLhyqP/jo+iBXCC4zN/CMx7ZFEPYYk6LrWz?=
 =?us-ascii?Q?AkUiBoiSHx32/N0h+Uo9yEPOzEo1VQTGdD6WqztTVCUyCcdf099oSvNPg4YX?=
 =?us-ascii?Q?snYXNq1fOjKt9Ficf7sYQwd2i1W+vnTvUOch0u7gRzheBW72+v0+QGjfcsU7?=
 =?us-ascii?Q?JxrmDzuAb9Ei6/RlqP/fEjIozMPBGMKK2dz07NPeaV0kbIqhSHklVGuQE84y?=
 =?us-ascii?Q?vmQKV+qc8OEOQn+MTlcXt+TFoMSI7jIdCOT1/WRfSxwNw8WwmcRBIHwMIJsr?=
 =?us-ascii?Q?lXBd3bTDdwBuC6DTMY7MYqws7vO+biBC0vcpH+A5p+TA4ogl6Spipbejm9z6?=
 =?us-ascii?Q?KxdKEulJfZIrJGmOD8tGJigu9hS8H6Nw81HKEUaRhcXB6TnaeIUynDRPzcHT?=
 =?us-ascii?Q?59odvQuyosaXnN/jZZLO502vk3EhWhRq94Pffk36srUQa45SmWdCuauy9rdT?=
 =?us-ascii?Q?2RiAcVJhKK3OGlbJ0jDLc1DJCMx8Qcxd5x8KEADkmaGJmAu5LgP719aqkHzX?=
 =?us-ascii?Q?jzjv5+LT5AL22Ba/kUJbvHyDGQdQacP0lI1aW00fXnPn/370SSiyI/Im2MY+?=
 =?us-ascii?Q?lpNMmV30PNSXwTFB8Ix6cWhSsotLgl+Q8/srZ58L/yLTkZ10V/blX7IOxP7h?=
 =?us-ascii?Q?2oXxH3mUZfVFSJklO6eAp6bOW03rF6PoxSz2+eVbdWci76lKBKypwlgAUClf?=
 =?us-ascii?Q?XCYWLXPoi0D4lQ9bB0ZCMjhSBEkC6r0kDsL+FchAw4uHNMgxnTzUMXnBZAbh?=
 =?us-ascii?Q?k+ocdl+zz3szeHiSSffSYK9LtB4QSw41t86J6tHHE2ly/lO3MWl7wH70oSr+?=
 =?us-ascii?Q?+7TQP9yW+ZlDTEDe2idayN/Qtl97pryGr1lphprtWb5HwXI82ZmKbRo6nnKh?=
 =?us-ascii?Q?2haxZS0zRloTfCZjyu2YNe1Jo1TT5tEje9H6sPUUTY9edDsM+7iivz/6J+lW?=
 =?us-ascii?Q?gKQepiCWbnHfhdWrSN749f+kJirOBDfNPHVdc8SckYuCbD8aKwA6NgyFs+bq?=
 =?us-ascii?Q?V+jvE+iyyoFDSjsoG9yK3Nrsvn2XXis9nFx0DzNXsxOs20Et9ZPty5Vb93bL?=
 =?us-ascii?Q?5eg56DOvfVUaoXsYTukKheiIkh0YzPsmcSKtPWF1Pi8TmB9ZQBqENUN2OWKo?=
 =?us-ascii?Q?hBJ/gAFgYs1TE0123aK5IBjjWBgcVSVGLJYCUuXaOy+mMtiP4hxGr+OHqCCg?=
 =?us-ascii?Q?VZUG5VxuH7YHDSBRd14aYAHPPfJsjW5Fq4oQPI/2fKQvUPyL7rv3hr7Gqlaf?=
 =?us-ascii?Q?UtNemX4vDuG73zPwLkVbxd+UnRl+34gzzqKE8bGk+zmMf02uJRfkp7obf+up?=
 =?us-ascii?Q?eW/uYRsi341S1jFEkNU12kI7mvutVG497lKyp/hoL73qyqrA3JkTTt6unsmd?=
 =?us-ascii?Q?FIz+Zh+SkJMeVumIA9mhlhhoqDtWCExSQAKGWS3VnfAFWEk+jdfd3z3x2jfJ?=
 =?us-ascii?Q?Q1s/BqLeXdjEzoU0LhguRC2ck+PRDpSTxQkhE0uJvAVmht4ZPUz87QU51rFT?=
 =?us-ascii?Q?FquqFtmgcSVHH5CpQF5KAcUHAWeinrnqlqeM0zy9bVv3ESskwlSemuwDFaIx?=
 =?us-ascii?Q?vN3IRFR5PNs0TsU/ShLqpowvOI6Lqsh/VfVmXx1BXF9WSH9r3GXWxg8AncF5?=
 =?us-ascii?Q?IT30Hv+UjyUuTRF6TXi+pjlJzx2V1PNrVAvEndlO2dQDrvaNpmz4UYpdhiWJ?=
 =?us-ascii?Q?ac+AeASXILxfgyyB9dJPdvcqHxQomCP2miZ1PUloMDWv1lOpSIIXuP20lu77?=
 =?us-ascii?Q?wOQkJ5z8SA=3D=3D?=
X-Exchange-RoutingPolicyChecked: Y5DGkeemitDycjX0az+ga4pgqUbEjToIb1Giy/P7ypGvYx/bxu7bH3/5XGhmcjyPCgeIcb27LEW1lYse2AnuDEBIegaB3eUnumqWlJ4Zd/RIO7QB5lvoQrzKmpu3boMDXOOBwNyfVjEtp+Hg+Tiu+9Xt24hJSCdWvZxkf1y6SGqT50D9GrLnT5QWoShLkP2BMW0IkJB5atUP8AmVtzzhjbVBxJPB6ntSLNqgZXSsN7CoLRUgQUyKEu8RDpHfzVC8+KxFFdNAHrURd5DkhyAnA5M6KObvlzW2r9/9YH4uJ5xXmep/TIpbLRso8MdMB7hZKSVGnpD1ByXNIOHszHonZA==
X-MS-Exchange-CrossTenant-Network-Message-Id: a96010b5-c205-4c7f-cb6a-08df51797f5d
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:38.2855 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VJSSuxhAyJdt2oGGv6sMzHZHq1dFYcc93ixe+wHdkieyG6hS1hXHZ9p5bel4JcDiAbDP64sUFFho6bvx2gjo5w==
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

Read the package and PCIe link residencies with xe_pmt_read_sample()
instead of reading them at fixed offsets. Add their definitions to the
PUNIT GUIDs, at the offsets read today, and remove the fixed offsets.

No functional change.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h | 12 ----------
 drivers/gpu/drm/xe/xe_debugfs.c  | 34 ++++++++++++++--------------
 drivers/gpu/drm/xe/xe_vsec.c     | 39 ++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h     | 18 +++++++++++++++
 4 files changed, 74 insertions(+), 29 deletions(-)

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
index 8b7f6d3d7cd0..174e2893b038 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -149,14 +149,14 @@ static void xe_fault_inject_debugfs_register(struct xe_device *xe,
 	}
 }
 
-static void read_residency_counter(struct xe_device *xe, u32 offset, const char *name,
-				   struct drm_printer *p)
+static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample sample,
+				   const char *name, struct drm_printer *p)
 {
 	u64 residency = 0;
 	int ret;
 
-	ret = xe_pmt_read(xe, XE_PMT_PUNIT, 0, offset, &residency, sizeof(residency));
-	if (ret != sizeof(residency)) {
+	ret = xe_pmt_read_sample(xe, sample, &residency);
+	if (ret) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
 	}
@@ -301,19 +301,19 @@ static int dgfx_pkg_residencies_show(struct seq_file *m, void *data)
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
@@ -328,16 +328,16 @@ static int dgfx_pcie_link_residencies_show(struct seq_file *m, void *data)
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
index 98d76a8eef65..82b9f356bd7d 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -796,6 +796,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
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
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G2{1,3}/rev2/bmg_punit_aggregator.xml */
@@ -807,6 +817,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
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
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G2{1,3}/rev3/bmg_punit_aggregator.xml */
@@ -818,12 +838,31 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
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
index 80f3117a27fa..1b595646f3bb 100644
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

