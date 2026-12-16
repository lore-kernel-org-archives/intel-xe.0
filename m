Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB693606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jKHChDhh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CBFD112BB5;
	Wed, 16 Dec 2026 18:59:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1B38112BB5
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447579; x=1828983579;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ehcPTM5407v3yV2Y7tVLxj/iHAeaAbzD5jYRUcScN2I=;
 b=jKHChDhh141bT47umsWiNz0VfI7rXQJMux47giJAgeqntDbn0P0kvUlY
 UEFfUhgWWoY+iTWfA18U+y/GYMwpbWjUgWph/AE4Ub4ijsF4nGr+kCl9h
 8kDf6jmSlhpX+ltb2DhccBjPx6iWWTT4U5uFZLZifknBld6dDDYE3cUbQ
 LKRNC9j3RxaIcjfeI4S9z8VloUe6nrbuSThAKoMVxmPaa1Hxy0obmQrGd
 b1+2z8X7bmVX18M7NTWbJS7RqNTfM46JhBfkNdhxWVRsuQEzWn6qukyUZ
 C6tUGDC5riUlVe20HCl/n8FJidnQruqitIVdI+jVTsSn78xuO2O6gu6Go g==;
X-CSE-ConnectionGUID: 2j+elTgfQg6n1mp5V7ls/w==
X-CSE-MsgGUID: 9rrZc/igTTe3LpB88VAz0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6552780"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6552780"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:38 -0800
X-CSE-ConnectionGUID: nlTfDYdHSFyRoJLMWjLwzQ==
X-CSE-MsgGUID: ODvd/V8DT8WuIkJxVEcr/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17216503"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:39 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:37 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:37 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gXen2tXXxKtLTAWI2Lyqnd5GczeqYZNL7NGBK0oVKLVcsct4MAlJ3G9G6gfkv2O45EYTjgWK885wujmwgDTn70FHW5LE1MV2JsQlBnWlqUH04qH3q+ZkSYx3W/xQ51tGafX+q8S9DaltutDtYXHNyNmNUmqRm7EkEmJ4OkhLlcM6Bu1eq/J0OKMfgAyMFEcegaqlXwaDECGj8VqBEUOzW6297RKGO+At5n4sUVafyVf5wm4wvGybNACC/QzlqOog9VEvg6TBTgpifiOgSSUrbw5Achmz4lykVhVaM4FdqpltSXQKqFIWymy/46x4bUkqV0C7wRx1s4syPXtz9zw5WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ehcPTM5407v3yV2Y7tVLxj/iHAeaAbzD5jYRUcScN2I=;
 b=O8otlRIzzsFuPv0KThJn7E3AKVgaL6TKi6WQTe3BonG18sVzju9C3v17vg7NvqcPjJDDi+VC5PqWCDgnp6abXZH9tHMzHV+TdQ/OFMdHxJFzocNXEbySHscLeCGx2OmKJdcESHgsE8mJhBioz0jGFQQQfjT1cE468cSTf4OyYRc5YQK3BWhFE316Pgq1+Lq+LwUdarjYGPHipVlDSkFIA3jUyKt6AcMSJCDzU5qLAkRYcop88ZRnVBzO+qnuNNkZNCpRXZdVMRwFyfGFAoJcr5FEsJDI+Mb1IxY1zZXtaooNIoXR3+WEwNj3REo9qAf8vxeRUfi8HtVThfGBz4PX+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 BL1PR11MB5239.namprd11.prod.outlook.com (2603:10b6:208:31a::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 18:59:26 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:26 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 10/15] drm/xe/pcode: Read the pcode version as a PMT sample
