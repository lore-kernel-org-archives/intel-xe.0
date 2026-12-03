Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F9D606A681
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 03:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=APxw6US6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1125210E083;
	Thu,  3 Dec 2026 03:27:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4723610E083;
 Thu,  3 Dec 2026 03:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796268414; x=1827804414;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=S+St3avYWF09c//JZ/DlA1oO6nqxphNGjIFleknmFic=;
 b=APxw6US6DScziXMpImLeWumc0Q+XnCoIJtadoSq20BGOb9aaNB0sC3Xu
 qzcpIumVx02vx+8L4sQh+o3Xvh58BdkEr2GrMlrUkP8XdfuCIIEmKrNQB
 u7bm6NezLJpiH/Tan+VJL+AZkazUd5ByRZOyhykkch57de+YACjznsier
 vx67gLCXs0q6ybven/0uKQ5BmnQBS+aKbIEUzzz6/1N5rx19vuk8vDwPe
 hX/o0iHWb2Da0vqMfc5zYtyR7Efb+la9jwh8toUNv6AOS1x9hNV/Kn1vz
 EP27iOG10VtZ5uODvSGzh9iU0m5U3DNQG5uG1Vnc08OcPKHvJN2kATj1a Q==;
X-CSE-ConnectionGUID: +/NiYwDITnySmFO4VKh+rA==
X-CSE-MsgGUID: dtWfmlPeS6m6+A5VEII1sw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5315893"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5315893"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:26:53 -0800
X-CSE-ConnectionGUID: ag7eJ9dRSbCh/lN8SlhJxg==
X-CSE-MsgGUID: z9+VtAj0SmSaaQmT22SIjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15675682"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:26:53 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:26:52 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:26:52 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.1) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:26:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tZDG84KJ/dJzauD/l0Qa/nyEKt6KOEPBZTD2WDy6N6pbtm5jBMauRgEFaxBlwo2mV+CLNxzj2IiWAXGCoucuEyZDk49Tk6veGt7I1jrxWZctkY31xwYiVuSdaTKgNikUMku8NVZVwA45Oki40gDiZO1gMW+wxlJ7IwfWmlc+WHTat30kiTV4l21b6/ZnoNfFJCeeW5Z3yEQasq9YM+joU2k9eTbrDo3jbDVNqBXKXvwKIpWCf5gYcBPoWtgJ5PIVYC9Ugv5wVLq05fFVwbc+9tRdACB3dpfm239vp93kMulCCMSj/l//YyWQY/58eJRXWXDsi8VJXPrnsIgwqvsUzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S+St3avYWF09c//JZ/DlA1oO6nqxphNGjIFleknmFic=;
 b=k1CqY2QwJdXmrPEkBH2wCwOrypSvYWxz70U2WmCHiKbEyteXYylkLlHqY/0B9I5M0U7IDaK6kGmc5y71rMCm5315EIziKwf8hBu2WeDyDSQI4pE5kzajaRoV9a3jEgxXw3YL+2Z+WXrCECMPhW2Iau/WDOK2NbDW8uuAoSUv+D2lvYWsi4GGMwt9YaxcesLW5IFPiynzba9NA+R9jNx+SzN0+fNx5wrYWx8IrCVKxbMQAUJ56+ko0+xxFtwD/RyRCq716vlXPV+jpVytA7JZj0RRHwD1FSZcWITHVJGZ+WWmnypRvPQA2tad8/WIhKwm+HlW59/LcjqHda4Bf07NMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB9748.namprd11.prod.outlook.com (2603:10b6:510:3a2::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 03:26:45 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 03:26:44 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <tilak.tirumalesh.tangudu@intel.com>,
 <gustavo.sousa@intel.com>, <matthew.s.atwood@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v2 0/3] Use MI_SEMAPHORE_WAIT_64 on Xe3p
Date: Wed,  2 Dec 2026 22:26:37 -0500
Message-ID: <20261203032636.1383656-5-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR04CA0012.namprd04.prod.outlook.com
 (2603:10b6:a03:217::17) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB9748:EE_
