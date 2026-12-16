Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8444606A33C
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 19:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cpUMHcmm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FED9112BA3;
	Wed, 16 Dec 2026 18:59:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFC45112BBD
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447588; x=1828983588;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=4qElirCx/9WT9+52m3P58fXYSyQ4Rxff8hjGh8OTGxc=;
 b=cpUMHcmmcP9C43pnBLkZ06b+hDm5rAhMejxJwlEW2BNNIfqprZjSQCTV
 cIv3P5bb4BvC+7PPUoHQEqeLKOVVSc5E0o8gT2awXow2V/uHwZWTsx4nf
 u4n7GXklbjtRQZmHlxTsyq1Dxuy8hiliB02JgnL5H/DFsQDEIIHjk3b6H
 thzN0Op2es/hCkubnGYF5v8ybHYLVWS6vFN2OP8LNmGSwhboH4rb/A7uM
 wq3+0RFvWsmFCmvc9f4hzZq2dGsa0fzzSi+tM/QlrO6zisuO6+ihtXsDt
 2cL9yCKbIotC0X3ATj9RQ1g59wXbXVwEsFrsrjhcIWXR+j+q1zhG7N63i w==;
X-CSE-ConnectionGUID: M0OSjL6VSR61VQG939Lhgw==
X-CSE-MsgGUID: C3xi9OCWRIuHru4ZpjsshQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6594090"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6594090"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:47 -0800
X-CSE-ConnectionGUID: tze1Z+5mSfKYdkpWDVtRBQ==
X-CSE-MsgGUID: S3FlYLfkRSWi/baMkrGPUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17542403"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:48 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:46 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:46 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.65) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ax4iaOctDU1laQuY7MOkom1uIi0t/r0aKO4UibqXDgkLoxqYXbd31ADd/yGMeyu9OHOj/GpJPCTQFITgnjKwr0EiL5aRHOMjJyXEVoZHpLmPg8/svf6pavEbzqZPd1nQFqODSwFmkoyja92S2xv944jIyU0GHQ7Qt8PfMwoRbFar05TQYb0Aphn+ODqbZFQEfG0PWJ2f6VwQypgxjoIpOWC7Jot+70i/0LZo0dlmSpp7BbP8zhC5NqRYezlCGBnzfHYG1kaqcve5fLVbU0+pALz5r4xeVtNW4ye+FAvTWe7Wgc92hjhDJRzcLMAZ0V4EctWtvOEsSOOxMMMCoLKCaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4qElirCx/9WT9+52m3P58fXYSyQ4Rxff8hjGh8OTGxc=;
 b=JnCSeczVHfikekncc96Y38dSE0eUEtyx/zSPSbydu0h4yAIfAFX1j/NUOTCNwHq4TUn8p8NS1uI+vcqs8f3gHiZkcUhUpi0WeEypzVOgkEfLWiSmORf5w2nQURs7EwyDzDZlT5c8hbqmwq1AYH7imaPCeVGLbX+RJjHOnj7OqiAc6Ow0O+Sa3qqlpoPncG8U5sSrbKtF4Sl1dmUM1ih6ZiiW8GoU80jY3pP6x+LBhmOUyzBkigj68qyKyrSsRF2kVgu5pYenEkP4yn0B04JY96GO38HfKBVbTRhZRqYNTzPAVp10pMJBFzgDeY95RgED0/Rke3UhUq/7UcR7tpO2zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 BL1PR11MB5239.namprd11.prod.outlook.com (2603:10b6:208:31a::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 18:59:42 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:40 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 15/15] drm/xe/debugfs: Read the CRI residencies at their
 offsets
