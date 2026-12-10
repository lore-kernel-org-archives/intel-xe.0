Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9448606A325
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sphpd3IT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72586112FA9;
	Thu, 10 Dec 2026 22:39:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5786D112FA1
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942342; x=1828478342;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=9qrDkn5YCN0wTXtvtoSMzf3KaNMTIvE9kCJwvBm+hpQ=;
 b=Sphpd3IT9X0JNGat+7zE6uAdNJmAZdFOD3kf1VzA+1SqWx71ryZ3zRwf
 y+MRpPif6tNFTQKusf19xYVsGJHMqCQryhSwBEiRRVqYeyxIHHwLhjUCt
 JU15spwzASkYR42C2OTyis7M6sNh1RFJ1Ycc0f2qeAEr7BK5fcHxzJP7m
 bOtPxW+2G90s6Vztf/Ahmzk/3p01B6Aaw+SJDRRiKWKBURwbco3KUnwuI
 GrAV1i55ryCf6f5eQihVlY4NAsU1xDFW3cDMcYkMNHvEiCgn8D5SZYx5r
 qIGLzw3CRxLZV9NCGWb2PABTcGYSYWbI2419kQpCwZUPmSd+iPyXt3Br3 w==;
X-CSE-ConnectionGUID: htver2z4TBuOD78A/UfxiQ==
X-CSE-MsgGUID: 9FaXO1A/TzynlxCuTuf94w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="712432"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="712432"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:01 -0800
X-CSE-ConnectionGUID: GIC3Y/PEQ62tS5h8cfb41Q==
X-CSE-MsgGUID: Mokq05ZRQnef2psyjOblPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17661679"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:02 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:00 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:39:00 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.45) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XYus0Acbb/DChi7wq8lEceQa/IBxLXuFpnEGBZZFZvnzf2fJTniloWI2HWdIjk33bzifxZmwxRhpYyJgbSaGNJNu24BcTCS6kuFkYcncniGVLDxTgwdb3nzH2+8UnDmY0cDV6/aTqSTzP193uOcF9eGeJE5ykGCzEUA9e2FGAUyzBQO8PqCbBu5ZL1Y910EQfLAdggmvwQSBWGEZmWd8hz3z0tHCOCO9GWkmMvlqBKlJYy/KeSUPzaL97qTfx4BBKYiXax6jACnJg8WZhWvcb4RERLsyj6lOT0kyhJlfLqa5GFnsoA8lzDIRl5KbWGZSLbdNjbz9Dxwr+cAtWFCTMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cryhO7VvE/aH+FqSN3WNqU4F53uNK8/3HcklMJ5/JAY=;
 b=M8miokB5MOSDPsnTXcldSWpwB7RQZ2qK30jhsHQZohhEzxdUBJ7DyTVnnmuj448GY/KnimH8BmUJymTGREy4ZXbIF28kzDDEUdnC4ORtXfoRx/mch/k4iSeAAEOkE0EaCTw3mHIdjr5VM6z2c5EgsCWwkvcY2QUQO7+NttvoeF0bC/8aURtTyIvTHTUm2AMuVLJ98udLkiFBIVQ3iENVRF/cG5ts7kOYfcYppX53MBmKpxAIA3LZySQ3RhNHGaJmeMu/cUoi5h7wRGBLvqYHY7kg/LzlDH3bQwloOwzKFm5AHJY1wNPtHE67Lknp3RW5aXzPTHBV/Ccc+4zR/kq/gA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:38:57 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:38:57 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 05/13] drm/xe/debugfs: Use xe_pmt_read() for the residencies
