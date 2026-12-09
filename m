Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2099A606A325
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bfGCDA98
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA4BA112731;
	Wed,  9 Dec 2026 22:43:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D735610E255
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856174; x=1828392174;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=kc9LFLPGH5AHnXFqYTT+6YYjm41BVAhwwrBNROAlCzk=;
 b=bfGCDA98aMQG2TS73jVME95OMWRyj4vl45zwPOSUgFXAPQVdzzaN4tip
 RYgRCvPGXbB9IeG/6Xma1CtrC7JiLnRoMERnCry9buHXZP4ayuAwjR1xF
 cSrlemf1Mbrk8AS0Sar8CXN+FszqKoykLxzwpZBMGYE6WqMNGOQufIK20
 bzRYFPh4uOvLK3PilzFhilWH245kXRinDCuqQEg2J8A+W6mmvlEFBNwQx
 nZ8IkFRssTlkt41daAeR9hgZhWHDDp97EYNOgcZ9dOCLpn+ls585VkIi2
 YT5P0bR9GFFlyb0e1DGM8zVkBufOYBDZwfAir/pTyCPFym4EdnFRgKkIj g==;
X-CSE-ConnectionGUID: dy6f6nY1SeKNxQDylL/Jnw==
X-CSE-MsgGUID: pUHqvTPwQ7a4SSlW9SPpLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5746861"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5746861"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:42:53 -0800
X-CSE-ConnectionGUID: 3SjhxLvLSUCgV7/v87hPhw==
X-CSE-MsgGUID: CY2uCSCYSBCp2IK9whDxhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15939164"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:42:53 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:42:53 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:42:53 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.52) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:42:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DavEXHGMqFcbd4nBsvSw/tvjRarGxjUmaK4E7ffOk9cbxOi398jh1GSGwzBvvDzPZfMGv/6nauL1XTxZvf5fJpkwNwVxwXu4fDXEXGzQx0N6/0fDRnuWB9epU7pDQeI0LAGgE4/043kflixGhAM3EizE6zc27ZAPyX7rmN6gXJGaA0iNmLA8jdxn4wfBUNDtSehrjcnnX58243CA7yR1IJvxDBWYsIQFz5k0ES9jLWs+LldsrkCj6zf67Z0eNW8m1av1N2KBdd7Ojs4jYpiidy84uz4BDM3XejOMptgffS8hMiSQbA8kqOKqZ5YsrGIrfuokQq2mLQBaaGAz2qSmtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kc9LFLPGH5AHnXFqYTT+6YYjm41BVAhwwrBNROAlCzk=;
 b=BZD0p6Wvadmj4RTuZdVhhxosYYPdYart2cz1VI6/F/Y+eF6B01Dd+oa/BPLxNOqWPgB0zdue86hGTrTjijfNIixToSk5MPHt2ova2rGmEK5rSrh1tioP2Z/s5YPZNavDmI5IiFGf9c3gHfwTOsXiBIN0hkh0SW9KfmslVQ9cdSfgMZS9w/wt6GMZJqd2d2VQllJAbYcqdyfWZXa8ihhGM3780ic+ytXxArDQzjlu55lFvoUuMf/aeltuPwX/+zsVwwIdKaoSc3d8DHXKGvadI+yoomWJpCEJtCzMOPKIOKp0Xp5Aw+aqTATfNFaY9Z+hC+Cw6zYaQf0o1MmzKmV8gA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 9 Dec 2026 22:42:51 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:42:51 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 00/14] drm/xe: Read the PMT telemetry samples as defined
 per GUID
