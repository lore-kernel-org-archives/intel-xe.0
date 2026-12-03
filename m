Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCFC606A695
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 03:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dDJJWFQt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4939710E7B6;
	Thu,  3 Dec 2026 03:27:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FE5010E137;
 Thu,  3 Dec 2026 03:26:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796268415; x=1827804415;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=529YTXCdR22camYvgO6nlwKTWoB5S15oD7DvCPTVWQw=;
 b=dDJJWFQtiTmzbU/vjsBAs6+imxxi83shRIwmv80XjYg0SRgATbMGmBWT
 3bs7Kko5Iu8SxIx9Dlen0mVg/KnGhaNmHSyNRy+MnF0pvsAc24a7qvt2H
 8SkXlz3WPwhgnuoITi8fxaeJGtstbfKwRFEcPj9IvME+Pwwpp39+Atu3D
 g+5g6EBEJR0qXqoQvOpC3RtYfjj3abFh/T/FuRZl6eIYH0itJDxPeeGBY
 PGdlCv1ESOaPuFrtH/1Kz4n2vNtCJ5tqIUSd0TdkLr9g0XdHpvLbArdYm
 Y02slVcSTraiMecDWbPt8gRG2IyN2yCGKHEgLvx7KOCZPylOTYceYNbYq g==;
X-CSE-ConnectionGUID: RJlPIFKRRv+eNuZj4aHcnQ==
X-CSE-MsgGUID: wImL0jK+Rzyx0BkYk/I4Mw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5315895"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5315895"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:26:55 -0800
X-CSE-ConnectionGUID: F4IVjTX2QCSMxpVfGKqKEg==
X-CSE-MsgGUID: KbdO6xn4Qx2LEMfA2U06Gw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15675688"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:26:55 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:26:53 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:26:53 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.1) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:26:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Aqz5qHPX2Rw7bwtpJ5QgMzZaiexFR6/n1ZM1pV3DiDu17SqwCT/C6Phtxqr1pWfn78rmMisic2RDbJKV2hLAKpstzZmu5UGAsvTuH/6Ln21xaa9WVk1v2wQIIzIb3Vj/NW5Awxy9ePVRT0hEkfyW/j8M0aSS4lpmwa0f21gNWqQ7nQpzFDHjWRUd+EvDV03RUz/MOLW9/8jtPvlMm8+ko6+SCRB3VFpAJwdkjrAVcppEEKWUv4L8HoQpQL6w5ACdYEp5SP9ZYAoCAnT4hgKAsuZJrmh89K2sncjRpkq0jjbgPzYt6aa/Hf1jYZFHt/1KCZQJmS3PqKaJYCYO9xvHUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=529YTXCdR22camYvgO6nlwKTWoB5S15oD7DvCPTVWQw=;
 b=LesOBhUX3+1AL3S5B2d2FzrwXqvTT7PXzF/2rjtCshjW6PjrAueAgiNnDKZd+U10eWaPK4+vcp9uClnyIXTKHpSaFh0E6O3LpRAvxW3u3+Yc/3uBsdvoSPH2LlIPMJ4xv0YD40zaiGcy5zvzNqzGw/MG/613LfIyjaohhKTyy6yhKCmuqeIml7hCLm2acqym0fpraioxVOAanU0EmIq8ujvUwL6TWMrYK6GD8Zfh2JMj6DXg567SpKxGJjQpCbk9xANYmRIwUfqoPkGrIr73JVedrwEgu82A6m6I3+Pul9tTBnKE9tjIPs6N/FATNuNpnA1OrneVD16GphZSJY4fBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB9748.namprd11.prod.outlook.com (2603:10b6:510:3a2::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 03:26:49 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 03:26:49 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <tilak.tirumalesh.tangudu@intel.com>,
 <gustavo.sousa@intel.com>, <matthew.s.atwood@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v2 2/3] lib/xe/xe_spin: Use MI_SEMAPHORE_WAIT_64 when
 needed
Date: Wed,  2 Dec 2026 22:26:39 -0500
Message-ID: <20261203032636.1383656-7-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203032636.1383656-5-rodrigo.vivi@intel.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
 <20261203032636.1383656-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY1P220CA0033.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:4ba::8) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB9748:EE_
