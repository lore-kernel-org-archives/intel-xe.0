Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DFC606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WAr+oSh7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CFCD112BB0;
	Wed, 16 Dec 2026 18:59:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 111A4112BA6
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447564; x=1828983564;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=BsZ2giABQwi61LpdAklR0Vf4NqtOVw7L1oVBps1vc6U=;
 b=WAr+oSh7d51fYUgzmGdeoI9XpCU01mYB/qeANbbq3BBMa0JmDGrXHhHw
 U4ZH7ncaYENlf0CKeWuWYYSZb6zyG23DnMLeR7rTeoyXBbJ1jS0QvyMeH
 ssuUoUkNtcu89rlndXPaHLS24mmshBo2FYTamsxvxC/JnhwpiBBpsQDJV
 qHGkaRxDDP7KUDLLolFF8ecJIt7HV7791u0RSAdP4D7W3+d6k4TL0lcjh
 SDzxz8Viou2fKLVCZ9OSGU4Evoywbr5ZqLnF0RQ/mpmcl1K7Yyhr+ghuG
 29B8DaCMMZw4LwV9hp0Jf3phUMgDNQUVEqSUU+HWNs6H5GsRORNw6Ouz2 Q==;
X-CSE-ConnectionGUID: 8fTFyclPTGSmwCcYbeWs1A==
X-CSE-MsgGUID: Kw8028OuQD+VTd5ooAWy4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6486276"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6486276"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:24 -0800
X-CSE-ConnectionGUID: +mgcrLRvSXe6Bb/tEiPHqA==
X-CSE-MsgGUID: rPbdZ720QlSjJQQedNHcog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19154386"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:23 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:22 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:22 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.19) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HfXsNRSnY29+ojuFQeZj+9ZP2NqTaByy9DOu8HW8PixXIYu3TN/9WdG6uth3BFxqEcnH3eTEsZiSXwNi33RR+PcoU5FmdscbWPsAh8Fh4idzptJSicBwXYAKUA30Ui31RaRDmHn7IX1j7MQW69PqmsevssK+MUOy4A6jUd6NeWQODUDUrkaPYRlRwKGgdCPobPtJkcqQayZsrq0W2G84OsHyJ/t8nuThfsSZosogLSeNH+yJR64dTojwXZCLYlUADnFu+IbIld3poD6+kJMIH+moyrF141NTG988do2ykBKmm2yt2VbyQWAES3DsnVgxA9jh2oT5hfAc99xKSlbkiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BsZ2giABQwi61LpdAklR0Vf4NqtOVw7L1oVBps1vc6U=;
 b=X20OOiJm+L6MrifPxFIl4ANzUIoaPFT57d7s3zNUr38xgV6Rlxa5FhQGWq71jmcxC7ksiiIOTTghjnD/FuQCqI0RASjhCD/4DOZ58eduWs/zNVMTNpjAaQHAVasVYd6C1dRuntKpRRTRqPo19fwCpPowjx1boZSQV83YPo0Qb6vh/4RZV0rt5UbK1agCXrSvRH4i93Hlns/4oo6kYlu7vmQ/YEF/VQlUQFufZOBPdMLfKNZ0yqFAVsbZJGi99NvoN62TNS7qouAoGcLWhZYoXbjhEJWrSKpuNctkJuyQWZOhzESDFQjVabkrfYG5V1SOKUa9Bglx57uqp76qOWjdAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 BL1PR11MB5239.namprd11.prod.outlook.com (2603:10b6:208:31a::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 18:59:20 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:20 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 07/15] drm/xe/vsec: Remove xe_vsec_get_guid()
