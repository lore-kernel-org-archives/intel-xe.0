Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE263606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RCtN3QZJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FD2A10F240;
	Tue, 15 Dec 2026 03:36:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B4CE10EC01
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305754; x=1828841754;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=nUqEzP4Fd/GcLchPy5b6Z2uEXhXyiYsSJxPvLXsM1YQ=;
 b=RCtN3QZJT8hUZ9o8cPLDzyslh5dCJXPUKmS14EIS+WbAtfdCr8IsNaOp
 3KCC9NUbFyREs1kCd4uBgaCMqd1c61wqzYdFbewv8aGPi4Ey/miaG6iKt
 kXXxRao23UfwjtAnszj6m8WySOylBeUxDkglzIX0mOmogEu3oKETqoKo0
 EaGLHKrOW7k6u2QqQOvvGEYYZEq1nnAiowPAs6hOskX8sqFyNQ1tprBl1
 sPp2HtQdBAy/3vYrvQm8obh9xle6oy4nB2Z5vuEHlf8IVXIJ9xdJiRRW8
 RMxsdHvyQgE9Qm3ug6AXKVXuazIq/9X/YU7YI9/2RtnS570Mo5lx/HTdD w==;
X-CSE-ConnectionGUID: LiFl40VmTE6/6kto0tow+Q==
X-CSE-MsgGUID: 5BSbwYISS7aozYNpy6qEIw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6342516"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6342516"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:53 -0800
X-CSE-ConnectionGUID: mGJnuSBTREOkZ1ZA6V4QLw==
X-CSE-MsgGUID: Y/aEbm5AQ9ykecO50tIrjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16889411"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:54 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:53 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:35:53 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.0) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yfTSNAOp9/zLyE6zOWw+X2bV+bPRZwOCzfV9/HvqZ14MjBi8Jp2fLew8QJIPNFzl7bcDIFMh85lapllDlI9VfPqxumpeLrtwOxUjhKTyQO7Mpl7Lahf2JdJjGEETTHTKIIXI4FUl3EWO0Imwi04sJZkE2NORgRQOmmrfUYOBpyvgbi26GjzNMH4Aw0ZuklYCTgur34xFKwuwPfRUNCtK8FAZhoWADccQvma7xau/GqlBde8v/lSqZ0zwccpQY23CwG6zCznfXvPFM0k1Pf2/Y4Oc0GZOhLCTqwUwcKuGH1DttDUhu4RETlYzhIfRxXHci6qustTjqW0Dr+96nBQYxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nUqEzP4Fd/GcLchPy5b6Z2uEXhXyiYsSJxPvLXsM1YQ=;
 b=aMdU0Cu0AQsIUoC+jPCZhl8tRq/n1hAGvvs/49KRDCNHZtdmelMVeEn6r1uW1z7jBnoYgywD/Jbfa7E7IOs8JYgdivdcQ9K1571YkXDj5Z9CbJRQfnG3W8IZWcIpAH4uMW56C05ug4TzshzxABz63InqUVNwOjVSkema+6+IM9YJEiuf6Lleo1T6FHpqssfc9MWWUsVOpleJDPleQXRXuJ49a4JGRf19GFotpQTz8/0x1vlbwnvYViL77Ps6Jy6J8fqM97kbVF8FdMYWU5CmcnpU0t7+mmdsFadD1Hwuvk1VShi7apibuJx2RG43+coGDXibJqFxkJ/JFNUfO2Ow1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:35:50 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:35:50 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 05/14] drm/xe/pcode: Use xe_pmt_read() for the pcode version
