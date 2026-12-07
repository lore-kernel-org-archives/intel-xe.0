Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F73606A32D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZPJhhpdG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE5E410F634;
	Mon,  7 Dec 2026 19:25:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE1ED10F617;
 Mon,  7 Dec 2026 19:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671497; x=1828207497;
 h=from:to:subject:date:message-id:in-reply-to:references:
 content-transfer-encoding:mime-version;
 bh=QOesgUlBjdaXzOIU3gtv7puX+afb5JqAb+1ekK7MeG8=;
 b=ZPJhhpdGHj0da7rV4+6saT1pB53mXlgKgrZ1Xqssz+4puo3rBi2EeH0h
 hAK2SYtKsr6pFNJsJzChuh4DkXLzHkn31RXYBOCMxuKwEuHLvZb0ZZVrj
 lxzzcSd9ijDCc6k+giMfCqxCFz5pDiiVkuaEGOP/GYCTrXoa4tV5mhNVl
 Yz4Ja24YhaVe1ADfkriYtrX4uzCLxPq58uRZy2zNbAXYK/rNWvB8lw4a/
 3DGUw5XwYxkXpuwb3vmReOFfk//Iz5LhuGKYyCR4p2t8BY+200LuNIomi
 +FiPlrliCk7F2DYqD8qVgX0+lK4mLnBi82N9MIL6LRatsrpVPA36M0PRs A==;
X-CSE-ConnectionGUID: vKk7rxMwSlSBBz6Sl4Objg==
X-CSE-MsgGUID: 1158/NuDTfCXJWmrhty+PQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5482975"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5482975"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:53 -0800
X-CSE-ConnectionGUID: wYEHyLuqSaSX1Ov2ZDCJ6Q==
X-CSE-MsgGUID: KhGXL3JuTue8jSuDg/vm8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14898165"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:53 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:52 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:24:52 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.35) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c3LY3SJZ6/wmEvVLgKQEI4CSVEdy6P0LRv0blkxp4hnczureC/DPuPg8BeZW0LNmjX60bfRQQxu4nBlMcPXaVWNPvMsAsGuysqcMOj+L0BxiA2jrrTReaB9666kB7dgVNKER58ewZ8X/jImzA/zmk76s9EGWSyhO+w6cv42HXxepz6dQzZMGc6BtGO2m8IJ1u7tcLQkXEffMcLIa0dl2QVqiqpMtezS6WuXnioImpBu6Ud94C9aV5Vkb9aTdStz9Q/A7jsCDNpijXF4nz4A4zn9zL9msrFds3m9xLvNJZHOMfoaibsvKmIZxbo0Qv445THazVYwvhe8jogt91OANXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QOesgUlBjdaXzOIU3gtv7puX+afb5JqAb+1ekK7MeG8=;
 b=mOBoFWemVNPuEcIYciDNDGxbgmH1dwKrxN7PW7eggC11Zrry26lvJKd7+dyXuchJeDEu8kY+AkLJZKj8OMLPoE248zfuwEhwhjwBZhH6HznvewBDqQjAu51+rWCvBq7vcB58+zTV8lx4Kw+UbfsFHZxfkl3aGsOz491/X0o+esgyRqHnajU8+n8/eLUDmwFgs9wCMGcQYrynPpCk7Dal7NlPGxosyyuoomps59RNb3mINoW8bUXOtELtgsUUBvrqL7J3T1mLJsIvprp44y9sUudh7zsK5Yax32yBBE2lhuvoj9k5ETnqmhpYf8hjcW0phY53SqEg0bjHtp69W3cg8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:46 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:46 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: [PATCH v2 08/13] drm/i915/hdmi: Handle DDI mgr pool DDC proxies in
 GMBUS force-bit debugfs entry
