Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46023606A32E
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 20:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yfk/4x92
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11C7210E3B1;
	Fri, 11 Dec 2026 20:18:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C94410E3B1
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 20:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797020326; x=1828556326;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=5KXm6cr08WhIO5EkPw0MqYqgglRE40Zl9/Z2Rbw2q74=;
 b=Yfk/4x92RIuTrY5n5x81FsC0otukc/OqhpedY11QL/pec4cpQYSOpsvU
 L0ZNAqbnzis7ndG2B6mpNm5pc68nrYrxe7NOLDrgbzgPs1tTsCBFkUlQm
 0fA386ob78vnNbo+QLZpJblzUadIfDAipZyJXINniifeX/0bKldyHsD47
 1Ojm8lW0Vg6Ov059VG9e7EWyu0BuG1cZzPrgdVSdM0813PoVTs4PBYwfT
 h4D9KhjddCgWVwybUXDQOKT+AaV7CengPDOjrm8ONcrl68+9nX0uJ4glS
 VC0TYtf3uJtbPU9/FSWWedaeYRFFzj3jJYga/TJ4AFplUIx3V7+EfPwyW w==;
X-CSE-ConnectionGUID: GFHQsn2VRp20oZQwphepoQ==
X-CSE-MsgGUID: DMjkZJVSRb6pNHYThn8FUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6046861"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6046861"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:18:46 -0800
X-CSE-ConnectionGUID: u9EtrUL6QP6VzV1rb3yB/A==
X-CSE-MsgGUID: y0+I5VP3THqpAH5tumi6Bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="7465910"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:18:46 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:18:45 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:18:45 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.48)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:18:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yum0drfaX9qOhiWyBMOo4i5zBTvawzSsHX2w1RhvR4Y4ebHxrbs1M64zhXMqmVowHqMJFo8FrAqmYYKtd64pN+0IvY5jhjMwvNgyqxzjpZpjygWIBrvtyegonhiRW77QJRzKmbVyFVYJd05ZpN2VNlHmaIKP8lWyL2VLdWTH1RDtPdf+mAuCKwxt8JfLF0hUA5BhJsLyta17pK7Ie6iq2bbb7bX6Ri3ODNvIzIbAqbcBDSfmRj1PZtd3xH8dXrIwXZ5y5XHHLa3NixNA+N0qn4DPRgzOiW/whLKyIyNv5424N46sqyh+MGmOhUcdMaIDVgH+XbGvKkVjbsPRCFU4Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5KXm6cr08WhIO5EkPw0MqYqgglRE40Zl9/Z2Rbw2q74=;
 b=j6/XjlpAsm9nskz7YVjCysEdRbLetBvtMDHkzwYzcA5TbKaZyYnnMYl7f+ZWGaenoJRsuZx9thVBxwl6xv1EySkNTRHUHhuVQvLE3YKT7Ok8MIJymCYkuUS5TMlaoYgTYWGDD77FBCqSZF8M3eDzu2JRc3oqVT+uPhgkMRL6EzRUAisPdPaF2yLNVmxXsjlLrbE++x60o451mI/eXrQLnA4x0qifTHxuITjNMxBrMuoKnLztlytc+vczMVPhWrnijJSvYQfzs/ZncempBrqqfo/SyESwcLSHmYYkV7EV88XsK0NtysZnkjY5Q3N5MGE0c81HKQyRhltfUkzWkaMs6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by IA1PR11MB6244.namprd11.prod.outlook.com (2603:10b6:208:3e6::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 20:18:37 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:18:37 +0000
Date: Fri, 11 Dec 2026 12:18:35 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Brian Nguyen <brian3.nguyen@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 2/6] drm/xe: Move the TLB invalidation timeout capture
 to the backend
Message-ID: <axxam3xsMM92+jB8@gsse-cloud1.jf.intel.com>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
 <20261211001041.2772922-10-brian3.nguyen@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211001041.2772922-10-brian3.nguyen@intel.com>
X-ClientProxiedBy: MW4PR03CA0011.namprd03.prod.outlook.com
 (2603:10b6:303:8f::16) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|IA1PR11MB6244:EE_
