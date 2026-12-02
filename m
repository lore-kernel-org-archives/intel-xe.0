Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0505606A332
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 22:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GOTTdpi3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CF701125BB;
	Wed,  2 Dec 2026 22:39:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45C461125BB;
 Wed,  2 Dec 2026 22:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796251152; x=1827787152;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=5ga15Yz57idRgzoIt3WuPTS0crvZAjoMRMnUDyPABWU=;
 b=GOTTdpi32S+yUa1xa42RiQFmafWdaHw/D/KwcdcgE8e9afIreWFRxQ6N
 nJy+EThNhJvpDq4yTk+IFKQ4j7+yYXBxiMnzkUmziNi2yKF7z4ZLh+kiI
 fcvFDqHZKTbqZvAd2eyLd3r5UtdD/eioIIYR7x120Yks+pjm0guW80OVg
 OZZZVcSstA88KYNTWsChgdgbEIOhPS8cNnm8TqOgJUqRfvIPFKMZ5T8kv
 rP7+NRNo6QsoWkhj08VgZF27qS/91nsz4jXZyBIau988doBTV9ukjortw
 bNMnQ/lK0PnR3EJhouDcVWP4PLio5eGmlvaAjnIuEdPspQkuMPNnWxkUK g==;
X-CSE-ConnectionGUID: Svq5zKqpSDSzF/DFDA3ugA==
X-CSE-MsgGUID: 5X6J+OJ5Syy+NNPp5FzLLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5160211"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5160211"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:39:11 -0800
X-CSE-ConnectionGUID: kaRyCkBaQsa1M5mKGzfEJA==
X-CSE-MsgGUID: twyZxktZRCmkHbSGCMptmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13471776"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:39:11 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:39:10 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 14:39:10 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.8) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:39:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ym7vNieccxhzgOl2MnSE6oAVcN0qBq2FJxsQo9cspsXEbt2rLPTF1LGMSlw+QomWSAkKxfpRMxdhJ6r1ni1cy8PcMA7SM27k6s0C9uLDpJEu4H2TXSvYNoblJlbmhZ6wjEt/S23bFXDnkgOaAGV7ZCwJOWjbGCnvRXSJAeVoxALyjtBxeQIs/FjimvPgtVo48joqTL+NLS1nhvoD8Nyn1t/abdEEJidXQ2Uw9wan5brtNhqy33qIziRU/gBO4MRbGgMhqZ/E7DMiKEkYWxk8REz9oJ8CoBbHOWw75qBIo2E5qF2mEPGUTeNtm2X28T4RbjVYBc3yugeWsYfvEFOT1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5ga15Yz57idRgzoIt3WuPTS0crvZAjoMRMnUDyPABWU=;
 b=PYb5oC2Q+61cB2IPA396HuXB0P5029JdFi9zNUOQMj+LquEEstKF7dvFrG06WYSQmcpMBZ5uuNuk2qgJWpNFeQrv0icqz3jIcgm8iP27OV9ymu4txw0pPTYvbKUk9OqzXmK5B18cm7BCI5Bzm2MSC2LeI7bzRplGSazkfwdtTPr3q3pH/jZnAicoL8i4UXGXsy0HIB/G+pau4ZTQLC7W/LO64rjvRS5+ZbDJO75fcY/1jDzqSE7gnzhqumHEl5TMCy27hUDNUpbyUSTf7cbhZutd9mcE6nIGcbf/R1NPOm8vclV4kPGSGQBvs/KYCITrw+cYaebtgh4qhAib0b3mDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA1PR11MB8393.namprd11.prod.outlook.com (2603:10b6:806:373::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:39:07 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:39:07 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <tilak.tirumalesh.tangudu@intel.com>,
 <gustavo.sousa@intel.com>, <matthew.s.atwood@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t 2/3] lib/xe/xe_spin: Use MI_SEMAPHORE_WAIT_64 when needed
