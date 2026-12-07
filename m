Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8928606A31F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V3pvoAbt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6589E10F1FF;
	Mon,  7 Dec 2026 10:47:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35C7710F1FF
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796640439; x=1828176439;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=a3gVgZBvbIn2sj80DLc1Jthu2u8c6vIxZBo0fwlbGz0=;
 b=V3pvoAbtJ+gHKDDZiZxbrtsQJmElj7k3LFe0f9r4UtQoJiOrCHWfMzA9
 G2LifV+EBd5/yecViHPsIXQyalQ/5CfWFAuMWG/NaWzJb33IMJVzhAOiO
 ZuBjCavcyLH8DRdHu9aM+Y+P4C4VUgUI9FTxPv8XxPFmZ2RL/P/XcqlM8
 uN/QZEc8x4PFPs9dkBhjA2Fwhaa0gmcnsbfOoYMjJJ9u7yb4wThqnPhl9
 0Ps6Ks+l9zuC71yRQSpUf1KMs6v/JTNYa8ZGGGnAeSFYyoZTckkeV4Jvi
 iNZveYN4dgR8dpHXfAWeXXPQAc0Q3cHSU4slR6yRXn+++YSJqK6zYPUUr w==;
X-CSE-ConnectionGUID: JKyAweMHR8CajgOXceXDYA==
X-CSE-MsgGUID: ckrGX/72QMOAmkP2bpbtmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5565242"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5565242"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:19 -0800
X-CSE-ConnectionGUID: unwsfZWhRt2E4YgzxSzjFg==
X-CSE-MsgGUID: bvmRm98PT4CrJNKCVpFVrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15255857"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:19 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:18 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:47:18 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.12) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tLA44iSTO7mrhSCzfSUNYSFtK/8GvThz2SL4CNyWeUBr365ngTC9pE16+bZ0pXQ2fEou1IeOQQXZJ/IlhbL4O9E81Dnwdo6SDqKLh49YWzNCandEsnhN3fyq8boL4RoBFk2nVtH+bVe2Nk9+jUMISof1ZV6l9LhPX3GuWvFDVXoMJ2QT/IAoTTGZUHkzqSKqCQsto3LqmTg1+JFzzEuLj1lj1TZKobdWACt0h3vIrP05CJdkx5kCU8Bt/nBl7XYj2/5GvveUKVVFvKjBvLYqIyi3SvRmweFxGfANInXPJW9fZXG1HBAwZE+qEGDF1GmUUgoc5zTXGKtLtb6opdBzBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a3gVgZBvbIn2sj80DLc1Jthu2u8c6vIxZBo0fwlbGz0=;
 b=WTJ5zoflwaK18BF5mCHnO0cFWLl5LTKSTLBuqXK0nIMyqeuKDfvNxHY61EjueuUsHek2+oxGjbA5JydahKM9Eyts8akJXziCXZ7UXPyhWERN4xZiajv6qmtYR6Y2zulGaEKnBIhejGhz3E3jf3KiN9IOpOkmSQ1c+N0VovAkJV3TMqBQphiqt3bU+1EFpWfcCORfmCoqyWH+RUJx7xcL0pDhS6zTHxromhl0DdPSY7KxCAS/t+fCKXFg8Dl1OmhmsOiWX/oVjM+JFPNFHfbj3z0uiTmaeveXP1nEEVgLBLTpQgFhhc601WvBd7nmZI+cikL57VjpPzENZl9MUsIDyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV8PR11MB8698.namprd11.prod.outlook.com (2603:10b6:408:205::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:47:10 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:47:10 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v1 06/12] drm/xe/pf: Reconfigure VFs using VGPU profile
