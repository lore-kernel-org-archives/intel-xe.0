Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C1D606A68C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 03:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A13JxOD5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 299D110E1FD;
	Thu,  3 Dec 2026 03:27:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 837C110E1FD;
 Thu,  3 Dec 2026 03:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796268418; x=1827804418;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=13QPIoR6R/qnPH0C0oCQn41ND07pugGtMlC92dq1zHc=;
 b=A13JxOD5vkBwUAPP5dYy0jVlDMUglHkvjWem6uXO89g9q3tYmEr/i3V5
 udgWgC+N7SwrFH0eB1S+5CV1oM2Y8wHvZx5E73Wx0CPESFdrHjYpWB4pC
 EgZotg6h+Xc5BWQdT4swPvJaRf8ybI7T7ljuAAhaJX3W29pyyB6h/7zQk
 PTJdl/JMcyA0AJVE1q64p6pO1w7GBmjmfEhII+SKCp6XYExgOacHZad4T
 RYiOOu1Gvpws4Ig5y/XMlRdPkPeHL8EMvlAgaz+G0EUYBbyPmaUaR5yo7
 SUNazuSnU9i5CiiWFv51JHqNN4TFvjTljddvNbPAGGJTcwnhF66rNbP3w Q==;
X-CSE-ConnectionGUID: ix6/iHmHTWyXLh6wfX0FNw==
X-CSE-MsgGUID: F+tpD3hcSoaA6pZcIn7WqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5315898"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5315898"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:26:55 -0800
X-CSE-ConnectionGUID: 0QRyJRBXSZmhs3F6o9wyIQ==
X-CSE-MsgGUID: s7+OtgjUQrCmAEfOdVShlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15675692"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:26:55 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:26:54 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:26:54 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.1) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:26:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AUAuKCzzms3SZAR9J+hHmJXDMf7tnZkGQtd6Mde9K94XgwZypOX1JZnsmeqsVnutm2zaYP78KRUWgYalqcsywgAghR/8+8tLOqqJ/R5VUL9M8e6+P+V6njHvZuyMM1Jbkqs4vLhF6UFy3cP8iKhRxxaKbNo4Uum1H2SX8X1jqDhxiAqAZ0cJp5zB3pTJu6VK5e94KZ3zPza/ZNqczR+orrkonPj1DRZAT1Y/xbfsSLhwuF7q8A0tdJJJmyadHzhOPGI/DiteKWAKf0jpsUg2nu1J6+CkY79Yo6qXCrnmTzx0PT09gRKWW/T4o6Ladlp2a9gQQmlrjSFep5YAE00eMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=13QPIoR6R/qnPH0C0oCQn41ND07pugGtMlC92dq1zHc=;
 b=EQMPz27I4WykHJWa+lhKWqieRE1qu4Kfj7qnuM4gd3RgfpHdGjoQc92WoGsQEbG0XBpJALca3bXeayg+Pv1Ow/QuckBR/59ylGh426byzFUngnYQPL3JgT795NSEmO63mtkg4OIXvpsRK7b3AZKe8LHfZMZ92mcMv6lzAOOxfOACG0ZufsBsxlyQMRIzb7NbyYgGsIsj6Lgb8vx4EHNPhHpdVW7QZDCq8mDyCFulsDiwGKY0qHUZK2VYqVipKQHBHkrr5ggiXeSDsWfBQAnKWzA7IhfPoGMwnGax8sWsjx0tIhOBdE0zhw/ug8G/5tJD94xX7vdVipyx1vGucIESlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB9748.namprd11.prod.outlook.com (2603:10b6:510:3a2::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 03:26:52 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 03:26:52 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <tilak.tirumalesh.tangudu@intel.com>,
 <gustavo.sousa@intel.com>, <matthew.s.atwood@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v2 3/3] tests/intel/xe_pat: Use MI_SEMAPHORE_WAIT_64
 when needed
