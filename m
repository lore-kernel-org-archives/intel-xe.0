Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D5F606A32D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GZSJ8GPU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D99110F60B;
	Mon,  7 Dec 2026 19:24:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CC7B10F60A;
 Mon,  7 Dec 2026 19:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671492; x=1828207492;
 h=from:to:subject:date:message-id:in-reply-to:references:
 content-transfer-encoding:mime-version;
 bh=sMHZoLJ3nHZ+dqD/o4uyYwVdBtlKxZE5N/SZUbQXsZ8=;
 b=GZSJ8GPUsPJitLoqNcBn2smP57B3VXHuUCMerPnjekk1cj8ijpWUHrkM
 1Bvz+BzFJvioFZAElQDCIVde2Qb/x2uTfEd9J67P6eo9KdCoFNqZQArKF
 PgsNvfnO9nfsnD8TY2jK7r+BLiZucy9Cuf2Fav8nFrM/Gg52hVDThAGoe
 X01BW0rkVwdLxUQL5hDQxlxPHba4HgTlEd52KTMqSHbdM+nc4oi7MCfMR
 Fqg7hMhZkpQNholT7HEe0WTJ8fI6ojepaDvV8LlaS9kotBegoO9ttyum5
 0OG13rh0wAC7tUTHcjEsXv3IRq2OCExeUUBMfYfn1cijuIhuld8/MqmRa Q==;
X-CSE-ConnectionGUID: fvm0NXU0QOuRrL0X6sESjw==
X-CSE-MsgGUID: YoIiqtuMSGaQs8RRmdlAjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5482972"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5482972"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:50 -0800
X-CSE-ConnectionGUID: enThn1OeSvmfyZoFfnTPAw==
X-CSE-MsgGUID: vGdAjJy7TMyN54HC1NmJHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14898157"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:50 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:49 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:24:49 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.60)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AJYqVXCdJx8BZfOIzANrycfHMXWcHMYBbnVM53m3qqLaJgh2c4/tvzzNuRiAkQBHv/g99ZqD81JEZm4LUIgUHFQI4iZoUJ8gc450EFZJLHPbXYkdDXKcH7el3aqqJdnXHQWNvWRL19FabZUJa7FZI/nJxsFDJEMA8WbJCR2eh6SBoaDH0Km45+ckf80Sgfggiit8MdTgTSra/xil25qZ6rm2t+o2IHaSNP6psNKs0KFWqEraFRFKBrNVO2ZlMmg5N9iUdydNXflxk1NNhZyQmVFASjblgOr6CYbDyQXzrSQbgATf5iVyYZ69m/8mEYYUbp3h3reWd8NUlN2TDMc2lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sMHZoLJ3nHZ+dqD/o4uyYwVdBtlKxZE5N/SZUbQXsZ8=;
 b=koWWWHIBQQzUDZyFFO1wEpWsSeaqhpmZCQoeFf2h9G7r8bltIL6lWrTtUJkLz8Rk2MOOG1dnLqeaTyqOz7N7YcFtNZ+GZb97sB/6O8X/22+5IO8ey6pV5I537YsBkhGsnhCY+9XjcD0f4tPYYyQZFqHf3i29bbzINJaS1eV4xKLKqGJkOn7vl7YnZxZVNFwvhOfN6d2r8RzqLJgvZL9f0sAP9RVBjVZimdE9R3rO1UgP3RK3ENuNHCfF2YGOikUaT/0eBbsQcJ78bbAuxK9tIQBLyvqvrYUTcxYZCzTRws5P46JbTZePkqo95oZFa69hd6LMoGdymfjxne7tMhrb/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:39 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:39 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: [PATCH v2 04/13] drm/xe/display: Distinguish failed system suspend
 recovery
