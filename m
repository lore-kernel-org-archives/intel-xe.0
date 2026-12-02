Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EE1606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 22:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iGX/FQ7x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 140F01125BF;
	Wed,  2 Dec 2026 22:39:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 374971125BB;
 Wed,  2 Dec 2026 22:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796251145; x=1827787145;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=dbm7Fx5yoEjBnKtKiqVYuZEIFCAwPYa4qxG8lmz2osg=;
 b=iGX/FQ7xsUsNngvLT0tlyMRsRFiaMUzbkp2ywrI+m98T1us3V4C611WJ
 OHJIiR3ndBzcdVoDin8DqMRVYB/CsnBPl1bHwdDqC+ePQQRRUJ8QS7aiv
 RqAL65WRG8QmHhd1dyZ91bP5ua1Y+LrVPO558nowpirxDd88f6oAF0AWH
 sfN8lLwBHTUKKoXS60DAzEbeiOVZhy/mV1ck7fM3eXFfw3sBYEgFeSNon
 PE4nASWnTUOu2m+DQ6KQFh1ihpkMVBishFW4ehKRzE2h8fsBEhxqW3P7J
 Fkew6yZQGcM9rjNd41oGDaFJQ3eEJ+DLrT8omha47D1CnuLagD6yH+Q00 w==;
X-CSE-ConnectionGUID: edzPJ8HsR96zGOYkcmlp2w==
X-CSE-MsgGUID: isvULJ5bRqmG1OYHmwh6Iw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5160201"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5160201"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:39:05 -0800
X-CSE-ConnectionGUID: u4oTEf9wRY6gkesBHeQuhg==
X-CSE-MsgGUID: rUfKaekSTJ6Aoxef98Yq9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13471749"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:39:05 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:39:04 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 14:39:04 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.3) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:39:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZLEGd9v8hp9VykqcnUoXnHWo4FUHmc0VZO5v0GiMzPDTBtJXbsYrgeqYpZOnizPqMtj6irckmDplXxQ/CMvJW0wl/22UN39wLb2RacNWqgPvtIIqroZ5vCt3dXNlUXHURmhpzIbPmz1KK50f1JQJ+BuAFX+CiDTCnADuQcfXIgV5yMuGRnTYXcN5+qHREXrEOWi0hByLakgmFahPs3IIML3vpPZFCsVIuiKhVzG/tT9zK2XB+TJGJwMFfMDDzmJIQ1t2KauYrvoFV40rVQ6fkkt8G3eG7id9bXl2H9ngOko14Q0pw3CEYCGotWpwbj1VDcIiyiJVcMXdZquG9pQE0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dbm7Fx5yoEjBnKtKiqVYuZEIFCAwPYa4qxG8lmz2osg=;
 b=Z5lbaQZ94a0VFR+Ie2q+GlaMjNmTaSe3eHwmgjzPclWqnlEFYHBnbkQ70a8D2fV+IWLFUV1y+qi/KVm9wFRZndKGHljxjSy0hZoU7mvVxYQ+bG3JwmVd8E44xTDOwigaVjzySc8+oq+bvJxVIlB2Pqy9GZgYdfZwUdezn2IIhYhWFs2rK6Oua4p+oBv+a/B8zg8/HdnMCKnL0+XmrcLm6kNKY422Kunbc8YXPobyMY90IhniIOSjJEUX0fOyOhMTGaYZo/bTgSRv0MK60eepB4xk1SAjOHYaxUpSpf3kJnnCaSNFyM61dmox/UJdTo0BTUr/h7lJOu+6IYtOPArBuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB8393.namprd11.prod.outlook.com (2603:10b6:806:373::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:39:01 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:39:01 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <tilak.tirumalesh.tangudu@intel.com>,
 <gustavo.sousa@intel.com>, <matthew.s.atwood@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t 0/3] Use MI_SEMAPHORE_WAIT_64 on Xe3p
