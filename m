Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F9B606A68C
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 19:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AnUF1TrU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07496112BBA;
	Wed, 16 Dec 2026 19:00:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D438E112BBA
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447595; x=1828983595;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=8ca+lnOKE8qz27Mrtwi9RkbgQ1cOM/CY8534SkXaJB0=;
 b=AnUF1TrUQ7BXT5u3FmYgPMm/vlTGgFxp8T82YfEA2GDcW6MtiyTIb6kg
 hKr+D6unJLTCWIO954h7/tRcIPkYEe5zGSas8ltyhaPZvIqmUMqFa50DV
 OHNCpbfww1ECK/rwJULgcvv1Ny8I23BzWssGhFBr9EDSUpxCKjHvZ5aEB
 h4zPbdeGyYWITaR9X5Iz+FOScz7R1srQFYAdCxKFMqeg7RWFsLJASbXN8
 cYf48gxpKaMi2MPZGyyGD22g3YoylyioOPG+rdBO5mixGlcrn95e/XYpg
 urNWDAipn1iG/LY4axhU5d+gtDYP9BIdFgF1IAC806g0j/6hkAmRbIAov g==;
X-CSE-ConnectionGUID: Islw7mcYSJ2kpYwn/YHhTw==
X-CSE-MsgGUID: RpZC16nwSuKWh41d1C2v1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6552794"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6552794"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:45 -0800
X-CSE-ConnectionGUID: iQjPlCncR9uWTca7OJ4wuQ==
X-CSE-MsgGUID: pNDo9LC8TCeJTucMvkALxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17216519"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:45 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:44 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:44 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.65) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BFd3acuKCeVu+JP1qIjbXLSrKvdSlJDrcLcAb1UA4QxaXlLF3zf+FznDv52YFano0WP3AM4YtIoLuuLwP1TOnfjhge8BWdy6eJnUpuQICYKk0Tsn6xbJMI6tQISwFZdyII6Yga/+Cz827IsIXOncteodlx4JcHEJfQZaksjSPhHwXavN+hrswhKxcnYB1rQTkQa4q+uRiw/Z7CXQHPTXZlIKLRXtPZhgmfFOud+kGuvVpvbIuC+ruuAugLoK1C+//3lJyhAcb/xp1mF5TkimuDHTZn8bU7YWVZ16fs8bhtx/jlpZFx447/kSpap5WV27yHCVrxShQ17G7pBCExPC3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8ca+lnOKE8qz27Mrtwi9RkbgQ1cOM/CY8534SkXaJB0=;
 b=ImNZG/AaznjnrxbS44mqY46yymZhyWauNf9hQp6Xdq59H/wtFiKQyNZAjRFPd1GL97NRMxRnG1f57OWJFZocUnyL8Syzd7x1iTnBBat/mfccKXe5G43jxVuHV/seaCVy3+SRewzcluYMC4afT2QvsYap7yQpte/bqEC6fMnzd9/FHl4t6Hf6xfKEECsQDMnDZjy6kTrOUUSDev4J9U71OXbw1CqEzUn4or4XUYMCKOV2mDnE+S9lIfUbt7XOLK/7r69snOJCn81PyMwxwxLfAI4dL95KTbHq6CQsVYOgmMEHQ8ya++ImclL19QCl4qYm+UBMDq+LrhwoeQuev/4AhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 BL1PR11MB5239.namprd11.prod.outlook.com (2603:10b6:208:31a::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 18:59:37 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:37 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 14/15] drm/xe/debugfs: Only show the BMG G7 residency where
 the PMT telemetry has it