Date: Wed,  2 Dec 2026 17:38:59 -0500
Message-ID: <20261202223856.1032200-7-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY1P220CA0031.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:4ba::16) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA1PR11MB8393:EE_
X-MS-Office365-Filtering-Correlation-Id: da5e4e40-2c33-46a3-3d41-08df50c51319
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261009223027099003|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: QREvZSnMNs19a8fRI173ppoWSbdLw8MVNHB9dy/Bd+iOymc0QlrLP+NiLTExwRsKi8qHP6emiKtTBETqFr9nQlqLKUSFBvrzPHz6nmCK+RwuOVCl30KJwzRhVFz9Fu3KM/wRtvtLb6WZS9D6vYtoizLzJ7Dhgg75hYf7N7M3NVstBTFax1fD9JTpdsVC4PgPv7Q2jJbybD/c89rxGCT0KHCW9lnPv5LfnVxDfIYgvgpUtfi1I4A0A7Zf9sNk7ElWxFiV2a2o9rVhcVlS1NDluEJzSrfwCiBIq4DRYcu/BbKi6auPwDsfFx5NMNoz5TVFplRoqSEemlbLSE3h2/HKcwY6ObSmMeYWkfA3b93XB+BZcyKPynkhXD+XN4JBsYanumPywkYsdF6htZ0iUsoMSbwiQNtGugx3VK8aBPUFhucFwHqVYY5MZMMR41DXfVpaj8P5zeH1m6Bddzy8TxLcBOeMIUYg+LOjZVeg69BNGw3YEDANOHGOZWEi+v4Y9KTIZyTP1qccaM1mWa6nSmOT0dOMFJLPJYfwVMvWF6yCQotzr2jBFvKszErjAqQCHTizqu5JvqMo1x+OyV0d/jEseqAGhkMVs92FnvYf9CEotsEgg0XS9QtUv+ES7LJwk9PdsKp8Aw/tZ8IqcSnmAZ7gSwVS4cFdVVH6WluTG0tYrUw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TeCIlvpG78mabWcin7sOQLPJVcDlnXPJ8vZi3PNVfon+Y7UuVG6mbwLdRpcA?=
 =?us-ascii?Q?KVcF6QRHfcTFEEg99KPBABkdF0xx8DjPhMJXdlj5aID3hKUcecdI57KSn4dx?=
 =?us-ascii?Q?Yo92de9Cgq4EDr1H/nKEbL20GnNp7o2cxoKLDSjlCauxJ96UwK6iHV8QDoL7?=
 =?us-ascii?Q?ncPvJzOTqa6caMHuiwhcpPfd6v92VO0BcCOSQS07xaM6Sw1thxebs585X2Mh?=
 =?us-ascii?Q?pKxlKr8ZgU7ZmpXRuY5gfajRrZMG4RldNU3XMUWoeSTrKeWgeZ6FMkiVTEEn?=
 =?us-ascii?Q?3To60m7VgFrYs86P05ScZluizutwvZXlmeY6ZGrE9ukyhSrKYON5ju+cSvH0?=
 =?us-ascii?Q?ZiOHk9dPUS2WbQ4jvfQzsLaW6nf6qgDQCkpf0dQdSsjK+HhldFzVqPZh1+VU?=
 =?us-ascii?Q?Yw4JdIR7eRKmu7R+5UKdaEDh/+c98FKy5vMsMHw6vkDySCCoK4wFLQ6uhTKG?=
 =?us-ascii?Q?iANrVuIqmiAtGD/+YJsXVbKS75qca3PTfxjB2LgEXqN0ltL1TKWSkTJJYRLW?=
 =?us-ascii?Q?7ClIKv7PXkT6z4fIMmwIZuj00M1v0mr/tNn/0yv+vbeEQKSsbOL0fo2odJMt?=
 =?us-ascii?Q?Suq8ASzqMargdHeiRwbPKNzx7iIR9W9YCgAjIROB1pLKQpzLj2rbBv397CM2?=
 =?us-ascii?Q?2XJBYNo9tOY8vzU/vUq7juMUiXqt2S3Sw8BJuABIsO8eroIH7SU3spND/aSj?=
 =?us-ascii?Q?5Lav/h+sUqs6sipXV1NkFNcwuhV5xSyJs1YopoIF9na31bp+CXaeqpLd8h+Z?=
 =?us-ascii?Q?GsxiCjoMUZOB4D9G+04dCRYJ0IRF0yQJlm7Nn4RYsc8wZQmTeYN5ANInwJCk?=
 =?us-ascii?Q?Fn555DymK49D5oeQkmAg7jQjPpQkPB2rfwDlEYM2LfbYR86erLe1CaFp2Hfl?=
 =?us-ascii?Q?qGACLQHdA2CwLSw/3p3dR3rGnUlBirSfddAKylKY6vpPmU+Q2G4JfNsEQhxs?=
 =?us-ascii?Q?+cjftEU/s/4zVJSm8YsCk6rRz/OHnuaQxf+z0npOyPzvuM5hlGbs5f44GQQd?=
 =?us-ascii?Q?u/tAScKi7fzcSxCrFXPFeaodNS+Eh78F6l6fXxh2j2gtyRVxUxLVM8XGJUHu?=
 =?us-ascii?Q?e6XHmQJJBhgGzVwYdk69C4T/3d2pWwEgkyzBFlylVemk5wo3o3PmSukWGqp0?=
 =?us-ascii?Q?nyIyNqqFGqmEWuWTAiKfMhrYi4JSr6mkPZ/NKowCYWY2aAT+HFzfeKAZ4CK9?=
 =?us-ascii?Q?uDlX4D5oxsUJw+IDrodAEJPpua8siH4GaTLT7/BeISe4S6Yv/eOm+EaR7J3z?=
 =?us-ascii?Q?QoGkF6iIglRBteqmjsa1fmRW6r8rAumY4OMgS7FtpcX8kcZ/2mYgickDBwhi?=
 =?us-ascii?Q?fnRolDS2AlGst1y5wsl3X5wUAbyCwLGGGIcDpDDWbODOyjK7FjWQflTWx0Xt?=
 =?us-ascii?Q?Kxm1AreE/bJLi58zwpzV9dOx0+IzXMKIMwCh4wmWPyNXOMVj1r0PFxyZ9I8N?=
 =?us-ascii?Q?m/3bqjCulLx9gIRKSl/QLIX9niS3735mCALz08z8ZYczPjQPLZQrSG7Zat1N?=
 =?us-ascii?Q?KE/VRfVMsBfDY0j+CPildfOjH0qB91tfdy31iCt/NxnDNJAx/EBACUFTdqKa?=
 =?us-ascii?Q?yTRVBbT+yjiych5Pn7Oo4AzQDXQcsYhVpjazTjpSq6ofNe6VbKazBgiHFtlo?=
 =?us-ascii?Q?96YOPsNWelA6uA4ncqIUrZBXVR1S3i1vdkRlmI7zNapibcxuIWyfC5zbsvsN?=
 =?us-ascii?Q?WvbdEASUl9c5TuktnGOZN5q5+scrX8Qx2nXl1Kinslj4+uCbVrhfMpoq2QIO?=
 =?us-ascii?Q?k2GKim3/rQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: T5m+niB9QOCcgMCxmbTKSIN0FdC8CZBQTEYEip4deVj5mRhJ52cdKXt+WUA7TB5UGmhDD0T532sIvONYAyamRV3qbbjX3NlsmSXtKvFxmGTM1xsCzjfPBtsh5uGf7cGogBMMWqpm+8CJKohgG1vIVl1LSaenLrvWIZRLc9qRwFnLCgKAPgt2t6pKsG/FjZVgNqOlTUln3drX9u8wSsUriT2UHfObQ68g/TEPVRUwLSqRD0ThWvuIQIxven3k90G9aFp+ZaQizqgKRFV+s3QT/4F/aKq85wX7K6FSbjrS2qwZemwHDMOG1fhGzJpSUMYnHTXdZhDSHtBkYSY+AJ8Q5A==