Date: Mon,  7 Dec 2026 21:24:06 +0200
Message-ID: <20261207192418.1584765-5-imre.deak@intel.com>
X-Mailer: git-send-email 2.49.1
In-Reply-To: <20261207192418.1584765-1-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: GV3PEPF0001DBC7.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::6b3) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|PH7PR11MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b73eec0-7385-4736-a505-08df5497bc46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261009221227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 8TAx+FWwGPZ5X1j5qJwJe4vx2svKOKETlXl/Yc6xt21mFWGk3Vrq7KdO5yNZbmysNIO780AQdclAn//9uyUvhmMPL8dYrK0wnUFxLRsQN8ioWU10qiMvg34T16hp7sasLcLJCgJW+E5pkKbOYrzSATCiTtSU2H4kbxkUwYCreFw29ssbO2Yye4Xl7CejUbIHqIg8Z9qrH+egTO31TM0fi/TUW0Mas23EHvMdPkpn3vTWcOuclBmaxDY9goAf9uvC0GXNgS3R3z7dFw+LsrU20oYzzQi4R1IZe6w6DfOuBAxNkcXJLqXHQ555gMgpe916PFnkbq4yTvhByy21T/XFKyHZUIRskkO4kxLpJJoSruo0xHCk1svIquDNnVsbdPpqIsmbMt+BdmOpVFfgScAcAowfyQCL3CMKVPk0DX/iPBCd2z1w0ZfJDJeCdnTpdEM5MVAblqBYsSRLcgKsT7daErA2pEkrjz3Z95zy2oy9aSFS289joZWOJNqr6uvYTS1+ohW/OQFV5LYqhGRpwinjdakH0SOi4DHFmZXfKYJtMN5MCXS2kS09V+PlJhYvHqXL306bI/sRxC/VRP6l+fzULQd5nLZZp2PmdwrAn7ZmBEpfU+fCbVt53fTYZdKxxk9zDAQJjV3O0GV8DUcIi9Vg8fueT8M4EkPN20u+yh2WBSs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261009221227099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VjjVgyLGnpYAUUxVsqcN+zmtOCqD89ne7d3SjvGXRLJzxHANzITna2ypsUGh?=
 =?us-ascii?Q?EMYAII6SAiOyEwx1G8g1fN5O7Ao8rZv4QuwOX26gPG44hJ2OabRMcUPjkFRS?=
 =?us-ascii?Q?bEhZzgMf2ZdV5brh8x81noOp/r5gJ1lcbNz2SIV29o54kYvF0SN5c6Y2YVwz?=
 =?us-ascii?Q?N0JBtxiKSyp1EBAIZqfKThi9OTehrphiM7H410cGPhnE4A/I+uxOGxMAXiG5?=
 =?us-ascii?Q?Yp2SI+FfgO836m+usGgQOwHWBnDnP3FgtNkfcNINsyE5HK2RZhfBSq3kdsLO?=
 =?us-ascii?Q?EJ/sRPre/bMjYFV3d6HEiSoeCYkHEtx1KIZrJ0HsEG6OTOZ5Bxsh5b3ddtEI?=
 =?us-ascii?Q?PzWHgGNaAxg59zCLsHJcIk6ngluqdmtQZKsyvSOlUcL/ixNBeY45ks+cgb1V?=
 =?us-ascii?Q?6ybfSF7GmfU88StJXrAhszehonDJY0Cy6ZCBsSXPtjFYuBo+lKpW136owp9o?=
 =?us-ascii?Q?mowHjGnrIYQfgP5Q0YeInkI2jQnCg42WqlStzu62GjhS8htrty6qlTMkMt3b?=
 =?us-ascii?Q?sPaOA4cVn13aGaV+8OpjL90mIjzkLG21gnQ0Y+35pPNye8fWUcQq/7apkODi?=
 =?us-ascii?Q?jHGKZ1YXc1A8OYQOZwMLFN7ofUl9HsnRlYW9qSNTAUZ1ZeWCYdlhE7lGIDX6?=
 =?us-ascii?Q?mOV9MsNSoUp0wlYaZgECy/3RVT/7pMjpfJZELpUdPf2/R0nz7l/r1Wytu72j?=
 =?us-ascii?Q?VMFJpdqnvoA04Wf7izp3RKA0A7iKg98d5eNb/v7dcLi9wiEqwL+yg1j8cCBQ?=
 =?us-ascii?Q?o2DCBxMZTauSnhv7SIbNqJPET4oM/JxIoCbP31ub27LdfsXkn3EA4FMBsoKN?=
 =?us-ascii?Q?2xS83k9jFbMZI0n94NkapqPoBAJrRAZ+LU9QlP7MynV9r9cSZ8oE3Wt3ExIq?=
 =?us-ascii?Q?j/GgiOa6nJfNTczLr58/PCjbu3zstgJvcCqob/iloDp6EwPD7/5W+NLH3MwJ?=
 =?us-ascii?Q?lEtvPIxz+t8iuVhZtuO7MI9HDZ+6dcG4DtKRaYkd7qTBEdNCkdXM7VYYLVK/?=
 =?us-ascii?Q?GZm66HVAsY49OzaPdVr9RQGEcUi2Kxd5j3YbA86aX81FgNOMy5suGijjLAiz?=
 =?us-ascii?Q?llLriDX54vYb0kPIOBJ5u/q7xwXPGJzliJcSa4kHll65lV3CdzyvowxJOa65?=
 =?us-ascii?Q?PC5QkRkcj0c1j51WX1PPMF5jUhS8kpWmLgKMuL96Tc8Pbyp+0LvbDqwkij9c?=
 =?us-ascii?Q?R4g99nQ9CoyBcBs+BIa/UkZN1L31IXnKQiUG+4vVFMmIaf/9QwnWwsPHL917?=
 =?us-ascii?Q?YmDG40HQXrz/d0d3KEzfnrgM0Fr9CdO2UqJQkj90ZC+qFS6z2gyOP14GZ3oH?=
 =?us-ascii?Q?Wail5JblwIcKV5xo0+dJ3jy1dyRT3N7QPIO8gq8aN/QLs92gUYhoetiVPiFm?=
 =?us-ascii?Q?DTU/Fs61aWdWS0nlvFTjck/1WaCxlxhfx1Lif4LfP+LAHNfc/jv4lybZpaRc?=
 =?us-ascii?Q?BUMqT8EuL2ICakZZNxNS5vo1czfY1UY+wr8hvlyP6Ipt9jpPE2oVkihTWNyZ?=
 =?us-ascii?Q?JLMkNleGNpB2E6GxohlNr/DWDnuX1wlDNagRLLHdf/ubcxSR0LWZvDXmmkNj?=
 =?us-ascii?Q?TyVDm1NQpy98jPbnEB3IN3F7CqffDFpz22UnECWfN7NZfEcbYx5VGfSKqx9T?=
 =?us-ascii?Q?zm++V+JclbdNlvCgNaq3hZxkD15Gv/vlJe2llzvxDfxwRoGNLXNDSSePPrwp?=
 =?us-ascii?Q?39jtLqbJUreVjBqw3dXKCFNwSaOx7PPoK/i2uDIzMidAkFV74dHyq0BoArtH?=
 =?us-ascii?Q?nVSfnORmtA=3D=3D?=