Date: Wed, 16 Dec 2026 13:58:17 -0500
Message-ID: <20261216185802.1920764-31-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0P220CA0026.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:41b::30) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|BL1PR11MB5239:EE_
X-MS-Office365-Filtering-Correlation-Id: 64eb4ef8-fa32-4af1-0480-08df5ba6bb1a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|5023799004|56012099006|11063799006|6133799003|261009223027099003|22082099003|18002099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: BqCQFhqXMAkI7ZENoVYkFCGhdZwZ29Ac/AqU/ba5zyoAJuTewVvAqXQt19ervB3u7yVpy3jFYhpbbHqjCrvyM86mVJRzgODxKzzxFtu9dnxt1bMAGIt/4IiQQtKdLrcBDlaHB/tvF+VlnxwzCfZgG8+ulv80pq/f53/TYugyIHoc5dxILrsgYdxSP/4o0NKTVddKMOcxqafYnQodxv83EJRtLOUQFyF/4vObq/6C2gQX365aGQJvZU+h1qzYnbP8MWL1eYTvn773CA4xFR5qSWRZ88/utqP/KAeyC0PIOcENalmvluj9SxyH9KQqk88fd/IDbxnvqoHaeTEu8CFHD9MIAB4HoBV51Mbqu7FMnyB7LhUbL6evQolKLrORqisy2kGOg/yQNoviqvlChmFMGLXptTqXHngugGPYRoVqZYgGXa37fN/LXm+gyXQK//cv7hnHgAjGrVs8/ZYaMlMyCZjJksr/CyhT4n0rCuemBpqrYiQyfDvkP44GK+oMi9AeB1pilGZCfMkDnmMlWa2pJFFEVV+BE/8LYM/uYs31BpZqofSMzLTrFPA0wfpBENKBCkQek2QGLUWgQ5ziScdBa4b3RsHkiqMHNMWJZ8nkzIXhUTJcij48qWv+8sspCXoCwJxmsT/rF7xfUbb6gUUmyUGevrZRtJ/cARACEWfDSLY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(5023799004)(56012099006)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IKHrmRcEO7GsnyAz25ujZsbQyA7rm6f+Adz+1KCJywpVzkgWJrSYIRvPM4m/?=
 =?us-ascii?Q?V77zgzM+rQg/Gyg2YSagK8hitGSh+Hb/Hjz2PooygpjhtfSLbSWlXURBxi7R?=
 =?us-ascii?Q?DNN5SpCjmQcuLgPBx9Dk/xDGYjfht9JkYL8bASCtn5p8lNMzyJcYkRJC12wM?=
 =?us-ascii?Q?SGWWV6qwL3QItBnBGDuk80AXEXyGCltriYhrb6aIpFWl8wPWNupn3pmuBypk?=
 =?us-ascii?Q?052r3B/Zfs0rmGJZEUPrmYIOt3fAhZbHTnzbYfYjQbRpvse/0q8L+0H9X+Sg?=
 =?us-ascii?Q?MWGP4Co3HU/OsqxsVnLiKuxoyDmDxKnQpnGmJp/Riq+b2LKHS9pczqwRk+IS?=
 =?us-ascii?Q?H2ppAFNyl4HRvLzRhpJnuAfxfUgPD34qQkw9UNoYeK5OwmkrZanXi5JAOYjY?=
 =?us-ascii?Q?awxeDlCe9CYde2DEI11vv4HDQSV3IYXOJ306GaN9gzdzS7xgmqkJWf+MOz8D?=
 =?us-ascii?Q?7oI6Pbi7vSzOngsVJ0TMpI/ua9K8v/wA7HnwX7PhLLkKcS4kD4x9gSTh0NMY?=
 =?us-ascii?Q?y9v7My+LOW59ygtNGWoUOlw/4jkrW0cXm01EoLQYbv4pF/xJrCZU6xlRNQIi?=
 =?us-ascii?Q?T1SjU7WBYc7+sck9t2z9AO2jBS8XCxM+hTIxJt/cbM+71VXbnRNlXGM+diwQ?=
 =?us-ascii?Q?xTIYphq4YfkLQVbV+wqk0yUT9K/sFAk9oMA6dUx8TpiGwdLv22+acDDJHhm9?=
 =?us-ascii?Q?IS150h5ivxK2lo8b8N0f6PB7C5OvUnpMFgaS82EFFyU5xRs0K5+JlIWpqty/?=
 =?us-ascii?Q?K7uNrsAgRZkLyPprp51PKBak2AyeJuqWxOoq9g87wWb9l06O3gZ6V77quH+v?=
 =?us-ascii?Q?znQFW1K9/bTrknFFFGANEvm6wnIpHy1+s21TA2/4Jiacayv3p1De9f+K547h?=
 =?us-ascii?Q?uSf+deDdml4IYUJhwzAa2yJY9LqJMQWE2ZhO5/q56WcQzefzyUpfRoKEa6HM?=
 =?us-ascii?Q?3Qb0qaSVShjYLg/tnPz2lNl5tZ+ItUFklq3vubkyGRvB50EXavgU9G+hVK4O?=
 =?us-ascii?Q?VBZWy9BCZH8XtJ/m8vWZZ0aCym/b+rgFS7p5MVnYRY1h0bN6pIXmMVl8G/9H?=
 =?us-ascii?Q?RaxlbyHVt2IJt/eKDwdmotxbJYsAwpFgq9swBnksn3GB7rVyrPuhyr+FWRF/?=
 =?us-ascii?Q?Z6wbPTfXhlqS4pHZ9gQuo7U5UzPjTgLROSrlemedlwL6ZKqeIeKl7J44C6x1?=
 =?us-ascii?Q?jdBUgrXJ4TCJTob3VziuTJ3OOoE96GAgSQDKVXrjw4QC8are4kw2P726TSkT?=
 =?us-ascii?Q?ysvCK6XyM3eViVHMxP5oKGxXCE4E8O1K3MMCFbLdKdNc0t16k+UVS2jdqFVV?=
 =?us-ascii?Q?b8w4ejPIfRtPmPO9/ccbAZPslbCTcSYAgrn6IIWDqRJaLITXiShuXH9rsCJx?=
 =?us-ascii?Q?L4U1PCvdtKuFmaD4HVCk/g9yZx+SFR8h9HHW/QJqo1DsN4At2z2yNRKvniWE?=
 =?us-ascii?Q?xadzGY5pJVST//tgawaqpABrzJQMJxtSIFdpnXM0NQqsqCr+UpON7wUBhrnN?=
 =?us-ascii?Q?3C27Kfh7Qymx03bR01ueTWr1uLg2+ikGGW3GWyrkb0+mOJBJYkaThN5YK2Ol?=
 =?us-ascii?Q?eg765FhVS3A3rC88kxg+in3rttUua9cMUhNZLtLHWTDHqmOfT5z/SlL+k4jL?=
 =?us-ascii?Q?U+A7bPxS9X0MOrtgEspxMY4Kxj9Dxxj7aHkFWP+FZjs1m0pV9qvxWlHdS+wB?=
 =?us-ascii?Q?u5UmFAbDdiq082u0rjJF4BMEfq9T49gH2ncLAOr/pjADHrn84A3puFxvX+uk?=
 =?us-ascii?Q?EAj1LzHsmg=3D=3D?=