Date: Mon,  7 Dec 2026 11:46:20 +0100
Message-Id: <20261207104626.649886-7-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207104626.649886-1-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::6)
 To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV8PR11MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: 094b772a-a325-4c1f-23fc-08df544f7246
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: LPGu9nZPetBXdzIIRZQETRBNQmikL9n7OETTfYNVGpFkrxUwPfFg+VhUhXTMUoEGpTrz3+gsnAXM0v2kVbjgVns1jGb3+xBOe52+DV8ooM/cdmmUqHi3ds2kkXXEGdrcrLRtm/J/zG8rjAke/3iEnhe692SycbngpwgoX+xO+/4szQAsmbiu72KvOAuavEXiOIhMA7vijv5Ig+fAAns2soqLrGB9MViheU4Swx+LKI0J98xK9q7H5aFQf5aEW6Ugf1TB4055Dfa+WPlnXHqo++6Mq1QM9lssQpdYCijl2FW38i9uZr8DCbzz0pO5+lK+QT2vy40RsKlPrlFXxJ9L2tglQMLPTH2ahjuAWvYwXW31QQ5SYPOLIZPvL7ePyd1oTM4jQAHl40G56hjUYV+jGzIzJJnJ+IUR+Bpq7Rke043w9iT7FzxCchA3Vsejlt8u9ShMQMl31/v7k3GvXeVDvZR+nESpoeuB4iLmCdTmZMZh4EEGYeFuCrMuTv6K48njy4KQeHcEmi9Jgv7u6uGCrdDH2YeDtOUMvoFQh2vAWMQ77ZBpjS3A1uEoghOjpfDZrXzSm3h0TIpcjfcZbh+Y9gimTACUaRDP38N+WP5LGKrMnMIvhfp2zHO0bxG7YPi204ont+AWIbxyzNUWS0CCng/3QmJtywD1HgP6xvNwMLA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TlEvT3NvV2pCWXU0akZxcXJnOWI2Z0ZmVmxaQjdYRVBKUXZIc1JtWDdFNEc1?=
 =?utf-8?B?UTdmT1ZEL1p6NWVoZFZmZnp2bzZUNFViTkVLek90UitpVFpBNktuRS9oaGlM?=
 =?utf-8?B?bldOUkZVTUpPSXkwODNBZXlqTlQ2NWRIR0JGM1M4UllQTDZSRlM4TTA3L244?=
 =?utf-8?B?cnBJNlB3OWVwL3lodHlDeTVzTHU0M2prdGZKcDNGd0liN2hndmpoenNBU2pl?=
 =?utf-8?B?aGFFZlZUeUhManVIMTB5dU5hUXhKWHhLSDk0bDU0NlloRkNPQk1YYW82NVhU?=
 =?utf-8?B?ODk4WERsQkppYUJiOGdnMjJhS0ZGNkJvZVFKTEhmTDNheWtKRVBKM1l6ZjRP?=
 =?utf-8?B?U0xNemJQUlBTRm1DRHdLRXhjckI3emJjNXg4WkFtb2JHeDRxMW82eGxGTXgy?=
 =?utf-8?B?TzNxWllwODc4Rm1LaVRBU2VGaXlXZmU0VFdwOWJxeXdCYUlRYk0rSldWUXpw?=
 =?utf-8?B?dnNQTWV1M2wyaHJzbnpxbzh4NXJ4ZTNqYW5neUVJZ0tYL0RLVFhtRnJzUXNZ?=
 =?utf-8?B?WHhCQStRVEhxWWJxdDJ6bytzVzBTeG9CQnNPZFFFTXZ2MEM2aHN0eDNVYVpK?=
 =?utf-8?B?RXZpYjBtK3U0U2pCTVJzelExM0NRRlVGaEVuRWc1WUVPcmtva2oxMTg4RXhL?=
 =?utf-8?B?NG1RWWpMYzZuNmdlUEdwd3UzMjJUanNJRHJMenVJUXZ5c0JReTMvVXhscGhW?=
 =?utf-8?B?QWhGdnFPckgxcVhxc0ZrSGNMNnZldFZBdG4yTnIrZWF5OWlEdzdTM3BnQ2Ew?=
 =?utf-8?B?Z2J1YSswYjhOdGRLZE44QjZUR3ZuOTFWalRWYXlWeWlEQUxzQVU1a1d6c1FP?=
 =?utf-8?B?R3hpUHIyM1RnckVYTzBXQVArN0M2QzVyUVkxNFVwTkl1dU1UK3JxMDBib1JE?=
 =?utf-8?B?cVpUR0N5T2ZSOHh3OXN6WDQ3TVkvSEN5YzFGL0ZvOG1HWGpXQ1BSV1BibnRV?=
 =?utf-8?B?dGZScERTclhtOWRDd0R4QTMremg5TWhTeTVZMGozTkVHb0hZYXNxa0FLMGRL?=
 =?utf-8?B?WXZNbU1saThCbG9kcEtRZDgwSVpqL05MMmtONmx3MjAycWpuaW13SUxmLzZp?=
 =?utf-8?B?bUYzb1R5Q2owLy91QVhoTjZXaWVzZjdtZ3Z2cVV0RTJRQWR1dFBjYU9MMWJu?=
 =?utf-8?B?OWlyaEhjQTlTQXhDWThUQTNGWkQyQVBTQkRaVnMrVzdOSTFuUHFHUVAwdUNV?=
 =?utf-8?B?Z2VUSE03RUE5NjZyUmFON01XYTlQUVN6Z1dFSi9pTEt2ZU9YQ3JENjI0MEQ2?=
 =?utf-8?B?b3gzUDZpZHh4V1VlOTk5WFE4ZVcvSkFNR0pVVkFvaGRUZk5vM0E1dTRDTVBz?=
 =?utf-8?B?UXlpME52TDBmRkNyemUwSEw2ZXkwN0EzKytXbW1TRTdjQjFoM2RwZTZwdGF1?=
 =?utf-8?B?OHMrR0ZXRmlNcnA0MVdDN2IzU3lhK1BtK1lUVkptTDExS0pXTnB1ZGVlTkF5?=
 =?utf-8?B?QlZPMVh0S1pnQTlQR0R5ejA1OEJCWURnZDA3Y0t2WUN0TzZBdnBoRURaeEZy?=
 =?utf-8?B?ZG5Fci9JcDBiUmpNbEZvMjBsWDJqSzR1V3hmUXRkOEhpN09iSE1ReVhLTDVJ?=
 =?utf-8?B?M3kxZ0FkSnRMOUY1S2ZCaDdhM3RpYXNJS0dIUHgyR09BM0hWbkFZaENuVnFl?=
 =?utf-8?B?N20zZUVnMFRCWFh3a1c5S1hvWm04WklpVGNodG55eUpMN2V5K3RjTFN2MXhU?=
 =?utf-8?B?NCtBOUhUd2VoaUtBYVFoSnMyWVhJQWl2UzhBMzdkdDNiK3dONk5TaW1xM2o4?=
 =?utf-8?B?VHdNOVBpaFpabHNkOXZzWU9MeWpobmw5TmNicmVyNjZGQUpUYjV3YkUxRTk2?=
 =?utf-8?B?bjc1QzBzNW5oZGlqakNLQzJ4Z2EraG12bi85L3k4SEJsUlBiZEZhc1A3YXJP?=
 =?utf-8?B?Mnh6Nnlub1B1ZWVkUGl5Z1Rnemx2MFBESVNqVkJla1RpTU9tdFcxRkdKbjdr?=
 =?utf-8?B?am1hMlVSemh0eU1Ea2FTSWZDQ3I3MWxZV0RVK29SMW1HV0I2Y3lhMVBNSEJi?=
 =?utf-8?B?NGE2d3d0NEtUYUtic2drcUE5SFJNbDEwc2NYTmNGYnR3Vk8wWk5KT1NKTmNs?=
 =?utf-8?B?eXB5KzVoNHF3ejlrVTFrRVFUR2dyMkRTalkvNWtmT000b2J6bnVuT2dUUjZt?=
 =?utf-8?B?R0ZCSCt1L1p1NjY3MWtBTC9kWFNrZDhMRVRjK1BOQ0Q4U2l6UitYejU3Z29N?=
 =?utf-8?B?Y09hWWpicGtwTkFVeGEyQ2MzQTI0b1pkajFtdnNuUzlMVndXMzBRRkQ2TWpv?=
 =?utf-8?B?VFZ1Nlo3d1pKYUl5dlQxVnZ4QzNHanR6N1BUZW45ajQ3TXJaRytYeGJTM25J?=
 =?utf-8?B?UzB4ZnJWZkpVaURwRnk3UHJQUjNUdlJOVUtNLzhaMUJsMnJobGo0L09YYU1D?=
 =?utf-8?Q?+ijOiauSpI/bp9xY=3D?=
