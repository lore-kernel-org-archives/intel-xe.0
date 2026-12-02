Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F0B606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 09:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EAelW7c8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E98AB10E528;
	Wed,  2 Dec 2026 09:41:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE71110E528
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 09:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796204462; x=1827740462;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=S0cslUsv2fU0Yef3vCXiPeE4cCxAHp9er4HV5H8jN7o=;
 b=EAelW7c8CRQV3J8NX4S2dNJgA+uENf3qv6e4tYpXek6mNDWtpbGtYmSZ
 Hf6S9S69A50abF7Ixu/EiDxzn46riWrdDrultM59poQKyep1ThSlNz4ov
 xwq6PeOXIkkN/AhRaAJVBXM/PqT3V9aRHKPcTIBZkFwwo7kcwpS0m1dLv
 IHOe/w3UhKOJ89Zx32Dvs8KIlTfhq42E3ZR0h72ikAIVjJ/1a2JmNOAu+
 R47UX5giElV6chvOT9Cly7fu1qCleyrA31/AODUh6T+7KmX8SrL9uhMyY
 ZuUmx6/BFDDp/E04MpI4iuIK+7+v1SUK2H3ciZXHzfS27ONCo/CRZxnXx w==;
X-CSE-ConnectionGUID: F9f/tz7ySMGg43AFLXs4WQ==
X-CSE-MsgGUID: S/4WH711QY2x2ldMmtU7fg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4976148"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4976148"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:40:59 -0800
X-CSE-ConnectionGUID: HByF47bGQvW0cacS+5l40Q==
X-CSE-MsgGUID: QOHy54+ER/6XkBcG50CCSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15455021"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:40:57 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:40:57 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 01:40:57 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.32) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:40:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=amXZX19J/27Q5yjF9lj2kO9joLdw15prlgmzMCgwQ3KKckExXAWqUgxYUAokD4ZHX2s22/sQggyw3Qhwu6+KTPgkgdRo2YRf+xWIGw8nfK8wga2BZgPmYlfnyyYTnj+kha01KlmdGGE3FGuzczlVHEswn40vUH49HVmJylgYc+zjZaWgDM2SZS59ggMmOfQFcxbbADSOTpi6P5WjPnnf4mXhRvrUfOO0PpS7DulHHp9tg7NlSpqlwZZgqOeBVzlC075l1giQ8ewpemwzs3VbvbsVRYfHK2o1fcyVZpAkGlRLfJqfCq3mVAVvktvFH/AlPTs7JZB1NyhyA0HkmntPyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S0cslUsv2fU0Yef3vCXiPeE4cCxAHp9er4HV5H8jN7o=;
 b=r3oLqVOtyRiAC6mtG/cJZw9QxUWBveBH9ijv2dcf8l0DItLFSM5sTiJOd7QfbodQ+Q2bsUJvzY41P54dHX361vbVMIFnA5gvasYi42OBtWg3vVeSUP32IRx6KFVRjYosUWiP8KbOTASYTlkXoVRBbMrgliiOjLikYjpAwiGVQ1Bb31L66hKWmfIlEvI+iDtLMm9sdc2X8imlYbC2F2/ga+OgChNg8fZ8rRilL+IKDbOPS7sWKGKvKrX7Rwvd2vAuOa7iGp6UrVY9iduo0G6+lOhkKV9sgoRnYruqhZ+gkLID2WPR+klji5lQu7+f2NSW2eW9aKrBL9dvYT3UrZnv+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CH3PR11MB901483.namprd11.prod.outlook.com (2603:10b6:610:348::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:40:47 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:40:47 +0000
Date: Wed, 2 Dec 2026 10:40:44 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <satyanarayana.k.v.p@intel.com>,
 <tomasz.lis@intel.com>, <raag.jadav@intel.com>
Subject: Re: [PATCH 2/5] drm/xe/pf: Extract VF LMTT pages population into
 helper
Message-ID: <20261202094044.xk4sorz6bywf2q5t@intel.com>
References: <20261130150315.1954064-1-lukasz.laguna@intel.com>
 <20261130150315.1954064-3-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130150315.1954064-3-lukasz.laguna@intel.com>
X-ClientProxiedBy: WA2P291CA0037.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::17) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CH3PR11MB901483:EE_
X-MS-Office365-Filtering-Correlation-Id: 9943789b-a484-4825-bcf0-08df50585828
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: T4qrG/wfN3U8MTbx4oncAiJNM7dE4UBl88PKDUKRuHUmDnF9Gbh5TjU9HHmreLJXoxLa7dClQnhxRNjGRCy2gmfAxZSq6DlTYaNjJMdEzdBMQg5QUGVeaZzO9hlsrnw0ZVFkM+mpoQrqvJgmv98PPOS8la9AxmrgIFtRb8FjhRgiOvbt5zwAA3a4vRn1LR5I/nk2SS1MEtiBqDhNmexsa5uNwog2FCEV9ijjLgNEMl/N4gVczMgRYscg+Vqtj3M8z2AcYOYjeRgyshO315D+WszZlc8lT2cegptk0C001Y8nfa5z3KNbpEy1H9GVmSlndtfkyuy4h2dWDfoQsT6ntUMek9ZYBiE8QSnezn07Hi+qhz2eFJ9+TOFtcSwhemGo8FKL9k+uZmrr5sWGvhPNpOPLEXZt3xE8MPBN2i9HB3IGMVb453VECiQtYPUnWUCtGd8HfyYKzM3NXS+UTTIUqLA5B9YH5RjlvZHno0Cav5A0AxfkyRGpmoCwqe15gLUjHGWN49N4oRlBAS/l0776upy3M8zSkDBZ8ddHKSSmW9z0ZqX0MGPiU00KgRNdhs26lZlImZ+qI2Oe826ci7diROXD1/LKNK6Ngz3PlK+WJK+IGmXrE6QiC2SczRmIKm9i3my0cY5FNqjrnvoIwyQxWDwZ1nhb3YNJrFZZlM/+CK4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TVNGd2lGVm5odzVXUGhReU9wSXN5NDl3eTFrNkpoZUx3bGN5VUh4eGR6Mmwz?=
 =?utf-8?B?Mm5oUGRhWHEwYkY2T0RieXoyS3lZanJ0SU4vU1lXSGNnaFF1WFIwV1M0cFhQ?=
 =?utf-8?B?YmF4REJma3ZZc3dXdjdiRFRxc0xHMytVZll3QXNxVk9JVXFvNkVaaFNRNDRL?=
 =?utf-8?B?aEJ3dGI2MlRIbjY1OENxT2l0ckcxMmhrMlpkUUVjWVBKZmNyUDBjakMrUXpl?=
 =?utf-8?B?WEdwcTVRL1NoWktzeDg2M3M0QVpoQzhtRy92clp6V3NjT1pBYkJJYndtSnhK?=
 =?utf-8?B?NTF5bENvLzdHWTJndnNNS2hDSVEwSDE5dW5aRko5WFFUZ2dHb0NFSHZkTXBn?=
 =?utf-8?B?K2lEWGVPejFxTDZRWmEwd3JMaFkwak5BYkczWm1vN284MVlFNzFwMEFuQTJ0?=
 =?utf-8?B?eTBVSEZlWmVRcE95UGJUYTFGRHA4djdmNStYM2ZwTzQ2LzNhd2ttK2cwMmox?=
 =?utf-8?B?Smh3VXIvRGY4MFFhZ0I1V1UzY1V3elREaXkxVHh6d1U5anVrbEhBZXdvZnNl?=
 =?utf-8?B?UHRNbFRLb0FseXY0REdMdFd2dUoxQUJUV0gzWVA3R0lqTkpyS2dhZUNSdERu?=
 =?utf-8?B?VUtPdkZFUENJbmFyd3N1TkZaVkdhSVk2UktaMjhVcVM0WkFnNXNhV2xPU3hI?=
 =?utf-8?B?cHNEd2pCbmNYMHk3TGwwYzFESk1idG4zYXlwcHU4Q09mY0g4QWhDZ1psSFp6?=
 =?utf-8?B?cGZYUTJFUForSDZlQWtLSm5qNW5tT3ZxUW1mVHVOKzI1UTB6LzB4STZXWFda?=
 =?utf-8?B?Ty94SW1nZ05LQXk4VzhTTHRyUUYzcCtEVHkvam9CNHE2RStpK2QzVmR3STR5?=
 =?utf-8?B?azNwcW5zcHZuTTc1WXk5VDlOZ3Y4RFpXbExwdmFNUGU1eUw5aG1oZDBXZzBi?=
 =?utf-8?B?a2I0NFQvUTFBOGgwZHZDRWJvc0ZtMEdncGFWNm13OXVlYUNuZDZpQmRZMXJu?=
 =?utf-8?B?VVhFWkxTZDFRd1MwQTdtRER6eDJLQjlxVVNPaWIzekdkczdkOFN6L3c2cC9U?=
 =?utf-8?B?OHNLVUZSNnNlRmduODVjQ0lIK0x1QjhQdEZNYlZJQ0NVL0QrQzREZ2NrUVRo?=
 =?utf-8?B?RXRtaE04MTgyOEhQSVpQNS9kaXhpeUtnWEFQMzN2QWovZUZUY2RMUmNEb2xq?=
 =?utf-8?B?d1lhaWVDVmRXNGtzdVVxL3R3VEhHdk42MWR3amYxU2hrSzV4OE56ZnhWQ0VL?=
 =?utf-8?B?Rnh2QTVrb2dvaE1ybHNPUDZYVWVoeTNMb1ZFK29oL082dXN1cmJIVVhjU01Z?=
 =?utf-8?B?aWthcXowVVd1bENVT2lUK2hIVUxrL2orcTJaM08zVDBqN1l5RVZDOTJMUVdB?=
 =?utf-8?B?cXlGU3ltQzJzUGZlcnRYNndoZmNINU12RTlRRFlrb2gvUlBDUmRKdWJLUU52?=
 =?utf-8?B?em9Nano0bUcydjVqekJJOTNqUk1RZmEzckNpVTlvR0Q1cXpHZHpVWWU4eEdZ?=
 =?utf-8?B?L0doZ04rcXM5SmxzY1h5ZUhXZGNKMDZ0bUEwVy9MT1BXRXFIWUJjN3ZmVXZs?=
 =?utf-8?B?RUlFT3FOZU5WMCttem5pcUtXejdhZFRQWGs0UjJyYzErUk9pR3F0alU3Sm1s?=
 =?utf-8?B?SHhzdVBaVSs0bklaRDM3UUdTbW9kS2dLZXFkWkNYN3FOQ0F0cDRQbDk0bmJE?=
 =?utf-8?B?SCt1MTR6OVEwMXIrOHhrR1hEWEdBRjZ0czA1eVFuNHVSMG15cS9RRkh4N0pE?=
 =?utf-8?B?dkNqYk5KNWZ0dGN2bkhQNk1iVHF3MjVoKyttRnhJa0hsc3hsaWhTeEZ0ak5n?=
 =?utf-8?B?OEM2ck1DQ1RuUXptbjZLYm50eCtuMGRQdkN1TWVWTWVUaVpjWXgxMlh5dlk1?=
 =?utf-8?B?L1lvR0lvd0tVeEw3Mk1VZEI4eGxzdzlOYjRLNHltcDEydVBVZW1jRmhXQ1F4?=
 =?utf-8?B?ZkZLdkhYNFp0M1ErUGROSlZCNU9ETDVLSEZRNTAyU3JzVTI0KzV1MnJmSXNZ?=
 =?utf-8?B?VlF5S1M0KzV0dUo1Z1dUeUU2aXVvMTRuNGhOL205NnlKd1hPdXMvL3ZaRHFR?=
 =?utf-8?B?SUdJTS9TMUNtTXVyRzZ2aTl4YWxKWUdNNnBXV0FXWG1HNVdoQ0dGcXlYWTFB?=
 =?utf-8?B?YURseVhFVnlVaFBNdE5ycnVwN2F3OEJIM1k1VFhCUW92MXRSMCsrdVJLRWVG?=
 =?utf-8?B?QTBhZ0dSbUdjWlNBVHl5ZGVra2JDcG5pUEdIaVBkYkRwdW8rWWdjRVFYdFdY?=
 =?utf-8?B?dUsvZGhIN043VGNtSFFMYUhMZTVoNGNZZnczdmFFdXRBNXF6ZStubzEyR2pv?=
 =?utf-8?B?YlphTGEwZ1NjQWV3eFVHc2NlRXlSbk5mR3F2Qk4wL1VFT2FiaWVpaUxqMSs3?=
 =?utf-8?B?OVIyeTB2bndEUDJ5UFBLSlVNV2RrRnVjYnlJbGVkeEUxVHU4cDhETFNGa0dt?=
 =?utf-8?Q?V2bpCGoA5J2Gkjek=3D?=
