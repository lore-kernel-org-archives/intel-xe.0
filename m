Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E372606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 13:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S1YSwBQH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2993210E54B;
	Mon, 28 Dec 2026 13:14:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C652010E5BE
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 13:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798463675; x=1829999675;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=nOzQRLC8y6vQ/b09GX/qgg4ro+L9Ne7GcnekeGwzxyU=;
 b=S1YSwBQHYvgzheAe2Tes9oGN+49kNoUSwfTC/ME2eE2F5Lqzvsz3CUf9
 q963M4ZTYQbTdvLPX0aqM3Lf/Z1mMBF5wvXxock5I9+QzCEfI7+ptoN2e
 IxfwbSrhNp+PID5lM5bRakLkrNXcV+DOk7zDJbaRtiiLHHENK9KRFwHtY
 pB1HyH9m1ivdTTMUcVXBGw4/3mjEnxrE1AxFxy2C6zPsHg1ByvmrIG0VY
 4mUuRvaRieExwLZaXDUKvj7bvxcCtkQt5TfccttO8/WQKzY3xllGQcKMu
 8NhM9bB6asp7dJYwpE4udK1QUfbJT6LQGnCMyNu0ebyyDEgLj5uStYv5L g==;
X-CSE-ConnectionGUID: 0KIDbduYSeGzuDMJih9ZOQ==
X-CSE-MsgGUID: 0XCXyzPvTvqsXGpCKCFSwA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7367634"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7367634"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:35 -0800
X-CSE-ConnectionGUID: G6Qz4zV6STaFvtkmme+72w==
X-CSE-MsgGUID: 2a6iy6bAQyKFwHUF4ZMCYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="11808123"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 05:14:35 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:34 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 05:14:34 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.8) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:14:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=misukB/uAmVjMmJI8lI+oB9IlsATMLS9BFqZTKKAxK7f3cE9tE4DCUHZW4X3pu54g2Oqp2NYaJS3FDessPH9toPMS06jskWdtEGwbPACkLsJHby044qgwPywvcX2y1y1D/YpKiiRR5feWgktIFzrxBlaavHAoYVP60v3/ulVzJ+plCUbv069ET+4sMuQCghm2gibAxL1C07KUDYKQydecvUXCbgW3enOk11gOhKKF6w7/xf666tgdjmEHFzZLTzM2rKtPMRiXBcpW0Otd4Sa27OGqe3krbCKFuZJQD3RE1cGFNSTgA5OW/P/tiiW6Q5RLvlFiQ8day7S/+BjvjxgVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nOzQRLC8y6vQ/b09GX/qgg4ro+L9Ne7GcnekeGwzxyU=;
 b=kT9KqmDeRctxaZDJ44SoVMtFvbgul2NfRGLhu8gHrBB/yNap4suZOmmFnD8WsEVztg3xSY7Kgd0k35bMlTLEndZzbDH9kzHHAHqPkEFfa2HFfRrI2DmUwhR2LgRVMfhuZOBygSTFvLqvcyTmIYDASPSBEGX4wg/Ts3SEe69sJdskHDjJLR5NAbotlM2CQLb7wC9J8fnd5l2IRD3I6iITYl06Fu4TMxDBu8DtOlfQ6ALh6BuLETMBPnL2quDNJ4B5/DR5Xuu6W0lJF18Tck4Iu0sTMYBPzv5LhJM6Qbfo4xYsIriYx0N7MeVQsrkf1tCwUNVtnDjYmZ3Gu79aTeElRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 13:14:33 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 13:14:33 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Brost" <matthew.brost@intel.com>, Matthew Auld <matthew.auld@intel.com>
