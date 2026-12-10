Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5AE606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QOisrmW8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45AF9112FA7;
	Thu, 10 Dec 2026 22:39:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 827F6112F9D
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942339; x=1828478339;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=eFoPuQXNRJhhhkfdRCuW4k3yTNGmXzNfPrDeMPEzJzg=;
 b=QOisrmW8VsWyTso8o337tiSRS4MWGpglc7ejS+SW9h9rUmAUz4aYTflI
 ax0i5YYd0HMHjh7feXo7KUx0klx8JcXDuObqu52HOatPTq5s0qyfMmPtK
 8wh/rWWd9z4SCEoCGlBBNxLE5PgSEYE0U4o0QLOGPLAMSXDt7bYDUpH2g
 Fmzc107WOnWMwPEolTlevHJ00yZ57ye5Rl61M6AcNXbrZLdOk7k09RUJJ
 /DYJzwvlWctNhEWAX8vD1LE/7dkUOyhmmsnL+sEjqxtRSSK5XL59TZhcS
 qKEo0wtU+Wuue1+76ik4VPSjezT1mMc77fdRpuJqs66ZrDRmO2wwmrFpF A==;
X-CSE-ConnectionGUID: GgK2j8vtQ/Sivtiazt5nUw==
X-CSE-MsgGUID: wxxJkPxuTA++6SBAly15Ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="712429"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="712429"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:38:59 -0800
X-CSE-ConnectionGUID: jeUoNLXTQZuh0MZKolfRpg==
X-CSE-MsgGUID: lZTRe/brRyadwMfRUUsqFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17661671"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:38:59 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:38:57 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:38:57 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.20) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:38:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IpwNYyDm39iVEUywJVYETPLKRfYj9ZfMKiYC5qFHjdelRCTvio7UnbLcU0Snf6jf2h1HY7MF+sNeOKtnD0iwNgceFzYRo0SFvF5UhWLKB/g9D6UymARQ08Dg10Qso6STtgdQWiGS6S70slBkcK/76eeUb8sPhs+biJ6JXZDaqJ+43DVS8q/rko6kQyj5B7ryQpPButQkjk8JlflY5f1d1rl2B8ZAHBmQGUio1sb70/qkevPwh1xCj0I81b8nwKkAhcMahApZOc/bi/OAeHZkdZJEfcVsICQxx3ldTKLdGwQ8KdAddxVGR8zKfQW8+GslcA6p1a2TvBj9r2cTG+pBSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nUqEzP4Fd/GcLchPy5b6Z2uEXhXyiYsSJxPvLXsM1YQ=;
 b=K2TwPXKpeCkxyJwtUX9PvxGR7U6fO8Di6l9djcvD4H2ve4aD60Ki3YW+KCEerdtqmLYRF31s3e0sVxIuMgrc55Ju4yAj7hiA4wOcBtD888c0Meki+p36ql4tt2OpavXBmz/ZriHzt4+L9JsriCe87Edd1wr90fK0i+qUZRK47Pju2MkmAYLUIR4JgTc4awc7KPFkw7EojaWlRGJIpQGI9mcPKnh/YJTtiDmIFTfE0+cN3JnaFCAxDnePUnuVv+UXYaMFWhu0dE4srAs2btIox49ItVHSIisSwM2ZEFQrwXlL6WwcyMxcSgTZb20BgeqmXuSj/NkBYHRIY1k5yX5MbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:38:55 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:38:54 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 04/13] drm/xe/pcode: Use xe_pmt_read() for the pcode version
