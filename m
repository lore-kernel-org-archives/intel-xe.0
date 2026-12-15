Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D201606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aRUB3c0v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D82C310E70D;
	Tue, 15 Dec 2026 03:35:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9933D10E70D
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305742; x=1828841742;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=XxjKAyYwM6Kj9QrwRf7BDQOIVfIiPhWoym0W6n2tAUg=;
 b=aRUB3c0vcW+8ch601xVgkVVULP0HxhO05zz3OsRuGqiLoscdQs/SO9Fo
 0IZiTOtEcqaFT1s4u//3ZanRKU3/yFG7kEJW0nWliqJbUBqpNVtlhH9lo
 U4AcT1UxKoq+nXdPn9gmKFhr40ne8YUkizBP19XIlyiFS/T66252Pdv7p
 jtwLwY8dF4p0xKTe0FuMSOWdsFWuwgbreHBPWJNq9trpRppj1aQhbo/0U
 GJ2vCkp6nchR40n+ef6DvR+TsRlk3bYS80IbIcKOtIr6EFAOszkaYPDak
 jpaHDaug+kZuXbADecRs6+u8RNHjE2VPL8KmYLZSiGqw/VAy3k/dDWWMs Q==;
X-CSE-ConnectionGUID: 7AvhZC/DQ0SLfBj+yIqxOg==
X-CSE-MsgGUID: eD0gforyQzSYWCEAZ88HKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6333732"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6333732"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:41 -0800
X-CSE-ConnectionGUID: DbBgjjmNQPuMUdfBphObsw==
X-CSE-MsgGUID: jKLDN08FS2iZG2qGerjZ+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16776892"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:35:41 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:40 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:35:40 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.37) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:35:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pLbt/ocJTGBMlPGt+aE+7pv6wy0MwhUnW6064Vk/CdKZGXnNJgJ0wAa6rzs24DWktoi+OHJXR65G726z6HA+BEyD97F/HjJobrJvoWMyQn8GnDVjVhNfJn0SN4WbpeHaie4/8IU702OnywZwRIuXMLPMiuklx5aV1uxpPrj8eSAVAt5jGd9hwI+lZUxW0KYAHdcbyq/Fjos27ASj7yXHadDEg/wETRyWzyfg80SWlozXVSkEWjn4aI6QlGbEaZ+pwZ36MB/amYHzLEuf57w4pOFedzzndrKrjJdJQgTZaNpkYjEL8+JK4p5/rT92l8jmJhoEcBTccxEkluZp0VUJ8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XxjKAyYwM6Kj9QrwRf7BDQOIVfIiPhWoym0W6n2tAUg=;
 b=dwqKPPbJza/lSRqB2rN4Z+voishMl7xIWaugGZNEAE1dNuYu/7BMJBunyhWIoOBqEv3QZW949Fwm8OdvyYM7ivXAV05dyoWGVAF1CnkPWRusxbI2NzaJQtWV2XLn5yISzc9hyMnE8lBHP3y2vP28bvkElzJBYWyU7OykGHeOgYCdo4Kxxv5S7i08T/efAAbsMwKckY5mACIX4F17wvnCq1TRjYeCFx8+hjqsu9rGqaCqt2bTPNKnfGsLHXTi5CiAhHBac1HSqEiJ11C6mipXfmkm5GhEkwh02tHOcoxZPFYIhXmUroDJrnIm1uW4vx/65ZBkT387FQNefY0nZPQwnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:35:37 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:35:36 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 00/14] drm/xe: Read the PMT telemetry samples as defined
 per GUID