X-Exchange-RoutingPolicyChecked: Hc3rB6TZH2oNQcHcEXZXjMQ05R43sSPfipM1c0gOEFNIvHeErd1ef7iYxSri2bDgw1JD0OOsnjXU/L+DtFRwZIY8dWXJ8XUM9MCmPVskufZqCTYiv+ehA8GjKnuT3AWATXeWsR4/7bJND9IkoF1707FiDsKpnt7up3i0WEKCJtBayJO/4r2YXCEWOfJF66r7LnKp41e60wb0tJKAwLQ5UjAXJV5JnrI0QXhzBIFo4xSm2O6xnF5R8a/0jf25FLOUuHSaSXXEfZdijXOOdPhHn7u6ge+y0DSQC+7vh05gaLBu+AsnM7204UNYDRguoIM/WZkpd+IMMdAGp0nHo928sQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 094b772a-a325-4c1f-23fc-08df544f7246
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:47:10.7325 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FcflJDjs+BOdNPdA6g5MGjBEUIj0l1Se1FwfDIFIPRLW4XuddtiuyxmlPcbLBvJYQUpvZ4ajNyWltryk2EMKuLHFWNWTIVor/5D0QD188W0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8698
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

Add a function that replaces the current SR-IOV configuration with
the one from the VGPU profile: it disables already enabled VFs,
provisions the PF and VFs using the profile and enables as many VFs
as the profile defines.

