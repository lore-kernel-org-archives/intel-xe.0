Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65106606A336
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 03:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OrHZY97D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CBD210E1FD;
	Thu,  3 Dec 2026 03:23:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D012610E6C1;
 Thu,  3 Dec 2026 03:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796268203; x=1827804203;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=5ga15Yz57idRgzoIt3WuPTS0crvZAjoMRMnUDyPABWU=;
 b=OrHZY97Dm39KL9phIHDNNHv+iSq+5hoYz2Us7nCQEX2HM7omFW3hwveS
 5sLILdkrdxuIIikOniOgJ84xwJuBPhE4XNLnmil2HfNTrTyDtkfxImO9R
 ZAdz7NAzgOET5J2AYFpt3F/lGwyN7kbeHE6UdEAwDQf17xk5nMD7pHLsM
 6+oKcDpgV83ti2psAmJ6Rg7Cwgp14HF8Iz+7UGbDg3ih89gCyWYIKchaF
 3ArVN4TLxxL+Q3J48/DN9fw2qkaK1lZJbRdqtU/FCFEHtKux6Jp8GNUNL
 +8eBz1j5CJrnmuuv68+tBGOMC2VRWIXJG25BZKPT1FoFCzfFQg3O/3XEQ w==;
X-CSE-ConnectionGUID: YXSLVKLcSri2rfIePZlW8w==
X-CSE-MsgGUID: Zo4kOwv8SMuXlJG6iS9duw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5100573"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5100573"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:23:23 -0800
X-CSE-ConnectionGUID: NnhTrItSSEObpnQrAAE+Ww==
X-CSE-MsgGUID: gFyQO7KGTmKTkUjoVRJqbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13629320"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:23:22 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:23:21 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:23:21 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.41) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:23:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=im3ocBhi9sL0Awd4qlFl12/BZzPSDfKoD5C/vnlY9iwhLAE5veTlp1ctfpLBxqjbqh0ANFNHhbTANAdgbjthCT6NONnpW8LKXkcH80vSTOPg9/j2OaPxW/uyEjGEO5Mi2utnFG1Q29qHm0+lJ9kQutNu8BO8mE2C6pS28o5xeS+PyYijVlwYc+0yWuXx9RAnwWS1MYf6/AHAq714Amw8V1zsbHfzjalcnuZuoC+LI6BNGD6L8XVTub9di1EsxoiVJZdLu2zwVX7LhRd0rhju2WriNCbdNoWwwQDbwsHcgwm4ZeiFY6GvEyiaXRcvyw+SPLgfqFYJl1dUKfJaoilC8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5ga15Yz57idRgzoIt3WuPTS0crvZAjoMRMnUDyPABWU=;
 b=TaAig/Avxh2toAiHXf1uP3BsUaq1n6dJfkOeG5kHyBWano8a1Upxa/aWL7xBOzj2d4LyD65uZuhM6D95w86mgFJHFsI1PuKFn94GuFpvSFb8D8QMOLIPdJJGPnoQMnWp/jkNSgg1Qn3vZlbPgtqXDrh6zIkvGCqC/pcAhOmCSM2Y1rXODr9C4HPpM/qENxtmURGgkY5eN/Pr8tVgs6iGC+q6mTOzaFZbBswL1ePJ8OQ3DAXlUzJyygfog4jxuX6jtJ1zbQgr5/Wl0W/ysjlUPBfHx2SXHEoTZ7WXVFS+W8o3PhIxPMId4+tdwIAzn0R/tK8hsMJvYViMnNL2Fl7h1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB9748.namprd11.prod.outlook.com (2603:10b6:510:3a2::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 03:23:18 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 03:23:18 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <tilak.tirumalesh.tangudu@intel.com>,
 <gustavo.sousa@intel.com>, <matthew.s.atwood@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v2 2/3] lib/xe/xe_spin: Use MI_SEMAPHORE_WAIT_64 when
 needed
Date: Wed,  2 Dec 2026 22:23:11 -0500
Message-ID: <20261203032308.1369878-7-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203032308.1369878-5-rodrigo.vivi@intel.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
 <20261203032308.1369878-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0013.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::18) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB9748:EE_