Date: Wed,  2 Dec 2026 22:26:40 -0500
Message-ID: <20261203032636.1383656-8-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203032636.1383656-5-rodrigo.vivi@intel.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
 <20261203032636.1383656-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0290.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::25) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB9748:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ae68d5f-1ae9-4f14-963b-08df50ed45ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 2MygWSAqAFkGW4xiN5hFPy1capwCiCVkiuK3eTAzZ8vmKOghlKrKErPERlNxKYCfREYm6JBAt+zMMIdjddwZIyK5c56vNNB19Qyr14zBs7w2q7ucH/uoeggA0u5ngBaC/aK1t5OMSmDT4u/bXV17WMW3WR9Y/NimYxBG829kP0XxsHBdJ/ZnhiL9LWsOJJlprKx8ud4MzZGIJ68p4FpoWLtsos3ko4+8VyVTeAfA4EwVg78PtkSC+SZ+Zr4kS7CFqS5YDyFvmFtno9Rtx7CL9YZXRsYQTnVe3iC/WOayKXlrgNGHZ3qzihr6rGgLqxJ2ylShNvQj2t44CDkyrPymSwiSOzf17AIb2k/vGcMS8jg5G/80GyVRgas0AMMcmuoA/oWv3MY0fmsEOn6hC05yJsxKvQkC00otXwVRSkoUMxDxwxaGZeow9hom9t3cWII/PXmje1zUBmoxTMYY5Q6wNtGnBWhZTyHEAr4RmiXC+sCISXYEOWrXYP39PBKkX7KC0dDWBA9BK5DOjrqW0Vabi1BZFwrDH5BTGEjPUOF5bkGUvqPpkxnEvqO+6F3yWckKZirPN6BPrrSn9zoOrUjSvWp2/hIqYlF+bU8a02VGjE03aC39jBzikRyMCKNfs6w1p3YyJBq2iuPI3cPJjABaOzpX4i4g4bVyoF8fJnPiDQU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?poslnhuNhy+c78Ap1+ls6kG5nl+JpCE8j7ZItRrk+KRV+tGuX3laoBgAp+Nv?=
 =?us-ascii?Q?Rh9dGqp1A2APzZMJ+O495WoMzAVg6CaOEsrPdEdgPDG5Fd5TZQw8jdogBk87?=
 =?us-ascii?Q?/WZHOOZGXU8r0PzZ4Z9zOUlJu+qslTiZt13YMrUAF8zRhbIZDf0nimr3eZLa?=
 =?us-ascii?Q?4bs1tqAfbBbqx7/sMPlQ2irYQpfBhVIRxnasSxhAmemNjzXvsNUWabjI3EsB?=
 =?us-ascii?Q?I8XQeuRWlFTCNk1Q4T0bOHEuLWvF1N6U5YEIbkTpg+xA6kJC/dIKXzeqAjWy?=
 =?us-ascii?Q?RTaQGL3cy39hGTmrTLQXNqnY0hL647y8FO7TR8bJJS8YKYv8PSdo66e3guGB?=
 =?us-ascii?Q?Gf9Ak4viTQhEDJgCWXUIDHcm95Ny16ceiBaEAT2JPhJ4ELqGx9nA3+DPSOz2?=
 =?us-ascii?Q?lRIMDHyj5sxceTVZ3rEny//4oEtXzf4kE7cNRQLdoWJa2qHuJTWqVnYbr9fR?=
 =?us-ascii?Q?a9Hc/k6eTn6XjolHN/ZbMLH6ubwQpA+SbQcpvJNsFDtTSR7761BZyenyTKKd?=
 =?us-ascii?Q?1CC6QMTwXwuzG05KROs0AaKxOwVEohnsZ4Q7EoffIm3Cs0zBnbLu0XIms9JJ?=
 =?us-ascii?Q?vhIj+RT118tQ0W0QJR4HhIASghinlk2vLrYSEokQ3W1zg18C6QBXuxFhglrL?=
 =?us-ascii?Q?WH0M60OLm6IlTV30oDth3UMNx0LVjGLvcLBWKXnc9jXMifLJgXOxCD0HQ8w4?=
 =?us-ascii?Q?vMJUII9eG47f+ldStHvMHpz7q7cVGri5gpCSZxfv5woRoKYR7B7quqBKQ/WJ?=
 =?us-ascii?Q?8eqdwmUt2x/GawCODnK0DYosV2zpQ/bwHuAA3PIPBN0i4wFCXCRIRihhrWbP?=
 =?us-ascii?Q?xe1rdXEzS5g2+wk3E2Ec7fq14O3rn7XbVG0ZmE+2UIv07OYLbLzOkDbCbH6L?=
 =?us-ascii?Q?wi+ZJrm0PpHMjICIm2JEPf5Kcvg1z+7l+HoOo4IBZ9QVFP7Xzj3cF5awK0AW?=
 =?us-ascii?Q?KNqW6gQ3n8NNAL8MG9HuAI6O0Y4zQh+6wuWopkg3iOkyBKAMXxADt+xpt3yO?=
 =?us-ascii?Q?UGtlSgw+PzvmV402P3mMYjOR4eQJhn/p4BgWw/v97v/1UUd9cT+Eq54NL/8H?=
 =?us-ascii?Q?TLBLr/2r703TbOdhathEvLI4O0nAaGtyuiyVIsrLSYiTQ2c9RJsba+8SB5p3?=
 =?us-ascii?Q?kVVQfBgbbYGBZ45LVBvAPdg3CcpasqEcG9Xj4IMKjHHkP0A00QevuY3btgaf?=
 =?us-ascii?Q?mJkuzRrPxTJKXf829FJMpfXY20aUGGH4DdTCSP9mDbcnEjFkG7MBo17rb9GA?=
 =?us-ascii?Q?2e7Ee0PM9CbvpQz8uHlzeo1Dh8NCoQm8h+t5VSqv9zYYPTSFWpCeEURRMlEd?=
 =?us-ascii?Q?XTKnG5FS+tV7umt40aPKPxvSdm7O0pOFABGxQ2ulZLSlHAQ1eBVk9lKDq3v1?=
 =?us-ascii?Q?PFXao90v2g6Dq/uUXl0l3jBEaPNO5FwyevmA07VdIO/nr/bo8uNwshHZgZkF?=
 =?us-ascii?Q?1J+Tfftpqp65pXzQ6snmC8djaYzCgnTV3nlQYZlNUXuA/CGZKL0RK898V2+6?=
 =?us-ascii?Q?5kBzDniVtW6dficVQy915OyMVCk4wMuk0Dy5aOFi9SvmV+o5Xa+SZ9Xkjlfn?=
 =?us-ascii?Q?q4In6KQFd3lj8jIML4/wzFBNarCvjCg6pSkq4pUGpFZXhUvyqzTT4+gZW4ff?=
 =?us-ascii?Q?AZvr7hubV2dfu6h8t5JxlZbk2A3FGitJ6ddy28HRkbuieZ1ApJbppXeVBrmg?=
 =?us-ascii?Q?Y1MuGocRFGCJBlhrOC8XD5YOurINZSQidEz7eAbteKpz1pTaRBdNJGIqkx7v?=
 =?us-ascii?Q?D9nhBfVh4g=3D=3D?=
