Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9463E606A32D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i/YsATgZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5061B10EE8C;
	Wed, 16 Dec 2026 18:59:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D4A1110EE8E
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447562; x=1828983562;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=nUqEzP4Fd/GcLchPy5b6Z2uEXhXyiYsSJxPvLXsM1YQ=;
 b=i/YsATgZXS3uL/1Ur5YxIL++hoosDSWcx1RXfzh881nvPTth2fxhtWuX
 1c5Ym+xDUY1mdOB3/6b4s7oU95K1ZDV72MSeKTqoynt2T2c7whs/BBLVC
 NPc3g4pkxzpiz8uVN7ha7woq1wZ4uY3hGwIqeM4y1O1VK3zPnoE8fltpi
 nNrLmXhf2CEUUFwuO5b3QoXNDmMjeX70vOYVu8ktp6gM4ZXRSWo+67LKv
 ECrky6o60twwfZW/ASA3ahWRGV20+FGvwxvtoWcY7dxwM7ZkfgRl8qrbD
 2eUpP2D5B8FULNsjAbBss2wjNppLTlWxpQLIKVua+connt3mr7K+kv8NO w==;
X-CSE-ConnectionGUID: j0LHLrJeTQmxxSTmGK8ZQA==
X-CSE-MsgGUID: 8IzxUR0BQYWKFmi4f0Aoug==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6572961"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6572961"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:21 -0800
X-CSE-ConnectionGUID: s2TFKpTlT6+PexuRYyWMig==
X-CSE-MsgGUID: GCSLA5B+Qu2BrF/DAcCzAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19063887"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:21 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:20 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:20 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.57) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oltm2RdP9CJZlQS9a0d+eA+uk2D9TfKiBc2e7AaeQ10zaQUuDFkHX3jAZmTZxEoX73MBjTeazObZdp+63PmdLnqEXLRHSnuLO7AxUeS6rVShVGOOunyDjBxNOE/PqXfRHhMboDPrsYzmhDrVbBzVUzDbttLohM1Qhro22q9PSZP3oUVrRn4iQ4aIVMGGL+UlF4H3ERx76fXSacG+7JO8l5bb3izIn9vcbw2P7jbevHClyMWEI/nmJy1BfgJ3HvFLZa0Gexpu0o/XLJO5dkyW7Ybsewlxi6VcJs56c7sm8yBpXueuCjs5htFKRmDC7IRkSpnoXzcyikDxOOun/ujP4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nUqEzP4Fd/GcLchPy5b6Z2uEXhXyiYsSJxPvLXsM1YQ=;
 b=jc2UUk8rjamJGU2bCKZiWhRWM6Tkd3As0mG49oyMkDH4vqodnTysosC/IeKYgl9kbZcsAaYqTwEnsbj8h1Tfi7QERJqntpMzt4htJsL9FZJ+SNa06BT+8VVr5hIpb6qRcxmigdWLGrF6ZNA9SFo/nVDBCDiYWyRaWhIgz2n8mEUykzStUj3pmENcl6mAyvFTRcY9y4/yjEJV80QAfJSk9DTyf/7TUiTukogbIl+qvoIfsMw0NUH4e1Y/7Jv7YXbYzIpOFf0TiHCteLQZz5cXISYUVyYVmMZ+BW5K9G2YSWg+m/QG14znhGmAiB3o4TrZ3bxA3hizxfmZTHzxOw1tTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 BL1PR11MB5239.namprd11.prod.outlook.com (2603:10b6:208:31a::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 18:59:17 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:17 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 05/15] drm/xe/pcode: Use xe_pmt_read() for the pcode version
