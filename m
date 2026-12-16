Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0414606A336
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cr53lv0w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91F06112A07;
	Wed, 16 Dec 2026 15:13:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD84A112A01
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:12:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433973; x=1828969973;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Hvqk/F/VaQkljzxtaS8R6jATKxTL2FoArKIR0fCD2Oc=;
 b=cr53lv0wDNd0XziS6iTzII6IcJCMHlNguKYOcvSS7c2zmv6aP4taSk2B
 y1VjYbNqzSMPbYuClEHQML4pnLx/9k4JEFf6vwZGEfEEWCZzGcWT/7qAt
 vPLl9cJ6O5HMQ5BHGCqWXF3AnTdBsOP2XrT6Vt8QeRuh1X5NTnCqIANGA
 OqO2X8v0IMVElgym4+VQeKpDPit8tGp6iQ9PDfoXe1fSdVWwbJGGo/8dH
 Y+DW+0MduuvXCijQBX6Ij2mhzFcZNIjyQdsSm93wUhTqcN7vgZmA+Tabd
 xDHNGqj0V6SEAeUPQy5CC/AAb+jsqKljQnHPn4+P6DHWLv7uWN9avDFcw w==;
X-CSE-ConnectionGUID: 9e8RQfLOQrerhqMOlXIkkg==
X-CSE-MsgGUID: rYXo8dXsQMaPTDRoNBxmrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6524841"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6524841"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:12:52 -0800
X-CSE-ConnectionGUID: 9TZnmOYcQ4mI2WjVWlvYog==
X-CSE-MsgGUID: BygsAYgjSnyrGyS/hi3A6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19090587"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:12:52 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:12:51 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:12:51 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:12:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wUHdc+9oQaJokbddi0zGkV+NodrBvxunlyO2ZuyL+vXCvw+mw86dWoEyN/EbLNjuZy/sdmFN415e8S7HlPUmYu6lkm4BUzNgZ8ZQxoP8wKi03Ewh6Yg8U4QQFLg/y88UmLkFUxXqRzGVLRH9G9FdwZRaRX0Ce5baBewTxU4+j7bVaRI+R/4Uu4ks06OZGSJpDLTrNpbe/vmWpKXTtNLYlvPqS9FvGKPOcw97dHcXNOSaHMswo9BPGCfd6Lc+c5VDS5ivCqxLMdzMCMrXieVTgAjMYCs1muTqjd2DXCyleD4crUB4l4xeZTPtJ/hiI43GPu2PbQy1PX2MeElZZ4WIbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hvqk/F/VaQkljzxtaS8R6jATKxTL2FoArKIR0fCD2Oc=;
 b=NI3Ye7wR1GdTAIkhWJsxwpW6m8/OB7S/jNHyqeTOTe0hAOWKWwQWaxjF4T9/IIKj0GF70/SZNMF/AjtK7zkfZndCh+P0vxyDwuFHqZObxtjzFi6F2F6rK1cXu0gU0allm5uJGdxLhKHXbwdXHroEtxa65DAzcBFs44cvU7NuribplUhKsmgIbXS3ImH4pIW0PuI7Z8Iyp2zg34HCouqKogxM1BfXLT5drNSGC7k/X1Y0ebAwsLpyOG3z9jnyCw8ZBJ1dps3JYeu+oEpMarECcQ3BQPaeYXxUj9qqViOxb4PIM8QJaxdW7ZC+TQ5Os3kAFz7JUV+3nhWpFlHjYVaGyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:12:44 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:12:44 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 04/14] drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