X-MS-Office365-Filtering-Correlation-Id: 75076e7f-b737-4dd1-917d-08df57c3f072
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|4143699003|6133799003|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|56012099006|261026121527099003|261009223027099003|261021121427099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: hKTIarlNpTAoapFZTjcWPib0Jw56xGuYA+UGNBI8LjjO8m+5XwIL4LVMU8yxAXwFhag8DprQ0EJD5ED2UnYqMvV2w9Slodo1K0hFCKMmufpL64twaozKcxwTa3t8GdufyDtCnz7JTeLcQFR1icloZo32Pv2H8us26930a4+7W7F2eBf1Yw1fNfd0c+868xf3r66aMEvb0QP1VcCYa7r086qto5EN6WyTZe08wC83i19vILDh1ZrpkBkw1kZ6OvSBl2yWG/yv6RfUeVDuqMljjwkILX7hWRU5DdT/qEp6yLwEt+5W+W0RhY/u1wIRtZxbT6ahSM7nTVA88/9mrsf7HAHKtg85MlilHk8Bfu6l3LyWJU1I763lhxzHXi/9KJ33qG+tWzLq8qkwXcYy5Qc6Wg3fLjww7AhRuWKY1EJTr7/CIcZPvz18ydm/ia/2nHe52Y3MK+bs4FDbA5zJh9EoRw5hDOaqUNi0G0VhIPuNytsUZUA4vAvvHRCVTeWWS0ipZsYeTOienvtDbrkWnfzyj9+u5MbsDGqV3y5t8XiY7nEdEA0ZXfZnrFvRQPfI/pRvDoEczCJcp2/ztkc+l+r5ti2dKlsCIAFT3Ty6rggCPDqBrF8M0oQelX0siz05lrBF4KSOYESbBzAm9I9CawnaSLEPbqIlm+5EEazqbh97ufY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(56012099006)(261026121527099003)(261009223027099003)(261021121427099003)(261026140227099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3Mz2lZdEfsd9evW4bqkjtAMhWlQ6CZM8Tam1VmSYPGnjO7caR9YUFoQMGwtI?=
 =?us-ascii?Q?Xw71r8QUzocImG+/8FIPWKl+RraNKN9UyuBFDS2YAXXQbBzRG+meOWVikinO?=
 =?us-ascii?Q?R4gZ68T6HuldVZCqjyJkj/QUpsDX4Bzw0fqoVejLRVV4ULP7RiRnVLCN9der?=
 =?us-ascii?Q?NayZZUHWWfsJuf4BidtYC62IYziiTSTwdAnwxBcaytGmir5wejQYf5WOTB7I?=
 =?us-ascii?Q?C9Mifm7TaPZXgPjdG5G/Q20QAs3Uk1YmfxVqix2R9NDEfflpK+w14d1FpzGU?=
 =?us-ascii?Q?/goBBwkNaSJ2/672I0W4Pvn1uhJaQR0XyzZTwaT2Yd1ZotePNTSZv2mcQ2kt?=
 =?us-ascii?Q?1in3j2BLl0BEJJnCbA0A8jl4gRY5xGyVcdyFOzr21ikYfD364Gf19Q384mD4?=
 =?us-ascii?Q?4g8kIHPfMuX3OltLSsl7XuHlQi0TLCkyBEo9vR8tyIUQdg2TheTAAi+eGAzx?=
 =?us-ascii?Q?eis1i2H1mSVk1SwbDq8cddiuYRNpkRhv5D36QgWUEVr53Cnv0NBWqyirZ3pV?=
 =?us-ascii?Q?xtX0bepntAwv82Tu/KbJ08TpYAf2lBx5ioIVze+rmYUJZKbm0oDfJj2cnzBJ?=
 =?us-ascii?Q?K1ItFHpTm9ZwVrqImAyDh7azntxnnGjhDlfpGZAlaTetTSV4beMkz+IHPHZj?=
 =?us-ascii?Q?47HbWx3FPiUDXsGP0eWoC50drRohWCW0JCQzntS7UJ7JAzOUPcA11sYhlbLG?=
 =?us-ascii?Q?nYAqzWObNHHLuwGf4vMvaylO4tOU3rlwWvdLGSfFYketwZbCss+JUJb7fGXg?=
 =?us-ascii?Q?Y8yBP2b53nxj7+F7mGeT4bZpBdxzw6VasmT2Ief9FOmJa5uxxvhPYN5QYVbK?=
 =?us-ascii?Q?UQ+jK/JHAM8NJvOidUgDCPPL8Jw6J27ABwC4gPoMz7lga6q0/DR3BnE02f0r?=
 =?us-ascii?Q?om6RmxYXemkp8X01/KHIh27BCMtZrDbjYafKO9uKYOo500yMxpDiwRd/z5O5?=
 =?us-ascii?Q?XzNy7pp8AtIak/+E4q1kdJA1s6dxmFeDG05vyIOaDmJfT/VLPkjMkGf0IAxN?=
 =?us-ascii?Q?uwSV9jYMlGWCfSTYrWVqwuV2PKf6UA8D0gMvYMJUaM49ej7m/CgG2IoMrT4X?=
 =?us-ascii?Q?F6+/M1jqIf9RU7nLLImZi29sRPXjD4VO/VO0tnJrwmswM2Fw0m2FclUAG/Jc?=
 =?us-ascii?Q?HT/7SO/fcTsYFvNaulAumPRjggX8+4JnNPibpzEzJke0eXbukWZG4GbuZC8u?=
 =?us-ascii?Q?I+cBTMWaXtBULeUwre849pGl6vjFn5f5GnqDchpYSO4Ec3qTVq1OiI68ebq+?=
 =?us-ascii?Q?sqdXV3LYSuhjigb7U1a3tbHuSqXcqJViGOTFQy/UVUT36+63UQXR8znLJibv?=
 =?us-ascii?Q?HEulaTlb24vRqPhnCUqSPGhIUJFPfsreAgb8dqvBkZ7uvyRf3lN8aGbi3Y1n?=
 =?us-ascii?Q?+Faq2azV9QB0Mh+wcA2RevK4rf1LiBIRdMZuC/Nf+AfOSaJyhoqZzST1PNv9?=
 =?us-ascii?Q?/G/qwJvw2k9vl0FpyMj1dhdn6RRA5rRBW6cmzToHYH2SC66swu8Afe8Y42FZ?=
 =?us-ascii?Q?9IONnwldFiTF8NSeuXQB+YGZ0VDB1HONl1KtBdtZfJ3Q89v3+qTYxBokf4o1?=
 =?us-ascii?Q?B1vNU3pq2TDNWJQQO98NWjrfvJpw2wKdxAuZMQfA6BTPx4Hgv7KDPYJfN6o4?=
 =?us-ascii?Q?vDVasTmY7xomTOnvzg6uufs6ubdmJ7dLfWu0M9V4BGPjXYMV6hqXrR9Kinpt?=
 =?us-ascii?Q?bAXyJ92dSJ+us45Hjbx3be9CGdSdDKwU9/rpm+ngtE2NewjjRd4vkGduYYWq?=
 =?us-ascii?Q?HDq4J/zv2A=3D=3D?=
X-Exchange-RoutingPolicyChecked: VgXuNtVOYPuJRrOzuA2tbZlvQ7tttAEwSLyyFbG1BzwT0tMQviybHd/dYWRU46A+NvnO2fqhgdS/En6p11rxzKiSHT4OVaS/dC79G5W2A5jcWAuIZE6ty2JIfh2Tod4YezxjwnOiBNktkDgGyXSkzRNuqPP0G8e5GHnq5wbdBCj60lhv7qlCcYUdhjakz0TUpP+rtsSkhCiOIKgKyN4agUi1AGjb59awSI21JRakx3PQ3bzwYYRnQwx9YTL26nNVHMZFbP/ukZl4x/2NmLz6/382zvFz4kqHWZxTqYLooAQJGdIPjHza9dPtxx80LxA4+vV1/8Op3m5C2KOp7yPKzw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 75076e7f-b737-4dd1-917d-08df57c3f072
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:18:37.6186 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q4+oggMr5ondBlVxjShWIZgxPyFDUWvRUEqsV/PLCX32g2/knJ/yHbOibvEqIH9HhdGAEgISKfxdhY6cY5opqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6244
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 04:10:44PM -0800, Brian Nguyen wrote:
> A GT devcoredump is captured when a TLB invalidation fence times out.
> This is based on an assumption that tlb_inval is embedded in a GT with a
> GuC backend.
> 
> Firmware coredumps belong to the backend, so handle them through the ops
> rather than assuming a GT.
> 
> Add an optional timeout op, called by the frontend if implemented and
> capture the GuC devcoredump there.
> 
> Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_guc_tlb_inval.c   | 17 +++++++++++++++++
>  drivers/gpu/drm/xe/xe_tlb_inval.c       | 20 ++++----------------
>  drivers/gpu/drm/xe/xe_tlb_inval_types.h |  8 ++++++++
>  3 files changed, 29 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_tlb_inval.c b/drivers/gpu/drm/xe/xe_guc_tlb_inval.c
> index 7460e6b53193..7b03598bef0d 100644
> --- a/drivers/gpu/drm/xe/xe_guc_tlb_inval.c
> +++ b/drivers/gpu/drm/xe/xe_guc_tlb_inval.c
> @@ -5,6 +5,7 @@
>  
>  #include "abi/guc_actions_abi.h"
>  
> +#include "xe_devcoredump.h"
>  #include "xe_device.h"
>  #include "xe_exec_queue.h"
>  #include "xe_exec_queue_types.h"
> @@ -370,6 +371,20 @@ static long tlb_inval_timeout_delay(struct xe_tlb_inval *tlb_inval)
>  	return hw_tlb_timeout + 2 * delay;
>  }
>  
> +static void tlb_inval_timeout(struct xe_tlb_inval *tlb_inval, int seqno,
> +			      int seqno_recv)
> +{
> +	struct xe_guc *guc = tlb_inval->private;
> +
> +	/*
> +	 * Capture the GuC log and CT state so the firmware side of the hang
> +	 * can be inspected; there is no queue or job to blame here.
> +	 */
> +	xe_devcoredump_gt(guc_to_gt(guc),
> +			  "TLB invalidation fence timeout, seqno=%d recv=%d",
> +			  seqno, seqno_recv);
> +}
> +
>  static const struct xe_tlb_inval_ops guc_tlb_inval_asid_ops = {
>  	.all = send_tlb_inval_all,
>  	.ggtt = send_tlb_inval_ggtt,
> @@ -378,6 +393,7 @@ static const struct xe_tlb_inval_ops guc_tlb_inval_asid_ops = {
>  	.initialized = tlb_inval_initialized,
>  	.flush = tlb_inval_flush,
>  	.timeout_delay = tlb_inval_timeout_delay,
> +	.timeout = tlb_inval_timeout,
>  };
>  
>  static const struct xe_tlb_inval_ops guc_tlb_inval_ctx_ops = {
> @@ -388,6 +404,7 @@ static const struct xe_tlb_inval_ops guc_tlb_inval_ctx_ops = {
>  	.initialized = tlb_inval_initialized,
>  	.flush = tlb_inval_flush,
>  	.timeout_delay = tlb_inval_timeout_delay,
> +	.timeout = tlb_inval_timeout,
>  };
>  
>  /**
> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
> index a194ec7d9081..50380b1e15e1 100644
> --- a/drivers/gpu/drm/xe/xe_tlb_inval.c
> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
> @@ -5,7 +5,6 @@
>  
>  #include <drm/drm_managed.h>
>  
> -#include "xe_devcoredump.h"
>  #include "xe_device_types.h"
>  #include "xe_force_wake.h"
>  #include "xe_gt_stats.h"
> @@ -31,12 +30,6 @@
>  
>  #define FENCE_STACK_BIT		DMA_FENCE_FLAG_USER_BITS
>  
> -/* The frontend is only ever embedded in a GT */
> -static struct xe_gt *tlb_inval_to_gt(struct xe_tlb_inval *tlb_inval)
> -{
> -	return container_of(tlb_inval, struct xe_gt, tlb_inval);
> -}
> -
>  static void xe_tlb_inval_fence_fini(struct xe_tlb_inval_fence *fence)
>  {
>  	if (WARN_ON_ONCE(!fence->tlb_inval))
> @@ -126,16 +119,11 @@ static void xe_tlb_inval_fence_timeout(struct work_struct *work)
>  	seqno_recv = tlb_inval->seqno_recv;
>  	spin_unlock_irq(&tlb_inval->pending_lock);
>  
> -	/*
> -	 * Capture the GuC log and CT state so the firmware side of the hang
> -	 * can be inspected; there is no queue or job to blame here. Must be
> -	 * outside pending_lock as the capture takes sleeping locks, hence
> -	 * @seqno_recv is sampled above while the lock is still held.
> -	 */
> +	/* The backend may sleep, hence @seqno_recv sampled under pending_lock */
>  	if (timedout_seqno) {
> -		xe_devcoredump_gt(tlb_inval_to_gt(tlb_inval),
> -				  "TLB invalidation fence timeout, seqno=%d recv=%d",
> -				  timedout_seqno, seqno_recv);
> +		if (tlb_inval->ops->timeout)
> +			tlb_inval->ops->timeout(tlb_inval, timedout_seqno,
> +						seqno_recv);
>  		xe_pm_runtime_put(xe);
>  	}
>  }
> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval_types.h b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
> index 80d2019fa20b..be0f8e99172e 100644
> --- a/drivers/gpu/drm/xe/xe_tlb_inval_types.h
> +++ b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
> @@ -82,6 +82,14 @@ struct xe_tlb_inval_ops {
>  	 * Return: Timeout delay for TLB invalidation in jiffies
>  	 */
>  	long (*timeout_delay)(struct xe_tlb_inval *tlb_inval);
> +
> +	/**
> +	 * @timeout: Optional, called when fences time out, may sleep
> +	 * @tlb_inval: TLB invalidation client
> +	 * @seqno: Last timed out seqno
> +	 * @seqno_recv: Last received seqno
> +	 */
> +	void (*timeout)(struct xe_tlb_inval *tlb_inval, int seqno, int seqno_recv);
>  };
>  
>  /** struct xe_tlb_inval - TLB invalidation client (frontend) */
> -- 
> 2.43.0
> 