Date: Wed, 16 Dec 2026 13:58:18 -0500
Message-ID: <20261216185802.1920764-32-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2P221CA0004.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::14) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|BL1PR11MB5239:EE_
X-MS-Office365-Filtering-Correlation-Id: b997b777-d627-4c70-7a36-08df5ba6bcbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|5023799004|56012099006|11063799006|261009223027099003|22082099003|18002099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: XHYncFv7lCQVYguXC5nbA0NgigeLg6UvQNVEkUZ810V82QXjxAaiQ8yvsdOJ/zyIDbRTUU1blb1mWFxPiw8+Qe6LmaSf2U1hEfYlzCAULHnD0Zqd4GdnCFeetNXPnZomoRUar0H6RFhDz+I13H0/9JusvfHh1+1M6BuFiLG9FSu58snobyjgKm9w3GLwk/l6O9xgYAub/0QiKhtgIX0WDo0P5sAkwRg2MDJtsls+lnFy+dlCs6U8x1hv+ibYtNgEIJJd0RD8FG6VjfuN4lsXfpOYWrMoc1j5y3LMVs+mzh09L83nAJhSZd0/22t7/MWIWmui6KNhGSJ2TdRausWNAdJjQ92Mv5Wo9AdrDBROCaVKD9ZMnsZhaH1P5TZO2NjBFRBlxzY4k0BVexTmrHxzM3r8c7LR2jTwwaBjF0YWBj/DsJMItjPEtUFqdK8BfcBId2MYc/6sByWGTQBqWDCT2CXuAvhym20WaxW2L3f64pssIg/33TxL9+TaiMVmKzuqgYJHaLc1mFRXV0Sr6zp2kO8Iyp173PXQYiAq99j0ZE2+wlWUgy26iRxKsHyvZ7uEEFJVXJJhFaMi3+NQ2HZVxzb5gPmSuwITt4GKPYA8EavAMQJ2koy7LljzJjF/oeNO092Gtx7E+DzDFrm/uBpHrvGI0s2sNCHucZe2bKLJrrc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(5023799004)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qmytn5stK91VmPoJDr0n3GdLgYCrxzZu/mXRWdLODUMGdjsGEFvPBf4Hb/FT?=
 =?us-ascii?Q?Yp/VtWCkFd1xrWoOZDZuvHE0P6DUuxUoAreaZrhpCX3x5+ce3UVEdVCusUgQ?=
 =?us-ascii?Q?WcI9dGSf3N05Y4liYc86xhh+WEOIKx2qGTOP+YfqeEogwPPZgE7yNVyYeHIY?=
 =?us-ascii?Q?tYFAevqlxrvILfgkdiZ4IV3o3oR2tPlJjXCmZwsx0fQ7K7m3fvDde7BBnTr5?=
 =?us-ascii?Q?1kf2AXJ0De9UU9djSOI2x4T4lKDatzF7oJkC5//UB5tPRp51I2I3H8zSG9uV?=
 =?us-ascii?Q?DCtfNADZIU6yDGZelq0A9LM/fAUk8lzt0oV0GB6r8krWNWdN+MtdHMx5zy6p?=
 =?us-ascii?Q?7hVhsmklnP72d8Zodh9zLfc/2tTj15K2IZTo4PGoRMnzj74NAsGB+Aqkcpuu?=
 =?us-ascii?Q?p2a+FqUE3h/dvYR8G05bpNWIGZ7LSVs9gbeO0sw/dgT4CY/GNw1HQvOg6wc+?=
 =?us-ascii?Q?Mz74MlKISvniOd9hCKB3r41GLfm4EOrPUqDYlaWsent3uV+xNY107w6XSpyw?=
 =?us-ascii?Q?FR0+ZssjcVX/uKcenKGz4Sf5aIozJDGHDRSdAdiG6njeqPs2UhyNSg5C7IY5?=
 =?us-ascii?Q?BZjw1yHcG5cU0U00iuaN17fhGscb8Ztuxu/iJqw16BB8IsnNQDFH5WAntrT6?=
 =?us-ascii?Q?XT6DMCyx62U/cMfsPieZYYjCAPfoi9mHI6LJWpM7LMKRj5bkYnNq2cxJacIr?=
 =?us-ascii?Q?vyOgQA5RaG0eC0Qgp1PrbEujKwr8o0ZjUJlgZHhiRHuPXNA6j0O8BUkXBa4b?=
 =?us-ascii?Q?zVShZaFGOXuF1lt24srOQsc85tUcHcZizjU/C7DhWRWcXONgJ2f4O/EbIToy?=
 =?us-ascii?Q?tpeZZ8/JnKS62kv0gkq6mvCfOoV9dXyjQCugyinYXeevbesC/20IdhfqfF7V?=
 =?us-ascii?Q?9E+s6wEDYxQ9Xw2Zn69P+aZESvUAJqcobiPRiq1Mzu4hqyWVVn6+Chj+W8SX?=
 =?us-ascii?Q?saWK4aJL9tCVXailkfc+f0f+vpqIU1DheM5UnJLoB1Ob5j8qxoW9dZ871+n0?=
 =?us-ascii?Q?IyCSvisa5jegyzqnpFphP5EbwYFyyx9vmAxl+3qMRwfP9J1xpdU/SB1mSUsG?=
 =?us-ascii?Q?PG7tJLJr0LrjWUir87Q0xHTvMjWar/JYpcFbkFjW+5NRuvb/sUyjl6OrDw0Y?=
 =?us-ascii?Q?JLJNs+OBg8N4V0W7Iv1OcsBw1lJKAz8o36cTyQeaNpb2OzMsUvUFhed3aZDJ?=
 =?us-ascii?Q?Ff4Bzgl17GYDIxD33vNjaVQvYow3AJO6JlY6mRsOnm35rKUHDDDJySs49JUY?=
 =?us-ascii?Q?0ob3qKFKGsujDWbGA573nDklqnbJ4K5MINU4cU3RI5ou0ne2CE1OF/KqYD9O?=
 =?us-ascii?Q?OnKKDKotJwLDWds/nk8iYMPBlTansWKsCToHBDep4FLaP4TLKrEeoiHYXGfu?=
 =?us-ascii?Q?BIRtIHWlvB/1gFUB4yZoOdM5ZHEsv3XM8GKznsT9k21DHl4cA8qFWbbM9t8P?=
 =?us-ascii?Q?VVMwfUFydxqfqM7oCj3lUbo0WsnQLxkpERuhD8GagqHP5EnAQcq4AwDNpo19?=
 =?us-ascii?Q?aF+O+VeuMYeWqnWX2zXSdO+OeFxBsTiqqOz0qyuP6KpbvDEGQgzLxsn/5B7Y?=
 =?us-ascii?Q?b9MRdKWpvnY+a2w0ru+OgJWmQUjvXIHuV+A5SwuM3+ShSJwPs3dZrnD6su7d?=
 =?us-ascii?Q?tmWG2Z4Ln0XRwsv//IbTywSKGGx2HEhp/r7oYKyQtv23FrKBf8Cu0e/k6F3Z?=
 =?us-ascii?Q?VJeEw8AkAr277R/9y1Q2SGiEKqc32t3VaTo5/oQgYbvjtrYIhsPi6hcCfBY3?=
 =?us-ascii?Q?lB+2Dju7LA=3D=3D?=