X-Exchange-RoutingPolicyChecked: XDVxlypo+D8oMPcXzflikkF/rnW0DFNMULVCv6lFDtcN66/ctBgphDY0L1HX+TINsOOg/VVQLc6FSkqymj9uVwEXiei7PZYFfPwqAK54on0Knr384hPW0zp9EoQlpzUof0/w50fkMvgFPamQNitI2OgAGE6DyCAEmF4sMUQgV409xjcUt+xq5/des5wI8JfRorwJRhpEjak9NJtjeeRj6fF1m8xFSa3u6kkOjZvI3DpOr/Q3FZIZvxujGL+IyE0l2vIfgZzogWf2P8oHO4jBV4ga6OQE2TySVrFXZzJJh1IvA40wX/oSFFF0G4i3hvayJCazlNVoFr/4QyZn4iLHmg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 64eb4ef8-fa32-4af1-0480-08df5ba6bb1a
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:37.4527 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EiBXPQfC7lhYgyKZlkc7673rKF1DIB5fTAGskdieWAvv1dioKVwdKEWEER+9JMj0qFvN+PpvGdNzsbCguX9BkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB5239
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The G7 residency is only in the third BMG PUNIT telemetry, GUIDs
0x1e2f8202 and 0x1e2f8302. On the first two, where the G7 residency is
read, the PMT telemetry has ADM_C6_RESIDENCY instead.

Leave the G7 residency out of the definition of the first two, and leave
out of the residencies in debugfs the ones the telemetry of the device
does not have.

Behavior change: on BMG with the first or second PUNIT telemetry,
dgfx_pkg_residencies no longer has a "Package G7" line, which showed the
ADM C6 residency. Nothing changes with the third one.

v2 (Rodrigo+LLM):
 - Log at debug level the residencies the telemetry does not have
   (Karthik).

v3 (Rodrigo+LLM):
 - Add the Fixes tag (Sashiko).

Fixes: 3cc0bce86e68 ("drm/xe/xe_debugfs: Expose G7 package state residency counter through debugfs")
Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_debugfs.c | 4 ++++
 drivers/gpu/drm/xe/xe_vsec.c    | 4 ----
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index c51b21a0d599..036f7ad20183 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -155,6 +155,10 @@ static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample samp
 	int ret;
 
 	ret = xe_pmt_read_sample(xe, sample, &residency);
+	if (ret == -ENOENT) {
+		drm_dbg(&xe->drm, "%s residency is not in the PMT telemetry of the device\n", name);
+		return;
+	}
 	if (ret) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 81fd43d499d3..80f86fe0611f 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -826,8 +826,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
-	/* ADM_C6_RESIDENCY in this revision */
-	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
 	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
 	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
 	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
@@ -847,8 +845,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
-	/* ADM_C6_RESIDENCY in this revision */
-	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
 	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
 	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
 	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
-- 
2.56.0

