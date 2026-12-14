Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4ED2606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 20:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GZJ4M9I+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7928B10FA55;
	Mon, 14 Dec 2026 20:31:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3079010FA71
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 20:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280281; x=1828816281;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ksOpz7Bu5+hSwj/hKqyFZNfUN/7kW9JbmfQNALkAx7I=;
 b=GZJ4M9I+iqYRfUaQ5sFgNtewgXxuqFXqSEVQyFmO60FGgGAvGZJ+3+z1
 L7IlZPMb1bqGUviq7JA92lVlDy8kWTO6ValDAsPbtYJoKn83bb7R0ifS9
 LGTn1bEsAL+8mqq1jlwS9mLXyfv6sTwjlUyXTIBMW8d8Cnm0h64Ybi3B7
 yMnBlOrFKgFBPu0n/4AkxqbQo+U9MNjOjjtn8lKv+OJ9+ltUr22fNpk95
 95UyIkIzM2k7tf9tjp0nDpxsuVV/+MK6e8VUPBwWTlSIVciaANj6+hylv
 9wvy/hoPzMY0OLMlDbsIltOjdCLd/LXlo/A+/QqYk+LjP4zU80MxkBRWq g==;
X-CSE-ConnectionGUID: C741Vwp2SUuDXMkT3wby6A==
X-CSE-MsgGUID: TUqNcw1lRCizB/XOm2LNQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6351469"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6351469"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:31:17 -0800
X-CSE-ConnectionGUID: r9ob+UCWRY+f7SzX9grL7w==
X-CSE-MsgGUID: Dw7dcvoeQQOOHmAhDO9VkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="18479178"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:31:17 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:31:16 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 12:31:16 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.45) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 12:31:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BuQyuqIUKc4mdbOt6LUQQnIpknzvtr1D/mwVSD94VvwiVPJTjiwX4k2RHzTVaPfzRlCAbrVgmn/ZI6UuojONMEX+B0kSA2P453u0Nwo/JtZW9j8WdNcKsruVdVZQqj4xsKCQZGrzyTmo3bVySmXqdv77TuzvfA9JVOCjEs4Uo/jV69CVIDlFYmd0zwuedmQGCq7a+8+rNLn+z96JFsgovo3kCb4j5k6twY6ZxmtGfBydM2vfDhW2i15c7MJ2M3BIZqX+XlxHXn6nozBOH+neJOVXAjtw8W7Bu597fGF16gnj33QH9lWxtelFaEXnSJdNNzJLXrG4vwWAM1zKnbD59w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ksOpz7Bu5+hSwj/hKqyFZNfUN/7kW9JbmfQNALkAx7I=;
 b=G+wQg1aQiTC+0MDb2zJfvkQPPZaSIA4NOkwIPuMxZ9LNugIYDOPJdq7SJ35vzMGlneg3vUbNyUQd8Zwuj6WkIvx2m3VxTlvEtaTWwpvqyTF+SLcZQUKNnbxZQi3UC8vvqvIAPcDFnpkzigGWwX93cfoCjpbddz83QVOafji4yd0OolM0i/OpW2Kn7fbZRKGxlN5DVwiQemNlGgMXcZseLAFNn2mM72WvLciZQC1AIwlD7dJ3cnNjgIChOc60zk4SIy4FQYG8Pace9RcAVnPQawq6h5WeTxRHz9WER7Dz86tVFJSv6LOm376f0KEqbxaJjLVgzbYYKIT7XbiEo8RbdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB5921.namprd11.prod.outlook.com (2603:10b6:806:22a::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 20:31:08 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 20:31:08 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 13/13] drm/xe/debugfs: Only show the BMG G7 residency where
 the PMT telemetry has it