X-MS-Office365-Filtering-Correlation-Id: 43b53460-3dbc-44b2-0916-08df50ecc658
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: MO8/Vo3RR+4Z/W+VCnK6pMoBkXYFwA/+nYoqFMrauVd6J/+ZgWhdwTFixGZOWB5+sWbYRDYMiEy12aFLOWtBLsKSzCItRSqJxb2dAojrzHIb2MJ0NICaSCfIwa1amlR7C6OZQJHwJkqNW7f1HOpIWOppx2ukFvV1enfdE9Elj0XWzHA2NBpcDeraQEoUgDvYst0Ogn6L1G105krmTVUI02TYtNG8QIcdIj0IsuKFIF1jm0x9qpN2SE9qb92B03CZTjussdoANtJu/BUEr7WSBkt+ZxaW2RtXl34Y88kwiRQGn5VnsHGAtQXP7x232xvhVIbK0CaatjSfZN8g2TJ5G6fvAHYAnMBfUy3Og7wV7u3AUvxPQOIW6wDZhARWJxIu3m2jRKsGzANyVXeV8mNa0JLKosPu+G3zSPVVai0RWheQc/wnjWpSs+XxQ8wkpnGzUbacyh6oK0EjsEVVE9pryva+DI10w0XOdACt7NWTFxRTD2e+hQX0hDxK/7e9W3LdD1JqJ4WtS8t7Yn1e9u8wEgP6sw6/24TEhOWi1j/sEXM+x7eTgWIPzGYflg/6/wP1d1N1Q/t3laIHK8BQesqzYpOKFLZKcEWwKFS6r7npfm1xVK4OuGnMGgf97vUB37M4XslxO5AqX/bDGhMAvm4my9NFBrNpO0agZr/aD9tl304=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NurM0jgiwo+k61I0/cD6AV1Y9LdVFZgzBoNXjksWoRiVuoyMTfKQCRou9pv9?=
 =?us-ascii?Q?1ySvyZRVPnTkII9JBjb26mNwSiM3+yH2Hwb4+iuukOUp0Gqc5KD56Ls47tFX?=
 =?us-ascii?Q?4w1rvykLDGEtnaqrMzFkZR9hEb8XD5zbVlE5rWqdbPNIWADBbOohK5fU1Wh1?=
 =?us-ascii?Q?9EDjvsfZGSs1lVWnXV6F/a2GaFee5q8WMWvPxVW0iQDEHZzDHach02v8IrYn?=
 =?us-ascii?Q?XGmByhAbx0QDIGMaG94ciFOfaMRVlAK7QFK7ULHllDAzSi9jLABVx02PG2H5?=
 =?us-ascii?Q?BLRL86N4pYXdzmjby4fmhxF/uyBol5+Ehp4nzhuF9sggH+mAOtdwDemUwxVn?=
 =?us-ascii?Q?PuZAJ/andLmnG34ziQmbToLSnezembKvoB+WtstoNaOCvTaS5xG3TxYMMgSs?=
 =?us-ascii?Q?fGnm9ET/MJejSirhdPaWwKoUn0vAcAo4O7iI+bMyfXh0SGMgHdawTVUI0con?=
 =?us-ascii?Q?59K/B7FC82zpFiOZvrZgCCkuYWg5HEE4dVY/E/5jRcKC+6A6a8dK0nrYsOuT?=
 =?us-ascii?Q?x3mtJkOCXrmVw8PF02lH/NfvHfDdc2IpWv51OSFq8/cdPV0T3y/6KPRy/ZWR?=
 =?us-ascii?Q?rjxMwIQF1utv1N7IaIt5a1YYBsb1XEaLXnVqoRkqKuXZrF+Slq9ZneEUo5Bu?=
 =?us-ascii?Q?k4sdXAyZyrGpeKlB8XWA5npOA+U+LKt1xBAgB9PUmhMx6ldrgZq+bZc7Wktc?=
 =?us-ascii?Q?SJLrG+R77MpivRXSbPwMvcxPykRocgzzxm2NVbZZ7O+rzuaq2YEMR9NtnN/F?=
 =?us-ascii?Q?F2NSjOD089T1ONyzCrh3267VmyzaBNuiqvbaPpoNhN8wf+3EDPi/F1O6/bd1?=
 =?us-ascii?Q?RhK+5rLyKih6cmrrb4LEXTCRuVU64Qj0I7kpIz+dDTFMQRrAAdvhTfanDRuA?=
 =?us-ascii?Q?2rpIEURIvteN7w5Eu3ro4KJakyByFcccZtoxyps/yrffBzcsX3LEsPjt9Jb2?=
 =?us-ascii?Q?MO1Fq2C41PYJjrOBByNtW0HX9U6QCG2/P762jOGj41+ziZTIlK7SS8JR30Ti?=
 =?us-ascii?Q?L4nrZiNPIpx8YYub5BizdYXDGlHeBe3kPirsJ+FyXVKksIFGmb4cI+VjTNzO?=
 =?us-ascii?Q?tSvzuTKuHbENLw5H0XExuPgBwdiZ9s2XZG3L4aH4K1yhBaFg74+95ePs25FB?=
 =?us-ascii?Q?iQtVjrjDOW8PjqXMNVuqJJAjYy1wvoAgyPzQPhytTOkt3fJm7DXIk4SeasUB?=
 =?us-ascii?Q?8/jTAPhsKcJyULcXidKbyOIEOfjHKkt02f+0s3BELDe8OaZh3ZYYk4BkSwZw?=
 =?us-ascii?Q?/6tFEwmClNuVsBKFyhFPC6FzDRX24VMlpYHUEAsJ8sc74q/3eH1gHWWm8/1Z?=
 =?us-ascii?Q?g9HY/hI/xHR3jJLCg6SZZMEWlpAiXFrpRhGkN9tPuwC4jAEYtU+nGhLrszMn?=
 =?us-ascii?Q?3r3FjJNI5vdZZaHIp0nP/4seq/5r8crB/OP4/lSVSrD53u8QAA/Fd3z69FoU?=
 =?us-ascii?Q?L3toc5Bvq1egBsnpDOta++RKeaIGYh/x344+8D8dDBlIh5QLRmwfbiYY2Xhd?=
 =?us-ascii?Q?DHRY7WlQXrjsP8OeG1P4iMLBx47VS1/PQMIMR3YpVIhE7IrRX6x/7VNXzhfx?=
 =?us-ascii?Q?4vvpJmpczgc3t7tYPs/NNuALCeeCyBpMmsofDChpNkucdL2a1zUb7ZCiaBKE?=
 =?us-ascii?Q?88sgDqKAcaahZcLBlWPVqnBK4ignd3oIZhSEkID+k9w17DDHqciAauSFoV6B?=
 =?us-ascii?Q?bRRYqVK/CoDCgIFKcRbRMauOExOBG/OPQCG27EDVemupoNF/SnOzN1zgKeeo?=
 =?us-ascii?Q?8/jBEkTjCQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: ZdwjYC9nyacw+2GlVpIekCR9WjK6/OK1cey7Knpx7vK6bHcZpCt84Kl/Vpgp7com5y844joIGAdTEq3RD6/vsvTnn1cj6gK0Cs36enC6e/cX9s7eT8r1Fq5/VYajeIRRsKqb4AaaV5C3ZCw+5tQsHCO4RRyGcLlNL+u6v+C6oSsw7ZBKhCij0R6cr3al+4iisMjGm06Fd3Z1Ld4XduNK1ns3u0GHV0Qdt9zujejtqWuF/ps0C0YE+wZBPyQ8i+ezGVKCjmzZXxuBqXZESV9JmPre47GW1eMjCJsIiYX5hxt1sByGgrxbV1qVcx/KoTw4u7xlfFUrdGTxvKCa5dIwHQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 43b53460-3dbc-44b2-0916-08df50ecc658
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:23:18.1988 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tSCH6rr41MBfuL9hTB7vLsnAlCwredMBJnenpqJRMA1NxT2qcw7SmeDnhkUSEi3ButBOqPywPSf5bN7Xt6Pflw==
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

