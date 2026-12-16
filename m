Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBDF606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B7QVMWi1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A59D1112A15;
	Wed, 16 Dec 2026 15:13:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43D53112A01
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433988; x=1828969988;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=tHNWErAJOZ5S5pir22rZhj44Yi0KXhRSnRTipNHpt8c=;
 b=B7QVMWi10jQxm9ghBLAIUKpGcnQ2EOdfDXXsc9CSX05NSz5N6bhhLTx+
 LhKalWgNFWCGxAXX7lQ1WVVg3kRwjTIEDC+c4+BO88J/plYCo7wImUVLt
 8hlHfGgIt6Qgc6cyNtpe+rBZ+ldoOAdXbm46FAlR3715tTcdhBI2o1GzQ
 mUW+VWZO+vvq7532mj3EYXQSrX2lf3auNN3NEV6IKhn+85MGFLb/OI7OS
 DE7cc9+70g9ScwvWYCV0x1jAywI3swiTeBDCSdOeTRrIACc1Vupl6hb37
 3ZyKLymYPDAWfPXMJ1VPF4vbP1jPjotA0x9F2vplLrXyJfFTFG500gn8j Q==;
X-CSE-ConnectionGUID: NwxqAn7WSFyEGpLiSqkUCg==
X-CSE-MsgGUID: YOPCdDntQNiCl5fZhMn/8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6524890"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6524890"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:07 -0800
X-CSE-ConnectionGUID: QsODTyszSTOZElFmU5c97g==
X-CSE-MsgGUID: j7O4AG/jSDaoSCSefPdmZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19090641"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:07 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:06 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:13:06 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.30) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wuw+PkkruEB62FTKF02Drjf4TELlAKmOzvdeaeN5LBRHYfui8mvaytkusLpNJXI/wOaYdwpDOZi8h3B9KZKig1UxQwWtdPsgbVNGJakjwFzO8A4fCAZd3o1u5zQ6IY6vCK268V9XCCIaxKg/L/uX/Vk8DsqtDyickOXCtOzc+suoIrbxjoUEsQxiDCUHo7bbfuqX+iGXH32vdFkdtOEsmY34H18xUvkPYRhtfCm+1gWUj4ddB4JFWk5vpMgqLcmyxybRanFrkpQQZt7MSXxdvJLr7jmiiaHLWn5DTT0/JT2SDtAEIWNdXn7yt4EHGl8X6JdXUAMSWXFgeq1bepLpIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tHNWErAJOZ5S5pir22rZhj44Yi0KXhRSnRTipNHpt8c=;
 b=UXJeAzdoO1e9Hli7YSY/tYSOdMMsOvoAa+1QexZrqviEdYPrBbftUdoyquPVkBMYFo+LZ0mb+99Z/v0FkSiqkVfsEx3FIEx8BQvlBF2M6MYJU1/OWaZZaf2r1L2/aQ31xQs+9eFe7PKAQONK3XW0d3a+7u/EKv8lm6YnrnRyAsXTv5IoHWVVXpaIRAOfZ2eG25yEW5WhIFwScfkDQzdgBc7u7KflNMnGelQ10giMoWdKXovYrtTNh5+J1fOG+Ysk3yVf791/CriYn2NJ4LNjSWjxXhBqbP2tgnVRVdLGjnIWUyUPFGlX5tJjmXyuuyCvBOjDq5TmyCCxlaJ1l7KSKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:12:56 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:12:56 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 08/14] drm/xe/vsec: Add the PMT telemetry samples per GUID
