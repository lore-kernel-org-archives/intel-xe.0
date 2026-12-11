Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB74606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 04:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eEx6KazU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 180E310E38D;
	Fri, 11 Dec 2026 04:21:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A683A10E38D
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 04:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796962868; x=1828498868;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=EcVrHE66KqviHyti3SJyjbvEgTWXr8yAAXNt0vNP9Kw=;
 b=eEx6KazUvE5ax1P/+gbE1yiGz55xZNRAp40qR47T+5qx9b8J7OWCcMFh
 utAUSDZy8AQym0zOouZoWMZZ76el9t4v9PQj/4LumZrT3smx7E58Okgh+
 tnvlOh4eLMqF1UZcsYA1ga4TFgmgZqyEX+4jjjSKi82a7KPHmlIWgbKkC
 3QLrPx1xFVfvTcIwJFxRwWTOVsi3zSxbf3vj2cFULGbKhgociHQ7at4KO
 O1ZiTeHNqJ+5CndVSLX8cSduGpDLUx3sJBRbRV3Gk3PWR2Ddw0nxzddvE
 WfxPjfs1+j1B6ZiIUYEEMPnyLgEN4PVZoKGZ+bRw64vD+P/S0SuRKVQ+K w==;
X-CSE-ConnectionGUID: zhRmM3FFTdmllL44ziabcg==
X-CSE-MsgGUID: DhPgQdXyT/6hRajtMjYEug==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="416870"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="416870"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 20:21:08 -0800
X-CSE-ConnectionGUID: ottlVWcbQse0d/vAmKZCsQ==
X-CSE-MsgGUID: Z4iIcQuuQxCbBCPyknzh+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15555112"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 20:21:07 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 20:21:06 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 20:21:06 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.16) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 20:21:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LGJwIx4D+DD2baeFocu1B3NS4/TH2qdrjeFbwJ16+9Lq5PbIpwu4n22ZLeZsKGqnZOwkehSzwZVSN/a3bb+dJmxz+PHHN8INtPVIfQ15ilOv/h+4E+CcDR3DICv9A4U6fBagqgXJqNEjai2WwI7QZp+M292g2ybaVJhASLuomwfv/i56EJfcDhfZuje1rehoTZJRypO1DxE0f+Bpvbnq/RN6b59ATxtUJCJAS9QQiEzriWj7goYZCjkDzC4cjghtSxu9HJCDBszy9R2OnKvcczMntyYpgkKtTPoWJ9nZbcf+sX15S02nFddW/L31FtJ9YGiqsL7YheV8Tv2oK5k7uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bgR2/NWISRmCHKYy1qHB6NlxjL++tYLYUzHlNuMh5TI=;
 b=bo8pVCo/SNmFeRDvCAEKNjR/bUr291AMAfDIHfugqHayTlP3mdkp9i9se4eh1BapPhzXxoWSWF3k8GlZjukslG9bMSyLTdhJtrmnnIzczD7HfuGS+LMSlqJIwSxDhL77KUE1H7y22B77GHi+BeQEsvJ+digaD5bjQuH2PsUr9CVgjoYuhe5edHmlaJMlbI9cY06PTzaAaBe/wqCFxGA1HObhdO3fD3WTrNXdygKqwst4wjEaXz6oWQhnmlcisZKhulimAGR6NOoq67S35BIAdm4r9zS1O+/0+AttRr2F+l8mtGtvHBvnJIHIKAgIGHH+cQARlzZiZnPXbZ9AZnBMMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH7PR11MB6793.namprd11.prod.outlook.com (2603:10b6:510:1b7::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Fri, 11 Dec 2026 04:21:02 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 04:21:02 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Rodrigo Vivi <rodrigo.vivi@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Badal Nilawar <badal.nilawar@intel.com>
Subject: [PATCH] drm/xe/hwmon: Remove registration_lock
Date: Thu, 10 Dec 2026 23:20:54 -0500
Message-ID: <20261211042053.2691151-2-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR21CA0004.namprd21.prod.outlook.com
 (2603:10b6:a03:114::14) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH7PR11MB6793:EE_
X-MS-Office365-Filtering-Correlation-Id: d4d95268-92f0-4dd2-86bf-08df573e2a30
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|261028144727099003|10067099003|261026121527099003|261022105027099003|261021121427099003|261009220027099003|261009223027099003|261021123027099003|261009221727099003|261022113327099003|261009223327099003|261009221227099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: NwrdaL2LsrQtA9xqT7uoJKLLcqrXzs4ZDqeDYLQxU6yCE56JJ4X7PAM+ZuHdNLZz+CfKSE+xMlUwpHbzC8nv5H9DSuU7mThMuW0CW7OoTddMjCg4dKWM9OI8gmWHFR92MbbmFfdgsHJyeR3YaNK9wk/xbxo9di5lJJdEHdYOv7jY8Uq3Ou6LnFMLPg93oVkwUQ7+SsOgK+3dgoSWzXybkZEe86vWTZELaPqJGJPR3acfZ6p+BFGodhIvrk8XB+CPQUQt7lqbYMknt3v3F9sHpR+e+lysdtsmcrDoDJmkSrL1F1B+KRuvEuhSvxseHDkkWAayyrcJuaLo34vL5T3iTvZIuvqv7NYrehtvdJb0b1CFBd7u16Vl72KrNCrPff3I/c0VSOwailw3kI+HPWx/LlPijlv3t3kj2tfhhqYkJTzH98DBKb65AqrogT7Z4CAhNDBMYCbmBlWJhf5aja5nyv00LPlfigoR7z0Vr/30IsTF4G0CuAPbu2J0HYd4yZVQ1JMphWFu25mcDzYsTF2AvEWHuM+fnVZNhK1lk/UE/Wmaw+CWCLMSlxex143S8oKEZ5HaryYWfLZwrBLtKSGLCdcrNKGlMurOuBRZkXllZMoXTJlnomDzzt7VHEOfr97RE2TYOKpuOlLmt+5sgbdffeqPNo8Vv5pnIbeS3WJ76UU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(261028144727099003)(10067099003)(261026121527099003)(261022105027099003)(261021121427099003)(261009220027099003)(261009223027099003)(261021123027099003)(261009221727099003)(261022113327099003)(261009223327099003)(261009221227099003)(261102123227099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6gHaIzQJpbbDKZEGIawxTN7hwkrllg5jcqxlAVl6+berNQS8xH0uPepjncDa?=
 =?us-ascii?Q?krGCVzIln773vgGzoZg9NUJtmrSGgu86zKJXudxGRkWKFwZuUXIGXzaJzF6M?=
 =?us-ascii?Q?jRmtpYMyXu15BZMbowIId5jJWfxA2UF3eAEjVfOB0dttidiv/iGmLQZptPtB?=
 =?us-ascii?Q?U3okGT1tmrRJ5ohhtsiiXBICwMy9H9evHmby3e58BIwZiczpLmqcBKqaMmza?=
 =?us-ascii?Q?qI7qBz87tWXgxSRFAQbEB3Iw1nhrj8A5Rp2EuuyjLRlrVELUtnq2H+HkuqxG?=
 =?us-ascii?Q?ZrYCfvm3Po1EK0vWuEVe0iaXlQ+JGAQbCXgRAGWjVM6GIhH2/I/w62icaVwn?=
 =?us-ascii?Q?7OPyDr9iEvgZYb0T/GhiVwJ3Q/7fAHM6ticNRG1L6K5ejsB4PfC0ftko7ii5?=
 =?us-ascii?Q?zxGEfoCwpZhYBqbplyOYPcCdNtp0nr1ax9pG4mCsW9GXBTLyU3ZQe3DCE0hd?=
 =?us-ascii?Q?hOMm1pDLy0jyAxdy45uc1Gs+E2Mnrt36+B6uFjc7EpYX2Q+wI8LSZ3DGcZvE?=
 =?us-ascii?Q?fMLT3s9j3s+LRGsMSk6L0ACkqRzYsrpcCIEmTUzaKMIL3q/20OtEPrDEtui6?=
 =?us-ascii?Q?wCKrR0JE/Ac6kOq6uORDw5H15034F8ukQnOPvG456JEcSIEAlN7ucwCtmUY0?=
 =?us-ascii?Q?a3ZgQNaJpWL9Cwd7SkztIDP7TTy0ws64SJunJ+ZnUmF6bNW0g6iERlGcGvQ2?=
 =?us-ascii?Q?WRYmFVRAGrJQUeIkbHB5XBk6GrJR8uwd6eC0Tp5Fp2LSD7FmMvZ5euHLcLCz?=
 =?us-ascii?Q?EHt2NBfVCf6u92LSFRgE4j81/v+5WqJDkzuej1Oai/2fk/by467hoACUah+t?=
 =?us-ascii?Q?YH9bmtUh+V4x2NVFodCwwfTmUxUiKBKzbU1vAusqvyfhkgN81xdkdaL3l1j3?=
 =?us-ascii?Q?1o1x/ZBn9h6FXYnmFLe8jRenQmG+KqPfS/vvPiSu/oZAIgdYo6GC+8+mGscS?=
 =?us-ascii?Q?OlqwkIMht4Ct3ZpsgFjWd0ei1cmFrw4X7lTxh8rjpTjmuiefON/v/72QP2SH?=
 =?us-ascii?Q?Rfv1R5oBkg3epxhsWbU9XPbvOGboKCRhcjUvXNPQKCgDeCue6CLFqX+NWqDs?=
 =?us-ascii?Q?TkMqoVw0MKuEK1cZ83LbUzbYUTHB6vswSqUI0+WteeqZ0SvvWw65mlslffpS?=
 =?us-ascii?Q?ioA2GQrAC5zSA3+8WKvRl/d3vdYM7jhu+HUXxNwiNDRMkq+/yqLswdgEDa9E?=
 =?us-ascii?Q?tDqtL14QMCHuoKng15HccMrvOwP0y5t7Gl+Bmm8wjuqG2YlEzK/YTcos2j0M?=
 =?us-ascii?Q?55PzY9sxbeotI/isBAYr7LT1VIYwINHRE1w0ksOLNJKNqOL6V/WeFYJRtWBS?=
 =?us-ascii?Q?4JuJvZbaSyQb3xF5H6N5FnlFBVviFeM/RjPdCzdkmKuPZv0/wRWELKwtTwi0?=
 =?us-ascii?Q?yizPIlB/5WYNFGbVxXC6rL9EzI0hOKWkn3VUP+0klsLqhQ+Mtgd+hXHHN0on?=
 =?us-ascii?Q?kGRIJ9vS7GwDD0KuBi6DJaXM9lS2A+FpFsa5v/TAb0E8DbHdCke8x2AVqQ50?=
 =?us-ascii?Q?LrSvTSUnwSOQIule42fdSPe//8l+EQNALuc4k6LgLjC+pxXVPq8FVHeaU5MT?=
 =?us-ascii?Q?YAvMFmPAL6PoRFVEvPsvkwgkbmenJkJX8szZrrodBrkRaHritBKFVOSyoKYF?=
 =?us-ascii?Q?PEDCIFnxXuD4X0b2jOkIUHuXrgNr47KaFXELePr/j89xUQDdVkl+3y6Hz2QC?=
 =?us-ascii?Q?LYRBAHHTt/AorW9c90XDT7tOvZMygjhzgpkXYeEcevVdsvZtUblzsl68qQcn?=
 =?us-ascii?Q?fplFgffgSA=3D=3D?=
X-Exchange-RoutingPolicyChecked: dWm9t/VI8KotzSeSt/FJck9PHe+fBbhXB6hnn9LPdMVzwr6hvFPkHtMohq5h7GVp+MyYQOEBfnjgKrEb2JBYtXl5n7tBDoHgIOkXeCQdSzuHEGM8GWtcCDPz7QkKDbjgpZTIG36I9V3cSleMx++v73qv9QXVLLNlFQWAo4LuXnK/t8bRQzd49toVJu4YNa3BCoFZ0xi7rd1JmKON8IIa0C9SFwbSXpt/7O0AQdS+zVg3iK+T0InAV+V8vM+UFmUppEgEKcFZrjUtshgwwXWeEzwTGzdLea+24Lj/DMr/2pSYEixO/Y5OzgcEemHROYl8C6MIeNV9zhm4v3j9C4RwNw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d4d95268-92f0-4dd2-86bf-08df573e2a30
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 04:21:01.9883 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: REcWhsKIHGhvNmepeYaD4z/5eyq/BsA36jRQI0CmNIiGjfDSaZY97xG0U2HgJ0dQuLWS00J4YdEm1JEgJ/Od1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6793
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

registration_lock protects code, not data. It is held across the whole
registration, which allocates memory and creates the sysfs files, and it
is taken from runtime suspend, so lockdep reports it on BMG, in CI on
xe_oa and xe_pm tests:

  kernfs_iattr_rwsem --> hwmon->registration_lock --> kernfs_rwsem

and on a B580 with xe_pm d3hot-basic-exec:

  hwmon->registration_lock --> fs_reclaim --> xe_rpm_nod3cold_map

The only data it guards is the state of the late binding work:
fan_refresh_pending and fan_worker_poll_count, and whether the work can
still run after the unregister. That state does not need a lock, the
work owns it:

- The probe sets it before queuing the work.
- xe_hwmon_suspend() cancels the work before setting it, and
  xe_hwmon_resume() and xe_hwmon_suspend_abort() only run after
  xe_hwmon_suspend().
- xe_hwmon_unregister() disables the work with
  disable_delayed_work_sync(), so a running update finishes, and it
  cannot be queued again, without checking xe->hwmon.

The fan data is still protected by hwmon_lock.

Fixes: 558c61e8b049 ("drm/xe/hwmon: Refresh fan data after late binding")
Cc: Karthik Poosa <karthik.poosa@intel.com>
Cc: Badal Nilawar <badal.nilawar@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_hwmon.c | 56 +++++++++--------------------------
 1 file changed, 14 insertions(+), 42 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 152699801e05..e9ba837bec84 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -364,8 +364,6 @@ struct xe_hwmon {
 	struct device *hwmon_dev;
 	/** @xe: Xe device */
 	struct xe_device *xe;
-	/** @registration_lock: serialize registration with late binding updates */
-	struct mutex registration_lock;
 	/** @hwmon_lock: lock for rw attributes*/
 	struct mutex hwmon_lock;
 	/** @scl_shift_power: pkg power unit */
@@ -390,7 +388,12 @@ struct xe_hwmon {
 	struct xe_hwmon_thermal_info temp;
 	/** @tjmax_fan_control_state: saved TjMax fan-control state */
 	enum xe_tjmax_fan_control_state tjmax_fan_control_state;
-	/** @fan_post_lb_work: polls for fan firmware provisioning */
+	/**
+	 * @fan_post_lb_work: polls for fan firmware provisioning. It owns
+	 * @fan_worker_poll_count and @fan_refresh_pending: the probe and the PM
+	 * callbacks only touch them while the work is not queued nor running,
+	 * and xe_hwmon_unregister() disables it.
+	 */
 	struct delayed_work fan_post_lb_work;
 	/** @fan_worker_poll_count: polls since the fan firmware check was queued */
 	u8 fan_worker_poll_count;
@@ -3029,12 +3032,6 @@ int xe_hwmon_register(struct xe_device *xe)
 	if (ret)
 		return ret;
 
-	ret = drmm_mutex_init(&xe->drm, &hwmon->registration_lock);
-	if (ret)
-		return ret;
-
-	guard(mutex)(&hwmon->registration_lock);
-
 	/* There's only one instance of hwmon per device */
 	hwmon->xe = xe;
 	WRITE_ONCE(xe->hwmon, hwmon);
@@ -3089,20 +3086,11 @@ void xe_hwmon_unregister(struct xe_device *xe)
 	if (!hwmon)
 		return;
 
-	/* An in-flight late binding update finishes before xe->hwmon is cleared. */
-	mutex_lock(&hwmon->registration_lock);
-	if (READ_ONCE(xe->hwmon) != hwmon) {
-		mutex_unlock(&hwmon->registration_lock);
-		return;
-	}
 	WRITE_ONCE(xe->hwmon, NULL);
-	mutex_unlock(&hwmon->registration_lock);
-	cancel_delayed_work_sync(&hwmon->fan_post_lb_work);
 
-	/*
-	 * Sysfs callbacks may wait on hwmon_lock held by a late-bind update
-	 * that needs registration_lock.
-	 */
+	/* Wait for a late binding update, and do not let it run again. */
+	disable_delayed_work_sync(&hwmon->fan_post_lb_work);
+
 	hwmon_device_unregister(hwmon->hwmon_dev);
 }
 
@@ -3123,9 +3111,7 @@ void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
 
 	cancel_delayed_work_sync(&hwmon->fan_post_lb_work);
 
-	scoped_guard(mutex, &hwmon->registration_lock) {
-		hwmon->fan_refresh_pending = !runtime || xe->d3cold.allowed;
-	}
+	hwmon->fan_refresh_pending = !runtime || xe->d3cold.allowed;
 
 	/* Runtime suspend keeps the fan tables unless the device enters d3cold. */
 	if (runtime && !xe->d3cold.allowed) {
@@ -3181,16 +3167,14 @@ static void restart_fan_refresh(struct xe_hwmon *hwmon)
 {
 	struct xe_device *xe = hwmon->xe;
 
-	mutex_lock(&hwmon->registration_lock);
-	if (READ_ONCE(xe->hwmon) == hwmon &&
-	    hwmon->fan_refresh_pending &&
+	/* Called after xe_hwmon_suspend(), with the work cancelled. */
+	if (hwmon->fan_refresh_pending &&
 	    (xe->info.late_bind_mask & BIT(XE_LB_FW_FAN_CONTROL))) {
 		hwmon->fan_worker_poll_count = 0;
 		xe_dbg(xe, "restart fan firmware provisioning checks\n");
 		mod_delayed_work(system_dfl_wq, &hwmon->fan_post_lb_work,
 				 XE_FAN_WORKER_POLL_INTERVAL);
 	}
-	mutex_unlock(&hwmon->registration_lock);
 }
 
 /**
@@ -3272,13 +3256,8 @@ void xe_hwmon_resume(struct xe_device *xe, bool runtime)
 
 static void xe_hwmon_refresh_fan_data(struct xe_hwmon *hwmon)
 {
-	struct xe_device *xe = hwmon->xe;
 	int fan;
 
-	guard(mutex)(&hwmon->registration_lock);
-	if (READ_ONCE(xe->hwmon) != hwmon)
-		return;
-
 	guard(mutex)(&hwmon->hwmon_lock);
 
 	if (xe_hwmon_read_fan_control_info(hwmon))
@@ -3329,35 +3308,28 @@ static void fan_post_lb_worker(struct work_struct *work)
 
 	if (!(status & V1_FAN_SUPPORTED)) {
 		xe_dbg(xe, "fan firmware does not support fan control (status=%#x)\n", status);
-		mutex_lock(&hwmon->registration_lock);
 		hwmon->fan_refresh_pending = false;
-		mutex_unlock(&hwmon->registration_lock);
 		goto out;
 	}
 
 	if (status & V1_FAN_PROVISIONED) {
 		xe_dbg(xe, "fan firmware provisioned (status=%#x); refreshing fan data\n", status);
-		mutex_lock(&hwmon->registration_lock);
 		hwmon->fan_refresh_pending = false;
-		mutex_unlock(&hwmon->registration_lock);
 		xe_hwmon_refresh_fan_data(hwmon);
 		goto out;
 	}
 
 	retry_reason = "fan firmware not provisioned yet";
 retry:
-	mutex_lock(&hwmon->registration_lock);
-	if (READ_ONCE(xe->hwmon) == hwmon &&
-	    ++hwmon->fan_worker_poll_count < XE_FAN_WORKER_POLL_RETRIES) {
+	if (++hwmon->fan_worker_poll_count < XE_FAN_WORKER_POLL_RETRIES) {
 		xe_dbg(xe, "retry fan firmware provisioning check: %s (ret=%d, status=%#x, poll %u/%u)\n",
 		       retry_reason, ret, status, hwmon->fan_worker_poll_count,
 		       XE_FAN_WORKER_POLL_RETRIES);
 		mod_delayed_work(system_dfl_wq, &hwmon->fan_post_lb_work,
 				 XE_FAN_WORKER_POLL_INTERVAL);
-	} else if (READ_ONCE(xe->hwmon) == hwmon) {
+	} else {
 		xe_dbg(xe, "timed out waiting for fan firmware provisioning\n");
 	}
-	mutex_unlock(&hwmon->registration_lock);
 out:
 	if (active)
 		xe_pm_runtime_put(xe);
-- 
2.56.0

