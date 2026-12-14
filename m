Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD9F606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lnRtcy65
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03C0010FA57;
	Mon, 14 Dec 2026 20:31:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0B2B10FA5F
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280261; x=1828816261;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=RpllRzHgj/Kz5K3tycVmnPTFaGk9b20MOdVHE/8l+rI=;
 b=lnRtcy6570LSoLCbQkB/wFA9rN10Hh7fqrL9GchUIpGKEDBplE7xhBq+
 PgWzpMtK8C0I3FCOLvybJzY3SQUNOBCbsZpr+GgbCDbU8+1CRE8UFtou3
 vV1eVqdAMrNsSAldPW8nKrk+ieuJdNHh9cKWjR8BVX5GVXQbJf0E9a2hq
 B7uaq5aq+OK/9l/tKSQRZs1Kh+EUxhxtlGI1aDTWlfsskJsXw94B9F+83
 Lad2lKZI6lTTxPla/TpwvSDnozvFuduw3nUqlk0ad2tcBy6timaNNVwze
 L1aAkoaB9GEiUaxL4JB4w627uH34RVDGivl3oQawpY+OBtiGl+FnFwRRN Q==;
X-CSE-ConnectionGUID: O5tq4YHRS6a0O79GaO1MFg==
X-CSE-MsgGUID: RabC/KQmQ1y5yzKqE0CJxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6343335"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6343335"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:31:00 -0800
X-CSE-ConnectionGUID: Kpp3gcP7T3ii4/j/cqpvtg==
X-CSE-MsgGUID: 6w96Jm90RlKCnNeTTspWpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16678893"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:31:01 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:31:00 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:31:00 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.37) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:31:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QVPa03qoxbC5rTpBdv9iQ7Kb0JUkpdgU5rNtzFreVVDot5MvL9xkidZ8eoj4bSJDTi8UJDgd16NetVz0Z6aAwabyNjUO7Bxg4YTIVCj3EuqwDSlT7WF3XhDLta/ZCvFQ5PpD7/65I5K/93iWjRSDK8KPayhlpJzLkNp+E8YqPswKziFQBKDCWDQsf8L91+2exEUop5ucCB6WnxJEK12/f/X/ZGU3Hc+5Ohdau5Zy9NlUn0mWS37CJAqSaiONeBYlh/5VP5ixNFKx5vqE5iXU+MssQlzbBeCwvO7O2wUk1pauQbGKfj9O0s7IgPp4h+tozj/Ia1YgTDaMUNBQku6kVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RpllRzHgj/Kz5K3tycVmnPTFaGk9b20MOdVHE/8l+rI=;
 b=lezwkeHhL+kD3Ag9mvj3nz5vY/1cdp/RsIr9JvH5MvGwMc46uaNP63jNHshMd/HrVWhezwukEW7vQX8lNhf5Q/zNwsshYmTfQ+v/in+CHLjTs8XiRYwUIKHglcFqbE4jlkvKpNp+ahbJQ6vh1++xgk8F8864k6oTJZAk9Dg6uEUGuEUHCpbFuxy3aFdkbxXy8SJobOTNQHQGw5IApUnxzt3vq4ClJOE7xRhGTWRlchcNHBIanD+LloCC8jWYWFN6WyssNOvX7Iv1a+JPH+EeDU2UzZD+3l04R+eoAqHa1G8Wd8majzkvuuz+8Qvz+i5H104Z+ENRL2LkvpdfbJGXXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB5921.namprd11.prod.outlook.com (2603:10b6:806:22a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 20:30:57 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:30:57 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 09/13] drm/xe/pcode: Read the pcode version as a PMT sample
