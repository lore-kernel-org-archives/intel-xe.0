Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C98606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nGrBkS57
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D259A10EC52;
	Wed,  9 Dec 2026 22:43:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF57010EC52
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856208; x=1828392208;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=xAvvB9F1zUn6yldJg94T5DDZkvgKxy2UusJOdwj7bKY=;
 b=nGrBkS57X+cRflxKmSHlxkiDDCoOdm1Wt28AskuT907kpnh1iutzVtoS
 J9duis/zZ4LkkIaFOon/ujO7dDz9PrDruW9FqZypKdo7PMmYD7WHuWhjr
 vk0BxVCf0tXRJaRJM2jmoAXXC4cgxkbxWGuxdEFKonLyNTVsilYZwCEoT
 OIqhWOMVLWylQkTDonmHXWjQCyk+xYPPtxlpLQCp/lUrp+DE+Cx5uVY0N
 lxLX9tqx4rNZ9iNw5anjbs8hhz8Mrlsi5sw/sWUmteWm/S5f4hGRJHoq/
 IFqox33a8aG4Vs77U/LSf4bUuNSPwJYo4vBbJSMif2GPa0/+h6p4fvqIa Q==;
X-CSE-ConnectionGUID: 57q1qvUzR9mFjAzHJ171lw==
X-CSE-MsgGUID: 2Ha7RSs/SbyNST2bAR/0Cw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5714762"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5714762"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:28 -0800
X-CSE-ConnectionGUID: z5+psl2gQpa09YoES2J79g==
X-CSE-MsgGUID: UQrKWfooSAO2imUrkt0+lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15198929"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:27 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:26 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:43:26 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.26)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QBRairS+DJOwiPt4cqy9XaK1RUteDAylJPp5r717fBQOQ+DrThAWElzhHx51XT3YEemWBgwRMAtCVDNNgdiRVRiykmN6cnz8dMk1I9ld8VQKqa+kYVVbN+IScoSoPXsbvWa8X6TqhQ0KeIHT7bnXxCqmhRAJxTzZ0p24rGklaZC10GoZSGVSC8bPOhwz0N0jWLv5hO4SNVste7HQif04EBk6ETsE0OhVnCKaJ2zTuh8b11pC0CxagfobMzht6AN3xzDp/7YBv0PKp5HDYYsHDhFlrNAmwKV6WRuxpJVS7O+EeJZiWjbMvNsJisz4MgW1aYGhnnGyyVLTj6T2SjNFNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xAvvB9F1zUn6yldJg94T5DDZkvgKxy2UusJOdwj7bKY=;
 b=dAlt0RhioQyI1O/JanDRPaKzRjuf91EaeHNkCJJ0fzemUbSvXHeT33plprgnQUsf7xWeJGmWFjbvTh3thJ0dZ+zCHRoGAs19s2htXPv4EQ2RafkL66qm8TsuPiizPXJnjxKJsLnGdvnfF4F2BQfD0K/NyUdx8+icrmUqPrG9VpkUJ0+OQP9wpCZJiSrbdN00RBA7Oa1kRTGi1S0YKSOPG0IdZYxjpvHjlaNtk13m4HX7h1ZbuU/N6RCqqBXwU3qG9GdjF7uHde4g6k2O3ae/YbLm/46QwjA1satcWv8sx2zcVGqk4UXWjECOFTUY0BnQy9loACOlfU1eBPTaoNNz1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CHAPR11MB9629.namprd11.prod.outlook.com (2603:10b6:610:301::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 22:43:24 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:43:24 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 11/14] drm/xe/vsec: Make xe_pmt_read() static