Date: Mon, 14 Dec 2026 22:35:33 -0500
Message-ID: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0090.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::35) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: 381d24a3-ccc1-43ee-f2d7-08df5a5c7b83
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|11063799006;
X-Microsoft-Antispam-Message-Info: kPO7OUJsgKvAPSbjXiiveW5FWvsbTA3NbAt8nJQlKVFuRvAGCJ/wPtjsrLtm7kOwe1AmrVQv1R4R2o35OheLsCodR+wAAXJljQGNcSS8xVpn+tkA1UmEQKJFxEcfloq7J2kf2ejcqZ2KcNJoTr0O1Xmc5SK8KsuNm+34/ctdgSDsbAXhhZDapDSOaTXXQiiY/6+l3grZDhLk/oDWKRYTbBkVtrN4tBlqH259nIEvdPJpqXvWJrbkus7ozWQdL1JtyyVWgrn+cvjVglqyhQPFGfYBFgJqXIZQ8p6uz1JBqy4MReuw0f66EIoMxBLWUBP7k9zI7CdaKQLfUCTI+5xMJAQkKmMcR55eRrMsrqhYzvXzdBNUeFMyQDa3t+4bgil8upuxTeEGqQzI1P0gprWCq3MlhEZVy71GSnj2GC7PRw8tZ1RYhUO9tn+XA4LwsQgyoQq8/Wy9OjDSDjAGrhpelva4y4VeD+keiv0VbyrK5uN05y6BVBkyWpwlVhL8MFkdiArH0JVLf7XIFr01OQJtPOdlLftKFW/AsKO5tFBQLKwGCmm14Sk5o3sx0YgvNAemQRB0WDJntmgmWUSfecq4VV4qFpn+1KvmU/fK50KI1lBYfO7k1syxRKHZtaZgsRSXhjfHYhjPpfJ9fdCO6kBJSRjH6QIHTL3jQBTM2zauxVU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?n+f76xytjwUtu/HWzMxYCP94qJlp5ppA1Gs3VgwISWFhZzQPMRdppUmO7CFE?=
 =?us-ascii?Q?eUXpA6D+ZSgBm8AJWDFylxI7I8DyFa/HE9zZIGxlAbgwxsDeAxqWoPmdjb1Q?=
 =?us-ascii?Q?xqU9uzeRER0PI7c8RK6gHprL9lynoB87mwgE5OgdGSL/EsT+iwePT5eNnqGI?=
 =?us-ascii?Q?H5758febVeQCVrBPXDisWvNb4UtdVo5yqgw8WUkZ5Lz58xZ0RRNdEyFID4e7?=
 =?us-ascii?Q?i3I4REJsGxWKh5l0nB2bo3uJjpJ8h8sUiLsEiVbx2L6VQcBQMTKFnGJwNRDC?=
 =?us-ascii?Q?coszDg7j+ZdCLC4AdQ686kh2IR9Ad19xSCYbx+CGZZdBZNinXhehMxE22kvg?=
 =?us-ascii?Q?534Qi1zcACBRGBDgcHTSBoIsaad5JmiGxp2acAcr5C1mtNC4IU+ahzIi4+l1?=
 =?us-ascii?Q?5OuvPDecWYXODjzZFbMLJUZY/xmghvuVw+p4ivhtA6OO74dbYSDBt+lSWLjK?=
 =?us-ascii?Q?yfIKRszU9aTZtkMpczDlden+OnEjQ59fnauzhPGNtBbhnf+K0/opqwWZzkNV?=
 =?us-ascii?Q?Sj8qktcHGKoETDIEvkO+a6/h/KZSFj4GGLklR6a1H/zLR8lG7OsrRCf1Bpfr?=
 =?us-ascii?Q?JItlhvqIf7ITZ4BThETNhL+JrnFbFCdd9RqEZH/IrKHz7Dka6mb6il+ZsThe?=
 =?us-ascii?Q?c5wyjyH8++UPceRyjfVDm7Iu/KLPDedb3Q/b8MYBjtGlyB6a1TCWjSkMkgRy?=
 =?us-ascii?Q?Cw/h+WqxbpmpMO+4Dj3VX9z1gg7zGLxuKuYU/0SYpu5UxZw7pA6VxA66H0xH?=
 =?us-ascii?Q?rKfmfP9ZWNqxPReJePM7gtMPBX4QT9BhRBoA66WEs87mkSm0qhETUQkGjW/S?=
 =?us-ascii?Q?EXXtOEE1Nr29s5LZuPFF7x0Z+MhiWK7XGy6oiQQIwgAOHxt8jr9a7Jm+d9CY?=
 =?us-ascii?Q?mhLQh7bPerF10tQsYsBtNOtFbo5Ekl4+rwuBrWCILuMreZMJCj6Innx0T1xc?=
 =?us-ascii?Q?yte98PZ+4pGZB46MWZZPG9tscxHg8fdio5Umv3hHE8j17hW5uJWIJ4JuTrd+?=
 =?us-ascii?Q?+wFojcN7z4Xw/85dt1IobJuxH06tSL9ewX7FHOb6laWD5mRrQ5peEoknEtm0?=
 =?us-ascii?Q?50r54dZzjx5BJtx3dIoRO2GzBQfY7PuHx3aeshRoBfNEbSN51HE8p4G/tZ3v?=
 =?us-ascii?Q?1XUasH9KhEGdE0j8FuLOdCr1r3XkyUkTVhhmIREdq+jHFa/61raBaswFBtDd?=
 =?us-ascii?Q?9F3ro6kYVEZh3gyLW22H2IGm/dqiBEP3C2lD4bsLPQ+WumnH57Y7x7nkv0H9?=
 =?us-ascii?Q?753J4Z2M1BUyZVRVRys+ke1KcgN6mjgnBKFriKli4QJe4sRvpZd/Vl6Iygle?=
 =?us-ascii?Q?c/Qi5KjMMAJTsMR3OBcD5u9aPVwjgOV3q3BJJaZIDx8/hPcXhalSnrx1LU6N?=
 =?us-ascii?Q?MQD8zFeVRRV6Xhy16lHEOX9ZiA2pibncInPIYMtGixTc0sktob0dMNLQzhRD?=
 =?us-ascii?Q?Pzmg1xqbWYO9jr1LFMjF8c00Md65oYyjvOrsoqyi6jKQWJp76edVA/wDuq/o?=
 =?us-ascii?Q?IGLzh0XCH6seVdCKC3x2S79az619xOzP0B27qPkAYso7vVvfrIQPnQmqxv4H?=
 =?us-ascii?Q?ziZFJzNqZHQxMfzeg8pWD7WL2EHlAf8pXzhrQUD5wSUHVizzVpMb3wVKY1qc?=
 =?us-ascii?Q?X33toViTDI1rrPZeZhH7WurdpKi9YZStNWsWBkrMbhd0/MPCiauQnHm/071C?=
 =?us-ascii?Q?O4F5dAIirlYAIqvozUMrXj9U2hJVNTQZ0EkTlGADgXEPvnw9UL6qQG3vWzm2?=
 =?us-ascii?Q?Uhyc/+tDuQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: BlCWXxtbcJ3aq8Esyb83tYu6PRti/pR8DFJHzX8ezTLbh0aVj8IjXWZ7nWAV00eYkMgmvCF64p8FAOzJPNGYdMcP1SLFJ9Wwj5mMFgvUBKYgTbSiVhQm5tsbpH9uUSoyAvbISdp8QTtdEKRWIiIgt9XGLQ1tXbvfyiyTbD1GtVhM2EQlT+xbun225awH6jJbkNay+DuwlDCkiRZPDd+bDJ0b4GxvxFwB6aJz1uFn6XYSGA0uw3jwyz3MEHzF0Bfx2VU+dc8c1caeYNs4S4T3lZt8dU17HPm4ZR1oufAQdPsqeHoT1gz9Zps8BmhzE5QVDkSNwgg8aeZbAaiHu8IkMQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 381d24a3-ccc1-43ee-f2d7-08df5a5c7b83
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:35:36.8357 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8VfhudXW9YQRDooJWYML+qajdyKa7agxsLDHoUWhgXMTM5itqSANaE66bFFA9ITZg+2mnfgH0/eXEPlh3rLtiw==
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PMT telemetry users in xe read their samples at fixed offsets, after
getting the GUID of the PUNIT region by hand. The offsets are hard to get
from the PMT definitions, and the definition of a sample depends on the
GUID of the telemetry, which xe does not look at.

