Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A066D606A325
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 09:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FPXeyPhS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6339F10EDD5;
	Mon, 30 Nov 2026 09:23:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B721710EDD5
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 09:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796030586; x=1827566586;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=rioA8HuIzwMNV4gwZXfnsaYx689U34dSrB+5rTcvsYI=;
 b=FPXeyPhS1W/fOWG2rKKTnkL0qfeZO3cK2LxMC0hlfSMtRc3vQKMsxslx
 XSYrrC0WfFu1kVUl95kuAowPSH8eStVj+u9Pwks0qygxvcm/NtSOxkOfS
 Bp04o9pvo43jFPsHi5mZ8zZgjqB8hqp2Nn2/wPza8iJO4JrzuZ7VeLxfy
 K+dPBGhyAB/15ancEmc4Zu2NpJ/LH53zO+ke4XTgCoxZamixGSJuVEEzH
 jJ3igwC9LtHdPYcz1mMiKSwlIahvmALuQU6EB6HLwG70YwsMdtq2LBf96
 zuErRMIPhLq9ZVjUEvsMNhEe6uRIg2fBxEVr/NjB6LqeOmOld1vexYJNf Q==;
X-CSE-ConnectionGUID: 9ESV+fjMRHKJVa1TMuKG7Q==
X-CSE-MsgGUID: qF3wkMzRQO6OpOwhA8jyDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4767592"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4767592"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:23:06 -0800
X-CSE-ConnectionGUID: S6r5bhfVRGmGrBtzwZGZjw==
X-CSE-MsgGUID: rk5hf3iMQESGq12Cw8WscQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13058159"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:23:05 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:23:04 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:23:04 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.26) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:23:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e0kA51noRj2rXKNuZfKgKZmFcQRPL7RNe+oZKWTQn0nb0/WcEOMwp0MH7ZIvQgzI30kfWcCK0RBk9oYxOO3RRSuI+/1gUBmdALI7LMbHwV6XAsp+oa3jPlZp6UfHvaifHPPmm1DpCkEDVK6gTHxur85snPxQJRBbfkeLm5iRa1aotB5Jn/o4wy3Je1q+2nrFPnz/1EzeQEzfnqzm3eB4rwAo/mR8Y4hFrd11OA2Lt4jvApstTYGStDB4zDF9xRHHf2RsvDMqp2Si6EAvDGv3fV2ZnosRqXIeHygtqynFs6Lp5awpaxgfB1QnIv1TWC6jFHZSJcMB8k9jz7mUIYkW/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rioA8HuIzwMNV4gwZXfnsaYx689U34dSrB+5rTcvsYI=;
 b=dL1gK3ERQkV76sOziDb1jFHoeAiDwcDDOhkglBXixKTM1aWI/ZrIssAEon3zH8BS5q/Wvs5LwyXEd0iziNzn6J/k+Z632SCkk0V5fR+tJOvBfzLPHtWWlewfvvhRdgzJgEHccpZHTBNhwRqQagA4ep1Y/gApJUwAP0VRlbZ+Tb+DZjhbNqe6Inlst0+DZ5EqiNriBAZN9AVqMW+7m1BLRmWUBKN6S+fGBDupY9b5YeJKOnAUFGK2SrBH3n4xDn0YieIByWQa+H5fMQ3wW6v3wZGqakx5oUlPSb2ZVHsNyGYGA33L6tbvgtvZzgxg9/HeCxgnHOy3zMvgfh8McC1Deg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH0PR11MB5143.namprd11.prod.outlook.com (2603:10b6:510:3f::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 09:23:02 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 09:23:02 +0000
Date: Mon, 30 Nov 2026 10:22:57 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Gustavo Sousa <gustavo.sousa@intel.com>
CC: Varun Gupta <varun.gupta@intel.com>, <intel-xe@lists.freedesktop.org>,
 <matthew.d.roper@intel.com>, <tilak.tirumalesh.tangudu@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH 1/2] drm/xe/xe3p_lpg: Implement Wa_14028597154