Date: Wed, 16 Dec 2026 13:58:08 -0500
Message-ID: <20261216185802.1920764-22-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR03CA0013.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::23) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|BL1PR11MB5239:EE_
X-MS-Office365-Filtering-Correlation-Id: 22ad7399-19a5-44f4-2d73-08df5ba6acdc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: bvAYiV6lhMD0L+gKsqNyfwTyWxrEjQ5i6cjexZRQuw/WJM/nlTP4Y5V20+NXt1hlyAX+k3Y9S2gMdqOLhN6XxXco4ftIbpzAcCmiGlzmLI2fsaTO6vL9km30+thhex8oCCUsycbRszVprYANQ+xDgXY0lEKibxeo5OmgeS29RlzFvnBSz1ZefvKtxnZXtVi9Wk92yl7xugqrl+6xYc7MeM+DULuFY4dDRG+aOMA6aiN6A+GT8d/n4gMA11PgCX9GZ23/rROGDmbVpBsft8u6wq0xjM7vTHpkBZ4u34LLmyjQm2AxH2usWX5iI9hB1rJsCTiJ0LQSBJdGlvNekAzYDTJiPsH4c8BvQxPdc78KVtPhjpR3wYL1wsjYpXrHtwy9kLVu1PJO1e0l9IRpQ3dznJZkBiSuPIaPHixkEkg6EtlZYEJkLP4qbhDZWCo6p1mkVgouhSNnNj8gu0bDBtusuroePDOZYsXWdhzc2P4L58FCdesP3qpfo968sVaet2lCxAt9hO+f+jkSiH9ujp1tLHz1sndb85BdFGgDJPhRdhTblaSKogwCFu+awlN2rKQFDl4aTHj3WkSWmGLMjajkbly+YgSJas/0XEZ8aPmLPnJ+wSZJRFJW1ZYjaFRdNsvwVq1R8aQpxUzm2OxPsoF3XtWfKo+EgzdZuLM8jr1CSfU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?uMjgNiffsuPWpQjJNyZwOET1+f4lQvWldnvRnjlT+AvCd3XFkN6nF5f2vi3x?=
 =?us-ascii?Q?4dtkwOrIXXXuKZNuNZPPqOkYaCOgqcpcb95k1ZEJN95Y1x4vL3Gg/Q/q8+40?=
 =?us-ascii?Q?DgSZKAhiXNgTdMFa6J2qeLugzIxwuvi4/kwVjocPP4uTPApDodqni0OPF9DK?=
 =?us-ascii?Q?LBrk3ldxe6XokUPq+rmlJxN/TW6dxWuZkrw6R+g57OYMyTja2T3hkqR/wKTy?=
 =?us-ascii?Q?EC8txvdfXFzOXgVDm7qgUYkG2/ONOykF0AZqFe485+SJFoY/Wq1xZ/lDj/7t?=
 =?us-ascii?Q?/Wv3ms2uBORE5t0tWy/qe6WQ/xqebZP4y3/mbSKkoTsL11Uc9yD4uxMq8lBi?=
 =?us-ascii?Q?n3naAEMAF71YOPmhDP8q2xlYLiYmvstT6f87OiS2Mj7PcxY0SYi514N79C2i?=
 =?us-ascii?Q?6UjAu7g/Ob6f0vjo0VvcKwEDxVummPmmh3ydhWVR9DrHJXlRkjHWRb8Javuw?=
 =?us-ascii?Q?p1+ZJYCfjWhkFYKEZd4Z3O1nEMqBiuRFs+ESY+wAxQV3ericVdBF41xeq0gA?=
 =?us-ascii?Q?gi6vnjwZoFAK7JgYerPWHTjdhcKM1BxgFGtUci6gJi+V4FzYaoasTAdWsQZw?=
 =?us-ascii?Q?CVI6WU1YWiCDhVdTJVVuJqAIX7mdgXK2dXKmIeBn2KdYLb8QR6wohNxOE/jK?=
 =?us-ascii?Q?6TiBH8NnOI282Z6PoXugLxnCkUPAuf5GtTDdUG7/d0sCLDb4cF99Q11rUvlq?=
 =?us-ascii?Q?E9c3MWmi+4Df3/hWsOUkWKkcj/xT8vcom7TBWTxQ0fkE97UK810ur2KrZ9vk?=
 =?us-ascii?Q?LWjAqUf7wYyCLbIzsLvlYC5OFrTwl1wB7m+AMbKvg1Autkn9Xw2ABsE28LdM?=
 =?us-ascii?Q?5LKjTOL7uUhccWWysoWcQKakNQdZNvcMualbObgKtOfWmLri99xhZ17pUk88?=
 =?us-ascii?Q?89dUG2LWPqVYrxpD8tQfOWJYe3bqdOv7wcNQVVkn2sOmNojwvmx4TxIVkF5K?=
 =?us-ascii?Q?CTA0jTKaEkRUG5n9AVvIeEKS+evipTTJdmfKkBD4+qfGAgjBg2lIIuU0Ny5C?=
 =?us-ascii?Q?DY0z75yonMjak0HxAeC5hOYuZkza1I8ufCd4kc/r8cqTcHztxEdr/TwOECcZ?=
 =?us-ascii?Q?9DZoXhhtreW4EFq4l/lhqmoOV9uzZJGjApoeORXH7Y7Yvv1tWXyN/z3QelGX?=
 =?us-ascii?Q?AMyY2yDPwApocL6ncJ2ljw5yU2Qsr8J086NSOOIKhAMUVYpVEKPOazuY0gLX?=
 =?us-ascii?Q?3CovZMNbbJSWuNFitMJ1KThRjlWO+91e0C/drWhOKbIngaUC1r0oprGpMuRA?=
 =?us-ascii?Q?ZE19dO9+IEE4PhGTd3iVUJrNLsHismYzoPDhy2i+bUE3j+qJFFKZrLLlKpwh?=
 =?us-ascii?Q?rDGgK66FCV8yIFnXKqPPYxk0HVhE6is2kcIqS3szkuaUOWmNKOTmr/5FG+Fp?=
 =?us-ascii?Q?HFzXttHwmsxjEuMCHYHjbERQuTQ04BWQduwBkhgvxXXJoVMSWowMvCXiQ4Y7?=
 =?us-ascii?Q?8sPA8HXGGNkirWJM0NyXfPwz2GS3RE5HfOVQejfzbH1W1GjzEJw5/u+iwFFG?=
 =?us-ascii?Q?gQEn9OYA/k5dndgtgPXXA8Zr5jZBAMrTP0Gpn6cXiSBe4PeLYZx9rgDqktwv?=
 =?us-ascii?Q?kIOLsWca5qFVG/CUZ0ni6qjZmSMH+udVZKKVAf6nbzvXbeqvBv+MeV5YRDmi?=
 =?us-ascii?Q?feY40XGB0zElxa4h1ZRaGyyJ+0qpIwBP6YIHZIY8iXfw9zHPt8cgyRhw04x/?=
 =?us-ascii?Q?h8h3Mp87+ego8n6BWv1onQioMm4NcPAJYOtwy/lr6TmclujapEswNeUWVHg2?=
 =?us-ascii?Q?MjSQQzbXGQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: NIFLahFMInEeKSpmnAA6ad05Xpnt8qr0KdYe4p8DfvQqJ3OBfoBfWR6dC7ypVw9mzuPFlVF5ARecYz4Dv5xuZ1GDGBoXtOOuU1OIM4iArtME3phfeWyzivss419wVnr3kotZ1C85qsELckrk5fccovbwe34QygS5gPdIZRpuKSRUDt+RCf3F6UvB5qMuH6fTqhCocwJ6ovag7DXNQRYl3QS/XoLYBmTeDSgOHpLvOO4E5TmqhvXQYz1ocOWY0C9+0jBVLs2L0NRWbuiDPoR2rW54rprLdCAuCFOSdwcc6xJ31mKDAL3Rpo8iM5Ruod2YqwQlPi64RyjH2kMoFgoPrQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 22ad7399-19a5-44f4-2d73-08df5ba6acdc
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:13.6866 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: upOMvmN1YkwUIoS2ur6JiHIfeH9/4pu6frDwriDzA8Z3gBwk2KpviajE+gZ8nJcnwOnkQUyRCGVA7NVK8rg72A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB5239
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read the pcode version from the PUNIT telemetry with xe_pmt_read(),
instead of getting the GUID first with xe_vsec_get_guid() and then
calling xe_pmt_telem_read().

