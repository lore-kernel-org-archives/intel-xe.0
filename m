Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6AA606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 03:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AGQNcETV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EAC810E137;
	Thu,  3 Dec 2026 03:23:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 014BC10E137;
 Thu,  3 Dec 2026 03:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796268209; x=1827804209;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=13QPIoR6R/qnPH0C0oCQn41ND07pugGtMlC92dq1zHc=;
 b=AGQNcETVEZ1FScHO2rehHAitJnNOhrAIEcC0UNNig6EOkWqlBHJY9mt0
 R/9FbfXPEn8TjDdkhC/SciwWVDp6B5d5v3hJiXXVoSnhCjmXNsJjoO0Xv
 HqEQrkgIbIC0M+OMT+NHmQgE9EJ6qfSUU1nu3tGM+pNr46cdPPLplVW9n
 nXENgyIAN4fXnUOJvIVrCMMcLDFnBY/PhMV7q3s8n8aNz19mrQpiDCdJa
 J77TFEAP6cjSdTw1cl8wgkpo3uy3mzHKOapqf1XmnwF4n5VMDPwfxY6+j
 NFWkCDEA+fId5A147xIFpyj6Mkf3D5tdzyxaYrT6QIB5tfqIdUo55NLAu A==;
X-CSE-ConnectionGUID: G0pFspLlRD62gsDkUu1mcA==
X-CSE-MsgGUID: EVcMbZ3eTw2cIiYq0i9R9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5100574"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5100574"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:23:23 -0800
X-CSE-ConnectionGUID: PBST0A+BRAqGm69OZ/M/dg==
X-CSE-MsgGUID: /EiFpAUCSW2QvLOX5oZviw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13629321"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:23:23 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:23:22 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:23:22 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.41) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:23:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fm5bUn6c7D58X6Ngbb8tZccRY0lNyoxf8bq3rusCCKYTU/yB/59tIy3vGrVNSOo+29udioL6bAp54H+KtJbnsEwnra2xZg+ZZvrUE9Nttkje2mGwXXWz5bFCIyQKdrvr6pe1eRMNFTIeczOyAnt7ZEzeekZxgvb4X+mEvscY6s24SzwBLUQVTV+ula2vgmm0+TC9fm5S+loiqG1nqb6aORGmRfUt7ywj4pIeqOCVQt4SgSOy5+fmIpKli6wmwWXWagOAxNg7BRnAGW9lybY3WpCajjgp7eQG0mQ0qSq1SiTg0g9/H7TZwyynZtBSsBtS1TZrS21Y+50nIIuuHXhQpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=13QPIoR6R/qnPH0C0oCQn41ND07pugGtMlC92dq1zHc=;
 b=sfZ0NwPZnP4TMXDTVXD2nivYY73EEbJzcvAI3Tf9FPg5B1Cbbm6cJ9va00tNUCmnGyU3TM1X96QULIUJZEstptLo59amIbajfQdOPC/Ya2XpM+w2JcpHkw5smIULHgnmbHDiVofYI+E+uRTocgi7ZF72wTZvy0rwZuehmvIzMkF6KSnqJgXt0lBG8WqsT6syjTUnIaqYlGgtoWqvLAZhUOHu9yUiv2gBmeFCJ7jOfZG7Prn2N6xbu/oiM05V2hWHujf66+P7M3IdSZZIqie7IznOQMqfVd1H4I9iRfJkY89yfhiI5JviQDtKNpN9gxwVhnKs2Msj36eXocN8u5MVbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB9748.namprd11.prod.outlook.com (2603:10b6:510:3a2::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 03:23:21 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 03:23:21 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <tilak.tirumalesh.tangudu@intel.com>,
 <gustavo.sousa@intel.com>, <matthew.s.atwood@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v2 3/3] tests/intel/xe_pat: Use MI_SEMAPHORE_WAIT_64
 when needed
Date: Wed,  2 Dec 2026 22:23:12 -0500
Message-ID: <20261203032308.1369878-8-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203032308.1369878-5-rodrigo.vivi@intel.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
 <20261203032308.1369878-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR03CA0003.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::8) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB9748:EE_