X-MS-Exchange-CrossTenant-Network-Message-Id: da5e4e40-2c33-46a3-3d41-08df50c51319
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:39:07.2707 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tb7hPM82xqxqUV18RNEOoHVbeWvMshziN80hcZNU9MbcdMG96lZPdR1zT4pEG7kV3Uu2ZkSJ1vQQsy+NIPEI0w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8393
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The spinner emits a semaphore wait with ctx_ticks and for the multi queue
switch point. Use xe_emit_semaphore_wait() so it is MI_SEMAPHORE_WAIT_64
on the platforms that need it.

xe_spin_init() has no device to check, so add an fd to xe_spin_opts. It
is only needed for the options that emit a semaphore wait, and it is
checked there so a missing fd fails on every platform. Pass it from the
callers that use those options.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 benchmarks/gem_wsim.c             |  2 ++
 lib/xe/xe_legacy.c                |  1 +
 lib/xe/xe_spin.c                  | 30 ++++++++++++++++--------------
 lib/xe/xe_spin.h                  |  3 +++
 tests/intel/xe_exec_mix_modes.c   |  2 +-
 tests/intel/xe_exec_multi_queue.c |  3 ++-
 tests/intel/xe_render_copy.c      |  2 +-
 tests/intel/xe_spin_batch.c       |  4 ++--
 tests/intel/xe_sriov_scheduling.c |  2 +-
 9 files changed, 29 insertions(+), 20 deletions(-)