Date: Wed,  9 Dec 2026 17:42:59 -0500
Message-ID: <20261209224247.164784-27-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY1P220CA0043.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::11) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CHAPR11MB9629:EE_
X-MS-Office365-Filtering-Correlation-Id: bcaa11ff-eae8-49e4-b5a2-08df5645d54c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261021121427099003|261021123027099003|261009223027099003|56012099006|261102123227099003|11063799006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 0jvtLf8B/QUyPPOSU4bfnWuYx1t/1R+DGjFvGdX+YE6sE6t5v2dyA8ZGnI27SnQCuDd+PUjjky21o8B/Za2HUGL70G+KeRttJlL0eCjNtK25iIBO4MAoTQ/2GVp+E75rVkac6g/vKWag8KVwSzV6AW9BQnh+K8ZzuDCqfqryi8CUP4MYVYDHsPCIO1QMBIDUHT2trFpRCUFQuf3MMDdpR9Tg5Tf6NmrepE4mVX/6um+at46EtAKuysK+Q18ImusIiWsz1SsVNBe02mmm0vbsC1sd3ucbbseGOPjRSh6FtuRnl1jnObu9Mv9Gp5xNEWg/XhJ4Y2eKzB6yAoW1Rt1s1cWbUrmUuHASgPgd4eS0y+rmjJCE0aykl4usIosqZWPNJI4q+MbIuaq5KTnuOEYFgTih/WlwoQuZlO+4gRCQPWsTv5yAcCmXwvmGybyJz4e0/RqX+Y8UgSrzoitDopdDis4sY4IoBXlc2zLQn5U5XBZGsNz71YNFXmcjlyu6K/KeMbNniR6g8N+JVg47woZAQ2wd616xOIfUmIVeRmkbKiVfV+WOaDO8dd4Pzy+940cB2uwdkNj6jPFD+gqVk8Ys1qMSUl39dL1Oj52NWLT+U650JIPZwIYbhl4aom7f/t5xFkkTmpDtPmuBh/BmTKv7sL7QyUHNVgF1nW07WIHjHyQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261021121427099003)(261021123027099003)(261009223027099003)(56012099006)(261102123227099003)(11063799006)(10067099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?T2wsHDrKCS9TUAz3SXpd1EUXFqBDxIgpFs5NZ3PhG9OiCj1eryrGOPIqAuK3?=
 =?us-ascii?Q?qHM6akvPiHgP7Vg8zVdiJJh0Q+zgGJ8lEqMIDCpQpz0byWyG61YFZ6IM8oZg?=
 =?us-ascii?Q?0uH9nTYgL1Pi4J72rpc1xJm/4xH8sKVVSwhBVvUvE6INs3SdtGvL1ubdoMrj?=
 =?us-ascii?Q?fLZu8EYTUIgaZ7H74j78vUxcHl8lX3NOFAi/DGZ5i12BLFE7+4rO4sxbXjth?=
 =?us-ascii?Q?l/sdw83S7IkKxb7d4Wwph7yyrhtiDp0R+RRoY4VBSNwMMIWwYCqiEphnXQhU?=
 =?us-ascii?Q?70ABGIIdLKy4xikHbF62pWQEc+DL9Q9bKW+ODIZrnPYMy03ug33N9QPzXzhA?=
 =?us-ascii?Q?S+h2pnciLQW3qHsmd3LiWy1yroULVHHNucR9h2/XWSjbVIx5dgaD89uai91N?=
 =?us-ascii?Q?BwWJABz3FmUBdrkTKJzqSE72oBa//kNnS6ZZWD9oXSXFGqqD88tmw0AJDbPW?=
 =?us-ascii?Q?Qf9U8KH8vk/J1xmLWm7n11JZ6vzk0LrlBUct1/oFWvZrG7ZCRwmtVck4tLSo?=
 =?us-ascii?Q?QsXTumcAMxU+qVnBH4VJzhRP3ExN34KTCCVFlZKY8rhz0yPG6xAwNDKw5bP+?=
 =?us-ascii?Q?MzGMdLrP8QkZy4aP6l1RxRCOPxal49mHOi2WS/EA5HPkF+JJCsWzRurHD/zW?=
 =?us-ascii?Q?kcIxaouDyCwo5iN0Prd1JiQSxhXk20gnWeukRUKCd2OKl4+NQxOfozRIueWE?=
 =?us-ascii?Q?4jwRQdvg8BDuYzkYAflwWuwkDwA1rKNS78RNXJHqerAdCaKBTUNxSeMDjgqD?=
 =?us-ascii?Q?vbUSerDVpVWrykQEDa2q3WtZXVH/y33Opjzqh3h9sqC4l0gcDrW9t0Lg2Zsf?=
 =?us-ascii?Q?tW379YJjVoGHYuHlojxbwgylsnNYqn687zSJGUweU781msSTOoDF4NMu0e2E?=
 =?us-ascii?Q?+Vdq9XN7gCAivUpnWZT3883Zkbx8omxEDtjGL6OgBNYiqujP0+3qhY9cUidx?=
 =?us-ascii?Q?r6Aayj578acIeRFLtR59lBcw9JcjK8DjI6T6+ATFjT2mRW6HCnQg8MNWhI5b?=
 =?us-ascii?Q?Sg9t25TVWvrwuF0bGioDySn4SlzTwlNMJxCAfTABb7IaNpMZ79anLTvX+R6u?=
 =?us-ascii?Q?O/9Djj+7JDunrQ83xJd56OzWCy0US8OZdp0TIqUZgLRLoahUf8IBbi5t2ec9?=
 =?us-ascii?Q?DVtBTskx/lxHQH7AZ7oRmCXHvBY+n/ObWT4dmWoyWqrB0B8QztH6F97ik5qN?=
 =?us-ascii?Q?lEv2Gu26IEHUgTEBWiuskHMd6Mp2FNiJzkxWOT2rN1reGO+ADpHdub7/WIb6?=
 =?us-ascii?Q?5LW/8CZH471m/a21DDz5pWhtiv4HvsJxzhgvWnBM/PlenS+kVnemIY0SRVUh?=
 =?us-ascii?Q?quP+umXDljZaRfToZCoEy4xMuoGvpoFAcelVpej9D7k0S0R+lsd4nxRrLWaP?=
 =?us-ascii?Q?8/XMj+QvgMMRFkmJ2n3heS1vOFx0gJNWH4WhUt6zrKnfV1UeBHSUlW5/gv5+?=
 =?us-ascii?Q?iyWv/s8IUhKvuJyRG8Qi79Gs3CvEcsZ+lkxGgXZeE3Tgo2CVKrZbHSwVbgsS?=
 =?us-ascii?Q?pu4H5QV4s+Dfv06zeSiDR77BJ3+wY+a1cpMbV22WVu5F9gu+Pw8DbzCAxZdS?=
 =?us-ascii?Q?8EtqD443vkYBbeCwMJP1hwrIDd/TaQnQpdFg5ZzZUuwWjW7p9lypXw+HmcLO?=
 =?us-ascii?Q?xbmxHWSGWcyA3EqGDDksq+rLd0l++qQfZvHCcFpesiYtaffmjLiQPG88bNmX?=
 =?us-ascii?Q?9MRmEaXSvYfnADN3RpKQBoLkyTQvM+gHEihk31pofsvqxNiKZ5wdnnlwavKW?=
 =?us-ascii?Q?ruA1dOjFCw=3D=3D?=
X-Exchange-RoutingPolicyChecked: V+O7nz3baXcHRZYOWR2oJMazdH5XKHZwbNAtYKbpZ/C/cWIVFSyFZs0EhJS8VjxaPAufIFfp9k4IueVnEUBG05hX+lhh+ay/kk8WMPti6RjFnKaAgKS4b8qy6Q9Io1u9z1THtVDBRLpUeeL6GCLb+ao6cfvgAK4IjYPbH+qAV1XIKE48DZ/ttht+TG71EfoLBedkrWpUpd8B6fuCve89BvShgD/+XYq96p7Jqg28x+H42ZI83rpKQaVMUqWBP+5d+nolCfv9LXx+5aMxp/3SxOj78vVx8OwVEFMCKSD/AD8BsyYlucr48ZMcTTx4eKJ/6CI1oPrLk04zkrfpeMXX9g==
X-MS-Exchange-CrossTenant-Network-Message-Id: bcaa11ff-eae8-49e4-b5a2-08df5645d54c
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:43:24.4493 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vpUN5Qoq/C6nSnV94oQKxz6+9VaueHK7RgB/X1AeJMnKAWsi5n6rf9gkjVc+H4MpxPfucZabL7CR9P4mIW6Xkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9629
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

xe_pmt_read_sample() is now the only user of xe_pmt_read(), so make it
static.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 2 +-
 drivers/gpu/drm/xe/xe_vsec.h | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 5d29dad28efd..5a0abda55061 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -762,7 +762,7 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
  * * count   number of bytes read on success
  * * or any error from xe_pmt_telem_read()
  */
-int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count)
+static int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count)
 {
 	u32 guid;
 	int ret;
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 14ebfd0b7bf3..ac8f84912aae 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -84,7 +84,6 @@ enum xe_pmt_cri_record {
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
-int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
 int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
 
 #endif
-- 
2.56.0

