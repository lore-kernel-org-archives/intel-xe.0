Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9373606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l544dz2a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 672CF112B94;
	Thu,  3 Dec 2026 20:10:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8DAE112B8C
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328645; x=1827864645;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=iEMgBw2XgN/vfL4I11n/eD1ijMCLo/XPL6MIp9A8NxI=;
 b=l544dz2aJjm02WTGOdgUIINOwBRd12fawhon3KqkiRlyLs8KTdv60oD6
 pqGQXpXoyrdNZrj3/dxKaTAbD5GDNa6ntL9h05CWvt1KYr/24wCj3jDVG
 UJHJUH5UeZsVx64U16qtbVq/jdtEA7aEbAhwiiiEGjJDSCTESVmBz+aNv
 wBFV1WBhfnmMN3tZ+YPOV+ITMfME/OrI0lFO/BNr2JBu5uEOxR3ABHrg9
 CVv5UpTn5iVVpzNI4dGWSVqZxENLNLTg0zFRQLs8OUuTfkAlbX0B4Iw5r
 h63FiqtcRzcXJxsYUzJjtQDQgZXz39Hj5u+M0dKviiooKRpobAiiCohYG A==;
X-CSE-ConnectionGUID: PEqbpJWKStCzp6u49zSCkw==
X-CSE-MsgGUID: uJYRMwmYS9OXX4NoUBamjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5407325"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5407325"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:45 -0800
X-CSE-ConnectionGUID: 08yq6NdZRp2m6x3cDHSVng==
X-CSE-MsgGUID: EwMFdlJOSYaGcnOMGhQ25w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13724500"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:44 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:44 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:44 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.41) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D91wkrWouf4bXogaL/4QheMy//0IoxeLe+VTriJ+xgYgFs4y0Vb7P0NhCatJwfjnP8GdknMnGHBckmoDt9Uzv+J3MQPqgaK3lN0ABl+rZHHBtuxLJWwhFw0z6ASAJooRs0D07w2wChKyTZ+VsV76FmvCYDX1HT42CBSUBQvN2P/iUpTCtI5FooLSI84x8U+dHFnQkhjMtFsp6Yti4CWi6I9KOBzc6sdUN/pLaf9PZgN4ADU3wf5PDHUnLTi4AHjGyBTcar4RlY0MKlANws81PRukeCypRdUNKgGzvCUIQ3HIbgc2OrXbMzY6rRP6RkIkuE7pYyGJ8Y0BvJndSKGrzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iEMgBw2XgN/vfL4I11n/eD1ijMCLo/XPL6MIp9A8NxI=;
 b=zFCgKXqfFt5MD6S5ybGvbFPHdivwxl1ONJWO873wl40h2z63e8StQbg5u0bHRrRJitkn45kfA8hTV5qmzndsN22VeI6FYH9Ja93lUp6iY+TxjamdsXjnq+UWmmQWunv/4sm3LtfWv+DM86IhGaMTfxS15pfdcLPqVHmmYCQoOrz4+aciGHvJSL2FGoEbQ64DMzuIrH6t8zySOp5fzNyylN9gEeNHVl0QLN+wVzaNcVY/SUTv6A1kG+qGfbjCP8pC3X7NNUTvoWSyHpSNSOzZMJkO5pcVkIZY1pFPMu9pt5PrL7oUNt5Zl97FMw4UYZJ3fGH1KvNDsgxie/2xi/Almg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9231.namprd11.prod.outlook.com (2603:10b6:208:560::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:27 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:27 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 05/15] drm/xe/debugfs: Use xe_pmt_read() for the residencies