diff --git a/benchmarks/gem_wsim.c b/benchmarks/gem_wsim.c
index 8cdf940f9..a538cb404 100644
--- a/benchmarks/gem_wsim.c
+++ b/benchmarks/gem_wsim.c
@@ -1904,6 +1904,7 @@ xe_alloc_step_batch(struct workload *wrk, struct w_step *w)
 	w->duration.requested_ticks = xe_spin_nsec_to_ticks(fd, eq->hwe_list[0].gt_id,
 							    1000LL * get_duration(wrk, w));
 	xe_spin_init_opts(&w->xe.data->spin,
+			  .fd = fd,
 			  .addr = w->xe.exec.address,
 			  .preempt = (w->preempt_us > 0),
 			  .ctx_ticks = w->duration.requested_ticks);
@@ -2884,6 +2885,7 @@ static void do_xe_exec(struct workload *wrk, struct w_step *w)
 		w->duration.requested_ticks = xe_spin_nsec_to_ticks(fd, eq->hwe_list[0].gt_id,
 								    1000LL * get_duration(wrk, w));
 		xe_spin_init_opts(&w->xe.data->spin,
+				  .fd = fd,
 				  .addr = w->xe.exec.address,
 				  .preempt = (w->preempt_us > 0),
 				  .ctx_ticks = w->duration.requested_ticks);
diff --git a/lib/xe/xe_legacy.c b/lib/xe/xe_legacy.c
index b7054756c..24f0cc919 100644
--- a/lib/xe/xe_legacy.c
+++ b/lib/xe/xe_legacy.c
@@ -66,6 +66,7 @@ xe_legacy_test_mode(int fd, struct drm_xe_engine_class_instance *eci,
 		u32 data;
 	} *data;
 	struct xe_spin_opts spin_opts = {
+		.fd = fd,
 		.preempt = flags & PREEMPT,
 		.multi_queue_switch = flags & MULTI_QUEUE,
 		.use_queue_timestamp = flags & MULTI_QUEUE,
diff --git a/lib/xe/xe_spin.c b/lib/xe/xe_spin.c
index 2863d2163..6bedf13e5 100644
--- a/lib/xe/xe_spin.c
+++ b/lib/xe/xe_spin.c
@@ -55,6 +55,13 @@ void xe_spin_init(struct xe_spin *spin, struct xe_spin_opts *opts)
 	uint64_t timestamp_addr = opts->addr + offsetof(struct xe_spin, timestamp);
 	int b = 0;
 	uint32_t devid;
+	bool sem64 = false;
+
+	if (opts->ctx_ticks || opts->multi_queue_switch ||
+	    opts->multi_queue_switch_on_wait) {
+		igt_assert_f(opts->fd > 0, "xe_spin_opts.fd is needed for a semaphore wait\n");
+		sem64 = xe_has_sem64(opts->fd);
+	}
 
 	spin->start = 0;
 	spin->end = 0xffffffff;
@@ -82,10 +89,8 @@ void xe_spin_init(struct xe_spin *spin, struct xe_spin_opts *opts)
 		spin->batch[b++] = ticks_delta_addr;
 		spin->batch[b++] = ticks_delta_addr >> 32;
 		spin->batch[b++] = 0;
-		spin->batch[b++] = MI_SEMAPHORE_WAIT | MI_SEMAPHORE_POLL | MI_SEMAPHORE_SAD_EQ_SDD;
-		spin->batch[b++] = 0;
-		spin->batch[b++] = ticks_delta_addr;
-		spin->batch[b++] = ticks_delta_addr >> 32;
+		b += xe_emit_semaphore_wait(&spin->batch[b], sem64, MI_SEMAPHORE_SAD_EQ_SDD,
+					    false, 0, ticks_delta_addr);
 	}
 
 	loop_addr = opts->addr + b * sizeof(uint32_t);
