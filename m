Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407C7606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xo6cc3s1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E798E10E86F;
	Wed,  9 Dec 2026 22:43:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5289310ECBB
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856222; x=1828392222;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=CN7WANhSeXYEi3nVPQOuCSnA84NcvaqcCQ1pBAvkdZQ=;
 b=Xo6cc3s1oKgLXQtgn1LjGv9vu1djT4RpianginteehKSXVdMB77n/BwH
 BAz0+/3YTEjWClZVjCQv4bwjf2iwosQ3phmCetZYW0fsMKOwJ5TiNk/7G
 jdhkuM1TodD91q6Uckhi6dKt+5A1gHo20GuOWYvXxlYhJcFHL9hkCu6K0
 bujr6gNLg2O+M9dHLtUT7WDgnq0m4g23pF6KQDrZSMYibA/OcbekKTVos
 FwTBnunc8qYYdHGjtIwDJDmwrwkb9a53d+WK38jswe1D2HOMfVPbjxKIn
 q5MV2MDidyxoDVhMiuow38Pjo/77ga7V3qZPLwg499LSNE9XJW4Bal9kM Q==;
X-CSE-ConnectionGUID: 7jDl2Uo2SWSnJdDBEpgcBw==
X-CSE-MsgGUID: eGDn1JdhQo6eQJfsjMLsGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5714767"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5714767"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:37 -0800
X-CSE-ConnectionGUID: S55FNlGgSNGnlHfBcS5iHA==
X-CSE-MsgGUID: 1qnBxgLUR1K84Wo18wvRfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15198964"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:37 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:36 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:43:36 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.62)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WR6b7pT520IPiN/gNMdkmMnQ152oEztTfwNdSSBUs+iAu/vAB4nheYAxJGKqUiDfWumtwiFyDvfk8/2KOa80XCf9xsUHIAMHEwKmMa4SE0m8uEd9ZxubNT+xB8fDcmvH3y6b/QvfmD6LLeAnRiqi6+aunKejfS4yGCEa3mluYnL8PsFO30XD90EozTIoPcO7BD6+LzAmlJ3Y4xY3nu77eQ4BvbtJ2WugxYE9ttyyq3x1Gzk/sXUkFmEHXf/PI+k3L8lDzcZ5Dl1z3rEgbCgIMvomzrUfJtNa1nuN6pqcj9M1dtprp4Ud4E31TwzJmAr5kj4S1Grx5zJTKqFU2IG2Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CN7WANhSeXYEi3nVPQOuCSnA84NcvaqcCQ1pBAvkdZQ=;
 b=A5HIYenHy0I4zaTkBWjNCKrJ9Ov8huWeklOXUsdD7nR6eqlUlld7g7VBpke6Bv83MjEHs51dpoGGdNPcFsxf9gLsbpxxpx6SYOK9uOk6H50arK0X1/GzArRaomO2R+82mFseR1VgljJbZxnnCZt6hJpVLflZNf1o8vaisgIpQbQ9FQ5UUS5BfS+585Iy2vD8fgFl299dCEZQMy4aR0K4iNu9eQ/cljgogbnekmQHdgOe/9Z4t7vAGzZGIFsn+O+mMi79NrYrhxjULweAMo9y1YkQSyJDSdx0yHRvBCsh81kH52lLNdQij1sm7mCdMxMzDCCOE7huMjlYYSicDa9Xww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CHAPR11MB9629.namprd11.prod.outlook.com (2603:10b6:610:301::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 22:43:30 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:43:30 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 13/14] drm/xe/debugfs: Only show the BMG G7 residency where
 the PMT telemetry has it
Date: Wed,  9 Dec 2026 17:43:01 -0500
Message-ID: <20261209224247.164784-29-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0067.namprd05.prod.outlook.com
 (2603:10b6:a03:c0::49) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CHAPR11MB9629:EE_
