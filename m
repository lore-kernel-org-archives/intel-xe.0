Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8E1606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G1X8go6W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E11C610FA68;
	Mon, 14 Dec 2026 20:31:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8668110FA68
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280260; x=1828816260;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=fZwDOpTE58sDe5kW+FhrHx1uHYXja1rrIUavRtxXfRs=;
 b=G1X8go6WUM/Dz8/nt7Z/Y2X0aFShtyL7lvVDNovmdU/FnpeHEYZW+mEq
 bAoJjAulvAiJbBzc5TPZEVsjs0kqtk0Vb3W+GvkByHiheNCMYJp8R6Jm2
 ugn8rv1afMhTHpg/XX+oVL8jQgV+JIHPWIGXr2hJrNqIUti/Cveru6vhd
 q/dj7e8uw6P9GaWSz+9C8LRqz1B6LfwCyr41D7MSA788IsKbkzfOnDK/D
 h/c0M9XDPvCPvHB284crSRMOyIaiWXHzygswaKHNtjgn3zE+gBxuV9LOD
 ucZXpU71Wd3fgBNRZUY998UErKP/B1rPPdrq0mrnvzCeCAjoP7eirW05I w==;
X-CSE-ConnectionGUID: yXlq/TkqQ8uBCSKy4IE/Ew==
X-CSE-MsgGUID: lzb+VKg3Sj+uwRvJloZ2Hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6318420"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6318420"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:57 -0800
X-CSE-ConnectionGUID: YyXi2MEVQ2q2Q586tuBXhA==
X-CSE-MsgGUID: tBkkxLYgT92amamyMcp1Xg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16938495"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:30:58 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:56 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:30:56 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.40) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:30:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LO1Ap9KtG7MY/4IF1SsEHn7m5dUlT9IAM50HcIV3nJniqtBNFXFTVqP56clanNYGHoUH1tzxhrd1QhrdcD8JFEA76mFpct+Auy4RQOux2PN/IuMSKQ1qa9ePdCp/jMszos09K3hXT3klIG45+pQxS5j7As9yQYmg8qzBTb7OCjG8G9dGgw2IVx+cjohf+irzKDuaIE0UPTaQ2wNVOEiT+n5EtwpD+Fjk2+MzcmpO/1uULCMeGiNdaYY7yK+iWuP+hmTP/k8f9EUEIXjX1sTaJ64HsxMIkTg16efM48EZYHUmUDMZofVuRjMNsnuyOL5aNtk+s+/4aUk3sk6Oo61o4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fZwDOpTE58sDe5kW+FhrHx1uHYXja1rrIUavRtxXfRs=;
 b=tYlGIsk8PP+I4lUa55A+EAgdGeUqfpyR6AJGouvzFdHFtHiEap4TTmQAzWkRPGGanVxcUJbrp/knnDo3uWotnINlRt7zgTVB3DwkuRHVzvcofpVnIPg7WyGTe/6BcYZxUU4ARCxphEBqtouyNFyxIuo55sq5LUw7BuO/7++R6FsAI//UGd3KPXjBgMBPmd2mkzu1SQ+H8F8Mj1LfuykMsstEYo4tx9PRf3Xln/graAY1QkQTKNk00naSRld8/vOIfxOND27JXAdJNQRfvnKee8Njm6KSlVPcVF6eYzQJBRTYJqvD2MfLJZQJOzvR8LAqSCqKPvXqD34fKv2ftPjI9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB6446.namprd11.prod.outlook.com (2603:10b6:8:c5::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.17; Mon, 14 Dec 2026 20:30:52 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:30:52 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 07/13] drm/xe/vsec: Add the PMT telemetry samples per GUID