Date: Thu, 10 Dec 2026 17:37:39 -0500
Message-ID: <20261210223733.1780862-20-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0018.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::23) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: eef9dedf-50fc-4c3d-2bfb-08df570e60bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|261028144727099003|261026140227099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 2e6YJDCA0ii8qEND3Ww4OygMMfzRZ64Vc0333wAaNrk3uToWb4adYKPL0qaSfx94Mskgt+RsZmtElnCzx4+Z7+gb5khV9hqTyc/PrvcnjnMjPgm0nRNMjpM2FXQL9K3ahimYdYHcLIhDuWi09+kLH4xFsey98cUV6cLolbSiusuniYYbeb0ym1SpONSqoADzP2P5zqHzPE6KaRE3lqxI8jk1ZNRYujlmwOEjJ7WVs++nyXBb0fEbgBYFnJXVdfrpdLOSwMf1MGzR0LiP+4TnL/Pdq92E/Rxaf+717UafL6/5NQiLi84TfhZ7m04xXVccy74+dXM3WdvfEoWx8ERoHx4IjJKDsmUie5Syc4uj65R6oePXDB5hi9pZGZa325jDWOGIWFzVQNQ1R+wM+pEIXbKNyJwFpsWliDiIFTF2ATPhun+DXKppgzEPJC6lXA6tBr9mcvJvM1zVJO9kEzE7H9t44CQpN1M1VMlJm9aBUaz/5golv8Btpa0Y2o5XFNDkZ+rq7XN3KPl+F5QEaliZfu6FRu+/PyrWNUPfV89IOua8K3JfFUfor8/z0MIdD9sJcda4oveEsRBuZ7vzk7nJyZkXhmYkWLSA5yUJnYyPorE+jm6l+MD3yCgY3qbkUYDii3MdmOCCNAwOoYGqeh5B0UoRijdNKTQYLx7TSL/DYdY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Yxa61h4ZTak6IvOQVRIzD0DHVyAucWtPXssQ4cFJZr20sVpf3lYhFsqLNFce?=
 =?us-ascii?Q?mv4UeTo6+7iSkwBpVFxm5czDSz7RNkqy3RZitlRTIZASbYSEnq4VLaZA22fu?=
 =?us-ascii?Q?JmMmi9s/xP0rL4s6fCRyF6F++91O6k8W80cClCiGpnEF6N+f8t4afAN0BQI3?=
 =?us-ascii?Q?5BmUevHD/T687o+cQczjy5vR/sz/cUSAuuL8hXMoDgkbgpMGw/Y1EBs+oC6U?=
 =?us-ascii?Q?x2TH4TMRJOPlheWchB/hi29zpX2MMqiyVr1qxjvGI0TaCWlzLuUUtYTgvuhT?=
 =?us-ascii?Q?mJJEtZ2aPt/gKa4LHZfHm2bPidRAGuN2Gt3VFEXDzle/SjaVOA+TeIkWiV5T?=
 =?us-ascii?Q?RoyrFSYE2CKzFbl5M0+Sm1qRQIOOoebR5hHCMQN86K470vahzqwuysr0aMu2?=
 =?us-ascii?Q?xukMQf8KvuHnqOdxFNUOKeUJiPu/mDDiUQmpWVQVq2Nk9GQhlaJ0g3ht0yyS?=
 =?us-ascii?Q?EIxBQ8SADjU1UGRbrpRkDk4GqrN9l1Ylco7Qkvrm9umuNgEdkmcKhyiogWK6?=
 =?us-ascii?Q?HtwwpE7nlmjZoCW6QB3nWI3ACviXzIdGA6ckfhMZUF+zA2CRCy9QuPyFRgQY?=
 =?us-ascii?Q?1WFsCF+X+MhkkGro52OQSVONk85eW957brNiHxDhacgdxcphofa+8HvqADTd?=
 =?us-ascii?Q?tdZelSG2ik0yP0z4R9TllNY5e/zTVTH/1f0QCHZHQzo/INO47ZBgVWnU4IXu?=
 =?us-ascii?Q?H6qZBcN19xVSBVGEF7brg+It7V9mOoVzOiBwrZV99g+yis5TfkHaO6JlD75c?=
 =?us-ascii?Q?1endxqSSic8UtCDtv/E74m40GnSIHsfXM/4On5sDzWzAzpU0fqnigmaBIJgN?=
 =?us-ascii?Q?pHBWpArlaFcVFbolbVQIlZPDKu6tuELlO+B3hDKfbB+wjU3N54wLG+sytTw1?=
 =?us-ascii?Q?4DKtgzE8ZS9M4QL9UnIEVVYzGwqMpi/QL15IsrN5Wq8+LgipEXPNW+/XJ5FA?=
 =?us-ascii?Q?wLUY1Yc3JaS4IJnOGpAw5uuYOU9bHK9WVqTw7MmZSA09fVqKZ1kTk4nN4JMf?=
 =?us-ascii?Q?RHfEqHT5N1WBanjmGqMNK2674lreyeFtbRVCLLznB4iouGqFT/iyg3geqOu4?=
 =?us-ascii?Q?GmZLO3XXJP5LQnYmoVXnBjVl6ezen/+aphHMIJ7ZjGcIKKWMyrkSXQZuOdr5?=
 =?us-ascii?Q?s/6Upp145ij3RBWr6Wi2P4n3Bp/lvkwNxXgT/TH0ftp7XDi6hDxcPTSdZg+S?=
 =?us-ascii?Q?az4zVxlOYbTqT1umT/CStZ/yxEdglpcRlLmFjuspUpN9/+VRdt6UaADelwMl?=
 =?us-ascii?Q?lXLiPXqyUWo9yOZDC7lwQBcz6C+gVI+mCbD8zcdDVUy/FPtpdfJS2DP/hWNu?=
 =?us-ascii?Q?o8TW6LShOuCa1xsPpfCyf+QCcLAK2NhhXsqGDY6uCXIQnsX31XSF3IVjl0oE?=
 =?us-ascii?Q?L4WbLKXC5EIfY7VzSoz1sRYYyXvcwxQfMw8n9RbM/L/a3NIt5AiV3TFUDtKW?=
 =?us-ascii?Q?xw99YwPTQym/U+/2pKylyvBxfxfLai3Y7Y2TXZNHvF/qVO2OpdMrhENiY+VF?=
 =?us-ascii?Q?IEZKkhV7d+Xubk2h/1zCmPklFZJIWr4HynTpIh74pgb4eU63gkqTqNYjowPe?=
 =?us-ascii?Q?mPln77/SWKYt+gz8+qYS8qaV+TPqlJAqQPsxuiXqKKGwuMkqY4bUftTnoid5?=
 =?us-ascii?Q?nTz8UpCUTqYL0RsW63bXPTe78/1Ed0q8EJKwcXyxrHV+XCKw1jXpCTfGuQF7?=
 =?us-ascii?Q?ZeFZkbYddFHR9FqyXtfKb00tNX1Xp9hMnS7u87msR4j7v9dLQA9h++EhYxbU?=
 =?us-ascii?Q?pQilLmgdvg=3D=3D?=