Date: Wed, 16 Dec 2026 10:12:29 -0500
Message-ID: <20261216151220.843098-24-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0161.namprd05.prod.outlook.com
 (2603:10b6:a03:339::16) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: c6679afb-5bf0-49f1-4864-08df5b870fe4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|6133799003|261009223027099003|18002099003|22082099003|261022115727099003|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: uwyTg8G6ftaGv+UnICp+EScBetbMVp5AeENSayz1CUcUrHQGNm5ywbJI6t/JLrL1Y+MwsAMpoT+zdrRQGQLGw44TYDZEZnfHuonPVNZWkkW/FelCe0veum66YvS0yahTJSHSLAlJxVqGX8e3cYcYfvPPYgo2Wi8mRfTtARwnaZtseiXzTBNTQu8XcmzLJ6T/6xVs9ot0ZYcNx7z/bhD7oQo71ryVQr4qMpclQDKxZScu3vNwqXYy3Ue0SX2Qz+ium5Er6nf632IA6uq2MvaoeExV2wo5/MICNIIWmT1qYvolnwuvU1i6RYpF8mVyHva21/Fz9n6TlplSoprxQ68LgNOnTQWnrBvX1qRQomckRgDcEAWsZ3weGBdg0pZeY+t1Ff3B+iA04lI1BUkUwjjHiz3eI3w5cutKMFT8P5AJ/ExtEXq2xGbC7uzygk+FxaMIX/vkVdLmc5VdXb1XQv8JFOSkajRoyKnbcXYI+vaf9ZKqkzrhQnhCIyOggNO6ciw1PbnEGSyL6uDcjDizhDEITg/ZKIqcW2/S85NlZsLkhGDkaMCCN/CMsy1s1f2zgLKa52sTZT0NO+NDUIT6G4M9aHWYvHnUGK76v92ydmzDgWhZb7NFDnVktbUiV48FmBQL
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261022115727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ioGX8kW88vYpZ8unMmOKeDKOKVRVjdMq5Q9l7mcqbVV08vrvoGxRKLDApDwc?=
 =?us-ascii?Q?G3+Ba8tx1xN8ZJw9zr+/EEecfRUG6CLdLt6XixhjGJ/d5AJbnyXxx+m+xyOR?=
 =?us-ascii?Q?EnrPFpIUjpRPaFpbFxBE+xFzorEEru5pxg1pPZ2F9dohA00ePhSSbqAjUOPt?=
 =?us-ascii?Q?a1o0WUEW5G+fixGpPCs1RrEEx7CgepynTg4a6PPeZ/5CFfwniXULIDqabxqn?=
 =?us-ascii?Q?wsjUlPTTD8vvYh2qHUSLM9u4+4IAqlkV4taAe00PYeZeTdfXP7Jw1NY81O9v?=
 =?us-ascii?Q?lSJPQ2QPYKi6QS+LZhoIHEgadhkpvn/DtHdXMd4xz2L8aXHlMXNZUNm0JtLG?=
 =?us-ascii?Q?8hhnB02fkd6xzAreAIUqNaqkE+6NLyOgze/mqrPpMNMF6LsNXnKfc6up2VCH?=
 =?us-ascii?Q?60XPsHYTof4keZMCY0kLyO8oEDpUOQqBBmqNzBp067yro4zv2coWy4JRdpWd?=
 =?us-ascii?Q?7J47GvqjWtkiw1bFCCIWaNAPBo2wpilDQehCjXRwIzz1MnMDLeCnITriuuhO?=
 =?us-ascii?Q?AVRZcsYhqAHfQQx9UKx5Om9vOxKCmcx/9Oy0G1VZqtzjwsUySeeXRKytsgb4?=
 =?us-ascii?Q?FnN+3v4dRrJv2zMOKdzo18US7rThMc69m6XcJEWF/U079TBE0PXGWPjswbIx?=
 =?us-ascii?Q?jpD2zmryoj6U2CFO/seCubTuFVpgnkRK/ullFw3MOxVs/qFvVkVVp6qlrz9P?=
 =?us-ascii?Q?MRoPjru2bFB/pgy+0tObCatpP7Ht6hdOmKSvL8CZk7Uk4vBuRRF6eAqInJ5i?=
 =?us-ascii?Q?U05lGmqMEar01gHNHjV9s0wtoEyS0zEx7AlTYkjuTIJWbVb4mxPZ8emeboGP?=
 =?us-ascii?Q?no5yAyMxPKoAuyQ0PpccZGCEnr9Fbm8eBwg3yb3pCVxQNqidbQTRNRM+I8k8?=
 =?us-ascii?Q?hDoQUUZpOWgKq8l0ELpFv+411wLmc9RnJpJ8RTnb8RRC9nipt16sPK6+T70I?=
 =?us-ascii?Q?cFcA+i9rPUCtSV1LUEVOqi/TSS0od9cOUL4ry7/pekyLD85WjrWQZwaLwbvU?=
 =?us-ascii?Q?4gYaMq8+yaIeOYDZEsBpNy2NaxDBrrhtvdTqoAOp7AfJMlKDnT0ZvK9EVqHI?=
 =?us-ascii?Q?U/2p5ZlNpQRsLs8nXcXPVT7MCebNTVbSpMdSvQ7JWNt/ZUWHw7+PWM0wBftB?=
 =?us-ascii?Q?pRMyKK6QSlnoU4qH46RTT2FhounvkN34KAlD3idua1ldpczHanhmMwzh8kOJ?=
 =?us-ascii?Q?ydVRLpqb5D4cQfeBxJJ0MSz9WJ5K0yoyN+6p4ZThuqTn8/FWFS0h1oS3CHCg?=
 =?us-ascii?Q?u+0oqeIVozcLJrEF4FzhloQzE3DugEiacxbDNLmUIfu/oTQi/FYkY1hdueBM?=
 =?us-ascii?Q?ZLLVUeM981Fgm3z8vbTV866N5c/W/ubPRCJC8fQFvzjvxc0uhSd77+essbbP?=
 =?us-ascii?Q?1RofGoAWEnFCX8EEbnhZ7CvYU+56laNw6Q0FjYfz2NoX6GUE1Zmah8DxfDYl?=
 =?us-ascii?Q?vRXiwSI3ad1Xm6B6FDgwsh6EXoU7Ek/UBl8THPSZjfKvrY7r/zmi1U1OAbf5?=
 =?us-ascii?Q?Sh2mRILkJFhnyvBLI/PTXWIFw+mi8dHQhLD/UhIn0brnDzeltuz/xj9Dy25Z?=
 =?us-ascii?Q?AgtPZc7qXe+ELCXxuyGlZkidoo34xve7MShWCwPtyazaC+hzM8FfbcYLD5B2?=
 =?us-ascii?Q?k0DsdA22bev6+FynMlQIt9rL+S2U1+ZmyuWlbE/UbNlR9eJU75d3ZCQTNudG?=
 =?us-ascii?Q?1v/4pbsvN19mgrPEqbfw7yUhcoudJyJKL2NwpZwCNd4DqKdPuqX7rTd5Z1FY?=
 =?us-ascii?Q?f8CGMamUAA=3D=3D?=
