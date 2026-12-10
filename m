Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE2C606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QkCmboGl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42C9C112FA5;
	Thu, 10 Dec 2026 22:39:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81950112FA5
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942343; x=1828478343;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=p3x3bwxfhD8apNkl1tMVSvw5VgqeqkhjeVohs5FpmPc=;
 b=QkCmboGl9BHCWmTNDYiGE4nF2oVzb/2u54zGVbv5fa47KTym4t/2ziqG
 0i25ZFxq12HhD0O3ULx+AHOKDVZ2h2DIcLndb70dyu38SMoAqwwVvhJLr
 ZMbjXGlN97oC8rEBngLLgqt003pzBGb9xfWsRul6br3pqDKs9vv2jgQko
 9GFM41m34EAlZX96LNNIKxWgv2+YSP2tWLQKZ7kKulVlkGGz8/KKm9KtX
 E3dMSohqSfWrkN58FVs4R8XMCzF/r8vRV29SWVuqCS0akW0oJlM190qz1
 Kc9UHzn/gBMWkoBXDxXQrQg1kVaLnXJ8IC5IbuhWxOttdkW6d7wSwqWYf A==;
X-CSE-ConnectionGUID: 3CWLDsXDSb2ZCdCNqQQJOA==
X-CSE-MsgGUID: a0X0FUqhRy+TlXfhhvQi0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5861434"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5861434"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:03 -0800
X-CSE-ConnectionGUID: s28dTABoRC+FaRJLF1MI6g==
X-CSE-MsgGUID: YMHKleV4RcecHU7F7Yxasg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15659289"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:03 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:02 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:39:02 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.33) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GO6BjfUC5x7vThkEo9j6wm6rx8bo4lx4DANG8DT8pCSmnSTMTSkvR8TbD0q5zF75/AwxEnPLA/G2nEmYkUDplZAfWFCMAhqS9zqRkB2mP8p+7m3xtXN5X2+JiUxjitsyr6fyYVpNibGz1qLDwjddDjKQ9lcizvyDDnkP8xcfdfe8TqlIpvcHsWWH1lYGMTsSkooTodZcMdJ0gTYG0FlH+F2Yi15aYKQbvtjYP70nggiE2m4+DdeEl6sUvcHb+GDudkwAoLEbjwl3yQxO2dVxH8NuKPYg6Z0j6r9i95Hq2D9JNk7nVbH35bnHZaNHVPTH0DJ/fdN40sSGfbfIDM0aXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p3x3bwxfhD8apNkl1tMVSvw5VgqeqkhjeVohs5FpmPc=;
 b=AXMw78aVUeqGLxHeQGNfuuuawp/UzsZ9bHB5soqbZUPw+RFnxd7Myu7dXN+cHmB3ac0b/x2gTbY5ERa7oxdx47LA2qb+j7WLgHApWRrNzS3o56ymbPtMf73Zn/OdWOrvN3Z8VtSxSHYzW4Fk20WMhxPj5DAKteSpx3YaqvSSJ/BxL7+BqdKN9ajuXE/aEghoX9jFAztux6lx9nTKiv+WVh7YUwHre6VCaTzSDz5Q8b930Q4O/AqFSN03aaCum/LB8iHjU8r26wmKOpBTsfxf5RUj9SmH5BmsAcldNjuZ5BeIQ+DpjdQ5EfFUHXh3/IUtdPqZiD25Uu2gOxysc+nzRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:39:00 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:39:00 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 06/13] drm/xe/vsec: Remove xe_vsec_get_guid()