The reconfiguration is rejected before disabling any VFs if the VGPU
profile is unknown, or if any of the VFs is assigned, as we must not
disable VFs that are in use. If enabling the profile fails, the VFs
provisioning is reverted the same way as in the case of a failed VFs
enabling using sriov_numvfs. The profiles are held from the initial
check until the profile is used, so that they can't be replaced in
the meantime, once replacing them will be possible.

This function will be called from the sysfs and debugfs attributes,
which are removed during the driver unbind with the device lock held,
so like lock_device_hotplug_sysfs(), restart the syscall instead of
waiting for the device lock to avoid a deadlock.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_pci_sriov.c             | 100 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_pci_sriov.h             |   8 ++
 drivers/gpu/drm/xe/xe_sriov_pf_helpers.h      |  14 +++
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c     |  37 +++++++
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h     |   2 +
 .../gpu/drm/xe/xe_sriov_pf_profiles_types.h   |   3 +
 6 files changed, 164 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_pci_sriov.c b/drivers/gpu/drm/xe/xe_pci_sriov.c
index b0cfa6e46d8b1..661b00a552b60 100644
--- a/drivers/gpu/drm/xe/xe_pci_sriov.c
+++ b/drivers/gpu/drm/xe/xe_pci_sriov.c
@@ -4,7 +4,9 @@
  */
 
 #include <linux/bitops.h>
+#include <linux/delay.h>
 #include <linux/pci.h>
+#include <linux/sched/signal.h>
 
 #include "regs/xe_bars.h"
 #include "xe_assert.h"
@@ -19,6 +21,7 @@
 #include "xe_sriov_pf.h"
 #include "xe_sriov_pf_control.h"
 #include "xe_sriov_pf_helpers.h"
+#include "xe_sriov_pf_profiles.h"
 #include "xe_sriov_pf_provision.h"
 #include "xe_sriov_pf_sysfs.h"
 #include "xe_sriov_printk.h"
@@ -221,6 +224,41 @@ static int pf_enable_vfs(struct xe_device *xe, int num_vfs)
 	return ret;
 }
 