X-MS-Office365-Filtering-Correlation-Id: 87127bfa-eaef-4f0e-7a65-08df50ed446d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: Cj8W8no7VxFgPoxCf7fMElhJ0/aZsOjHA8OH88QtIeA4pEhecP+qHsRuk4HcTK84xinomKFxzBtKhRK0Nh31zkzHfeYDNSy059Y1OnAOWiseAUV1WBgyXCRa7tOyggBvBEVLOnEHd+vfIbqFbmQYZZNvwRUd/RGDegucrk3rNb/vmCnk/NXOc5Fj5rUVXiTPlrGuJpZs0peBEQouNP3rgkhvuBcpfPZHPodM7vHFshYfEdoZO9PCVDWKmQ5ctC88Rm5NDZ47cP9UGYqmV3zsmH0pWkBGJT4ybEkeq/fW1q70vVeeTDQ5cyTwOu+aYMSOn+PD+ozY1sDh+rfF29or3bquAc8VMhYpeARdbNSv4uKwvF4CL7Pb7pC7UI5ElVTtFF52RWgr9zQMqDR/mqLOsOQTxuvPMB7XNK5Q++JQq/TRgFywVZKqhgh9IyMAQABf1CRMRANUq3sXZplsQ1weEtPxYLEKExeDuiYF7G6wzO02NDWbunVHAvQhXQypwMY0TX/8FdzW5qZr3H+oaoreQiDcWcjetxpSjDgKJZYdaQyr23XfxJSgZiTJAu4Zlqaj2xJzW/AwA3L0PV+4gugLIMXf1GtOveGqDLgS/sL00QPWHzIQn7UIQfCTtwNZgu/SPqsogHZ5UtLEq+McJZh3S0b1N7bQ510VyL1PyxdvfPY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GW16K1s+O/0NIt0Y4aQ7OlTVXFpjmjJDR6DYeDH33WvQEP8qHczZB7FMl9bW?=
 =?us-ascii?Q?xAEh71KaTlQXFXeK98gs+rmmtq+RLdxOpIqaWjd5Uxk6uS4CzUGFv9v8S8Wr?=
 =?us-ascii?Q?OKbfzjV7wWRL6aynHDtHzK3J90yc4Rv6N0R+mukQAi02dtIZ80Ilck+T+cDH?=
 =?us-ascii?Q?Wicuq81S0+6UA/BDnQu8tv7HdBqZd7oGBqVfC0HViT9RfKhRencB+cO9bZ0j?=
 =?us-ascii?Q?uWQ6nBDn4KCQlz8nZnAq7Xwu3oItW7+Ndzc5dxGzT7wXU4jKQb+QeJnl/odW?=
 =?us-ascii?Q?BuhUAanCtqQ4xdBCCyD/nfIHoSoA+WxFiFxxqzltIYyrADaPV/no9PE9HKSn?=
 =?us-ascii?Q?LxwBM9kGM4iZzJsFYMz56I6B47fFldI10mQQz/pcUZQgK//dfDc10mncwXem?=
 =?us-ascii?Q?hs2P1vSwxRAnMD1+jJjhp1CrXBrx2qb31WflY3ilbmeCqLek0yQWMc4v9Zbd?=
 =?us-ascii?Q?t3cTNS+eOdsCEXaGmX0p29y7efS6zNbCXp0g7MJQkALc4JlI/sMFg5dT4GAX?=
 =?us-ascii?Q?BR2EooKicS+XVmxuSFzdMCUJrF9+cYTbMxEeFG+XG2QzsxKD4Kpk2UxoYcw7?=
 =?us-ascii?Q?Rx+flsF2H265SfMEr24orC1o/fgGgga3ULVJzyq9qSfW8C//wGl2CJGEw3WJ?=
 =?us-ascii?Q?NxMVKnO9ePYiz/193SDMv/Pa35lD8cvQKPOK4ZB+kDtWFil2yvG5rGoJ8Vbe?=
 =?us-ascii?Q?1tDIxoYqZ10wT4lIg25HLEc3U8V4dFC1ZUJsbP3cPRDcEqxWcEqQbpzKmx1z?=
 =?us-ascii?Q?7JjHVSt4subgiP/lmCTZILJjRfee0TB9hzS8LLK66k3B3KglXxF2LZpPrj+N?=
 =?us-ascii?Q?yoiQP7mBj658vX4RCHJMXaHyN2EOg/yaMJMiMGjgyOdpdHxFNLMAyZrVdXbD?=
 =?us-ascii?Q?Wqld8FkZ8jCk9kHPhq61j7KBFRSWoUqo+rEXYs1EpdPLhSsKxWjV5AH9awm8?=
 =?us-ascii?Q?nnbfSWlH2exCugrn4vtvuCsnwyM2tVGQcuet/Rnex/DN9Yfg70z5qFjsyDcM?=
 =?us-ascii?Q?8bs2oazfto3P7eQyNEQzbVX5CRZHEvwbvQOf4DBU0X6AiyU8WnvwjzARRUDC?=
 =?us-ascii?Q?um0fXtcVsGwtsTsdING4WttavypDioo7qK4y+S+7b6BYg1sHI6kkY4vLuSUh?=
 =?us-ascii?Q?eaXIlpcxpKPxu0EC3/xp10l/zTwI7KksC4W8INe+pMT+euszwQ1dBzAgAVjT?=
 =?us-ascii?Q?MJfJHccTngFVSMIiAOapK76ozQHCHySNsBxghMavEnw8m/ddaosuWGE3e3yC?=
 =?us-ascii?Q?RKlplLuCyaW+Ranl5NP+7hapjjVCpzgVp+pOIh50kHqM+fzoRMJilRMWLuXW?=
 =?us-ascii?Q?8Y47X4bxlPsIlg1hSHYExXoyxczu8lRhECNxD6Pkov6HAQ5hxOawWiJRbyFj?=
 =?us-ascii?Q?ajZ1ja4P3L4dD+GTPySIB3Io4dZWFxpWopZTBpz7F449WzUBvBiXnHBau4HG?=
 =?us-ascii?Q?D0kdnfL00Mf5yXhlVqfrf08YYV+4kweNZkZ0FJouEoTaMI6cNp5Eq90w5b2q?=
 =?us-ascii?Q?4W55+8fkeX2gmQcADXCu1TgUhC5sBrguPfOD30kMk/vlH9NuhPhY1JzGVAdQ?=
 =?us-ascii?Q?hIH2IKCkggRGNvLUd5vipRZswTzdMk+r3q2r2dYecCmgvwIKIyPUll9BtUGn?=
 =?us-ascii?Q?3w4ZITQxk27r7uXqqiKW+oACHlSTQLi9zDz36QAQRpjIs/yUcp4sccAmYj/A?=
 =?us-ascii?Q?3IuGsw8jSxXuRK8DtXde7bRMI7mtKAsNpc8rZBcBHMmvTDYaPc3m6VLy0IUj?=
 =?us-ascii?Q?wg+qsPO7rg=3D=3D?=