Date: Wed,  2 Dec 2026 17:38:57 -0500
Message-ID: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0034.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::9) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB8393:EE_
X-MS-Office365-Filtering-Correlation-Id: 348449c2-3ed9-46f1-9845-08df50c50fcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|260925021911599003|10067099003|56012099006|260925021311599003|260925022911599003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261009223027099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: xByKZFfKKRTMLPBwTpnGUJsoJ3bijHRkXGSPNmN1h/2grFgl2kR1xnLGp61MiMYA6ZLYrhgKCm7M6huF8mmvP/84aT3dMRjVS5ACYr9F06C8HzQNQjhXVBFz1Y960gi8cGLIfDvrLwdVe4unUxeC2M82aq12Paaif8kvNNFBRIssCNve4LFMY69KM/Ml7g+PSrmLRj8Ui9B4vePOCb0EmeDP+AvEzWboTeXuJeMKeEB1LqLVncteUL3sLDc7vVlZeLQpDsJ6Ci1AOmziKH6t5Rh2S24oge3vIXY7HF3hAFacBG4TcsmjSBzqWbuMzlGOS+byDtwwMyS0jktT2Ur7tZOTAH6WUTZh+vr7clZsDRbV0vzUjPFwIg/yA91vJTDsvHGQ3/2PVkFHX1GVxzMGS+mbgu/zlzB0aSb/GkMA6FE4dUV3CtbBXOBp1uJ6OeDvp//rzWwht80oJWLqx6rrMIHlAl/ZTKTUGSXxPfBrt7uQeOOggnZHr9m69P6JA+/pXjieYAd7ce+6Bc/0BcARSJihs8I+KvV0jx5Wwc79xJTPMELR0vSi5Vl2h1CNkBvGE3JmLfwvYNApMs/W2f4NBcuWwl+iG2hnHeU0wAsK9rGQKPAiR1eXFKu16iD+X/eK
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(260925021911599003)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3kZPBFiyf667Trcb8ZLnm6BnYj5bZ3lCaSLxwsrekctC2cWw7GsfZ4d+qgf8?=
 =?us-ascii?Q?eDlaeqdHkfDAlJvLHOhkN7wcOWIqtxKqD53Q/+CNxICnSqxml+ZZv3w2+65k?=
 =?us-ascii?Q?k7S8Z0lkWu34Lmd6spkk08iCR3ZINMLIDFc63DT2XNbk1/9WwVHA3zAvmrlZ?=
 =?us-ascii?Q?Fng8fHNrMGUq/UbVAaVJaz05KyHSQvhj+WOqCXm8wcxjdQ1xaRj5fvdqU8f/?=
 =?us-ascii?Q?81pP3MHOnGH1L+OcEXpkoIo+KCxmvTPL0cBbnVor/TvLca5iJy8A2N0udOic?=
 =?us-ascii?Q?S3Y2XVyCSz56l1CJZu9dTY0c2tpeL5ceqifnsZfI79woptsfGPnQJvVChhsG?=
 =?us-ascii?Q?NHxHa9lgur8PdpAexLNgxA4pZZvXAXPCJIB5Fu82ecFXmOCRzM+mBtf83/p/?=
 =?us-ascii?Q?lu9R16mn4v3RtaflhBztxA9A9pq2S2PRDJ99vPQdNXAjmyvYm2/cQBYWfvdQ?=
 =?us-ascii?Q?Fdt5rZ07h+A2DFBJ30kQD16Pv8ArXMtPfG48b18d8adfMgD4osXSY8Lv5BlB?=
 =?us-ascii?Q?XUpvZU5bkiCrYK9ZZ+2cSsKWPsWOtWING/FA0dxJtdLjY89wvJq12Ku36DIS?=
 =?us-ascii?Q?pw5+04KwKCl48rgU5lDZdpqLQ88oREw/JwuM2E3GMpnB9xCuDjqzwarCju1I?=
 =?us-ascii?Q?dQ3wNtt2+bGYN9zsOqyYOpDjLuHamzPeD0uRJA2VnL5bwiJnICSM/R5BsEf/?=
 =?us-ascii?Q?4UoTIwbmYvw38qrAk7EoRQ9RIX/DVCV0YQw9fQIIZYfB4pqoCqjmNpTZjJMA?=
 =?us-ascii?Q?//Di/HyxnTb88Mv66ZMz3vq8lLfVc8lQw+mA7My6VkuzWZyinlk2cgX5nTON?=
 =?us-ascii?Q?XQetaI6O2UxZzjwfa7v1uExj5aTMAtOn+/Abiu3/017otJDOsTvWOMwnqjXD?=
 =?us-ascii?Q?2XPwA2RqZqkuKV12QjcQLNt6iddVXSEqpFeeLHxKdgqxrcqPN6bnDxUS2ThI?=
 =?us-ascii?Q?YRCAZU574D28fnKLOYb+mGTegNSd7nipAPOdE+uxSjUVIy7ClPObhX9CZJem?=
 =?us-ascii?Q?KG44FTVv7Iu21JDHWJqOF73TtOJmAeDY2wVYJTN93Ug44jzDQ7bKToThVJrk?=
 =?us-ascii?Q?8kE+pfoJQRlXsmUI9opW4c+qERsECoGnrWU+t2eDDVTWaJxSPWdD/gRHRvqE?=
 =?us-ascii?Q?/5TlQfg03Xv0/ODqYWWoVWGHwYZk3Fq2LGOedILBdTfgGpqD86ntYVeTPqyI?=
 =?us-ascii?Q?LSFwtWNm34m5euncJZ1pMmzRmwqYuO5jvNeL5WJ1vErrgpWwqg+91xWuIQ7U?=
 =?us-ascii?Q?aITieK81WiUfLyww/h+wPmMMkUZTI9oGpHYzPlJzhi/vuGWZ3v/+DhNLqwP9?=
 =?us-ascii?Q?f9bxBscLn1Ou+LUH0Li1lr3X2zncy8ruLraCpmbvqpSGMfmmMrojQM09Bl5K?=
 =?us-ascii?Q?vQ0fCS6tnbkMbT8zOsKl1miAwzpMqwc0flGpU8gfy3CaJx0zNAzKHRfrKg0Y?=
 =?us-ascii?Q?XEPtOw/SmmxwuBqKNSTtMFwJWvNV9PALhVEGThZrzc3kJVu+aj8biUKFzDBv?=
 =?us-ascii?Q?fQXPC9wKVCdbQ6jeqXo+7DRFr5Ytyf8osKIkh35hwvIJjs/V/LEbPxMh3JRa?=
 =?us-ascii?Q?VkzkwFaa9Od3vzE/wGZB3s57bi/emfqGz7JeTdW+2tGU7sT8/T7WzuEiPQ3s?=
 =?us-ascii?Q?cgaNzAvMVrtF/6X02IkBPzAACbgi/wyhr2v0DGObQE6NO/SmrWafnWfYZlBJ?=
 =?us-ascii?Q?sWpE6fXu5Wk7MCZUezTMZ1xztTzfYo0Ng4szASGx142pAlAlErwW3eThATQR?=
 =?us-ascii?Q?M+hVmITURQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: RKm0rp0bOr0DcA6NRIg93/mmbXPOHwPCk8koBgVoyCl+l7pAmdwDYCdqOAPFYfSNfdHex7mQ2euQZo+JPleqnWMbowgq8bC7JEfP1ej5Z9/Ep2cNJduygVYeQkdH4AAAlyWu+eBJrqcUp/2J4l8V49lJ1bXBkO10BewdYtEubZfHW8G9JtXeYuINKfdc8Ahd+8Zfcp0XksWBGTBeaKhc9cGuLaVxPuug6uh4X0fp3RtspxEw1E/sq0i2EuBN+/tgx3MJuc3CQOWmA0+oAsmU8VgT5Ekb5BF1tqcN9nUAW4XJQlBctedUd+dvJXF2FIT3Icdki++M+2QMiEDWXcGNNw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 348449c2-3ed9-46f1-9845-08df50c50fcb
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:39:01.5753 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xm4D+rYO9iNfT2rRZH3YgXzW8cWhjFh9ZnNOvkiQagryVUfLU0WM95Fb6Kx6QZ1xRpWlR2pcJUeLFw4qhSjxPQ==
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wa_16029281913: the kernel and the UMDs use MI_SEMAPHORE_WAIT_64
instead of MI_SEMAPHORE_WAIT on Xe3p_LPG from B0, and the two can't be
mixed on the same device. IGT still emits the legacy command in the xe
spinner and in xe_pat.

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