+static int pf_enable_profile(struct xe_device *xe, const char *profile_name)
+{
+	int name_len = strchrnul(profile_name, '\n') - profile_name;
+	int num_vfs, ret;
+
+	xe_sriov_dbg(xe, "enabling VGPU profile %.*s\n", name_len, profile_name);
+
+	ret = pf_enable_vfs_prepare(xe);
+	if (ret < 0)
+		goto failed;
+
+	ret = xe_sriov_pf_provision_profile(xe, profile_name);
+	if (ret < 0)
+		goto revert;
+	num_vfs = ret;
+
+	ret = pf_enable_vfs_commit(xe, num_vfs);
+	if (ret < 0)
+		goto unprovision;
+
+	xe_sriov_info(xe, "Enabled profile %.*s with %d VF%s\n",
+		      name_len, profile_name, ret, str_plural(ret));
+	return 0;
+
+unprovision:
+	xe_sriov_pf_reprovision_default(xe);
+	xe_sriov_pf_unprovision_vfs(xe, num_vfs);
+revert:
+	pf_enable_vfs_revert(xe);
+failed:
+	xe_sriov_notice(xe, "Failed to enable profile %.*s (%pe)\n",
+			name_len, profile_name, ERR_PTR(ret));
+	return ret;
+}
+
 static int pf_disable_vfs(struct xe_device *xe)
 {
 	struct device *dev = xe->drm.dev;
@@ -286,6 +324,68 @@ int xe_pci_sriov_configure(struct pci_dev *pdev, int num_vfs)
 		return pf_disable_vfs(xe);
 }
 