X-MS-Office365-Filtering-Correlation-Id: e6d27ab6-f6f9-40d4-76b5-08df50ed416c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|10067099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: a2qvTbObo75xNco+DOs1ZcnTGlCGF2jD37ltdd8SdIjtXP2uWZnio0nJwtAZFvnTW1uavO9xHLmc9DHfkOHa8S7N3kV/EvA6PpAmV57u+JFU9CtF8bczZHkHZfBk3vue3KMIu6+0SFvJ0SD7PEV+lfVSXY3iDWgeBcKp6L+RXNlJbjYM6P7aYZAFZf+bvDGyvAXi7vVolyChuRQm+mVW4hQtWpPAVMvZcAVE2XbovXV7XKrCGFxkmjdG/ulC0FlzKZo/YqF/mR5kOfbP4KZ7EW9IKXqGn+n1uvRktd1xyil92kUEFzxv6b+SNSwCJBJYt6zdO2iVOHVLwAoEzeYU1o5ziwoo00QhL7r375AgFAm1Iz9NMKkWPOPNYfIhW8u87u1q3/ldt/6mVpaFPPqV2JVpQI+fsaHhFVzyEg2cavfYIPEU5xy2C3JFTyPqMyvMpYCd4ex77MYS/EVrOUuNUgVGx91ih8zK+PQ+Ap0+L/OwL2CtCrYDLjCzwyEiv1c72CnJELv+CMBATYXLE1WLqqsxOAOVmUX0bLG4WUcRDOz8vDGbsYmUnK8sY3xHiVzrA7GtkO3rs3KcF4NaTKBe0kuZL8WnyavHE3xvfN6xhSs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6Cc9BNRN631Mj8P2iBdV0v4OXb/PouGKk+gbzKU62EkSOg6l+VKlZyJbTDDU?=
 =?us-ascii?Q?g0++ETMrgq6/MsNXHBLVdah7yTQCEJEPOaDCSN7tUqXRmLkgnZq2azbB3oa6?=
 =?us-ascii?Q?q+iO7e/hoHDD7fkLDftGE/ZL3f/jv/88mOEbwWY9WAxA2UEhYGRn3u25su+f?=
 =?us-ascii?Q?PPg8fQTbddw1tbMH1o9o4fruPAYC7/aYKELpfv8VquXTdL+OEUFfErAd11xB?=
 =?us-ascii?Q?lTSnPKX3k5mbCrkay2SiYVhHuX02FU99vU8hmVfNKocPfqqssrQwwWR521nj?=
 =?us-ascii?Q?aCGgJwmiJ2f6Hyc740EtL3T2LpCo7wxihKd2pBFxEb+tWEhlrnPF6mlnKO+w?=
 =?us-ascii?Q?QFZ3n700yRGDAjqVTtlCxKtb6hR49hKUFj4NrL8NfMKPm7Y0JpY01NBbx0fL?=
 =?us-ascii?Q?oNqyMbIMdczwKBhJ//x2WzMI+vsJSHf9Eo/uUa8+BBGtAbisOvk9KB+syYRZ?=
 =?us-ascii?Q?Yj2UCWi7BuGN+qNpO+CtQx/6uGO53IgHns8mkmZV31t5uUbbokipRBC0vNF6?=
 =?us-ascii?Q?8hZddYMJF5wXoDqBRzW4kVGGM6UIjBUXiKGqn97O6d92v9G2cTBHwuyOctV3?=
 =?us-ascii?Q?zFjFdrx6pemAFc+b1loRbw65dABEpqhR+Es0gVaj0rNZ9bEXXlkJ+Ca95uNf?=
 =?us-ascii?Q?F19vwWRndb7wUseuA/UXvuE8Gg76hQy4RCre9vMwLaDyNaHoua98te7BTj0D?=
 =?us-ascii?Q?fgH7XolMs4BPCkowwnGhUHnyZ5HC1DLzqf5IJkiVF6Fy2tAJs4P9tXJpenO+?=
 =?us-ascii?Q?cgtIPzzRif2QdmScK0nI27tNkbunweoZR/ij9xt/Dsy21FOGz2GQ7TEAKPcp?=
 =?us-ascii?Q?aLwbq4BrDjFl2ZYuq/yacFzH3b534jV0Vsn9bZSBN5q9vNiNMK7XS8VUVeV4?=
 =?us-ascii?Q?gZOpRoO088Q802yxSjQFu3eLrsLewYJmw5dMqI0FOPAuLyT7ICllKQ1P9aij?=
 =?us-ascii?Q?0FU/KWZsQQ8F/whyPKfGDIz5Gr4HZQ8Ml2EO2IlxP1woxlbDpUXX0LuCQZF/?=
 =?us-ascii?Q?aKHM9h8JRZyfHC597diNBq8xg1x0LrVZROxEVr9MKpMqee+a87XhNjpRZ4p/?=
 =?us-ascii?Q?A6QSizBwjuo8VLLwfx7qpcACjKU+oNFhcGtE3UNxyFRkx/YF3asfznhFNuTi?=
 =?us-ascii?Q?o692uRnguzfnu4daBQcXZ/tI1TAHu7PKLgTq07PSCjwMLsPzSGsfyMSDV4Go?=
 =?us-ascii?Q?nmWRaI45KcD6n5ENg0/3H1iJHfR/9sp7kmeWyKCMeH9V70OECdcXLL3Ewynp?=
 =?us-ascii?Q?LCV//P7eK6+CMY1gRWaODwzrRjnEdsDlKLWb7UJMtd9iaiDj5JQ9fJzP/6is?=
 =?us-ascii?Q?Tbg88utkqVJOB2RfZQlm2KNmDTJrvvEJO787R6c0mh8zFU0Nt+px9LanitzT?=
 =?us-ascii?Q?S+xM2OL4qYQPTymSPmtHRxlg8hrjxTaC9aR/xkvJMI8MPulS8ZQF4Jr3lnbp?=
 =?us-ascii?Q?Wz2t9RKFtqmarXplCzuagpPPC9gOFx6S3EK/my6uveW3+2uximgOWoDAsT4x?=
 =?us-ascii?Q?YQXjccj1Vw80bb4GBntDzoKRZ+CjjJuRa54HI/ZKhrAH2ScepYSUtzhMsSa6?=
 =?us-ascii?Q?O0wLSA8K91fHLmAGd3nSrfZ/Dnwxu5aVT0nljr8l3aoMIr2RxVMCWvXW/pm/?=
 =?us-ascii?Q?RdEDVSgvyYQ3mLtKeQC8TPD+4SnUOSpDuojtkriKsDwhMSQK+jNaJfSuafg1?=
 =?us-ascii?Q?lHUH8tdq9kBKlU0DHDQ//bomcfyzDjSHK0JUsuMoRg7pGQwv5bOZ7WI0Q0aS?=
 =?us-ascii?Q?wx4o6N49Ug=3D=3D?=