X-Exchange-RoutingPolicyChecked: XX+FtMRI3aWgEN7+uWSRdT2PitiwON2jDfaOcBH+mbV1kwxUjZHjmmRwAG38UvSG/UrF8kerRs2/zeGMJONpfI9Gz3Tu7F0x6Sn7NLwFGoG/zYFisbvHXFS1LeUj8/H0uIGE1u+ORXq4c//UAEGaaQmeo9ZbkJIklI3TvIE9r4KZp5k8WphhqzpyPks+vXW3Grmgx0r42qkbsXLtGuJaO11lex8Wd7ObDDcIbAi/zeVrhABzlenF4184qdUHGWnIYShPknJQ8UhNb3nYfjkoqMijH/rYfObpRwYOu0Rmjq2bp1tFvTGpkBrNasW/5UolmKoR0SJ6I8DbOz5AZzQ9Yw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b997b777-d627-4c70-7a36-08df5ba6bcbd
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:40.1444 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NlpAom+Jmd5ERIvXdOGoRSOoAiacYTFxquLRNs/SjX3o+pi2MA1K0Q3jYGmoc6AEsdJusf5VeE1zpRW81cKt+Q==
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

The package and PCIe link residencies are read at the BMG offsets on CRI
too. In the CRI PUNIT telemetry, GUIDs 0x1e2fa030 and 0x1e2fa031, they are
at other offsets, and most of the BMG ones are past its end.

Define the CRI residencies at their offsets in the CRI PUNIT telemetry.

Behavior change: on CRI, dgfx_pkg_residencies and
dgfx_pcie_link_residencies show the residencies, instead of what was read
at the BMG offsets. Nothing changes on BMG.

v3 (Rodrigo+LLM):
 - Add the Fixes tag (Sashiko).

v7 (Rodrigo+LLM):
 - Bring it back, dropped in v3 (Karthik).

Fixes: 8b32e21280b6 ("drm/xe/vsec: Refactor platform check")
Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 80f86fe0611f..ae545d97fe06 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -801,8 +801,7 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
  *
  *	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
  *
- * A sample that a GUID does not have is left out, with size 0. A sample that
- * is read where the definition of a GUID has another one notes it.
+ * A sample that a GUID does not have is left out, with size 0.
  */
 struct xe_pmt_sample_def {
 	u16 sample_id;
@@ -877,16 +876,15 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
 static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
-	/* The BMG offsets, not the ones of this revision */
-	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
-	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
-	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
-	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
-	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
-	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
-	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
-	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
-	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(102, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(103, 64, 0, 63),
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(86, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(104, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(105, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(90, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(110, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(111, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(112, 64, 0, 63),
 };
 
 static const struct {
-- 
2.56.0

