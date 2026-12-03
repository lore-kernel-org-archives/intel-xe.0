Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F35E606A68E
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 03:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gGXLmdOp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46E2610E6C1;
	Thu,  3 Dec 2026 03:27:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B9C810E6C1;
 Thu,  3 Dec 2026 03:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796268419; x=1827804419;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ihralVM0ePecC+cSxWc12VfyGoh5qquykQLyoaF80UM=;
 b=gGXLmdOpijRyxH+I96TCEW7nD96MxvFspOYFVp7LUWh/TFxqcoQtEzIT
 bPr2u5Ue4fjki7985gBuaCG0dlzMxc57jBdcJioQuNFryd1yozims3SGL
 aQ+hbWi022r887DM8Y5oYrEchazxjNwoIRpBZueTz5wbQnKgW9eA4IGHI
 xMuNBukBsfDu3wTPi1BolA+h3fRnnvgrN8/XLLABz3D2zY2p+aFvWWbN/
 8/evecYZQ0F+u2/rdRVxpVpc0rpz5FakbYIyHMalqxjKI3E5dd95j3Say
 gjBpkO+kc2L47R2tu4NYCahNL96rfljnELjowAREuC6RQNGmPET+BaSEo g==;
X-CSE-ConnectionGUID: euMihXYwQ/KCEWo2YSTUsQ==
X-CSE-MsgGUID: +JZbv/vkQbWj+J9RuRX2Qw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5315906"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5315906"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:26:58 -0800
X-CSE-ConnectionGUID: D8qvaASMTB+5pQmPrsVzoA==
X-CSE-MsgGUID: pUFcNx1pS4S0Bos3zLGvtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15675715"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:26:58 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:26:53 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:26:53 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.1) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:26:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ilQ/0zjt6jRqI/RzqizPJ5NDkA+BPIjZEfa4fyAV/0uXaZa0H1JhIit7L7PaT0TeLnt8anOZU0c5RQZlzYRP8Kgg2k+I8XU507akJLes3bUhdMALuQMSM0sw7R0mso5J6Bs6LK2kkz+E6EI8E5YIZcNpdnLJQ8slPRpGIDme2YsaApzujoIGO0HxVhyrqYpvu+3vpytmeUZFNPfp4SHmL3R3JDJwzAoywuM+Ywn9YBtrMjvM9FhvnDCS6KD1lKAdi5R6dl1k0AIszV5uDtS4IODa8+/QVRFcKN1TIQY9zrH48eh+9OJ49C2lIqHorn95I21U+LoOET81xHnHHMxcUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ihralVM0ePecC+cSxWc12VfyGoh5qquykQLyoaF80UM=;
 b=QWToC9VW4JgDpLmxlgYZCqwpMCVpWcqOkfSwd1NWO9au2fefaCG7GA48TOmbAGOLgBcv7aJMl4IaG7D5muz0fyPLf+vcXyTgXM9Q2qEAq4E3+epGWbMRtCzA0Q0Mdqxi2iSv6XBWP3JcOjeLBv7cBLZuP9Y/Vfs/4Uc/bh1OdRqByW3ZEpDv/ckkLxl9s8JkWXf/gBFJq0nztojZcnbu3JdLli2xS7LGxs+DOG1nsOhxj05hJNCsHL05GO6ozR9XKwQv9l0g3ckIgCRrvplKA24sB7WwiAvD2YxaYjF8QIFmFiRaViy5vQu3CYnrdyvfYJICgLCx5z7lLh6R4Ql9yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB9748.namprd11.prod.outlook.com (2603:10b6:510:3a2::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 03:26:47 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 03:26:47 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <tilak.tirumalesh.tangudu@intel.com>,
 <gustavo.sousa@intel.com>, <matthew.s.atwood@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v2 1/3] lib/xe: Add helpers for MI_SEMAPHORE_WAIT_64
Date: Wed,  2 Dec 2026 22:26:38 -0500
Message-ID: <20261203032636.1383656-6-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203032636.1383656-5-rodrigo.vivi@intel.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
 <20261203032636.1383656-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR21CA0015.namprd21.prod.outlook.com
 (2603:10b6:a03:114::25) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB9748:EE_