Date: Thu, 10 Dec 2026 17:37:40 -0500
Message-ID: <20261210223733.1780862-21-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0P220CA0024.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:41b::32) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d37f94b-48c3-4006-982b-08df570e6230
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261009223027099003|261021123027099003|10067099003|261022115727099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: H42rRpBY9Godpfv6E5u/O9kJWs2Ln90H/aCsNyJmyW5c92QMpR60EJlJ+BT9CK8jFHYbc4SG/b2ICWgdXSHBNNZ2ughBKiDcbOa4TzS+YikMp+Bc13g7qKEL971p9+lBGXhUG3pwhD3Ux0F1Tj9ATgebMrrtDELzHwzZzvwYLU8LC+NtB9tYmWUiKfSXxc6kTNSa2Tgr7ooTXEeMgHkso+CPfVK9fPXx8mHclJnBdb33ozJ1hvnNnE7slzdVE8QaUzJ1flc9V5oCFB8Hn6FOCKOXqXhOKS80vrijiDrzZujf6feqYhQNoL14fSCm5v93Ltrst2VgDNHvAWcUEvfyVETZM1QWz8IgB3KDXOW9yGgoeYvzrz6EoKJu7ag357elG4MxOvtIepcETNDxxCi6KG+O2s8D8mgNX3ujJwPJmWirGlK7VTCTMP/v3+zni6oY0G80I71xud1CtwTgWyg4CDFJoZBp2d3yFp/RIO7FAZinEn17taH8N1XT18mY/FKBv2drAa/lsKHz2jKqpVW8zVN1qFX6VQfyb/jjaWXybR2FWqwIsqW2M9q+wUkCA61HJK3Tydr8C0dsk8pIEj8cUHR0pMwgC1zJSr88k1bTaHdYjiXva8D7AeHu3hOt+SKqzJR5fQE3T6CGqivc2KpIcsXnUeqKio6JOng5b42NU+k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:vi; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261009223027099003)(261021123027099003)(10067099003)(261022115727099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FEDI5HPKLJqY4YTux0L2+3G7AI8BmXo4OxGDoanS4eWT2YGFyb8ObNOxN5EZ?=
 =?us-ascii?Q?xH2WZbQPvVaXFyMYsECi+4eo+9f98iVyEZ4yefzMLVPJ5kgAJk9rnSFDjbaK?=
 =?us-ascii?Q?dvY94k+QL/y7+icnfG8WaDxMh5IkSatgv9YQawOW5CQgkdoHgHoWXJu2Z+Fd?=
 =?us-ascii?Q?cyQWUDufEx2ggtIRODAJBV/yysnO41m6ibbZrD0ybCQ/Ye/tAAJjgiZP32EC?=
 =?us-ascii?Q?pdBkZ0jC0Dyzu+xowWx28zb/P99rhHT7pnGfFZUzSxFnsBsSKuphv5WB+SxT?=
 =?us-ascii?Q?oue2Ykq+xfhwfg8K0+krp/LdLiioskUL0jiPMdknNNu5yxMpmomu4hO5IcSd?=
 =?us-ascii?Q?ktVevBn6nK+K+wownhkz3S55yXxtDWNnpmwjDkt2/pMc0PMKkos6lh/w1/2T?=
 =?us-ascii?Q?owlHfm6+9GGKwgkaKEJ+I4LWV4rE9HPC6cGICiToM8t3Zos4NVbf51plqyCV?=
 =?us-ascii?Q?2Hk5pFZ1V7cDFfM6EmxgOaqXhySbrAcyoCb65Yyr+gv/Vpl10s8lHF9QDIrt?=
 =?us-ascii?Q?1WIrLcsf/2PCTtR+8HsrnZjuQuuHMc7ydqHI9Hz03r9o8+uz4FAbNuLluVK8?=
 =?us-ascii?Q?+Fr8Dwg40j+BbR57YhwxPoZa2EBm+zak2ROrdRhjLAILOHl83LCFrZHlsi+p?=
 =?us-ascii?Q?j0rS8YZb/hvJSd8UIbbGPP9TMDoAZBDQP9E3mkl19tbhne4dJhdy7AHhqP4I?=
 =?us-ascii?Q?eYLHFatYpYln0WYELi9ead7uIxQR5rnraa4MXswOuWPZiJ81CSdvEPpl0k8z?=
 =?us-ascii?Q?2AgdllUTYZSzuieErA2ixyDKck5FVLUftnlzXCkuYiu/C3oIlnkZNiOlXoXI?=
 =?us-ascii?Q?dcdo1TwAN1C1bl9puRkrnvXeYlk4xU18vBb/EQ0j6FAKqm12MidhiAXMblGc?=
 =?us-ascii?Q?DOEvmsNtV7WvCPJTskNPEMoYUKp5fL8gGl9z8YWpObsZxDobfurIUJGvgZ0Q?=
 =?us-ascii?Q?wDhKFvUGhW9IyzN3DhGllJcyDI3P8+HWnDklL93RGarSfJmBeffFeDzKdHFk?=
 =?us-ascii?Q?dmCO/5bdt08UlKD3Edy8losbgvosHca1wSFWT6BAPLbSsK+xUx4VQWQHMpuo?=
 =?us-ascii?Q?aNw/8t167b9tNBoVIszSm/mTxlSYgED6BRTO4CcsvE76zkn+Me1D13rteK+7?=
 =?us-ascii?Q?E2dItXkRaPlODzxxiLGsQ7ybff9ZKsXKX+7PJfUTOSE9Cg6HRALhDigBKOMh?=
 =?us-ascii?Q?Bl9oEe0ukeFudu3sp2Z43WneHnpfofZd6HAIW5gejqcbZL0bvHkAanZZq7xR?=
 =?us-ascii?Q?FEYXIHnXt+nkIVcUaBteuD1luDAhpZQ+O9kMg6o4uXM9LHu4SOtxt7MZsu8X?=
 =?us-ascii?Q?r27fPwmX7T9Hgxo+WAj3GX3ga1meYC5IfSZc7uaSkY5iiSE78TsTegepO19Y?=
 =?us-ascii?Q?KGEDPKfnSVTKgU97dkc6TqjBpbGHWIwdyGawCUSQZhXXAToXD480rFlPn1Jd?=
 =?us-ascii?Q?8DL4wB9IaX2IRRe0NcRxBNX5yBi43y8mLLHggbVFaA3B3+pSsOSZ1PwZ9Yww?=
 =?us-ascii?Q?NuX24BfzFwym1VfOi9Voskf/5N04UkAExQomW6fvgaiU1L4kQ8nKmm6OdVg0?=
 =?us-ascii?Q?bPnIQ+r1jyZgX9mK9gBldkhQDK82Iz3T9RxY4KTC+hItdyw9oTdGEgNY84g+?=
 =?us-ascii?Q?B8NpuLtzmqJNUg4COJdIeijGGPidqsRcVAYjsKZ4XjTmfBYnvWaP22BmDHti?=
 =?us-ascii?Q?0as9gKPNAMTLbtGWVJ6t0Errn9xz1eSVAYamVAtqIyw5B2zkBemOzL+DiDA6?=
 =?us-ascii?Q?Kxd9ZVIuJw=3D=3D?=
X-Exchange-RoutingPolicyChecked: eNnLqmXO/3UowznKJHP5Ic5reL/UZ8fLDVjBbiPDeVFrgJ8Bw7uVlfsSM0b9iB6WDmx+TnuKcoBFy+CeYLauj4BU9d3UtksItQzvORnsH1BcQ8fxw3tg8Ak47/psPqOIZG5a6GER4lmf0s8ENVBxigI4e43whg3xAIkmDjJ6osN0u6c56WOS3Z38SCS6WIm6holLOoBcx+R8HoiPnsnAechJi7miLuedbs1l5VzxMEU9tkgAV156RHR0QnNCCx8BQAF5gFnv/3Bmwt7Di3fAFR+9aGN1vLiDsfDY2d6pfUSNIlge7esI6oZZYjzCvofsw0zmYIWqwTu/WHAZ7EXHEA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d37f94b-48c3-4006-982b-08df570e6230
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:39:00.0798 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T2H4DfBC2yZFdElCc3ZvH6gkU4KwjIB3IoAtRHEVpyxt/J04eXk3hKAgDzm9b5cuEb7TNw0XjyAggzyD/1NNKw==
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

xe_vsec_get_guid() has no users left, as xe_pmt_read() finds the GUID in
the discovery entries. Remove it, with its cache and the PUNIT GUID
registers.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h     |  3 --
 drivers/gpu/drm/xe/xe_device_types.h |  2 -
 drivers/gpu/drm/xe/xe_vsec.c         | 59 ----------------------------
 drivers/gpu/drm/xe/xe_vsec.h         |  1 -
 4 files changed, 65 deletions(-)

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
index 48b76b7cf053..e558f635bbf5 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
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
index 36f343aa384a..534adfb99c8a 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -41,7 +41,6 @@ enum xe_pmt_cri_record {
 
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
-int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
 int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
 int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
 
-- 
2.56.0

