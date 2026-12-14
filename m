Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F682606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=loLHBlPH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C45410FA5D;
	Mon, 14 Dec 2026 20:31:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DD8D10FA67
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280276; x=1828816276;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=uEj/JeNIR0Dwh4XIjGDFC3WKnoXGd2MJuXN5bNtqQl8=;
 b=loLHBlPHpW/RZHDjEZk/oIFcUUfiGJTGgUdyvwT4Xt/hmGxR27z8bSlg
 JUSQsHNr6COM2mWxZOwDLWgG/seNfXkuFemltmuP3pz+yfziT2pWObIOh
 PE0COzyGFSxaRkLVtdEZVcc1JifUF4jlOW7WYbcz6t/xxjFZE2GxhSfUT
 /No+6dTchczJopSyshxleOfDolPy4pXAHwLzAyz7MgRHuTRYgUv+wADXv
 LTHMjGBj+bzOf2LLNLdlmZ56bBoY5mzAfJKfdivot7QGM9zPk2U9fd9pB
 FBMO2DAoUQvW0ncue5JGvm81H1C195cCFxv/yNBW9wIw6uKhWRf7++U9/ A==;
X-CSE-ConnectionGUID: u4G5wtOOQJ2om9dJ/rGBRw==
X-CSE-MsgGUID: DAGPfOgST5eLLi/Ckuc36w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6351466"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6351466"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:31:15 -0800
X-CSE-ConnectionGUID: gsEXDgnqTpa6WZvI6DblVA==
X-CSE-MsgGUID: dYeMibylTv22zSubXFYVXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="18479168"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:31:15 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:31:14 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:31:14 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.45) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:31:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cGG6jNipD9fH3PF1WuUWaKig8epUuLHIfBs2fb+pw6jWpGIItaKdapCb8VgybaR+RyNq9i9tmbziEWBPOwO+9ZP5gfoRSx6NCX5JiUUigDCf6JmmPrX1h5l/lu7vX3qO1oXIfwMhY0FNnE2AgB2MS8Q/RiylwOi6MaqR6NKerBUsPw/xQSMWKlqyo71Nj7svZJnf1TJvVHyT8H/9lxUPJ/zFyxyE0i4ILDKJFn6m6X7b0ZzuOcnMjKc6Hq8twVGz0RS7T8hWzJhhZPvquKUuy/8f42q+E0KLDVHWgHEhG5AIgtuyLlxmv+iG5jokzq3EuH6xvPS8bfxhvNtNF/n6LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uEj/JeNIR0Dwh4XIjGDFC3WKnoXGd2MJuXN5bNtqQl8=;
 b=x5rhcsl+agPSnRFYkeDWYzptuf8FR7USjTA7mYIo9GF5rtOjqQEILiBqSF+n8xz4cHuxLTtIv1NIdJ2x6Q/U6eIALZDiS8xob5uyjj0sSGW9AVfgdezGGXeLaIblGOgTFog5lrL4jB7HFN0LyQQSJ20bZECtOJHBWJVBxdlSCIt+2qOASzj747GyLIrs3xcf3K6pdibhSlJFejYN7xbk9oIhcxluXX2zAwllwQCCo7RRmrh0jP06m4lXsPY9wvk2yJacxbRd2eIpvuOeTyCKEl4P9GASwkHCXJYllXbR2w7pTfmNrR/in/W8SgRGzhQ+zKvKzpubwniDjAf9OmlgcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB5921.namprd11.prod.outlook.com (2603:10b6:806:22a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 20:31:05 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:31:03 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 11/13] drm/xe/vsec: Remove xe_pmt_read()