Date: Wed, 16 Dec 2026 13:58:13 -0500
Message-ID: <20261216185802.1920764-27-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0368.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::13) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|BL1PR11MB5239:EE_
X-MS-Office365-Filtering-Correlation-Id: 19065d56-4a58-43ed-e7bb-08df5ba6b4a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261022105027099003|261022115727099003|261022075727099003|261021121427099003|261102123227099003|261022113327099003|261021123027099003|261021135927099003|261021130227099003|261021133027099003|261026121527099003|261026140227099003|261028144727099003|261026130827099003|261026135527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8NB4jLjH9FItSLSuOBS1H9y5GJ+cwYu7JlIkzLMt6JFmsE7yLrXhmBpio7M3HjZNVfoJOXYypOi8L97c/XrbBRVnadWBTjx/2MiIyh8WU25IYSb//WQwhQCDOaj5MuGiMGCco38N9Etm6RjsccGbMytfEpbpYlK+w1zqPSjO+5TvpdR2yiEdxVpY6pwYn39bLisOThyjEA2OQlEc7QK7xkvXp6hxa/4L84qWwvcdLc9iBv91YlXB1tqQsLYhaB75fH4SZ1LPo7Zq59xh+nBMxYA663hUWQVpX/1aG6BuQFk9e/jhVZvh4mp38/GMBC7gCIEHIxjzkMHZIgRp4Ac5nwnPBTJtpwXrfmd5P2y6GPvxMkvjFEcIrlATQDnL8qfGXlk4zTYYMjyqJ3SgCiJ+mQ8yF9KyHIj31THPIHyfxZTf7tDGvBL4MScFApCUtaG+15EtHWSQ24Ea84OL8yfRrEIA/KBHO74yALFWfhWl48iBsfTF7/H8OPcLWHWMxuBOnB5N7GNtmPqm8VjS7yf9CUxI6kABD/1n7I92FCtlIgsQxkPit/s3anZDfaZJdiyZ3rIW+emSl7Aa4w4B2XSk+RshaTA2Taz2W094Y2g62AxX5lpnsYiJ7O8GZrwRRpwzuimTA8k9ywUQbkoTMz29zyGrTkVXhk57qxxy5FKxNQc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261022113327099003)(261021123027099003)(261021135927099003)(261021130227099003)(261021133027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261026130827099003)(261026135527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WCys9ypHyYlJix3dy8f9SXYsfTXufA+d4aUqVgG03d/izfG8qaomsjOhTaP+?=
 =?us-ascii?Q?mmD7wm9vTIggTbAbttP7mmyrJx7FG99Pi+pVXfvjh07flXYwKqJ7WKMVQTX/?=
 =?us-ascii?Q?6dt0eIFtlIhGMODXrqaGMw+ypp6k423uXbAV7aJjuzKCY93cAxB0m+QDrCFN?=
 =?us-ascii?Q?LFDy14EwDW3sygyAtKDPvUDNwT22PgrEqx2v4I2jw4OUVtV3TjN/aVPLHzY+?=
 =?us-ascii?Q?eivHv4rwvBqhjGpyC2BpmfuV5DuZrpLF8ZYjb4u5jQVe96yKWTlOFUJJ0h/q?=
 =?us-ascii?Q?6LrzpTmkOl2Y0TNjvDwkb5OJvsI+5YECjCeq657o3QOdxz8bnvLuQornhf1o?=
 =?us-ascii?Q?Se4uyCfbide+0ZuFf/7UxxbnsY4fS9XY/gXPkAU2X9URFO1ZI3PIae028woi?=
 =?us-ascii?Q?jEi9alEV41Kz+WELh/JJxB1x0OMLg0BMliWClcN5FNNmyEnYbtOxthw5RC7k?=
 =?us-ascii?Q?J+H84hbSqNeiJA0LpCSdmE+gspJpjJfMDdyoHNgoofp6WrXK/PQNEdNpbouR?=
 =?us-ascii?Q?W5HzzzgWrqX+QvSv2z73OZsZAk5LDj+0aKVUARLEkzfOXjjbTpOm29h1KcN5?=
 =?us-ascii?Q?NmmYrph73vaWcqn/0fcZgyb0ifyL8UswNcgy2bxITbNtdz/cJJ6JnK6w6ZFa?=
 =?us-ascii?Q?bd4EY9dgrs3VxVQcgclNYWKLejdjkoI47odYtwpTM4xGJXnrM/oJmFd7aUa7?=
 =?us-ascii?Q?Ma2qGfidEjs0epPZAvrpzFt9i+m2wD+ylVhko0wFO/lqUx4e/xWLzj6U3g+S?=
 =?us-ascii?Q?PENkyODdg2VoKJnKrOuElkCoZt+39ktLg3dL+yOUmpf4RooWUwMPYMyiRFcn?=
 =?us-ascii?Q?1u74chN4VB3GAO9dzyAEy05LggXRl+VBlnRSVCXy8MqaX8fnkJNNMjMOVGb5?=
 =?us-ascii?Q?ZNvnTTdpcnC6Rle1Uaq6mCWZl06tFWd3JsbOWvhzkHfwqvwusLB5lC0tRpTM?=
 =?us-ascii?Q?ymLMIOyCQeBrBA4E4mn4ovN90yKQXxg8WZ+IvZR4Om+SPNnNwbEmKWYBQ/GO?=
 =?us-ascii?Q?BWcQG7X1gj0hlja7nHdmL3ByUyvg1pF31AazxJRJ4xxMJrcM7QJUvBzJHXiF?=
 =?us-ascii?Q?Uv6tCmEYIwUrALrQr7mjwAYRIn9M/Htwq3HMd1JsSotcn8Vxmrvi2amtiXF7?=
 =?us-ascii?Q?+SffGnXjFg4aDL7SQfv99dJFkGw5J+5BUT5edqt2WssQaFagCikDGULdnphn?=
 =?us-ascii?Q?+vxeMear43VOzhkbKXGunI1U23TJsfDVla2mGyurXnwuMQvX85neqRwfZCSU?=
 =?us-ascii?Q?Df5kug8OG17DtL7UUs/9PtTBpJAVX5iWAz3QM8A20Alc9CneBsqrFC+Rm4hL?=
 =?us-ascii?Q?10yUOWQumYcpqgdfw5k4WBCokKmawXQ6/nHxrC2gpVe298o1XZk8u2D+gX3I?=
 =?us-ascii?Q?4LRB0VLoVhxb5+42OzMAux541RwLN9fxjx6n+edIJsvt4xOYb/82ocAIcqaq?=
 =?us-ascii?Q?he5PDQNyTOp4BAxNa5CM6NjCND+nHy68C7GUvziqCCCWGhpkhX2CIFiDg0Hc?=
 =?us-ascii?Q?wWU+Flti0hFm2q9FK783mYeY/AMFIHQvXVdaAnZ1nFoHv7Sp4xBU4jS+i7bB?=
 =?us-ascii?Q?mQSrgLXg98jRZrbqzHtaGwnKfhq5knp9gdW6vq3JCm2z3CZ4jRZ5tLcxUEAE?=
 =?us-ascii?Q?F4GHxPNKDyGZRbF3RE6CfxXWfB5/324Z9nERTr+OcNfZaatFafLzTndeJbU0?=
 =?us-ascii?Q?nPfWTC7+X/UUC/D15toXmxUxucgCalAG5Itdf59Qs6waG7xiRPZLE8ww+vHn?=
 =?us-ascii?Q?hU3zq+WDQg=3D=3D?=