@@ -180,22 +185,18 @@ void xe_spin_init(struct xe_spin *spin, struct xe_spin_opts *opts)
 	}
 
 	/*
-	 * Insert a MI_SEMAPHORE_WAIT_CMD instruction with condition controlled
-	 * by the user which acts as a queue switch point in multi queue mode.
+	 * Insert a semaphore wait with condition controlled by the user which
+	 * acts as a queue switch point in multi queue mode.
 	 */
 	if (opts->multi_queue_switch || opts->multi_queue_switch_on_wait) {
 		uint64_t wait_addr = opts->addr + offsetof(struct xe_spin, wait_cond);
-		uint32_t sema_cmd = MI_SEMAPHORE_WAIT_CMD | MI_SEMAPHORE_POLL |
-				    MI_SEMAPHORE_SAD_EQ_SDD | 3;
+		uint32_t flags = MI_SEMAPHORE_SAD_EQ_SDD;
 
 		if (opts->multi_queue_switch_on_wait)
-			sema_cmd |= MI_SEMAPHORE_QUEUE_SWITCH_MODE;
+			flags |= MI_SEMAPHORE_QUEUE_SWITCH_MODE;
 
-		spin->batch[b++] = sema_cmd;
-		spin->batch[b++] = 0;
-		spin->batch[b++] = wait_addr;
-		spin->batch[b++] = wait_addr >> 32;
-		spin->batch[b++] = 0;
+		b += xe_emit_semaphore_wait(&spin->batch[b], sem64, flags, true, 0,
+					    wait_addr);
 	}
 
 	spin->batch[b++] = MI_COND_BATCH_BUFFER_END | MI_DO_COMPARE | 2;
