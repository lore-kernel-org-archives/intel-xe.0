Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DCA606A327
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=glFDGt3W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52192112F9D;
	Thu, 10 Dec 2026 22:39:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87792112F9D
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942352; x=1828478352;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=Lq9LN+0mOAZaz3z9a/YjCnEPhtdue3wYI2tRzoA6/vo=;
 b=glFDGt3WHULiby34PyuQzfP29/kPwxHWbZoN/zH3Eici+OvWznTFISAf
 9eqshxWvAYedzjVd6biOdZOqJ9PN+Un5mUr39rVRHChs1g3JqXDmLm0Up
 fA/M6j7YLfyuXXpAGZM42awDBd6HIunSxSz8DKIxuNhRpK01AtVi8o1kx
 nXK0A+mEoYnh1HIIezL/dts3DfX/C1eoibtoUYaiPpdGRaW9i3t9nlNWc
 O8wM1b2SD2bdYxfkYvmyNtmXNxNc6YYJjBWEp3+dOfYHO721wp5/s3Q07
 K1UUbZdaaWSjMOEUHmn9Awy2XWztMzEKIaDIbP+9m+4neeKLVBxDKZ7HT w==;
X-CSE-ConnectionGUID: BOjyMmS+QLu93TAzOa9V9A==
X-CSE-MsgGUID: oArJfJWuSlKHMa74aj7ePg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="712447"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="712447"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:11 -0800
X-CSE-ConnectionGUID: 1RoWne45RludM04f5q5o4g==
X-CSE-MsgGUID: VjvOdOwsQs+UZKawlk4oyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17661696"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:39:12 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:10 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:39:10 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.17) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:39:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JmcxPGQ8H1DIImhnRCwfKLSYF+xcfK1LwjAgKy0a6OZiulzblIRuz3YinoYYnMpnSieTrcMQ7nQKHA856e9hREnE2eaoQ1Wmewlr3HSiHGBYdkwKxd048/UdZ0kh0yXjiyPOpN7bckKwLVvqGQqyVFtOppWnLgP8tG6aUZ8OwrPEoltt8L4sfKIsO90Mx4nit2wH6UOX4CZ+Ddz2ijgvvYwtWlU6uLwUBnGPtJGK/A1LwBZcikudaM9/CLUnylQ7PQJdQimtSnuqt9ehsCruSGdQY8/+7iJ8tt/yJt+3lKyPqLDdkNnHBeSE8ENxWy858GBnVosyiFffCv8llJkXQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YpAT3NJSy9i7211gwgfTXiRKAq2DUEJ2cNLB7/uVEI8=;
 b=Z4cY1mZMzuH3sJMdwwr6u+Cpr/JIWMGVlXdkvhoHlNf9UX4SUD1/kHY2RgCia5YeEkA38N+ugB9k/x7quxvnT/AGZiUvkMz33W0rcqi8emR36Sf0VkCF9BUdeSerKYZ1WzKazxgAvqJ6RqtZdaTK1lDXFBj9JUjofflEYNJkN9INRIhSoJwfqxv0CoLn6PHVJONKOqF5twdPRA/KbZKWUHJ+ns2QBDkpfsKPrIj2MgANMJuU+GonMlC2cx06bJFw2O8I83aW9db67J9cIMEHtm5zRalJ6PyU/d2GMWUofjvrmQKjuAHRE5p7/UagLu1qJWjwaSqPVE5t9iM9tT0OYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:39:02 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:39:02 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 07/13] drm/xe/vsec: Add the PMT telemetry samples per GUID
