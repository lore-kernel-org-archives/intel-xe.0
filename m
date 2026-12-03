Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D6C8606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 03:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VeC2GW+W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E2EB10E72B;
	Thu,  3 Dec 2026 03:23:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5437E10E083;
 Thu,  3 Dec 2026 03:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796268196; x=1827804196;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=S4wpXM9OYMISyhp1UVzp+5w+Sjii1lEFGkXh4STm1nQ=;
 b=VeC2GW+Waii1ioLLW1cMoo5svLqC8vY7CDJ8XM8k2T9oLbSXoTByf1mJ
 CbD0kmpid4LrgNe2/taBSxorFZEivUdebycqfmIFoRGn2ztHgfFIYKbcY
 QnsCaVmLtPIQ1KvibZNgcJVttk4Yu2zrCHQgFg84Ou4yuzSJxCXJ8hhVH
 nQqFEXsQJELgpxQTxGqmQIz6Pyygd4OTIVGvK0jTPb7RK5GvVrBZVarKw
 cOhJbHA/YlDjIQD6Do87kt051v/MONQcWOfaR1Fr/xc+K7RXq+9Bi+T2T
 +8BBkRG1rG4TADODnKPFNUlfrMwAYuC10jXq9uSQkLCALaJKxPq0F25nH A==;
X-CSE-ConnectionGUID: azkRvfC7R726bbc65afFgg==
X-CSE-MsgGUID: TGWkUxYBRryvWQfK1sW1zw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5150617"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5150617"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:23:16 -0800
X-CSE-ConnectionGUID: CVsxJQVsRcq9UNGIqtaggQ==
X-CSE-MsgGUID: //YjKLipSSewXxe/WGUlaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13941982"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:23:16 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:23:15 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:23:15 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.13) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:23:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XZwu/zp2Cl0Wh8WeqywcSexsIHnB3uRf+lIhp+OCIEbnQzmHD+IJzW605N8eJcJB6y9jn2yNiPy3IUsc5dzvgO0EaKNouogxJZYKtgqky1IjzmHtwm4htxYuBWzVjubwmPadwoStdFhO1f3kRAdrZYQuiAAW5Eo5OHH4OIBPQyGo3tYFMK4YmqacpQG6/cISsparMWF+H/HJAkfpvB2Ui3wVsbYO/PkUBKAVN56tL3xq312xUHolFpwzbvSVFfBN/12xT6a4VCPSs6lFrRpGgExwdD4C7YsgsOGiHvNkFSJRryEepDtgb+ekljimHxesUZhiW1A0Sb7dtGVfAdU5UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S4wpXM9OYMISyhp1UVzp+5w+Sjii1lEFGkXh4STm1nQ=;
 b=Nko9Q3b6vv99gbV6osmnGSpv2Ol0JD8lzQaCu4rgbV3E7xON6ChcSKmC1tFKc7Dn6i3cgdEdwfjNXwT2DbU1zp513VslVIxtzPHJDSxYsDypXD6vtsAgwgzd5qxkpSHlIMjxI3WuovYDEIMFK7+4p4I0cNPQxtSxN3MPCxcRMyLZhDXCI0KfKEkhsLMNbxT8lbgUvMvKNKs8H7PnSVS7eaodb7/acok/u541Jjt0Uypc9JFgfaVh2bUMs59lYm6gh5TZCUVWbTwiY1zZEx/EIcTNOEfH0shScJJTrk5upj4IkGlz7qaNw3ab2AC/63P0Ji/NHRokrFZOvSU71y6Gmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB9748.namprd11.prod.outlook.com (2603:10b6:510:3a2::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 03:23:13 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 03:23:12 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <tilak.tirumalesh.tangudu@intel.com>,
 <gustavo.sousa@intel.com>, <matthew.s.atwood@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v2 0/3] Use MI_SEMAPHORE_WAIT_64 on Xe3p
Date: Wed,  2 Dec 2026 22:23:09 -0500
Message-ID: <20261203032308.1369878-5-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0104.namprd05.prod.outlook.com
 (2603:10b6:a03:334::19) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB9748:EE_
