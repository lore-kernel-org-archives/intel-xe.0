Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11FE9606A321
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jr8YXNsW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCDBE10FA65;
	Mon, 14 Dec 2026 20:31:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E456610FA66
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280260; x=1828816260;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=yhF7tUOp24qYkxKUxDhgaFUgnKW5/hRiv/9DinsX1PM=;
 b=jr8YXNsWyV/raGSOhby4u2/e/3uHq8QqahelJK2vCoz7rXVDYBHOsxHE
 XkFGAPaSJZbeP7EZ8F0fAbFnc48LHIQAS/y5avnHrjjgXBPNk8x6S+M+e
 jm8GsLko3fT8vYVgZxMBibmbW6XHPdPHO5zONUNAV87TDjwVwkysncXty
 bVO/59nKjASuqR4Om0A+NLkuNAK/2U01rIMEs8ROApHw+su8aodO4SZ4U
 QtW2C5wkmphBLx/2H7fZ52APFIgl+9JChbg4EFosOhmYsCq+Dne8Q9Dst
 gb8ANzk3/fVXF9fNvNm+uC3JKy9udg435su5I5z6oHDfglP6hAssdLjY0 w==;
X-CSE-ConnectionGUID: 4nJiaH/WR664Gn1ISfMlFA==
X-CSE-MsgGUID: OGxulEF8Qp221fmFax6SKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6351426"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6351426"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:59 -0800
X-CSE-ConnectionGUID: fCb1DtNBTCKqQWcBntn0EQ==
X-CSE-MsgGUID: snMSOpPKRZm7sMV9yA1RTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="18479073"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:57 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:55 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:30:55 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.40) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R08qsPz+/qIwzCQsMYpMrHHVxC8iGl1q+A6yGLXpMsjWEnE1kVPjVpe/NPbH7dtHA8yOuC93bXJbW1cPlTZNH9xXscaa9obHV8+XixwVd9DmQwUE6GdZOpsqlR8b0Ceaw2NmAIO7SejWocZ1S/W3sXojTFevdeSCmshMj4EZ9wwqfWB5kw9pAC9WUWvx1limdO7ztLM9UHmXCyL+73yBPWAJkNRXfOkK3PFOVjre+7i8pEjNQfI0LPHL+xMdD0pi7elaKrr1b6ILFcZ8w7JbOjwlA/fzcg1KbY6QUOLfTxbPFJ6ThgRNpxIFBVkUNOcEKDJBYz2C8V0wUD9l/cQUwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yhF7tUOp24qYkxKUxDhgaFUgnKW5/hRiv/9DinsX1PM=;
 b=tbrp78BlUmt7kRW8IVoovjXPzsBMP8kPjbzIJhhnPriNcAuZ5vT5vpthI7jzKS5K6slx5X/VRmM6c5bWG39XNEpOYOiargUCgAqKezGY0FQ5aeGgscxZeEzFV9RDgPHskISo3HmFVrv9N74cS8jaKjQiKrvMb5VQLGG2c2tqLEZGNoeam+owA8p4DfqpKqsJCTOjsxOOLRQA3WuqyRvHlZkEGlh+tM5+1HQK75cI6p1cLaG8oXOmA01vSo68oZ8Z9WrtzfAHqCvVTQLxj0HrTrH8a0bTPhn6PqA0lj6hx4zREdahhgLphOaEtawqKk16s8Q38FR7Vtt+tdv/1n7ttQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB6446.namprd11.prod.outlook.com (2603:10b6:8:c5::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.17; Mon, 14 Dec 2026 20:30:50 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:30:50 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 06/13] drm/xe/vsec: Remove xe_vsec_get_guid()