Date: Mon, 14 Dec 2026 15:28:15 -0500
Message-ID: <20261214202805.1739731-24-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0001.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::6) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB5921:EE_
X-MS-Office365-Filtering-Correlation-Id: bef16840-6f88-4a94-41df-08df5a2128a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261028144727099003|261022075727099003|261021133027099003|261026140227099003|261022113327099003|261026130827099003|261026135527099003|261021135927099003|261022115727099003|261026121527099003|261021130227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: RiLyhte2kP+DUetRl9umQI+o0VV8WcDYydMn1oSW0Ii4Gzlivm3pNhLlmx+AgxG7BK6/AB0LZek8AsyjMtDmunzeE/bY1s51uyaCqYn2g3HfOuLDJmbQfgsltn0NOT6KR/3zz/7sLpivRkgeToZ+x0jiFV5NTAEjg0mQJ+Ld0gDnTW5shsvuxDYWPygFevjjqCck132V3mOsquM5bAhpn5hCHo3R2HKGJW2bKB8enVLAIjDX1nZdIFr9WiT81W5FeQBDilQgWtQBCl4Dr1BMpgpsrWs7zLFSQpMbKMA2KhiBWQiz1lj+Mdx8vdE2rvXkZkhv3kwsoBR8jW46t1KXyfBFqg6oyl9XUzoRGO+aIG9VHam3/Dv5yItCpBgHU9BhZg6c5I5cRddFj3eDebqaX7NXk6DlimWm96j51M+spLzTqm7WL6Xgwtq7Si/+47iBaSu+B305glEcf4iMg9VnSUdz5030+9751SyPmMpV95A0Lg8FrpEab8Lk2/rrw43jtpip+4yAC0bC2ecTEB16T79b5akSdCGvq1iG3wcrw/4nDTWmnbKGWvZk6bgvJzLyGQQUuZDhxO1/Hof6Ah7mrwggjU42KLv3SWPrINIA4Kx7H6zSxSBa5pt/tbjOSV7k7G0rLrf7BX2oT8PuG+wOpcybz3CzX+DRrQrkFYT0QF8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021133027099003)(261026140227099003)(261022113327099003)(261026130827099003)(261026135527099003)(261021135927099003)(261022115727099003)(261026121527099003)(261021130227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HdbUI+1wLrO/z8y/JhOO1E9xsPzWguUWIgo3fc05Qp6v7oYhlaXWfmINAi65?=
 =?us-ascii?Q?Ysm5/r/VN9IxeViJf0lGcA0ZLI+wwY/1QaamTRNosQuuRBR2owfYb+AaUzfT?=
 =?us-ascii?Q?b/G85PjhjFq/ZnnRvrOZXtymFI3F1fpHD1WVuyFWIwqx8mXvezbhxAEzbfjQ?=
 =?us-ascii?Q?TOaxl8myRto/OUpdzMYjF4CvGAUCWBFP3UHoKHL7i+OQlKFxGUkYdjEaika6?=
 =?us-ascii?Q?nEypx3BzOjzKftiGxJhcZu7LAQ6sVKFcD3dkPWNQ+HFZz9evTMRFyJ1sw4RM?=
 =?us-ascii?Q?y7fOYCSCj2vrSf3a+uAG621rPn9lzTipHOnOuRRYMKg6oRkIqOfCLY8CCTCx?=
 =?us-ascii?Q?CiINtq3sTjWPNAw4CGecLMVyYfE4S8hhPFp1kkiNOG32Ud7vqY0Szss3hL/M?=
 =?us-ascii?Q?UKcR9fqqkWLFOJyuW1dlck+g/10FV2FtX2xAyaJJC+VcYzqQ8WFdzZmpwPyv?=
 =?us-ascii?Q?2f5Bhxbnupl9x49tFbwwdOodL/9SFs+RlVi4KremFE3pYcNnAUT+WOoDlXJI?=
 =?us-ascii?Q?yJxyKWiojk5+hy0KApE8J4Oy5ZWIz5FG95BU09JyvKh2Y2gVx4cgQT/lzMZS?=
 =?us-ascii?Q?O0wqDZ7rgpLYNkR6/Z8oF2mHuxY7IhK6vzXR1pkLjRkiX2dLaBot57evjiIn?=
 =?us-ascii?Q?iLeDw9GoNz8inWBdUFcg8yHdPoSP+sjk2FwrqiMQqbLxp4YooAu68vkfAx9i?=
 =?us-ascii?Q?4IMsTiVWCWA7qfHVcj6aqysf1WBYB80nnSKGEw0z8hPuwQCq0Vc/bgST2vFu?=
 =?us-ascii?Q?3TXEkeGain/711V7Ud98+Hl0KdJDKLdPPoy7XfzAp3LbaR2fceGegKimv0me?=
 =?us-ascii?Q?RiKWIXoFtxD+I+ZQ0lHHm8WOlkolpgnipL8cGwQCLtE7NP1gelf2QYn1JmCS?=
 =?us-ascii?Q?XccP1W6Din7EPpWghPmKY8MtkQ3SZ+E7gGtr4bImaKfuR118YAd25+qNvgXZ?=
 =?us-ascii?Q?X/rVG6aLxaK9fNy36Y+6IGNW76c6yJxzZ79ttSgZttPKXRsgOlVWnqym/5/E?=
 =?us-ascii?Q?qxGDktnFEtuEbjWpyoEnKjH2h+2bCJpScFsa6zS1ZTeiCZ3gj6tBAjEYyCbl?=
 =?us-ascii?Q?hNlaWoTP2U3/b6xy41L0sP7YQva5X9JMEVS4iNbdFAQ4J5rs24tq7hK2mNtA?=
 =?us-ascii?Q?IBrRz/nddzDLsGEYIdQuuS0lsEMiqUzFrCm0IEtS4zxEwKrp8c48mdZI3+No?=
 =?us-ascii?Q?klVmup6QyFpFTWvXhmc6CRsvwAskPvqxfAb/y7ipMFKmmsJQ21LHHIP5Kh0o?=
 =?us-ascii?Q?Pu82KdIRtuu1zQMW8t4DpCm/MpoNSVnQ3IaYZAPw31IAGfH90rrfs6+mSNlh?=
 =?us-ascii?Q?ke+VgIR0kDTpwyjHtCN1CMRh9ia0VzvIZFoO8adyYljr3Bsp0fWKe9M1UFvj?=
 =?us-ascii?Q?2ypckEpmuIlk19B/ni1L9fbCO+jOYWK9TMxhZepL+wEE7arhm5QYrv90/T4b?=
 =?us-ascii?Q?HTEr6G/LPmAb25xIX7uDaDD0lIYbu2SHZAdTVELIDU8yX7wJZzaAH0cRV5SK?=
 =?us-ascii?Q?P7PYRJrpg/Hh4LcFCueO2/U9fnoYCs2hZSdKfIfFv3HCM89Pybietv20Uca/?=
 =?us-ascii?Q?5JMsUJ8FTJjT7UwRO+yJc3IXUtsq1NoDkoM3XjrGpy5XdnQc2dvfnCJdqurc?=
 =?us-ascii?Q?olt7LYG/7fjG2p62KrBTBKS1GENCqrzTeJcWgfhKeHrx6raIFvVMPaXpcX98?=
 =?us-ascii?Q?SV3GTTrGwFvVHFucWHZ2ygqotWxJWb+Yg3oCIF1OSxTNbgGpdYanWWvAzsxM?=
 =?us-ascii?Q?jKCeHVPi/g=3D=3D?=
X-Exchange-RoutingPolicyChecked: QJ8TVeF55tTrXuQVwnBMh0Ekm5rthmMOZvR9oOvKC+l1eP4OKbvHPljG3sgYnoM4IBUJc5AvhEbFd6VA4DMRFXdplJ40A6dYwH7hRXgl92Cq/n1eaumE9sdS2ocs0Q21ZKXxL8oM8FZ9n6v8WOtj7gV9bW5F+uAl1OfGX0jjWM0WUfRNJEH5eCeg9D2m7dNlXsD1OFRYOyqdKqP2sRjuvtNSn6qJKpV7LmGCP5Fyo7k7jjYhucPTf2jFjonYTKvXc44t4dRYvSmyon4xoo0c17zjfGdGU6Jp7Yf0JkbqZlbjf4xcVPSfFtOFZBoC4PUHD3uSmjy3JSYSIqlZzvEO1A==
X-MS-Exchange-CrossTenant-Network-Message-Id: bef16840-6f88-4a94-41df-08df5a2128a7
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:30:57.4263 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8HDUtuGIAulDB0vMmN2DBw7kHaLpDNxw9yVoUWPxIPJQ2yxhYhWR6Iir1fwXcP1l7sMJhvA981rO/szw1reWBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB5921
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

Read the pcode version with xe_pmt_read_sample() instead of reading it at
a fixed offset. Add its definition to the PUNIT GUIDs, as the whole
SampleGroup read today, and remove the fixed offset.

No functional change.

v3 (Rodrigo+LLM):
 - Drop the include of regs/xe_pmt.h, not used anymore (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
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
index b03cc305beda..ffb092f4b1c1 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -818,6 +818,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
@@ -827,6 +829,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
 	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
+	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
+	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
@@ -836,10 +840,14 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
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
index 9f5c0783f1ea..8b87ec959a0e 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -15,6 +15,7 @@ struct xe_device;
  * @XE_PMT_FAN1_PWM: PWM of fan 1
  * @XE_PMT_FAN2_PWM: PWM of fan 2
  * @XE_PMT_FAN3_PWM: PWM of fan 3
+ * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -27,6 +28,7 @@ enum xe_pmt_sample {
 	XE_PMT_FAN1_PWM,
 	XE_PMT_FAN2_PWM,
 	XE_PMT_FAN3_PWM,
+	XE_PMT_PUNIT_VERSION,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