Date: Mon, 14 Dec 2026 15:28:19 -0500
Message-ID: <20261214202805.1739731-28-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0028.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::33) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB5921:EE_
X-MS-Office365-Filtering-Correlation-Id: a1008a6d-f66d-43f0-0384-08df5a212f17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|6133799003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: rFejuHYZtXQK8RTpFD0lPSQ/A7u2d/osFy0RRCIIut5LFaU1ZVu6Vo4LFNMul5362D+Pm+zIlND5bXZJDaxW45TZo41G7sNiUb8fwQK2UTTQpg5KIG0bL29aPej4bx/5oLJeoyvYf95eJrk4eGv5phV3lIit1Of/d16BOci+6O4urq7u9TGQnc8/ujR/dmRZM4fJ2u5O8CNNsdt1RIVcM4duNVdvwJ0MCzA9Btle92v3EdbUU9PyyPq4Ith5uIahG9RpNyCl862W4NVUunZtUbsAHjASUkWz3+eXFXUd2N2CXesY4r9dStm6FDRGjBAhfj9p/mgXFlZ7FgD+sqJ+g7VJPhu9WWp7nhDJAGybfnZWF1SxntIGS4CS53yqRuVlCy/MYfGun4M76N7sCjHw9ioGDTYa3B5/I50mNyBCB6zYaRk2qXK+sIIBexiSh4cL3ZKj2UHZL4IFxAjIpxTo1jGm4mElyfbP7XHiFqU8GWEjx3Pw+EAi+zQlJbGh6hQ5OC6BxHIemMIhRj4e7wCrHlqZ/woOpNVSGP32mnx1r0S72ZE8GcaETGZIvEUPJDTaRzb6HzsXo0Quqa6FtzDGuyHFyT/E+mAh4/F7wWwKi0ttnafvSpnhPN19ndquoK68GwkYGIl9tA+AR+ZIjO5CMUWPoxEUsLC2+DLAaPhIPeQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(6133799003)(11063799006)(5023799004)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VtZ6asGoMJoW+hwgi8DAqj9pQgsrMTPWontpWnMuMNhTmL0j1XEXGQzBj+Bk?=
 =?us-ascii?Q?efLI6qaKE2qHqjFLfLNsDmHTMT3YnqVB1EwMvcZ9ZvDN3G7ZC3YG8xDu+Fcr?=
 =?us-ascii?Q?UE1oUdlR+t1bM48GjtD07FQXIbMG3wKILBXDLeZ6F6FCPBtWQrC/cId8518V?=
 =?us-ascii?Q?/kt1+VJh9pvV4ogBPud2pXJozma3XIlYS/wugIORV2KAABCiWdB9fEcfrUYk?=
 =?us-ascii?Q?reN8P2PxQjRIMFx1kuaki3FYWclHGfi8MKej/keD5zN39w10IpoOSMfTtZnT?=
 =?us-ascii?Q?2j149K6gKaGwv7cgV+eM/Iynzag7xfzZFZAAKSZWJPI3wg6MzPplSX06RvYD?=
 =?us-ascii?Q?1sMS1FjbkDZLY8bgYDNbhhfTZKaJEp+qdCelfZEXZqZlwdf/hf4+FEWb9FxC?=
 =?us-ascii?Q?hNiXikeon+fn9Py/wX6qAX2ex7fjvY0inbRa7QOY7u2mvE4BSK099TFN2oqK?=
 =?us-ascii?Q?DXZzxtzDKkj4Tv1r2Sam8AsYGPI7PGW+I9OEfyjPYjd+vgl4ZoPFlpolLSJO?=
 =?us-ascii?Q?3IBpBlIvzuuxBOOKJBrLGAuIQ6n+5BspYDSiJJj30lnKc2KliNdgNo6/wpVB?=
 =?us-ascii?Q?GhC4HFtN3pO3ZMk4pFFOpHyg9SYMcT0/7sUHwhcWqYIi6ksBoQJhQy8bA5J+?=
 =?us-ascii?Q?AiAUndSpfo7mCvFOpHzfX6u5rUVDrm3Alns+b5yUbnKWJvQXOqJXGvVYSUaZ?=
 =?us-ascii?Q?X9R4Dy0IsJtmuIFGYY0IUZpMBFybtjKSEHQjEY7RWF5XEC7fefivrwshOb+q?=
 =?us-ascii?Q?fSQ31ZDd9BGcW8Rq+deSoWOTiyECZ90to60qszhGcMm50RLJ9PQehA9bIXky?=
 =?us-ascii?Q?sTw+QQY+LePkGu082b1row27VpkGZKBBQbYB68cH6u4ZHSgHxBUU8pow/lDf?=
 =?us-ascii?Q?70sevuNRQRyu3by21ahS9zbCirMXGJ3ySSQsmT77AxT+iMeVy1/NxSVB2EDL?=
 =?us-ascii?Q?doTHZmISUfcn1ACN1dI9syo+9fmk3gcReeNuk+kiWw820sXT9NqUNPyW0UW3?=
 =?us-ascii?Q?Jiq2fnv3849290xGFriBk08k1UdcfRn9wptu1/ClZI/JB18c6n3HjnkXLU9a?=
 =?us-ascii?Q?jgXbtNe3Zfhj+QIuSeE5juMhz982q2FxO+RggYz5AYgBU3qGhab6rlUHKNCQ?=
 =?us-ascii?Q?tMcF8v2zzF4FpK/azpejUa0ciCYjCNrnxGCSCYMfbZ7af4FDD24MsrvhpKGb?=
 =?us-ascii?Q?UFH9iiqoV26tH2SU4cli+AKT+DDpCaVBpOXkUVFi/C7GsLMBD7GZOQpHP/WK?=
 =?us-ascii?Q?sGbOiAHK32PEpXIcfBK5BP8Z6QVboR+nh6oAzQhm8+NHX58IfEFNCiIdQzur?=
 =?us-ascii?Q?stn18kBazGPCZvQWfQWNUVD33e9TjeATSSA592WDt0jgM625YjYtN+/kwu5O?=
 =?us-ascii?Q?L+ipubrnyB4MZp1f1n04wfZwhhsxLZJA779GAGLFUGZm6VVYLFJaKXfbDu7T?=
 =?us-ascii?Q?FAOb1KvMhwRCKpDbY1bx+48HuQYbvV4jv4We2KrVkcRxTeiY3Tv8oTSdvuA6?=
 =?us-ascii?Q?mgxSH4swWBk1cPcC3Bx9v73NN+GzvkR94aGH4OT8Z2mUIBNUE+7bduK4KOGx?=
 =?us-ascii?Q?p7zj8XW9uOF7dmHsjqBfe6DoPI7QupVDJQMch4JnsRjpsTy1qyHTuTs0ffeZ?=
 =?us-ascii?Q?Y5V4vUxmCY0ee2C86I/MTMdWUijLzCeO2ehfiM0YYp2945vADHPlVuHQtIU8?=
 =?us-ascii?Q?JCtOHvR5gHrf09VJcsB4HeaquVTaJHuezmP1ZMPV5fNN48psqMO+LVYEaj5r?=
 =?us-ascii?Q?OHMfBKJgbA=3D=3D?=