The spinner emits a semaphore wait with ctx_ticks and for the multi queue
switch point. Use xe_emit_semaphore_wait() so it is MI_SEMAPHORE_WAIT_64
on the platforms that need it.

xe_spin_init() has no device to check, so add an fd to xe_spin_opts. It
is only needed for the options that emit a semaphore wait, and it is
checked there so a missing fd fails on every platform. Pass it from the
callers that use those options.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 benchmarks/gem_wsim.c             |  2 ++
 lib/xe/xe_legacy.c                |  1 +
 lib/xe/xe_spin.c                  | 30 ++++++++++++++++--------------
 lib/xe/xe_spin.h                  |  3 +++
 tests/intel/xe_exec_mix_modes.c   |  2 +-
 tests/intel/xe_exec_multi_queue.c |  3 ++-
 tests/intel/xe_render_copy.c      |  2 +-
 tests/intel/xe_spin_batch.c       |  4 ++--
 tests/intel/xe_sriov_scheduling.c |  2 +-
 9 files changed, 29 insertions(+), 20 deletions(-)

diff --git a/benchmarks/gem_wsim.c b/benchmarks/gem_wsim.c
index 8cdf940f9..a538cb404 100644
--- a/benchmarks/gem_wsim.c
+++ b/benchmarks/gem_wsim.c
@@ -1904,6 +1904,7 @@ xe_alloc_step_batch(struct workload *wrk, struct w_step *w)
 	w->duration.requested_ticks = xe_spin_nsec_to_ticks(fd, eq->hwe_list[0].gt_id,
 							    1000LL * get_duration(wrk, w));
 	xe_spin_init_opts(&w->xe.data->spin,
+			  .fd = fd,
 			  .addr = w->xe.exec.address,
 			  .preempt = (w->preempt_us > 0),
 			  .ctx_ticks = w->duration.requested_ticks);