Date: Mon, 14 Dec 2026 15:28:12 -0500
Message-ID: <20261214202805.1739731-21-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0160.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::15) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS0PR11MB6446:EE_
X-MS-Office365-Filtering-Correlation-Id: c34d01c5-fe15-4222-856f-08df5a212447
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261022115727099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: ghv1sMA3t1lVRZm03hS/qZ+2EUf0NElVD++IRELKWNgQAFtPEChEzDVoCbPC/1tmWRIXlcpGCzcWZHhF9jLlb0dx3Ze5vehTvOsMQ5L4ioutIsWMYzRpCgt1dKHEUR8b/3gxMxTnnPw3SEbsPivvM1om3V2s+YZDcpwJR2VzCrOmUOk6xjjB86HZP3OQxCZ5sbcetBS57JOECkYBhTAzjgc/y8Od/EbwU13cQ+TJkgiEP1cT3ph8po4HMyOIOcdRcyL1qJhA4V/HFZ1mQHXkxomwZtQSpfWkjLYedCSUtKbJAPEv2GibhmabMWK3PDI0OagF2fQ+OzXyLRY15bimmYutmb+3t8eGCvhVXhQdZ8NI2FmT/m7Ufo4gbHoAsQ9Pc7aEgrb9x7VZBHrcVKvV6NXi4akvpmijva2ok06eadUXRH7FtApji5noF4XNrLm8u+b6hPx53ff1rMUPtpbkQYGD/bvx3W7Q6ziVFetisvaz+a4+nXYCFBw8fcHTqopiHRtTdLLu7CEpTWkjWJm/g0+8aakybMx/uxWDHZR7+TJpPf9SnVdcyDN+4ybtivB51L2xEU0e+UPzjZ5UgiTMYxlsKPuROlbgS3nUxWJdjyvNoPwREZX3frq6XQ/5XTJDO/rZBQapY8ekl9Io0E8Yezjmwo+4KC6i3trJ8t9rT/s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022115727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wSdQll87A9Nbl1XdEdm/sKfo22pznxraif7CiH/cEfBtuIIayz7a4C91uqdZ?=
 =?us-ascii?Q?4RsbZyaefrEqIAcL4kLSlg3SywBW8pDwUpIwqiDmj7/Xq6G9OqdmlbGHMrVb?=
 =?us-ascii?Q?nmGOS1/S+X6O0K7JvZqaLe3wf7P0vB4hVWJ3YzqbZ7JRiljJsTbbswQBV+Pk?=
 =?us-ascii?Q?Vomr7sedPn/qteMZuXG4sl2Fn+CARi6sXbk8n3BiAKhxRLFVsRO9G+LXX9tx?=
 =?us-ascii?Q?gtMgexmOdjixTQmdJi43MYeXkG87xfo+JRJS5ovk10f5O2sPCheN23ZeTo01?=
 =?us-ascii?Q?oxTFPejrfwXTJNIi7vaRrJ+msV5e0SQAsxQ1XLu7olTBK+/JGdA75hEuyywX?=
 =?us-ascii?Q?vohw3F7Pu/pZDxiwCyrIKVKk69HYtQYIl48kmjTMGPESCr9FyCTU46DwLLEe?=
 =?us-ascii?Q?+kVPFY0Zi1a1d9yh0C/QIqduy58rZmpyPBJZgLBstMGrcCwgaXr4eJtZzgQh?=
 =?us-ascii?Q?CssrvwXjwiGjDX3x/2JWYT/ACC8IIx9jNYX72oPkT6XxFk1Wv9U7guHNqwZK?=
 =?us-ascii?Q?TE1XU3sHX7LEyZMIlpgkgEbuwHHr/cvafE/PcqJhRfPaCA7W1ljJL7FKZUfb?=
 =?us-ascii?Q?XHA4CrG0/Rz3IkVbcqHXm8fYSTR5CkY8boff4zMUaSUZgBdG/qk/P1QLQ6wn?=
 =?us-ascii?Q?JsPHarqFbEXvw5YnTwg/yzJ7ynrzT63G5NHPvsp1kXoxxgLBEGvc8nRj+rtI?=
 =?us-ascii?Q?dTxBzxo7IgZMLThO6Hp617JHVdI7NL88okSObv39Nw2Ffd1isGnT3Gb8XZp1?=
 =?us-ascii?Q?L8jvxIE+uGXS+dooMGa9nGxwe1OTNjsAyhFqcAWgh8n2K7DUMSxlWpVAj+67?=
 =?us-ascii?Q?1mrdoDeBfYdex5pwYR7HRVvaBH5Z9PGOUPKIAIoDUGznkaTb70+shgSKvlp1?=
 =?us-ascii?Q?Oq2KatwAV+KhS/WpVzKHH4dJ8eQ8F8/yS7uYjQnrQiMPdNwYJy7VnIjcqr4b?=
 =?us-ascii?Q?hyzF9ZZPs/h9D0SGd/fhDK3IlN6aWlamW2NYq34lSJMq6w9hNKQuQW5Bb9ob?=
 =?us-ascii?Q?kNtpMgl12MBkjSrbK/MhfmNsuY9YAXhlBmHo+gcA1S/+giuaRZtkH03nuVg5?=
 =?us-ascii?Q?QB/rST298ZgsN3dqdH6dRPcDmKzh/f0n/9G0dfEW7II3um2E5KSy6fDMbI1v?=
 =?us-ascii?Q?IySSZb/E7hxVZ/JyFhkemXysWAkCywqVMd+7N9enz9JaculJk0lbNQwj+CaK?=
 =?us-ascii?Q?WbM2Bp2JFX3WovBBSQ6klzGbXCriD/SncfR+KR1jxX4cVUt2iRJcu78ChvP1?=
 =?us-ascii?Q?aAOrhrW7aP0lB7UG61hOHlPF7z9W2Uh8+ZxcETnu9tSZFbbfX2vkRzi1BUL4?=
 =?us-ascii?Q?NwEu0CosBURJLoD3hotj2rwEP7XRYfcF0SWORuAcui1BuhOqU1Ut2IVzsdEd?=
 =?us-ascii?Q?Ue/ePbMtK6jksmLjzIyNdoGSHzIMA5wZ3mh/fjW01G6cNmSWtBFG1rsXSzb7?=
 =?us-ascii?Q?EonDWjsw3Jv5wBMWA9Gt5KXjEDwXuH3EwGjnouAv6BoxC8u11CzK8nFTLEvw?=
 =?us-ascii?Q?y3nT9DgGnVSlBmn/aVmwM5FTRlVE4sThh1c/Trm+26PcOoIXQDWB2b0eKoUV?=
 =?us-ascii?Q?8mn3iqS1Nd50nhu8oZpWA+tFgFMKV61W9pfkQV2tJJ3/UmBZynV5m59Laae9?=
 =?us-ascii?Q?w73/DD6+njLJu/fiWV8cuwJL3KP6T+w2t+2iMXSD1cRkTDe+3/4lycDD/ibI?=
 =?us-ascii?Q?Nt58p8vIRrR86O8i8d2YdYfHYDbgmewO0N/GJoSO5KAb1z7k0d1LyQv8KqnB?=
 =?us-ascii?Q?Er3ycS8kBA=3D=3D?=