@@ -500,6 +501,7 @@ void xe_cork_sync_start(int fd, struct xe_cork *cork)
 {
 	igt_assert(cork);
 
+	cork->spin_opts.fd = fd;
 	cork->spin_opts.addr = cork->addr[0];
 	cork->spin_opts.write_timestamp = true;
 	cork->spin_opts.preempt = true;
diff --git a/lib/xe/xe_spin.h b/lib/xe/xe_spin.h
index 75a6ada42..d919cee00 100644
--- a/lib/xe/xe_spin.h
+++ b/lib/xe/xe_spin.h
@@ -44,6 +44,8 @@ struct xe_spin_mem_copy {
 
 /**
  * struct xe_spin_opts
+ * @fd: xe device fd, needed with @ctx_ticks, @multi_queue_switch or
+ * @multi_queue_switch_on_wait to pick the semaphore wait instruction
  * @addr: offset of spinner within vm
  * @preempt: allow spinner to be preempted or not
  * @multi_queue_switch: Add a SEMAPHORE_WAIT multi-queue switch point
@@ -57,6 +59,7 @@ struct xe_spin_mem_copy {
  * Used to initialize struct xe_spin spinner behavior.
  */
 struct xe_spin_opts {
+	int fd;
 	uint64_t addr;
 	bool preempt;
 	bool multi_queue_switch;
diff --git a/tests/intel/xe_exec_mix_modes.c b/tests/intel/xe_exec_mix_modes.c
index 373058277..adef8ff2a 100644
--- a/tests/intel/xe_exec_mix_modes.c
+++ b/tests/intel/xe_exec_mix_modes.c
@@ -279,7 +279,7 @@ run_job_multi_queue(int fd, struct drm_xe_engine_class_instance *hwe)
 
 	for (i = 0; i < N_GROUP_QUEUES; i++) {
 		/* Yield the shared engine at a switch point instead of busy-spinning. */
-		xe_spin_init_opts(spin[i], .addr = addr[i], .preempt = true,
+		xe_spin_init_opts(spin[i], .fd = fd, .addr = addr[i], .preempt = true,
 				  .multi_queue_switch = true);
 		sync.addr = addr[i] + (char *)&spin[i]->exec_sync - (char *)spin[i];
 		exec.exec_queue_id = exec_queues[i];
diff --git a/tests/intel/xe_exec_multi_queue.c b/tests/intel/xe_exec_multi_queue.c
index b9f72968b..a34b37877 100644
--- a/tests/intel/xe_exec_multi_queue.c
+++ b/tests/intel/xe_exec_multi_queue.c
@@ -475,7 +475,8 @@ __test_priority(int fd, struct drm_xe_engine_class_instance *eci,
 	for (i = 0; i < num_queues; i++) {
 		uint64_t spin_addr = addr + i * sizeof(struct xe_spin);
 
-		xe_spin_init_opts(spin[i], .addr = spin_addr, .multi_queue_switch_on_wait = true,
+		xe_spin_init_opts(spin[i], .fd = fd, .addr = spin_addr,
+				  .multi_queue_switch_on_wait = true,
 				  .write_timestamp = true);
 		/*
 		 * Pre-set all spinners to preempt-wait so each queue, once
diff --git a/tests/intel/xe_render_copy.c b/tests/intel/xe_render_copy.c
index a2a0f652d..4c5bdc24b 100644
--- a/tests/intel/xe_render_copy.c
+++ b/tests/intel/xe_render_copy.c
@@ -488,7 +488,7 @@ static void mem_copy_busy(int fd, struct drm_xe_engine_class_instance *hwe, uint
 	spin_addr = intel_allocator_alloc_with_strategy(ahnd, bo, bo_size, 0,
 							ALLOC_STRATEGY_LOW_TO_HIGH);
 	xe_vm_bind_sync(fd, vm, bo, 0, spin_addr, bo_size);
-	xe_spin_init_opts(*spin, .addr = spin_addr, .preempt = true,
+	xe_spin_init_opts(*spin, .fd = fd, .addr = spin_addr, .preempt = true,
 			  .ctx_ticks = xe_spin_nsec_to_ticks(fd, 0, duration_ns),
 			  .mem_copy = &mem_copy);
 	igt_assert_eq(pthread_mutex_unlock(lock_init_spin), 0);
diff --git a/tests/intel/xe_spin_batch.c b/tests/intel/xe_spin_batch.c
index 6d2736eeb..08f628b3b 100644
--- a/tests/intel/xe_spin_batch.c
+++ b/tests/intel/xe_spin_batch.c
@@ -282,7 +282,7 @@ static void xe_spin_fixed_duration(int fd, int gt, int class, int flags)
 	spin_addr = intel_allocator_alloc_with_strategy(ahnd, bo, bo_size, 0,
 							ALLOC_STRATEGY_LOW_TO_HIGH);
 	xe_vm_bind_sync(fd, vm, bo, 0, spin_addr, bo_size);
-	xe_spin_init_opts(spin, .addr = spin_addr,
+	xe_spin_init_opts(spin, .fd = fd, .addr = spin_addr,
 				.preempt = true,
 				.ctx_ticks = xe_spin_nsec_to_ticks(fd, 0, duration_ns));
 	exec.address = spin_addr;
@@ -371,7 +371,7 @@ static void xe_spin_mem_copy_region(int fd, struct drm_xe_engine_class_instance
 	spin_addr = intel_allocator_alloc_with_strategy(ahnd, bo, bo_size, 0,
 							ALLOC_STRATEGY_LOW_TO_HIGH);
 	xe_vm_bind_sync(fd, vm, bo, 0, spin_addr, bo_size);
-	xe_spin_init_opts(spin, .addr = spin_addr,
+	xe_spin_init_opts(spin, .fd = fd, .addr = spin_addr,
 			  .preempt = true,
 			  .ctx_ticks = xe_spin_nsec_to_ticks(fd, 0, duration_ns),
 			  .mem_copy = &mem_copy);
diff --git a/tests/intel/xe_sriov_scheduling.c b/tests/intel/xe_sriov_scheduling.c
index 75f1b2322..e1ef2208e 100644
--- a/tests/intel/xe_sriov_scheduling.c
+++ b/tests/intel/xe_sriov_scheduling.c
@@ -162,7 +162,7 @@ static void subm_workload_init(struct subm *s, struct subm_work_desc *work)
 	s->expected_ticks = xe_spin_nsec_to_ticks(s->fd, s->hwe.gt_id,
 						  s->work.duration_ms * 1000000);
 	for (unsigned int i = 0; i < s->slots; i++)
-		xe_spin_init_opts(s->spin[i], .addr = s->addr[i],
+		xe_spin_init_opts(s->spin[i], .fd = s->fd, .addr = s->addr[i],
 				  .preempt = s->work.preempt,
 				  .ctx_ticks = s->expected_ticks);
 }
-- 
2.56.0