X-Exchange-RoutingPolicyChecked: oe5F4Yp0wCNY6vHfcvsW3aX0kOakCah03OwESUl0MrcoKw17vrebd4oNfURMy3U1skyox69i/7EOs8uJ02QE3QLGEIG+JSsik5kqetFo7nmberc1kS9p4XnufIVTquambe94eNZxVrOYGsuaexfCb8Ta07rmwO1SG9tjmFP+wyhQUk1Kk9MchQTVKxclMxAVJhGU9LMgvorSSccji7g6NNMBNsTHCG/8LFa2iD9GKpJol4juvobMe2Ah6VUSTFOF5qvln6MI6i6lCV08Y0DRElJmbqXuXjjeGjIojXBwwK4SugeQIVkJjdc3d4/09lMn3Lws42PxSxzEM/M7tSNoZQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: e6d27ab6-f6f9-40d4-76b5-08df50ed416c
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:26:44.7182 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U9YlMRITBq+zkDVp/Ya/3c9Es/1CH7sE6iaGYJ0SR6iubDrT2mB0fyRvBzy7fi2Qt5oeJOJAmubF8wIcXQXOHw==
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wa_16029281913: the kernel and the UMDs use MI_SEMAPHORE_WAIT_64
instead of MI_SEMAPHORE_WAIT on Xe3p_LPG from B0, when the media GT is
Xe3p_LPM from B0 or Xe3p_HPM. The two can't be mixed on the same device.
IGT still emits the legacy command in the xe spinner and in xe_pat.

Kernel side:
https://lore.kernel.org/intel-xe/20261126090445.1220148-1-tilak.tirumalesh.tangudu@intel.com/

There is no uAPI for it, so IGT follows the same rule as the kernel,
based on the GMD_ID versions from the GT list query.

On other platforms the batches are the same as before, dword by dword.

Tested:
- NVL-P B0 (35.10 rev 4), drm-tip with the kernel series above: the
  spinner, xe_pat false-sharing, xe_exec_reset long-spin, multi-queue
  and render-stress subtests pass. xe_exec_mix_modes
  exec-multi-queue-spinner-interrupted-lr hangs with and without this
  series.
- BMG: same results as before, and xe-fast-feedback passes.

v2:
- Check for B0 on Xe3p_LPM too, as the kernel does (Tilak).
- Set the spinner fd after xe_legacy reopens it with CLOSE_FD.

sorry for the fast re-spin :(

Thanks,
Rodrigo.

Rodrigo Vivi (3):
  lib/xe: Add helpers for MI_SEMAPHORE_WAIT_64
  lib/xe/xe_spin: Use MI_SEMAPHORE_WAIT_64 when needed
  tests/intel/xe_pat: Use MI_SEMAPHORE_WAIT_64 when needed

 benchmarks/gem_wsim.c             |  2 ++
 include/intel_gpu_commands.h      |  4 +++
 lib/xe/xe_legacy.c                |  1 +
 lib/xe/xe_query.c                 | 41 ++++++++++++++++++++++++++++
 lib/xe/xe_query.h                 |  1 +
 lib/xe/xe_spin.c                  | 30 +++++++++++----------
 lib/xe/xe_spin.h                  |  3 +++
 lib/xe/xe_util.c                  | 44 +++++++++++++++++++++++++++++++
 lib/xe/xe_util.h                  |  3 +++
 tests/intel/xe_exec_mix_modes.c   |  2 +-
 tests/intel/xe_exec_multi_queue.c |  3 ++-
 tests/intel/xe_pat.c              |  8 ++----
 tests/intel/xe_render_copy.c      |  2 +-
 tests/intel/xe_spin_batch.c       |  4 +--
 tests/intel/xe_sriov_scheduling.c |  2 +-
 15 files changed, 124 insertions(+), 26 deletions(-)

-- 
2.56.0