X-Exchange-RoutingPolicyChecked: Z16S5l7iBbI2hcHyzjBg0EQkgiroefcy3tAR7vyWGTj20DzDxQqdpF8RAyS3paPDaTHBaBHPFa7eN1n08TYvA6sqcCDNNVE94b1w1ESwGN8KvnRXlMbJiSxU9T4TlU5En32gsqwDRsLGgbDPi9c42N/ujsxq34xFbxxdpLAPWPeUMGVltIXjPELqrkunDZA35Mc9BFKUmXj8juJ7UC1fGzc4tOyMdolXtVlc0Rg7zTcvjgaU3HSMD3ejeD0u71DjNPutcwHlAQAtzoEkEJKD4NpDHTbHVlh9BThKhu2XnmmfU1n12ShjW5iMDK+db0iZdXtNSD8oo7ZDefhDo4hW7w==
X-MS-Exchange-CrossTenant-Network-Message-Id: c34d01c5-fe15-4222-856f-08df5a212447
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:30:50.1279 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TKAF8m1MFHuLUASfjvk+tni1fh3cDE8khPHWVFxDMbEBE4hY64NTq5ju+K0rY7bRS4tzu6B1qEqpZL74nvWRTQ==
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

xe_vsec_get_guid() has no users left, as xe_pmt_read() finds the GUID in
the discovery entries. Remove it, with its cache and the PUNIT GUID
registers.

xe_pmt_telem_read() is now only used in xe_vsec.c, so make it static.