X-Exchange-RoutingPolicyChecked: h4myzCRr27H9rm4cwmZbHyT/pkMav6+Z8VRVmD25AXRQJTDoDQH3YZWBeLuh15JC7kiYXabreets04OYdsvqqrODxz9Vf9B2s7WQL8chkaBz89OhslIA1C7yGxXhza2D2aWZq09hcvWb21h3XxMSC6Dz21W65ebrlldVm1vOoUSfNrBD3Qf2aqvDocVtrQJWTlcov8mqFrlG9wY/jWzcLQyG72ppZ9KI5hYigvxCFHr+BJeyoFkXwZVNMyixFnO+6W7UEg2QlyLqmngvpoZ2jCTk04P8kOhuj17Zb1xHftk9SOLeB1GJUzV7Z46roZkvhXhJjxDrxN02u10sCeFbOA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 87127bfa-eaef-4f0e-7a65-08df50ed446d
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:26:49.7545 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2zdcHQiu/8OC05iKBnwR4ZAo+Bwp4cmJLCYX/p0vrmDpyhPKmZ2iryYC9bySkPd1pFTg698VSbUoOx/dmJ9ikw==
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

v2 (Rodrigo+LLM):
 - Set the fd after xe_legacy reopens it with CLOSE_FD (Copilot).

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
index b7054756c..e9fde2b6e 100644
--- a/lib/xe/xe_legacy.c
+++ b/lib/xe/xe_legacy.c
@@ -87,6 +87,7 @@ xe_legacy_test_mode(int fd, struct drm_xe_engine_class_instance *eci,
 
 	if (flags & CLOSE_FD)
 		fd = drm_open_driver(DRIVER_XE);
+	spin_opts.fd = fd;
 
 	vm = xe_vm_create(fd, 0, 0);
 	bo_size = sizeof(*data) * (n_execs + extra_execs);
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

