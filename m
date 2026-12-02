Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C873B606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 22:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JL6VUo5D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D3421125BD;
	Wed,  2 Dec 2026 22:39:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43C071125BD;
 Wed,  2 Dec 2026 22:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796251149; x=1827787149;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=6b2t8JV09g50kq27cuqhGI+DN0cikoW7sW5+mKJwasw=;
 b=JL6VUo5DxfKbaR2vHcswDKj5pFPd/FyDbHy3pILmTS9WxzNEFaW8rK9W
 12l431VX4eW840SJN046Na0RY72m1dDUhH8WLAp4n1qlii+28aY6IKd/l
 cXPy8yxEWy6w2QB3SToqK90LNf4p6EVil4iCj8Dv+rV5vppp77eMAFIs5
 F5Kzvzj7fMT4UM7d4oBAmi9KfVhnig8fY4y2OKPrIjQhotntA8lzi5z8s
 l2K/LInT4iDIblaHY+N6CPtmigl+U57Tg7ZjdLWU1Gdyj7f7SR8OHVWC0
 Boi3COkVkKlzW6m/1xJR5COnSIpSBmvCQt92mphVml1Cv9lefOsMlYiIj Q==;
X-CSE-ConnectionGUID: KgsfTa3kShCo8zkSFYr1Jw==
X-CSE-MsgGUID: GPSlcq7ZSsSVIavD24+Y4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5160209"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5160209"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:39:08 -0800
X-CSE-ConnectionGUID: yOyOo+m5RzK8RLLFXJHreg==
X-CSE-MsgGUID: WRUTqJUZTJK1dknuRjH7PA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13471763"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:39:08 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:39:07 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 14:39:07 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.48) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:39:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Px3I1wrpxNRPnfMpTE2RacwTboNLlWLu9ArDV08iOEPuzVrzy2/vhrjLNnus8nxjSnvkB73Yc46pk5yRgHlUcR+QrmfacCjZKBcLHQc7Yx9QqQJCEafqHCxSz9jkyWET2M0A3umlmXHjCxIWTwiHf0A58NGbyg4y6fbmwvDreDL7C+Fe3LMULiGyPEmukWm34vizVtnZeNBdEL/MvIe74ADDiWiNkg2yyIh5GFJ7sqrF2wuOepgZITUZe9BK+SHyWMENKigp2WiO63jCpE5bJ2lo1hDG7H7BHJdmbHbKV9v1592wYLrmdipAHAzMUqYdhdfhI6gJCiacamgKhxRQRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6b2t8JV09g50kq27cuqhGI+DN0cikoW7sW5+mKJwasw=;
 b=fWibZ13BiHW2wIdPmlaDYKN520FEAtufcGVEo6eQzMFNVSvKvMI7V+mXwoaCe/06qKRmZJuqk6ZYghja2h9oIcRLmVJY3Uk0WlKgc32Rm92rf3PChmqJsBUnJq/3nZP4feJcjdJ/KECHoiJ2XE4ClC6/PsfdfqZcLWRz0n8rQHzMg1QS0u+soHYHOG7L7dqvh++rT1yIPk0wF+aEpSVAkDmmXm6KhLPSkG3p+Qrv47IX3ZeYDqUPeqxlpGuHxMtm7x1C+HgjdlZRkJZ/Mlcqfr7Nnqt9XsnGYfmdWDSEDv3OL+OIrznqXD3X/JGlCgqW66psvu2w8koaVpGC7fDqIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB8393.namprd11.prod.outlook.com (2603:10b6:806:373::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:39:04 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:39:04 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <tilak.tirumalesh.tangudu@intel.com>,
 <gustavo.sousa@intel.com>, <matthew.s.atwood@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t 1/3] lib/xe: Add helpers for MI_SEMAPHORE_WAIT_64
