Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F358606A32F
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vdj9bhf5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 338AB112B8D;
	Thu,  3 Dec 2026 20:10:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE59C112B91
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328624; x=1827864624;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=TYU21BBTg3AefMYHYW8YBR6d9Zz/XOFgY7Bh5tlIQ4o=;
 b=Vdj9bhf59OvC+s4uYCoY0fZxtwQYC2JXcLmCiwO5/ZUlLsm378momqDI
 L5sOLvQEV4Drb16stUiEeraa8sCthfflaqqSz/z4mETC+fWcortpXE4v9
 Q9/cna3OIoCPsvYGL/f+LMzvau0qX1S4ms8/AKEor/PU3KiYIhdk3Xkmm
 Cjrau0pbcc9kilgi3l0ONMj2wGAemKypNqlN1rLZ+Miv4WIxCvXDQp3/k
 UG08uLBvV+LcLM/CH01QEuh67c+ZXqDa3nBrfK0ydZFdWM/bRqDcmAv1j
 bOLxA7Xdz4cvaNxzzIdMZuApO3hrTE/8A/Acky5ZHMbPfuGPxMXFYQPK9 g==;
X-CSE-ConnectionGUID: hg3GIuZwTYua9GjpD2Romw==
X-CSE-MsgGUID: J3oM1OyGSLi5/gdRXmVpzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5407280"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5407280"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:24 -0800
X-CSE-ConnectionGUID: C4GWBKCzRumkfIT1joE7Rg==
X-CSE-MsgGUID: UB2NOOt9RQ6Q38UbmiPcZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13724337"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:23 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:23 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:23 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.34) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i5g11VhCOknuNcmjs74tO4nMH5JQGpIyVX3BfwNM3xolO+sLNhCZPdW6LKVl+qEqszKeP35enoCRTBphQCr5J98L64tWTbA+Wl4p3P+ItqC7SpP3Xf35nkiG00BwdM5Y3fVpYg6bxYrgZaC3Be3JnNvxqPDVqWtUPZEXEXdj13zGPhzzSfKy2li0ao1P0PDKariBEBJl6aEsQCyWFzLb2QCoW+dqCQJ24+Yi/arOPm1tJwusi8oNbTtVHsX6TXXmp6HqjaCAUBrHLfWG3Lh5mf4r//Hh/Derde0DPc2+JfrtE52RjpAwYi/ulEqbVK2XJhwLu7Vdlc2CrYFj9ay76Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TYU21BBTg3AefMYHYW8YBR6d9Zz/XOFgY7Bh5tlIQ4o=;
 b=epuM7+ekpjN0L73giS8lOiiskXb1QuRswSjLD6J4HfJ3zaMxtTYDmbhmbQsr36CoyqfO4obCTVyYwEysdAK3X45H9wWkka/xR4X2CnD+L/ed9PKznETDQnYVNmEH4psLjFMKXnn5431qqCg/A//2Ln177qaEdWMrISN/OFe3nHLoTlDnSvKpIL6UDG1aLdf7EXsQLubVbNPW5KT7IDNQ90ZQk+f/IlIXflGCVwQOsJ4cK9OzeSJ7gVMtMCnldSNTkJbi2LQK8oX20mCLjkKyAusk+kncQzxJNuFcaEQ/68dSCdjAU/fG6l+RFpM4bGj7Ae3IJLOKgIx9KTdKs4SUUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB6975.namprd11.prod.outlook.com (2603:10b6:510:224::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:18 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:18 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 03/15] drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
Date: Thu,  3 Dec 2026 15:10:07 -0500
Message-ID: <20261203201003.2301159-20-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0163.namprd05.prod.outlook.com
 (2603:10b6:a03:339::18) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB6975:EE_