X-Exchange-RoutingPolicyChecked: grC2hdgkwrYG+sjG4yp1rHzHHnlPtMzUXJn4ykZ/7W88b74c34SZikiRxsj6NBynfPBWYq7+1OkSLkv7aj8NvpRsxTlUaGyMKXaN71lPIclnxT45RN1lABzbI8ovKWppWfXARGP4EGV/lRtzpUFdKWzIhBYLfQ0s3Ak8iFhbeUIrQzJE4Ua/ipO513tfEL3m4YqZeDSSGP4XUVKzOStKP5VidXd5J40FGMPNd0nrbTTVb+6S/o5rimRua97ty+cFiCe/ESGZpuIVwxtGFfZ3Co5OERcbkhZiRj8Rvil0B9QHGPjvW7GBNJ12dzVECTz/qRhIPcE9qbZvZmuDWaS+xg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9943789b-a484-4825-bcf0-08df50585828
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:40:47.7448 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b2Y/YCWKKuGwCAijknUa5dKU2DgxxghD48pwy2pWBYXsdEwcV27MllG3o7w/cf8/moIMlNNyISUCHolRvYNNRdvwTvRsjLCcC2kYyJa71D0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB901483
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on pon [2026-lis-30 16:03:12 +0100]:
> Move the LMTT pages population from pf_update_vf_lmtt() into a separate
> pf_populate_lmtt_pages() helper, so it can be reused by VF LMTT
> recovery.
> 
> No functional change.