Date: Thu, 10 Dec 2026 17:37:41 -0500
Message-ID: <20261210223733.1780862-22-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0278.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::13) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f43ed67-c55e-4a8a-40a2-08df570e63ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021121427099003|261009223027099003|261102123227099003|10067099003|261028144727099003|261022115727099003|261026140227099003|261022105027099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: e49FAVgzHGklG+ric34QBr5nqOBm+Lj5oHn1fWDIYXeEp/Kty7V19MORAon3soYVoUPe0HDyJSOTBnHP9n8JbjVfrZM1BnNKykWiNO0yUlpAJQAz6Rg0DGrVFm1ftaFvJcw2T1gmnfoaYZG8bISddKT95ouAaSfbkrPm+7KK5ZXnBemO5JGjZdVXfsodc/wdbq12um69ga2S/aIi4nAbRGlcbZEpxNjnUp2MogaTTcGkabtP/eqghMZxK6YkAG4WxqJrrpJsrFL3KsUDDbnExoVDVeBDqimSWG8w6syAemVTKmqmnGQosE3PDQeoVDb01grxR+yJk4S8HuVv3o6tgs+LlCW4i0pEqPLc3o3sCKw5edt3druqtHFqNlCKeFYiy7d2KJqhTLMfo/ws/HBt0lFCBThmYWNOxumN00pctSqd/fnkihE+ypyz6miplXy6K4AjYMiJN65myJF7e2f9JZho0QakwevdgoDwwHMkMorD6tdaYxKggNZLvHCjzNvjyD2oqI0I6W8LDcuVykE+lFApSD1BHvohIOdpf1TA6/W/4kDwoQD2pvEwu8MCB8G2T0VGNGwB8Oke7jxzoQT+fV2cJZ+IOTYRrnTPnoL9wF2L9XXFt+gAdzYEqsGmcYNj
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003)(261028144727099003)(261022115727099003)(261026140227099003)(261022105027099003)(261026121527099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PuJdAIRizHlqIBLy06mcqkNOog5s72/ByGeUAqKgdjS/r2dWBDaHs8/xq6PD?=
 =?us-ascii?Q?g1Fn/yI99CX2Uup7Wklkefxiumo68WHDZHFrMTTRRJF/gWTumMb3lSKfxKPF?=
 =?us-ascii?Q?/CqtfVHju4KCXKe3GjYK4MVp2h0YZmFunyItgaWcB5YGzeDfkKMTgthRuENt?=
 =?us-ascii?Q?Fu914Pjl4pcNDxzafNpKHC2MZqKruFTUUXkx9p666uNexIBwBmeRQJM3szjL?=
 =?us-ascii?Q?Ynxm2DaLGUfPDcBEYPx6spfJTfUuVy4juVwuPlPcKFHiZvchtRqU31asRnzh?=
 =?us-ascii?Q?uBTzXYvWUSJURGK54XTbyo3BhWB4HxfeZs5tnycSiEBmvb0Q264Av/9N/PQm?=
 =?us-ascii?Q?7l45cVIwY01/S/7IsGR3Lmng1X3M8G97tqp2unxjvU1cNIzLnj49jyX9A31i?=
 =?us-ascii?Q?+T7HIBuwqiebcTceOK4U9Kcpc0MpRPdi08lGrYzqtbkkR4eTe9y3tq1TJuU6?=
 =?us-ascii?Q?R8qDRWro0+LpfUao3Eg+48XB6ljgZmBkKCVJZoT73GEfXrmuTxYb3n1JVJoz?=
 =?us-ascii?Q?z+X9qsN/cHjhc4QH3EVhJUKrFsGtQeKFyD4ONbbDAtSw4EdzieTNMnRTf5Fi?=
 =?us-ascii?Q?2RCZ1MR57dlqlwQ9NSJMpYDTY53MHRrYptvqql1NzD6VadXB9zFdWx4LTTpp?=
 =?us-ascii?Q?dUkrbUzOevewn/oGUnVznVjQqxtcTqc/ks9Lku0O4liUefa27U90UiwEjAut?=
 =?us-ascii?Q?DrnyrO7OkCO0t7q51xZ7Yst+SZuqiDQXpue4jZ25WUv91CXwurUeUM13dr3h?=
 =?us-ascii?Q?7mOeEI+LIVVt7f7KDq0W1RdWRzaIVV+byOm8DvMU34xDl1OAdQkgRSn2zxRJ?=
 =?us-ascii?Q?mi/TQ2gNNQbhz56EHFOffn881bvIrVEH2w2w60cHdcvgXG32LYTfCcndiDjt?=
 =?us-ascii?Q?sTdLzoWU0bphWziMC7QGE6MWzqSTdkDqD2Q8wCIjKcezaAyOjsJ1oPYU5WfM?=
 =?us-ascii?Q?XIhrNOulNFW91kBhFRojbdCY2e0Vmrwf9Ev5EO+7lArHRq9saADDt5ud0Ule?=
 =?us-ascii?Q?0SVA7qBH203dc65vQtrAdPIaAAtMoRaWoRiBBvJxsJvITX9iuFVnfw74opZ2?=
 =?us-ascii?Q?UD/X9HyB40iHcD33B+d3INUy5PMMWJbMpKaEEcMGkIbVjHtuR49th9Yb4t/B?=
 =?us-ascii?Q?hlUbnW934v0kFw+CLjEUCzAQdfioGpt0cODh1H8HkLOEMfO4jwuSXAzJpC1C?=
 =?us-ascii?Q?4xtPo9CfXM0n/5yY++id81jRReOF7RrnVNL8qp9uR9XYj5e3toPsFx7fDSI/?=
 =?us-ascii?Q?D3CiCALIsh8Gjif3IiyTH5rQfayK062UXarjWNwLLiUWGyM5zAhRMk/RX9Rw?=
 =?us-ascii?Q?rI3XYUvBXXnA4+rmivjKo9V0TVq3aAKcBu2tfhCOQYsy/676S82myiVPETa4?=
 =?us-ascii?Q?74tDVo8X4L0GVBNEV4YR5ASaalGfpaV1zPNC/aj8lXQVqbSaumPLkfZAAAUt?=
 =?us-ascii?Q?eod47WVzCtjETQq4GKjXundQ+1qG771eS4VcDg4BA9qgHQy10Y3nBednYgGs?=
 =?us-ascii?Q?2k+ohaQr5c9jve8WVVgi5HAbq8XB6Mou/xa4ar1eMtbpEd/aAwPUnrm4LBp1?=
 =?us-ascii?Q?5v+G/KXnZtyD4Kw+qkvm/zdm0BMUj4kKUN36stjSy0FgA4+a8cyZTEMJTX3n?=
 =?us-ascii?Q?D3VY4HGrm0mj9EYibm3PCTCZmlchemzP9XHCVDFvCQsZgNc4eC59uNz0zKTK?=
 =?us-ascii?Q?E3/p0ARrgVMEY3WPHidXzKxAXK3o+QXTnhNaTwQmcSRZprCcUw9HCL/E0+5A?=
 =?us-ascii?Q?65JwJjp3mw=3D=3D?=
X-Exchange-RoutingPolicyChecked: Jd2FUOR9NIVkZgNMx9ue6SG/nrPo+BMzfNnCn2ZKujI+rQiKynqeohlN+XDkZrZB6uxsKJkD3SpC9Ay6hXzeIWSGoHZQat4D/OT0E4oz7bse08dlj7gAAU5YL2LFLFqHEVbfL2fP1MKN49fUVgq9XMshlXd/q3dDkjiU/YagTP30D2KiUr2pl8q7JxYDOm2B1vDN4BoCQr10n9gYgeRyXfvSgM4dVAzKFK75njIBGfWu8s1rtBNxlyh2XHQHMyxAK/8Eiw8oqk1ACnOkBwzQ9T3LsVQHVXcC5n0JHt51yU+vjTd1tDrC/aAd+N8kboeqdxh9GRSs86SvgLmUQE8Wvw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f43ed67-c55e-4a8a-40a2-08df570e63ac
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:39:02.5443 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kwiC/9Z1/vT2pEUNBWribvwVv56q+Nt3zjpUvXzm7LRzgsNCICBOWk3aP1HeAkL+WT8rVPM5ni6ZpUpWR7nNMg==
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The offset of a PMT telemetry sample, its bits, and whether it is there
at all depend on the GUID of the telemetry, like the Level Zero sysman
keeps it, but xe reads its samples at fixed offsets on any GUID.

Add a table of the PUNIT GUIDs, grouped by the revision of their PMT
definition, each with the samples xe reads from it, written as in the PMT
definition: the sampleID of the SampleGroup, and the size, lsb and msb of
the sample in it. For instance, the definition of the BMG PUNIT telemetry,
GUID 0x1e2f8200, is in:
https://github.com/intel/Intel-PMT/blob/main/xml/BMG/PUNIT/bmg_punit_aggregator.xml

A sample like FAN1_PWM, defined there as:

	<TELEM:SampleGroup name="Container_11" sampleID="11" ...>
		<TELC:sample name="FAN1_PWM" ...>
			<TELC:size>16</TELC:size>
			<TELC:lsb>0</TELC:lsb>
			<TELC:msb>15</TELC:msb>

is added as XE_PMT_FAN1_PWM in enum xe_pmt_sample, and to the table of
each GUID that has it as:

	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),