Message-ID: <20261130092257.2j7wmoqsdkpyl2na@intel.com>
References: <20261124130657.800225-4-varun.gupta@intel.com>
 <20261124130657.800225-5-varun.gupta@intel.com>
 <878q2ga9sq.fsf@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <878q2ga9sq.fsf@intel.com>
X-ClientProxiedBy: TL0P290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::13) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH0PR11MB5143:EE_
X-MS-Office365-Filtering-Correlation-Id: dff15fd4-e64e-44f9-65c5-08df4ec3883d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|4143699003|6133799003|18002099003|22082099003|3023799007|10067099003|260925022911599003|260925021911599003|260925021311599003|11063799006|56012099006|261028144727099003|261102123227099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261026121527099003|261026140227099003|261021130227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: xnDKbEIfbQ+Sbq2+6NJR5ZZ6nKVP6hTkvnFaq9tWPm2/Z8TaJkftOFE6/9cL5ol0v7IGLqjUgiGO/SZ668QdIiF0DRwmVEEhFW6U9oIuTPJGqvgg2VbpP3lElh/7iXpgVJ7LCAG5x1sgh4IzSwToKSV4mSO2eek/vBjgLUkdjqtvaIRFFw62WxBjYBN/oZRiw1ZFqWaN2tZHRSr7yfUDYLUGptJKZbf2vJNvmsuFxsOxBdUNOVfebsZQck/C+VF7WLiv+ZpthMNR9hFPDxM6nz7EgcreSOdeNxh5QCVG+aoLdkB0JjnWnJp/7prNQBE/TNdbdOJk5Q1CX3VlESEKVmsy8pDdPcwcyPfmHdOY5BDqBCnGnNG03cVCXoo9tpHMSIdD+NBQGF1S1L+6SWiiQ2CkNHgo9gVwum8vcI/VyhnPMHllK9rFGncaXTLeUHesM8nU56LMDGkyWRBkkf8MuFI/vCk+QPV2SN42a3OqGfaZDgaNkqUDMZLECy+vJssoe1vs95K2BEQ7aZHdCuWIFOrIhn1/QGrpbA+y0YnKHFpGnM8RR7PyAkYWmPDHe2lziWx1UufHm499+Q7OWHGO+SBZVMJF8bBwdC70mQGQAZJYxl1h6YT/weQr/a6Eh6fD8fYfrhYKC5Xj0sQ5XK3+Da2BIKNHWNeKAApNthrkrIQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(4143699003)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261026121527099003)(261026140227099003)(261021130227099003)(261021123027099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UW12SjI0Tkc5SnVpNURJM3Z1aGU2Tnp4R0xTeWl2eWZBN0lQQitSSVlkb0w3?=
 =?utf-8?B?YlM5OUo2NytKbUZRSmFqQTllMDd2QlRQVTdzNitxaGZ2TVppdC81N1RjWSt0?=
 =?utf-8?B?ajlxZUhCMVpqRWxlZCtuZmFzOXA3QUJmdkNyM0dmeTl6ZlN6QXBnVUpXdG1q?=
 =?utf-8?B?VHFpWXhFelVnZmQrN2FQYXdCTXpYZHQ2MGRRZ1lsR3l4MWxvSDdQMnBaTXlB?=
 =?utf-8?B?VVB4VWRQTW5JUVRYdHBCTWl5Y05MYnVNdUVvN2p2Vjk1ZzFCaVg2VlE0QkVC?=
 =?utf-8?B?NVJVTnA5eE9hRjlYZVgybGpDWlpSWUMvamZoUUovNSswTTRRTUx6cEZzK21P?=
 =?utf-8?B?YW9XNmVQMGw2Tit3YkRTdTlPR1hudkhQaHpxS2RvRHFCR3plamlVaTVGTmhO?=
 =?utf-8?B?WW8yRG9yMHBFVnVWSDQrNDI5M0lBR0RGM21BOTFZeWp4MXo0RGlHTVRUQWFn?=
 =?utf-8?B?UytxejlCZVBhNWVXZFExd0tRNWlOblo1TkQ4TWp5Ti9rQjhpdEVDK1ZHRURm?=
 =?utf-8?B?WFdUUnpCYk92emN6ckxxQ01HSFdqeVZaUUNJTDh2UGFqZUg5TVNWNnAwQjIw?=
 =?utf-8?B?K1JpOC9NKzliL0djMjM0VHJ3d1dWSStra0I5ZUZ3cEhOWncxSzVESUtkNUlZ?=
 =?utf-8?B?ejdORDhRdUVZaGVaR3FNSllWZ2ZyWnV5Znhyemh0eEFBcnN6TmJwVVpSaWYw?=
 =?utf-8?B?NkRCbGxMTXVya0FhVEIwTlB2SnZWVVZJV2VSR3BnWGhUVjloSDl4NTZzdm1R?=
 =?utf-8?B?Wkp6MTRDbjk0N2FjN2RBYWgyZ1ZKeUVhZzNYNk9xWTZZNXMwVS9hTDF4Wnpv?=
 =?utf-8?B?V2VKZ2gzTmp6V3JlRGtRaUh6RG5pbHZsTE9MaDJaTDJuUzZUTWV2aTBHOG9F?=
 =?utf-8?B?cFpyaEx4RlRzeDNnYnlLWW1jUzRrUTRsSVErSFcxSjFNRGtPL21BdUdQUy80?=
 =?utf-8?B?cU5oYXpzb0VTYXFsTXZFM0hSSUVrN0VWcmFId3JvbndDb3hPMzZmVTVUSElT?=
 =?utf-8?B?dmFtb3JnbEcvRnJwcDEvd2V5cFlUOEl1Yk9wZVpTTUxKcmtmMkV6RkdJbFN6?=
 =?utf-8?B?elRJbjI2Q0Uvb1g2U2FpbEpEUnNCcTVQcDA2OVcwWVR6bzVPVGJ0bitDcHVh?=
 =?utf-8?B?aGRseEhldkNWZ0pEMmRGUmsrREpvRzZqdjZ1ZHFIbDVwRUZnMnNhTFdpbmdk?=
 =?utf-8?B?T1BQYzJQSUd0Wk82UFFuL2RpaXI5NHlUSXl6S0JZWGNjVEtPNzlRTHdZTml2?=
 =?utf-8?B?Q1pJbHk2ZExQNDJmVE9oYm1VdHFqMVVXL1ljUGY1UmNManVEbmR2Y0Nwd1di?=
 =?utf-8?B?ZUR2ODJvSk9aWHpJT0FWeHpsOTFVREVSV3BDRzdCbXZ6QURpTFdCUnloMTMr?=
 =?utf-8?B?ZUJ0bUlHc2t3cmk3S1Q0TjdOWmlOUThPbnI5T0xVMzg1K0FKanZyTFhiOE41?=
 =?utf-8?B?bXAwRThDTnBWVHFBUGZiOXBaNWFjdDFiYTB4aS8xYkpDRHJKNjYxeHFIMUpv?=
 =?utf-8?B?UjVFZzQ0QXd2NUUrWkRpNU9Qblo0VEQ1azdaTVI2OVF4bUI1NTRkVXd6MU1y?=
 =?utf-8?B?WjQvQ2pxb2ZWK1JndDBIQTZORXdlVCt2dUNnNWROb3lnY2dqK1o0MXVMMS9D?=
 =?utf-8?B?eHU0ZDZHbWFkaUZ2UlB4RDdiVDhjRlRzSUNYZEZjaE10S0ZvQ3BMTWRuV0p0?=
 =?utf-8?B?bFFsTVk1ek9lNXpUbVdjVlZVSElwNitEOW5LSWhhQlVMUnF3RUg4R2tDbE93?=
 =?utf-8?B?K20za3lIbG9vbnYwUFRVMXhTY2twNWRPaWtpa05aelh3UDIvZ0g0cWcvWU5y?=
 =?utf-8?B?NWJtS2I3N280OXdNdWM4UCs5NURpQktQYjNzVk5UV0Y2STgrVzFEZEhLZ3E0?=
 =?utf-8?B?RDdQMHFOWXFkcjlpZ2cwU2NOcDNsRkVrN05ncHRJeGgyRXdoK0FNZjRlV3Rs?=
 =?utf-8?B?WTRVVjliNEtUSy9CTmJkb0RsRmhNWHJUN1ZtQWhESW5memV2bVdPRndOUEhq?=
 =?utf-8?B?WUtvN0JGcEJvZitvVDloVG9zR0JoK09HRmFrZ2pLazdSYzB1MjlrejNBYUdu?=
 =?utf-8?B?NUMvLzFKeXJDVzdUWmZ6Ykw0Y0RrTmFhbS9adlpFWWdVbFRycytFR3dsaVRU?=
 =?utf-8?B?bUJFY1ovMkdRbmFxWDJHb2JONWlBaitqTEJVZ2NlU2dzNzhnZDBOSEdrZ1o4?=
 =?utf-8?B?WDc5dEY0cnhrV1RpNDVXWWUwWVZuNnorbTZxcmtiNXh1RkIyYmd5NnhEUU1X?=
 =?utf-8?B?SWdUSWFmbm0zMTlyUmFBa2FPb2g1aG15ZGpDVEhPZlJpdExJTFprYlUvbWQ1?=
 =?utf-8?B?aGVDTlZCaG04UThkU3JWb0E4RWxrQTBLbm5ZcG0yelhMY0h4YW1SZTdKTFlh?=
 =?utf-8?Q?KyNTYsopX5T1YgnU=3D?=
X-Exchange-RoutingPolicyChecked: C3xQ/wt2sjNbBEnWjCGHGc2XneXHaV/fm5tIp6nindbgNFU8KxUvZhl747glARSEOB97aRy3qVtmpB1itAwq8U9nojiO0iADDEs6eyYUgvk6c8uOSvYWy4Yd32KDPMz3oshpYezE3e8+GTbaMVpe0ZTVqPcS3DPx1+VgT9SJ1I6N3t/HEQicM+IKrRq6VUEfoEqbyh0YW819TrWA61mvnrrvwin5S39wYrpl/VKCUxsyDUbVff8IFT8v+WlJfmkMQsDle4tO/+LTVXKpGr7dAtK4akzOhMNBh3WsJ92fTQYbKoN4MFODaK8Gf80zmQzCGr/IcMav0B0CB/j50FM/Mg==
X-MS-Exchange-CrossTenant-Network-Message-Id: dff15fd4-e64e-44f9-65c5-08df4ec3883d
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:23:02.4272 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t5QX+AZE2B9414Zmvpu+yHjmT7RYSkfMNUdmWOzC+J9lFrjqhYvJDsXZHW3uJpfOvUOHdBA+/nuUykR6VnwkMslKDhkrfz1XwMS3o3ulezM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5143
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

Gustavo Sousa <gustavo.sousa@intel.com> wrote on śro [2026-lis-25 18:19:33 -0300]:
> Varun Gupta <varun.gupta@intel.com> writes:
> 
> > On graphics version 35.10, when multi-queue is enabled, CS can compute a
> > wrong address for the semaphore token it writes on a queue switch: the
> > intended GGTT address shifted right by 10 bits. Those writes land in the
> > low 4MB of GGTT, below the WOPCM-sized range the driver allocates from
> > and never maps, causing GGTT faults and CAT errors.
> >
> > Since the tokens are also lost/overwritten by other aspects of the bug,
> > there is no need to preserve these writes, only to make them harmless.
> > Back the low-4MB PTEs reachable from [ggtt->start, ggtt->start +
> > ggtt->size) plus one trailing spill page with a dedicated device-managed
> > dummy page on native and PF, and restore these low-4MB PTEs on suspend,
> > FLR, and D3cold resume since they are not covered by pinned BO restore.
> > The existing GGTT scratch page is left untouched (it is not allocated on
> > multi-queue GTs), so stale translations in the allocatable range keep
> > faulting.
> >
> > SR-IOV VF support is deferred to a follow-up once PF/VF ABI negotiation
> > is in place.
> >
> > Signed-off-by: Varun Gupta <varun.gupta@intel.com>
> > ---
> >  drivers/gpu/drm/xe/xe_device.c     |  3 +
> >  drivers/gpu/drm/xe/xe_ggtt.c       | 90 +++++++++++++++++++++++++++++-
> >  drivers/gpu/drm/xe/xe_ggtt.h       |  1 +
> >  drivers/gpu/drm/xe/xe_pm.c         |  3 +
> >  drivers/gpu/drm/xe/xe_wa_oob.rules |  1 +
> >  5 files changed, 96 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> > index eafc66d686e2..b02610d2cfe1 100644
> > --- a/drivers/gpu/drm/xe/xe_device.c
> > +++ b/drivers/gpu/drm/xe/xe_device.c
> > @@ -1510,6 +1510,9 @@ int xe_device_resume(struct xe_device *xe, bool flr)
> >  			return err;
> >  	}
> >  
> > +	for_each_tile(tile, xe, id)
> > +		xe_ggtt_resume(tile->mem.ggtt);
> > +
> >  	xe_i2c_pm_resume(xe, true);
> >  
> >  	xe_sysctrl_pm_resume(xe);
> > diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
> > index 86fc3d186fc8..eca9c085ddb9 100644
> > --- a/drivers/gpu/drm/xe/xe_ggtt.c
> > +++ b/drivers/gpu/drm/xe/xe_ggtt.c
> > @@ -130,6 +130,8 @@ struct xe_ggtt {
> >  	unsigned int flags;
> >  	/** @scratch: Internal object allocation used as a scratch page */
> >  	struct xe_bo *scratch;
> > +	/** @low_4m_pte: PTE backing GGTT [4K, 4M), 0 if unused */
> > +	u64 low_4m_pte;
> >  	/** @lock: Mutex lock to protect GGTT data */
> >  	struct mutex lock;
> >  	/**
> > @@ -250,13 +252,27 @@ u64 xe_ggtt_size(struct xe_ggtt *ggtt)
> >  	return ggtt->size;
> >  }
> >  
> > -static void xe_ggtt_set_pte(struct xe_ggtt *ggtt, u64 addr, u64 pte)
> > +static void __xe_ggtt_set_pte(struct xe_ggtt *ggtt, u64 addr, u64 pte)
> >  {
> >  	xe_tile_assert(ggtt->tile, !(addr & XE_PTE_MASK));
> > +
> > +	writeq(pte, &ggtt->gsm[addr >> XE_PTE_SHIFT]);
> > +}
> > +
> > +static void xe_ggtt_set_pte(struct xe_ggtt *ggtt, u64 addr, u64 pte)
> > +{
> >  	xe_tile_assert(ggtt->tile, addr >= ggtt->start);
> >  	xe_tile_assert(ggtt->tile, addr < ggtt->start + ggtt->full_size);
> >  
> > -	writeq(pte, &ggtt->gsm[addr >> XE_PTE_SHIFT]);
> > +	__xe_ggtt_set_pte(ggtt, addr, pte);
> > +}
> > +
> > +static void ggtt_set_low_4m_pte(struct xe_ggtt *ggtt, u64 addr, u64 pte)
> > +{
> > +	xe_tile_assert(ggtt->tile, addr >= XE_PAGE_SIZE && addr < SZ_4M);
> > +	xe_tile_assert(ggtt->tile, addr < ggtt->start);
> > +
> > +	__xe_ggtt_set_pte(ggtt, addr, pte);
> >  }
> >  
> >  static void xe_ggtt_set_pte_and_flush(struct xe_ggtt *ggtt, u64 addr, u64 pte)
> > @@ -552,6 +568,71 @@ ALLOW_ERROR_INJECTION(xe_ggtt_init_early, ERRNO); /* See xe_pci_probe() */
> >  static void xe_ggtt_invalidate(struct xe_ggtt *ggtt);
> >  static void xe_ggtt_invalidate_engine(struct xe_ggtt *ggtt);
> >  
> > +static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt)
> > +{
> > +	u64 low_start = max_t(u64, ALIGN_DOWN(ggtt->start, SZ_4M) >> 10,
> > +			      XE_PAGE_SIZE);
> > +	u64 low_end = min_t(u64, (ALIGN(ggtt->start + ggtt->size, SZ_4M) >> 10) +
> > +			    XE_PAGE_SIZE, SZ_4M);
> > +	u64 addr;
> > +
> > +	lockdep_assert_held(&ggtt->lock);
> > +
> > +	if (!ggtt->low_4m_pte)
> > +		return;
> > +
> > +	for (addr = low_start; addr < low_end; addr += XE_PAGE_SIZE)
> > +		ggtt_set_low_4m_pte(ggtt, addr, ggtt->low_4m_pte);
> > +}
> > +
> > +/*
> > + * Wa_14028597154: multi-queue CS may write semaphore tokens to (addr >> 10),
> > + * i.e. into the low 4MB of GGTT, below the range we allocate from.
> > + */
> > +static int ggtt_map_low_4m_wa(struct xe_ggtt *ggtt)
> > +{
> > +	struct xe_tile *tile = ggtt->tile;
> > +	struct xe_device *xe = tile_to_xe(tile);
> > +	u16 pat_index = xe_cache_pat_idx(xe, XE_CACHE_WB);
> > +	struct xe_bo *bo;
> > +	u64 pte;
> > +
> > +	/*
> > +	 * TODO: SR-IOV VF support for Wa_14028597154 requires PF/VF ABI
> > +	 * negotiation so PF can assign the VF's low-4MB PTEs and VF can map
> > +	 * its own dummy page.
> 
> Do we really need this negotiation? I would assume that the SRIOV
> implementation for this would be making sure that pf_provision_vf_ggtt()
> does what is instructed by the workaround:
> 
>   (1) Ensure the start and size of the PF GGTT node allocated for the VF
>       is 4MiB aligned.
> 
>   (2) Ensure that xe_ggtt_assign() also assign the respective PTEs in
>       the low 4MiB range to the VF.
> 
> In addition to that, we would also need to ensure that LRC allocation
> follows the recommendations from the workaround.
> 
> Thoughts?
> 
> Cc: Piotr

The problem is that, in the case of SR-IOV, three things must be ensured for this WA: the PF must
prepare the GGTT for the VFs in the lower 4 MB; the PF must ensure that the GGTT provisioning is
aligned to 4MB; and the VF must create dummy pages for those lower 4 MB of the GGTT

In other words, two conditions must be met on PF and one on VF for WA to work correctly on VF.

The problem is that, theoretically, we cannot guarantee that WA is implemented on both PF and VF
simultaneously in the case of a VM, because we have no mechanism for negotiating WA between
the functions. Everything is fine when PF and VF are running the same kernel, but if PF and VF
have different kernels (or if VF is running on Windows), we have two additional scenarios:
- PF does not have WA, but VF does
- PF has WA, but VF does not

We can easily handle the first case: VF can check whether the GGTT assigned to VF is 4MB alligned
and whether it has access to the lower 4MB of the GGTT—if not, we can block the driver’s probe
or at least issue a warning about the problem and the possibility of a fault occurring.

Unfortunately, without some kind of negotiation protocol, we are unable to handle the second case
where PF has WA but VF does not—nor are we able to warn the user about the potential lack of support
for WA and that certain operations may result in a fault.

Does this bother us? Sort of, sort of not — WA was implemented at an early stage,
so these scenarios are unlikely — but the problem exists.

Thanks,
Piotr

> 
> > +	 */
> > +	if (IS_SRIOV_VF(xe))
> > +		return 0;
> > +
> > +	if (!tile->primary_gt || !XE_GT_WA(tile->primary_gt, 14028597154) ||
> > +	    !xe_gt_has_multi_queue(tile->primary_gt))
> > +		return 0;
> > +
> > +	bo = xe_managed_bo_create_pin_map(xe, tile, XE_PAGE_SIZE, XE_BO_FLAG_SYSTEM);
> > +	if (IS_ERR(bo))
> > +		return PTR_ERR(bo);
> > +
> > +	pte = xe_bo_addr(bo, 0, XE_PAGE_SIZE) |
> > +	      ggtt->pt_ops->pte_encode_flags(bo, pat_index);
> > +
> > +	guard(mutex)(&ggtt->lock);
> > +	ggtt->low_4m_pte = pte;
> > +	ggtt_restore_low_4m_locked(ggtt);
> 
> I think it is better to use scoped_guard() here.
> 
> --
> Gustavo Sousa
> 
> > +
> > +	return 0;
> > +}
> > +
> > +/**
> > + * xe_ggtt_resume - Restore GGTT entries not covered by pinned BO restore
> > + * @ggtt: the &xe_ggtt to restore
> > + */
> > +void xe_ggtt_resume(struct xe_ggtt *ggtt)
> > +{
> > +	guard(mutex)(&ggtt->lock);
> > +	ggtt_restore_low_4m_locked(ggtt);
> > +}
> > +
> >  static void xe_ggtt_initial_clear(struct xe_ggtt *ggtt)
> >  {
> >  	struct drm_mm_node *hole;
> > @@ -668,6 +749,11 @@ int xe_ggtt_init(struct xe_ggtt *ggtt)
> >  			      xe_bo_size(ggtt->scratch));
> >  	}
> >  
> > +	err = ggtt_map_low_4m_wa(ggtt);
> > +	if (err)
> > +		goto err;
> > +
> > +	/* Also invalidates GGTT TLBs for the low 4MB entries above */
> >  	xe_ggtt_initial_clear(ggtt);
> >  
> >  	return devm_add_action_or_reset(xe->drm.dev, ggtt_fini, ggtt);
> > diff --git a/drivers/gpu/drm/xe/xe_ggtt.h b/drivers/gpu/drm/xe/xe_ggtt.h
> > index 59b2f0287019..78e68c2ca3ad 100644
> > --- a/drivers/gpu/drm/xe/xe_ggtt.h
> > +++ b/drivers/gpu/drm/xe/xe_ggtt.h
> > @@ -17,6 +17,7 @@ struct xe_ggtt *xe_ggtt_alloc(struct xe_tile *tile);
> >  int xe_ggtt_init_early(struct xe_ggtt *ggtt);
> >  int xe_ggtt_init_kunit(struct xe_ggtt *ggtt, u32 reserved, u32 size);
> >  int xe_ggtt_init(struct xe_ggtt *ggtt);
> > +void xe_ggtt_resume(struct xe_ggtt *ggtt);
> >  
> >  void xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_base);
> >  u64 xe_ggtt_start(struct xe_ggtt *ggtt);
> > diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> > index f73f68bd449b..6a20a6648253 100644
> > --- a/drivers/gpu/drm/xe/xe_pm.c
> > +++ b/drivers/gpu/drm/xe/xe_pm.c
> > @@ -650,6 +650,9 @@ int xe_pm_runtime_resume(struct xe_device *xe)
> >  		err = xe_bo_restore_early(xe);
> >  		if (err)
> >  			goto out;
> > +
> > +		for_each_tile(tile, xe, id)
> > +			xe_ggtt_resume(tile->mem.ggtt);
> >  	}
> >  
> >  	xe_i2c_pm_resume(xe, xe->d3cold.allowed);
> > diff --git a/drivers/gpu/drm/xe/xe_wa_oob.rules b/drivers/gpu/drm/xe/xe_wa_oob.rules
> > index 03b713f55dfb..6bae09c0b3ff 100644
> > --- a/drivers/gpu/drm/xe/xe_wa_oob.rules
> > +++ b/drivers/gpu/drm/xe/xe_wa_oob.rules
> > @@ -81,3 +81,4 @@
> >  14028709524	GRAPHICS_VERSION(3510)
> >  14028250015	GRAPHICS_VERSION(3510)
> >  16031259911	GRAPHICS_VERSION_RANGE(3510, 3511)
> > +14028597154	GRAPHICS_VERSION(3510), GRAPHICS_STEP(B0, FOREVER)
> > -- 
> > 2.43.0

-- 