X-Exchange-RoutingPolicyChecked: ILEkOTjc0/5MtPAdbhQmovfJG3X6Nu3b7h34cZlB/+PRHK5hWlt2wbPOte/F89OD22yY7l5aNQXhtBBqVgEue4lx36JrMh034s5qeoqYMLtnCzpBkSAYWDok190cfRqOZfw080Y3MgwLHFhuoZTuJczyuhW92M6lnsZRDazvwJeFWH4J42CEwJ/TPSNyhFbL2WfCpL7Jy4n543FuY48eC9UHawl2he0R2xLnxPuS50iCm396nds7cweVwtfBH/2mdUNR7bG2ZYiMqIdDZBZbbfmPDHHO77EtTujTQOUghlJJh1OBcyuKgG3OnSIapBbL1v3W3y49+zD+DuScpp4x3Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 19065d56-4a58-43ed-e7bb-08df5ba6b4a5
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:26.5436 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IyjjL16vhNHvz1+y0l/VofWAQwFVw2P0DetyOC8r+vpI9z8j6XqARvjr6fwCfjBW8eawbxkRujuRvM1/myFddQ==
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

Read the pcode version with xe_pmt_read_sample() instead of reading it at
a fixed offset. Add its definition to the PUNIT GUIDs, as the whole
SampleGroup read today, and remove the fixed offset.