X-Exchange-RoutingPolicyChecked: CC7pjoPzRYLe2nB5jdCUkDMVEdgoA4qKhwTezMVGFif/R5EhuEkPfrN4zjCIp4RH/av6xn5/CACgKSWwVR/mq68x7PEQm49WlQNdruLr8MED8+LyLqCM4Rc4eIpxmq2TEIcXinonDF2jaUOx84P2M6sM7E35vt5fWmeTyyM5Eh7/NWvI1EMxNj6Ap5C96s7RHiNFYF5Sor05DCVVFiIEoXvjGFls/WGxJArANvO135CDFFZdDLc2TfcczzLwIi4le0l4zxn9xrxdWZjjuwPhlgu0sGtWjVQdWe9b4ZRyNTVLR6vrkXhOVho0mT/vu8QtHmw9HpOgYM0em2m/QoLp9A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b73eec0-7385-4736-a505-08df5497bc46
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:38.9622 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2ZMav3O+myPU1lmY14/MBKUkayn9i3oGiJT0Fc1tR8FvT1VrIzjyplyJsQBTp/SZDcKUnRB49RXSR9QyscaHWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6953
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

A suspend failure before xe_irq_suspend() resumes display while its HPD
interrupts are still enabled. Pass that condition to the display resume
path so a later DDI-pool change can preserve its cached assignments and
HPD source tables on recovery.