The size must match the lsb and msb, or the build fails.

Add xe_pmt_read_sample() to read a sample as defined for the GUID of the
device. A GUID that is not listed uses the latest table of its platform.
The samples are added with their users, at the offsets xe reads them
today, and with a note where the PMT definition of a GUID has another
sample there, so this does not change what is read.

v2 (Rodrigo+LLM):
 - Say that the offset, the bits and the presence of a sample depend on
   the GUID (Karthik).
 - Check that the msb fits in the sample, check the sample, and warn when
   a GUID is not listed (Karthik).
 - Fix the BMG G21 and G31 paths, and document -EINVAL and -ENOENT
   (Karthik).
 - Say that the sampleID comes from the aggregator XML, not from the
   interface one (Karthik).

v3 (Rodrigo+LLM):
 - Read the sample from the GUID already found, instead of looking it
   up again in xe_pmt_read() (Sashiko).
 - Use if/else instead of a ternary of two enum types (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 151 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h |  13 +++
 2 files changed, 164 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index e558f635bbf5..131fbbe7b572 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -774,6 +774,157 @@ int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 cou
 	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
 }
 
+/*
+ * PMT telemetry samples, as in the aggregator XML of the PMT definition of
+ * each GUID: the sampleID of the SampleGroup, and the size, lsb and msb of the
+ * sample in it. The sampleID of a sample in the aggregator interface XML is
+ * another number, not used here. For instance, FAN1_PWM in the definition of
+ * the BMG PUNIT telemetry:
+ *
+ *	<TELEM:SampleGroup name="Container_11" sampleID="11" ...>
+ *		...
+ *		<TELC:sample name="FAN1_PWM" ...>
+ *			...
+ *			<TELC:size>16</TELC:size>
+ *			<TELC:lsb>0</TELC:lsb>
+ *			<TELC:msb>15</TELC:msb>
+ *
+ * is XE_PMT_FAN1_PWM in enum xe_pmt_sample, and in the table of each GUID
+ * that has it:
+ *
+ *	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
+ *
+ * A sample that a GUID does not have is left out, with size 0. A sample that
+ * is read where the definition of a GUID has another one notes it.
+ */
+struct xe_pmt_sample_def {
+	u16 sample_id;
+	u8 size;
+	u8 lsb;
+};
+
+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
+	.sample_id = (_id),							\
+	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
+		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
+	.lsb = (_lsb),								\
+}
+
+/* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
+static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
+};
+
+/* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
+static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
+};
+
+/* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
+static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
+};
+
+/* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
+static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
+};
+
+static const struct {
+	u32 guid;
+	const struct xe_pmt_sample_def *samples;
+} xe_pmt_guids[] = {
+	{ 0x1e2f8200, bmg_punit_rev1 },	/* BMG G21 PUNIT rev1 */
+	{ 0x1e2f8201, bmg_punit_rev2 },	/* BMG G21 PUNIT rev2 */
+	{ 0x1e2f8202, bmg_punit_rev3 },	/* BMG G21 PUNIT rev3 */
+	{ 0x1e2f8300, bmg_punit_rev1 },	/* BMG G31 PUNIT rev1 */
+	{ 0x1e2f8301, bmg_punit_rev2 },	/* BMG G31 PUNIT rev2 */
+	{ 0x1e2f8302, bmg_punit_rev3 },	/* BMG G31 PUNIT rev3 */
+	{ 0x1e2fa030, cri_punit },	/* CRI PUNIT rev0 */
+	{ 0x1e2fa031, cri_punit },	/* CRI PUNIT rev1 */
+};
+
+static const struct xe_pmt_sample_def *
+xe_pmt_sample_def(struct xe_device *xe, u32 guid, enum xe_pmt_sample sample)
+{
+	const struct xe_pmt_sample_def *samples = NULL;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(xe_pmt_guids); i++) {
+		if (xe_pmt_guids[i].guid == guid) {
+			samples = xe_pmt_guids[i].samples;
+			break;
+		}
+	}
+
+	/* A GUID that is not listed uses the latest table of its platform */
+	if (!samples) {
+		switch (xe->info.platform) {
+		case XE_BATTLEMAGE:
+			samples = bmg_punit_rev3;
+			break;
+		case XE_CRESCENTISLAND:
+			samples = cri_punit;
+			break;
+		default:
+			return NULL;
+		}
+
+		drm_warn_once(&xe->drm,
+			      "PMT telemetry GUID 0x%08x is not listed, using the latest definition\n",
+			      guid);
+	}
+
+	return samples[sample].size ? &samples[sample] : NULL;
+}
+
+/**
+ * xe_pmt_read_sample - Read a PMT telemetry sample
+ * @xe: valid xe device
+ * @sample: sample to read
+ * @val: returned value of the sample
+ *
+ * Read @sample from the PUNIT telemetry, as defined for the GUID of the
+ * device.
+ *
+ * Return:
+ * * -ENODATA device is not active
+ * * -EINVAL unsupported platform, or invalid @sample
+ * * -ENOENT the device has no PUNIT telemetry, or its telemetry does not
+ *   have @sample
+ * * 0 success
+ * * or any error from xe_pmt_telem_read()
+ */
+int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val)
+{
+	const struct xe_pmt_sample_def *def;
+	u32 record;
+	u64 data;
+	u32 guid;
+	int ret;
+
+	if (sample >= XE_PMT_SAMPLE_COUNT)
+		return -EINVAL;
+
+	if (xe->info.platform == XE_CRESCENTISLAND)
+		record = XE_PMT_CRI_PUNIT;
+	else
+		record = XE_PMT_BMG_PUNIT;
+
+	ret = xe_pmt_get_telem_guid(xe, record, &guid);
+	if (ret)
+		return ret;
+
+	def = xe_pmt_sample_def(xe, guid, sample);
+	if (!def)
+		return -ENOENT;
+
+	ret = xe_pmt_telem_read(xe->drm.dev, guid, &data, def->sample_id * sizeof(u64),
+				sizeof(data));
+	if (ret != sizeof(data))
+		return ret < 0 ? ret : -EIO;
+
+	*val = (data >> def->lsb) & GENMASK_ULL(def->size - 1, 0);
+
+	return 0;
+}
+
 /**
  * xe_vsec_init - Initialize resources and add intel_vsec auxiliary
  * interface
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 534adfb99c8a..8a1fd9bc48b2 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -9,6 +9,18 @@
 struct device;
 struct xe_device;
 
+/**
+ * enum xe_pmt_sample - PMT telemetry samples read by xe
+ * @XE_PMT_SAMPLE_COUNT: number of samples
+ *
+ * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
+ * telemetry, in upper case, like XE_PMT_FAN1_PWM for FAN1_PWM. The samples are
+ * read with xe_pmt_read_sample().
+ */
+enum xe_pmt_sample {
+	XE_PMT_SAMPLE_COUNT,
+};
+
 /**
  * enum xe_pmt_bmg_record - PMT records of BMG
  * @XE_PMT_BMG_PUNIT: PUNIT
@@ -43,5 +55,6 @@ void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
 int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
+int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
 
 #endif
-- 
2.56.0

