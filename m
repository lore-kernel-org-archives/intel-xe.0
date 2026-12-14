Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071C0606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dl9k71ee
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD3F910FA66;
	Mon, 14 Dec 2026 20:31:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3732C10FA64
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280257; x=1828816257;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=nUqEzP4Fd/GcLchPy5b6Z2uEXhXyiYsSJxPvLXsM1YQ=;
 b=dl9k71ee5xLCkfDz0y7ppvYCnftbR9GTB3MXVvleKM7SXdq/NHdtUkVp
 gHbW/yPg0PmKJn60w+09eRUTfmiBKdzDwwiNYwFCXPx8mP/MJof/oS9/t
 WRN/Dif+jsNsZFlsTfk9q9+XMb+hQmBUzPUSR/Q+W6mxO773cmfXmiSb5
 3DxmCEHxJ3DDDeGoMdD/W4hRicisBETA+SNW0DyVAbAhSGh4+hlIJ7SoA
 pU2f/9wzVqlWUFL61ZZGniZwJVYakb6OB4aN4mJEoysmiXKA09l8se32p
 oVDl9YrfMT50vZSxZWYk6Ug0z5e1UBkdOctayccYeCbQKfKPIpzxdsHGo Q==;
X-CSE-ConnectionGUID: d9IIXAHLQtGArZI4PMfPVw==
X-CSE-MsgGUID: gqh6X1tJQYmt0Wsz5txXgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6318415"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6318415"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:56 -0800
X-CSE-ConnectionGUID: seRBduikQGCS9GH+nOIk6A==
X-CSE-MsgGUID: i4OuDRPyQ6aVlb0Xk+l0QA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16938475"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:54 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:52 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:30:52 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.40) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pp/qm4+rde5LZuK/dHDSklI51AMgQKsF1SV6es0Oes/XxjMrJuYqeI3zLu8u6A5LpDknq1lkqlGuSLLNftoETjP40+vx99beAjj1bvMDhiRr4R8Q3d2SR8SP22aaKgq1QJ1YydqwItzz1nktmpZ+mQG+u2fIWMPKXsWO42hoda5AOtIYesm7OQ4HN0/kKKBAk6XL0JKLy8sVWlR0ueubOwFPrr0F42VFKA29VSElQhUMfQrxUEx7ZCGwOMkOznXXBvhj+qAyjIh0roHKT3e+30pCtozkzNt2TJCaagQxkHuyu33AZjoi7bE34A683e7fai6RmC5oH3wec+Q1QgpXsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nUqEzP4Fd/GcLchPy5b6Z2uEXhXyiYsSJxPvLXsM1YQ=;
 b=x+LFQppY8/VUuUB6P/rsaoWEzxV47I6gDkYLEXQMfrL/yJZ2AcFBlXeagFYrjjkDDPkFElLygzTX93SHqIymw7D+A9dU4gCVupZKdPDAvZQx+gHnlbrIarSoKG/4g8/OUicUVFw64om/sg7SDTi0T/ZGfQ2vlIaPkj7HKXb2FacDN49Jakng/UalH3lGAvKGVVaWFfytCdMERiOYFfwXU4TN/k3aqs0b4InnJ9j0JTYHj/7klKeypc58UBHyPWSXzBSR9l/2Hwpg91m0pXU4Y1yWc0d6tHUKR6BF6Q/JGCiNnvHyEbC3GRtMHARv33772v6azsD8OqJ3OrGTcAnk3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB6446.namprd11.prod.outlook.com (2603:10b6:8:c5::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.17; Mon, 14 Dec 2026 20:30:46 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:30:45 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 04/13] drm/xe/pcode: Use xe_pmt_read() for the pcode version
