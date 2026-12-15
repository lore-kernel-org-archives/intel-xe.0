Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21403606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WK5F98jA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D660010F3D8;
	Tue, 15 Dec 2026 03:36:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A49B510F39D
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 03:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305761; x=1828841761;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=1BxcybiRseKp8+dGHDrFfivuW8yrkjkjqnv3SwavQ6o=;
 b=WK5F98jApjpEqNk+KdC60l+CxpiMitD2EQN4EDQLbbQaI49Uq7NYr+xC
 vXz7+scBTxcpAll2U9YhHaXOZ8FT33rdcVK0T3YenAdpuDvUGk1nf3GM5
 qoLS71SHFZxdD1itmncUq4LjRez0lSf+nUgjhBmhuNwvI6eAKQZeKZdX8
 uqKBvMNd+9FVaifwnGEkUe+g8I29qQcsoyfp0xRyKjuDhoS6tj9CH4QB4
 f/AIs6Aqof3a0t7cpV81FTYr+RuGLhFpI5vF9GtPMxd/UmRD3BtZcv+G0
 cF1xCQ9coQ2pGWcdI/4Z/Ds5+3HiejBCFmusLkTwikQx3d706Ar7jXTrf g==;
X-CSE-ConnectionGUID: sQykC1gaS52D3yfC1UqorA==
X-CSE-MsgGUID: fJum2gzsTV6ldQarYSkwPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6342528"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6342528"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:01 -0800
X-CSE-ConnectionGUID: 2h4R6ruGQQS14JttRSEltQ==
X-CSE-MsgGUID: GIUEH7LAQyWj2qgIMon5Zg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16889451"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:36:01 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 19:36:01 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.7) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 19:36:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r6IsWdkxHvWEtju1fHpPPcBngARhQyAj1aF4d7aJsvUUqXbgjWuUzLesPHd+/aRyL4TIAjKcCDixOgiOdDx1EO89Hbh9eXmzZ1kPzspWCmW3FWQTsHVNfKSlbB5e1erB2WyQprqQ4ZLZJuZERkxz57fbJiXacN3eZcVB3pKZ9AiRd/+oVsXZ099inTz3cn34uknSTPUue4RORO9caBrNrHz1mosUyo2ercl85cMHD6lRWIYLgRY2hXZ3jTurfrBjYx1B7znL0HJg4XUs4Y1X1jUABv5JyePhs01RJ1UorqzYgz26mRZBrwcb/cBBkqPpV8Q/FDvyteIUTA4Z2B5y0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1BxcybiRseKp8+dGHDrFfivuW8yrkjkjqnv3SwavQ6o=;
 b=oKAKZuMre24Ps9FYkNE1t16/49zFVCks9CJI9DH4MZgKOfLzzCor81/lY5FhL4MFL+GSky7HPgqP8lxdtEju1gQx6KKCvsIcW5tEmOKGOdHtkRXLr0RdFPEpzFDDPJlfPN1A4dsmAvPiq1AvLzTiJP9p/PveDUJzfNxz+sn6VUoFhfhTnHTvHMSvgKLDJFnsHMSaxN3ZldL9n6DsVQRKwv+kcd7n+4h1nmB1KSARlEK0INlXsRyLrVcxFHHwPMMuA7zLtQ+nsfX48b+ntEYPzy8BSy2YwuRZgrwdOkmCKfA6BdnfwTX+KYbZ3TDJ0fx8Oq1e+NmZYfR+lEyjNGfoxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB6822.namprd11.prod.outlook.com (2603:10b6:806:29f::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 15 Dec 2026 03:35:58 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 03:35:58 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 08/14] drm/xe/vsec: Add the PMT telemetry samples per GUID
