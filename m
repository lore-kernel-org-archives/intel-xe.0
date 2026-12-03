Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91CE606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HGUQ2hNA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BF57112B8B;
	Thu,  3 Dec 2026 20:10:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9912310E78B
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328644; x=1827864644;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=pThAqcEyE7C0qtPAYLCnZM/Jun9WGVDjsi5itL17JRM=;
 b=HGUQ2hNAk1luJKgS6w8qAE8mciM/Jdlx59ji1ZV94P8JswvIZnRI0Cuq
 WnuXSB/0GcFDAF6xHZDGcLD7kEq4Tr9xba5UddUePWNNQRaJZVsSrDOIt
 t7W5jeGB9+n+qe25dRrkn2SDD7MlEBMtiSRJeX9tu8o05bedXaqpp24Ee
 ePAroVjfmLKt0ARMdcK3aCFwmSp16kVkDo5YfgnW+QsKLoA/p+fp18D+a
 +GgvsTfdUxQ1LBVD6RkVuzOO0Zg+Q0KPCphc4HcwfcCWjudD0NMmI1BKA
 Hw6M8HwcOmCgISiEgrjwu/8u93gVv5qWMWLp/iP4SfNLA8WlI1dGGmiMA A==;
X-CSE-ConnectionGUID: m9dH9R4sTJqulyzRA2rjcw==
X-CSE-MsgGUID: 9yRT0mSZQsCnLbvcyusuhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5158861"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5158861"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:43 -0800
X-CSE-ConnectionGUID: 4yVG1wVVRzW/rmZbvL6nQg==
X-CSE-MsgGUID: Y/O7txCdS6W97iA9te+xvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15551601"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:44 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:42 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:42 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.50) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UgEDQ7CtH4FVm1/MVOlY3mlRWtY26AdtDzG9vt2tTfxlX0xTZjtmPovWx8sEA2CU/Eo/RVUA3LVA4M4fthrYTSiD5lNhiabXaw6Xtv57phMlZGvgOl7iXrxKt5RQquKDc7uT5EVcBUN/3jKTIrki32jBmZCSIkudg3HBUms5Rt1+86C1o2AbYAV0t6yw9hWw3vzksMwX/QwkWpyKicyFjfb8r1ZC29sGk7cR0XjnKBgQ6N0RTYaKmYlxzWmO8XJ4v9mhoZXQnxf68g/v1filKdKXI/00z0U6izO033D7UZh4CdgHGf/xfipouJW4DQEeM2SW0vM1yc+H9wZzxYV8KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pThAqcEyE7C0qtPAYLCnZM/Jun9WGVDjsi5itL17JRM=;
 b=D3/bRjqlG5ZOIoqEICwrgUW5MMYG2uMO8QqlRKnskAMCgKRRQsWDfqvJasP3+6ZwSPXLCcH8kCRfZqO+6E91aNIjIwXS6ybl8Qzimv7DNYq77sCcNo77LG0wDx9zK4ZO5YPupUvzbnxr+OuLblm6MAqwd1WyPeVSRijkXIRxmOUGzvW5yZ9gOoPlTLut5FRqSuHPYJwV/jQcd3YQq1vygoDsiftApqVBzNVY6JHSEuATbWAXxNTyy8RnBEGOLymYSGYR/CBuqkF/LZb6rwyAGOOckM3kpKynLJX0Wu+esVGk3M6TSocxuXuPdZm4FER4S3Qes6SgMBx/AiZ3Y1nBww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9231.namprd11.prod.outlook.com (2603:10b6:208:560::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:21 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:21 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 04/15] drm/xe/pcode: Use xe_pmt_read() for the pcode version