Date: Wed,  2 Dec 2026 17:38:58 -0500
Message-ID: <20261202223856.1032200-6-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0008.namprd05.prod.outlook.com
 (2603:10b6:a03:74::27) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB8393:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b88c0fa-f8a0-45e7-6cf2-08df50c51150
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|260925021911599003|10067099003|56012099006|260925021311599003|260925022911599003|261021135927099003|261026121527099003|261026140227099003|261022113327099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: FHnoTYRB77VCgYiVSZWicf2WvvmGGFUFXOB6PYJSq47YJuz/F1uQSUq33GCZzclDDOmb/hH8GSIr1sKnmaYWugbUTLxsyqbyZlNzs0htxUFBg8X8GbADYilWkFI/t51ye737h5/cq4sTMlHrqe8j6A5urtEbcgUVL05H8C5tLCdFt6x+7GV+W9ht0rTtbUrGkTXVpYTFrVfXnRSZ5v8nmmV0jj2cmiQJ3o6GrpbI1gG70/jAcLdjOB5ESgw8LB99O3VoJWIewxkvzF1Kr4RGS/J2Pcplz/Kit1D4bTJfdfvrdxvInwzKD+SMo7TqnPTQPIyMa1PqwEC3J6H23OLMtXYH4JsKkqe9+RnJg6Bw+nHU+FFOSYx+RrkqTX2OhZLQfO2aMu0q+wqCWo0fl0S26sG5GMGMt6odi6kK0XuTt0LDs3OqwDY6OJ6jvoU9FDSbdNApPq6t12LxuXQnG3u6ZjgNevEXRO9BB7ZkyuSztuuVIWp7CFTTBcEceXXhOVU2PidSdV7rAJxb36pLPh3O0ZC2vOOG/c8euUbRY2lOo6FiRPNH+qKREIYpGtHihRA9sZITsjc12j0gKCvscd76w4xJoj+I2qjToip/LN/I4iTQORjkhN2bMCAriLwZ81Bsq2vOdLZ8kroKwfDM7aS8pdsYuLRk8G6oJhK8c6KllVQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(260925021911599003)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(261021135927099003)(261026121527099003)(261026140227099003)(261022113327099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nXgcs91q1lA80aQYo3IiYuy01xD45D7ptyIl3jCOeZZDUWQm+0XJcF338Dak?=
 =?us-ascii?Q?oByfgNBSrKGhdCHab6PF6wqqpwqENvgnQU43myYyFsHgt5nZ69DufwEmhchb?=
 =?us-ascii?Q?l9WMGl9aFDtzOBt/xeVfyUz+Rk1YSmAlfn4wWmrY+tjwFyla9ApabIzu9uC4?=
 =?us-ascii?Q?9c7w9z+MCprbD1EQ6lz4MnZKYTDxeshLgYNUFC8M5fGet5g97GImbkVBFISQ?=
 =?us-ascii?Q?jYvn/1uohaoFC6s2ZZVewKhX/FA3PPxxbo8cE1REKFl2U8CyK6fWTFkYASGP?=
 =?us-ascii?Q?eDocBSggmjYohUrGhG2w7crUTJaE5ei86NQ74y7tuUWhsDCpKSTOoa4KzqGa?=
 =?us-ascii?Q?qzYwaAul4vtxu/Db4RXVUW9r160Jen8Ubtpdo2kxCwXcnOBukHokmzjAyKzP?=
 =?us-ascii?Q?2lb+SnEzFoP3d7VQCejjohEWK54Py2RqGeT9pHu+7qftP2K3uahZV2ec9aq/?=
 =?us-ascii?Q?BrybfAU/DrQiiQMq5kgfp5/BnhGi2lR1mQMY5dpVyTvLse1VNNc8WkMvAjG1?=
 =?us-ascii?Q?CZiwht1YKkzlcDutmLcH9RFa0W7zT5xPBzVKwvEvKGeBICwU7Xf7Q5pBegMA?=
 =?us-ascii?Q?uFz11PzKp5XvrvdKDbJrYkFSMpE6UsY8DK4N4EbzGWkL4naOwGMT8iFOYJd7?=
 =?us-ascii?Q?YclxygyRcb0RRV9V5F9nw+qqPrps0Vbk95pxAZ5Jc6xGQnBdklayFnMiCTTo?=
 =?us-ascii?Q?SUKTO8CdaZL3hyCtSM4S73lM+ekEcKWwaUuYlQU4U36j83/fxgDLwj1fnDeC?=
 =?us-ascii?Q?YAC+ugn3f07VyVYA5YIa18Z1s24kHjXvvhdFfMpvkFvZUNJJeRaqGSm/NL3Q?=
 =?us-ascii?Q?yq5n3R67IMZMurRLYvRc9QWizYWL/39ZSFMLuM3vxoNWi3UtBMZjpGMH2ocf?=
 =?us-ascii?Q?iMKZcS2WBOQrojCbxf75fk0ShxYDh00ioVrERTQlyX6t0BqzdFViFjNpyn+L?=
 =?us-ascii?Q?RkYlDDkI2SRzIT59EHJGVnwuyc9ae1L1KBb+3UWwIPF6/iF5RWV/Rkdnpv+n?=
 =?us-ascii?Q?HJ91l95H0gItkowBQYwH1CmBKjQcTt9gEFHoar3gfQZrzSeV1MZSKn1TxnFq?=
 =?us-ascii?Q?MS/kVNa4cgz739H+ZA3CAJciv6xHHeTynopQc/LMecd+lZwDsYybvhmR403k?=
 =?us-ascii?Q?ltB+r2jv7pLQS4sMUvm0W+P0BRROZNl03DuHhlxMKzr+RqVnL9wZV/9/enBH?=
 =?us-ascii?Q?furyFdCXPKghTaro1Z7ekf1/0mE8HzSpsf2zo6vwB+pk+3G09rYG97ChnodG?=
 =?us-ascii?Q?r2l6SDbXvOOSnwMDQC9/KNHJrec+dxnZC4mJNOlCLkunaTHttzt2wLjNJH3j?=
 =?us-ascii?Q?Nxyu1Ivy7I+SkTYtdPpTbvWKPyulXb9eZOQFeA83FojA2BfHe+HmP+KuVlEf?=
 =?us-ascii?Q?o6UaUICIcNfAyb4dNoJhxxL9oD5uijjnvFozv9pXFGg8XFWXTLHT55wfxPAB?=
 =?us-ascii?Q?XG3LUlKmAwLfDLR0jBMyc0y5YKqucXDlEzEy/mL3tDT/IisRMyvQQdn4nOb0?=
 =?us-ascii?Q?fBMMe/fgUJJSWj63+ZRqbcqs/kD1axwZtBqyWLtSSJ4lhQJ6HwEdXhHhjPb0?=
 =?us-ascii?Q?QWjtGgUZR0V+gJ5ky++8slVWk9bg6vbhWoqdHqWI7rM7f5O6wlv9wzC+Y9f5?=
 =?us-ascii?Q?wm2527ZA0o4O/IMf33qUHazjDUDSCFn2jn7qJDCkpwI33Dwn54fJoj2QqLCj?=
 =?us-ascii?Q?HZG5D+imlYL1bPa7UsVmu4mhy+UqxxdVMJ/viQ2CTVOl4HjNck+T4GlWWMSv?=
 =?us-ascii?Q?eJiAexFOpQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: iGpOGmLP6cOQfF/3mNgXbc0qZDgXc1MqFJ3cGIeowD7+4bTTI4dtShYUY4F0+8TBh3JGubG8rV/hbgNvYIx8NkXwAtPeEFKMnkuuLa1iVXZ4Orr1bw3zQktcBqM+h51MajXY79P/0S3GfnzTFxTBxlaB+o30zB7+Mn9o03eI6lHkBMeg1dx4832YgoJBIWFOPYoOe4XHByHIs6BK0ZI4TIKM1c/1Jrq+TYf3DKUyVWEM/W9s1Z3A7O64NCwUrp7GpCIIk8yqk+VEciyExnZ+ccnByQVgohaZLOG3x//ThJ7aWGfsGdKqQ879+w2F+VCblEDHBtQvvW8qN9vmbrlMjQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b88c0fa-f8a0-45e7-6cf2-08df50c51150
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:39:04.1343 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xAQcP+YNExa+JUb4kcRtC40p/IpAdpGJNZv2t1kjhJJEfpwOEr96tL/k+Ci1Bd0etNQ46sEBXsIyWzYBJwQtxw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8393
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
Xe3p_LPM or Xe3p_HPM, and the UMDs follow the same rule.

There is no uAPI for it, so add xe_has_sem64() with the same rule, based
on the GMD_ID versions from the GT list query. Also add
xe_emit_semaphore_wait(), which emits either the legacy command, the same
dwords as today, or the 64-bit one with a 32-bit compare.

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
index 2566d02fc..c0787d42c 100644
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
+		/* Xe3p_LPM and Xe3p_HPM */
+		return ver == 3500 || ver == 3503;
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