@@ -2884,6 +2885,7 @@ static void do_xe_exec(struct workload *wrk, struct w_step *w)
 		w->duration.requested_ticks = xe_spin_nsec_to_ticks(fd, eq->hwe_list[0].gt_id,
 								    1000LL * get_duration(wrk, w));
 		xe_spin_init_opts(&w->xe.data->spin,
+				  .fd = fd,
 				  .addr = w->xe.exec.address,
 				  .preempt = (w->preempt_us > 0),
 				  .ctx_ticks = w->duration.requested_ticks);
diff --git a/lib/xe/xe_legacy.c b/lib/xe/xe_legacy.c
index b7054756c..24f0cc919 100644
--- a/lib/xe/xe_legacy.c
+++ b/lib/xe/xe_legacy.c
@@ -66,6 +66,7 @@ xe_legacy_test_mode(int fd, struct drm_xe_engine_class_instance *eci,
 		u32 data;
 	} *data;
 	struct xe_spin_opts spin_opts = {
+		.fd = fd,
 		.preempt = flags & PREEMPT,
 		.multi_queue_switch = flags & MULTI_QUEUE,
 		.use_queue_timestamp = flags & MULTI_QUEUE,
diff --git a/lib/xe/xe_spin.c b/lib/xe/xe_spin.c
index 2863d2163..6bedf13e5 100644
--- a/lib/xe/xe_spin.c
+++ b/lib/xe/xe_spin.c
@@ -55,6 +55,13 @@ void xe_spin_init(struct xe_spin *spin, struct xe_spin_opts *opts)
 	uint64_t timestamp_addr = opts->addr + offsetof(struct xe_spin, timestamp);
 	int b = 0;
 	uint32_t devid;
+	bool sem64 = false;
+
+	if (opts->ctx_ticks || opts->multi_queue_switch ||
+	    opts->multi_queue_switch_on_wait) {
+		igt_assert_f(opts->fd > 0, "xe_spin_opts.fd is needed for a semaphore wait\n");
+		sem64 = xe_has_sem64(opts->fd);
+	}
 
 	spin->start = 0;
 	spin->end = 0xffffffff;
@@ -82,10 +89,8 @@ void xe_spin_init(struct xe_spin *spin, struct xe_spin_opts *opts)
 		spin->batch[b++] = ticks_delta_addr;
 		spin->batch[b++] = ticks_delta_addr >> 32;
 		spin->batch[b++] = 0;
-		spin->batch[b++] = MI_SEMAPHORE_WAIT | MI_SEMAPHORE_POLL | MI_SEMAPHORE_SAD_EQ_SDD;
-		spin->batch[b++] = 0;
-		spin->batch[b++] = ticks_delta_addr;
-		spin->batch[b++] = ticks_delta_addr >> 32;
+		b += xe_emit_semaphore_wait(&spin->batch[b], sem64, MI_SEMAPHORE_SAD_EQ_SDD,
+					    false, 0, ticks_delta_addr);
 	}
 
 	loop_addr = opts->addr + b * sizeof(uint32_t);