X-Exchange-RoutingPolicyChecked: OzxLu3m1H/sO0wo7t/1Wf1ny/ecmuq9ADZtLg3C/WlHR+rl2mbQrWK8yrZuGCnPKxBrWHoZWjDc0cIHu40M1iG6A5REn6FAD/Xi2/qhPbvpPpW5X9p85tBE9yAETZvc+5FEZSjgnXzR8cPBlpR9lb4u0Wz2N95F3+drjQ6WqU1HN5FDhyiefM5QGdjaVCY2eQJAh+bF+QSkcg9JpGGIS6zecMmUSinqFBEKKGRaYHrJ+zjP5T1vrN2nQ1iHvSUvng6z4BP7OBgmB8d+27ivkTqf2CxMwPDQv/ziRKxUAzIqVAfI/MQRpMp15cAbNY31Ql2GL3mxaO29WzLjxi8jsNg==
X-MS-Exchange-CrossTenant-Network-Message-Id: eef9dedf-50fc-4c3d-2bfb-08df570e60bd
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:38:57.5873 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4g02jmmlL7te7NkuIaRIuxKVhC0hTQou2al+i2EmF/xKXOWS1YBEl+k8YoolIUJRGBGVKVDlrTs+pDF5PKc59g==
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

Read the package and PCIe link residencies from the PUNIT telemetry with
xe_pmt_read(), instead of getting the GUID first with xe_vsec_get_guid()
and then calling xe_pmt_telem_read().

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
 drivers/gpu/drm/xe/xe_debugfs.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 52c50496fa35..25c3f6dcb666 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -153,16 +153,15 @@ static void read_residency_counter(struct xe_device *xe, u32 offset, const char
 				   struct drm_printer *p)
 {
 	u64 residency = 0;
-	u32 guid;
+	u32 record;
 	int ret;
 
-	ret = xe_vsec_get_guid(xe, &guid);
-	if (ret) {
-		drm_warn(&xe->drm, "PMT device is not available: %d\n", ret);
-		return;
-	}
+	if (xe->info.platform == XE_CRESCENTISLAND)
+		record = XE_PMT_CRI_PUNIT;
+	else
+		record = XE_PMT_BMG_PUNIT;
 
-	ret = xe_pmt_telem_read(xe->drm.dev, guid, &residency, offset, sizeof(residency));
+	ret = xe_pmt_read(xe, record, offset, &residency, sizeof(residency));
 	if (ret != sizeof(residency)) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
-- 
2.56.0