X-Exchange-RoutingPolicyChecked: KdSxOz4+w2uqH7ivJdxzINl6nS4ffOKa1LbTGLPUm0Lm9AOydJwNF9VkKNvAkufyjF7bEst3RL3zcqmXumMdD8LzjljLXVgOfrffZEKdZC8ygyHVaWiv50JyTdpYYfCUyrFMpcXf+D2fM9xYBzxqRHZSXORLyrgnt4u54Fp2YZgp1ceB3zWBs/iAqZY8SqwKRdN4JZM+0dqh7TszxAe1pO2XAwLpajWEG++1+XRcy4lEueFy5qV1fuwDkNjR+4F5ZTf65pIAxgVtV+7LOI5KXk2LrVChC7hI9GmWY47I1EojJOxFglfnpr9oE21KL1n7uTVFwBPvwVaG/D/8fyg3EA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ae68d5f-1ae9-4f14-963b-08df50ed45ee
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:26:52.2560 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BsAOv+99JGv7leB9de43992FdmPpJYLVLZS30lrNcqB9PHfXGV/lG/ORdSCN9EJsI4Zk5leeVXVKJrMkr9UQsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB9748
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

Use xe_emit_semaphore_wait() for the wait on the CPU counter, so it is
MI_SEMAPHORE_WAIT_64 on the platforms that need it.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 tests/intel/xe_pat.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/tests/intel/xe_pat.c b/tests/intel/xe_pat.c
index 6c3432f90..d81f3b3f5 100644
--- a/tests/intel/xe_pat.c
+++ b/tests/intel/xe_pat.c
@@ -1796,12 +1796,8 @@ static void __false_sharing(int fd, const struct fs_pat_entry *fs_entry)
 	batch[i++] = READY_VAL;
 
 	/* Unblock after cpu started to spin */
-	batch[i++] = MI_SEMAPHORE_WAIT_CMD | MI_SEMAPHORE_POLL |
-		     MI_SEMAPHORE_SAD_NEQ_SDD | 3;
-	batch[i++] = 0;
-	batch[i++] = addr + CPUDW_INC;
-	batch[i++] = addr >> 32;
-	batch[i++] = 0;
+	i += xe_emit_semaphore_wait(&batch[i], xe_has_sem64(fd), MI_SEMAPHORE_SAD_NEQ_SDD,
+				    true, 0, addr + CPUDW_INC);
 
 	loop_addr = i;
 	batch[i++] = MI_STORE_DWORD_IMM_GEN4;
-- 
2.56.0

