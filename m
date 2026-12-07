Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20563606A33F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AWRnL/3o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7B7010F639;
	Mon,  7 Dec 2026 19:25:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC7B110F62A;
 Mon,  7 Dec 2026 19:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671507; x=1828207507;
 h=from:to:subject:date:message-id:in-reply-to:references:
 content-transfer-encoding:mime-version;
 bh=vd/MZcWrocjxsXs2PG5AxYm1rW45O0wksjHTcKnxnKo=;
 b=AWRnL/3oKJwG4TRt1WBPmPuLZvAmcTHCqNl28ijb+/l/vsmGault61w6
 d2UjorKOHFRAi+O96DZol7qRD3d513XeWUETMVkh0K3NlpZKWPiU1CJan
 tRUCYtNiY+K2oTClKvmKbVJgjHDro3UXku4OjgDxajyJLkZyVBtjioTkm
 SY/W8pc+VxmJ5m4otwTw2x083+MEPVnft5iiUpvcs1SBsF4Febdy1AOlN
 PhdMIgsXlCnhXIcjoEGiV2R+MPiUtWctbwSArkfD84EcKU+twlw4yePWo
 tT8GokBFk6FD+61bePgiflOYnK03+NnjzoI/r0NUSlLUUZjsb3eiO1/y8 g==;
