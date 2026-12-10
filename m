Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5333606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MqisO0AS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8310F112FA1;
	Thu, 10 Dec 2026 22:39:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D40B510E318
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942338; x=1828478338;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=rltKhGTRgKRWDvLuLGssF1t4DWX32TwDpqZisZIuvuo=;
 b=MqisO0ASkAujnjoiBkhqOggnCE/41qViFp/fk7t4W92vGI7e41InAZ1s
 gz8ac8lGulu/t5HoqPqoJwVZYN/Go8VX9avnPkg04VvpbM3yVef75/9kt
 eDW4YwalchTxoUJVrUCuiFjYP4Y2ksIPGQOW+8jbb291VO0wDZR76VaUP
 Q4VKWY6NGxThDtoBZyKUp/lod9Lc4JVVElYdzWum3Op8kUTS+NN4+CZOJ
 kTX29mHbOi2ZNzuoS+bZadyuqZgFyGnFgmlpnxpylazkLcjurzlkG2Z7J
 6HNx30ze5Ilg12vpijuaCm3JOikUcyc/TyDka1lirBaml7uECcNiw6D4r Q==;
X-CSE-ConnectionGUID: zbTy47pXQwmrOozWAaTKfg==
X-CSE-MsgGUID: P9aSE84nTH2gg0lfQB5vRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5883425"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5883425"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:38:58 -0800
X-CSE-ConnectionGUID: cYNKL5Y5SiSD+ao83XLr8Q==
X-CSE-MsgGUID: b1JPwxAPS5CvOECb0ekc2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15483578"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:38:57 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:38:57 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:38:57 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.20) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:38:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cG8abrtbWUgsukY2T5KR3jtmetjFpOsZpoHnYUk0ZEVN+PsHotod/ig9F4SLC2S3DtaEQmwE0d+NySKBltdscV9KqbD1jHZ+WP4pQa2O5ht7ZiWioN4vtjBAs0rBufJYV9J8ISRdcWw7YhOkFPc6I+io8FVFugoUsj9c/2Jy++f6hgUk0ifhtv1hwxcgOnyjy9ULeCB0B8LPzFjCHG85E6kfwRVNd7zXnmIIGjzZip07eG7qwPEiJi8XZ21OxIwz8ceRb8D3/Zl6OYu+6cDRFV4FNzvoqpxs9oQa3Ommt1DhSIshsbzNOF8hl6eGEXfvWfKg7+5N0/xe5JuC9+Ce/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rltKhGTRgKRWDvLuLGssF1t4DWX32TwDpqZisZIuvuo=;
 b=TjWr/g5pSxvFvbcaJsQbyqimuX1mn+ZP7XfS3J/jJsfZdeIqsApG4xtrDYo9+T+2xlD4StiKpI0sgNqIJru7Ko0IdieG/smegnIMECbbp4glTxFZV8popEg9c4qaZd054nnfqEx0SBclLogEFtZXLfnfpMFUAKckIHMWa2q72fWb213lD+hjBcqZ0nCb6ij+D4dznaQVYqZ6APM4rZnKkS/02bOSjpblMp0/yhE5G8GOTKCTCJ1ZTuMqOGygjciaZv2Rm6Qsd+TK/Ogwn7MJLbe9Y11hq29QYwMxtbiZqsAw0L4WdfGljDwr1nwCwefgIUoAxSeF+t3exMkbxbM+7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:38:54 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:38:52 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 03/13] drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