@@ -180,22 +185,18 @@ void xe_spin_init(struct xe_spin *spin, struct xe_spin_opts *opts)
 	}
 
 	/*
-	 * Insert a MI_SEMAPHORE_WAIT_CMD instruction with condition controlled
-	 * by the user which acts as a queue switch point in multi queue mode.
+	 * Insert a semaphore wait with condition controlled by the user which
+	 * acts as a queue switch point in multi queue mode.
 	 */
 	if (opts->multi_queue_switch || opts->multi_queue_switch_on_wait) {
 		uint64_t wait_addr = opts->addr + offsetof(struct xe_spin, wait_cond);
-		uint32_t sema_cmd = MI_SEMAPHORE_WAIT_CMD | MI_SEMAPHORE_POLL |
-				    MI_SEMAPHORE_SAD_EQ_SDD | 3;
+		uint32_t flags = MI_SEMAPHORE_SAD_EQ_SDD;
 
 		if (opts->multi_queue_switch_on_wait)
-			sema_cmd |= MI_SEMAPHORE_QUEUE_SWITCH_MODE;
+			flags |= MI_SEMAPHORE_QUEUE_SWITCH_MODE;
 
-		spin->batch[b++] = sema_cmd;
-		spin->batch[b++] = 0;
-		spin->batch[b++] = wait_addr;
-		spin->batch[b++] = wait_addr >> 32;
-		spin->batch[b++] = 0;
+		b += xe_emit_semaphore_wait(&spin->batch[b], sem64, flags, true, 0,
+					    wait_addr);
 	}
 
 	spin->batch[b++] = MI_COND_BATCH_BUFFER_END | MI_DO_COMPARE | 2;