Patches 1-7 add xe_pmt_read() and move the users to it. Patches 8-12 add
the samples per PUNIT GUID and xe_pmt_read_sample(), with no functional
change. Patches 13-14 then read each sample as defined for its GUID, with
the behavior change in each commit message.

v5 (Rodrigo+LLM):
 - Cache the telemetry GUID of each PMT record (Sashiko).
 - Assert that xe_pmt_read_sample() is not called on a VF (Mike).

v4 (Rodrigo+LLM):
 - Make xe_pmt_telem_read() static (Sashiko).

v3 (Rodrigo+LLM):
 - Read the samples with the GUID already found, and remove xe_pmt_read()
   (Sashiko).
 - Fixes tags, if/else for the record enums, drop unused includes
   (Sashiko, Karthik).
 - Drop the CRI residency patch until the CRI PMT definitions are public
   (Karthik).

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
  drm/xe/vsec: Cache the telemetry GUID of each PMT record
  drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
  drm/xe/pcode: Use xe_pmt_read() for the pcode version
  drm/xe/debugfs: Use xe_pmt_read() for the residencies
  drm/xe/vsec: Remove xe_vsec_get_guid()
  drm/xe/vsec: Add the PMT telemetry samples per GUID
  drm/xe/hwmon: Read the BMG energy and fan PWM as PMT samples
  drm/xe/pcode: Read the pcode version as a PMT sample
  drm/xe/debugfs: Read the residencies as PMT samples
  drm/xe/vsec: Remove xe_pmt_read()
  drm/xe/hwmon: Do not read the BMG energy where the PMT telemetry has
    none
  drm/xe/debugfs: Only show the BMG G7 residency where the PMT telemetry
    has it

 drivers/gpu/drm/xe/regs/xe_pmt.h     |  25 --
 drivers/gpu/drm/xe/xe_debugfs.c      |  42 ++--
 drivers/gpu/drm/xe/xe_device_types.h |   4 +-
 drivers/gpu/drm/xe/xe_hwmon.c        |  53 ++--
 drivers/gpu/drm/xe/xe_pcode.c        |  17 +-
 drivers/gpu/drm/xe/xe_vsec.c         | 349 ++++++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_vsec.h         |  76 +++++-
 7 files changed, 414 insertions(+), 152 deletions(-)


base-commit: f360b5218783450630793ca7a462fdcff2dfd2e5
-- 
2.56.0

