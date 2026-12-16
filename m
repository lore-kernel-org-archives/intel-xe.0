Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A51A606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EoRG1W6/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E0BB7112A16;
	Wed, 16 Dec 2026 15:13:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1696C112A0A
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433991; x=1828969991;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ehcPTM5407v3yV2Y7tVLxj/iHAeaAbzD5jYRUcScN2I=;
 b=EoRG1W6/1GqNMSaGX6lxM+YINBzcYH1BI5dHeJEIzRyMn2jBfi7od3hn
 pRA3wXdhm+JKKx93Ym1KpxiHKDDXXYd3maG0iSgypSpGGoDQ9SPFvoTHQ
 DOvlq2J+X96v7QBhYjMxxkeeLk2g2PABI+XOSX8L2xK1irKueRY0NqrpG
 OAEnQ8prwo7DOjzMUTQjAFS01bwtKchZwyZkiNChgQCImfQRlaSm5fAcS
 pmyNne14B7orjtHK6Ftro/31czCFVx4Cy/SIX01JlOz3aqN4BbQ7J23Ol
 Un6ZEhkU8afAPYjjgbvFRfdIkba9YtdblS89K1w7VmoazQa064AGcoIE7 g==;
X-CSE-ConnectionGUID: e6FPJk9FRgCUvzEBL4GYdA==
X-CSE-MsgGUID: M00d6R7xR+ScabiF3jkbsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6524901"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6524901"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:10 -0800
X-CSE-ConnectionGUID: UKzQ5TM5QtqTczMmtMsq+Q==
X-CSE-MsgGUID: MQECHJfLR763dCOPBJibjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19090657"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:10 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:09 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:13:09 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.1) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GnDosAM5/yyDdJhVQIxEZr4AT0U+W9ZBWGTk4JvqR2v0OEeIe84tEzuUeOW6y9Pg4NaTLfS1lJzHioe1QgFTsBSV8jY9P3DBuvPRmfP19gp1GBCH/DfR7uY4FfauD5SHTh7qEGeuWsDGwnOFJWbVy+GBhUkxeNnRaU5X3FQQlGvU8CZp2KNKllZ1A5EqC0gdwy/DZQ7oetK8DZaUW3AV/YiexJ/oBfVFrL2eZOFXEqrwdAX1sMYZZrtwPnFKkTG3EuiGHVZXU82nOysWu38xTaJvtIoru0KlAPPD1vFmxAltm2+83lDhb7t5MS6fvBchAk6wxqcp3Y4N4Mw2XRomtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ehcPTM5407v3yV2Y7tVLxj/iHAeaAbzD5jYRUcScN2I=;
 b=xcAXexQxBTL/y1VfDfE8aTFUAN25j0MfwXzN1ngEcdVGIdXaP3re5xk/Z1NAGFNMxg2yAKzF6JvFAmD9kxX+oFfIJg4SB6gUzCnKCvOwZyi+JOsgp9Khhvk57UXixSequIJ4uv9g/f1dPkuG0gOigDadmnxxmOQajYPaa/jl84jjGdm8k6GhRqOKYDK8sYxoa7IMMLLmJjZiHr80jqflauQwBZAsdmEj1VQHjA/libDoF/cYTCc5txL03yLVEVAAOfGQxQgdkKnFzxcZYIp8Ju5tBJaTHMGqIght7qRk+mTQig2iKl20P5/2XyXyMMUqltLaAf3bwtgzbRIX1pOcdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:13:01 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:13:01 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 10/14] drm/xe/pcode: Read the pcode version as a PMT sample
