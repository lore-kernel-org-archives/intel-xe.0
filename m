Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3F3606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HyrIBf/q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECB9D10F62B;
	Mon,  7 Dec 2026 19:25:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0388010F60B;
 Mon,  7 Dec 2026 19:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671492; x=1828207492;
 h=from:to:subject:date:message-id:in-reply-to:references:
 content-transfer-encoding:mime-version;
 bh=hxyPTU9jgp9umnWf0AsodAhfFaAkaM3SWvc8zXzxbI0=;
 b=HyrIBf/qqQprnYCIr0rY7WOMS/7lzwpsb8EAdo+GUIcshARTsgtWNFGf
 ZsDCmc/+WgSTqb0aa2nwygWFY2M0kabKkObhQLqhfQGb3topUL4gxfOHM
 tcTg3oZrWG9yyAkRjMsho9C/g+ZfK478P4GycESOYfTIeva2XYGop+/MJ
 lWv8vyUv2KJSi597P024E12I/ekIKa9qx6yN+QG0yKDuOakP2JUXV7dN+
 Z5adghBXsbTADdbCOLMrKS6xt89ZNVbMpxj6R+bl/A+a93gzZRlowtS/s
 AWDOeQ1Lu7RHeSYndao7e47Wgg9f/0BopokP92aghp8zvI0FiWyfOdpng Q==;
X-CSE-ConnectionGUID: pGSi8JY5R4W7PGRwe8+B2Q==
X-CSE-MsgGUID: Y8SUrItKTtGk/miqVk2waQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5514131"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5514131"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:49 -0800
X-CSE-ConnectionGUID: qdUDoks+R8GQGOdCYmW/Tw==
X-CSE-MsgGUID: 90JkLubMRS6/HfSaNvW3kQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14571057"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:47 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:46 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:24:46 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.35) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AO6w4/MBSv3jauNbNk+EhAY7Q1B06NvY2KlPSJNNO53X4W9hhbrsqjlvymAzSS91SOfnLPcRXPBBXpEQQ3YPvLldEFbMOkeFxdPNZMa2mB2Jz0MzwSXSApBQrTeDb3VsKxckavJqBJYeogCLNgekp28TmLQtPsTAcD95o1VCSPZOO4eUDxNVTxtLuxHDVJnQk37L1/CltzjOGJ4W05F1eT9T09EIYe+prKVEv9HNcoEIidRu/X9PUftwbiB6phg+D061P0lGaAHeYlVWaHU3+LSmbHyKRe6a/acjrHmBjvy2COmAw7/9BMpr/d7RPx6cSaBLBJVCXTYXm5rGgXwWFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hxyPTU9jgp9umnWf0AsodAhfFaAkaM3SWvc8zXzxbI0=;
 b=UtB4Xlj7J2wl7vEuThWmnS7JDIgzKZaWIhQMh3zpqkCgPU7fBY9yG6vSzHe5m8UQlK4fgEwCrR7Kj6MAX5ymnT1Ck9aq1jHZ2o049VddKlPXfoRSj204o/pQ3g4K3zLUUEHvuGVXaLMLRwPGYoItg858He8JqEjGqtFVFelGkwHjjdSS5HooeyXvmY2N3xf4xOrB1hD4xmlJy7XuSrnAB3S76PuNsq3mcJ1Cql1GXQM8BnNqnIz13gXHR5kOkZUnOAUGj3S7S24yXRQvfeq5GHkr1aHG6ZwR1vZXkNwmYWfoKCPE4jNksIycCu3NytyRb/6ust3aNKMNyT4uM/gGVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:33 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:33 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: [PATCH v2 01/13] drm/i915/dp: Allow rebuilding the source rate list