Date: Mon, 14 Dec 2026 22:35:41 -0500
Message-ID: <20261215033532.2970763-24-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR03CA0013.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::18) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB6822:EE_
X-MS-Office365-Filtering-Correlation-Id: 100026c8-6382-4525-cd85-08df5a5c883a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261022115727099003|261021121427099003|261026140227099003|261026121527099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info: PMBH9XSVUPXCq1L7mv1GFaWiYFmWP5IJgAPOiubgbatjxNjX8/AuryLMstHAtF1BqJnwqiRh4nA3U8bXzFg9FFMoHS6FDChELW9ojTPAy5ZPijoHB/F0E7DbdnYr31gCEXuz/34LCBUHGDjmLA+Lv6/1eFBOyrDxXOStiVQOdtCnn1prQLPmO/ycMeJB02S/CUJej38SbfKNu06/q2vH+wnp0HJ7aWRjtBQ7CvMjfSscsYF7FsUNrUTDJ7zI/pJhcaLewb2Jz0wzm5rEJk7uQoTqQQ2MsKqUDXBM+gA9i1xlTe6456g8izWsWnlEs8fKD6AJ0zrpYHa0l+J6eua/5jl7nzRuu2XF44BI5Wxod11WeFqCECsRdMRr2zAOTjC3SNQC7pZZt+9FGDlXc4U4C/+2hFF0tqHWy5Uc/g3g3YWN2hSxmdl2MYbHnZul92ZeIAIginKDcDO4DpZysiW1A3hTCu9k/J1BXK7u6f0oXTprNNdm+WnhzjfAH1VUtmLzvLv3SW/ZnDtQ76sy8XeTppTFKbQ7pPM6eUYIVesk3RBiOifp8yYPA/xBHCEOl9vehFwsP15QFRI3Zam+O/ZQU1mWujq8FXMNz06uUAP6JU5GSMr0EZJ3fVcsMklSuNyC
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261022115727099003)(261021121427099003)(261026140227099003)(261026121527099003)(6133799003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mzbxXVw+HOL2c9ltrgZxPPCfRl2z7GRuphsYjI+t7RZtBK1wdopQpLt7Qz19?=
 =?us-ascii?Q?FSVJYOWehl7I0+SHFvEt5CfO1s1rSpvIc5WWwPM25ikz4BDj31SxXTPzdoVx?=
 =?us-ascii?Q?KSsVj3rMDlseM+P78hxE6XcditY9tpqDLBP8GryyoMcvn+7CfJiic4LnRW6M?=
 =?us-ascii?Q?wLf7AliQ7alYtcw/fN4/ErkhRDxn96NmyhuZzbpqodgkc6/qmc0yBXzJLM3/?=
 =?us-ascii?Q?30BwXJcvfjGaJ+zFMhMp9GY9AEB5WnzEU350fCu9AHaqI3c+xCq/N3/RqiQ9?=
 =?us-ascii?Q?jt172bLw1l70Nyp0uoCsa0akpoSHZ3aY6gOoV2eo3NWn40CmP+BATci1BYGn?=
 =?us-ascii?Q?2+ITbjGrwCZQajoRnvYVLVf/Mn9Imcnpt7uTBGCt84w3IVQDy1ZJdI1rR5JI?=
 =?us-ascii?Q?PChmnERQgf/EIA3DI2OJJvY2ou8YDIV+RfyOMB2JIfTtcajD27gvSgID3fCq?=
 =?us-ascii?Q?e8SsjHIZ70zAACKvJ+YtPX4J4InHbHKKdfNsFtjVjkHYDCrR5w1NH0u4uzrI?=
 =?us-ascii?Q?x9ftilXX+7QrkUIYdu4FpwQkA/XErea4mZ10qK7P4er3o1Jg6zoMt7ZZAgoX?=
 =?us-ascii?Q?pwl1sfp7sNr0Do746wNcVLcM9rTeeih2phJ15EGIgO68GXow/BMp+oFd1h3v?=
 =?us-ascii?Q?Q0RhwK0xKKtDqQsU/bIpt6EcwxTLu+diz1UTJgVMeUVr/eCEIQ2TWRzKpVqJ?=
 =?us-ascii?Q?S6ygM+9o3usqbTXGTqlqMmuB+rZS3DBYFiL434pqYnynX+W035bH1LuDq1sW?=
 =?us-ascii?Q?UtgNKpqtXkKdQfWyawiu4a84QwDj20wK6tb6OJcqXQkcfz97KBHkcXTPLT/n?=
 =?us-ascii?Q?KaH5VLK8fY86EwxzpiAy7+/xpVgc6bYONns9xDs1knZHlI1rzLGz1AH2IYG0?=
 =?us-ascii?Q?gQruhnocj4A/LDmLeVpzQzrL0xA0f4xqtFZmSDRQ4dzKsoP7yEM6se40RRHC?=
 =?us-ascii?Q?4CKd/6+jBbq5WilhnxpsV/isWQG0VMCPMEyhfx6iAvPPSENUQuyzsf6cwKHa?=
 =?us-ascii?Q?X8dqj7QaUDOpAcIl+mhS1xMU6qYcLB1q77xRo09dje0yAraTBlpOmdUSCG2S?=
 =?us-ascii?Q?RqYTMjlJHtxzFzeoM5QqVIZDRU3H7kCkbCkQq59bg/jgrUVDaFIFDP8XhcYp?=
 =?us-ascii?Q?6Es5T4cwPeofSjERvf6oMGBjJkcyQ8KOBZYch1nkX0eqPXcX907TF+U4r7mD?=
 =?us-ascii?Q?sgBUZGXEsvNKLiipRuGwCc6Cav+XtQAOEt6Fs07Zb0OdmcuDsxroclNpA22w?=
 =?us-ascii?Q?Gy4wP9bsOzJSd1ey1dypUABmYM5lsxrfWEE3KkFcvVOuJ3k7DUOxGhBLA3XP?=
 =?us-ascii?Q?yTC17GMh5OYMUpCIV7+n2D2gj3DV3IYaUOnVFjozOmJQiNML4NDWgJeUACjl?=
 =?us-ascii?Q?BKCIZu+jJmYt3hs2xR2a6RkXPlI7HeAc89nAWkjfKheuPUmBBg5h1gIU8xqg?=
 =?us-ascii?Q?SJe0MLW/v4J/meawydlXA75+OLB9aFP7pCbXdikE/d2qE49SqqWPISo22ruh?=
 =?us-ascii?Q?blX/F/1igrhGJCKBWKKpsw9UzCbp6izJPV7hZA8UGKPyrVVmSgAMkdpVi5Bj?=
 =?us-ascii?Q?GA+hoNb3l7xxdAxoVywA0Twt5muTx6JOK6bqIV7HsIz8OvbKMmZCOssRT9B9?=
 =?us-ascii?Q?vzHqjfOG+UjrllwQOciRNvqGPt3DHPHLHn/9wupJDNPTuj54lwKKdit7PCXf?=
 =?us-ascii?Q?aOPKz04VRK2q+1jc1cuWXa9bneqzDC1jXNzCHgg6PPdzF7eGwsDB9ta30W7v?=
 =?us-ascii?Q?6MX7qG/d+g=3D=3D?=
X-Exchange-RoutingPolicyChecked: ilSYrF4Hnql/35DBjbcAkjk7Gd0uwPOXpRRR9wQo7RFfOt/GlyMw/u13V9CO3VeWRk26evnQNQZIxmZC+mhG/T+Yw/oEeSlQi3PeOle4aG7bOMwYMckw1Zk5abjS1limQuO7GIv7D171K8zJU+gTNcNLHViLni4kgyufxynviRO9vXYbL+FlClpmMpRUCqhzITi7al1I/QUqtBNV6PlOR8Ntth/x2cWDHF73umA88NP5GzAJ64Qbfo+iNaMBAQx9AyM/Ligcz75i5iigPm1qm0QUA8kEcbMAiYcQPsF+7Moeful7eYeO/wzB6GH5ppZfDIS2Eo5oR60k6/bcQvgMJA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 100026c8-6382-4525-cd85-08df5a5c883a
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:35:58.1787 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gmZWAIz5L7DnElnns3+qcsNvm4DjEikftAu/chiAl05FL79vOz0hqkWeKDXQKrpWl2a0drRllsQaqioP/KQGpg==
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
X-Spam-Status: No, score=-25.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
The tables start empty: the next patches add each sample together with
its user, at the offset xe reads it today, with a note where the PMT
definition of a GUID has another sample there, so they do not change
what is read.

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

v5 (Rodrigo+LLM):
 - Assert that it is not a VF, like the other PMT functions (Mike).
 - Document the context of xe_pmt_read_sample(), and that the tables
   start empty (Sashiko).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 156 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h |  13 +++
 2 files changed, 169 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 3519ac33103e..232e1678618b 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -786,6 +786,162 @@ int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 cou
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
+ * Context: Process context. Can sleep, waiting for the firmware, and takes
+ * xe->pmt.lock.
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
+	xe_assert(xe, !IS_SRIOV_VF(xe));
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