X-Exchange-RoutingPolicyChecked: cQ9PR0cRjSx3e9rYtgTFAithPExyTIk9sfhrHKI7ascFNcmk3/xHOPmpFUBzK1GWQROrouPAi/5Y+hEcpURC3kMbB1iJ1GYoAplKqk/ManDETttnj83GckqeT53OsrG0fiBRNJNZ2jVUPZoL9oIJmERbCLSpB1Iq9tyXcucPPMEHm2YbQeHblDLFJ51S+TZQ/Wh4tTpXJjvbh3NYLMMnG+5MhF6x3ygVXNmxkdGui0nyJVGi4Rdyo28nHVaybUyVAkJe5ti+07un2wUZhLOKQDCLBXPJwNovYbcM2GByU0TVEVXzq0lhQDrx5taFc+YllT7c6Ka/ifCMbJBXBHJ9yw==
X-MS-Exchange-CrossTenant-Network-Message-Id: c6679afb-5bf0-49f1-4864-08df5b870fe4
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:12:55.9509 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yhkWsFgwnXd3HYed5l5TcTAOS7GT+2Z6543+tpAJyl1qAdxk1KwdgEFl9qIJKdmFZDfliMTV+dnBwNp11zYrvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8385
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
X-Spam-Status: No, score=-25.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 04a86c5c4bfe..72d39a9604e1 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -785,6 +785,162 @@ int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 cou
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
index 830956800882..d0844a2d13f3 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -10,6 +10,18 @@ struct xe_device;
 
 #define XE_PMT_RECORD_MAX 3
 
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
@@ -43,5 +55,6 @@ enum xe_pmt_cri_record {
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
+int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
 
 #endif
-- 
2.56.0