Subject: [PATCH v7 2/8] drm/xe: Define zoned VRAM manager types
Date: Mon, 28 Dec 2026 14:14:12 +0100
Message-Id: <20261228131418.1910719-3-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
References: <20261228131418.1910719-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0103.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c3::6) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e33bc95-2921-4ac0-7315-08df64e48351
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|5023799004|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: QrNaIfbMFLr7xqq6tSc5qtwYE8I98+z38hIpdKFixnqXhuqTxG5aGhha3AAtFvvxEWFlQTkaBMPnpxxRExBg3v0LUgBFz/zWI2q8aWl+mpLACwUV9yU/+jKVfbD2cBSqxlb3IL19MOJK6rh6mDltIVrdG/NSiSrPBftwE+mn3HwJqn/xzy/pJYkoEdsp+UkuyV42uK7A0bJBAklw85n6GfjF2UiuOt+OTfIaU8GnEUuh/Z88M37WKqnB0oHv0A3kWMnkmXwUzkmgkLeFYDlewDrizWpD7qazh3SGdOCu2PLAH2BN6k+/XzZfSFNKycCpxJTKDVQuWgTUsIvyxWi9AGq4bClLlcCB/P330sEjj+ySCzGOcTYxvjteGaV2O555B0RzeVlBb229b1LpD+D8C8Ry76iBytpg7HGb+2XAP6qmzF7kjaebChHKYtNmJhdMPriH7R1+6KYYVRj6yMTK6EOCpFGYxrMnkYF62Ht9mqW0++Q9VkWH+GYwk99KXhoepPxoGyO+V9mNrE8hnv5MefEOprVVOdpAzk5L7hc+qCOKlHKG0HPy1fTQheEetuNbLTCQ3C/Bqsn6yGUuxQR3/MQh4GPnK2FXTjarRi3QtzJWgoD1hunbwbqYH/grWXxX9YBWEVWip9TYTIaI/ksuQTnxTVcgDrsD/ewawexmdq4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a1k3dFpiYzAzK0V4eXZaUVNrTGN2OUYyMTZBQnlBMTRnOEJ6TmJkY1pIa2N6?=
 =?utf-8?B?VzUrYXF4U2tTREU3NEp0MHpFVjNrelF1TnJQbGtaQkVRY0gyekJEaXhMNlh1?=
 =?utf-8?B?bmNUb0U4QmFvclNKSW42WDZzaE5wQU8vY1grams4MkhFNFZvdy9KMDc3ZStR?=
 =?utf-8?B?TldIQWNhRlhVd3pQLzg0Q1NkQ2ZhRk9VSks5NkwxajJJUVFvSWVwc2MrMzdu?=
 =?utf-8?B?dytaQ1d0d3M4RkNoeUFYRXZUcm1hWHFFQ2NGTnVIU2p4MFplVlhTd0FFZzRR?=
 =?utf-8?B?QzExQTdma29ma3JIWGZPSFhmWEl5QnliNC9OYlNLckNIaUxTdU8ydG8zdEdR?=
 =?utf-8?B?MEZGVnk3UGRzS2NTTHRjbEo4V09FVWpXZUd4Q2h0UWV6RmZtWHZJZC9jdTI3?=
 =?utf-8?B?RHhweGlVSmI2UStWVEwyUDhqU0FOUFEvN3VNSk5mcmdiWHcvS0xZdFY0cFJP?=
 =?utf-8?B?TmFDa0plZ2FBSjJkeWxkUm9rMVZuWjlySkhXL1Yzenlrd2JNVFNpSWxWcG1r?=
 =?utf-8?B?bkxMdTh4dEYrQXdEdVhjaElwVDc2MWNZYTdaYzBqNDNrcDhoOW05VTJiMlJv?=
 =?utf-8?B?ZExYYW9hWlZvWW5DWTB5RE9YdGxld2xEdWdzSFh1UmM4Q2Z2Y0M2NW1lQUl6?=
 =?utf-8?B?M21hcUszTEN6eTlCWFBkQll5ZXJUSEZNOU1SemhYZFI2RE9nMExoNFJ6NEp6?=
 =?utf-8?B?N0ZNUzkzSDljcWN5QU81VEQ4YlQydHBGYS9RWUcxenI1QVBRTFhucE1ZQnNo?=
 =?utf-8?B?R09lUnA0VFVHK3JydUVVQ1Rsa3BzV1pIWmd1SDFURjRYU09zdEdPWE9nL081?=
 =?utf-8?B?YnVyN2tsNWl3ZGxraStiSXZRMmdBcWx6YVFMRmF3QmxDVkNLd2pqU3d3b2My?=
 =?utf-8?B?TWpwaG1mOUcva00yNDVNS2xMSjg2RnBDUjc5MytsU1hBZUpZLzBJdm9TelZH?=
 =?utf-8?B?Mk5WNUlYNlp5U0FZNlc5OVVqdG5zU2lMZGI4T0ZCN1J3UGFOaVRQQm96NTZt?=
 =?utf-8?B?MGxJRFp3QzFYR2EzMVh6Y1pHY3dDVnI5RlhaQ0ZlS0xibm11dVI0dmtCVEYv?=
 =?utf-8?B?VGRzM1BDd3Zkd2pPOE5wckYxNzJPeDlKd1dDK0ZkRzk3U0RlN0xuTE5FbVhy?=
 =?utf-8?B?THNzSGpnNjEyMGpQQXllaVJaQU1VdENya3NsUE5PdE54QzkxTUVyaE9GNnY3?=
 =?utf-8?B?QURkdlF5YVdZWHVZK3NtR2JoV2gzcktoMUllVmc4ME52cGR1a2x0K2s0WlB0?=
 =?utf-8?B?TXJMWkhOR0lVYUNiWXVVV0g0WGV6VUc4eVkyZnNiWFFQNjVBelJrZUlKeHlB?=
 =?utf-8?B?dm5JS0Fra0EwQmVKQS9xaHJIeDVKZUJEVmZXMW5WTENueURtNGRnUXFmNHF6?=
 =?utf-8?B?Wi9LRkxYS1BPekh4a2Iycm0wYWxlZDkwSmNXcENRSGpaN29aS2NIT0VvNXpl?=
 =?utf-8?B?V25takEydjZ3b0htRXBpNUZhTjkvV3hiRC8vUVY5L216Qm5KcjF1S0FDNy9K?=
 =?utf-8?B?T1FPV1JOSnp6NkxKdFBqVFR0amZ6cEJZVW1ZOXNvZW12VFdtRlZGUjMxSzMr?=
 =?utf-8?B?ODF5bzFNTGZQRHFHdVlTbzVrd3JqTURENzltTWlrNG9LL3ArN0xvc3FQZG1y?=
 =?utf-8?B?S05QMEZxUmFoTlVIb0ZrczlvdXdnYms2WEo5d096YlViRVRYYlViZFBCNHhH?=
 =?utf-8?B?WVNuS2g4QjJDR29nLy8rSVdGWmcvNFlPVFQ4eFFUaTc0ZTE5VUQwcTdBbng0?=
 =?utf-8?B?NXVWSENGN3VMVWZrUSt2S0pYcTZuSUN3eFFkaEZnUGxNMklRZWxxSmVwOVBX?=
 =?utf-8?B?OGpjRVdJQmRNK3lPVFArY0Q4ZkJWbXJGWjlPTGFXVTBPZWgyM3ZnTE9qc1pR?=
 =?utf-8?B?elFzZVR0UDU5QzkvVERTSkRqVGMyZVJQMHJpVFdvcW9YTHg3R0x2bDNYNmtn?=
 =?utf-8?B?bjgvMWI1VmFqcXRyQkxMWXNWbUtKM3JGZUE4czJ0RWY2eWVxRnBGOFJrWTlw?=
 =?utf-8?B?a0VFS0dqVTUvc0R3QVFqVzlaVktvOEd6em5pZE0vTFR3dk90QlpoZVdVMnNl?=
 =?utf-8?B?SHJoYVhReTZOV3E5UnVCRVliejZaS21iQW0vcVQzdkZ3UWgwcUpQbVlwUndt?=
 =?utf-8?B?Zi9PSEd2MEVnMGI0d1lLMjVJMCt4bHY4bGNaeVpRZWFJdHg0MWJiLzBLQkJE?=
 =?utf-8?B?MU5zSTg4R2hHRmoyM2txRnJOaDhLa3lGWGFQZnFUNzExRE5MUGRkcTkrdGtF?=
 =?utf-8?B?VjJ2aEErcUM5djBWWlJVZG90eExMN3Q5alpiTzd2eHpxWWxPUDRNeTNacEJM?=
 =?utf-8?B?QmxYRXBsaGI3b2tiKzhjSU9oc2RyUFVBUy8rVDNmeXIwYVVEVi92cmtMcVhO?=
 =?utf-8?Q?ZoP+OUb9V0XeFAxI=3D?=