X-MS-Office365-Filtering-Correlation-Id: 21fa2f08-3a41-4263-3830-08df51797357
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|10067099003|56012099006|11063799006|261102123227099003|261021123027099003|261009223027099003|261021121427099003|261022105027099003|261022115727099003|261028144727099003|261026140227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: tTfFonjahyraECKspXXw8D+Aw/8qYdwzMGfgrVzKYRwUbOc3nxAs0SYx6uYIc89+5UGV0ZaKI2xLs/qypPtf8gVXBPcHD/XsIYqOJKa47ad0vIvExa8jKup9VSSanyR6BmhG29IYarfqOSl/oOiyL3OupoRb04pzSm0dKxknqSXNFVDApu03gsXYcg9bKpI28BJh24XFclFoTbrl0OeVK9tfStvpCVqhb5n5CRc5v0CImJOJZvIMSshS5cl91pOpirN5RKSyeaBhcva0tX3uSyzFUTNCtFevCTfaY6j2MAOi+IUYwdVZKYx2CPLTVZPop9JkmefSI9E9E5tkkuLc+jiYe9xGtKZm8jGJgNWdi990dE00C3/SYHdlXnDba8ahQJ6WtfOydJoStertp2yio67Zt7jHOGit3OqIAGSmJ4AqzAWgisdqQ9Sg4s9Pl8DnWgfUVa682mDKJOs31HcXJoaTP6n3Lvmal/v/A30ea7xyFK+4r4/RiQRoP6h/YkHk+pij72RyN3kafaoPnrft4j/twoXNtG95pbKDfQS9gDVPoSZZayDbu9lO7pFBCsHSCIT50zvcPbX0Th7IyAmO9bwdq0Nv0KCzBAtJjNeX/9K5jsrrPoI2gFlblwYRoCLcBA/tnsB2R2WnP4VPRlP0VQi+4M+W43ZlC9vp72ToPH4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(56012099006)(11063799006)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022115727099003)(261028144727099003)(261026140227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?x2GmTbspeXA539NVRpYT8ajfS2OR7rvF/Mxh9zxKfsMDzKun5t8vWnGvajCS?=
 =?us-ascii?Q?SOrcDYU8abB+xydGWZulifLtqaWGxgpTvqGKLzZDfn6m8t033IZ96uhQ1pvd?=
 =?us-ascii?Q?zZdWyDRN3qDM5BteArmp6JZDAzOqmgnfqFnRgVY6UTBhZucs7l3FFbhkR9Uo?=
 =?us-ascii?Q?llUr8fdJYKdXgOTKfM5LUJuSK/QzMOmSdphWWMqXPn/fsJoR6yoiktrjwVOv?=
 =?us-ascii?Q?sT8J8reKQ1BBjczdvqphBJ8/YK136Cio3fa+vlaEi4sCnTgVJTecMoqbWwYR?=
 =?us-ascii?Q?UMJsv/C99AqqdB/eqiPIvLe2QBvcwOFqqjtcPs8lUnhH790TE2lrsiaW6xDa?=
 =?us-ascii?Q?kIdLF/Tra+RyOS5OPXkRUDdH08W2EXN271etElnTe+UoF/x7VVj97CAKgcF+?=
 =?us-ascii?Q?E/GkZo4IhmbH8LBYBzthu28sai3n7HIWHVE1B809tqDI1n6hOIYxeeKsAxXP?=
 =?us-ascii?Q?s96RuZPRnxyrOxaGKGFy+bElfwJ8zG04ms710Uz7TmLEjU9kzRACkcxUhlti?=
 =?us-ascii?Q?PsMjXL+RMD257Z/aeDWJHYfwl+50u5KYHpC2GYDtvnUIPu6Tv4mtvSp0do+N?=
 =?us-ascii?Q?iVgIbmH1OQGvoIexxWF3V8R0URzXpsa6EzM9SA3+RmG8pvyR09ufySub+WdG?=
 =?us-ascii?Q?WfL8Oy4AAYQGiFrOkjB+fUMRzKXXmJf8Nxj+p/x3BOmHlg5XHRpI/vQGJCaK?=
 =?us-ascii?Q?TqUMIPx130Qrr9ulwSmxNxvJIwUjLjUtvduZbyIOAf1VL9sVLJ3iHWGJ8wdE?=
 =?us-ascii?Q?6W5V7G3g+DVTBRq+bbroglyoDZUny+LUd+08iuvb8rzOXPXjbg7uxRSjle2v?=
 =?us-ascii?Q?ZfIo29h172BWetMPqi+YWD58r/8/Q5U69jSdT5+yufa2Y5SaGPOftBzB/KK1?=
 =?us-ascii?Q?tA1He7WxRuVB2uwGYvsmdqX188MbpsifzlHu/3Hmi6lDDt71kzNri1FYRtnf?=
 =?us-ascii?Q?y5wdJncfZptgBHDq1aN89BS8C0LAZbmG/B7FZO/N26ZP1ljhSOSY4SFV0vXp?=
 =?us-ascii?Q?gdWDZIBdi3/Rp9YynHNrpWQGsTGx9CpPpyGfVfGNSD2MgFYZlrciOU8gTi1U?=
 =?us-ascii?Q?gxPmr4iE8o6I83oZaw3sM0q89pIF6lZ8BqOMMpv+LDIkzNUTvDjNauDO6n7r?=
 =?us-ascii?Q?RYiy5o0EHtEFDg5t9KJmJRWMtuOqpuh0Lw5xZ3Npw+JtcIQRoq309vShN4sK?=
 =?us-ascii?Q?gMG8B9wkMRO638u1xoQy9QmROB1FXNqfuSBjICFTJcrgGuAIo1oMB3ouER5b?=
 =?us-ascii?Q?nngaUsm3Hq4popJB50UhqhiRBzC12HZJJo09tr5xoatYiynZ6KZRUvbPumOs?=
 =?us-ascii?Q?7LjJnh+/SNgAmVDHiTPKf8GH2yQAuqIo+ovSz49BbtDhnx1MLt3O1vjpoRMP?=
 =?us-ascii?Q?XQnCvkLnPqmqkB7MnCyd7XlocRTXrNXXvTx3Oscr2IcY8HCyuJLAaeJcCgXf?=
 =?us-ascii?Q?i0LW+sNaUvzqEYtjdh0WZrz+OQP1zf4p+dbsxpey34vWq0QUFF3UiGegZQm/?=
 =?us-ascii?Q?CqPKi6MnsK7VP0ukpuqPKjzglaNdWEYL9dAbMSBDTTkEhZwGJsoCUBMLtI0o?=
 =?us-ascii?Q?oR6cduAFmCU1OWozLDTO/4eNFV9ntTkRbuBBX/6ap2t+NeYZOwa/BVZaovAC?=
 =?us-ascii?Q?iq8+k1MMJKtXtYVwqKXzGXzF4Cg9jW7UADj5Piyok//M2bNu/IUBtk4FiL4L?=
 =?us-ascii?Q?hBq+A4DgHzs2+oaIcY3xrLnZkbUtrJ3xVf/+sPrxCC+gSst5joIgOhQW1nQ5?=
 =?us-ascii?Q?OQLts6El9w=3D=3D?=
X-Exchange-RoutingPolicyChecked: oilCs8FVgRIxY1/jKPAjwXo2eKkuK8pFI3dF1ox3w/RNH/8h5oDmX/5LU45WGlJP7DGlPINCdGLsZuKNRZUCy1pvhp8Y8L8L7ZosHokb5c/Lou/67Vhievmc8x7B8PhXZogmmrhLpTA1fDjjFwYTdvSzcis5wohQ6fpUnyEX0vSM76Px4W9pfRpySiGyKYeR0oyyPocY9nkeS66xloowJUW5a2rZnASYy/Tm0x9xTrn9oMqZqka5c+3eTn0zsMtkt5/mBk3B7ewCib4YFp9Olz8n7wdxNi1QgzLbiIgUYJtuuLpu/ubDn9wdEnZYNwsLwj1hl78NoUwGcTlatluBnw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 21fa2f08-3a41-4263-3830-08df51797357
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:18.0352 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jaMPG0f477GLxVfnbAhhHt2zlVBT1XGoJmh8L+5d/8Q0pWt7ZdjTcmIpu3je3MnswTXHSw943rbNYfWQgrK3Ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6975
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

Read the BMG energy and fan PWM from the PUNIT telemetry with
xe_pmt_read(), instead of getting the GUID first with
xe_vsec_get_guid() and then calling xe_pmt_telem_read().

No functional change.

Cc: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_hwmon.c | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 152699801e05..e7406337e39e 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -805,16 +805,9 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
 
 	if (hwmon->xe->info.platform == XE_BATTLEMAGE) {
 		u64 pmt_val;
-		u32 guid;
 
-		ret = xe_vsec_get_guid(hwmon->xe, &guid);
-		if (ret) {
-			drm_warn(&hwmon->xe->drm, "PMT device is not available: %d\n", ret);
-			*energy = 0;
-			return ret;
-		}
-		ret = xe_pmt_telem_read(hwmon->xe->drm.dev, guid,
-					&pmt_val, BMG_ENERGY_STATUS_PMT_OFFSET,	sizeof(pmt_val));
+		ret = xe_pmt_read(hwmon->xe, XE_PMT_PUNIT, 0, BMG_ENERGY_STATUS_PMT_OFFSET,
+				  &pmt_val, sizeof(pmt_val));
 		if (ret != sizeof(pmt_val)) {
 			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
 			*energy = 0;
@@ -2633,7 +2626,7 @@ static int xe_hwmon_get_active_table_pwm(struct xe_hwmon *hwmon, int channel, lo
 static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *val)
 {
 	u64 pmt_val;
-	u32 guid, pwm;
+	u32 pwm;
 	int ret;
 
 	lockdep_assert_held(&hwmon->hwmon_lock);
@@ -2641,14 +2634,8 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
 	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
 		return -EOPNOTSUPP;
 
-	ret = xe_vsec_get_guid(hwmon->xe, &guid);
-	if (ret) {
-		xe_warn(hwmon->xe, "failed to read pwm, PMT unavailable: %d\n", ret);
-		return ret;
-	}
-
-	ret = xe_pmt_telem_read(hwmon->xe->drm.dev, guid, &pmt_val,
-				BMG_FAN_PWM_PMT_OFFSET, sizeof(pmt_val));
+	ret = xe_pmt_read(hwmon->xe, XE_PMT_PUNIT, 0, BMG_FAN_PWM_PMT_OFFSET,
+			  &pmt_val, sizeof(pmt_val));
 	if (ret != sizeof(pmt_val)) {
 		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
 		return ret < 0 ? ret : -EIO;
-- 
2.56.0