v4 (Rodrigo+LLM):
 - Make xe_pmt_telem_read() static (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h     |  3 --
 drivers/gpu/drm/xe/xe_device_types.h |  2 -
 drivers/gpu/drm/xe/xe_vsec.c         | 63 +---------------------------
 drivers/gpu/drm/xe/xe_vsec.h         |  3 --
 4 files changed, 2 insertions(+), 69 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index 2a55a10be37a..bf4c3959a91f 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -10,7 +10,6 @@
 #define BMG_PMT_BASE_OFFSET		0xDB000
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
-#define BMG_PUNIT_TELEMETRY_GUID	XE_REG(BMG_DISCOVERY_OFFSET + 0x4)
 /* PMT telemetry sample offsets, see xe_pmt_read() */
 #define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
 #define	ENERGY_PKG			REG_GENMASK64(31, 0)
@@ -30,8 +29,6 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
-#define CRI_PUNIT_TELEMETRY_GUID	XE_REG(CRI_PMT_OFFSET + 0x4)
-
 #define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
 #define BMG_G2_RESIDENCY_OFFSET		(0x530)
 #define BMG_G6_RESIDENCY_OFFSET		(0x538)
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 62ca5c645179..2dd18c274827 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -507,8 +507,6 @@ struct xe_device {
 		struct delayed_work work;
 		/** @pmt.retry_count: late-bind probe retry */
 		u32 retry_count;
-		/** @pmt.punit_guid_cache: cache of the PUNIT GUID */
-		u32 punit_guid_cache;
 		/** @pmt.survivability_mode: cache of survivability mode state */
 		bool survivability_mode;
 	} pmt;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 48b76b7cf053..4ba80e877fc8 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -377,8 +377,8 @@ static bool wait_for_fw(struct xe_device *xe)
  * * -EINVAL for unsupported PMT feature
  * * count   number of bytes read on success
  */
-int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset,
-		      u32 count)
+static int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset,
+			     u32 count)
 {
 	struct xe_device *xe = kdev_to_xe_device(dev);
 	u32 cap_type = FIELD_GET(GUID_CAP_TYPE, guid);
@@ -666,65 +666,6 @@ static void cri_late_bind_probe(struct xe_device *xe)
 	intel_vsec_register(dev, info);
 }
 
-/**
- * xe_vsec_get_guid - Get and cache the PUNIT guid value
- * @xe: valid xe device
- * @guid: returned guid
- *
- * Return:
- * * -ENODATA device is not active
- * * -EINVAL unsupported platform
- * * 0 success
- */
-int xe_vsec_get_guid(struct xe_device *xe, u32 *guid)
-{
-	struct xe_mmio *mmio = xe_root_tile_mmio(xe);
-	int ret = 0;
-
-	xe_assert(xe, !IS_SRIOV_VF(xe));
-
-	if (!xe_pm_runtime_get_if_active(xe))
-		return -ENODATA;
-
-	mutex_lock(&xe->pmt.lock);
-
-	if (xe->pmt.punit_guid_cache) {
-		*guid = xe->pmt.punit_guid_cache;
-		goto unlock;
-	}
-
-	switch (xe->info.platform) {
-	case XE_BATTLEMAGE:
-		*guid = xe_mmio_read32(mmio, BMG_PUNIT_TELEMETRY_GUID);
-		break;
-
-	case XE_CRESCENTISLAND:
-		xe->soc_remapper.set_telem_region(xe, CRI_IDX_TELEM_DISCOVERY);
-		*guid = xe_mmio_read32(mmio, CRI_PUNIT_TELEMETRY_GUID);
-		break;
-
-	default:
-		*guid = 0;
-		drm_err(&xe->drm, "Unsupported platform: %u\n", xe->info.platform);
-		ret = -EINVAL;
-		goto unlock;
-	}
-
-	/* the GUID is static, read once and cache for all requests */
-	if (*guid) {
-		xe->pmt.punit_guid_cache = *guid;
-	} else {
-		drm_err(&xe->drm, "Invalid GUID: 0x%x\n", *guid);
-		ret = -EINVAL;
-	}
-
-unlock:
-	mutex_unlock(&xe->pmt.lock);
-	xe_pm_runtime_put(xe);
-
-	return ret;
-}
-
 static u32 xe_guid_instance(struct xe_device *xe, u32 guid)
 {
 	return xe->info.platform == XE_CRESCENTISLAND ? FIELD_GET(CRI_GUID_INSTANCE, guid) : 0;
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 36f343aa384a..d7e44061c0f5 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -6,7 +6,6 @@
 
 #include <linux/types.h>
 
-struct device;
 struct xe_device;
 
 /**
@@ -41,8 +40,6 @@ enum xe_pmt_cri_record {
 
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
-int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
-int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
 int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
 
 #endif
-- 
2.56.0