Date: Thu, 10 Dec 2026 17:37:38 -0500
Message-ID: <20261210223733.1780862-19-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0020.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::25) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: d9d76fcd-d8be-4f58-142b-08df570e5f1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|261028144727099003|261026140227099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: MInhbkA95P81foYt9WpPQ9vB9T7O+mUhuHyKM2pl8Yd7O2paDfifTUY3YSzmqxAu69L0jk4/yE1/70Z9HyK6QxG8cDJ7z1gl5P3LVID2HDah1xF7SzQoq7lYbkTF4MMu1mtJzks4L8FMgSEJU2MCQfhAtAIGD7ehd2VJLjR8t+kwy0SJX9jP3YmmO7bdO+cWDljqZc3ZVRRdAmrhjSMmdgcUOZ1oTDw7TYPsE6R+rr3C0YQEO823Uo51ZGpOEccuuQezngzGQ1iJnNsOTUtyDCf1pF/tfu4a4OoPzJTTQu3UbEnUbplB9jI/JtiUGbBnLxuA6723l2GlNrnQvw/LIqp8iWnF/N3TBX65AVOySBIdsFKc+nRtL5IGCkt3t5NtOaOLoJBMZ/OnglnhgG6hc+XFvZYtVH+nvuzmEolyH1HiR60Elnv26sIwxV3ydrZvxo9FgvskI3qqMPrSX4UJNlcdGeZ/A6rXddXCEXdzdHN9UliOrQK8UQU1d06qhOgyKRI8qYiWCqS/oa0Q5d/PMXAEUK4OdBgXBUp0D0SuaIT7kYElotlP962NdK1c9HR8ZLzLavqucqfcH2wJ7mRM8elBC4tLdT2W1BQFasrg99EqNn5/6veunmU93UYKxYyd7sKDn31y2nCwXk6w1XjZny7Sf6x7WOgVxL4fd7WfWcw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XGvcJUvfZRZuPXsUuY3qoeP6aiVWtSiqEIbf2saVJhrfAP0PHzHIKoRNW34b?=
 =?us-ascii?Q?YTOi/dU3jy8Gn2LLUyUVHK73rg7dX2z+JG5pkW9j6TpVMZnuVpHZRgQkEj73?=
 =?us-ascii?Q?1bucS71nLQo8uIt4bpe4ksMQoNcUeB1XnHgw1GB/2PydOlFLc+u34YfnM2Ap?=
 =?us-ascii?Q?hPvlIIkC+QFNPYFKEJdN0Adt4+0NEHU08JFCfrEiVjZGHrex1hqO1MlzYwR+?=
 =?us-ascii?Q?7x03wDb7Wt+EgvAiFoyoDd1+cwvZa1RymhepuIhuLKWcJQ4AI3LoPvuB46dR?=
 =?us-ascii?Q?NT5rH9Xm4E5dylo6vhCiuZy3jIAyby8CPmc1bE/akc9VJmO1Rd/ee3JzMG2t?=
 =?us-ascii?Q?cAwkN8rUqiVUTNuO2KkVXIxHmrIIH+k03RzXWuF4ijUZqdlYnMJkdKMsuiNh?=
 =?us-ascii?Q?AvjhIhyV4uLOSRkQHS9/FN1ZERG7LBa17HIZ1h3UYvg6LYCtFe5ISTd531yN?=
 =?us-ascii?Q?SMC3EQ+vwWZlBjil8QBauv1S7rd5DaXXy5XigwPnQNkJg7Od99ecxDW+RI/d?=
 =?us-ascii?Q?d3BKYQ50JMfEB/iL+bETBqrE04G0GsKVFxLxPEpnfe12tI9kw6Pu6aO/0dlP?=
 =?us-ascii?Q?WAzXJHuckN4SLO8x3Zjia7ceMUE1pmX/unmemVcTT3HS5XYhR3foe6TxYkbf?=
 =?us-ascii?Q?E1PCLy42f4ihV/rcK/d5SWA6BEjfWRk6fPN+XPKryBPDPNA4LpNIapia1XN8?=
 =?us-ascii?Q?K9MRMH8F+xZ1v8muCoxa6C3BMQ8G7x65OV2kbLU3Sp41J7mj+AjfrMDvhetq?=
 =?us-ascii?Q?VoDFhb2I+n/PdYsrpMmqczu767/W9SnKkwlxQiBIC03EvtkUtXm2R/yVBrfJ?=
 =?us-ascii?Q?ZCSUPydY3ZeWHevaA3BfCwGl3iOPhc9zp9LuW14B/fuYobIwGoajnw8OPVbo?=
 =?us-ascii?Q?q9YjBRnZ9mMLE+NJ6wiNI+uS4cGMiSylo4eCuAi9x4+KWkWs2cfR/O3btPrW?=
 =?us-ascii?Q?HoGm+++tsfJRKxk7wfmiQPMs0pngX0w1cCwiJSQ4erjzSxKsIF1VYw3MyXKt?=
 =?us-ascii?Q?mtSbjObv7UzvVCHbeTfxN2gG+LjjT/FwfmSzB0ivZ1LNjcj30lwr+F0nLt6t?=
 =?us-ascii?Q?GcC+EEUY2UuaQol2N2xgEOaayBgrMGA7+sJi4egOCkofs716aBIhC6Bcfj1p?=
 =?us-ascii?Q?UlU7qZf0fTIJDYL67EycFe5eeFCAD4OoH/nh4zmK4BsoZVVARGaILFCyM91s?=
 =?us-ascii?Q?WOgsNRTVYKWO/M+zsDoS5H0SBO3mXe8rfbguQBcwofxpzsRO+CF0xBYvutpb?=
 =?us-ascii?Q?BerpMokYIHtPDbS9RccqnI+PkwBAzZgKYMF6iRZsZDCMnDz2y2S4D8d0bwc8?=
 =?us-ascii?Q?0MYokBdqFfe/SZmzAvA50Tg9Gg7BBcPZOqHyS5agWj69jJO3A304GlaPUnX7?=
 =?us-ascii?Q?1bJm4nSYnysol9WDBZVAOTFXpkzOSwv0Ba5nozP8r+d0RNKDKaYyQS38RHJo?=
 =?us-ascii?Q?VJ8JWGF+Fy0gUQtuW/Cm9Ep5xiF1bbjGcdGFCb4T4XXuR61dBBtz8q92MjwN?=
 =?us-ascii?Q?sDqKqpAVYe9xO9LlGXZY+ojCQCYi5JgMX4cedJeojvMQT4sGQtK6i9iS2REh?=
 =?us-ascii?Q?LrfO9BGNFeStQlumoyPsCucPysAVtD17Fr64rKcnTOfEtXgX30ofXdgijdqe?=
 =?us-ascii?Q?ckEOFoqr9QX15xLEqqfquGnEUT5QlfTMplDvTRd7+zQCD/BKE2gmrXh6OlIf?=
 =?us-ascii?Q?35j1Z14lRC/f4bAiBxT31r8i112uJNJDU9iVLQ4hLyDPGI035vxsweN+wvW8?=
 =?us-ascii?Q?PzgXwApS2A=3D=3D?=