Date: Thu, 10 Dec 2026 17:37:37 -0500
Message-ID: <20261210223733.1780862-18-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR21CA0018.namprd21.prod.outlook.com
 (2603:10b6:a03:114::28) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: 5dc526a0-1859-443e-78ea-08df570e5daf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|261028144727099003|261022115727099003|261026140227099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: wx1R3dCqHu2oRlB4NUa2TCfczXHWJDnN42KAUG6lxKwYcZHHJitZg4jVmGuVnDBO2O/hRV5mupv+DU0feW4RHZXnRINTw7cDhvBvB3oLDCWfjEY21SFw/SftX8XG/RepdVQKqwNHj+MsDBLUhViDymBMlpQvMepXMD6XAZ8aeSCZKiMZl3gEgL/GF8xPuHH+RUYfPGHF1NdhC5JiipJimfNRTxSrbmkyAZaQUGGR3O/xT9IK2muvkCPFJdlvTqtGoxeo5zj+Xj0MJJRd1RvDS9/KYMNuQOSIZX3+CBpRm+6DHmA/GRYeI7Q88jvL8IoT6YSh8/jbP1piRqmBDA5gBDY6A5n1YlqWa1WCXm/bNO4PWaXx6qdoKpkGfYvMuTgEUyFtFPDo4xBDNcGfdZDqO5w2T2PH8N6H+3f9h94lojeGhDiQdIKLaAQQaTCyUTpZMyy80dt3CB7Wy2Gzsm0/YL9z5FyiP0Dt5OzTqnnozDMG4Adjova8bO+lZZa5ZGItMP9TXCQkrAhCzdvoxVRC8AyIMv9mN/yCs3TMSm+n2f3sTGoQQMz1nZ+Xl1ITQ6hIEeY52RJlGw36yBwepOPC/HPv9lpsZcCUShrI2nGkuzov8A1hxhDIPx8YbdANThAWVxrpvlEuLkiJpfxNXLWHnNnTIK+zqBXxl8sxqX9Uho4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(261028144727099003)(261022115727099003)(261026140227099003)(261022105027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zVw1LQcb80SiUEq2StGXhEil2SIw2bA7L/HjSBMc1FHc3cfOGL+JENfFguer?=
 =?us-ascii?Q?Yp2lkouNwHGxUTG4DY9hm4JlE+6ZArJVV7KvqC7XR9YTTlZs20LhImMBDTon?=
 =?us-ascii?Q?IVbmguVoYWfe5Fve1V+ItW2npmG5m2NHeep4+QZamBXR9bnUbyTh4irEB31X?=
 =?us-ascii?Q?JeIzLG8j1hCS5ObQAXP8iRdlCuLFHKuf3A+uQl4DZH3xte/LEKCfd1voa2Vf?=
 =?us-ascii?Q?dwUkydhktwjQx4OPWi67eYCpavxk1ZHWp2VJLcOND9k35nK8nksyGdUIZpHO?=
 =?us-ascii?Q?yA7sT6hzG2LZffTcBk7WWMHPmQbKCqtRGKH+sZmJvjuTwL1JVxLHXM0Nnv3G?=
 =?us-ascii?Q?OXUt9QItz3hleajmJ9QnkaQLSkPATMxqQJ3E20Fi4xV/1GmX4NQlaZAyCg1A?=
 =?us-ascii?Q?q5+3UKoU8Jqs+qzJwor/yMFiB94lyaePrqVHz7HtX45hFfOxHylGhGz7H3Hr?=
 =?us-ascii?Q?ybADt+SXVSCwVoNOYqPtZ7LBBK+Fmaq9qPFHxoz4760apkrHPtfllhs3K7UR?=
 =?us-ascii?Q?uFq0Oj5+YtdJ4J6KQfgUG4RDc7pg3J6uNyQpnmc5B39YaBYPpKrhePg0qa6E?=
 =?us-ascii?Q?0Ytj8CGqZWQsfihVNia71uae3fnTelpMEHKuJ4HnAEyjCkqJPBJW4RVy0M/d?=
 =?us-ascii?Q?tROmbYAQwKQIBJTWgI6hwg6pVuuXdXqxYKKpJt57Bl6nCI7PZWMfHY1ZTne1?=
 =?us-ascii?Q?bbIzWsJrh5OF80e2hYMJsKrhE9bxp0osCKBT0bYA556BktBI97nPP7OqTpHv?=
 =?us-ascii?Q?NuKUolg6koDINuqoDoQ/idBpNy0bSoSJMd9mImehxXQU01F0U0Gp2oR5ZHbQ?=
 =?us-ascii?Q?T20nVD9Ys2mXzNrs1+k+HV1ADURwTV+sdPlUnN3HLAnHBvtGGsAH4/OR+khk?=
 =?us-ascii?Q?t+rlsFtGMuF34U+SPhtClysslX2rGAYBsOnrSVB8rWNhdJ14yhzqAPmLXneL?=
 =?us-ascii?Q?NH0ZRBNUZ1t+6lYPxA0qGYvs6iRVMy00cYRP8zlcg2gBsU/Nn1s2eO93o5o4?=
 =?us-ascii?Q?9rZ+qStzgIpomm9lr5b7VwMdcGuXQIHM0wyMbeyWqsntVyoCK2Q8C2wGawll?=
 =?us-ascii?Q?77XEtfpN7ux52eN8HZaAMCEK2WsSyg7bnEVPOjDXazyinQ2wAR3UeGnhKZDh?=
 =?us-ascii?Q?Uknx8aTtynzl9xsX8PjhWEh+xw60MS1iY4piSq1OIb8tZd2HuImOOzOcEL8k?=
 =?us-ascii?Q?wCF+iw7CtnYh+Rp0yuJryXKBg81Nu+qUunL0x3k1/Igvpwc87V3Jj6Ew5oPP?=
 =?us-ascii?Q?HqkxhkclzU78eZVVFbgMv8+wwGEbvT27p4iNu5+NX0EZVaoQIS4fhHdwjKRl?=
 =?us-ascii?Q?KvTDUUDoT1KYzz469yBvpa9bPV0GKJNFyuUh19HAxecBH1Y9YTbZ9WNV7J5f?=
 =?us-ascii?Q?nlhSoLe/uLai65nyAllTxOhnX9BHoq/oFk3fUVaOP0Ulhr6x2O+PfWrmbnfN?=
 =?us-ascii?Q?n7xWjnLPEC9NPov7SsNIGlQpp2oJrPiuPWyIp1+XKlqoqF9IYnIjX+HF+8Eu?=
 =?us-ascii?Q?3HV90q115WOx8CDgM6OcFn3Uowm6tbruds1FRZG+ORdxKoQUQFGxRLp30qVt?=
 =?us-ascii?Q?pfC59qGDnQvqqWGrYBbeRj3ye990CVPCDHoil1zvxwnPLunm5mbG4iiXqetu?=
 =?us-ascii?Q?9IcuckzL0ScmkwZnYExnB2gcVYAEZihr/J4FMBPTvpcdCHUE3MObNze5cKdK?=
 =?us-ascii?Q?VygLct8SLham3M7AIeRs+i1hfmKcweVECx5hqSZ4AgP1NvEbcZeHil2oAjZm?=
 =?us-ascii?Q?GxM0Zfs3IQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: UcspEZoXAaiAzqRQ8rFZX6nr7xLA3q/7yEY1u7CPyYnKjIT42O5YVl+ISTMNugkmgtGfPEwPUnKwHEJMtUD+fhzDxVevaFPZ4f6WdvowvYElaIzRQRHkxzyOSZVyUP99PMapAN8lazbXUYjk0LplhJNv9cJ3uKNsBcTSwLxNWoQD1UQt5GbVzE7xFLxkYmkjqIa3i17kMFnYou3giz+ll4GrxAvWPKK5E5wo3OenQmByf641+qKBKZmytKYh24B+lfwMs7fyI7CGPmp1b6UDr7ba3Y6DYwv4izxvxKzyV7d5Dpql7f9xLMwnR8iD6vjDOZpjgQJYFkWoXGDYJqO3XA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5dc526a0-1859-443e-78ea-08df570e5daf
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:38:52.5423 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a3N5uWCyQ6cBxC0FToAzrZljXHOzKrlll/E7ewcC5cXyEzqR/xH160O2VC7LJi2kAJfJFICA/UYj3IyiNcwwMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7518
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

Read the BMG energy and fan PWM from the PUNIT telemetry with
xe_pmt_read(), instead of getting the GUID first with
xe_vsec_get_guid() and then calling xe_pmt_telem_read().

No functional change.

Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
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