Date: Mon,  7 Dec 2026 21:24:03 +0200
Message-ID: <20261207192418.1584765-2-imre.deak@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: b1f86d73-abc0-42d1-8944-08df5497b8f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022115727099003|261021121427099003|261026121527099003|261022075727099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: H8Yd5bu2DjUvW0s7rVPbNpolILp21I0sENNsRmTE+AfcIeHS86HG+G30i2YE5Tkl/DD3CWY/TX3QMIgk8OV96gVQO91pbnlxQD2rIalnPV8rZAgcORvSz23eFhGLNNcG5PmOIjM+kQ8VzRKi0aC36rPFprnKU5WmccR7uDOnqoYka7EFIMz7zdeHyRyq9HsmdlUs8VNWgkkem7ZTu6Kj2vgsZkjE0cQWUjFKhmd9GbnLl/KazRFV3XZpVDnPKcpAa3zvj747lWS8P6kpEe1xGshmIoi91x2Hf/6nX5/d4gG8ntqIEg/P63dT+pxEhjHkgD6L3p8m2HN4DSdTi4iCUpptJO3QU2b9kwn6hU1VSc+/miM6cnyrszD5cZirHhSNDXcitNW/JIqgUfiuGEf4Fh1WQCmMlO/cCciUd5M9Wi1BJX0pC4oeMVOLRPAXuCsTI+n8vrTCH72nqLWF7ArEKDtTYw57eaUIagNAFfFob1cIcALh3aO3y2FHQDprae8ug9Vddw/tYPNKfBYqFfkeAogDxGD5ja1sa7CaPCEAGoiQf8tPbBiB6e+OspxhNysrwO1KMO6DpEumSlKGuq5oVouw3GwBxrdiJXyiGQFtubeFkMXbWWjKCqDqO7JSxx8RfXMwfAkV5ebJlG65bkKmQbzhc8sDx3x9vWEN9lqtmL8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022115727099003)(261021121427099003)(261026121527099003)(261022075727099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5OcKZVB9qc0HmJHxYJLX8exIu2N/vgKpguSHKeVSbYaKq2rp2eVUEUEfjwnn?=
 =?us-ascii?Q?X1ujDCTbh3PTENVJ+jMcxZgI3srFh8WhLDNOmEhvi7MsFeETvjuRymhyMj8a?=
 =?us-ascii?Q?QIZp+6xOvx408mAxsgUSspQQH+AgA3e9zzeOPlhIarqZgfsmnttq4twVPuqU?=
 =?us-ascii?Q?JIXDrFJNJVoD7lfLl4TWVr2LzpsWmZUj4DmXfZTLrj+QogfeGRYm1AjX7SyQ?=
 =?us-ascii?Q?LJ3dmc2a8hsmEx45JzVq/XIJDxM/frUYEQEXgPWxhvRYdwMuo5o0/XesY9CU?=
 =?us-ascii?Q?jZy112WxFbPz2c5MmB9q7evNkr6+rxEe+zU8FelQhfooi2SCSeJQV3k6uAtU?=
 =?us-ascii?Q?xCT2lCpYtv5/aGG6T3qyrUMybsLjHwZU3Yjl5XYpl0JHE8O2eYYnDAg6tywG?=
 =?us-ascii?Q?nc84RdRaEnQL3ePcxvkhrpM99rX03gT5RWrULe1MgKK3RnvhthHq/qrKGbUw?=
 =?us-ascii?Q?MwerhpPL9+HZmrkLo0rEDzcO3PjHHNWDe82Eswovndxhx5A5nPK0Str1FuZJ?=
 =?us-ascii?Q?a4bOXodsei96rWpdRA05rVJ/dYgAiyWKtmhwndAabWTvdahghhyfy0rpLDWQ?=
 =?us-ascii?Q?YCgj8nxpvyZLHl1FwiSwBmOtRz+loz95Mzw1L/cFJFA4LXDkK1TnZ1h8zt8y?=
 =?us-ascii?Q?mupBj+fTVtN+AHpTcTJtX7Me+eh+S0rmwusL5gcmnVcdLFvaAfmvA2iDtUlJ?=
 =?us-ascii?Q?TEfcoVNoY+rdlt79sPNt5q7X69BKSjCQBOBWxVdp7VDTKS/p998i6RJ6xnFa?=
 =?us-ascii?Q?BHr+4x18sexOMDBjyI/Yp/S9eztymhQ9wqNRrtEVzKrwUn14hfqAXmBK/sut?=
 =?us-ascii?Q?y9dQ2HJEkXPDXrHKOjbvNzwr6wNuqVf0a427eU+H4ZojhZTjAvFRG/3b/KoF?=
 =?us-ascii?Q?gdgoMu7oagfvUTikmD6kOjmj0ulrAmwnnJe9mknm28FT5J2UkwtZNfCcBNaM?=
 =?us-ascii?Q?i6k3mYDETjfRBHhomr6bv4h1rwKAXwCuxqTwl144t4VV6ThSPNJAqVZCPxZA?=
 =?us-ascii?Q?2Bs7btNrjbPAF82hPCM2LxF6GEdp20VKLMeNYwC6ayEf2qCO1IemrSJfpKR+?=
 =?us-ascii?Q?b5zDFg/egx+bT7iVb6bvIrO+fC4KT9OTT7wMsAtIUw5RPFj2rb1FkIFccaM9?=
 =?us-ascii?Q?AOSnfLy/xvFD3jRr/tlhow7wRAwGU07uLO7TkP5EKU+if+Sf+KI2BMl/HooQ?=
 =?us-ascii?Q?XfpSKRQMmDL/FUZPqSDmoBe5Qs+db7VeFC6wImL+cIc60empoa97nhl7YZq4?=
 =?us-ascii?Q?EJyTJSjdY5F7+2iEJC/aruHQ1Z39lxhOJsvi7IO3LZl4rhGf6uUqHWgQ2OHB?=
 =?us-ascii?Q?lFq+OkfA24EAGD1433P96lDtvX/wPJMfOjhjxRk7wUGQsh6/a0s6V5XeEXtZ?=
 =?us-ascii?Q?w1yQQ2twts/rkacKLDNGfjb79nueJLIzX+jOcOO08EJuOftaAULNvC4aUEVH?=
 =?us-ascii?Q?Czrr+2W3a/n8cJcusL9AM7Ob5RGFcuzL6FyoTb5ygE3zCIWVduPhbuoLHpUo?=
 =?us-ascii?Q?VSeEbbXUSTBXHCjFNkrhPHhurzwNynua167dqs8+q5FjBbciMkG+kETCtr6N?=
 =?us-ascii?Q?jiN6eMObthfCUG6jhQfQPG1EqxmRPlPTw3XCU+aBmr5zymYAJZxhLABUrw01?=
 =?us-ascii?Q?m8KUhBLEmLCXPlrzxBsB1/NJabNtTrLAMNSCq1WF07HVrgLoK1CUUAglfN5+?=
 =?us-ascii?Q?WIk6STbxnPuToLgc7gUBGQYF5z5V62uHXCbvVEuoK2VWw40XdN7qNHwXc1bW?=
 =?us-ascii?Q?UjeVI2P6Vw=3D=3D?=
X-Exchange-RoutingPolicyChecked: ZxeuKSI2idGNITeHe2CCRgBcwBblnv3AgOx0DU8qqMMhSiuVSzEJmykPIBJ9I/9sI50g9uQrBRIG7ebq1u923LUIWfaSF2A+DuiBOd7Tbz1RQVqih+KCw5zzMq4azVDEKuxq4WezvJSz5Xra6ALhFFkOXJuuxh98jai/GrudHqszH8V0QbikhCx68/h0IBCNk0vktnFBl/zD4jmQXb1w4fddLXUiVsZQJHjZi6wilHAQRy69mDXnDAYjOYD5z5ZxOX0d6bgsukuLi3yATDhghSURF2j1XqRWVpuBkbI51sDyQH1QsBV+txQXPIp09HGi7KViRPVN+E/6JlWiafMGuw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b1f86d73-abc0-42d1-8944-08df5497b8f6
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:33.4083 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t+2z5g1IV/FGfV9ug+tTZzO8qVpTqVmmyCiweXUaE7TTfWUSgHLNPDQUBxOmipKrKnHtrEerTGoOtQ02uH3v/Q==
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Follow-up changes will move the handling of a legacy PHY to a different
encoder, requiring the source rates to be rebuilt, allow for this.

v2:
- Clarify in the commit message that only the source rates need to be
  rebuilt on resume.

Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 7 +------
 drivers/gpu/drm/i915/display/intel_dp.h | 1 +
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index bc7d86d83cc91..13d96715c1ef7 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -549,8 +549,7 @@ static int vbt_max_link_rate(struct intel_dp *intel_dp)
 	return max_rate;
 }
 