X-MS-Office365-Filtering-Correlation-Id: c08e413c-9f55-4a72-0669-08df5645d8c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|56012099006|261028144727099003|261102123227099003|11063799006|5023799004|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: u3rtDvjI2lhWUDeOHFSzwVtzT7OJaKMqryaRFvBi/WP5U5dffQT2L5aepwpqtQG5sslrO5QerZGC6yZf6vlGlhsJ6dWYGW1xn9Wn+TabR5mOrKOfKUBB+HSgP29cjK3S3hLHcB11n5MF/wUpxF6ZXIAQnl/wTnvkauL3PR9+EAjeIiEjRCnvZ0mWKUWlevX5pckEwoDT+ueT7vajEPc8P6Qpd79a25uGCUJ0SGMkJPo8S1qJsVt1WMlY11mS6Pqd1C9q+m7owBwTTP0/E2T+oxdsygZdRgQoYr5+d86WCi8SGcqTaDbVDPNhBw11yKo8Je373ukYJOAVbEpbSkBmV7hHFxYBAazEQy/CBl+OhEv0asuBFl6pC0l1rERLh1lbe4MgiifC5pgEmKqU8lZOqsAUVLJZVd03Oj05sJx1gj+84GpTwHD3HLoGyVFyPRiRCFMAKjW/Qm80T99GpAwSFFg+xQT6JxXitgall+KjoSqG8oYcaEJQLASy0ipZvvTkmjd5ksVFWpiQ/ajnzRgpYNMVI4FVOTczz132nsiblVGiyI8qX4sYpk8SfflFXn6Qzjslq6K7wLeZ3XYjH9NQ6zlZTB8pSajfKh+sHdSHRwuyFPYLNUG0adm7ypl6WLQh55u5LrwSawbSrEhtUSsCIva3pVcyM042kHbdE2vr8SU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(56012099006)(261028144727099003)(261102123227099003)(11063799006)(5023799004)(10067099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SYbXgc1LQ19WgVVHNOOzVMOXCR+Pm+8kccIZ3J1l7tSAipqzcuVtNfICT2GD?=
 =?us-ascii?Q?flmMcSrIU/7RYphrwzXWWd3vZuqQSz//pvpALRSpsAFQ14Y/Ae5LOrqAL61v?=
 =?us-ascii?Q?Ij/xSEGowNHY5YJ2vm5/4RDM1kRBxde/LzB+YnLVwCNwbKNgStG3vjiE8bHM?=
 =?us-ascii?Q?rDuguwpIrlI9J9HEakUVUVb1mzVlD+jAYBO0RCsaN78zIuz5+zXrMQ2pe8Nd?=
 =?us-ascii?Q?/w6qB+nyKv/rYd2jfzWSKLOskiQ/A7AlpW494R0A5nsepna9jGDlbI3Dh4Lc?=
 =?us-ascii?Q?n2r9WicxB+o64mRAWDLnn6/wy3/hAsT05ankxK/YipGsuCKifdZ06JznV6Mf?=
 =?us-ascii?Q?MJZAIT9cgkbsGJCXekIrmZAEpR+VQp8iEOuv+nQTl3lqKD+KNXTCVJlcw33n?=
 =?us-ascii?Q?cW7CjnBGXdweOzg3wQRk49sOpHuiFVKrM2EHYzbBdj3ocAWVCqEqPHPzh0WC?=
 =?us-ascii?Q?T2mYk35k99DArKLwKaHMMgVv6Ps+bIUaSaB90mqCWZs+a/zPbnGbG0lTyTJM?=
 =?us-ascii?Q?20WBx4LztWJriFVongaTLxztgttkFEXkaJp6IDIYTInlamG/V2igK7EmGD8n?=
 =?us-ascii?Q?XtKPDSgr13NbKJw2hFUY2h3OaO7mGELbne8sQeFzFtsgEHdCKSOMYDBG1LtJ?=
 =?us-ascii?Q?PLjZfqpfEnFl9ZIxnW/BAkJi5GF/peO7Q4vAbobYpdAI4u9v3gqtZOfB8ToZ?=
 =?us-ascii?Q?ns3+Mgoonxzyng5jiTDr64cDT7T/ysPRoXPHElhLHO1ehF4W40a1kU1hHksB?=
 =?us-ascii?Q?ng1ufT6YgjnVLwXeR4+OMxPpxopYR7NI4O1je6we2kkbDFtuaYkC7kMhip60?=
 =?us-ascii?Q?4JRxA9oEvvDrzeXtyTwtEL60lZ/DSMjAcYQZ8kHzKGW5IcxtvfxbyQSY0UhT?=
 =?us-ascii?Q?DohxC5hG9AgF+5lnvtbaf4OV6tAhrtrE+P/g6QDflzRxGQhlEMSA44+gw+ki?=
 =?us-ascii?Q?qynev57JLic+Mq7/8bKlom3+gRZ31uYl+M7tXybopZqGwlKdqrfn4Hil8tqp?=
 =?us-ascii?Q?UOU1jb5VSWM8WIB/bzPJliN/7dvqtsDKZaYnh0UfcD6y2n4ZpF9QtLrQWf68?=
 =?us-ascii?Q?FP9RbFhxf5FuC1XcsSgcLTWhKKN3u0mctt/jVS5ZE/QbbaiEloydAxRKvxi2?=
 =?us-ascii?Q?NRg+m1z7XBCKX9IBcV3n6m2lYXc1sbFz8eLON79Nub4NQDwuFJmQuB8gOWeH?=
 =?us-ascii?Q?EwV2ARbtPJB7eoKTDBHqkhyepD7E69qbmuUT0BnN1aMC6rxKA6xPaK7suGXR?=
 =?us-ascii?Q?0Rxhtx6xBdKpBfHqGHEu1INzzJW43W62h8wSaMbklmU6W+MjCnpuaQZm2/v2?=
 =?us-ascii?Q?HJL/+DoKg1KKug76JWkyCAD2h99AT1gK8swxic9mqlE1IarHdYmlS2f/E9HJ?=
 =?us-ascii?Q?ZIqV2eThW1gSXf0p/TtB363g/fi2yH5axATTV5NWU3C0+TnG2ZJNozHqzoMg?=
 =?us-ascii?Q?9fdf1jaLwF5tly58bReXT8tVPUZdzqIAQ9TSVTCG6aQwfzIfNhIFsrssB4qH?=
 =?us-ascii?Q?neRj7vBFYKR1RVj3MKnYGo+S/icnnE9bbkVNPV5ge0GFFHTGb6b8sy09eLdt?=
 =?us-ascii?Q?bGEBdhbSB8tbwqHoSja8Qodji4aSoNqCkIGLmU/Gik7s9sW/tavhHO+MRm9R?=
 =?us-ascii?Q?jGSM8HHfvM/w/fmV2QC8MK/K/sS9DzKxWtWbETt5ybJoMzgLG2snIg3og9fE?=
 =?us-ascii?Q?liKTIdKJt1p+aadZSEvo8GWXNd4RqDnwMj5WnRmWFhaT/UaxUob1aUUr98ZA?=
 =?us-ascii?Q?FQm3D0TCPA=3D=3D?=
X-Exchange-RoutingPolicyChecked: QnwVFph+iAtYQJM9Mg/yRdox6KoqCF4L8+/WGdEypLc0+cyaeWg9yLjnEpaXDY90qzZ15RDR6b9iMu0zYqszaU05zdwSlYFWwBwKZKQfoRzFgOZUcQ1BGj4yCrQMMDul+dYJU0Msn4BCt0NsChB3JVEKN++7bOq08sg0z65Opphd+0ZI4tavu1hsnx3SXuNXqTRMMo/soSxT9HbU9FBsUVol1UzGCgpZY2TtQkdMqJ0npwJi4reZn8AX1Su7+C/TrgGHf671CtatV/c8pXJuSX//Bn+USqCuY2j8KG5T09FPYUnk3y+SgJyfM0X5QS4Eh1JjBQc5+jXveNvp4+ODcw==
X-MS-Exchange-CrossTenant-Network-Message-Id: c08e413c-9f55-4a72-0669-08df5645d8c3
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:43:30.1335 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NjtwzQKl6sFxFmjvbAju60hPy5DQB1pvb6vidWylAmwg1gTw3EYkeCtiwHI4lPzUdWc6oMO/RUdUBk+aWJhHvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9629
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

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_debugfs.c | 4 ++++
 drivers/gpu/drm/xe/xe_vsec.c    | 4 ----
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 174e2893b038..b8901f686473 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -156,6 +156,10 @@ static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample samp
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
index 613fa03fd617..d96707b98a5b 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -819,8 +819,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
-	/* ADM_C6_RESIDENCY in this revision */
-	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
 	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
 	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
 	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
@@ -840,8 +838,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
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