X-MS-Office365-Filtering-Correlation-Id: c391ccbf-583c-4b1b-6f39-08df50ed42e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|3023799007|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022113327099003|261022105027099003|261021135927099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 1Z13HtJt7xHgF/W+on3t5EqETPYm6z9QfqQLTO8XD2fnosuu91RcfVAJMyCCalonWWkj82+locWBz60j1tY8heXUhxJm1W/RquiuhYKcJ89yza7BaEXai02lav6sj30DlxYPv2hhXijz4DboQ6yb0+2/L27w/w3Ns04LO8YAigzxQIzsNo409r+pYJIAiwTcPAfCpA79H3SboU1RS5VXXwRtpFuK0Xcy0vkSKYmTPrSSqZ6KCvBsoxJ2fmt2yD0Oz8w/6jsGA661O20CUhxyuy8ijIVW5SxOWoY7k9NJ+BgfN9PgrDWFGMfuBWIdysWwgGpYrgNjA7SQhQLA2Vxa+LDpUs8YyZmKlNageojhUfndY0sBT/yqPUKTnJ+34Sv9uY4X366chSgnIr947Wj+D6t/7j9uo+/aYV6kCON0sEl8ZcE+01SCsu1WD80Hd6wXwMIl4StqpAfr+m7j8cDwE2i18zWGNO9mA+jvC5gUTYkw8kmDxznBwTxmRDHrZ6xqw+Je/Da7XVgUsI75Y93uoXt3OJiXLkiZDXMCQ6vP0YEyxWNpueIvMPE1ju8+yzdZpgfLgJWyK7x3gzSYFQLINbA1aUoJu9FTm9besnOQY/AFPY2f8vnMf+xU71+55FOQwUylmrIUwPKuZCsbimFi6WgB2bEFAJxRxzv2QppNmPg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022113327099003)(261022105027099003)(261021135927099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5zLyAPY8DMaVLQ9d8oRnegHuNk19m6L2EyPMG1g/iebIGmMX7+zJQ0QrgZ+J?=
 =?us-ascii?Q?m/e7PfZRobgq/dquGG54WHjDGGqCbTxusDRcbozi9hAeqYa5B3dfKqLkpSjo?=
 =?us-ascii?Q?OlV8C4Vfayp0atiNcoOwZi8mTOJ+0eOcrFtmSkRRsFxU/Yi232kOMYgj8igA?=
 =?us-ascii?Q?LrejpwyAUbzcDdb1qOxu3IskBhSoQiuc6BPB4mQxxb7l7A2SmgRUJwCAc7et?=
 =?us-ascii?Q?k6GICBiUxA87ZGbVv+Qap4QSCis9g4Z27paWuMSnWT078vEfgaeG2jePux56?=
 =?us-ascii?Q?PfDmSeq2JZgt95DfOJN+ewuqc4DBsS5xLxrmFNosUgvNc8hJhXIT81U+JhIl?=
 =?us-ascii?Q?kFajIj+H8F7qUMSG4VUgqNKAUf3Hw+X3ohuNEFb+ClN3goz2xete/IaBj8gT?=
 =?us-ascii?Q?8EukSCBdron5x9GG5rDIJ1EIUBfIH9mYJTrFjhMj6iMPXejtp+mbFFMEJ3WQ?=
 =?us-ascii?Q?I4AS3969+P67hR3qcMMQLxVlOh+e+42aAepwDs1xlVsBOUYKcM/rQBD1yYZy?=
 =?us-ascii?Q?V+Z1AfeN+9SJvvrqocXom8632CCUs3CfeyG/E8qyUyScmeDRthe1zCS6uGr6?=
 =?us-ascii?Q?yLBX8QxAGYpEyshCyUXuW//iA0pO2lY9Xy6lvtVpa+QrjV+iCujGXHjnVfxq?=
 =?us-ascii?Q?gDrMHy7bdyvBuJzXCFTW9f6KHlCXx3J0rl2hNsfw450hddwVxCtA7jwPL6Um?=
 =?us-ascii?Q?X57Ryl5WSsDDcV+d6HPWWaylDdRKEdkMg2HwsXvjKwwGOUvTOi6b1JeG0o7J?=
 =?us-ascii?Q?AhhlBeIpRvjoDLnDZ8TEJ61spKMNJKW7WhmRkqSbksHS2Id/GXws+9xMn1PD?=
 =?us-ascii?Q?XvTQljachx2zkJqQ1QHtslbjpFY0y4FzVU5y4ivhRJ6TTqdo2eV0Ai83ITIS?=
 =?us-ascii?Q?6sxgb3xkr44hIraog60leBZcmkMW2TOcSo8ndXouJoIl2Bd2iqenRCgbfw+R?=
 =?us-ascii?Q?muTiaYgJLMu0pLiCwMnhAPyXe6wY3OI1E/32scHypP5dLbYoitzTdy12zX3l?=
 =?us-ascii?Q?yWU6xdf0Zl9KS0t9ZtxiitLZVJOrB1Krw4hTpIqYcmjQt1e5zZniIiJ17KUJ?=
 =?us-ascii?Q?0pEPuDc0oMV2/XmuG1h48YoqbSnId4ns/s5Z2biiNCLvAKmNGEtd3epKMvl4?=
 =?us-ascii?Q?Y3inDqeRpxQD5NLuJjW1+DpzbVnsdR1+DyUnQiOfPL2/tmLiMO2cvD741HQg?=
 =?us-ascii?Q?vddt72iXxl58rHI84PsXjjYElaroo7i4lBsacoeGsVEUpgUTcglwn8cPpI92?=
 =?us-ascii?Q?AIrvCJiEfheMahfugCYiSFOJns3aI1fJlTTKfEg1FTANh47ifqPJ9AG4aXdR?=
 =?us-ascii?Q?QTxC1jAH8UMVwUhRmJLWe3EYbp8vmpGrB3p2ndU1TsquzmMxMYfU/CnYW5C2?=
 =?us-ascii?Q?XdUlKv6eGrJpLUviRzZacpJbllxIoR1T7HDZ7e47hKA3E7aMqQ2fUrFVxrgq?=
 =?us-ascii?Q?FaTVosyK5vqoZkgiteSEJ7Ck/PNMKT2gKVKWt18xD2JF2pZ/F5s/hSWs4pRf?=
 =?us-ascii?Q?iZFeA4HpPq9FE3wUCPKVGnuhQOqwEQV/2+AAVxCzauzw9hvzd/DkOrDVmjeM?=
 =?us-ascii?Q?5GKZmAB9KpvZB+OB3Xf2Hcc7BPcGnQEGk3WEMtlW9Igwl1WgzOkhCweF0PXs?=
 =?us-ascii?Q?bLzHsybjpQpwrxTXspPGDSGJvKuUQFKpX3QGpbEZoAib8Pa82cYL7kNIs9a1?=
 =?us-ascii?Q?D/Aqu+sZRpdANqh89S3+UgjKUuZvOWM36pc5b5cA2JW6nnnvL4R36tXtNiqn?=
 =?us-ascii?Q?oR38KMXo2g=3D=3D?=
X-Exchange-RoutingPolicyChecked: UxM7jfE3y1c0hBoCKW4ID3xaimgajLVZIsh15sYHzogAaYjSJVB9PTwMbtnUDmwGjeytrDSMRgyBCHt6mFoKaF6g0oCG+QrH7IYxrWw9peXsWtIQoYHqbQUZzewtS1Ur5ueIgW53UkfpMopWRAHxveehFhBF23LCJT9qJeW+9ea8jH5kmIqr3wJgLg1yGJxFx7F/5on+YVM7ncaL6mZxKwnaWTraekJ2094Bc8FFZSItFcjej80djaWYooM7hDzBhfkY9S5GEarKIyTdoZVYojCfjN3pKrdaWbyPFYNxfps7yJvL2HSgEFtx7WgWwlhTKOeLsr6Dh1upZPwG+nEG7g==
X-MS-Exchange-CrossTenant-Network-Message-Id: c391ccbf-583c-4b1b-6f39-08df50ed42e9
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:26:47.1843 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NbI5mlUhhfKmO74gbXcPTJUXsJ4G54qpq8itU+eUYowqEP7RCcyQ6IOTqOin9uTueq73+OpIEMxwCAFxR4MlIg==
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

Xe3p platforms with Wa_16029281913 need MI_SEMAPHORE_WAIT_64 instead of
MI_SEMAPHORE_WAIT, and the two can't be mixed on the same device. The
kernel uses the 64-bit version on Xe3p_LPG from B0 when the media GT is
Xe3p_LPM from B0 or Xe3p_HPM, and the UMDs follow the same rule.

There is no uAPI for it, so add xe_has_sem64() with the same rule, based
on the GMD_ID versions from the GT list query. Also add
xe_emit_semaphore_wait(), which emits either the legacy command, the same
dwords as today, or the 64-bit one with a 32-bit compare.

v2 (Rodrigo+LLM):
 - Check for B0 on Xe3p_LPM too, as the kernel does (Tilak).

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 include/intel_gpu_commands.h |  4 ++++
 lib/xe/xe_query.c            | 41 +++++++++++++++++++++++++++++++++
 lib/xe/xe_query.h            |  1 +
 lib/xe/xe_util.c             | 44 ++++++++++++++++++++++++++++++++++++
 lib/xe/xe_util.h             |  3 +++
 5 files changed, 93 insertions(+)

diff --git a/include/intel_gpu_commands.h b/include/intel_gpu_commands.h
index 1998db479..ad0dd9687 100644
--- a/include/intel_gpu_commands.h
+++ b/include/intel_gpu_commands.h
@@ -132,6 +132,10 @@
 #define   MI_SEMAPHORE_SAD_NEQ_SDD	(5 << 12)
 #define   MI_SEMAPHORE_TOKEN_MASK	REG_GENMASK(9, 5)
 #define   MI_SEMAPHORE_TOKEN_SHIFT	5
+#define MI_SEMAPHORE_WAIT_64	MI_INSTR(0x3b, 5) /* Xe3p+, poll mode only */
+#define   MI_SEMAPHORE_64_INTERRUPT		(1 << 20)
+#define   MI_SEMAPHORE_64_32BIT_COMPARE		(1 << 19)
+#define   MI_SEMAPHORE_64_INHIBIT_CTX_SWITCH	(1 << 15)
 #define MI_STORE_DATA_IMM	MI_INSTR(0x20, 0)
 #define MI_STORE_DWORD_IMM	MI_INSTR(0x20, 1)
 #define MI_STORE_DWORD_IMM_GEN4	MI_INSTR(0x20, 2)
diff --git a/lib/xe/xe_query.c b/lib/xe/xe_query.c
index 2566d02fc..7a930f57e 100644
--- a/lib/xe/xe_query.c
+++ b/lib/xe/xe_query.c
@@ -1035,6 +1035,47 @@ bool xe_has_media_gt(int fd)
 	return false;
 }
 