Date: Mon,  7 Dec 2026 21:24:10 +0200
Message-ID: <20261207192418.1584765-9-imre.deak@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 75d603b9-b4ff-4677-eea8-08df5497c06b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: aEA+HTEWevFf5D1ICsJp6tuTjaKuqG5yPUCzeMckFLGLrK4lkCVbg40gQN6+5H5TG/6/MXLg4JdBD9C+t5NS48/gOYAdhPy6ZKMoDOpn+I8YAXcSsSQldeJlid4OTIJn0RwSnxMWf0A2E/RUtKzx0IHbMGRQmcSbDWvh9QTmqWrHLsu7tc5E0D3fefb0+foL9mt6MLvkY4wLB//CAF37QyvtOHtSXsXA5pXhKJU9ZszpJOtyqfnyleINc8h0l1F0WrFgp76NIarrPFH/6i31Hh075RknlCUHNOEOanNhHG+Wl5wCYb5xH8y7uD38W+fMUy/RzAeIdxtm+JEkTsshq4z5thBmPrGjL/bdsMYMfXJEVwt1aY6fMA/mym86cF19NgALbj2tGW1mMR2QtPHi7DFbFUb/uW3bfJxg8FFqiO2jDRSOlhB6wyXZjuZZR1SzI34nHPw5DNb1NFjagj3nsbEKNVBCP0+L1aI+39QzGvW7Ol2uGXipZKNeWMqmPaxqlup0YmkY3aswA5FPpx4rREiOrgfbya4l6iF3HXuBx4oWW7KDoOTIIf1ZZ/DEcfzJmFDE4mGHJsb3+O1lStBtlGS2IPBkhFH0neAunPBLCecRKkn8L8AUaJw8TI2EM+JLzIXtIR1p9vCg2ZSJawePcvG703connuQTnwe3ioosrs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ri86j9JC5kQyCVK5coB0fwAphl/R5eh+Q7q1Ued9ZKxSmaItENY12wQxicyT?=
 =?us-ascii?Q?YoVrXLh1S6EvGyoj3jJx3J8KN/uOaIKcMeGqy/duBAVRmkdt70eeMEx26fkl?=
 =?us-ascii?Q?V3M0EW+3N8WNjkI2a6e2ogN2Zx9FyHCVWw5o6b0Z8oFXsbif5R4BjSiXmXwq?=
 =?us-ascii?Q?cgLe3yeyb741H5eX77uYwRWLqYAOezbt9u31/raa6II/OrEknsGeHTlx4X/8?=
 =?us-ascii?Q?bOVPVMiyEGE4d3TI+pTSWuG+0FwCgPmPNSFnrfeVwvc1Mz2bSlxjN4LADQPX?=
 =?us-ascii?Q?ZnRqroAHSWbI26Wa5r21Kxy5ly6Le0upv6woz3J971LzP+CDbSugunOFKLCD?=
 =?us-ascii?Q?xDv2FOReif6Zl9hG1Q/WdXu/El3QPiv3xORDFX1pEQJcknpRLDmK0l9lHr4V?=
 =?us-ascii?Q?Mks461dcnQ35HbIy9PnLN83l2iIYopNvBFtH6d6JLjwlb5PsAlyBhhu1p2ih?=
 =?us-ascii?Q?4p9JhyXkJxDY6pQMEFjO0sFhttLTQqLPhiW8B8UEv7OyOYYNtqqkrTWWsbAJ?=
 =?us-ascii?Q?I3kBLwbvU7NtCV5bd5WvgOkFV+r8XoDcQU68R5OQSNAiaG8Hq0TENh/oPbXp?=
 =?us-ascii?Q?KdP/WOs+YfiDakQVqE+t9EQP/PT640oYmmj6D/k+AwXGhZzJpInpg7G9Ejec?=
 =?us-ascii?Q?CcM8HhnAet1CVXCFFcn8cYCGjVIpyVND6BQxbC1Gh2CUi14aUFhLoRraSWaf?=
 =?us-ascii?Q?LXT/NZJORKYXfVlApWU07go4esZinWV6HyN1D7Pnipo7OJfzGouGyP6GBiCY?=
 =?us-ascii?Q?5S+8K7wyE7sPXGMOUZMoTlSC5p6k+keXul8QuXDMaWciwBX8N4xCbBERAmEe?=
 =?us-ascii?Q?vXLtmEZUucahfcAPMq5T/bl1oBZsqem04yf6yM/1nOgctr/xkzzlFnDIGgig?=
 =?us-ascii?Q?5HMhGcyaW1kADS6niuYMAs+gFswbXo5BGYO7rfH3Fn5k1/x9rVMrqeYm3Fhy?=
 =?us-ascii?Q?QkeNHOnoC1F8TpBznM5axnO1aYLWMbHRiLwe1XnObDlq48o7cSqREQs2PQpT?=
 =?us-ascii?Q?s2vkr8KQanzgYwLTPfvS5UT0MYNqVg04+6MJd+e0t9wdnthSlpAlXLbrJZQ8?=
 =?us-ascii?Q?PMrfE+I8FDnF8EsFd2P66XHJ3zHJh8boBEfIFp20DSzdAzZA2pwgdPrCmTFB?=
 =?us-ascii?Q?S6QJ+95lJ/HUo3k03y3zojL+4VOWXM66MZgqpiNGD8HEF14ZWVIbq/RDiA5d?=
 =?us-ascii?Q?easaf2hLQHjrOCue8qw3pYC/MxNYDeZKGfoKW/VDeu7vXmBVfPBY+9LmZCpj?=
 =?us-ascii?Q?lZbrSkqvZz3xlfZbElMZu6hRCKcQTyZeh2L3yP26wC8tRVEDA0bu7ogBleqr?=
 =?us-ascii?Q?YR1wvROHqQhKH5EpEWRYeBxj8hL4uCl1zWiaeqH29S8aKHZV6QmNFi36Lhyr?=
 =?us-ascii?Q?RdPyD8VfIGsKlipkp0LummH1BpBfnNOYvymVsMe2A/GexPcnxieBwhAp4XpA?=
 =?us-ascii?Q?Z47shonKWM5dtQ8Dn54OhxnPLeQE1Oqvl9TN9ltc0PzHAte7JPakFngQr7AD?=
 =?us-ascii?Q?etS6GnwcuydDhsX7Xp+9GaHvRlALnCVDekLWnkperTRAi6ip2I5Tl2J8ghCw?=
 =?us-ascii?Q?7QVHdXwnZZZfM7LVYvJtFLE2sIoKFsIUNL6Vn4FHGL+9dU/CJynKA4mUCIM8?=
 =?us-ascii?Q?eXHItEh8U2UFCsZQLTjV7v+4111nLMLeSCEP/St1sa2vyj1wsy/tu9Hc/Kg4?=
 =?us-ascii?Q?9lkUrqANRSUzF2wW9r4RY2j8y5PNIdoRevQt0K8GQ1ROM3N7ycJbSlGKLZir?=
 =?us-ascii?Q?PY0IlcrkOg=3D=3D?=