NIT: You added lockdep_assert, so it's kind of a functional change ;D
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c | 51 ++++++++++++++--------
>  1 file changed, 34 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> index ee8054cca183..c848dd9e0a0d 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -1620,16 +1620,42 @@ static void pf_reset_vf_lmtt(struct xe_device *xe, unsigned int vfid)
>  	}
>  }
>  
> +static int pf_populate_lmtt_pages(struct xe_tile *tile, unsigned int vfid)
> +{
> +	struct xe_lmtt *lmtt = &tile->sriov.pf.lmtt;
> +	struct xe_device *xe = tile_to_xe(tile);
> +	struct xe_gt *gt;
> +	unsigned int gtid;
> +	u64 offset;
> +
> +	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> +
> +	offset = 0;
> +	for_each_gt_with_type(gt, xe, gtid, BIT(XE_GT_TYPE_MAIN)) {
> +		struct xe_gt_sriov_config *config;
> +		struct xe_bo *bo;
> +		int err;
> +
> +		config = pf_pick_vf_config(gt, vfid);
> +		bo = config->lmem_obj;
> +		if (!bo)
> +			continue;
> +
> +		err = xe_lmtt_populate_pages(lmtt, vfid, bo, offset);
> +		if (err)
> +			return err;
> +		offset += xe_bo_size(bo);
> +	}
> +
> +	return 0;
> +}
> +
>  static int pf_update_vf_lmtt(struct xe_device *xe, unsigned int vfid)
>  {
> -	struct xe_gt_sriov_config *config;
>  	struct xe_tile *tile;
>  	struct xe_lmtt *lmtt;
> -	struct xe_bo *bo;
> -	struct xe_gt *gt;
> -	u64 total, offset;
> -	unsigned int gtid;
>  	unsigned int tid;
> +	u64 total;
>  	int err;
>  
>  	xe_assert(xe, xe_device_has_lmtt(xe));
> @@ -1650,18 +1676,9 @@ static int pf_update_vf_lmtt(struct xe_device *xe, unsigned int vfid)
>  		if (err)
>  			goto fail;
>  
> -		offset = 0;
> -		for_each_gt_with_type(gt, xe, gtid, BIT(XE_GT_TYPE_MAIN)) {
> -			config = pf_pick_vf_config(gt, vfid);
> -			bo = config->lmem_obj;
> -			if (!bo)
> -				continue;
> -
> -			err = xe_lmtt_populate_pages(lmtt, vfid, bo, offset);
> -			if (err)
> -				goto fail;
> -			offset += xe_bo_size(bo);
> -		}
> +		err = pf_populate_lmtt_pages(tile, vfid);
> +		if (err)
> +			goto fail;
>  	}
>  
>  	pf_force_lmtt_invalidate(xe);
> -- 
> 2.43.0
> 

-- 