Date: Thu,  3 Dec 2026 15:10:08 -0500
Message-ID: <20261203201003.2301159-21-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR17CA0057.namprd17.prod.outlook.com
 (2603:10b6:a03:1b8::38) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: 47d8fe2e-5d5d-483b-a151-08df51797517
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261021123027099003|261022105027099003|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: P7Nh+oyO/V7Mrl1m254UxAX1TpQmAFV/E6Zrk6CCqABW6q6qBetN9J0Ay8OnNPvyAzJTW3t8pFqD90lbyITw6uSTUJ5RVUBVOgl3+uJH7obJ9XxtupXqeJhhTypUMeJLHSTGz+GdKkZAUlv/3a+D8Uwz6wHe+AoL9LgCyLyTT3YcI4P0qbZm5e0c2QVo72CLdMS6L5HJs4DJm7ZLOgg/li+MhruC+E72lNCWV1HFBbkxYnK6VQsDbQLNw/pjTHlVqrnAISVurwsuFGZgl1RJRmgo8N0SvkzUYmp80UyJSeaG3/2xDc+I1DeliyEM24ccY7xpNHqkcHE/JaJVwHysY10q3mRcv1QKvaTzoFsJ+Qf9Zh2R+iOEkME6341+3qjd10gLtoEiuL3NL0rg2tRly7jyfcz+gPbp5nqtjc9SHFoXU16r2WjjkKVp33R9EqZHQVy8i/QZ9nIePsi743feK5qR35YpRhktLZZj0l/kIdoFXDPTG3/Gve3k9wVRQtB70j1dkqs/Q9BspoKdlTkB/YQTZxzD3Z5bga1coxMNI841lU1OLAYGxY6e2VcGCXweGPnsf0RDhJbqumbPD5lCCMVlmjl5VkVcTEtyGv5aebCpYqaEM5JIl+ZZnJpjZPruDS08d+7aHNr/L4pZ5fgfeIdNWiKfGY4SparstTriKck=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021123027099003)(261022105027099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fIXw3t0Orw3+hLlwwXxdMlNHGjA40ttQKsrOyqkLpsV0Q2zvWmNpWIIWAWES?=
 =?us-ascii?Q?YFVTVLyJbV6PA9S6OIZJAGelzUMnfQOV6XjqjZYJBzs6GwKrBTjM0Dz8Re51?=
 =?us-ascii?Q?HqsClupx5w5M/j1349s/vZbmEU0rbsf4UN+LJjvzoEfM5fjpC/Hxkl6IAxtP?=
 =?us-ascii?Q?wvBWA5iJ7e1JYcA/MqKZQwdX6JjNL5NVQ4aDNzvonK17rvIJxUZ9t37MeZkY?=
 =?us-ascii?Q?wM9U6/itEatdO15fC2h3MmN6y4LuwrpodlP2LxEo1bbuDu4Y4Z78pdtxRRo3?=
 =?us-ascii?Q?aURRlopJsFofnSeFyPUZAMCknZSFuMiI+AiR8btWYyRU8sXhsqjZjU34o7iv?=
 =?us-ascii?Q?JmvagzV8pfDEDTXKMECHLDY6OH7U36RfSC65v9qwUMElFiLxykDSwV3ApaK6?=
 =?us-ascii?Q?JV5qvVxtQi5r+BHChyVqpqIxLVhtjxqO4hza0F9A7kyTD+JB05ZsIGelGLhG?=
 =?us-ascii?Q?ifHnjLSPDy2j9TZm2IQGUPRgKnrC4Si3z8ROLgGW0NGcfiOclQK0ovhMao1Z?=
 =?us-ascii?Q?P5rP//DRrR6GocMbXTfBW1OxZu0ngAmKruWlhoaAIDp4qVoWq24VLX4UzkFM?=
 =?us-ascii?Q?jjcD+T5wYOoAGPg79UhW0IY09HR7+U2KaI05s+dqO740ev7C4EcGoDN4q++U?=
 =?us-ascii?Q?dIMpB6h3wJk+Ojlfd0mHeZKAUOuaB57cLDxmN7sIYhGiKNKd9TAUA6nP4yZz?=
 =?us-ascii?Q?2TKlA8ZZRTg1++2czgPXj8FZZHbsotcTySg/z6XnncoakCGk8mZysBHPd8Df?=
 =?us-ascii?Q?QzoUapVh+KPlFnDlndvuMt88D/7N4Zle1mTHjatCHzUj1rNPpsf0kFHKvqMS?=
 =?us-ascii?Q?nWdlMCXO3lAueBV6Uy/QmTDBZHCbYhtgZdUJGRaYtjw6reQKoR1Gd9YCqvH6?=
 =?us-ascii?Q?RSuvdxP1//Y+DhT59lYzsoZOrVy2fBY6ibx2FcOhq2iZ2bXpen57cCfwBaC6?=
 =?us-ascii?Q?wk6K2u2zh+qEsP+MqrZmWZsSFR0yX6wn4dhjwCPwdX5RlM3Kp551EERmGqJx?=
 =?us-ascii?Q?YvjD1HHB/rMIOqqWulXA9VC4L54YIeeJrYER4YBPbuVAKiCeS9ymtnII57HI?=
 =?us-ascii?Q?yIatrWW0lKdQNcG4o4afACRKla89oUm5tPjnN67b8nc2IjBtm4FlelQr3Rgv?=
 =?us-ascii?Q?SFQf81ZiWMikO9NormpzhAXJz6i6H45FldGuJvKdwwflsTKPTNzgrooUcumU?=
 =?us-ascii?Q?GSzVESL3E7sE9uP9DWB7iTADudtDP4n9Sp4kuK7zNZDUDD/WxW3LN9tBq7B/?=
 =?us-ascii?Q?9m32I5mHm5oP4XXmCcqtdCqxJUX7/FZeZS+LKStDtAmiZ3fOucKR4Jo+Oo82?=
 =?us-ascii?Q?o8FhYFYHk/cdg+HasJcD2VEu3pNsUEh4XnNs5JjUZMlz2A6vSL4ChyMYJT+d?=
 =?us-ascii?Q?qgnyhBQUHXN+fZmpz3KJIY7GSlyfSk/Rh1FG/WwlMIwgrZx9UZAI2fmBb+Op?=
 =?us-ascii?Q?+8Co0WnEXYJCx+hRZVN2kUch6CZuOzEx32Z6hF1JEpEvVIhgCQMaBcfA+s9z?=
 =?us-ascii?Q?d2ohI3ejJGpGABV0BnShLss3knfQCo0o3ez2b8kK9YnGoW8rJQXXhnGILs1a?=
 =?us-ascii?Q?wS6i1KgtMC5C5yaLaMZZecsxV9i0aTIQX15zH8BO6YkbMHYZc4obp7anDfE1?=
 =?us-ascii?Q?4yHotAc75Tizu2vKzsah91+vVRJy9ZUENSpHKwxZ45Sifqkh0umLixx15X8/?=
 =?us-ascii?Q?ua1crCu4QDdKjFT0CACUUxbw+4I8vZ3AzsjtDRmrQHo7e9lS60xWmn5m3NaE?=
 =?us-ascii?Q?Ix60+Enf2w=3D=3D?=
X-Exchange-RoutingPolicyChecked: JzSs8da+5nAjxxi8dYi1sEt+Uza7MQBh2Y8L+j3Am0Vgr5YP3Bgv9gdNp8kMLmnW+hLBrNgGWR/3cJEnSK668x22zEGho+gPXiiE1D1UhPsk1xzGcouoHynzYQOKP/dRswJ4cWKO1zsbNI6ePAjx2fGrxXevYQjt58jUXK8WgFot+gzdBCD2EypfWCAavGv24cRMys3YY2fj90kvg9sNkQdoMGqqRChQFO2G7pGSH3oJVV8JQSZPkbXgF7rVqXyIQIzHBMI5uQW8a1BzQlgne0oLy3kNsPQuPraz5I3Oavts2AYNyVueBM+u5LowkZRTxGGD/onmRuH7XFb9yy8EuQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 47d8fe2e-5d5d-483b-a151-08df51797517
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:20.9839 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3dWCBlwuD1kMhZoSbV5iqpv3TDUJb4AWpqY9gi41ivegpls+/hkujbwo+FnJSltzf0CCwyky+t6hQaapM75yiQ==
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

Read the pcode version from the PUNIT telemetry with xe_pmt_read(),
instead of getting the GUID first with xe_vsec_get_guid() and then
calling xe_pmt_telem_read().

No functional change.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_pcode.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
index f465decbf946..7d4901780d7f 100644
--- a/drivers/gpu/drm/xe/xe_pcode.c
+++ b/drivers/gpu/drm/xe/xe_pcode.c
@@ -414,18 +414,11 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO); /* See xe_pci_probe */
 int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *version)
 {
 	int ret = 0;
-	u32 guid;
 
 	guard(xe_pm_runtime)(xe);
 
-	ret = xe_vsec_get_guid(xe, &guid);
-	if (ret) {
-		xe_warn(xe, "PMT device is not available: %d\n", ret);
-		return ret;
-	}
-
-	ret = xe_pmt_telem_read(xe->drm.dev, guid,
-				(u64 *)version, PUNIT_VERSION_OFFSET, sizeof(*version));
+	ret = xe_pmt_read(xe, XE_PMT_PUNIT, 0, PUNIT_VERSION_OFFSET,
+			  (u64 *)version, sizeof(*version));
 	if (ret != sizeof(*version)) {
 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n", ERR_PTR(ret));
 		return ret;
-- 
2.56.0