X-Exchange-RoutingPolicyChecked: Xm1HowXAyioKnYEMFQCcPrCiZsHDX9sN452Wo/OkS4ZVnIoSFCpXODnXnsp8ggiVTxvtOv7ncDTqdRrVYZJZ+bXKzqApQ3T38GeEXv9hlGglt1K3Gng1Ppusv/odC1r04hJ01PEnW2M4nLakEjsUK4pp1x1gIPEEQqohdQK7KQQyXDrY1ACMWYHJBsmTnOMQIjmDv4jHs3vGsJNC6xqulM/LHB/ViB/MrgIG5c1/HD6NaAW29wY7jyjLuuYLyoiCROz5i7P1a+USaQaW8mBXcG5FJxaEsR1dBkf6+w93IKyoO4COdckYdCXq898PSX2DPKE9H7d6djW5gPeF8PHdEg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a1008a6d-f66d-43f0-0384-08df5a212f17
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:31:08.2270 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: exF3dE3aTcf8DHJlWdmMGxDJLcborCEp77AhapkiXbU9B/K7cHFJ0NNN0583DCYMpBh5yNf6Q0/rLZA42loymw==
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

The G7 residency is only in the third BMG PUNIT telemetry, GUIDs
0x1e2f8202 and 0x1e2f8302. On the first two, where the G7 residency is
read, the PMT telemetry has ADM_C6_RESIDENCY instead.

Leave the G7 residency out of the definition of the first two, and leave
out of the residencies in debugfs the ones the telemetry of the device
does not have.

Behavior change: on BMG with the first or second PUNIT telemetry,
dgfx_pkg_residencies no longer has a "Package G7" line, which showed the
ADM C6 residency. Nothing changes with the third one.

v2 (Rodrigo+LLM):
 - Log at debug level the residencies the telemetry does not have
   (Karthik).

v3 (Rodrigo+LLM):
 - Add the Fixes tag (Sashiko).

Fixes: 3cc0bce86e68 ("drm/xe/xe_debugfs: Expose G7 package state residency counter through debugfs")
Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_debugfs.c | 4 ++++
 drivers/gpu/drm/xe/xe_vsec.c    | 4 ----
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index c51b21a0d599..036f7ad20183 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -155,6 +155,10 @@ static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample samp
 	int ret;
 
 	ret = xe_pmt_read_sample(xe, sample, &residency);
+	if (ret == -ENOENT) {
+		drm_dbg(&xe->drm, "%s residency is not in the PMT telemetry of the device\n", name);
+		return;
+	}
 	if (ret) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index c6001eafefa4..3ea2c86d0ff3 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -785,8 +785,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
-	/* ADM_C6_RESIDENCY in this revision */
-	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
 	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
 	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
 	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
@@ -806,8 +804,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
 	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
-	/* ADM_C6_RESIDENCY in this revision */
-	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
 	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
 	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
 	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
-- 
2.56.0