X-Exchange-RoutingPolicyChecked: JKFccrtjW+ggPUvJMfkKHsvDsgf7EU4zJaPgy6vD9/FeR7Lwz4NAK4eZK6/h6OVruTXAwPjwrBzKh9P9A/jgTI5s4gELU+SCd4dKafP0DQMu4WOOvGpCwJPT7YdOvkEjDn88D2dRR6eamMxcEWi5zaIAicNXuumHEjexseLrWya8AmreG1nimA+rHDcZzsedVU7ItLD1mHn6nQEarlp5u0tBwYsh7F/rao6KKDBzs4AY5/EeaVgyNueK4dLs2sFFMJR4UWjkNrtV4joF9ClL0Q5cCnULa0lP/W2bXgBk12jKdntWfrxOoJYkrc6otMOz7SQa1Hv7oGuZgizPeQtyFg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e33bc95-2921-4ac0-7315-08df64e48351
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 13:14:32.9341 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C/+IBCKgqIp0ojPKIvbnHBeF2krAWgInEqpMd3wx08OUOH3fJrgRN5QsZ1rQ9RDZqa4c2APi2/yS5WMV/SbPmIdF6Rwdb9QjNZsoGciky8I=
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

We want to reserve a fixed part of a tile's VRAM for a dedicated use,
e.g. kernel-only BOs. Doing that with fpfn/lpfn on every allocation
would push all VRAM allocations through GPU_BUDDY_RANGE_ALLOCATION, even
though the split is static and known at probe time.