X-Exchange-RoutingPolicyChecked: Iserp0i7+xP2fFBEv7KgVWhI3N6yI270uDFF7UnEJObnnBhAKB8GUORME9jhcnhTI+KqHrA8WmcMfYY3IBmTTiGygMaGzg23SMYdzSRWrVJySVfRIgb0thPN+w5mXEu6hJfWw1V9P1pojyP4vIiAJwxi4TIxne1aab+EoLEIKdaJkJG+QcTGkeS5yPh1fI7ifoLMks7NRgQNrN5GJzWO2uA26YgJoeO+3TfdXe3MljxGbsmlusU00U2nNLsdH5dniuWE/7zs3CtXdQEBLUFpgi9S9CWZivfyCnp1w7yMbzbcXoX9/LDrHxcCgPN3zzl2ifsv47O5B+WbgRNZ6Lsa6g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 75d603b9-b4ff-4677-eea8-08df5497c06b
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:45.8326 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C+qPnH4qoVhqKsoTrGGML3K1LRxnRHQuuHqyfcA8TNY+YexA9pPUayMn6MnWR3jrvGQjEY1dMlA4ug6s/2J7vA==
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

Keep the connector's intel_force_bit_banging setting across DDC route
changes, even while it has no backing GMBUS adapter. The proxy's bus
lock serializes debugfs updates with force-bit reference transfers
between adapters.

Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_gmbus.c | 38 +++++++++++++--------
 drivers/gpu/drm/i915/display/intel_hdmi.c  | 39 +++++++++++++++++++++-
 drivers/gpu/drm/i915/display/intel_hdmi.h  |  2 ++
 3 files changed, 65 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_gmbus.c b/drivers/gpu/drm/i915/display/intel_gmbus.c