Normal system resume continues after interrupt reset/postinstall, with HPD
masked until display initialization completes. Document replacing this
distinction with display-only interrupt shutdown/reinitialization once
those hooks are available.

Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/xe/display/xe_display.c | 7 ++++++-
 drivers/gpu/drm/xe/display/xe_display.h | 4 ++--
 drivers/gpu/drm/xe/xe_device.c          | 4 ++--
 3 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
index 6a179d0683e50..0f35105b7d29c 100644
--- a/drivers/gpu/drm/xe/display/xe_display.c
+++ b/drivers/gpu/drm/xe/display/xe_display.c
@@ -283,7 +283,12 @@ void xe_display_pm_resume_early(struct xe_device *xe)
 	intel_display_driver_pm_resume_early(display);
 }
 
-void xe_display_pm_resume(struct xe_device *xe)
+/*
+ * FIXME: Disable display-only interrupts at the end of xe_display_pm_suspend()
+ * and reinitialize them here, including failed-suspend recovery. That would
+ * remove the need to distinguish recovery without an interrupt reset.
+ */
+void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed)
 {
 	struct intel_display *display = xe->display;
 
diff --git a/drivers/gpu/drm/xe/display/xe_display.h b/drivers/gpu/drm/xe/display/xe_display.h
index 6c580d9593b03..79f94be0cfb65 100644
--- a/drivers/gpu/drm/xe/display/xe_display.h
+++ b/drivers/gpu/drm/xe/display/xe_display.h
@@ -41,7 +41,7 @@ void xe_display_irq_postinstall(struct xe_device *xe);
 void xe_display_pm_suspend(struct xe_device *xe);
 void xe_display_pm_suspend_late(struct xe_device *xe);
 void xe_display_pm_resume_early(struct xe_device *xe);
-void xe_display_pm_resume(struct xe_device *xe);
+void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed);
 void xe_display_pm_runtime_suspend(struct xe_device *xe);
 void xe_display_pm_runtime_suspend_late(struct xe_device *xe);
 void xe_display_pm_runtime_resume_early(struct xe_device *xe);
@@ -80,7 +80,7 @@ static inline void xe_display_irq_postinstall(struct xe_device *xe) {}
 static inline void xe_display_pm_suspend(struct xe_device *xe) {}
 static inline void xe_display_pm_suspend_late(struct xe_device *xe) {}
 static inline void xe_display_pm_resume_early(struct xe_device *xe) {}
-static inline void xe_display_pm_resume(struct xe_device *xe) {}
+static inline void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed) {}
 static inline void xe_display_pm_runtime_suspend(struct xe_device *xe) {}
 static inline void xe_display_pm_runtime_suspend_late(struct xe_device *xe) {}
 static inline void xe_display_pm_runtime_resume_early(struct xe_device *xe) {}
diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index d1a6ed2d1500c..195c3fbdf990f 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1480,7 +1480,7 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
 	return 0;
 
 err_display:
-	xe_display_pm_resume(xe);
+	xe_display_pm_resume(xe, true);
 	xe_pxp_pm_resume(xe->pxp);
 	xe_hwmon_suspend_abort(xe);
 	return err;
@@ -1563,7 +1563,7 @@ int xe_device_resume(struct xe_device *xe, bool flr)
 		 * Try to bring up display before bailing from GT resume failure,
 		 * so we don't leave the user clueless with a blank screen.
 		 */
-		xe_display_pm_resume(xe);
+		xe_display_pm_resume(xe, false);
 		if (err)
 			return err;
 
-- 
2.49.1