Date: Mon, 14 Dec 2026 15:28:17 -0500
Message-ID: <20261214202805.1739731-26-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0272.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::7) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB5921:EE_
X-MS-Office365-Filtering-Correlation-Id: 307e0b78-5419-4a6a-b0ad-08df5a212c08
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: ju5j9w4+f4d0uNnndpF2erCdfxevBHmoYB60EJVJZ8mSP0AF1jlPpKXUUcAFZGiSO86w1Sl0KNJ1MOjLeBJwjmS1eNTWS/H3txosLooVtDC261vn/CxdJNc2SURHAwviGfi28ei0lzggbjh1ELWEW7SXAQ+xMRIxuufOg/SSJp7Wd0JNPNNUjymLDaZ5WviBQFlvbObgBnixF8BQoC2uFY7glPzfi1qMaqzp8XY3zNqYqVYbjPhBpsDI0+g2qIIzXs16t0DCOxWtY3SGeq133Vpd4ZzwkXuOZAHnw5zkNmAwrRY3kurhSQXiwap7I/cV9MLxZ1yJjEEjLKlA6omb0WY9IPNXv3nl7kA9UNvVgjHOCjPUCycuI8OS1+SVEjiiv6Uw9GZZALqOwj7YerUVjudMmthz8KbjkEwSM0MR/pnIDrgdEMf+QHx4F/64cnj4Jl3NQEBK4Ih75UxK1ZeQBrvbPkXi5gDnObCiL2slzfitw2oTvrNetPUt6gmd4HJ7Es5l8tAtLf4SBmzix9e5usGNLWlgt+nFrPTK6bTQt5mbV3DkAYWpPjJT/U+wKTlxtxL2akroAy6cXEMvgWAFvvPJCff7n3iOfrY939hUIWNcohtCyRBmYCkjS8b4qTYns+zhTnRhKVj3Nm5ObWcVzobaLhLZMCmgcHTshtX5WXU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RIIyen4w40P9FMSE+Zk88TQYc4EjA2GAjyTShRaHsaWE09/WdNy40zX1Ba89?=
 =?us-ascii?Q?SYUR/RbErxCVJGFq9goRobvmKcb3Nf/d/eo4Ahe/FJRxEb7VxgpEiOvsZFW4?=
 =?us-ascii?Q?oApPw8fzFeZazPhQDR5HcgdBCvoY6ey3kyuhN5UDWEtc7rOTT9RKZA1u/mAD?=
 =?us-ascii?Q?sf7lBMatY5mEyi+DHNC0Z7ViQx7DFXYv/5OWzIn9rmve5a52Zo91p06fV8Lw?=
 =?us-ascii?Q?cKHMGHnMlaJnjLEZPMzOYO0pJyHtwHxHPd0P8hGHLGtcdurV/9MlXzqRoGNZ?=
 =?us-ascii?Q?1DCsjlfqKWg7O9n0n2OOqsXhHX5/mxbjCTGK6RR+ZSqBtymZgmg/PnZO+NyG?=
 =?us-ascii?Q?kxP0yi7jLoqu3UeHZcAiYD1bMUSqb1HMLaNHMzXEsVw/wwPkpUNIfE0koMoT?=
 =?us-ascii?Q?Dy5JBPwk+VumplMgFfsYDcrzk+khfF9GJmb8hiZT9ONv38FLptUhZRTP0Amc?=
 =?us-ascii?Q?Kx0j+ZU5GlrxaAZuwsGErDQNvqGoKDeAix8LDu7EHOeF9F+ewn1xJLZZaVXG?=
 =?us-ascii?Q?wyu3R5/XS5cY5Nagftjhs3ltjkZ243YQ7REBRJEoWEJT2PG35Noq50E6fWgx?=
 =?us-ascii?Q?x8oriR6fQZhHcKGLNuJ0SECd6JoWELFuWLx+vcsCM2jzMVQyeRMbBeDZRpJ7?=
 =?us-ascii?Q?F6lx+TboBY0m3GUBlw4Cwmdktg1bnV0PO18ajBhsl3n75DmWUBM8C6UU8mH0?=
 =?us-ascii?Q?DZxB1yPQ21aDdGOC1h/MXpJThAc4BbCvOi4P4V2z2iiyTLeKlbtv8E93NPko?=
 =?us-ascii?Q?HMC0ItaPvr/fYCcWB7D+kkwGtdD+idlkPW2Xuzn8x1cTEnLMZQDDmHv4ubZo?=
 =?us-ascii?Q?evKiqQGOBiAP0fMbJMCXJKtPZ4iQuuNtpZAFK4vqfZiFup5+SElbXrhjuqvW?=
 =?us-ascii?Q?NpVpqv0Jbt3TlYnKXxwdkwDxTSyBIlfI+ZNSQtmcmfKVNOdQAU4IQ5oEbbxH?=
 =?us-ascii?Q?SuUgCFNGgHL2CqJTsCPDMJDIwYBw5M2qm5W3zMidzPf3rLzyc3D/BVPnMLq4?=
 =?us-ascii?Q?W3LzYOqqFWINv8o6GVx2I878gsulh0IoNBz1qMtq8tRt8rW+oeOIhsY/yaRf?=
 =?us-ascii?Q?nKgHpbz6WXuWBszVzrSNwn+4nsZQl9TR88gqtjZkNeLqe3tLt40wvZFkMFi0?=
 =?us-ascii?Q?x8VkTK/E8a22azIEKGCHNrEIC3ko7xqll4MRj92/lgfDPq5v2lazBmSy8qDg?=
 =?us-ascii?Q?MgW01CS0bULV+mHc49ddUIflRw2HhZag8KZIVGPgKTPS8ryE+vR7AGb0WE7V?=
 =?us-ascii?Q?zLhKwS9eBWumWTtEQqH9PHhg5Y/BAZPHqkffG426nGd6EVpYBTO90CVh7WXQ?=
 =?us-ascii?Q?KnSEPuxx9fneoiQkpFTRr5W6DHOrjtpTD+MeUyDoMVUqT+ePy1CtHi+pjQx+?=
 =?us-ascii?Q?DZe5IAYFYouB8Nn79bDO6IrrGF61WxcZ7g0RfQdGv2eemU7EYasJ5ZQT7ISq?=
 =?us-ascii?Q?Ra9vwRexQn4L+I0JzbKJ3L5DdS4uewhJGqm280tEQPIevubY3gJzinq89w4s?=
 =?us-ascii?Q?Qxw7QGhsKAr+21lMHLnTsf/L1UXFxgN4F0R+ar9lnwBcA+6HGkxiN6nQSLSs?=
 =?us-ascii?Q?kgzwbrx3SNQe92q93G4J9pgz/paDCabaix7Fyu3pmSvuujuW4IyHURdoB1Ts?=
 =?us-ascii?Q?gBvoHqh3vrGl7gZtHaoV4+qurTxadIS2aUJr+gc1Mb/2nlnG61AOf0B9wnwr?=
 =?us-ascii?Q?8ZjYwo1bKyLAYry5e9L1LcsfyXJ04Pzq+SPUFYmn87y1wVcs5TAssnXpVtgg?=
 =?us-ascii?Q?oOq3SSDoyw=3D=3D?=