Date: Mon, 14 Dec 2026 22:35:38 -0500
Message-ID: <20261215033532.2970763-21-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0214.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::9) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: e4cc3e7f-6656-4c3e-7bd8-08df5a5c839a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|11063799006;
X-Microsoft-Antispam-Message-Info: oSgoU25P7h2KZ7MDPNHa62aFNpgwdu77D1ztXX5XR783kie89LFr2F5Ubgt/OylyxdlBH7mwJroZ7vNADBDjPHGIIuVvWSw1NbwbmEK1mFayqyKyUqGS1CyYa5sWcX3Z2o9ZjDLQp7BVJr3MfBJzYTxoeuGRo1Wz4ENXRCjVpozR3h9k7AuPyzTBaX1CSy8L95sNL9GiD8GIvSxOfgJP8ypEFcIhZOFKiqAF68zVHEdL3hLl2WdI5hqJpY/0jCX5kXs+4+GsktUmO4Gvgp8QzVMtjO4KkD4xiqpWD2YTcCTL/a/xFEoaPaO+9f5XrxLyfVXD64iefeZseJogj4rWg6G6JyremkURmNNsVjrtj5soAvRcm1eMGt7WTQ04HwDJ9+S1GU9oe9dDyz5kojprdcopfIHE/Mo4035a9qG43bJmJiHS1IPauni76KcCpNHDEIFCxCx8IlwGuq7X/AjOZzviR7deKCDclxQv+m7pLuBFKCNnsXNpd76H4YgWSerCUPqf/6N1n3GnM74hqagteDNkl9Izz0qvt0ZdYSfhlPeH1F9deJ14Dk1Fr/MNhk16cyBrZnJlvho0aRaluOQNvAN5/QIXPbqNAP+3jnxQ0J4arMV1ywre8O00WABhot13uN+M0f0Z5YOk7nzUxpL9anpK+YpDAKKz9E2BieaQWaw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Mnbvvmq3KMPUfazZfucsw4RavQ0Gfef2Zr04wNiNAC3pxlFcCIR4XQDXno+G?=
 =?us-ascii?Q?xZgQrglAMTeJ9nVowNS8Y7/cpLEiSFLmxletjPV3ePIJ3JOtGsK1V0ojillL?=
 =?us-ascii?Q?pS+Y2g+NRbM6NC0qsPD5s/AjedqmBTxRQqbRXr5BJ8iDxcKVW8P9hVBZMe39?=
 =?us-ascii?Q?AlzsuUO1N/EGhjSsoVcKC5GwRvPvvXJeJLszbyfVltkDs2Tkc3x8tbOgttsv?=
 =?us-ascii?Q?u+oQ/xJ2hEukToiqihRwU1pHZ8PjnwiNJ91rIf5Qa0JnNfi+diCdaZUGL9yt?=
 =?us-ascii?Q?HKEAZyEACtOkGgjbTdQY6WF1+FoArc62vOpxBoagcqvRrJtWo8wnc4hdo9LE?=
 =?us-ascii?Q?9GdrUJa5xUdgZ5ze8x4Tl6lJeMHYBFgSutXUtIwSBIs5Au46RcvXF3kKszI7?=
 =?us-ascii?Q?kjaCU1iyT2qxT84ZtoB+yHGvi4jCWnLk0GB2zlqD00loEqB0q4Dese6fyH2m?=
 =?us-ascii?Q?MFFLT87ZbbeG88AHCjg6dSzbVJhQYppxfOk5n9/qQYOlRUP4+cnmmO7tO8JO?=
 =?us-ascii?Q?UtC/Y4jjVaVqrH4qdN3Eh0UlYo8P+Jrk8bnftnD8cfawOsP9PUzz/NjBlio2?=
 =?us-ascii?Q?HC4BN1Va3elxhJ7B+7bXzmNyoF6aiL5ZyeDPKn2RY4y/0IDTE2UlBTFvcEf9?=
 =?us-ascii?Q?2yapLO2uhqGgHIxD4XTX/YJw/zHPW3juTv8VXEbIwjIepb/LEH/GDaIM3s1s?=
 =?us-ascii?Q?9k7VdtQTKjLZctX+Ulw9HgrT5pZAqqueboAqYkOfBduXv0rkWoECmxL6CoOs?=
 =?us-ascii?Q?/lKCoPo+gGZW3I70L3+wh1fu6Ai0cNe4CBCED1dRffH5+dpwKJF+ZSOZ5XDP?=
 =?us-ascii?Q?z70OpAkC/+9mFLBG6SVy+x+Rx/VhGOFB31qFzlPsE6CqEBu3gfbanFQfRR9l?=
 =?us-ascii?Q?1gZw8FzSbL1iACe51tWk8aFBmTyYUfB8ia2tkzX0pbj1dQOdQac0BZHTyVRs?=
 =?us-ascii?Q?vIq9q6EeMbn+OE/xGG8eO1iJ4wqtuox3+MaaKX4CJv4MvvkndOJpV0U48TOY?=
 =?us-ascii?Q?3lq7TeAAlII/mTaqRII76msHP9y5eLFRUm/lQNbkpYbvyL2bcnViJr5ipSNr?=
 =?us-ascii?Q?/iON4ZZ+MEgfdWqZ5Vpu0ocS+SeFHWbJFFKYltbXDTqFTbguOtt4AUVfRfEK?=
 =?us-ascii?Q?aANhQKQq4xi0VK8fDsfEhcmT4+3w9d1XI94/6fZIOXTTGICq1mqLcCb5w92R?=
 =?us-ascii?Q?xdG48PYXLpAXlKfDwb49nkTUzQjsnWn6DHtsTatWxDt0eFvOh2KOaHPgb9bE?=
 =?us-ascii?Q?/P+F9V8Phggk0CgozK4UsnxTNn/3DX/gA7ZhKPQKbJru6s2DXl9jjKFlSgU0?=
 =?us-ascii?Q?79Pte5DNQ2Hal2SkA4fHdGsskNuoBWobLp2ff/uDYmKDG4fuZkVGrPl29xMg?=
 =?us-ascii?Q?iit3vKsNQ9PUFhsgsupQVzR6h+UgJrS1lY8yzIDbCbGsyq22djAwcbgf1HN/?=
 =?us-ascii?Q?2X7r2N/N8EEswwJVhBp6rLk6dqwGh37x3koirbhWqU2bHpQn05N8zjVqhQzZ?=
 =?us-ascii?Q?OWgbXycavxAsLxzyIqhGgp9bofE5h/4oJYtUNXNcUfDYSKHtPZIdnE+IHviK?=
 =?us-ascii?Q?DAeB8CY3ftsSSEPo3XP2VQMhyo9mbYmTseJ6S6iJDSiem+74svB4Qh6XL8Qp?=
 =?us-ascii?Q?w98U9IecbXUaL+iwf0Tc2RG+8CvgXoOIqMMH6axHk9qrmEJUyb+VA6XEVGcM?=
 =?us-ascii?Q?kthJj13D6FTMPVR/LgFysXs7l+U9hvfmSw3C9HVyk5Z2MmMIR7/2PAJkBvTN?=
 =?us-ascii?Q?My6Hi/u+bQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: DNQA3wWp0gFK3igwksc1zIMZYnmDsEoROGgjlj4gFVY2G872Q/14h6XDED1bksgjHZhsGzjdPKx25voNsX+7WOwLHGbqJs5xN5es1TID18QnqskjDTyqNqARvq3jzCm2EG7lt60gb0XUB75vTqThIDqM1epOBw+NaXou/DXCmnc0Jy2u7gJ7C1MWNM6HV2NxTKyDUDCQwvLloVCj0QwUfXTHU4JTJhoB2RSFySaD10+ATMk6VZsueImAIKttAodamA2sRXwC+kob3NCxusB9v1dtpOnHUdKV+gQqpntAJe7hL5YWDVBDOeawAAF9eZTPOqpCs0He5oPXggC+Nryh0w==
X-MS-Exchange-CrossTenant-Network-Message-Id: e4cc3e7f-6656-4c3e-7bd8-08df5a5c839a
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:35:50.3191 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OaQuJx4Wq2gfN0P3GtT49uaVuzeIaPufQgkrBc10x9QofQgo5TqDUV8Sy91LqF5B2H4UQup08hw27BXDM0fFZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6822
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