-static void
-intel_dp_set_source_rates(struct intel_dp *intel_dp)
+void intel_dp_set_source_rates(struct intel_dp *intel_dp)
 {
 	/* The values must be in increasing order */
 	static const int bmg_rates[] = {
@@ -581,10 +580,6 @@ intel_dp_set_source_rates(struct intel_dp *intel_dp)
 	const int *source_rates;
 	int size, max_rate = 0, vbt_max_rate;
 
-	/* This should only be done once */
-	drm_WARN_ON(display->drm,
-		    intel_dp->source_rates || intel_dp->num_source_rates);
-
 	if (DISPLAY_VER(display) >= 14) {
 		if (display->platform.battlemage) {
 			source_rates = bmg_rates;
diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
index 92794612c0bce..98185459dc332 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -58,6 +58,7 @@ void intel_dp_connector_sync_state(struct intel_connector *connector,
 				   const struct intel_crtc_state *crtc_state);
 void intel_dp_set_link_params(struct intel_dp *intel_dp,
 			      int link_rate, int lane_count);
+void intel_dp_set_source_rates(struct intel_dp *intel_dp);
 int intel_dp_get_active_pipes(struct intel_dp *intel_dp,
 			      struct drm_modeset_acquire_ctx *ctx,
 			      u8 *pipe_mask);
-- 
2.49.1