Date: Mon, 14 Dec 2026 15:28:10 -0500
Message-ID: <20261214202805.1739731-19-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2P221CA0004.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::14) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS0PR11MB6446:EE_
X-MS-Office365-Filtering-Correlation-Id: fb48485d-216d-486e-075b-08df5a2120dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261026140227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: +y2Hb54s7NnIGh6tbf3Cph6SFRfb2SL+1juvBx/tHqZTJpJ2O94OZtn7kyNVTOsYGnXy752UvNIq5O5TYE7dwqXMYu9NCeD4Wrd5M4fu9S2vCMJptdTLmgSUide1coW/09Mz1tai3dYDQX7glqMOdoiCaW1HOKfIsCnUjlX7yNbIPNWcSvy0tGSM8zKFTKSZ+wk5sWOfA3MJHrU7l0muRc8wwhiQZPIPBsZ7BdQ1Vv9MQBQr4UJmJc09y4uMb+UvISFqZVPW+2x1I/hpXflUnDUJ2+d1ukOPp5ThoEY3yrmeK7dxyuOucEnhQdkHAdh1pNP0JqifxOKDuUGylrFUipv4jRHQb7qoE/swdzDJ6dQ/O45egculOALLwi3EEV/HXJ/mY/BnxsZCSOdIt2a/Rz/Roi5Z3TLizPbiQxVGuTy8IMFotqK3YiTIvXbkzH3j+ZfzR6lAunaKX8kRrhhFTIB8FiGND8dlN7tV9rFl4cvj/NOC0xTdrbwC6mH88qirrRmV/lmuloYxtqMQLRfk/VKoMCEs5/8enPR8/1XIIvEJOuXsXiSZoFHxVB3G0/Z35kPVHFixJ7bC5psKhIdOZhsXxlhasxyb45PMY/3FwroyevsiyGDNWFM3r4kYZ0rl4i/fVlCNXd0qVx5QZYC6asd9dhnmACdqFRvIyX793Gk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Fxpz5GBxW+hXwwNOluPPe7AvVkXQqEQSDARtOm7GT0RPJ160a59SQgPOFGTv?=
 =?us-ascii?Q?KXrkuyNihj7i2vum20WaOtRhTYkXJLVKh1004aZLEATtyW3AeD+I9rVZt6bF?=
 =?us-ascii?Q?9S1RdZKato0dshVsgdWDt3udxN6jSXqENrCy+xX364AZuatGABm/zVcXhrdW?=
 =?us-ascii?Q?/FsL2iSM+bypzxVg28llxTXoS6o/XcD91asO8xHawdXOihuM6mtRSwDzqE5h?=
 =?us-ascii?Q?I6Euwu8n/5JRh7Oksi52qP/GIHAM+fsWVpYM2PVBXTyG548X2Ay8TNBC4s3o?=
 =?us-ascii?Q?WUc0vLvu+YSHGxF+ePMh04Hp3t0Dt7tACcaxiGMjCHUx3q6TAJ8QMcj85Eso?=
 =?us-ascii?Q?28g7lzNm6HHI06i39ONXPcrtgoXNax1YoL9mHq91HkVOJ+4Cm2w9M5LlEsY+?=
 =?us-ascii?Q?oGOaIWB+A4wGC/RWxZdrvJlDZyj1a472+bRdB49YaUKLRDl3bOW+U3O9bRnp?=
 =?us-ascii?Q?aC62effr3q25SoSYKC4gHCSIte35bwvm+ipARzglAjW5Kdq21rKhALFYYteq?=
 =?us-ascii?Q?lUf1HMrJLpuEoZUrqr0llj3CwhDdR2nflQXMvQp1CbO9ybUvGkdVgDpZtfnc?=
 =?us-ascii?Q?Bn/NxG5lwEkJXNjKJ3zlWhT4uqGjEd1dXjpPWPiqp7Mc4SwJqFU7bOL8EsNs?=
 =?us-ascii?Q?+cvj+KRKOpKxB0iI6buvzraDgM/ewGye+tw5U/zC+aNgm+JZdrCoO9iJMg8J?=
 =?us-ascii?Q?yIEiJHC8wjLznqYo+pzkNX5qqcDBFozUjZXnKDJzGSsMO17xsFDPc35LSsdK?=
 =?us-ascii?Q?3hdtIBZdhoDI5WTo603DqDaUIGYENBFFM12RIeJdBZiZUJm8U7aEfcwONePr?=
 =?us-ascii?Q?6Czar2Q0AW3dVNDOnAOxc33T93/yzK3p5/hor9h6gNaPvCc9XQCDwRJvikf/?=
 =?us-ascii?Q?GPxAFdUL+74TStOaAey4+oH1KaxJUDTGoYnN0FqEj9HMvDXh5MC7mqqO4ahR?=
 =?us-ascii?Q?T421Pp3aY2h27dobIeeQjPKiOaNxv89FeZj/yDe0y4nrX6lEmVo83v05t0rb?=
 =?us-ascii?Q?ozLiFYNjkvC0lqXL8/iOaY5xXXIR8aMRlzOcugKhQVc+Sljaj8a/5bRyfBlv?=
 =?us-ascii?Q?j8NuIxtuxN+y6z5x9sIDwfNI02TNXVKXDBWXs5Y/7YghVEmUESY5ziYYiUFn?=
 =?us-ascii?Q?3iGokA3Yr3pJ2bTEIwVS52YBfbGWdf8JOrAuC9L1YQDZevALw1M0UUAlwlIS?=
 =?us-ascii?Q?CtqcapYHbQBEFa4Z7cAwb7A++nLVwwx03RSE+o7tenKQCMbjrUr4bP9S1w60?=
 =?us-ascii?Q?LcdLjAHU8Oq4ZHMAaSnoBhp2DwkDfneZSB7DnNVfkHzWkza6HWdjkJD1TR4m?=
 =?us-ascii?Q?kZIitUlhWEi/4r7+Rs2sQgOG4PSE6txXMR2wxjXMUkoAk420bzGF4QLZZe9R?=
 =?us-ascii?Q?WXOFLKkbW1QcEesym8b2hKBDvInSQaAKJT7qNil51fqaEn5ax/nEICmC8dFV?=
 =?us-ascii?Q?hLro7S1VJdChTg9VWlOhSdz92o6WzoK8FKlLlYRcnDQbpviqhmNxY/oiS7BB?=
 =?us-ascii?Q?gAXEWVCZzxrq1w1g2QzPPu1JYq6JdEmzkA3b7Al9MsNoqY/a70vmStQa4IMz?=
 =?us-ascii?Q?UbcElSUq6Zf8luRrL/anpNonP747LixiQofpNLC4pire338fUD0O0R0f2yse?=
 =?us-ascii?Q?BSs7uvWgDdPhytZUHj1Xu3G1BIIHrUcPgNxSdV9wYH2xNKzFylon1md9kI40?=
 =?us-ascii?Q?lhpIoAgrOM6/dXoZnwn2FqnK5Y3UtSMsWSjxDCRrMZB5EPWEWsVUb9eDt9f5?=
 =?us-ascii?Q?cUi3GHnsNA=3D=3D?=
X-Exchange-RoutingPolicyChecked: AiU901t17JFCAe551NzqKcGOAF5bQ3S1QvIstaI9l0e62DfRVyl6fmKVfjx2Se07R2lrNo4aUoG3SuZuXAfyx9SHE7VOfeM6S1nTJzpstVq/pn3i8U5S+GDIu3/sP06MLWrVWB2kXleZFFPoX4QiKXqaXkYL3R1esnBxAlE6ImEXIlRm5fMLG1TscxQ7V/nSqqtpXOWKJCjXrcqkyzK1AhHoRqw5lHl4zmLouIpmLHXqQVZEXQSa3FaSXWym8Fa23xzV8cVZibZGFuAHK0KfqaJcOl48XirtMYxj8DqX0TX5rbJe6rCGEVWfalf+qBIUW6faPe6E+dbtN79tmaNzkQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: fb48485d-216d-486e-075b-08df5a2120dc
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:30:44.4798 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KrUxtmgU2HFYy+SM0CXZ+LR2KgjaNBhHeOo5dfEpfzjLeZCX9ZdG0/C7QnTBKWuWFMfFM6Q3nzYJ/BFaXQ7wMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6446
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