+/**
+ * xe_pci_sriov_reconfigure() - Configure SR-IOV using a VGPU profile name.
+ * @pdev: the Xe PF &pci_dev
+ * @profile_name: the VGPU profile name to use
+ *
+ * Replace any current SR-IOV configuration with the VGPU profile settings.
+ * Any already enabled VFs will be disabled first, unless they are assigned
+ * or the VGPU profile is unknown.
+ *
+ * This function is intended to be called from the sysfs or debugfs attributes,
+ * as it may restart the syscall if the device lock is contended.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_pci_sriov_reconfigure(struct pci_dev *pdev, const char *profile_name)
+{
+	struct xe_device *xe = pdev_to_xe_device(pdev);
+	int err;
+
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	xe_assert(xe, profile_name);
+
+	/*
+	 * Don't disable the VFs if we can't enable them using the profile,
+	 * and don't let the profile go away until we use it.
+	 */
+	err = xe_sriov_pf_profiles_hold(xe, profile_name);
+	if (err)
+		return err;
+
+	/*
+	 * We are called from sysfs and debugfs attributes, which are removed
+	 * during the driver unbind with the device lock held, and that removal
+	 * waits for us to complete. Like lock_device_hotplug_sysfs() does, don't
+	 * wait for the device lock, but restart the syscall instead.
+	 */
+	if (!device_trylock(&pdev->dev)) {
+		xe_sriov_pf_profiles_release(xe);
+		usleep_range(5000, 10000);
+		return restart_syscall();
+	}
+
+	if (pci_vfs_assigned(pdev)) {
+		err = -EBUSY;
+		goto out;
+	}
+
+	pci_lock_rescan_remove();
+	scoped_guard(xe_pm_runtime, xe) {
+		err = pf_disable_vfs(xe);
+		if (err)
+			break;
+		err = pf_enable_profile(xe, profile_name);
+	}
+	pci_unlock_rescan_remove();
+
+out:
+	device_unlock(&pdev->dev);
+	xe_sriov_pf_profiles_release(xe);
+	return err;
+}
+
 /**
  * xe_pci_sriov_get_vf_pdev() - Lookup the VF's PCI device using the VF identifier.
  * @pdev: the PF's &pci_dev
diff --git a/drivers/gpu/drm/xe/xe_pci_sriov.h b/drivers/gpu/drm/xe/xe_pci_sriov.h
index b9105d71dbb1e..00957f10dda0b 100644
--- a/drivers/gpu/drm/xe/xe_pci_sriov.h
+++ b/drivers/gpu/drm/xe/xe_pci_sriov.h
@@ -6,16 +6,24 @@
 #ifndef _XE_PCI_SRIOV_H_
 #define _XE_PCI_SRIOV_H_
 
+#include <linux/errno.h>
+
 struct pci_dev;
 
 #ifdef CONFIG_PCI_IOV
 int xe_pci_sriov_configure(struct pci_dev *pdev, int num_vfs);
+int xe_pci_sriov_reconfigure(struct pci_dev *pdev, const char *profile_name);
 struct pci_dev *xe_pci_sriov_get_vf_pdev(struct pci_dev *pdev, unsigned int vfid);
 #else
 static inline int xe_pci_sriov_configure(struct pci_dev *pdev, int num_vfs)
 {
 	return 0;
 }
+
+static inline int xe_pci_sriov_reconfigure(struct pci_dev *pdev, const char *profile_name)
+{
+	return -ENODEV;
+}
 #endif
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h b/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h
index edee89cd823fa..2e563d695b1f3 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h
@@ -10,6 +10,7 @@
 #include "xe_assert.h"
 #include "xe_device.h"
 #include "xe_device_types.h"
+#include "xe_pci_sriov.h"
 #include "xe_sriov.h"
 #include "xe_sriov_types.h"
 
@@ -98,6 +99,19 @@ static inline const char *xe_sriov_pf_sched_priority_unit(u32 priority)
 		"(?)";
 }
 
+/**
+ * xe_sriov_pf_reconfigure() - Configure SR-IOV using a VGPU profile name.
+ * @xe: the PF &xe_device
+ * @profile_name: the VGPU profile name to use
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+static inline int xe_sriov_pf_reconfigure(struct xe_device *xe, const char *profile_name)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	return xe_pci_sriov_reconfigure(to_pci_dev(xe->drm.dev), profile_name);
+}
+
 static inline struct mutex *xe_sriov_pf_master_mutex(struct xe_device *xe)
 {
 	xe_assert(xe, IS_SRIOV_PF(xe));
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
index 60df62f299bcf..7dfe28589fd11 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
@@ -91,6 +91,43 @@ static unsigned int pf_num_profiles(struct xe_device *xe)
 	return list_count_nodes(&xe->sriov.pf.profiles.profiles);
 }
 
+/**
+ * xe_sriov_pf_profiles_hold() - Hold VGPU profiles if the profile is available.
+ * @xe: the PF &xe_device
+ * @name: name of the VGPU profile that must be available
+ *
+ * Prevent VGPU profiles from being replaced or deleted, until released by
+ * xe_sriov_pf_profiles_release(), so the profile can be used later.
+ *
+ * Return: 0 on success or -EINVAL if the profile is not available.
+ */
+int xe_sriov_pf_profiles_hold(struct xe_device *xe, const char *name)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	if (!find_profile(&xe->sriov.pf.profiles.profiles, name))
+		return -EINVAL;
+
+	xe->sriov.pf.profiles.holds++;
+	return 0;
+}
+
+/**
+ * xe_sriov_pf_profiles_release() - Release VGPU profiles.
+ * @xe: the PF &xe_device
+ *
+ * Release VGPU profiles held by xe_sriov_pf_profiles_hold().
+ */
+void xe_sriov_pf_profiles_release(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	xe_assert(xe, xe->sriov.pf.profiles.holds);
+	xe->sriov.pf.profiles.holds--;
+}
+
 static void pf_delete_profiles(struct xe_device *xe)
 {
 	xe_assert(xe, IS_SRIOV_PF(xe));
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
index 680c584f9ff4d..f917aaad93c15 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
@@ -13,6 +13,8 @@ struct xe_device;
 struct xe_vgpu_profile;
 
 int xe_sriov_pf_profiles_init(struct xe_device *xe);
+int xe_sriov_pf_profiles_hold(struct xe_device *xe, const char *name);
+void xe_sriov_pf_profiles_release(struct xe_device *xe);
 void xe_sriov_pf_profiles_print(struct xe_device *xe, struct drm_printer *p);
 
 size_t xe_sriov_pf_profiles_enum_locked(struct xe_device *xe, const char *names[], size_t size);
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
index 77cdcf85e5222..63e9ccd13ec86 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
@@ -68,6 +68,9 @@ struct xe_vgpu_profile {
 struct xe_sriov_pf_profiles {
 	/** @profiles: list of known VGPU profiles */
 	struct list_head profiles;
+
+	/** @holds: number of holds preventing @profiles from being replaced */
+	unsigned int holds;
 };
 
 #endif
-- 
2.34.1

