Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C9B606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 13:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QajyJK21
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED8FC10E183;
	Tue, 22 Dec 2026 13:49:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C12910E183;
 Tue, 22 Dec 2026 13:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797947341; x=1829483341;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=jmleWswLgsgz3LWa150m554Yo4l5t01hAzEaXWKAB5g=;
 b=QajyJK216Vw4glsRdyuWlH46xZdctwSYjxxVQCe24g3ZjsqHjFLqVjBg
 L0cZ/YyTJvzACzhoikvd+pr1MD4452qYndGZrxMufOOTKEJv+df+P3FvS
 rN6tBUi/+0q4oFKp4KrGyD6FlnjfNkuauYXqIxATFR7BcUpzYmgx4HHiJ
 hd9it0Y2OU/fd4IqXW4LHmjIupiA+l9iLQpWAUMlqrqfwLIxNrOgC6h/y
 njG86wepY13Z+53NJWpdeinO3oiSdtdiKdpNnhXAgaT7SrEiD7cyYI7Kl
 kCb13VMXsos74o2kf8lDptOUCDQUKD87KdBa1ZzMfZ7ucYsshTmYwRLIQ A==;
X-CSE-ConnectionGUID: 1O0Hx3o5RteFdUCSOF+Ppw==
X-CSE-MsgGUID: vghbqfzSR/WizQLIWb6Tlw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7054486"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7054486"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:49:00 -0800
X-CSE-ConnectionGUID: JGF4Aa0STaO/nIaKJpRLuw==
X-CSE-MsgGUID: Y5jLSGoRSTa2SWmmn+m7zA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19222210"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:49:00 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 05:49:00 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 05:49:00 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.12) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 05:48:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iuJD/qt1HI+mDLMqR+EEJ7967LAcxM/Pq1I5GCuH96LQP/K5awmr77s/mBQfzFxOUixdqitcXYwMVQ6ABGMHpA9nFSDHgzJYKiOB9frRWP6rPaDlhAuw+D4+TCyCE1g6YhYS1O95l92/nnXM5lKdfskDZffnEODH1Zkgo4dRa2TWjm0iEBExPPy3PP1I6h0C0/o/zDxs4vCQdUGzwsBJyW6ZonEi0OAvFtDdbYznVYHYbnOquazf6YUvXGefPJM8cadhPXEumFmJmwCIeeMXFxsPlhTD9x0Vbtebr7zBGzSNqfjpiaX60yp0tD/GDsbT8hJ6s6mfYo5HScFJAMkzuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jmleWswLgsgz3LWa150m554Yo4l5t01hAzEaXWKAB5g=;
 b=Gv+3h+luWU/gUGe/GB5KrkfHbLfB4lGpY72v2vFH3e/NwQ47QnkfhjNGT6HVh0iAbLfgVABPPr2aBWGaNsEsBLg+6PqBAtGUVlfSIGfG2QpyqExINw0IPr6PPvmhDaQfTv3DhQwmEhMmic1/fSwkJ30obsqcz7L4HNPIbvbgjxFLcC/GSX6MiwThmbHBdimqX/MNjpiLBuFeRTGZK16l6e0AGSjU7HNm0Wf8vPGjIWSTOjjzJ75KcuEz6t5TX9MIjAmB85ntO3JTxNblV/Zaf9cnnvc3sIbd/6YDJP/hvz7E0UuADQZB8D+LVtMFmyvwZnIvqZxHh5B1APKzH3ResQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB533224.namprd11.prod.outlook.com (2603:10b6:8:46b::19)
 by CY5PR11MB6413.namprd11.prod.outlook.com (2603:10b6:930:37::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 13:48:44 +0000
Received: from DS6PR11MB533224.namprd11.prod.outlook.com
 ([fe80::42d2:2116:225d:d046]) by DS6PR11MB533224.namprd11.prod.outlook.com
 ([fe80::42d2:2116:225d:d046%6]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 13:48:44 +0000
Message-ID: <ca4a9abe-3a1d-4446-abae-b1c9d6bc0934@intel.com>
Date: Tue, 22 Dec 2026 19:18:36 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] drm/i915/vrr:
 s/intel_vrr_possible()/has_vrr_tg_timings()/
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 <intel-gfx@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Xizhe Tang <xizheTang2005@163.com>
References: <20260923164321.9230-1-ville.syrjala@linux.intel.com>
 <20260923164321.9230-3-ville.syrjala@linux.intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20260923164321.9230-3-ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0229.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f4::8) To DS6PR11MB533224.namprd11.prod.outlook.com
 (2603:10b6:8:46b::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB533224:EE_|CY5PR11MB6413:EE_
X-MS-Office365-Filtering-Correlation-Id: f2fa9234-9142-43ae-2254-08df60324b61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|261102123227099003|261026121527099003|10067099003|261009223027099003|261022075727099003|261021121427099003|261021123027099003|56012099006|4143699003|5023799004|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: Nbnuibivoub9GXhiUDYRZNbbhwHUafS9taTChK/B9Qy4uppSB4DtsQ2Dj8g0mQ4pJA4V80mjECeFr/5beFNawtDkwveNopvT1C81kAqN+/yiFxXbgExBCw3o/t1Z7AbhjHuai/+BhTG7vRRtiSgEzHmyZflnot+keQiyvKkt5nNRga5bTTCRBG+SFuC5dFSiL6N7cnkdb/yP/QW4VEncGgVMRTVQPAAUqCuVlEmzVfkdWH8d+GdRhQl9h/o8iL/AY/loA0EbV0RAwRUnrmVCfu1rFhRWaL+AS6g1FfwRy7G5hTCJlyqVje42URYFjwtZj/baGnagV3D//h34QruDx3mBsxJLS3rK8CCkiOfxL/PQ+K/RACbT3CAFa1ZXFlF7h85Wj5gMRm+C+d9bKg9Emya5PWIDZY6lO+6mWAtMrcThU98sILqPsRurEn6YT4mUgkwOgBGpkAbX9b1qcRbF8jM2b2y4smmYYLOryZRBpe5/m2R1tWqlLEGi/uOcl20IftIJBqMAr8bnibiKEHLrQ0wJVJqn8YnIlwSMQDvOJIYaJm1T9iCfvJJWTs127P/eAnbcW4DTLo7BZ7hgmhD3A1fnXdYe4QJZlSZMiQ7iOGpqjNpd4jqWcwFT6NFSIlg2Skv8MlJAhp6gehPtSRqN2eA4T/DzTehrceBZEIYdTqQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB533224.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(261102123227099003)(261026121527099003)(10067099003)(261009223027099003)(261022075727099003)(261021121427099003)(261021123027099003)(56012099006)(4143699003)(5023799004)(11063799006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WnY5OUFkeWlFc1FaUHUvNTF2NVpNbGR6NEtVM2YvMDdJUlA1cEFFajQ1cUZL?=
 =?utf-8?B?VDc4cmxVRS9qaDczeXNDYWtQK1U0anZYWHRSYnFGb0ZpV3pFM1djZzNiMnZ6?=
 =?utf-8?B?OEV1dEh3TktVRnFPeStHQ2FJQlpJa2hES0xpRnBqaFJzZEZOeWkwYXliaTQz?=
 =?utf-8?B?bU14QVdCSHpzVEc1b3hNbVdUcG5tSkhFZHZnd0F1UnRlL1BKaXJwVlZqbnY5?=
 =?utf-8?B?dGZCbEJCZ05zYnhidGVaLzJ5QnJvdHVrUTYxdlVzWkpuc3Y2KzNiSUJoNGlJ?=
 =?utf-8?B?WC9wK2MwdEU1aUM0TjBDQ2RRWXNMcVZEOExPQkh2Qi95NlUvNzFWeHlyZ1RH?=
 =?utf-8?B?UkdNK29JOTh3WHVncGF3VThBSlk5b3NBbUdEcU1mS1I5ZW5PQW5zMFowUXNU?=
 =?utf-8?B?M1BJb1pOQzRvOS9sQWw4c2FMNllJNlNDM0pVZ1hlSGRuWUsrNVI2T3JMcHZm?=
 =?utf-8?B?RkZXalphQnpUeWtKTkgrMWFjUGdSZ1dzOE84WlF4VGUxMFRQV3pUVExVeEFz?=
 =?utf-8?B?bCtvOVk3bzhibzRWbFllN2pLaTdmRzU4UkNuOUVpbEluRGM2MnpNaXJWa0lh?=
 =?utf-8?B?dVNLUXh6emlVV1NhNkdKbkQ3VXhieFhDYXVFWXZmUG50TFFCTEc1Z3Z6cXds?=
 =?utf-8?B?SjBiZGJzS0lvckk5V0V6U3IrQzhIMHNGOE1TYlI4OGdud1g4eGdhUVVQM1hI?=
 =?utf-8?B?cWE4aWpMRmZSQ3IzMXBsVlFCUzFOYUxEUTJBemZuamxOTGNjeXIxbkJJSjJQ?=
 =?utf-8?B?QThGam9HWllWdy9DdWF0N3ljRTJRRjFobjFDcnV0SG01eXRXWTBNOU85TmJx?=
 =?utf-8?B?eW01dE1tbjNMU2RaL0JDYmdsbUFrWTFRNHdVUkFORnh0NW1yNTdRN043dTBM?=
 =?utf-8?B?SFNVV0tOS25EZ3hQNHVHR1hFdnlNUEl6Z3ZNVVRYWUg5eEkxNWJCTkNzcXJ4?=
 =?utf-8?B?UW9qMHJlSW1KSzFBck52cjJzekFSVXNndVhoYlhZTm5vS2Z0eml3dmVjTlMy?=
 =?utf-8?B?M2tMWTFuTmZBb1h1ZG5jaUFsVlhkaFFKN2V2UzlsblEyejVxbSttaVIvVjJW?=
 =?utf-8?B?K3BMb1MrVjVlQmtIZTZ1MHBwbVBuUDR2KytVWE1pZ0wrb0dlVml4SlNIKzFZ?=
 =?utf-8?B?dUh4OWxKRkNXQVBqeldvaWNuUUF4UVlpZTFwVlloM2hiZzNqVFd0M1lCcS8r?=
 =?utf-8?B?YTI4V1hxOWhrd2Q5Z09nYVI2eGFUS24zR1R3VU4rdklKZENvdVNGajdnTEZY?=
 =?utf-8?B?T2NJRUR2b3J4SmdsRmg0dTM3eUlhMDN3TmJZK2hoTGZhYWFPR0hkMXdTalFo?=
 =?utf-8?B?WWg5THR4RVAvaFJyRGpNQmVOQzVtdU9SUmlobCtSdTFGT3hFeXJZdDJmL2d3?=
 =?utf-8?B?aWhlWGdwMGVaWVhDbWpnZ1ZpaHhaRzRRSmZUeElncGhRTHhTME13VS96MGow?=
 =?utf-8?B?bWYxRERkQldReSsrZGRvZHVaQ0tOa3d1R3pUQW1hQWZMS2Y4RzNWQ0FUcGlF?=
 =?utf-8?B?ZjJZOTBlczdtUk8wTEZ0WDNNY0NOVUx3TUwxTTBnZ2xkSDBUU3gycHFCa2o0?=
 =?utf-8?B?b25IMFo5NmYwdFFDZEN3aTh5ci9uYjl6SVJjdHRSTi9DMS8xSUhFYmZEV2VV?=
 =?utf-8?B?dm1qYXYrQ2N0SGNFV1V0d3BrMGtIYXdoT0tRWDFHSzEwZ0dsd2puT25NeUNK?=
 =?utf-8?B?aEc2TDdzdmFVbXRaUU4wSXdiSFhndmJOWVp5RHFEVW1hNTg5SkRmTWNrN0NX?=
 =?utf-8?B?NjJWOFYrQzA5dnVLaFVSSnhYdGhGVHZoQi82UVNqS2VmRkd1dXZpR3ZaYm1i?=
 =?utf-8?B?dzNvL2lvK21xaWdLTkIvYzlDWUZTM0gzemFHT3pSRDh1QzIwbHdtUStWZzRu?=
 =?utf-8?B?dzZUSmUyWGpHUmpuVFYrdVIzMjgxYkdaM3RFNFlGbjN3MURiZDlxWmIrNWZK?=
 =?utf-8?B?TDlMOThTYjdLMXZtVndjQml2QnJ4dDFQT3I0NWZYdTM0Nk1ISzFjWmRPTTN0?=
 =?utf-8?B?WUN5Y0hIQWRVdS9MTkxhYUJOQnVkVHMwT3grSUVpaG1BM3JJQUNzbW9lVHE3?=
 =?utf-8?B?WDc0UDQvN2lsV3Q5MkNlTnorN1g2ZzlCMzNDTytSR24vQnR3Z3J5S21NOENC?=
 =?utf-8?B?dDJXRzJYaGtDZitaZ1V0NDRIZWJ4Ri95MG5Rd1BVZ1BPcVVQMEZDcWtqUFhE?=
 =?utf-8?B?Q0twOFVaVkVJd1prZ0lHK0lscXppaWl1ZDFnb3o0V3Jtd1hEakU1YVFZRjVE?=
 =?utf-8?B?RkdYRG5rall5NUlYS21QSWRKK1RhNGVGcXNMN0lIOTAzTncvRTlEK2ZmaXV6?=
 =?utf-8?B?T3pJTGlaVkkvYzlRcXlqaW4zQWxOVms1MHM5T3JZSVJLemZHWVdOSDhZSEFm?=
 =?utf-8?Q?Jl2Aj2d1qCJq5jMg=3D?=
X-Exchange-RoutingPolicyChecked: fKh8PqHhxBNJ20vVxStXAD+QeAxdOdV32yltmk1H5UQBjZMFw1sgwvh4utla6rgN62YicuL1FLEzorgLjVP+BVvp75me/X+dYhLE+RtZrdpWdqgPAWwTYePHnHGO1KwUdrQK+SzfwdM/blvLKle2pCkefnVoNFbMplAJ6h3xf+JtiAZ7NgwQAbUirm1I/W0rcEkh5gfITqDxLuy++6dHpiolm299jb9+NthdE5re4q1eUPKYB4cv3u9zejFRnHELSEvEZd4hhlBzY0Tl3RYHeFGLsyHjHwaNSUtQtTiWkzlsQjNbBtJfg6CgAiBSWaHlrdOkmDIIX+CbWxxWfNGMJw==
X-MS-Exchange-CrossTenant-Network-Message-Id: f2fa9234-9142-43ae-2254-08df60324b61
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB533224.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 13:48:44.2156 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 53j+UULmaV7L0whiymCQ6FV3Qk35xQVZ3oIJFf41hvkpte9SC7NXh+9xcwQH3AY5c5t0ggvF58rpq6E+XH8tAmoJa6RmViIi0xbseCla+C0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6413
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 9/23/2026 10:13 PM, Ville Syrjala wrote:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
>
> Several places in the VRR code are using intel_vrr_possible() as
> an indication whether whether we should program the VRR timing
> generator registers or not. While the implementation is correct
> the function name is very confusing. Rename the function to
> has_vrr_tg_timings(), and make it static as it's no longer needed
> outside intel_vrr.c.
>
> Cc: Xizhe Tang <xizheTang2005@163.com>
> Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
> Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>

Makes sense to rename intel_vrr_possible.

(Nit: "whether whether" in the commit message.)

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


As an aside, (not directly related to this patch) we currently do not 
have explicitly track which timing generator is used and in which mode. 
It is implied by the platform, vrr.enable, and the fixed_rr helper.

Can we have member to track this. e.g the VRR TG mode: fixed_rr, vrr, 
cmrr or none(legacy TG is used)?


Regards,

Ankit


> ---
>   drivers/gpu/drm/i915/display/intel_vrr.c | 12 ++++++------
>   drivers/gpu/drm/i915/display/intel_vrr.h |  1 -
>   2 files changed, 6 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
> index bb2bfa8e76e2..2141462fcbcb 100644
> --- a/drivers/gpu/drm/i915/display/intel_vrr.c
> +++ b/drivers/gpu/drm/i915/display/intel_vrr.c
> @@ -98,7 +98,7 @@ bool intel_vrr_is_in_range(struct intel_connector *connector, int vrefresh)
>   		vrefresh <= info->monitor_range.max_vfreq;
>   }
>   
> -bool intel_vrr_possible(const struct intel_crtc_state *crtc_state)
> +static bool has_vrr_tg_timings(const struct intel_crtc_state *crtc_state)
>   {
>   	return crtc_state->vrr.flipline;
>   }
> @@ -383,7 +383,7 @@ void intel_vrr_set_fixed_rr_timings(const struct intel_crtc_state *crtc_state,
>   {
>   	struct intel_display *display = to_intel_display(crtc_state);
>   
> -	if (!intel_vrr_possible(crtc_state))
> +	if (!has_vrr_tg_timings(crtc_state))
>   		return;
>   
>   	intel_vrr_set_cmrr_timings(crtc_state, transcoder);
> @@ -623,7 +623,7 @@ void intel_vrr_compute_guardband(struct intel_crtc_state *crtc_state)
>   	struct drm_display_mode *pipe_mode = &crtc_state->hw.pipe_mode;
>   	int guardband;
>   
> -	if (!intel_vrr_possible(crtc_state))
> +	if (!has_vrr_tg_timings(crtc_state))
>   		return;
>   
>   	if (intel_vrr_use_optimized_guardband(crtc_state))
> @@ -695,7 +695,7 @@ void intel_vrr_set_transcoder_timings(const struct intel_crtc_state *crtc_state)
>   		intel_de_rmw(display, CHICKEN_TRANS(display, cpu_transcoder),
>   			     0, PIPE_VBLANK_WITH_DELAY);
>   
> -	if (!intel_vrr_possible(crtc_state)) {
> +	if (!has_vrr_tg_timings(crtc_state)) {
>   		intel_de_write(display,
>   			       TRANS_VRR_CTL(display, cpu_transcoder), 0);
>   		return;
> @@ -1040,7 +1040,7 @@ void intel_vrr_transcoder_enable(const struct intel_crtc_state *crtc_state)
>   
>   	intel_vrr_set_transcoder_timings(crtc_state);
>   
> -	if (!intel_vrr_possible(crtc_state))
> +	if (!has_vrr_tg_timings(crtc_state))
>   		return;
>   
>   	if (intel_vrr_always_use_vrr_tg(display))
> @@ -1051,7 +1051,7 @@ void intel_vrr_transcoder_disable(const struct intel_crtc_state *old_crtc_state)
>   {
>   	struct intel_display *display = to_intel_display(old_crtc_state);
>   
> -	if (!intel_vrr_possible(old_crtc_state))
> +	if (!has_vrr_tg_timings(old_crtc_state))
>   		return;
>   
>   	if (intel_vrr_always_use_vrr_tg(display))
> diff --git a/drivers/gpu/drm/i915/display/intel_vrr.h b/drivers/gpu/drm/i915/display/intel_vrr.h
> index f04e81593d99..b56aacb031fb 100644
> --- a/drivers/gpu/drm/i915/display/intel_vrr.h
> +++ b/drivers/gpu/drm/i915/display/intel_vrr.h
> @@ -19,7 +19,6 @@ enum transcoder;
>   
>   bool intel_vrr_is_capable(struct intel_connector *connector);
>   bool intel_vrr_is_in_range(struct intel_connector *connector, int vrefresh);
> -bool intel_vrr_possible(const struct intel_crtc_state *crtc_state);
>   void intel_vrr_check_modeset(struct intel_atomic_state *state);
>   void intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
>   			      struct drm_connector_state *conn_state);