Date: Wed, 16 Dec 2026 10:12:25 -0500
Message-ID: <20261216151220.843098-20-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0114.namprd03.prod.outlook.com
 (2603:10b6:a03:333::29) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e431627-28d0-49c8-181c-08df5b87096a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261022115727099003|261021121427099003|261021123027099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: WhQY3XbI1yI9O4qirjmynbRjcY4iob2wfgGy5EjZXB7p/C4ZwI8ttlHobLaHRxeaB9yFVP069EHtCbhqw0WMCEEmkISAyW+XVc3TsQmeAafh2esOI7SEiu/+HKtMhlIQFdqy5/f5vIG9ur0F9Edafcl4ZLR2r7mW33cPCmBrKdOZ4OewFnBKDozIndgrlSaQphlsUPuBG1r7+NEt5qKB5W9XkwNZmRBEk7vnbnqF06Rw3iRKu2Nfwxl46JwNSLlqTLCxF4q/NgTGWfnFfP6J9HMKq4ZWfu9e/3gmLeUcANYBOF9/NwDWY8GqMHJr3m4LiOj4wLr+48TkAm/2rMH3o21NCjKG4YiTTS3sQhp/Re8e+E4FitU1VgQ9kFwpBsUyQTtGsHTuimRkIvfFdUXmnt/87AUXgAbKOyt1OroGvc8riENlMY+ibpZuQrh/RX3x+1/3gAU4ZMSo6J7tsoRD88lVTHVqUW4IcKDZv++cvMfzszcJggS7/EHfZBny859y4kRA9armqk7TJa2IxQ2+n1kvdLIcyLp4DnT0eLZURp5OIVbkgBloD5wKrmuWfaCx/3ufl/nXPyLKsqAex3uo1uJ3ZPQbYZftccA9K9IuODe6h43zr8r8QTVYO2CwXUhAg+WNm1OyHXWGpJhvLLunb5A7TPonw/XfF82zElAUjFg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261022115727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lZ9fKM8cujdhC6DfogSTregwGOYuxUeDkmjXGfP52wYduaYgjk4NjJ+gPfxq?=
 =?us-ascii?Q?Y9hVcQLBxUl0Jq/6a646jhZeGmsMfXOhNJoBwjVBCmgCbvL5dXZ4+uotblP2?=
 =?us-ascii?Q?n+SU7Nif1hgg3al1yrKb8VYDsmgtH86+bBgfJkg0uArAsSigkgwWvzPzH6Xs?=
 =?us-ascii?Q?2sYoHZEt6OmZZj8hKkcTnh5XDuxO5hqUjb/H3gGQjpTnArfC1iKK7a47j8WA?=
 =?us-ascii?Q?lVkj5TlbYAS3sqkDgfbaUrWYFnLUNJPiDiwRwgzGDrIpSOnxa7eQv9nQgEc2?=
 =?us-ascii?Q?8DjW+l7SsQyJ/zE4+hG8wXQs0+1VPKPXA4yK3mACLy86qyTrIUVHt5nOiZaw?=
 =?us-ascii?Q?ICryYBgd1sxOR/UKDud76cw7rJJ1U0mdkerPoRDvWsOXR2Z+dXw0L9HPkppz?=
 =?us-ascii?Q?+chv9BcJl6dq5xRgDY65+hzCduj9bW/8Z24XwitTuBp6LoizIniTc1dCG7Qq?=
 =?us-ascii?Q?7O8sVCsgJnBujBPVuvIUQP/dV9KHPBXsA4yDpINw0vaIIffK/DGlKP1NrqqD?=
 =?us-ascii?Q?TtG16nC0S3Zgq7zwzXkHVuXrX8gTLLoietZrb3My+/GJbCQziva2xEKy+ejc?=
 =?us-ascii?Q?8FlXMwAKAWepwny4OmFDrkmn3oDIyitVDyn8+zJkXw8bjhkVkqtde0dHh9+A?=
 =?us-ascii?Q?caC9/IJAXT3W5vkhGviXDgLJbMAVB2/99414FSIH2Ku2ku+e/QpFZPUKLqtY?=
 =?us-ascii?Q?26ozUoug/ghTvBhSd8dfcacCQo7LdYlPQ2YdqmCtEp72h7wEcUuFQ3OfszrV?=
 =?us-ascii?Q?RY5eOHYek33a86LYUjGJYAdQ5fD6TzEEGC8yYycq+93HpRs8ZjWrOvD7c91g?=
 =?us-ascii?Q?f9ygHA8sAd+aCg4Vit5Bppp17Z//Ngkknopo/E+CcHqHsza80Mx1m+qyv+yb?=
 =?us-ascii?Q?RMGNcigXlLqOYP56VA3Q1Wmq9jPDvfth3myECm6IbqzY7oUp6qOQqiVUH+rB?=
 =?us-ascii?Q?9+kJPyUJJtQvreI0P11M4lSQ8uXox7CS4uUFM+cfVUt3xPe0Z4Qg+jm2g94P?=
 =?us-ascii?Q?EGGHAFHSO4V8V1J7fGD5WY3C4cIoOZRRwJZOU0ut2rdiFNdoZuQIIkQxFwzg?=
 =?us-ascii?Q?qphVdzOZYgCmtP1PQaSJsP+VEWaA4Noh74x4xpVVfMkeMvzAc9Vqfv+zZCC1?=
 =?us-ascii?Q?s+X/gN7XQGqSuIiaIMD0xwa3BjW9u8VOGfk/5gbWQSwmCsohi9h35oCCUHT3?=
 =?us-ascii?Q?kgajYZi8lf8PlkhccEKMazJ68zDXS9jwUWvj+hu7SKailkT3uuUvPRN53MRh?=
 =?us-ascii?Q?tnHdGTmLgZ44Vhdz00jE4TTKDOwi3eIBAw6AZki7mqg1/sTjJaF2OkeelSJT?=
 =?us-ascii?Q?6VmKlGrM6n9l/r/KYwCKK1LVkBzTg7aso47yh0xbRXZItvdR7Q0UPOktAcHd?=
 =?us-ascii?Q?JUD83UwuZkmVSPld8s5fAvq5/Z5NYcTZFC6ZH4XPFfK4fh53g52ZX4aZkeif?=
 =?us-ascii?Q?kBfkwE7SXeldgYMJF9c2aY/Ti5tSki3Vlvnb0QKsq7r1exSoKZ8/cc04Wk4A?=
 =?us-ascii?Q?RlunRV88sdxU5znlms3MzrHrcXubDC7Tlm6WoW3vpCTAjheKxpLccnUPiqmW?=
 =?us-ascii?Q?D/LqKucaEI+VIJLA26jGJ/gAF/PqKjlZoZP1Jeho/zRx8pHbdGz7SkRdNuZN?=
 =?us-ascii?Q?Ramu8If1EgzCLEic6DRpoTxZhHyc00O0EUEq9tAQFZKogL5oLcEv982ertWU?=
 =?us-ascii?Q?krXzPBoPr1gqSxYbj4WMWdenMHk0GYp9VDZf8qvs+kEQH5gSsx/CSF4Mb/rI?=
 =?us-ascii?Q?HJxu1dM8eQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: SC5m0eOijlb4fmzqFAvFUMX/ILcOvnVRj1Hkf/bW24vV1179dzTwREuRjKpOyc/UKO2jshZ0MId1XY7bHsufLguZVAZcVeUQeS14Mv3O8EpfnAjylwSXYzwtpwSd2ZcqNflnX4ypxob2ZIauLsULxWd7hkkP23xh495aAPSVPIsLxGQwl+HaYB5nsZ4/XvSd/3gXuGKPRpmq52G6d3Q3UgTrKYODJjrhB/mhWdSsvQ3uGdTrrh1AFVhJe+0f0WMrrDTzns5t+G5SaeEPuE7urpPvISgyr2Ue7/WXIptIDvrtfv99Ke7ENMCSQC6NcOWKCXKFfwFy7MFvEKyqDQ6o2A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e431627-28d0-49c8-181c-08df5b87096a
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:12:44.8427 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QL2+gbBLnPw4o6DG8DuL3Jv0F8IXWfA7iMrpsRgXSf5evRvPBSbW45oR4U1YlRPQ9k3Hs7N3RCyeBVHv0o1bvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8385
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

Read the BMG energy and fan PWM from the PUNIT telemetry with
xe_pmt_read(), instead of getting the GUID first with
xe_vsec_get_guid() and then calling xe_pmt_telem_read().

No functional change.

Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_hwmon.c | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 152699801e05..194b84cf4015 100644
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
+		ret = xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT, BMG_ENERGY_STATUS_PMT_OFFSET,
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
+	ret = xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT, BMG_FAN_PWM_PMT_OFFSET,
+			  &pmt_val, sizeof(pmt_val));
 	if (ret != sizeof(pmt_val)) {
 		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
 		return ret < 0 ? ret : -EIO;
-- 
2.56.0