X-Exchange-RoutingPolicyChecked: I+r8UqRwrGp79BhqUZ6lRV4hdkg0n1igKdOCjInDu8I8W7xSziOwDbuxdTaZhc/yniWSw9/IwkrO6M+glro2gFDWkxrzp2rGCq6OhppoCx5cg1C8SFF52LZonJbfEMVMk6qnzHjCr3YoNhMoCBuwoQ3ufu2STelHdc9waj8V+EM6rfIdHoqhwGGIoxhQA5iTtz447GNuogAitLQaAgHxDb7bE8tf5P2tiuWydUqquLooqajiqfDVXC2PGcJL7PMLIIPZZKNHkJT0ZUkCyzSnSk7lijFyJR/1dVLz3TC8UHizs/iuTLnAAcZEHIzDjyST0A5+cGZ6iLGWsCvywom6jg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 307e0b78-5419-4a6a-b0ad-08df5a212c08
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:31:03.1086 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p2b8lEmH9MptHiWzJZ47dZ+T6DwpgRX51IcoZ+7gxM1R4Tznd0dPEfVKAOWLwUtClTgjsZL/ByQXwoU8pEXlQQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB5921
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_pmt_read_sample() reads the samples with the GUID it already found, so
xe_pmt_read() has no user left. Remove it.

v3 (Rodrigo+LLM):
 - Remove xe_pmt_read() instead of making it static, since
   xe_pmt_read_sample() does not use it anymore (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Cc: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 34 ----------------------------------
 drivers/gpu/drm/xe/xe_vsec.h |  1 -
 2 files changed, 35 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 483a5ea60916..20cc26ef7929 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -740,40 +740,6 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
 	return ret;
 }
 
-/**
- * xe_pmt_read - Read samples from a PMT telemetry region
- * @xe: valid xe device
- * @record: PMT record of the region, an enum xe_pmt_bmg_record or
- *          enum xe_pmt_cri_record value for the platform of @xe
- * @offset: offset of the first sample in the region
- * @data: buffer to place the samples in
- * @count: bytes to read
- *
- * Read from the telemetry region of @record, found from the PMT discovery
- * entries of the device. In the aggregator XML of the PMT definition of the
- * region, each SampleGroup is a 64-bit container at its sampleID * 8, which
- * is the @offset to use. The "Groupname" address in its description, and the
- * sampleID of a sample in the aggregator interface XML, are not the offset.
- *
- * Return:
- * * -ENODATA device is not active, or its firmware is not ready
- * * -EINVAL unsupported platform, or @record is not one of the platform
- * * -ENOENT no such region on this device
- * * count   number of bytes read on success
- * * or any error from xe_pmt_telem_read()
- */
-int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count)
-{
-	u32 guid;
-	int ret;
-
-	ret = xe_pmt_get_telem_guid(xe, record, &guid);
-	if (ret)
-		return ret;
-
-	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
-}
-
 /*
  * PMT telemetry samples, as in the aggregator XML of the PMT definition of
  * each GUID: the sampleID of the SampleGroup, and the size, lsb and msb of the
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index a99e62d7c5a1..ed280d22fd50 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -82,7 +82,6 @@ enum xe_pmt_cri_record {
 
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
-int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
 int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
 
 #endif
-- 
2.56.0