Date: Mon, 14 Dec 2026 15:28:13 -0500
Message-ID: <20261214202805.1739731-22-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0245.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::10) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS0PR11MB6446:EE_
X-MS-Office365-Filtering-Correlation-Id: e30488d4-ff72-4a0f-ae4e-08df5a2125be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|22082099003|18002099003|261021121427099003|261102123227099003|261022105027099003|261022115727099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: bWRl7Z744JkSOPEZECKQImmg0KL9HQtA8Whv7X00O9tnEuPQmvkCcY49I/L51kdDZwAM2VpT2hPGvHog4lugUEidNTEZCUsa/lVgyrjf/g7jDQhQA1CFnIHaEY73PSVCVEtILFQFOlgUHU60KLle2eFG6aeoQcwmyVDYjSW1k6TW9sFEsFFouTEm5+ZWVFA+HBxmsrSbKExy2ApyWDgJS7v8b4iPNON6pl5/CF3GpD6/MbijaIwvuJxpn/SqSIsuQPE6HAtlKMPZGiX9SPKnQRlc7bgrqaK/O0yoKZ3Xb6i03RZC0sdHcsUSNLE1fsOsGy7aLQbuiGEeSLPVpf++W8yNsx5JYQbptPkOQJEbVs0bhWo5F/WG3SOTU+Vg+wPxmlVGbEwlOT0ZjU3Nc51kKAUqSWcoVos3yKz9X6oc6qUO7DPRqKETUcnOn1MngL6k+0pfgyAmn4Riv1qNisZvW3+719C4FvHp6A54VKYZtKY96OuPFUl24/wq2BFXCEFxemGVY9J7/rLHPUac3A/r+nBxSqlGspn1Q5ddKcEpLPxPjkq4733XxyhOBIjilHrhab+gzNOAPMv8fn0MyR7UVZCyLlt3Nnp/R09RfqDLjGTpnoh5a0lpYpU6Ol+hvzuj
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022115727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3N7xtcBsEMyd259WTMI5ehqyCqEB5GBW+0damSyUkdRA8Qmg+ZLtfCCIymWm?=
 =?us-ascii?Q?OEM90a1Ab+tBAw5cHB+Mya3dIHuybBcT60OXe4+1mwxbYo9BfZxbof20XMAQ?=
 =?us-ascii?Q?QSEdljcytrtbyUlJRuTYhH16JMoISvHTZ+aWNuMtohAyeorsjT4t6r//NSIE?=
 =?us-ascii?Q?CjKIZhbZqiUPQjlYWw6PwCB9sR+PfQREh0WZ/6x+7nIO17M/nbI4GRpLSCq+?=
 =?us-ascii?Q?5S2T0JC7fw10MmUkuqDhX+CJe3yiM+AAST6e0n3QPXI77Ha2xtgpo8ZvwGZq?=
 =?us-ascii?Q?7VI4HKfhU3F4tn2/smZ/zoGcapfCshPAVe/7+2gY/0Tw5W1vfA6Mjvv805Og?=
 =?us-ascii?Q?tMEqt7Ynm3UW0OS6PHsP3slotZZxyOUg0hiavaoCC8leyZBs77Qh6SFYsacI?=
 =?us-ascii?Q?bVx/dTQGzN+lUnFcVgbRZIBOjMI0qiQhoS9PKxcODuU783N6BYBRRpx2HGmC?=
 =?us-ascii?Q?kXOKgc28/BtpyHeqPXCpewJU50RU6w7plMxLtoUdtlz+0ZT1lELQka/KbCaD?=
 =?us-ascii?Q?NVAmikgNvFoCa/mKx/3JonsKLzW0YQ+bKt0yn00MwPxi5PQkt16g5e2HPJwG?=
 =?us-ascii?Q?9zJ/HYmRbxDoPmQX5GmXU9vr1U4msaMLWRTRa34S/rmf/Qqk5sUnv/SlopYo?=
 =?us-ascii?Q?k4N4f0id4P8GR8KEeQ8W2WHbh7QpcEYwCHrYh9dZBNBCehi+TWcdEW2z/1f8?=
 =?us-ascii?Q?1esUw38wD2QzhR2RUaBR2KAaMdGjvryuZzA4qeQ7BD5XbMQkGH8bSmXTENSk?=
 =?us-ascii?Q?Pb6DtpnkTe0s0SgJkoQH3sNEsYsyQDpR7hVZIcOBDf6T2h23ilyuNkIkOibx?=
 =?us-ascii?Q?H3IHW63yKHttmejSaYB8AoX7ZEVOT/QiawbtZpbM3ZlNTINrsDtSnackaHIb?=
 =?us-ascii?Q?YBEo2awj5Br/tPzeykMKb2mWztPtbkZLXFZxF9VuI0lt4gaz9mDQ1QbEoQH2?=
 =?us-ascii?Q?r4PGz41+V1VaVOgZOSopx2lPP8VUtUh8VUAvJPMRSzWTyxRE1zxoTTTXp1lE?=
 =?us-ascii?Q?uMJSvADQvbRZRcYZwuXUGaDVcDORbxBHB230RaZCA5keDVdVWh/ehuR7Y4dd?=
 =?us-ascii?Q?1pSYnBgtElWi4pmMnK8UT7hi+MJqozvCZgPnOyVN2ZISeGMud7a0Cvfe8cEx?=
 =?us-ascii?Q?Iyclgtzuvsh++nPy8n4Fx+iTtynzAWA2R+HkUK9y+3xx773rUYob5cwQjTnK?=
 =?us-ascii?Q?83BYOIZl1ROyzmvrykJhnQVlqYwsGBbT/jpcC5cD1DC5MgjT34nM8cZcbOxo?=
 =?us-ascii?Q?DURdkZw3ySytU7D3RU94WIn9J6titDnETU6slkKWoydOy9YhmtsioS+zOn7c?=
 =?us-ascii?Q?7OnEvcwkBrzySM4tNQWzC34Ml2uckfcnybOwD0Ul1cpy/JmRoaqqbkQ3xCBz?=
 =?us-ascii?Q?CFo423gRTw/XK1DvDkubU3Au8EojVKdJXHhcFijz66XXgLuiyLn7kXZ5dWNo?=
 =?us-ascii?Q?fbojiQsGVGM7FAaEgxh400WaLXPC0u8dTIhBKT2S9sk7IbK/Z7pKneeoKPut?=
 =?us-ascii?Q?aIDByfx9i8ZpExSyfa66AC65M1m4acjUcEg3j61lJRAZ9Mzprkw0/OxuTBPy?=
 =?us-ascii?Q?OIqKwZvqZth8delJsKejS4zxbozWUP0rI6Y/1aK6se07b8ssZTGwi8CoC0nv?=
 =?us-ascii?Q?H+A7rF3lVo+cTxQpmv7tJvIP3Xodf3txCQZQyiIQo1cowgzv3ZKz7xEazGpq?=
 =?us-ascii?Q?Yimmuk025MsgDPz2G2TViiaoX+uOSdb0ImHpfD7UQz6NB8BX80LnXRPUy05x?=
 =?us-ascii?Q?4UF0w3Mehg=3D=3D?=