No functional change.

v3 (Rodrigo+LLM):
 - Drop the include of regs/xe_pmt.h, not used anymore (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h |  4 +---
 drivers/gpu/drm/xe/xe_pcode.c    | 17 +++++++----------
 drivers/gpu/drm/xe/xe_vsec.c     |  8 ++++++++
 drivers/gpu/drm/xe/xe_vsec.h     |  2 ++
 4 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index 4e6f659150b1..b9e2edb38a50 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -10,9 +10,6 @@
 #define BMG_PMT_BASE_OFFSET		0xDB000
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
-/* PMT telemetry sample offsets, see xe_pmt_read() */
-#define PUNIT_VERSION_OFFSET		0xA0
-
 #define XE_PMT_BASE_OFFSET		0xE0000
 
 #define BMG_TELEMETRY_OFFSET		(SOC_BASE + XE_PMT_BASE_OFFSET)
@@ -20,6 +17,7 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
+/* PMT telemetry sample offsets, see xe_pmt_read() */
 #define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
 #define BMG_G2_RESIDENCY_OFFSET		(0x530)
 #define BMG_G6_RESIDENCY_OFFSET		(0x538)
diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
index 29abe88ccc0a..9ac8a5c31efc 100644
--- a/drivers/gpu/drm/xe/xe_pcode.c
+++ b/drivers/gpu/drm/xe/xe_pcode.c
@@ -11,7 +11,6 @@
 
 #include <drm/drm_managed.h>
 
-#include "regs/xe_pmt.h"
 #include "xe_assert.h"
 #include "xe_device.h"
 #include "xe_log.h"
@@ -413,21 +412,19 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO); /* See xe_pci_probe */
  */
 int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *version)
 {
-	u32 record;
-	int ret = 0;
+	u64 val;
+	int ret;
 
-	guard(xe_pm_runtime)(xe);
+	BUILD_BUG_ON(sizeof(*version) != sizeof(val));
 
-	if (xe->info.platform == XE_CRESCENTISLAND)
-		record = XE_PMT_CRI_PUNIT;
-	else
-		record = XE_PMT_BMG_PUNIT;
+	guard(xe_pm_runtime)(xe);
 
-	ret = xe_pmt_read(xe, record, PUNIT_VERSION_OFFSET, (u64 *)version, sizeof(*version));
-	if (ret != sizeof(*version)) {
+	ret = xe_pmt_read_sample(xe, XE_PMT_PUNIT_VERSION, &val);
+	if (ret) {
 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n", ERR_PTR(ret));
 		return ret;
 	}
+	memcpy(version, &val, sizeof(*version));
 	xe_dbg(xe, "pcode version major %u minor %u engg %u\n", version->major,
 	       version->minor, version->engg);
 	return 0;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index ede0cee8e872..a876a6a3f9a6 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -829,6 +829,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
@@ -838,6 +840,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
@@ -847,10 +851,14 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
 static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 static const struct {
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 87140aa747b0..5c50c1fc1045 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -17,6 +17,7 @@ struct xe_device;
  * @XE_PMT_FAN1_PWM: PWM of fan 1
  * @XE_PMT_FAN2_PWM: PWM of fan 2
  * @XE_PMT_FAN3_PWM: PWM of fan 3
+ * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -29,6 +30,7 @@ enum xe_pmt_sample {
 	XE_PMT_FAN1_PWM,
 	XE_PMT_FAN2_PWM,
 	XE_PMT_FAN3_PWM,
+	XE_PMT_PUNIT_VERSION,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