X-MS-Office365-Filtering-Correlation-Id: 1fd0e6a0-5668-4d37-13f9-08df50ecc7ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: MQEAYXmzsLnEGj+Z6FgQZcK/NcJE9q/Mrcuc+jL8fNKBra8llWDwE2zjlZ9O64+3Rz0yylbu5KmJkjiAEp5fBgbqTpImHHgajZd8cZvQISYt9ewfGTWnTWOTxbAWBOXkOam9pqKWcD1JjlBWjQU1bSF+0SX/bSKPl9HnPDBSX/6dlp5e2xR4kff3DcvGu7iTIMgb3156mrDhCvWa3dAMKwosg38wQ1RFTuHfs/18akeWaXoM5tFDwerOlYp0abl+RQfiPopArxmBciwL+SZAkNfo7lX6+lKHUiy5TG+s7qBVrbA7T6eF5SO+Qv8d6MLtNgFV6SVe9V83jePEjHTIcw+/zDd1xid6pRUhrtpzQnFapx/1YIvNVzCbRMaCFesyvFPkr/K2YGJAPkvFJKa51qNRm7elr9CodF6aPi/hyqwHF8X3jfyDI04j+wtzWh5eyGjwBnn4JoXzwxBzDzcUz51HjoVnbQbVYs2kIWNV4vLQxzk28ll33Beg6GBfH2CBsYzQSPO//j5h5pXVRQDFOrvFIuXDBadGgqEqnhj0/Y2fFXWkoP3hzt9FcC/GEQzl1fqlZltEt/shs1hDTyYgyKoP1qBv5UIYOZUIIdGYU4xHLEWcITY+IG3nOp574XrdqpLsYIwyRBMmMO8SOGiIv0jelqI+295W3VD7q7qakoE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kg02hvmG+D0g8elms9GoQoNh04baSgBGWTzge4gLh1ryvNCV1QBNPwatWdGm?=
 =?us-ascii?Q?Fr8HC0HBub0qshfI5ETN8uw9YLu7w9/HZqYMpgBtN3aw1C+OIJF3mhH/JlNy?=
 =?us-ascii?Q?znssJUcKidvY5i/SvL2vUcijwfO86OenlAg9cFiYGKlka2wz5cYYBDL6T3rd?=
 =?us-ascii?Q?RRssCXoXd5Wwb6IGANMdrkdnSD5BoGN94CwPZlFU/dqY9VcBetcweG6K4OU+?=
 =?us-ascii?Q?B0j8XTaJ2AFAlJO1xE0FQwpB6qN1yZh1VP5Jx3vsIAz1K5pDXqLeDoN6xmfA?=
 =?us-ascii?Q?4Wbz48xOuhOfLXk7ovz7Fn/T0meHawkYzHOCSSwLEd8hBUZXHvysGwmSiP3/?=
 =?us-ascii?Q?p/zwGKLwx3z3m21e++tNHvbNUWc0mOF/b0PRzFTEsvQcC11pDgWnXHAW2YDt?=
 =?us-ascii?Q?CpVCWyTNnupPRSlYh4d9vuscSEy10liTtXPjFNrzgsnELJnv5+v4P+EGdvZ8?=
 =?us-ascii?Q?b4KNZfg1jPxWL6a4d9HXw/fxg6WQ1GJt7Jy/Uh08kedIYfKBLMHOCPYu8T06?=
 =?us-ascii?Q?r/zGc7QiH2up33+Dm6wmbk1hvS6y8OUx2z2PKlmy77E5w/GJRUXHQX+vrKUF?=
 =?us-ascii?Q?sa4t8KFNJHMJNZDYl9aYK40Sp31s8frSnn+lRQDR5hIn1jpZtzpW3FNqx3vu?=
 =?us-ascii?Q?WgiVTg874NOWkkqp6IlvR2kBzN8++uP1uO9Fp3wXCiaa/zU7btbEv79+YeyV?=
 =?us-ascii?Q?04AnAhz4asZGAtzUIGvrd2cuXJZi5bME4Y8m1Au/wdFgn6EebMWpWyGIv4av?=
 =?us-ascii?Q?znNxRTBuIZkYeP1i8lET+JE7k9CmoALvJUKU9GikFxdApKnvadXB5jMpspJ2?=
 =?us-ascii?Q?AU4DsHkEzwtPHDGubIFcnREY1AmU1jcLdotWBwELJHWL6z+7ZH8KQg1WU6OP?=
 =?us-ascii?Q?3rqKndd6dSInuahKVcOlwqe3cvb1WxLPLRXVRY3YXKVgYbXde4LsZP8Vmg8E?=
 =?us-ascii?Q?aG6KAuWmutisHzbOejiYZH8NSbssFOfg8j+aKqW/Jbxl/pQoUDkk8HPqoosB?=
 =?us-ascii?Q?mVM9eycikxJc9pssSA/RXAruFTwhPVi+YUOu3Dy9MXBl6Xu29Con70kpu4EI?=
 =?us-ascii?Q?UiJNi6SWKKcsF80xGQQlsuECL2nHOnq8pt9VKwKYX7jnd0o6qLLIkRzUCdDG?=
 =?us-ascii?Q?keIHixbXcfXSWjDe1ArL5ZE/zI1vnrjWDfknOjAjMB/LxuuOOMly8GzhBTk2?=
 =?us-ascii?Q?zrV2LoP1mh6Z2DwH0RaLWE1maMLHiIHhlhyEB57l+iwWtyq4qlE8LyduZsGG?=
 =?us-ascii?Q?4SMq5c0UbbhHW2hNg+/Ldjc0S27BKrZlBcrE46knt2CqZLtglJXQAII7h0Sk?=
 =?us-ascii?Q?cTlMT00XQ3ibYaEGKH6r/g8fGBvu35oZ3btGeAqJPQ6AloGPF30/wX/h2TUB?=
 =?us-ascii?Q?woN1Nvda+80kroNEWPaS2QZKcybypfsrDkdiE3cO0QP97g9s5WG/Ocvv3PPk?=
 =?us-ascii?Q?76RyR49X0F9FAgh3bUwyHzCwX+MKKMV/xzOVJ/20h7+eRLQPN7RoNrFWPabS?=
 =?us-ascii?Q?KXUJ8PKJzGFElhNMKcVfDD7EsukDrwVCQwcX3g/Qle3kUv3PL7jQRc68wOs+?=
 =?us-ascii?Q?CbHqOz1jOTpky8gQx6yAFp7JuKgSINxumfkOUbXPQCbJtrPESijCGKuNG5+7?=
 =?us-ascii?Q?VpEyWssW976cP5+y4rkKVYflYDkzjFOcD+1uGpM3+Lp/l5cflUqeKRJnXLjK?=
 =?us-ascii?Q?ff6WGOv3evp4wK0SjK6GBS9udHUHA3YQrkUcwwrzwaLEq7XUZgXE+tdtMZNr?=
 =?us-ascii?Q?DisnSn9Ilg=3D=3D?=
X-Exchange-RoutingPolicyChecked: bkWPZ6H7aabAXovJsendVRlr9bA2ayaHKcDnLHvjlzN+TbCj/ODvoiG5WPq4SGBw7pnU4gJJ/OkL6VyqcRj3slsPt1yb8OgdfJFhf/GWAo6KTd6k+enH+XJ3SxA63/24Lghq19NpbCnye44JGSN6juTBwLIXvTRAFOQ7D7YylTLw9BI9nPzkcA3R/Eb/p97O/LcwPSR8aCUVYvC5HQEGGtixxe12DqFH/Jbf84ZK3va7vWD5OaLXm4aNqGxvTSrXBLoXveBw60sKeSF88vzo0FIarA6IG3uIaTSqE0KhbhI+wpMLNnDlGcffsDhiBYNJM06gi8O2jOWubovuEFeS5Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fd0e6a0-5668-4d37-13f9-08df50ecc7ff
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:23:20.9660 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3Qw/iAZdLNREgNY7kQyYDoilgzwLJu0SgxJR4VvR99GFSF0BN2h/a1mgUOVsxiaaBC/TtVlspHhYcvzmWZW8qw==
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