X-Exchange-RoutingPolicyChecked: XsexkFiEj44TfBe6/Z7iVe32hd5Sx+eh3qXqvkvdBJLPHLEHUracMZMKkQqXP53g/7oq6BK9QYQas3qDPl0L1SvdnSLa0Yti5jFh97NPYwrPxXo9NhqhnNzctWRb+Ib/zRvPC0xSCgOFemTutKvKhjs7uq3yUBEEcysb+yZGbtmDhsbyU79hPcJI+lx9wclPl7Lbov10QVAQmvk5zrY4h8fV5klL1nwyFTUdB2fg7I90AmaJt/UstU46qDJ4WaJ4P+xW7WiiMqCxb9uvihRCwUe+uGa6fVIwkFYgk6e4XgXgh3K+Mtly5PshzkTfWcOFx8xvxcABg+5IhJAZFkQvyw==
X-MS-Exchange-CrossTenant-Network-Message-Id: e30488d4-ff72-4a0f-ae4e-08df5a2125be
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:30:52.5857 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kdHRcLFEVJWHAOI32Z6kHAlJOF+U3t9Nb3dlAYnZucZwJfK3j50WIS2yGJD0fXOjTsHb03rYVNz6dTO/DbWmDQ==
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
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 151 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h |  13 +++
 2 files changed, 164 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 4ba80e877fc8..34a21f2584be 100644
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
index d7e44061c0f5..2c73e28cf125 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -8,6 +8,18 @@
 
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
@@ -41,5 +53,6 @@ enum xe_pmt_cri_record {
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
+int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
 
 #endif
-- 
2.56.0