Date: Wed,  9 Dec 2026 17:42:48 -0500
Message-ID: <20261209224247.164784-16-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2PR07CA0010.namprd07.prod.outlook.com
 (2603:10b6:a03:505::27) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: 80b71887-559f-4f81-5b68-08df5645c1b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|261102123227099003|18002099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: FAyqKuVlvfGlvXi1PkNpkVPsu9iyjXzaXDuL+fAPiIuUr0QBkIx4F1L4r7PqAgT+r2JJhPXOYFzloW+N9CF2QqpRzHX6C2gPzEkV6D+kZNYVaDpVymPT+6Qp7dmAvXGeSObQHXaX9bDi4HR8EwF+SlPbsRMgads2lywDV6r4GFfMt1uCqjUznBw4Mt9PXb04LZRQ/TgvVDZY2KV2OI1QFX6Wagf3n0bI9yAy3TpJ4cG3vQAKVMb30osRhyKSiZBDsQ5iLTZoOE/YRuMtgxinLYbCIAblYSbMXXhfS4ceq6x9qoxH1UTVl65eHmh5ixCNuVFadhra2oW2xp0xAE2L2pCG6N0gzESCUbJ6eOklwQglnQWm2CbKlUCOy9dX4EYCmhlu47asyIrlbmUgDzPKse9Ps/YrM5zN8MQWq1l8SJHycFvz2BuIoaros+VK0YMIAxXSCdcqITTOUxEQvnmIO4p4fHCZgkmVgn5P2s/6dKCJO9NmT9ixfM1JSivx7XAHEIKE8nq837tDWa5FbK3ePm1Om/tmzVV5Mkf4Q6jHD/9w08yJXRG8Ms6brQWvkkzB621rEOqZDXVV45Yy/2cBgLG40EMzPUaoRdvfbGGqrZRfC3XSKUzv4srx+wQ82RYbT2LZXLuHnKRUVjZzjdrMBXIhiQvDvQypHn+f1lE49u8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(18002099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MxHfPdKuUgI6EyjMcRf3pNO73RTiUR0Y8tND81jDpIYptoz32mM4yroKmEOL?=
 =?us-ascii?Q?eAx8Qcv01RrfkzTgHi+MiSnC0msnQEFaFlQBXeVuwIyaAxOQ/Jz4VA/lMPiX?=
 =?us-ascii?Q?T9WgtW6pjq1Paep/no1YL8ij225+Xah9ZoiipFcaO0RDxU5XFbbqnqY6X6q5?=
 =?us-ascii?Q?OTIyF6dVtpsus/d++HEqo263aopHl/EF90T7IeS+el5/usO4MWaN0v+zxglD?=
 =?us-ascii?Q?eqmvjZC5437TM9C4WpKoz2tGvp/kPiek9Y3v1/QS9jgsq8FLMwvl4ePZ7bKv?=
 =?us-ascii?Q?+Q3DHhXv2nfUujmbX4VKGjqurk1PfMeEsOIGZ2e5KWOpsiZt8pNjfh7CJUPh?=
 =?us-ascii?Q?ZlVye/VTGoC/HC3LHZ86SvowVWbDKbjIaVmpFGShedbtCINVLTFmjfXlnisT?=
 =?us-ascii?Q?OYjP7WVXLHaJ4tcNqTorgqBVHnnTfGdNj2NNLHa1N1CjowNNBg3CsJRdCx1x?=
 =?us-ascii?Q?jlRxq6sUhOA98YZekW4P3++K0KdP9AU264/Uj+Vy2HJ9g306aLR3Q/1EVgbN?=
 =?us-ascii?Q?gi33kttYHz6PmUAWDmFNOdyTvb9+VZVN0dyT+0L5uVklSq++eKSiG2iuv2Ov?=
 =?us-ascii?Q?6GaGWSuHNziOS84xLy5varkitALQaU/7nJMi6HqBdALn2jnRWE1RaJ2ly5Gk?=
 =?us-ascii?Q?0MdorRGRX6MpIKdLBMeXydknC9/VhUSz9jtvNdisUbYN5NgPMVSHkoy3HpV9?=
 =?us-ascii?Q?+cESVq7le1G/5EeoCjLop81kzBV1mJfpaHP4Bn60+YUgSKDTeYXOQjqYSFnt?=
 =?us-ascii?Q?Ywwx1a00uLX7ocLKVJ2q0BGBgFxG3LZNLwuGPqP3ct/7cVtE7M/aRa4QhtnF?=
 =?us-ascii?Q?wnjFTjtejuTTigyW2+z3hDvrcrCS4x3QpQBQvzdaQptpsLw7nriwNZMKrB1a?=
 =?us-ascii?Q?50HNCgb+dI1+Mti83YIyASsCES8kzlZ3lY6P1fC4x5tJyP0jEeYAJUMTNaVE?=
 =?us-ascii?Q?XP/5G1TMiDqLxcTsc+Ld/GH0LFy09XL7R95075OkHHn8chPMkzqyHV8VED6x?=
 =?us-ascii?Q?lYBIC8NMfOBApXxBxCyticVPesiH+GGPi+2fAGlEmN0bJCmfJ1PUr2nzJrfi?=
 =?us-ascii?Q?SaPViU9Yh9+7nV7HArqtfhvHK3bpDSv8vd2T3DO6vRm6BQ4OmBxikJNgZVTG?=
 =?us-ascii?Q?kKzxcC+1vO5SgTEWmXUsW7eODzNI0/Ryk1Mh+IRHfkbq1sozKQzIlNmbIyfH?=
 =?us-ascii?Q?hdWWuDgOrZmXapbfE1iJCKq3fG7q+h8kNJJ28qJD++UdMptD6ceZiYaXp+hh?=
 =?us-ascii?Q?8rqdM5visEienYBkM2z2pbLrOthJn2xZq81zshbEgEs1rsluorLGaRCnZc5L?=
 =?us-ascii?Q?UOaAebVgzGejnTOVYJu92i3a1Wg8jBY1ADRFs4Otv1QXjEdBMMr9EsO2sr2s?=
 =?us-ascii?Q?WFVTHXv7L11zOlwRt3xZgTjjLiQcyr+gKDnxhoiNvq1GKQ7PTd+0GWLVc16f?=
 =?us-ascii?Q?+bLdLFvDKEQVbMIeFXJ1jpDRhc9pF8FGQ6J2gYVrC85ur03UQ+yEk9UC1MXX?=
 =?us-ascii?Q?1mhsqKad7fzOj7tlW15QCsCpy///t+CklGO1/7ZCjmTTxRJEhImguqU9ypLZ?=
 =?us-ascii?Q?7uCtW40B86NtBd5fW/woOw7zairzMmHVmAFVnLZfQmXz6UUEt4zN/dnZMz7C?=
 =?us-ascii?Q?vNoj0djqZqTLI84UxDmt4LFYNH1nOQTIAVFPajainyBGQMSwO1rlKy6RnzYq?=
 =?us-ascii?Q?BJwggS3GROKxF9ZRYZEeTnc/Zus/NIAeMH2HmsVSj/vgE5fYIBtI2M3ykgrT?=
 =?us-ascii?Q?Kyxd4DciBQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: U/nsFHA8I3g823eF5VKhShTDX4oov2gp5a8v8XBTikqDCmjSg+90U0HtAALam0ZjfC8Z+v+4jf/Oj5xm0OjOaKbpARxbtc4vsXSt0dWoN7GBvTW1VJbZdvOkipZ3tRBMZXkJ2nV3py674Z5xjt2iNn5yeS/ezIUDdezQyElZdlA9X4+XGVcJNCJYW/7j+tmu4UnjJ14gP7ig2Jql0ha3PQrgwLeBzk/Ys/vQOftuiBZWgU4SEJeqyia7TVkAS2QDHeZNEvHb6GKge12IEoE1wOndQ7IGSxN5LhbNfrLz77QMK9RJxIcnqJF6JLMad2saqWM3ZlxuWFQe4Xp74sMqEg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 80b71887-559f-4f81-5b68-08df5645c1b0
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:42:51.4247 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J/+1TTiOZVyOABve6MIM68QrOvvPAC161dSiYwk3I+xU7USpngd2QBsvzRgfmC5lKvuR0tlvzaQmMVSBKpU2iQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB9895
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PMT telemetry users in xe read their samples at fixed offsets, after
getting the GUID of the PUNIT region by hand. The offsets are hard to get
from the PMT definitions, and the definition of a sample depends on the
GUID of the telemetry, which xe does not look at.

Patches 1-6 add xe_pmt_read() and move the users to it. Patches 7-11 add
the samples per PUNIT GUID and xe_pmt_read_sample(), with no functional
change. Patches 12-14 then read each sample as defined for its GUID, with
the behavior change in each commit message.

v2 (Rodrigo+LLM):
 - Per-platform record enums, and wait for the firmware (Mike).
 - Doc and checks in the sample tables, debug logs for missing samples
   (Karthik).
 - Say that the offsets come from the aggregator XML (Karthik).
 - Drop the pcode version patch, to keep matching GfxFwInfo (Karthik).

Tested on BMG (GUID 0x1e2f8200). Not tested on CRI.

Thanks,
Rodrigo.

Rodrigo Vivi (14):
  drm/xe/vsec: Move the PMT record IDs of each platform to xe_vsec.h
  drm/xe/vsec: Add xe_pmt_read() to read a PMT telemetry region
  drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
  drm/xe/pcode: Use xe_pmt_read() for the pcode version
  drm/xe/debugfs: Use xe_pmt_read() for the residencies
  drm/xe/vsec: Remove xe_vsec_get_guid()
  drm/xe/vsec: Add the PMT telemetry samples per GUID
  drm/xe/hwmon: Read the BMG energy and fan PWM as PMT samples
  drm/xe/pcode: Read the pcode version as a PMT sample
  drm/xe/debugfs: Read the residencies as PMT samples
  drm/xe/vsec: Make xe_pmt_read() static
  drm/xe/hwmon: Do not read the BMG energy where the PMT telemetry has
    none
  drm/xe/debugfs: Only show the BMG G7 residency where the PMT telemetry
    has it
  drm/xe/debugfs: Read the CRI residencies at their offsets

 drivers/gpu/drm/xe/regs/xe_pmt.h     |  25 --
 drivers/gpu/drm/xe/xe_debugfs.c      |  41 ++--
 drivers/gpu/drm/xe/xe_device_types.h |   2 -
 drivers/gpu/drm/xe/xe_hwmon.c        |  52 ++--
 drivers/gpu/drm/xe/xe_pcode.c        |  16 +-
 drivers/gpu/drm/xe/xe_vsec.c         | 355 +++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_vsec.h         |  74 +++++-
 7 files changed, 420 insertions(+), 145 deletions(-)


base-commit: f360b5218783450630793ca7a462fdcff2dfd2e5
-- 
2.56.0