Add struct xe_ttm_vram_mgr_zone so that one xe_ttm_vram_mgr can divide
its region into up to XE_TTM_VRAM_MGR_MAX_ZONES non-overlapping zones,
each with its own buddy allocator and CPU visible usage counter. Buddy
offsets become zone relative, so xe_ttm_vram_mgr_resource and
xe_ttm_vram_offline_resource now record the zone their blocks belong to,
and zone offsets must be aligned to XE_TTM_VRAM_MGR_ZONE_ALIGN.

No functional change, nothing uses the new types yet.

v5:
 - Rename partitions to zones (Matthew Auld).
 - Keep the zone offset and size in the zone and drop the pool pointer.

v6:
 - Document that zones with an offset not aligned to 1G can't use 1G
   pages, which is why new zones are carved out of the top of the region
   unless on small BAR (Sashiko).

Suggested-by: Matthew Brost <matthew.brost@intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h | 52 ++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
index 0a6d8f8c2aa83..ba2f87b805423 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
@@ -7,6 +7,7 @@
 #define _XE_TTM_VRAM_MGR_TYPES_H_
 
 #include <linux/gpu_buddy.h>
+#include <linux/sizes.h>
 #include <linux/workqueue.h>
 #include <drm/ttm/ttm_device.h>
 
@@ -17,6 +18,49 @@ enum xe_page_offline_mode {
 	XE_PAGE_OFFLINE_HARD,
 };
 