index bd2fa6888914a..d28e4c9207f3e 100644
--- a/drivers/gpu/drm/i915/display/intel_gmbus.c
+++ b/drivers/gpu/drm/i915/display/intel_gmbus.c
@@ -42,6 +42,7 @@
 #include "intel_display_wa.h"
 #include "intel_gmbus.h"
 #include "intel_gmbus_regs.h"
+#include "intel_hdmi.h"
 #include "intel_parent.h"
 
 struct intel_gmbus {
@@ -1076,13 +1077,18 @@ void intel_gmbus_irq_handler(struct intel_display *display)
 static int intel_force_bit_banging_show(struct seq_file *m, void *data)
 {
 	struct i2c_adapter *adapter = m->private;
-	struct intel_gmbus *bus = to_intel_gmbus(adapter);
-	struct intel_display *display = bus->display;
 	bool force_bit_banging;
 
-	mutex_lock(&display->gmbus.mutex);
-	force_bit_banging = bus->debugfs_force_bit;
-	mutex_unlock(&display->gmbus.mutex);
+	if (intel_hdmi_ddc_is_proxy(adapter)) {
+		force_bit_banging = intel_hdmi_ddc_proxy_get_force_bit(adapter);
+	} else {
+		struct intel_gmbus *bus = to_intel_gmbus(adapter);
+		struct intel_display *display = bus->display;
+
+		mutex_lock(&display->gmbus.mutex);
+		force_bit_banging = bus->debugfs_force_bit;
+		mutex_unlock(&display->gmbus.mutex);
+	}
 
 	seq_printf(m, "%u\n", force_bit_banging);
 
@@ -1095,8 +1101,6 @@ static ssize_t intel_force_bit_banging_write(struct file *file,
 {
 	struct seq_file *m = file->private_data;
 	struct i2c_adapter *adapter = m->private;
-	struct intel_gmbus *bus = to_intel_gmbus(adapter);
-	struct intel_display *display = bus->display;
 	bool force_bit;
 	int ret;
 
@@ -1104,12 +1108,19 @@ static ssize_t intel_force_bit_banging_write(struct file *file,
 	if (ret)
 		return ret;
 
-	mutex_lock(&display->gmbus.mutex);
-	if (force_bit != bus->debugfs_force_bit) {
-		intel_gmbus_force_bit_unlocked(adapter, force_bit);
-		bus->debugfs_force_bit = force_bit;
+	if (intel_hdmi_ddc_is_proxy(adapter)) {
+		intel_hdmi_ddc_proxy_set_force_bit(adapter, force_bit);
+	} else {
+		struct intel_gmbus *bus = to_intel_gmbus(adapter);
+		struct intel_display *display = bus->display;
+
+		mutex_lock(&display->gmbus.mutex);
+		if (force_bit != bus->debugfs_force_bit) {
+			intel_gmbus_force_bit_unlocked(adapter, force_bit);
+			bus->debugfs_force_bit = force_bit;
+		}
+		mutex_unlock(&display->gmbus.mutex);
 	}
-	mutex_unlock(&display->gmbus.mutex);
 
 	*offp += len;
 
@@ -1134,7 +1145,8 @@ void intel_gmbus_connector_debugfs_add(struct intel_connector *connector)
 {
 	struct i2c_adapter *adapter = connector->base.ddc;
 
-	if (adapter && adapter->algo == &gmbus_algorithm)
+	if ((adapter && adapter->algo == &gmbus_algorithm) ||
+	    intel_hdmi_ddc_is_proxy(adapter))
 		debugfs_create_file("intel_force_bit_banging", 0644,
 				    connector->base.debugfs_entry, adapter,
 				    &intel_force_bit_banging_fops);
diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/i915/display/intel_hdmi.c
index d922987433747..8627e7c3cb1bd 100644
--- a/drivers/gpu/drm/i915/display/intel_hdmi.c
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
@@ -74,6 +74,7 @@ struct intel_hdmi_ddc {
 	/* The proxy adapter's segment lock protects the selected GMBUS. */
 	struct i2c_adapter *gmbus_ddc;
 	struct i2c_adapter proxy_ddc;
+	bool force_bit;
 };
 
 static struct intel_hdmi_ddc *i2c_to_proxy(struct i2c_adapter *ddc)
@@ -98,6 +99,31 @@ bool intel_hdmi_ddc_is_proxy(struct i2c_adapter *ddc)
 	return ddc && ddc->algo == &proxy_algo;
 }
 
+bool intel_hdmi_ddc_proxy_get_force_bit(struct i2c_adapter *ddc)
+{
+	struct intel_hdmi_ddc *proxy = i2c_to_proxy(ddc);
+	bool force_bit;
+
+	i2c_lock_bus(ddc, I2C_LOCK_SEGMENT);
+	force_bit = proxy->force_bit;
+	i2c_unlock_bus(ddc, I2C_LOCK_SEGMENT);
+
+	return force_bit;
+}
+
+void intel_hdmi_ddc_proxy_set_force_bit(struct i2c_adapter *ddc, bool force_bit)
+{
+	struct intel_hdmi_ddc *proxy = i2c_to_proxy(ddc);
+
+	i2c_lock_bus(ddc, I2C_LOCK_SEGMENT);
+	if (proxy->force_bit != force_bit) {
+		proxy->force_bit = force_bit;
+		if (proxy->gmbus_ddc)
+			intel_gmbus_force_bit(proxy->gmbus_ddc, force_bit);
+	}
+	i2c_unlock_bus(ddc, I2C_LOCK_SEGMENT);
+}
+
 static struct i2c_adapter *hdmi_gmbus_ddc(struct i2c_adapter *ddc)
 {
 	struct i2c_adapter *gmbus;
@@ -158,17 +184,28 @@ void intel_hdmi_set_ddc_pin(struct intel_hdmi *hdmi, u8 pin)
 
 	proxy = i2c_to_proxy(ddc);
 	i2c_lock_bus(ddc, I2C_LOCK_SEGMENT);
+	if (proxy->force_bit && proxy->gmbus_ddc)
+		intel_gmbus_force_bit(proxy->gmbus_ddc, false);
+
 	proxy->gmbus_ddc = pin ? intel_gmbus_get_adapter(display, pin) : NULL;
+
+	if (proxy->force_bit && proxy->gmbus_ddc)
+		intel_gmbus_force_bit(proxy->gmbus_ddc, true);
 	i2c_unlock_bus(ddc, I2C_LOCK_SEGMENT);
 }
 
 static void unregister_ddc_proxy(struct i2c_adapter *ddc)
 {
+	struct intel_hdmi_ddc *proxy;
+
 	if (!intel_hdmi_ddc_is_proxy(ddc))
 		return;
 
+	proxy = i2c_to_proxy(ddc);
 	i2c_del_adapter(ddc);
-	kfree(i2c_to_proxy(ddc));
+	if (proxy->force_bit && proxy->gmbus_ddc)
+		intel_gmbus_force_bit(proxy->gmbus_ddc, false);
+	kfree(proxy);
 }
 
 bool intel_hdmi_is_frl(u32 clock)
diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.h b/drivers/gpu/drm/i915/display/intel_hdmi.h
index 9d93bc4dac597..b4f5e0a7c4f86 100644
--- a/drivers/gpu/drm/i915/display/intel_hdmi.h
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.h
@@ -26,6 +26,8 @@ union hdmi_infoframe;
 
 void intel_hdmi_set_ddc_pin(struct intel_hdmi *hdmi, u8 pin);
 bool intel_hdmi_ddc_is_proxy(struct i2c_adapter *ddc);
+bool intel_hdmi_ddc_proxy_get_force_bit(struct i2c_adapter *ddc);
+void intel_hdmi_ddc_proxy_set_force_bit(struct i2c_adapter *ddc, bool force_bit);
 
 bool intel_hdmi_init_connector(struct intel_digital_port *dig_port,
 			       struct intel_connector *intel_connector);
-- 
2.49.1