@@ -500,6 +501,7 @@ void xe_cork_sync_start(int fd, struct xe_cork *cork)
 {
 	igt_assert(cork);
 
+	cork->spin_opts.fd = fd;
 	cork->spin_opts.addr = cork->addr[0];
 	cork->spin_opts.write_timestamp = true;
 	cork->spin_opts.preempt = true;
diff --git a/lib/xe/xe_spin.h b/lib/xe/xe_spin.h
index 75a6ada42..d919cee00 100644
--- a/lib/xe/xe_spin.h
+++ b/lib/xe/xe_spin.h
@@ -44,6 +44,8 @@ struct xe_spin_mem_copy {
 
 /**
  * struct xe_spin_opts
+ * @fd: xe device fd, needed with @ctx_ticks, @multi_queue_switch or
+ * @multi_queue_switch_on_wait to pick the semaphore wait instruction
  * @addr: offset of spinner within vm
  * @preempt: allow spinner to be preempted or not
  * @multi_queue_switch: Add a SEMAPHORE_WAIT multi-queue switch point
@@ -57,6 +59,7 @@ struct xe_spin_mem_copy {
  * Used to initialize struct xe_spin spinner behavior.
  */
 struct xe_spin_opts {
+	int fd;
 	uint64_t addr;
 	bool preempt;
 	bool multi_queue_switch;
diff --git a/tests/intel/xe_exec_mix_modes.c b/tests/intel/xe_exec_mix_modes.c
index 373058277..adef8ff2a 100644
--- a/tests/intel/xe_exec_mix_modes.c
+++ b/tests/intel/xe_exec_mix_modes.c
@@ -279,7 +279,7 @@ run_job_multi_queue(int fd, struct drm_xe_engine_class_instance *hwe)
 
 	for (i = 0; i < N_GROUP_QUEUES; i++) {
 		/* Yield the shared engine at a switch point instead of busy-spinning. */
-		xe_spin_init_opts(spin[i], .addr = addr[i], .preempt = true,
+		xe_spin_init_opts(spin[i], .fd = fd, .addr = addr[i], .preempt = true,
 				  .multi_queue_switch = true);
 		sync.addr = addr[i] + (char *)&spin[i]->exec_sync - (char *)spin[i];
 		exec.exec_queue_id = exec_queues[i];
diff --git a/tests/intel/xe_exec_multi_queue.c b/tests/intel/xe_exec_multi_queue.c
index b9f72968b..a34b37877 100644
--- a/tests/intel/xe_exec_multi_queue.c
+++ b/tests/intel/xe_exec_multi_queue.c
@@ -475,7 +475,8 @@ __test_priority(int fd, struct drm_xe_engine_class_instance *eci,
 	for (i = 0; i < num_queues; i++) {
 		uint64_t spin_addr = addr + i * sizeof(struct xe_spin);
 
-		xe_spin_init_opts(spin[i], .addr = spin_addr, .multi_queue_switch_on_wait = true,
+		xe_spin_init_opts(spin[i], .fd = fd, .addr = spin_addr,
+				  .multi_queue_switch_on_wait = true,
 				  .write_timestamp = true);
 		/*
 		 * Pre-set all spinners to preempt-wait so each queue, once
diff --git a/tests/intel/xe_render_copy.c b/tests/intel/xe_render_copy.c
index a2a0f652d..4c5bdc24b 100644
--- a/tests/intel/xe_render_copy.c
+++ b/tests/intel/xe_render_copy.c
@@ -488,7 +488,7 @@ static void mem_copy_busy(int fd, struct drm_xe_engine_class_instance *hwe, uint
 	spin_addr = intel_allocator_alloc_with_strategy(ahnd, bo, bo_size, 0,
 							ALLOC_STRATEGY_LOW_TO_HIGH);
 	xe_vm_bind_sync(fd, vm, bo, 0, spin_addr, bo_size);
-	xe_spin_init_opts(*spin, .addr = spin_addr, .preempt = true,
+	xe_spin_init_opts(*spin, .fd = fd, .addr = spin_addr, .preempt = true,
 			  .ctx_ticks = xe_spin_nsec_to_ticks(fd, 0, duration_ns),
 			  .mem_copy = &mem_copy);
 	igt_assert_eq(pthread_mutex_unlock(lock_init_spin), 0);
diff --git a/tests/intel/xe_spin_batch.c b/tests/intel/xe_spin_batch.c
index 6d2736eeb..08f628b3b 100644
--- a/tests/intel/xe_spin_batch.c
+++ b/tests/intel/xe_spin_batch.c
@@ -282,7 +282,7 @@ static void xe_spin_fixed_duration(int fd, int gt, int class, int flags)
 	spin_addr = intel_allocator_alloc_with_strategy(ahnd, bo, bo_size, 0,
 							ALLOC_STRATEGY_LOW_TO_HIGH);
 	xe_vm_bind_sync(fd, vm, bo, 0, spin_addr, bo_size);
-	xe_spin_init_opts(spin, .addr = spin_addr,
+	xe_spin_init_opts(spin, .fd = fd, .addr = spin_addr,
 				.preempt = true,
 				.ctx_ticks = xe_spin_nsec_to_ticks(fd, 0, duration_ns));
 	exec.address = spin_addr;
@@ -371,7 +371,7 @@ static void xe_spin_mem_copy_region(int fd, struct drm_xe_engine_class_instance
 	spin_addr = intel_allocator_alloc_with_strategy(ahnd, bo, bo_size, 0,
 							ALLOC_STRATEGY_LOW_TO_HIGH);
 	xe_vm_bind_sync(fd, vm, bo, 0, spin_addr, bo_size);
-	xe_spin_init_opts(spin, .addr = spin_addr,
+	xe_spin_init_opts(spin, .fd = fd, .addr = spin_addr,
 			  .preempt = true,
 			  .ctx_ticks = xe_spin_nsec_to_ticks(fd, 0, duration_ns),
 			  .mem_copy = &mem_copy);
diff --git a/tests/intel/xe_sriov_scheduling.c b/tests/intel/xe_sriov_scheduling.c
index 75f1b2322..e1ef2208e 100644
--- a/tests/intel/xe_sriov_scheduling.c
+++ b/tests/intel/xe_sriov_scheduling.c
@@ -162,7 +162,7 @@ static void subm_workload_init(struct subm *s, struct subm_work_desc *work)
 	s->expected_ticks = xe_spin_nsec_to_ticks(s->fd, s->hwe.gt_id,
 						  s->work.duration_ms * 1000000);
 	for (unsigned int i = 0; i < s->slots; i++)
-		xe_spin_init_opts(s->spin[i], .addr = s->addr[i],
+		xe_spin_init_opts(s->spin[i], .fd = s->fd, .addr = s->addr[i],
 				  .preempt = s->work.preempt,
 				  .ctx_ticks = s->expected_ticks);
 }
-- 
2.56.0