+/**
+ * struct xe_ttm_vram_mgr_zone - Non-overlapping part of a VRAM region
+ *
+ * Each zone is backed by a separate buddy allocator, so an allocation is
+ * always served by exactly one zone and never crosses a zone boundary.
+ * Allocating a whole zone does not need %GPU_BUDDY_RANGE_ALLOCATION, which
+ * has to walk the buddy tree looking for free blocks inside the range.
+ *
+ * The zone layout is set up before the manager is initialized and is fixed
+ * afterwards. The buddy allocators are created by xe_ttm_vram_mgr_init().
+ */
+struct xe_ttm_vram_mgr_zone {
+	/** @offset: offset of the zone from the start of the VRAM region */
+	u64 offset;
+	/** @size: size of the zone in bytes */
+	u64 size;
+	/** @mm: DRM buddy allocator which manages this zone */
+	struct gpu_buddy mm;
+	/** @used_visible: CPU visible bytes allocated from this zone */
+	u64 used_visible;
+};
+
+/**
+ * define XE_TTM_VRAM_MGR_MAX_ZONES - Maximum number of zones in a VRAM region
+ */
+#define XE_TTM_VRAM_MGR_MAX_ZONES	2
+
+/**
+ * define XE_TTM_VRAM_MGR_ZONE_ALIGN - Required alignment of a zone offset
+ *
+ * Buddy offsets are relative to the start of the zone, so a block aligned
+ * within the zone is only aligned in the region if the zone offset is. Align
+ * zone offsets to 2M, which keeps 64K and 2M pages usable in every zone, as
+ * a zone that has to fit in the CPU visible VRAM can't be 1G aligned.
+ *
+ * In a zone with an offset not aligned to 1G, blocks are not 1G aligned in
+ * the region, so they are mapped with 2M PTEs instead of 1G PTEs, and the
+ * allocations that need 1G alignment are rejected by xe_ttm_vram_mgr_new().
+ * Hence a new zone is carved out of the top of the region, unless it has to
+ * be CPU visible on small BAR, so that zones[0] keeps starting at 0.
+ */
+#define XE_TTM_VRAM_MGR_ZONE_ALIGN	SZ_2M
+
 /**
  * struct xe_ttm_vram_mgr - Xe TTM VRAM manager
  *
@@ -27,6 +71,10 @@ struct xe_ttm_vram_mgr {
 	struct ttm_resource_manager manager;
 	/** @mm: DRM buddy allocator which manages the VRAM */
 	struct gpu_buddy mm;
+	/** @zones: Zones the VRAM region is split into */
+	struct xe_ttm_vram_mgr_zone zones[XE_TTM_VRAM_MGR_MAX_ZONES];
+	/** @num_zones: Number of valid entries in @zones */
+	unsigned int num_zones;
 	/** @offlined_pages: List of offlined pages */
 	struct list_head offlined_pages;
 	/** @n_offlined_pages: Number of offlined pages */
@@ -59,6 +107,8 @@ struct xe_ttm_vram_mgr_resource {
 	struct ttm_resource base;
 	/** @blocks: list of DRM buddy blocks */
 	struct list_head blocks;
+	/** @zone: Zone @blocks were allocated from */
+	struct xe_ttm_vram_mgr_zone *zone;
 	/** @used_visible_size: How many CPU visible bytes this resource is using */
 	u64 used_visible_size;
 	/** @flags: flags associated with the resource */
@@ -85,6 +135,8 @@ struct xe_ttm_vram_offline_resource {
 	struct list_head queued_link;
 	/** @blocks: Buddy blocks reserved for this page */
 	struct list_head blocks;
+	/** @zone: Zone @blocks were reserved from */
+	struct xe_ttm_vram_mgr_zone *zone;
 	/** @used_visible_size: CPU-visible bytes consumed */
 	u64 used_visible_size;
 	/** @addr: Faulty DPA reported by HW */
-- 
2.34.1