X-MS-Office365-Filtering-Correlation-Id: f104e766-431f-4371-e923-08df50ecc303
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|10067099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: ELgMv22QVZqS54yhHKmEgiDGCr2H9U43rZfjog2MB6SIPojwl/F4EOEZrfh3/F1SeVsuxY6w4vGuFNOdYV7pwMMOQCSUOSLoHOZn7tfjRxGhxaPi/Y75gYtV8o3WeQz1zpZ3u58lXVd69ExFJOKOAPfD88I6ClYSpEpkVHHG/7g0xqJjrlVnLhcdARedTx+yQ3AUaaL/FPF27Oa/nwOXwQQfrRdaeEabMEUmOhHr4jJDrFUDgPVy/XDwdR9YvnTC7dkvQe9yA+iowDspSR5mBY+S75Aiut3tA/nDDbBg/j0y5aqIngYVGE97Alvam9gMzHaJX4hEs8tZql225nMRBq8/i8HzFS3EA2T2NklsmJ9GcK689fWGZCH+9nWra3j1EXnerf/MrvXlayXVf+efTiDsb+Z9boPIRjwBxZrviJXgU/gV146bqjqFwr21b+0ChRIkw26PfSB2OkDoyuLGIWzRDV35H5G7POIF1brugXTHlDLq5NhEcaLWGGq8koSq8ZqbIC154GejEOwNbLdD/dzvHHA/GQRKELlS/O9jhcL84tZAjBtR6vj1z2VWwf0XYw/CWxPAwK2mheDW0lVMBWAhwIramgBBKgIZvHj6BdMU52/vdI1YvtsnD8O/TK5X
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rhWQqTGzbFq6rad3JsJeoH3XLwtjImo0C/2V3TBx8NFrOv1CdUn5fxQvH26b?=
 =?us-ascii?Q?CFoiwKFcjse4ntaxEMJuEkd4trKZxANjdW5KrTxAuFLHBz8v/GxiOgaMjkwa?=
 =?us-ascii?Q?wuy8qbcSZN1KMqb0ljKuHwLLDHClc35Ua3GroGXqsmHUDnn9yTNZajBuEwGD?=
 =?us-ascii?Q?sUZuw5xI3KwB6jPIJeSQRKPTmIdYhpWl1hnM2to7EoZ4hcVJEbh2DSpLYngG?=
 =?us-ascii?Q?wxWUoI8eF3Q9wL3srTJog7ct9+i8KO8ZChO7cIkKy9fEx8vQ0a8M/x7jA2/+?=
 =?us-ascii?Q?iV4PfAkorfC1PPZ59nU81aIxYcBfQjUbL7wC0v03mMY4YE6vo3VFcbataA40?=
 =?us-ascii?Q?sTLbpIDdiZyDX5Sj1EY9zpX8wK+G8qy8iJq3QA90URiNz2U44HvxZZu1zMx4?=
 =?us-ascii?Q?WgdJ8cWHV+mj5jSznjsUdnqqp8sbavkST2h6VZp5RbFboeSSMxXhi5zxChIB?=
 =?us-ascii?Q?MdLw246CWJbf4YwdCxbskUz35M5tOgwenYz/PgF70eZXiOmgO2gam7AdBuQC?=
 =?us-ascii?Q?b1YHoxGkmxtzlTxpB3sjZi85T7BgNGNG5DWHoTIsjHXsPWmKIk2pWo0RHkLQ?=
 =?us-ascii?Q?864ELid8Sr8uxekWNgh0pkQSgcy5q0U9B6lVyrYZUShVfDFpzPXRTrlmCQab?=
 =?us-ascii?Q?a4/k7iSQ+Sm101TOk6uKJoosSNlGtgTSRVIfQ1CdVX2ccPmX0tg9BZrBiHhg?=
 =?us-ascii?Q?moWBZe7uw21wfeRT6B29qM1pqBVY2dE1C2yqESMbBGVoiJUnrKjdO0BUjIDp?=
 =?us-ascii?Q?eYSbpps1vt1o2mgV/DTpgARM2yZ8xH7gdkexwTvkSJVmbrZl6vMqmDBJoATw?=
 =?us-ascii?Q?GEK9nr8V1FPsWt+aPxR9sAmMT3q//MI5ZRIKb1weYuwzvCq4viTSmzWIB1nq?=
 =?us-ascii?Q?da6g3z8T3WSDf1qa926Fs058HzS8zcFkpgQ27r4DmUCwgEARAkSDFW5ony2Y?=
 =?us-ascii?Q?hENXI9V3+qDbkV7cIJRg/4p1U4k7CWkTZDhuAa5ICsGgJXDjCmSeHilLcFwQ?=
 =?us-ascii?Q?aJHpjq8siS0RUZdWoYYQWaaFd3W0xp5Rvs5FcB37GX/+il43IbPMatGeWz5N?=
 =?us-ascii?Q?8Gube85QQJUuJeWVntvx9+RRhSVvVPBSWrb7lQZG4S7pyK9ng5GyrZXtwDjz?=
 =?us-ascii?Q?ligVYN3IoQZj0GPFyELOYE0ef0B4h43/4HpaWw1foBlGmkjrB/+4tNCgyT0r?=
 =?us-ascii?Q?aSbNR3c1Dh4HW0DYmqB5pE4yb68PXgkYth8mek7eFtOFjLZ/dAj9Wk8vCcXl?=
 =?us-ascii?Q?LK0qAoH/qEMzFLZ5I/OvYbUPQw7nX8mz2gIvIXB+EYnlSFRmQ0fBGUX2eAIQ?=
 =?us-ascii?Q?Pw65pdV/b8al2LJPhieea1GU1SHe/ucUwGMB7ktyD/ECmtObGHM0z9vXohci?=
 =?us-ascii?Q?w/FoCsXkkBX+hZPRgJcWOXN4sXkLyqjhmTs/c05aMQBTY9RMX+Mr8e4zpV3i?=
 =?us-ascii?Q?CX/g9WB/R2HoyOJMqgrE9Eo9kK2ZZIkwyyHStGvrEhc5Gy1hqCZIkaCZ6giy?=
 =?us-ascii?Q?ss5IJVBmhbSCn7o70cxcXNT06+ySSPdCWlGSp8cRwG+tquC82/PHbRnnqWFv?=
 =?us-ascii?Q?f/fu2bhtCrPk0RB0oK8TDy0VLWYaKpzbx0KLVdEg7efNDFyZkh6KKdloO1Q6?=
 =?us-ascii?Q?BiNZcfBwcUG/3W/h+vJ19ztK/F5h6BPM4Y85yAZ72v2FH8k0eICHo5vGLFb3?=
 =?us-ascii?Q?E+LIt5Z6Qdywjp5WjDCt+FekavpY7FXqmex+yhSF6dHei9qYJ/pLjV/h6Ahd?=
 =?us-ascii?Q?kTa3sAu3ug=3D=3D?=
X-Exchange-RoutingPolicyChecked: VOEZgseY2K7ezgEYhBtrK7o6nGFhXByQ/LzfDcWDgdbiVF6Hh4MGEXY1A7EUTkOlLGjFZp86mTSKNi2GUJ2Gqz8ex9+NepJp/BCzZxWvlB3MSETpggtWNNDdaiGRJhKsiUUgHCrTiXOdSmYB/XAWaIFwSKgGrScvCoZ/UN1YlF/THxbtABNobAtw/c/u0MFXKdNYpAHc+YOnOR6dyrjL81xpWjPML8isz8avKZVs1aLm1UVNoqoJWVMw5L0/coCMxK6wKtQ32rlNn9WL48sHKddNM86LC6U6FEgsfbVuMmL8tGp7oPuAlmXZm4s6aX1NiJ4cPbcdAyF/0iwwaMCMrw==
X-MS-Exchange-CrossTenant-Network-Message-Id: f104e766-431f-4371-e923-08df50ecc303
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:23:12.8410 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +1bJrvqxuuZeTfm3kt/Yj72HrCsFjJLCtDGWjuP+Xg/YG1JrP+xFguJrbFk4JeBbitOYEnUCoKD4vH19DpmXqw==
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