Date: Wed, 16 Dec 2026 13:58:10 -0500
Message-ID: <20261216185802.1920764-24-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0125.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::10) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|BL1PR11MB5239:EE_
X-MS-Office365-Filtering-Correlation-Id: 29ccf3d3-b505-413a-5827-08df5ba6b034
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Lz6s/+uZM6YNKXBPnxjREzMABqkKo9bShjAd6iBI9iRiLHfAGm8wNYSx2h/5waKB6RL6xuVfPS/RIi5ipUFpo7qvfgGPXEEQvCPhEcfV1L33jw1vDeAMdMsRdI59j29sqnI5j1GKNKFz2AxApaytuCJFGjQ4kwqg4wC4qlYIG2jqAmHmw/l/eUD97dgzJODeejR+0eg+dACXHWcl5Lid1hixZ9vvFX2KsllkQBKVEDuFSsSCjuEUAaY2a8WxPh4itXN7zymeOXHnLFRWjMKEpwRHmFcYuo32CI5YgiRxYvX/i8kZCedZSzqNacxs2Fi7UW+3ErPpqTJr/ZRPPXkWHLnXXB3HzreocZYPf7jQxDZP5ARzJBnIcyQHapGv3TofR4faGCxRFgUZccAIqfMmQ8vub9ccxaQ/u9jw7dJ42+t+WAI4dooz0c71ycTkRX+TcsMZR0rVYGuWyL5Uo6DazqQ9eTSw+EsbCkObBaLNmMTOzVUhVpjixEUYSIUEc4ieGJwz3aFda2WjziQFrTWitxO3qp64TMbwVWfey1rLpFYgmJ9Gi53Rmm2IQAyPtD7kgoRf0XUDAcQrqRONBWKP1ETCP/0YsIc8lFFjSMpvI2ZmQqp8rUeOV73U1ufgLb4lPxgLTKUoayRycxgLXkGi6XZSa1skgxV0T99qiAp25/U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BwdIxMkr93zhpWreAw9FhQW0+AB5FqY2FwDd7A2NgElP8a0FTRlnFHmPwcPq?=
 =?us-ascii?Q?i9UzwPwMlptOzrcrpvaopL+6VhWGmT/R34pFNYKVmn2GqYx3S+6sQCKCEs76?=
 =?us-ascii?Q?m4JT3RXPvVFS1aHT7o9G6upy69/IszmO8vTKtwc95jZBlKloeR+ql8T0uIYf?=
 =?us-ascii?Q?cZOVMpD4gIF1d36asn1mKOVXLYNlTIg+GpS5NjckPz8S02ui6/BF3e5qvCOE?=
 =?us-ascii?Q?6qaPLyZEtv/rdbLXAkhAe18WzFIgGRWJazGulhaUVziqbFl86FEKTG5MJbLp?=
 =?us-ascii?Q?s0oGwy/VqBdZC62vcoF28yhBPwZFysuP2tUgtp+wcsc6dI/Q7w3ZAr3TQEkB?=
 =?us-ascii?Q?jNz/eFOu0ucsyR0fK9zl/fEOFeI22G/vr9VLrY5pkbT6lyovCzF3jozytxZI?=
 =?us-ascii?Q?zUXJfi/Q8YbWWBBxyj5eHF02UonYYgiE64BIXB8L7OqOjf0dj7ISv5oowA+b?=
 =?us-ascii?Q?FbM07RBYXka/YnmiiKWLZL+rL2Q1EWKX9zuWNDqGFVNm6F9Dj4nLr28HQcT5?=
 =?us-ascii?Q?Dg8qRbfgGnAfHKi1EC8JdoEz9e3v5DmqTJYiaQ+6Tkt6zpdtPx74m5nP9MCF?=
 =?us-ascii?Q?sy7va9vk+NGBmRb8c4NegwVD3dhPBNo21yAPu+4gOGT9bAFPr5Anx2aNCmoR?=
 =?us-ascii?Q?VAYQSZO4tT4ckzygsIahl/vsjFerOLd2Q0bIWZkpqwes6WQs/TrsxG0tObf3?=
 =?us-ascii?Q?nB4Hr0ekSDQQT63QwboDGmHy3eRv1Wur1ZDw5VKl4zMQD51kknyoT/rsZ5PD?=
 =?us-ascii?Q?RQulPOrmQZEbyE6mh3iwUdLtjJVwNeKp1ZLPdAmETg2+9McoGL+Txp3gdR4o?=
 =?us-ascii?Q?vLyg8yCNDcgxEnTHQADcYk2BrW2O95VfiikM3l+zcrmEDqyEa7n0Vi4apbb1?=
 =?us-ascii?Q?tNUcgT1PX2XvXlL6IqbCqXs2XXUcXKJKiDzUyGu4Lqg5aUctlChMqwTsV6Iv?=
 =?us-ascii?Q?k+Y0Kz08ERIfInsanh0igmE60n9poBPZEkO6WlLeJFeXHY79+2yMNtSmECHS?=
 =?us-ascii?Q?G21AVpHtapxvVmEd8/QRwLOQXzif8x1A4ubupE3Hf5bHB8A3Q636hKYC0GA6?=
 =?us-ascii?Q?ZT0AqC91+WlbgNc6HaoRqayq8QWJa+wKe+D/s6IzyXGkvjKq7tbaIxjHuyKU?=
 =?us-ascii?Q?H4bFn+m7hmSIwDJrwVJT0tD3+/PQ22hOYhcYs+Xb5MBYTvsan76IiJIJRHHi?=
 =?us-ascii?Q?jizy+oDN2HWl9Eqwk6CB/I6V4mtMmLDOkA4HtkyeYuH98c2eP3L71MzrJ34H?=
 =?us-ascii?Q?GzoT1j+eduysf49U4/2nIoRzKNfPbAXS8sUucUECgxDCXfTRFy7uIi1Q1nCp?=
 =?us-ascii?Q?aXu4qgXRsHzuemRaaM8SEoawbagS9ead0Pa5m8Bs5+45IJSCU3CriO2Kyos2?=
 =?us-ascii?Q?qcJpxmLXnyGAxPbAxN0WDs8Up/1d98Wydy5GyeCMhc38q2WYx6ukVhXQEj0Q?=
 =?us-ascii?Q?QgW918v3GDxHCGfzSeS98GkwPPJd+WFG24xnRhaJWi/Vw5XRE9mVURk11DDF?=
 =?us-ascii?Q?gwt/UYCXur0eMerFLhnQrXVoKXccB85HTCT/KMT9TJFzWsQU7gQBAm16yUgl?=
 =?us-ascii?Q?Ndh2Yw7kx1hz9FPG1PleoXQ20QlbcoAH1dfU6Jk0sOa4hyEPBActKjd8c75I?=
 =?us-ascii?Q?VhMkOp1/9PTYbPG1kN2IPq4hkmyApmz48Q7BMQ5B7VgcXp2lnWdmkNy0uhwB?=
 =?us-ascii?Q?EL7i2Mz0Ptnby6CmzUaxhQY3VzG+e5uMFOSjT2YOW76W/S/JEde0wzvYDvkm?=
 =?us-ascii?Q?qDMvIwDfBQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: JIfdMBcHBgxfKfg6t9dX2Z9BFpoIWgOvqWYV7dGtoA+c8xZ99AhCTMl8wsZidCRgF6Yk7ADoCMRr4yWMlN/xJLvYrojWjKsyeTzyL6PZK3slNFHvvzbNYtecIpBgPuJ/su/X7TfrxU2hLUAi4PObKFR1yuIq8QsSpu12ax5Y0PEc2uSb/mUmysyf54qZyWXFVLvJa+kX7Ea2Li/R/Ls0tsEVBq2vg5r+BL0Wqcmdpo2/CAQzgMaqKuw+9zu+z/DsJaQ9Y062VqExIL82Vxzl4wInyCoz66nT+K1b2OhRruk28q44Lyf7p/a2fJNW90I1utkkcvroL5O76dvCHw9zRA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 29ccf3d3-b505-413a-5827-08df5ba6b034
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:19.1541 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pD6K8a07//c12Y9BMWdscxjEQRoTGnMdMv/KsdECYHwzv3CaE0LBGm2lWhlFEodnHZfcgz0AShtWE9EiMS0rJw==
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
index 1d79486a89c8..eada9fb35e5a 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -508,8 +508,6 @@ struct xe_device {
 		struct delayed_work work;
 		/** @pmt.retry_count: late-bind probe retry */
 		u32 retry_count;
-		/** @pmt.punit_guid_cache: cache of the PUNIT GUID */
-		u32 punit_guid_cache;
 		/** @pmt.survivability_mode: cache of survivability mode state */
 		bool survivability_mode;
 		/** @pmt.telem_guid: cache of the telemetry GUID of each PMT record */
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index e12a7a57d1b3..04a86c5c4bfe 100644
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
index b780a6694ae6..830956800882 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -6,7 +6,6 @@
 
 #include <linux/types.h>
 
-struct device;
 struct xe_device;
 
 #define XE_PMT_RECORD_MAX 3
@@ -43,8 +42,6 @@ enum xe_pmt_cri_record {
 
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
-int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
-int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
 int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
 
 #endif
-- 
2.56.0