Date: Wed, 16 Dec 2026 10:12:31 -0500
Message-ID: <20261216151220.843098-26-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0239.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::34) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: bb714e5f-88cc-47c4-27ee-08df5b87134f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261021135927099003|261022115727099003|261021130227099003|261021123027099003|261026140227099003|261021121427099003|261026135527099003|261026130827099003|261102123227099003|261026121527099003|261028144727099003|261021133027099003|261022075727099003|261022105027099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3acEGA4n4W6OywVX4H1PWvlVAVWeJ32DjAEJKjyQgEwRvG6rxcIRiHVyQQ6IeP5j/WxFQFwHChMUNDqtdtK6bn/NHcfjaJWwjZjsOhs+Rv5tSah1PlsmG04U3BkzrMCtDACoyGwSgAPiKvwGjGlxJqFbsoJadQO6MYNzAyDfF637ZHdCDsz+j2Ri22W0ca+hPg3/dvfwKDxBv7xnLkGnLidufp2DxIb8s49+elo6mcQ1dQQaXAvHg2KmXMeBgRPl3xHsfxrQfF8p2Nbq0BfhVg2vqLWJ4914RMgmfmibMoJZ8WZVaOe7w1mBpo0iNnT1XJdhcYG5F4kQwnSzMyeZ3c4X7ZibVpCntbi3wJe8qI7rJhwdiMpPdC9olqS6tJaF5GZshtZRtojeUO7w3NR6atsUM77Yk1YTzFS9bU29YO1mTcva314l5m1ZsfwZ2rS0qvFz5jT6BvKUj9W731hUpCy7xc192aSDnXIO3gZBuGUH3aFXUecs0kl+eSYRAYwG/esGaoVZ0LPZ/9GnTjZL6d0FxujTFxYIPN45S90/hwRbL41IPPWBgYvzdCq2Aho/jmU5HjzXb4co2eiMa0TjK4ktPvYyTmdUhQd3fUi6068zp4Dsf6Rck/RmYWlFYpUpgzbbLbHX3BjHYmk8IW7L0UI7pScHqoizijDUt3cfaZY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261021135927099003)(261022115727099003)(261021130227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261026135527099003)(261026130827099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021133027099003)(261022075727099003)(261022105027099003)(261022113327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?196brwCgXgvVo0oHR6rQCUlUpwu1wpJETUtzhONQ0GOjZGuzhoFGx9fz+mv6?=
 =?us-ascii?Q?LRPwvm3wIfqeahOs+FdigD1+dC/7aBEg4LnHeOZQULLJinh8P1pS3yZqHcu/?=
 =?us-ascii?Q?H4J0xeOic3DtmbSjZlbkuPnBf1eiR4TocBzM0Mo7yj7E2an8iq2FiDVrIpNP?=
 =?us-ascii?Q?2SZXIlnjnM7jk/t2uLA79OV3OSGSsTVIVWLQbaCsPXLwIrt/j07GYE9Xfo5d?=
 =?us-ascii?Q?WrUy2AX4uXGZyECVUl781xZelZcfuqyjBuZB9P82mpNOw1aeeqFd1+AdeTvV?=
 =?us-ascii?Q?ikqc8Z5eRDd3mUAJ32F8PRakgRjUCkzT6mOSrC4Yz7jLXQ8WqO0gqfBe3MAl?=
 =?us-ascii?Q?juZgE1mWTOtEiELQYib0WGIypeD5de1l5v1uAN57f6NwYi3f5XlCxb/Rhjys?=
 =?us-ascii?Q?zMl1e9M9W2ryGKu6Z4DdcSXntJD4x5hooBdAa1R4UwznnJbbwRc+yi2VRgCG?=
 =?us-ascii?Q?CXCL9fvRi3yXqrSYfuhXRiMrbrDAJNSD9n/MZ6MZVe3YHsGik4fAcTD8Raqi?=
 =?us-ascii?Q?JNFf+DWf+VFrCJ2erUwKGvDoEfbSw4HUG82DI9BPSCnOegBOMLQG0tjpWvk+?=
 =?us-ascii?Q?GQANX4naY0OVpZQb+BYLVGg24ODVz0yymq67oO6nuJu4huDczysV1zPq8XYs?=
 =?us-ascii?Q?C7Wtbwk4yD3RABMBtIL3LQ1SQPIZNdz/U9ftmx26AI0hoF+Su6fQJppDWnqD?=
 =?us-ascii?Q?LGbmbsElXge8282OwsIwaylWdqFRsVVgNXlcxEH/EADHLzTxcpRLc1xo9NoX?=
 =?us-ascii?Q?Rn8IH/UnoJC+EahsfzabaJ0CKnAQEBOtHtzam7AVgrGVZuaot2oAMAsUnBik?=
 =?us-ascii?Q?i8B5ieU4BDvrv/q68IBkZscgOjT38hVJErXgq5bSMjgVhwaN5zy6ALw+7zP+?=
 =?us-ascii?Q?C793qiGTzoV+fcFYgKwkldW33lqtR4LqLRFoDRJbXeGbTRtIcjDg4mlAJ3t5?=
 =?us-ascii?Q?NYK87dGsUQuzlFei2uH8bwETpiE1+CxrnJg0gxZqfX3SRtT8PF4PV5W8cjWM?=
 =?us-ascii?Q?aAKtdo47h4iotaKo9JFyF0EGRYccgCV8XVylFL6/VnCgJlX06/vDVMWi61cK?=
 =?us-ascii?Q?MA1NnXc01s+y5/L6acfCLRtkntUCn/87QsefiUy49NuYkhp+GILqezvq4YrX?=
 =?us-ascii?Q?7n7uqKDbCXAh8B6gt4VY3Dgt0oXpcKcVqVsU0A7FOCre97LUerUCg47dXVKF?=
 =?us-ascii?Q?cel12YeG/1VLqUIt8jdI6dmMaKelZt9Z3ATQU+edZ8XURA8AKvgXvaoEeftG?=
 =?us-ascii?Q?JDV+x4ed33Lmjj/Om5GORwaM6rlWKsEYInCJVoqYDrUO1S9Diz6tXvZAvze7?=
 =?us-ascii?Q?7w2HzbQOvKnUZV8b9xlR92YK9bQroq+He8FQIZq5ndEsNPXhU+gcTo4RGFS9?=
 =?us-ascii?Q?XAKYGfN7s3uHEEqcs9v+hbN1nfY5wFjtmqqt2XiV0EYKNadY0ORL0jM8nIoH?=
 =?us-ascii?Q?yZfuR1DJOBRmzb1mfocmVAv93VeHwe6V3nvPBUbfwtTOazmK10nwMlYahm5a?=
 =?us-ascii?Q?VFsTPJ6fd4mQKTlbIg5pW2szcGOKUPjonc8UxytBZkr0EejorrdnkWwDEyFd?=
 =?us-ascii?Q?LsOAbv8EB/YmCQ19hw6t8/0VYARxQKd1Ixe7aPg7iyXX/hurAggfzvXP+rY8?=
 =?us-ascii?Q?uB+H9lgjF8RH4Jn+PN+ZYGukIsdXiRuvhnlPnG+HR5KsOM7ouD2h9MCkoMYT?=
 =?us-ascii?Q?aK3jT3zsh0ps0trtJQxFkXvKhqWYDPm3vsd+NgZSQY76+GmfKNiZNPRWGD0i?=
 =?us-ascii?Q?RFlCigFYBQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: hssTqPT7jYZPWTjX/JR+Y/EQL/UpKqg61VUTa6D02Vo7MhkX9dsWSHp0/w3VEqx5bhcKkByGk3I39VJww/+ucD128A/K5Fj6a4WbzYMZ8OCdsoZJvKZ0UzyJFjxNwC9/ElN+gGGD37vrNI2T2i8JPVJYlHff+R0sCS2sLlOhB8yu/+6sf/E3TNZuL/ziANQi942bNh31cbX0IjJ/x1vtcA4JTFMXPgzgjmvdKr0FCJewTYMdK+VPUtkGfjRU58Q76JuO+ei/wzmVXcXtIxPjkKdf7Q/dbjo4ymYX3BXZCy8l8DOAWfq/egpnT/+a6VJ8twebCnYxadNLNSFCgVXMFA==
X-MS-Exchange-CrossTenant-Network-Message-Id: bb714e5f-88cc-47c4-27ee-08df5b87134f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:13:01.5993 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8/rrg4N3LTpCc5TQBNnXOm7kItXo7OlQeJeG1UYbSN66EYUUkXjcN8EtuCwtdRPOhvssL/2NI8aGQOy576aM5Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8385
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

Read the pcode version with xe_pmt_read_sample() instead of reading it at
a fixed offset. Add its definition to the PUNIT GUIDs, as the whole
SampleGroup read today, and remove the fixed offset.

No functional change.

v3 (Rodrigo+LLM):
 - Drop the include of regs/xe_pmt.h, not used anymore (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h |  4 +---
 drivers/gpu/drm/xe/xe_pcode.c    | 17 +++++++----------
 drivers/gpu/drm/xe/xe_vsec.c     |  8 ++++++++
 drivers/gpu/drm/xe/xe_vsec.h     |  2 ++
 4 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index 4e6f659150b1..b9e2edb38a50 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -10,9 +10,6 @@
 #define BMG_PMT_BASE_OFFSET		0xDB000
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
-/* PMT telemetry sample offsets, see xe_pmt_read() */
-#define PUNIT_VERSION_OFFSET		0xA0
-
 #define XE_PMT_BASE_OFFSET		0xE0000
 
 #define BMG_TELEMETRY_OFFSET		(SOC_BASE + XE_PMT_BASE_OFFSET)
@@ -20,6 +17,7 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
+/* PMT telemetry sample offsets, see xe_pmt_read() */
 #define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
 #define BMG_G2_RESIDENCY_OFFSET		(0x530)
 #define BMG_G6_RESIDENCY_OFFSET		(0x538)
diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
index 29abe88ccc0a..9ac8a5c31efc 100644
--- a/drivers/gpu/drm/xe/xe_pcode.c
+++ b/drivers/gpu/drm/xe/xe_pcode.c
@@ -11,7 +11,6 @@
 
 #include <drm/drm_managed.h>
 
-#include "regs/xe_pmt.h"
 #include "xe_assert.h"
 #include "xe_device.h"
 #include "xe_log.h"
@@ -413,21 +412,19 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO); /* See xe_pci_probe */
  */
 int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *version)
 {
-	u32 record;
-	int ret = 0;
+	u64 val;
+	int ret;
 
-	guard(xe_pm_runtime)(xe);
+	BUILD_BUG_ON(sizeof(*version) != sizeof(val));
 
-	if (xe->info.platform == XE_CRESCENTISLAND)
-		record = XE_PMT_CRI_PUNIT;
-	else
-		record = XE_PMT_BMG_PUNIT;
+	guard(xe_pm_runtime)(xe);
 
-	ret = xe_pmt_read(xe, record, PUNIT_VERSION_OFFSET, (u64 *)version, sizeof(*version));
-	if (ret != sizeof(*version)) {
+	ret = xe_pmt_read_sample(xe, XE_PMT_PUNIT_VERSION, &val);
+	if (ret) {
 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n", ERR_PTR(ret));
 		return ret;
 	}
+	memcpy(version, &val, sizeof(*version));
 	xe_dbg(xe, "pcode version major %u minor %u engg %u\n", version->major,
 	       version->minor, version->engg);
 	return 0;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index ede0cee8e872..a876a6a3f9a6 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -829,6 +829,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
@@ -838,6 +840,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
@@ -847,10 +851,14 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
 static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 static const struct {
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 87140aa747b0..5c50c1fc1045 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -17,6 +17,7 @@ struct xe_device;
  * @XE_PMT_FAN1_PWM: PWM of fan 1
  * @XE_PMT_FAN2_PWM: PWM of fan 2
  * @XE_PMT_FAN3_PWM: PWM of fan 3
+ * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -29,6 +30,7 @@ enum xe_pmt_sample {
 	XE_PMT_FAN1_PWM,
 	XE_PMT_FAN2_PWM,
 	XE_PMT_FAN3_PWM,
+	XE_PMT_PUNIT_VERSION,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