X-CSE-ConnectionGUID: xhADHWe5SCy6aARM8h9uiw==
X-CSE-MsgGUID: QZ3ol0lkS5iiW+VDDSfZKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5514162"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5514162"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:25:02 -0800
X-CSE-ConnectionGUID: VSTZNsURRkqImsSXdEHJyw==
X-CSE-MsgGUID: fmYj9jrvSlyrylI3ZvMrrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14898199"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:25:02 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:25:01 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:25:01 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.61) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:25:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ICfnQppVOQ+ceCyniJv3r3gov/mAIS1NsBXZ5geZAxIBCPIMGux5IU8n9kx/CwvpqXYb7UL/GZEuu4ou15XzW0afIo4VIKDfGvaukrmnqt+tyMDwD3raKGMAQBLXimIr0Kyd0B683lsUS+VOZ/gH6RQKNFibxDzQneKJjzMf4oA+VjgqThhZjJrcnrBE5eW3lFVpHSsMJ+GCYl5V82E19YU+avJmqk71tG2MRpaWujUGS9+vLQmT4ZTZh7Sr89V1YCllR338Tl4RKvvmDx+/cZ1Pp3q7BgsAV456gejRo0WtHW89VdV3uIoIVNIy8ptwv0lkF6cTZoSxHM+LG5uyvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vd/MZcWrocjxsXs2PG5AxYm1rW45O0wksjHTcKnxnKo=;
 b=AyvbRLtJsJXezD0eHSWeqYq4BQWKNSHBn2+WlJIEJZvrQqdYs4Brwsfw71SS3aiJ9bogBsj4xF3j+Wje8J8QHlsHPRkZDgUQQ3IpfcibJq08e38QGFLsdixPOm3Zkz1OaP1KfXj5ccPYhp8Cx8dmZgVux8l4Oa4DdO4UY4FJcpfm9HhsvHnTTeRruC6tFdltjFi14khjakDak1wmt9Zvd/qzssd/azjwb3pSBbNvIObkqBwRsSVN8RnAHq6cE4CMc0wnBY+WoaVSt5T8CG8M3QAC/F2e6PFdSYDne9XCVEgUab63HdFlDDyJtlQmgqLQmrTHV6MHKL/s7gkpfQfGZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by SJ0PR11MB4912.namprd11.prod.outlook.com (2603:10b6:a03:2ae::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:54 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:54 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: [PATCH v2 13/13] drm/i915/ddi_mgr: Enable dynamic DDI allocation at
 load
Date: Mon,  7 Dec 2026 21:24:15 +0200
Message-ID: <20261207192418.1584765-14-imre.deak@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 7d5f13d9-af2d-4076-9cdf-08df5497c53f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261028144727099003|56012099006|261102123227099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: hvF80gtr4AFPU5rGMcl82RNQr8cESvqlR3/oACPdjO+XFlfIXMICwZtUfgUKDf/ef3t3lcprV2y8XBhg1MZu3LSHBrpqtkVKnTNuBsSiBsm042d+BmwwhgYgVz1kJMpGBY+BiH4F8u7PyFjDwHLysJ8NgPAsrx404YjseWQHbSUK2HmPmB+Drot8Bdn8jwo7Pdmd72zy6+X7UuH9SPp4+EPgbqviOJ/Rvf5XYc4ww94+++o/5OSs6r/pAfgezWz73XfdBYTtSQhfIeQmCaM9FK4/WcqHyXxSqHHqqdcc+xrcz9OxPyT0nOVwxiFP929ocktnyFT6O0qyB4/NN3KOy6ZLg2dV7FzRdoNtBNts13PLZRjHooZLyn5WkIXuLgZZje4lNj70fUPgx6o3CyEH9E75thKjVXnWG829POxCbRG1U3K0mjllo1rjlwFRIGPf16qb7xtLynMHzbWYL+34yQsFr5CIXDED3cITQq/hQbRd6f8XPoi6HHkowsWez4XZWAQZNZAWwxmXKbMjH1bwDcDXwsg5+zvEXZOvDKsBMpzbpLSSmwbY8St/uM4LWeZMa6tobC7JZFBVCnTofNzIpVZZsbk97trZ7ip6mDbJmP4/x2qVByj286W6jWxStzYbBiDSn4gG0dS3XHim0TWKVQmT/SYLEJjV2QMffCxjckI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rrrcr3Y6Q14YJWnrH3WlO12xzivnTZ8w2r0WWsf3ACwIAZbNvEsgKAJbLH3J?=
 =?us-ascii?Q?wq9rtF778KzzboBJfmkrpSbUzJL6w5MdrQXKkDSW4vBkWZ62HWVr009Wi7sb?=
 =?us-ascii?Q?gFLJIDJlTOx7UAKXBwi4YbTHsQ/vRnjr4pGWo70/8toDopTbe7TedoEZwYG0?=
 =?us-ascii?Q?9ZVl8dFqcCjHFBSLrBljB1jS9LG3Zc0darbiTMj9Of4m8byJa6OTAA9xEPHk?=
 =?us-ascii?Q?PiLFR7iu8OjLaultJ68fI7OXoBRFxmZvUjtNblMt/2/HctbaYe4rtAXAcgDd?=
 =?us-ascii?Q?u3MffqZdpwLBgxao2s0bbD5ev+YeHJAaCRoDSodHyMTcrX5qgxBhjICDfQ7U?=
 =?us-ascii?Q?nugvenUZzBUtPaVsL0aJDIThJ+2N0PDWvtPc9K+N4LJF39RqFRiqal0zq7Mc?=
 =?us-ascii?Q?YMm7v60Crv46ZIiW743ZKEBq/U4m1Ti+hSDhZRHPqY+oqaCrgPkjKlrriAqF?=
 =?us-ascii?Q?pjBaKkRFwYJcIZEF3SZWxV0X4YDowBL33ZQJRm0FowP7ADFfou8N3smyDusS?=
 =?us-ascii?Q?KdwszWReKLFsurTDB7M6nz3dGidUkxGXZE59tWmVQE0malkIbhOgZwbt7NNl?=
 =?us-ascii?Q?SlARKjWkgki7vkQdUlOODVQP00WedI9k0pZVxfeffQWGNIiVsiS4AuwFaPQg?=
 =?us-ascii?Q?H7+Sb9+LfLZ0QXuCN2L/fFbZanEeCKKubLbE8/M7bQAD0kWClWcWttxRMJ6C?=
 =?us-ascii?Q?YxIUUxQEqcXAc3PDkx6ntxaIqRgLIF6my9Z5ykUI8RXSuxk1ShdzRySUvGef?=
 =?us-ascii?Q?hcQMiKUptz/lq0p0x0HOzzCClomC0lZCrhSH0uJw5XnpveXc3QMm0abdFqd+?=
 =?us-ascii?Q?B6W5e4S9EcE3dBe4/dVgN8l9VinCf5uCQDqq+9ZHgISGFOtWa6GgBaVPbG7e?=
 =?us-ascii?Q?rdhwZXQ6pyj57lbvI/uj6tsRx5uckWuD9EdfKb5d+2yh2IzQzku0sTCk9otb?=
 =?us-ascii?Q?S6KvEEMXOY0Y7f2kfLu7AXmK1OQx1JSPlq0Hm36AH+5ahQQUIvTCMrDZ/Zsl?=
 =?us-ascii?Q?/btCv5Nbwz7D7o04t973z2rgbbciRaCJrEoYEJlD0Gtus9ffxUJiTieLk0TI?=
 =?us-ascii?Q?aogM2pbOLiJHjFlSG9b0sF5QK98I99icII9ZPp+S9JfGnIQglgiZCTbtD7tw?=
 =?us-ascii?Q?j8eThULMzL7sMfZLUsJo/ix4Dx6krRYaSycBsYgMeMitHZBdJU7qb6XpFVaC?=
 =?us-ascii?Q?XS4B/DVgoVMhR+mBfMyhh2hYUQmk+a4OJ7WqHRQ0yMxi08O66bGQBX905rl5?=
 =?us-ascii?Q?we/7hTOoBCKKu81H25bjLLV3xB6aXl2Lx4UbZwe0zKp89T5deBxgMgoOKZV6?=
 =?us-ascii?Q?0eiA58+DR70ADekJQzp7gvCQkXuThNNOjoY6Oim8Gy2Jenj1JWp4lUOFUuYi?=
 =?us-ascii?Q?0RVNzpxq7yNrI66zyua2F137o52CEheCJR/+k/YCHm51KEHTD3V6c2fRZIDr?=
 =?us-ascii?Q?eBCv4+q2eiHArbbqsL6Xn0MdP5jiwjCG4ZMDMT6j+McvY8Lt0cX3uINgwqA1?=
 =?us-ascii?Q?B8c5PhzDlJpBe3aD2kHyutl1aE995U2BAqieYpPsdZaFOrRNa2+OfN2hFToq?=
 =?us-ascii?Q?t0I5IK/9bFdmHyuiBCVbW62zU/Hu+iCctS4OBbjKchlDpKJsKLDoAu98PDUc?=
 =?us-ascii?Q?x1QK2vLyHw+GkyDszddOuCPw0ZBDHb+h0txDTxwB5UFpuhzE0+zRGLS6QG4Z?=
 =?us-ascii?Q?BevOHQSe7IKyac/Ft81UjayffqqEbi1/1ypvxEuN8exjJz23iCOu7ZMxvFDB?=
 =?us-ascii?Q?aJi8YQ61qQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: dUNeygf/hg3DTFrMuPVcxflZab9UoLJwpygP4wqDCaCYxiyilH9/6KOHBezM0VMD7kCAI4toy01ldOlHprmO8rTTWdj/ZqYmEoayB3/Vi4i4WHCva2xXliKYFJouJxK0430TGNgMGD24ZghECvpir9zZ9HpcEjQrJ0Esps2krhbFLLVwoYPGqL5TAGU3Y8tTVFImkj7CCOJMHpCvkJfYEWvXxajBF1lQM6vCFiQdXUGwJ4Xa+Xh4lVQmmLykx09qfkCYvB9kx8OMG6eL7wcOumR99rFLAA8FrUmNYdLSsunIFp6qM+7o6xDlydLHh3I43T1buEs4L6wpCONotea6jQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d5f13d9-af2d-4076-9cdf-08df5497c53f
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:53.9185 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j0mqlQBSVaEA5Z8AF3+j3txZFyjVv0M6of268YadV76vedAypwuKPcO2MeOysVNp6A5U6FKLjSIuwj/5tiX+lA==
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

Initialize and enable the DDI manager before GMBUS and output setup so
legacy DDI allocations and HPD source mappings are ready when adapters
and encoders are created. Reconfigure the DDI assignments and encoder
mappings during system resume.

For now, this enables only static legacy DDI allocation. Legacy DDIs are
inherited from BIOS or allocated only during driver loading and system
resume, and these assignments remain unchanged during runtime. Runtime
reallocation support will be added in a follow-up series.

Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display_driver.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.c b/drivers/gpu/drm/i915/display/intel_display_driver.c
index ee027a9d7c3a8..10fd416afa510 100644
--- a/drivers/gpu/drm/i915/display/intel_display_driver.c
+++ b/drivers/gpu/drm/i915/display/intel_display_driver.c
@@ -484,6 +484,7 @@ int intel_display_driver_probe_nogem(struct intel_display *display)
 
 	intel_pps_setup(display);
 
+	intel_ddi_mgr_init(display);
 	intel_gmbus_setup(display);
 
 	ret = intel_crtc_init(display);
-- 
2.49.1