Date: Thu,  3 Dec 2026 15:10:09 -0500
Message-ID: <20261203201003.2301159-22-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR07CA0085.namprd07.prod.outlook.com
 (2603:10b6:a03:60::48) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: 97d7f850-2d96-4e46-c48b-08df517976b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261021123027099003|261022105027099003|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: VB9uCWmYQ6UGmjtMTM62McpaDc67dqLVDn6l4CNEGZN96R4E7NNb0ZIqjV7muD4UtGeiTAeYyxu0DDVVrkzZmM6AE6SZbYl4v9B3CjBVsyimPsC1f0i2Jiw0T7ecYrDmbnwMAS0nShNVNEUteHv8pYFzeHoz8+BOYeumz1Z5wLiObU+eej+T/39G2nsr1Zm120zoleCDb3h6smmArYh5zgAAq2X7QfROirlHXMK2pu7dzNtwYSzxdhrU9UZgJ1OHIOZqUszzBXVq737Iv4nE8ONn2KUDFIkqRfnzLbxc6NC37/kIZDdUnS9ivJ01KExHnin24OStbFYoWwPiVSayh8EEnKuwWFpRX4t4eQjN0rRg1QL5xroaY4uWtJGyGw5e9TNhxBnCVQUco0LiDE1O+Kw1JOX2esL1Q1aW6LGPYYm7eADOpx+oSg/rJtgDe+RM73wT+4jNupcXn0+1p32A8ejssKrrcpe3/oeE7GRDYtsQaOehfa/8AQOD0UV2EWpTP2SsjjWOcsHnqsx87SxSsbLMzCIlk7FiLnje8CIazM1yEfCN/NR6wTHtQxiyAgPwFPmjiPZxaiigWFrr9u93HoNC7Cs4M+kmcIY06tZrX4SWLYNYzUnxyPVDTMQGgG7ZVVz8QR1O46eJR4YW9lcEPLxIXeDrOmr68yIdob6Masc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021123027099003)(261022105027099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AfZ6ZjJFl8s2HLSbW77oe24ghCrreFNJlOgewt9k1xkkTEr2oS3pvpYPYX/a?=
 =?us-ascii?Q?iIvIYbItLcemzIN7v9QYMz/lkgKalN9Jf0XSreMkvaDtGXJ7hUh539ClsdK/?=
 =?us-ascii?Q?/fyXnTx5sQOxdZ79q6aCy+zoWN9AQUstdCkDFERRuqi1Z+KiokIJp3mKnXJw?=
 =?us-ascii?Q?wROBu//aEe1THTKP9d+OSfmjKwLDRn4ddjY46JnvBEoG2JDRBfTfOZdcTxTi?=
 =?us-ascii?Q?6aQACgwL4N7JW0JUTNjTnf2N0tP/fJvIrw1VjKn0XnphACYAPaA/9UxFLi2P?=
 =?us-ascii?Q?7GVndTxAEQkTEPB8SXJboyNdgBWJPSuUAjeqNpvZYK/Ua+IxTcxhMZp0ch00?=
 =?us-ascii?Q?MZKejV96gtRduKLf0Xj3fwwWK69mXM7ObdI90EJrnkXH624cNX1/Z534j657?=
 =?us-ascii?Q?UjRJ5WQBqdzmLuHhhlUz6HrYVtLrLgM5d9673/dn5W2qPDOdlLNDm1i9C+Wn?=
 =?us-ascii?Q?dXjdmso53joiq+3XCwEmE3g+g2bKHSsK/NTSE6IoDCEmHkIOcBtRASjCM8YM?=
 =?us-ascii?Q?oW7EHT6szXVb8fNUxMfQ+ZVp0ZER5PUrLm+RSr6RoWu5Xs49bWP87LeHfoyE?=
 =?us-ascii?Q?ymKP8iAJOuhpVvEd1fqWW2E+SdCgwwQERyBirrCgQZ5FVF8gAL3a6BdEC3m5?=
 =?us-ascii?Q?AHws/BZWw3kDXwDfXcIuzWbzAaPv809l6eu6UJ/EtA9YQzURd2j8JkW1Q0AU?=
 =?us-ascii?Q?oqNOfqvO9/jus3Iog9u+HUQDl3tVo0S8ZZvxqqAAQNfzUcRgvdbBC+/WZgpT?=
 =?us-ascii?Q?lc8CZgALK2ImpE+Hm05RLRIik7ohmZr8rMfts3VuQu4NDD7v/YDQw8aJmdKP?=
 =?us-ascii?Q?rUv1zPOZgAJFbWqAyNPhEaSRknz5/yytNRVS85plJ9EzqS3W8r7xFpqXMZvo?=
 =?us-ascii?Q?PB9Y0MhTkGKHdmX1iXgI7VGSYlWIJqNADAPUAJr4gdike4BD9Mqy0YbqlFG0?=
 =?us-ascii?Q?jTU7O6hb+QOLLlBASdvogm1NhkfDXbmwz3zMpHuf3AUqO8wW27zZEtlid/8J?=
 =?us-ascii?Q?m3hbHO462WN68VRhc0DAN4exuTLyqK+n2GAcD1J3zcvWd8LCeA7Uq79YJ45O?=
 =?us-ascii?Q?u6FEZTky1gy01X1bwtCZDz7h44kDo+zN9SdYCwqXN/bnRvTfMf6DpHx+7QSq?=
 =?us-ascii?Q?nXSjDlMz4zXr+jAmMWs+/xwTYs3RLca2FdXWGmlEHqXHPCYNb+SaB5bGJGGJ?=
 =?us-ascii?Q?qmnVa+65RwtlnORMLiLi20ky+3zwVINANMN+9jpPb0YNPwlNnaqXShhcg0eZ?=
 =?us-ascii?Q?v6ZMvtMF1G67H0FMEGcN00hj/jWUlNKVQo9w5U7qqtFxhmh3MN7TA8gTqYCm?=
 =?us-ascii?Q?bD/3gj6BNWSzObyZubtGwvow1GE5+PRmaIEiw/oUVpJN6gXTX5UtkBVVDdPG?=
 =?us-ascii?Q?K0FbIuPF/EDJMR6P1y8ve6pXGde/EjwdX9MrUcv9w/lZXoSteynCBOLR4gp5?=
 =?us-ascii?Q?eS1eBd0Ti0W6lJXDk40yRofdn3X7ePDiPQg+bLWyeS1Y1cElnqvDglsixOhq?=
 =?us-ascii?Q?uDcmxJAY3RvilANYv+J128OXGrKBK7C3yrEue15RI9Ebyq93sQV09XX6j0t6?=
 =?us-ascii?Q?foH2HY0y6V5AZeClRtmTiMPK7I3MnUK9KFPFk+eB53B84cIPQGa16xne0Us/?=
 =?us-ascii?Q?MZ3oBxUqyVVx7nVbSoUJGjL3uxYP0phEAFW8hQuEtJe46LQ/0pKgOKl0OEnU?=
 =?us-ascii?Q?LQd0EF8Gzae5mBMgKx0yFPAFggHsdQs9/RtmEgC1tBG48lvTj+gP1zwmwJ36?=
 =?us-ascii?Q?Zr8ng/73Tw=3D=3D?=
X-Exchange-RoutingPolicyChecked: T9dNsMu16mDut/AUh5o3M8suHXkI1IuSBLJSB2G8GKpp+AhnRoVby65I/yKLJIYHJ7jQDmGq/VcxKGkrz+SdO+OO0119g2LWJTTE0oPHbeqjyBUqOukoCfcBAuc9EzTCTQJzZM6Vk4524/EDTjYTLAkUiVFerGQM1KFkxX8ZuV674yCRb/HLhNdMEzq4JZ+nVFPNob7mD3JdOBbJ7S31MORjR4G6aznfxBYZ+qkds+c31HxgCxJZbIpYxqTCwFeGJWOai0F4QfMKDwweO5eTVcvu8wKlFiBR2AMN+6Fp/rL2xAcJbEI2iyJNlmC+farTlYVBcUo1+tWr40p3Gc3lgA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 97d7f850-2d96-4e46-c48b-08df517976b4
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:23.6826 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Eq3orzSSEiqk3jJMEtUlCxLp60/dp479ep2DKHLaBiK5J5gKbUaMHry67Jj6uUgbK7ydC2Byos3towRhYg/DKQ==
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

Read the package and PCIe link residencies from the PUNIT telemetry with
xe_pmt_read(), instead of getting the GUID first with xe_vsec_get_guid()
and then calling xe_pmt_telem_read().

No functional change.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_debugfs.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 52c50496fa35..8b7f6d3d7cd0 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -153,16 +153,9 @@ static void read_residency_counter(struct xe_device *xe, u32 offset, const char
 				   struct drm_printer *p)
 {
 	u64 residency = 0;
-	u32 guid;
 	int ret;
 
-	ret = xe_vsec_get_guid(xe, &guid);
-	if (ret) {
-		drm_warn(&xe->drm, "PMT device is not available: %d\n", ret);
-		return;
-	}
-
-	ret = xe_pmt_telem_read(xe->drm.dev, guid, &residency, offset, sizeof(residency));
+	ret = xe_pmt_read(xe, XE_PMT_PUNIT, 0, offset, &residency, sizeof(residency));
 	if (ret != sizeof(residency)) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
-- 
2.56.0