No functional change.

v2 (Rodrigo+LLM):
 - Use the PUNIT record of the platform.

v3 (Rodrigo+LLM):
 - Use if/else instead of a ternary of two enum types (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_pcode.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
index f465decbf946..29abe88ccc0a 100644
--- a/drivers/gpu/drm/xe/xe_pcode.c
+++ b/drivers/gpu/drm/xe/xe_pcode.c
@@ -413,19 +413,17 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO); /* See xe_pci_probe */
  */
 int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *version)
 {
+	u32 record;
 	int ret = 0;
-	u32 guid;
 
 	guard(xe_pm_runtime)(xe);
 
-	ret = xe_vsec_get_guid(xe, &guid);
-	if (ret) {
-		xe_warn(xe, "PMT device is not available: %d\n", ret);
-		return ret;
-	}
+	if (xe->info.platform == XE_CRESCENTISLAND)
+		record = XE_PMT_CRI_PUNIT;
+	else
+		record = XE_PMT_BMG_PUNIT;
 
-	ret = xe_pmt_telem_read(xe->drm.dev, guid,
-				(u64 *)version, PUNIT_VERSION_OFFSET, sizeof(*version));
+	ret = xe_pmt_read(xe, record, PUNIT_VERSION_OFFSET, (u64 *)version, sizeof(*version));
 	if (ret != sizeof(*version)) {
 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n", ERR_PTR(ret));
 		return ret;
-- 
2.56.0