X-Exchange-RoutingPolicyChecked: O1Z7ZCbA/SfsToJ9T4YrNrHlM+TS0ly0zM3ROjs3YQxuio4HGig2vNESYFTBDogHgTMSsE+ck0zr8QeYKrWe0IrV7RRgrwS8NDuC75LGkAIu6rBhOuShuZwPPTuXU/hNtLlf6f6ZDbAJIzXWRE+qxrrm/2RzCanK2jaoTyS2/kAYQxTViWwAaFWGAUbcfTSpRM/6t+zCpQT20LUK1/r+f8fxedCbrWZ9veZKEzvWMYNJ8Oa0ExgH3j+555WXKdDJ0kDQNmbSr2Y+pjzmF+crTR9KoLMdZ/1Wo+yIORTHrEh12U2LNZTOcchUPyRy/AoGz+9fP28Zn9cvwg2Ilu8Kog==
X-MS-Exchange-CrossTenant-Network-Message-Id: d9d76fcd-d8be-4f58-142b-08df570e5f1f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:38:54.9238 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4xJoSxs73ZJKaX3I/B39TCL3Ju+qbxCQlyU+BQldW6DH/w8ZmwQxgZzkkE8UdilZMmqZRjbhYwz72lGdLMxz6g==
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

Read the pcode version from the PUNIT telemetry with xe_pmt_read(),
instead of getting the GUID first with xe_vsec_get_guid() and then
calling xe_pmt_telem_read().

No functional change.

v2 (Rodrigo+LLM):
 - Use the PUNIT record of the platform.

v3 (Rodrigo+LLM):
 - Use if/else instead of a ternary of two enum types (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_pcode.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
index f465decbf946..29abe88ccc0a 100644
--- a/drivers/gpu/drm/xe/xe_pcode.c
+++ b/drivers/gpu/drm/xe/xe_pcode.c
@@ -413,19 +413,17 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO); /* See xe_pci_probe */
  */
 int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *version)
 {
+	u32 record;
 	int ret = 0;
-	u32 guid;
 
 	guard(xe_pm_runtime)(xe);
 
-	ret = xe_vsec_get_guid(xe, &guid);
-	if (ret) {
-		xe_warn(xe, "PMT device is not available: %d\n", ret);
-		return ret;
-	}
+	if (xe->info.platform == XE_CRESCENTISLAND)
+		record = XE_PMT_CRI_PUNIT;
+	else
+		record = XE_PMT_BMG_PUNIT;
 
-	ret = xe_pmt_telem_read(xe->drm.dev, guid,
-				(u64 *)version, PUNIT_VERSION_OFFSET, sizeof(*version));
+	ret = xe_pmt_read(xe, record, PUNIT_VERSION_OFFSET, (u64 *)version, sizeof(*version));
 	if (ret != sizeof(*version)) {
 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n", ERR_PTR(ret));
 		return ret;
-- 
2.56.0

