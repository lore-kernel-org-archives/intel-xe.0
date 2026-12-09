Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A96F606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DI8BM4Vx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C773110E217;
	Wed,  9 Dec 2026 22:43:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDA6910E86F
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856225; x=1828392225;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=8nFrcBe8ia+H5NWe21BQc+p74PuOoj2Sm2fZuXB715g=;
 b=DI8BM4VxDMFq9laKGgbvBBMCEskTclMH2z/t1bWHQ2Qrre5Cw67v6LxW
 3g0D/C4/ScmyakWFk5l9TXnQiVk/184zdq30YBTOaZwJdbnyCwFtiEOcS
 EKT6VceqbqQgdr9+laSZBIMKrQ9QoE2jNyGATQdsfZ7Wtl0lFo+vXZ0vS
 M6jtjnRgRftnH4GG8cllLCLbzvjDRfK8/UWAbceg2SjaaJGgWbGZRuseU
 AL8j3oTrU4UkbIyQQ0Y290wnkHiYCPJgbA4/dJy+DvlIS5dI79uZQJSnP
 dQwRfbW4b042inAsswOtZS1NV9kJ/efEvT4g1oxgl1txDKCsL9rNuYj74 g==;
X-CSE-ConnectionGUID: hPlAQQ0xTFuwy5mDuuzXCg==
X-CSE-MsgGUID: UPw0+N95SQGW8eX5iI6Y6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5753151"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5753151"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:37 -0800
X-CSE-ConnectionGUID: Js3ivO9zSuaaSc2dJAni2g==
X-CSE-MsgGUID: arWabZjvQYOibtO8W4GkUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15285949"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:37 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:36 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:43:36 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.62)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TEJfCPamx7yLx9Ty5+HlBrPYD8dnhN/kvCkGA+u+F/mGuF42gm2sJD+9flBOHuBOmvbO5FN9GtHfgreTv7bG1HtvBFAr2Sdcjmn73LRww5kZ6fG2Tv5wnsHtHszKRMgnl3xpC76VL5/LQs4tIQ9g6eZmZnR+g2iI1YW63AxV2RPnFiqDznCJ27O8NQGAUTvvf54c9Gq3+hT/+1vdIVpeLnWpnGZw0z2RZcLDpeJ8KHkJfwwrg4fBhnAYvZKEyo2lkwXHl7W6XCO5SvM36TrkJneB7Q81tisbQ63wjycPuyzChtnPJJDJC5vomqNmFbuqvoW3MzsduqrhtSM1lx+ZLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8nFrcBe8ia+H5NWe21BQc+p74PuOoj2Sm2fZuXB715g=;
 b=bvu/1tNMdcBRWJwTIqqvl/em2mMtoDhJUcJ7HE9hwy9TbrjCGQFTkM6Kk01lzpIch9EnJB8rzO+By0HORsPVdUAAeHi9jLV0e3G3+OIGeDu/UlC3uXlhbFy+eND6GelbAZkVXFmNeIj0O/rDPM8xRUfOG5ns76pNYT14+l63LyrhWhKUDGTwSwCmFdsIBqDrOWtZ9hbfF0pjM4AyyJXtrfuZS1UINAEauhYFO4YdCNwXWHeBgxpG0FGkAiqHmaIUY6iI2bpq8HQxlbidEOUrnHTAzBwUqgQ7XwieGbRaXDIRftU7BWQrIgWAfnoPS0TdvH5cG+vgyTJBMQ2tRIs+sA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CHAPR11MB9629.namprd11.prod.outlook.com (2603:10b6:610:301::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 22:43:33 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:43:33 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 14/14] drm/xe/debugfs: Read the CRI residencies at their
 offsets