+static bool xe_gt_has_sem64(const struct drm_xe_gt *gt)
+{
+	uint32_t ver = gt->ip_ver_major * 100 + gt->ip_ver_minor;
+
+	switch (gt->type) {
+	case DRM_XE_QUERY_GT_TYPE_MAIN:
+		/* Xe3p_LPG from B0 (GMD_ID revid 4) */
+		return ver == 3510 && gt->ip_ver_rev >= 4;
+	case DRM_XE_QUERY_GT_TYPE_MEDIA:
+		/* Xe3p_LPM from B0 (GMD_ID revid 4), and Xe3p_HPM */
+		return (ver == 3500 && gt->ip_ver_rev >= 4) || ver == 3503;
+	default:
+		return false;
+	}
+}
+
+/**
+ * xe_has_sem64:
+ * @fd: xe device fd
+ *
+ * Returns true if batches on device @fd must use MI_SEMAPHORE_WAIT_64
+ * instead of MI_SEMAPHORE_WAIT. The two can't be mixed on the same device,
+ * and the kernel uses the 64-bit version only when both the main and the
+ * media GT support it, so follow the same rule.
+ */
+bool xe_has_sem64(int fd)
+{
+	struct xe_device *xe_dev = xe_device_get(fd);
+
+	igt_assert(xe_dev);
+
+	if (!xe_dev->gt_list->num_gt)
+		return false;
+
+	for (int i = 0; i < xe_dev->gt_list->num_gt; i++)
+		if (!xe_gt_has_sem64(&xe_dev->gt_list->gt_list[i]))
+			return false;
+
+	return true;
+}
+
 /**
  * xe_gt_type:
  * @fd: xe device fd
diff --git a/lib/xe/xe_query.h b/lib/xe/xe_query.h
index c50df0e34..3f5cc1bf1 100644
--- a/lib/xe/xe_query.h
+++ b/lib/xe/xe_query.h
@@ -176,6 +176,7 @@ const char *xe_engine_class_short_string(uint32_t engine_class);
 bool xe_has_engine_class(int fd, uint16_t engine_class);
 struct drm_xe_engine *xe_find_engine_by_class(int fd, uint16_t engine_class);
 bool xe_has_media_gt(int fd);
+bool xe_has_sem64(int fd);
 uint16_t xe_gt_type(int fd, int gt);
 bool xe_is_media_gt(int fd, int gt);
 bool xe_is_main_gt(int fd, int gt);
diff --git a/lib/xe/xe_util.c b/lib/xe/xe_util.c
index 6246841e6..93bef6fe0 100644
--- a/lib/xe/xe_util.c
+++ b/lib/xe/xe_util.c
@@ -360,3 +360,47 @@ void xe_fast_copy(int fd,
 	put_ahnd(ahnd);
 	intel_ctx_destroy(fd, ctx);
 }
+
+/**
+ * xe_emit_semaphore_wait:
+ * @cs: batch buffer pointer to write to
+ * @sem64: emit MI_SEMAPHORE_WAIT_64, see xe_has_sem64()
+ * @flags: MI_SEMAPHORE_SAD_* compare operation, optionally with
+ *	   MI_SEMAPHORE_QUEUE_SWITCH_MODE
+ * @token: emit the token dword in the legacy MI_SEMAPHORE_WAIT
+ * @data: 32-bit value to compare with
+ * @addr: ppGTT address of the semaphore
+ *
+ * Emits a semaphore wait in poll mode. The legacy MI_SEMAPHORE_WAIT is used
+ * unless @sem64 is set, in which case MI_SEMAPHORE_WAIT_64 does a 32-bit
+ * compare.
+ *
+ * Returns: the number of dwords written.
+ */
+int xe_emit_semaphore_wait(uint32_t *cs, bool sem64, uint32_t flags, bool token,
+			   uint32_t data, uint64_t addr)
+{
+	int i = 0;
+
+	if (sem64) {
+		cs[i++] = MI_SEMAPHORE_WAIT_64 | MI_SEMAPHORE_64_INTERRUPT |
+			  MI_SEMAPHORE_64_32BIT_COMPARE |
+			  MI_SEMAPHORE_64_INHIBIT_CTX_SWITCH | flags;
+		cs[i++] = data;
+		cs[i++] = 0;
+		cs[i++] = lower_32_bits(addr);
+		cs[i++] = upper_32_bits(addr);
+		cs[i++] = 0;
+		cs[i++] = 0;
+	} else {
+		cs[i++] = (token ? MI_SEMAPHORE_WAIT_TOKEN : MI_SEMAPHORE_WAIT) |
+			  MI_SEMAPHORE_POLL | flags;
+		cs[i++] = data;
+		cs[i++] = lower_32_bits(addr);
+		cs[i++] = upper_32_bits(addr);
+		if (token)
+			cs[i++] = 0;
+	}
+
+	return i;
+}
diff --git a/lib/xe/xe_util.h b/lib/xe/xe_util.h
index 8dcfd2fb7..d4e5e8b03 100644
--- a/lib/xe/xe_util.h
+++ b/lib/xe/xe_util.h
@@ -59,4 +59,7 @@ static inline uint64_t xe_canonical_va(int fd, uint64_t offset) {
 	return sign_extend64(offset, xe_va_bits(fd) - 1);
 }
 
+int xe_emit_semaphore_wait(uint32_t *cs, bool sem64, uint32_t flags, bool token,
+			   uint32_t data, uint64_t addr);
+
 #endif /* XE_UTIL_H */
-- 
2.56.0