Date: Wed,  9 Dec 2026 17:43:02 -0500
Message-ID: <20261209224247.164784-30-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0121.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::6) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CHAPR11MB9629:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d59c401-b6eb-4ae1-6be6-08df5645da89
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261021121427099003|261021123027099003|261026121527099003|261009223027099003|56012099006|261102123227099003|11063799006|5023799004|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: A87vP80O5LsMTSu54KAgi0D2e+lbGtz0MzWS605rAfG+4b8/J0J4r/iNznLDXB8STX9ePRqdfqwr44/J37bA6gd7AdDUk79Fs8RCcNFEC68fbTuj3Nx1QAZSlv1TWRbxDX5T3POF12iF6smsQZjvPWxJPbXSz8MaDUROeIVt9899v5/zerHJzCvKpdg9zwBtlh+vUCEvyvE5oX3iRda6j/sV2LKQFc1zdhqDzS9U8VRsheOUzszg8w7jZ73NDwC4n4RT0HLfmyCQ5cHgZlfvGBKlMCzGwEpAxIoPHaUQ1DoixZkuZ7EF/d5y9QqcxeyTA4wYdx+Y0yB1QLUrYNvTDNJq90pPXATo9F82NnIbkS37vfp5dX2KBOqZ6FdQfVjmbLRQQ4ulbOE7wj18dED2RmGkNcF2/9KrjPTOCoy9oB8Vjos54qLKSOAxZnIi1M47EVeQfqokyNS8KC2y2UJUgRpg7H4YJqh3x/2sGhRe7Z98+6g4eTpj5K5wKulhwtT6Q+psfA9kz2OX4aFRYBoJvzp1AaZkDkxIyryP66blBPYB8TEKQiSZ5tl2dWdD6+tw15P3r/cfpI9FfXwNHkAjolX6GQYEK3Bzk2MandD6sw07/O/qCA4UgrBLbN1+L54MTmXjD0leNdeojJy1fb1B0lHPzMVcsrHa0jT6rdQi7AI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(56012099006)(261102123227099003)(11063799006)(5023799004)(10067099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NjTUK5HCjQCC1sWUdDzqM7IpI1scBWd+7z+GzIu4sdpMtgp4tbHKqe+OzoZL?=
 =?us-ascii?Q?KnsRsEs7FmZbpVVsMUqVO1pkPjintdSpogqRVONoUPrGCfjzfLwoJlFOG00H?=
 =?us-ascii?Q?YDCacBcgotQ6cKxCHNq/Eg085gocciNqN3m58FU1dgkNns9ZQKQCj/NwjP2c?=
 =?us-ascii?Q?oLY5qYgDoSnbhG8dWa1/ABZdtKjpNQZJsF90vy6lAOit0XMB62MCrm6KLTQ4?=
 =?us-ascii?Q?gPL/VGVXr9rAojNeN23Bxaw120B09LYAFyPqXxUzQMcXTigDZsNZOoytg6NT?=
 =?us-ascii?Q?2sMBX6PqOf5NzkR0uoaAfFIDulBPXs4oBLGiA6TZuP9YLXlzyiRom9yGt691?=
 =?us-ascii?Q?dV5mehwrDgXGF5Jr88V3IdjoNThvV0rHK08dJec++jTmCaeBcMHorL6C4R1P?=
 =?us-ascii?Q?tj0SQf5tQH+H5XoSNfbp7CoJzAidEh7xnOW2se+8ASqTEF5AD+xaN1k/148z?=
 =?us-ascii?Q?OSELQ2ogisKgVx+/k1Ik7PFPN8sM/yxU7FEFWb4kz9YXJIr6x86ZMdBc18cF?=
 =?us-ascii?Q?IlwukOEhr9+WCSQhKqVjEWiDcf6iyNA2nfuf/pWKGiMguB8OX4umMwLT43RO?=
 =?us-ascii?Q?S1DMjw7PM+kLrkmv6XytJbrr5uVLKqscE097BrEWnLlGMQuSlylgV6rDdkba?=
 =?us-ascii?Q?yzNDA2QLq8XNl5CDvqUqBzknAaTQiAC6kD/RE/Gh96FLoqwHscEU0fVjAAqP?=
 =?us-ascii?Q?nXaok8M9n8BE3vj4kY2hLHkciGCQRL0MHBRiQ61HGOPnxs55RoG46vw1UisO?=
 =?us-ascii?Q?vX7fubuMc5aBJk2DRbUwq8nb4Pp/ceqpqXIGYXi1zKe5tKJuti+EtmkvZppe?=
 =?us-ascii?Q?abbk6ccrW38cvqgRM6PF7OlWm/SJOfoN7CwEyrFIY02pA0iErULc9UgDi+Qw?=
 =?us-ascii?Q?luWyvPC0QdzzO8KPtHH0FQ5/3JUyHQEy5E+ea3sN/Pv+AD5aQbgAaDbuPYsH?=
 =?us-ascii?Q?FEgy9ZSBDvQRBcgS9bC6c64Q3UokvbaivSe6ta2qKTefjt3jKB8ctevqp9k9?=
 =?us-ascii?Q?EXCGsQmG9kXoLzaVczCRQtfJbUrswE44FUJU6b0TWckrDvbhTKqsWblSsDqW?=
 =?us-ascii?Q?ebUnuQS4j7N/RaizusRnDP/pImAl685vhrrlQ+HxyDvbj7DjWkP1kxd56Dik?=
 =?us-ascii?Q?7eEr0yzoY1AiLkstv1tQsUZ+LkU8gQZvJqXDSuMcUfdhegg3z/l07TqnwJZe?=
 =?us-ascii?Q?Wzwmc1cG7kbhAcmIfXcYRY5lF5Hz1sjzl2WTOqPHD7tFSZfLRI1LU6LtjUvJ?=
 =?us-ascii?Q?/gwyoj/KCiSE/iza6x+wuXH9boEGQAb+H9E052segb0GhCGPmjoLqFdJlZNG?=
 =?us-ascii?Q?byVeXZU4MNWOkPrIrfrqsPywUcG53DhSjfjrfQ0dXexwv3Nhi61+MPnzQBGl?=
 =?us-ascii?Q?EYv387mxjnkjZAqQxz/8qLbbcex52L3BWejKMK43C9BC8SRW5LJxStZ3PpBs?=
 =?us-ascii?Q?h5RsfUac1G1Ub8U95K6+/HvvEdG79T28JGEqdDr67ZpPJxtys6m8FOmJMKFN?=
 =?us-ascii?Q?DPLkoQnzssObRZkohK55dt8olJoBvMhgvTJQuDhEveQRIT0QF6M2zXCfikvz?=
 =?us-ascii?Q?6dKMgF1MsM6llcn9FdJZ7NPUv6cvQF2XPxwCpT7qd1zEDxEMWcWGNX50IcGA?=
 =?us-ascii?Q?9VutTsJx9czRU+mLsa9ishgKu4J90of/jm2wJdxfPmTWr3LwHGbTVOIWsOp3?=
 =?us-ascii?Q?bBA7OmwQJZsQ/K55FtzJSL7P7PZWUywKlgQSUKZMzDE8rGR4HOjV86doFOoJ?=
 =?us-ascii?Q?KMlkYr/h1g=3D=3D?=
X-Exchange-RoutingPolicyChecked: K5D0H3ptC8gwpIC6bC6NOFbT+15JkjuuUYOGJxw0OJ/SBPK+QHznxf9xEdviXCZNSTq1enJzWroiIGEE7Tps2jhXo0pQ9V9EDfQfBvdQFtpBsSP1qDkjWerDx691a8MbV71StidGBcrFlSbSQpAN1iAatEhGlzEYL7GptYmioRD4L/UUtiH/oa//FPVdd7zvcRmClOQttZHpTbOmCzY+d37YXMb9ObEnZ2uZqjE3MMXNdw+NjFufJ/kG89EtlntpwDm7AbzKpg4ylCD9X8rnn8lm8T3pvUs4g+3vZKEKRaBiUuObKKVCCoweedRo6iVsjHAjlq9RCQROA3KrDw2XDA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d59c401-b6eb-4ae1-6be6-08df5645da89
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:43:33.1272 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FGwhqTaDi/+MaQ0ONLhv/7YylBu7FV3lFhdEzs0pqyf9mpex7qQd/3TN0sYwgBl6ny6bBXzrgLKVCyGqgj9N1Q==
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

The package and PCIe link residencies are read at the BMG offsets on CRI
too. In the CRI PUNIT telemetry, GUIDs 0x1e2fa030 and 0x1e2fa031, they are
at other offsets, and most of the BMG ones are past its end.

Define the CRI residencies at their offsets in the CRI PUNIT telemetry.

Behavior change: on CRI, dgfx_pkg_residencies and
dgfx_pcie_link_residencies show the residencies, instead of what was read
at the BMG offsets. Nothing changes on BMG.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index d96707b98a5b..eb4860db2e19 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -794,8 +794,7 @@ static int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data,
  *
  *	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
  *
- * A sample that a GUID does not have is left out, with size 0. A sample that
- * is read where the definition of a GUID has another one notes it.
+ * A sample that a GUID does not have is left out, with size 0.
  */
 struct xe_pmt_sample_def {
 	u16 sample_id;
@@ -870,16 +869,15 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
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

