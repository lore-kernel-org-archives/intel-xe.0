Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F8E606A320
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 04:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AVTmBpSp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C026410E767;
	Thu, 17 Dec 2026 04:16:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D430210E767
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 04:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797480965; x=1829016965;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=0gHcIyMrYV8nFqcLC3pUVslEdgoh54ZEcp8lG9WfZf8=;
 b=AVTmBpSpzfUW8I6GHWfkMaQmZfPRqVUWQjMt2/qy7sVyuiRMXOQlIFAr
 PJdNRs1zis+W/2Ff1Uwue4taOW9Zr4lkU/Q4/0ymRLCeEtYG2ErsYDzqU
 QkfClngvnUkrNUPdtQ4mFVlwfgd/Q4IFR0r1+E0ksAEYmdbGmUKhXCrm/
 fyKdRer7dpMtG0PUOK8nfQCY6TORH6ANzbuKDhUS26mHRzsLqTpO0LZ5J
 uFRZ9jCz2kU7uIMd4pRWDrP6C6dWRtcE950KG0MgHvSyIcEBe+6iKoOUh
 tZbNVP3aQY+8Eln7HhHt5xCzSN62DzdqzSXXliuDuie68PXEB+J/0m3Kk A==;
X-CSE-ConnectionGUID: 6wE0a14VTNG24VrjT5uY3A==
X-CSE-MsgGUID: otTy3UFmRg+zuo7UIfPzwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6561048"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6561048"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 20:16:04 -0800
X-CSE-ConnectionGUID: k7WpTrEeQHqK1NlhMgp7qQ==
X-CSE-MsgGUID: Rg04hW4QRV2Kt/9zmsfHOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17314844"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 20:16:04 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 20:16:03 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 20:16:03 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.25) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 20:16:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s0njX7IfxPr/W/WSY9npAE/GqxNuLNeQyKniKzoZL3RjYUwU2qH7aSDcIS422UCgCW8y5i9SJuzJmqG6e3KXWZLDa+DTBaXIAokq9l1s8H0ixnH7FqasQlcas5kvv9t9fj/0c/c1xLYzErsr0nsflVATloI/FGg22fI+H0+sO8mgZTXNozBtpzacniB1pQvCC7v/RauHh3hUn7VRiPKQZVnBvlHv5Fe+1kYamkdDxVMKHTI9Y8ExCGg9MICuxA4h8i+Y67sGEeTWJm+143V1guA2R/YcrND1FyKGATm6U8UX4vQgp0MUmTIlkX2Cxagl5wb9AHpJnAedGHWUjiXtrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0gHcIyMrYV8nFqcLC3pUVslEdgoh54ZEcp8lG9WfZf8=;
 b=ypfx2GUU4iy0Jua9ozWojWEIX2Nz+qs0eugd7w9qkaFjyjQv8u5ANky6qzlfuZnCjvJOe4BjVXx/z0tfE39o83+DXGRNvTqTPZiNiMUs/fkHQAPuC+8QOtgrv0hNeMHjv4FGvpuQR+UZrSsFkDAvyjTKD0XA6w2Rn/kcEAnjxauZeVYqMSG2+otHLH5ERbFSeFzEC7F7AwQDFsnEbhuekCSOdmaJK4uB2mLvgmuE3ynHD26r4hiFg+k0AaCXb4q+unUKqr9qyifFfi0pr6ljtgB0co3CljLec2oICG3ZncLWMSwyRyoYv1z0IV7Cy3PFQP3JqY9uNoW2XmynLrwfwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8208.namprd11.prod.outlook.com (2603:10b6:8:165::18)
 by DS0PR11MB889816.namprd11.prod.outlook.com (2603:10b6:8:3df::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 04:15:59 +0000
Received: from DS0PR11MB8208.namprd11.prod.outlook.com
 ([fe80::ecb0:7475:84de:ca9c]) by DS0PR11MB8208.namprd11.prod.outlook.com
 ([fe80::ecb0:7475:84de:ca9c%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 04:15:59 +0000
Message-ID: <c95b2ba4-2d2c-4a1d-af64-cf30e26e4a16@intel.com>
Date: Thu, 17 Dec 2026 09:45:51 +0530
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?B?UmU6IOKclyBYZS5DSS5GVUxMOiBmYWlsdXJlIGZvciBkcm0veGU6IEZp?=
 =?UTF-8?Q?x_device_teardown_from_the_final_VM_put_=28rev2=29?=
To: <intel-xe@lists.freedesktop.org>
References: <cover.1797222296.git.sanjay.kumar.yadav@intel.com>
 <179734693865.2169.2243193079984374303@4e37c511c3a2>
Content-Language: en-US
From: "Yadav, Sanjay Kumar" <sanjay.kumar.yadav@intel.com>
In-Reply-To: <179734693865.2169.2243193079984374303@4e37c511c3a2>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0252.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:223::7) To DS0PR11MB8208.namprd11.prod.outlook.com
 (2603:10b6:8:165::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8208:EE_|DS0PR11MB889816:EE_
X-MS-Office365-Filtering-Correlation-Id: 51bcb023-9abf-45f1-6af4-08df5bf473f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|11063799006|4143699003|56012099006|5023799004|3023799007|13003099007|22082099003|18002099003|261009220027099003|261102123227099003|261028144727099003|261026130827099003|261026140227099003|261021130227099003|261022113327099003|261026121527099003|261026135527099003|261009221727099003|261009221227099003|261021133027099003|261021121427099003|261009223327099003|261009223027099003|261022075727099003|261021123027099003|261021135927099003|261022105027099003|261022115727099003|10067099003;
X-Microsoft-Antispam-Message-Info: yN7Po2ZXN9d39lJRP2nYuvN4GUYB+YI6z4Zp+jfQePyfuny3OuZBduj/DPV3Y5qnvoFEKU9Hbm64neGvNUSO+EsgxLdZyZJ8t6moKU/l/UBIr9wJ7EUBwdjFNqcnSFsckIEP6LvHTfr4IfThkfAyznqhW/V8uKgnIt7pvSrQVM6abvPobq3U1eWoIYauh3x46VSV/GXR1dFIZfhQYJOLUKwZ06HYYa85bhVq8JJ3uFKuuM1yz5ponac2tLQrVkmI7PR6G9bRsuabj4vGo2AmxdomQLTyCrfPX6GbAgiG0dm57VCHSNdwjo/L1Bq4jwEQazWOc+kRBiQ8HtHHf+iUZ0yjK8JFVxsgUCzJ8TXFnVL1wUUNYTzbPrABCdMiz929AGtMKEiIQMgsgZtGHIgx6tymd7B3O1rB+Y3LoYxADigEZ6tDx8vn7/j82qy2GvgJN7TKcO07SWoS1bKla6/GimRowiSOPRA4IWglCvQsc2kWJcrWUG0IXjNf2puLfbKOg6H8IF8ZMdyUx4IFMMrZZYFM+ehF5EiaWmpC18hOLxrNPKqCSRmavZ1lnt9jLtzVmpCaqOXNB4BgSncdYab+4lJ4GGeq3eY2K1eZNWZqhuU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8208.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(11063799006)(4143699003)(56012099006)(5023799004)(3023799007)(13003099007)(22082099003)(18002099003)(261009220027099003)(261102123227099003)(261028144727099003)(261026130827099003)(261026140227099003)(261021130227099003)(261022113327099003)(261026121527099003)(261026135527099003)(261009221727099003)(261009221227099003)(261021133027099003)(261021121427099003)(261009223327099003)(261009223027099003)(261022075727099003)(261021123027099003)(261021135927099003)(261022105027099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QVBRcFNDb1Y5OFZEQk03d2oxMlcwS1RQbE54RHg1STFrUXpyRlJsWVIvdlY5?=
 =?utf-8?B?MjkzTmRoalR1b2pDaWxiNkFQYnN6b0ZVYlBDN1piTUZURGRiZnZaMkJ5UHhB?=
 =?utf-8?B?SjNyR3VrWFZjTExoSDF1dmw3S1ErNTg2VTlNczFtWEI5K3hzUFd2Y2NCVG12?=
 =?utf-8?B?V01BZVVZY0hBZzhCZmRJTEFWYnpOdGk2SFRhZGIrMW9nR0dVVFlOT1RVbDA5?=
 =?utf-8?B?ekxFM1dQOHU3dHBtODF1bzZLZWZzOGV3eHoxenY2RWs5QXN3dEZ2SE5hbDZS?=
 =?utf-8?B?Nyt1LzNLSkd2TFJ5NjFpL05NSEJTSG5iaS8yL1NwcFhQcUR1TE5XMFF4MXc5?=
 =?utf-8?B?OWpYMkNXOTV0N0xaKzRGR3JPNVBwVGFoNWdlYTl6bXFVZi9NZitpQzNkdGV1?=
 =?utf-8?B?L2R2U0RlSkNJRXFTTjRrM01oL0NUbExhWHJCdWN0NFdHbFZUWkZPQ3ZJdkdC?=
 =?utf-8?B?bXVrQVU0WG01TXJLalF5NlRvMDhQblpwLzhlVXVJdEhxS083c0YxNVNnSC9s?=
 =?utf-8?B?dW9CalpLNzJKNUNyK0I2MEtoMFhKTDlkckNvRzZERjVNYTIvd0k0c1hxU0NV?=
 =?utf-8?B?a3h4OUpnTkg4bUV2S0I0clF4MFV2QVlIYVc1ZWI1OHpWUVZBWTBqVGR5czNs?=
 =?utf-8?B?YWoxZzh3R2ErSkgxaVh4TzJZWngrRCsvZk51NlRUMmZjVlFtSkxXSi9ONzNJ?=
 =?utf-8?B?alVaKzlXSjZhZlJMK1ZJRFl5ZXA5emhFWDBEdnVLMjhkVy9udFE2QkNGeUNL?=
 =?utf-8?B?Tkc5ckM4c1VuSmpOa25RVXAvYTBncXVMYjN6MXFBaTNrUUR1c2oxZ2s3elVm?=
 =?utf-8?B?KytsTXBrNEozRWwwZE94TktiVklZVTV6T3RjeVBuWGhEMy80VUZzUTluUG1D?=
 =?utf-8?B?VzBKellVN3d6WGNBYlhqTWF4RTQrNHZIQ1czVnQyRVlrNTJzZUExWHZmTVYz?=
 =?utf-8?B?Zk9mTm9EV0haanE4ZGZEU1NGdnMxZm5ZSFBwQ1Fkci9TREFhNEdJak1NK3JC?=
 =?utf-8?B?ZS9vR2s4U1JuZ2FnckVjOElHalBPUTlZV0UreFYvdGpJOC9kTWJSaW1DWXFa?=
 =?utf-8?B?dWxuUzRhclRYMGJrRDFmemZHZnliYnV4bnpqOUh3K1E1aUgzNW9ONXd0VzJK?=
 =?utf-8?B?UnZ5c1RGdzVQb3pPNkR2cGc4NGVUOXJ3R3dqMmwwU1BKQUVwNVJXYlpmdWNv?=
 =?utf-8?B?WlF3YmpsaUN3VUJGVkUwWERzSURXd01hNGNBWGttbWladCtLVUR2V0N1R1Zr?=
 =?utf-8?B?Q2lHYVU0Q2VKanp1WTVEb2xxbkJaeDQzYVM1QXp6Slp3Zy9IdUc0UXcwbnBL?=
 =?utf-8?B?ZmxFbUlORUdkZUg5bTRrVTRHMkRRNHFLbGVGZDlLc0M4eXRGeTVWWU1zTnd3?=
 =?utf-8?B?V1pvVStjOXA4NHBMRzFpRFc3aEErSFpsOXlPZXlRTTNqaEJ6cWtYY2VGVFc3?=
 =?utf-8?B?Ui9xdzZ5SnFmTy9WakRYLzZJU1hTbHRlQ21XalBtcjg4cENVbVYrT3BzMGsw?=
 =?utf-8?B?TTV5SU90UUJHQnpKbTQwdVBhaGZvUHpIZTdrcmY0TnMxbEdsMHdxM2grV2RG?=
 =?utf-8?B?bk42TXh6NU55NW1EdFgva095WWZlZHdUMzk4MVl0UjBGN2pYSUh6cFJQMzhn?=
 =?utf-8?B?azJGOVplV3gyVUprR0lrdVNkVnIvRVdYRS9HMTRiVTJsSjlzRmpmZUl2SFhT?=
 =?utf-8?B?dENKcC8ySXU1UHRPSTh2VzBzaU9hYkxDdmJqN3FuV0JrWmJ1Q3ljbWlVL3pJ?=
 =?utf-8?B?RDhQN0RsV0JacUNFY0UydDVFUlQ0a2JqM0JSMmd0aGRQQjMvQ05DZXdwWjlW?=
 =?utf-8?B?N1VaQjI5U2dCQXV0OHNmZ0VLOU54Sk16ZnlMOERzNWFZaUN1QVJ3SlN1OSsx?=
 =?utf-8?B?clpqdHNYeWgzQjE2TkcvL2xZME5wOWcvckdmemdvbGhxZzB2cnJoQ1NCZy9N?=
 =?utf-8?B?Y2tvUXdkQlhYRWE4L0xBcmVQZ0Zld0xUZ3h5UHFkK1NwK0RIdG16ZkhvVS9p?=
 =?utf-8?B?TTI1TWpaN1NzWStrTmRXRUJoeUVGQlI3ZFRQVkUzU1I0Y1RLZnBTbnFhdi9H?=
 =?utf-8?B?aXpqY0lSY0EzN0pzQ2UwUThpc0xXbFRBQWFKdHdkdE5WcTNBa3FMMTJpVXNo?=
 =?utf-8?B?WGNrbkZFVDFUTUFsdGpudVMwRGRhR1IvTnRkQ011OERQeVVKSVlQeFRicGxp?=
 =?utf-8?B?enIvck1WR01xRE1mZnhIYWIzRFg5blJtUkU1Y09JeVNDNkdEbmQxWWhEaTBS?=
 =?utf-8?B?REQyZWhuSDE3MjhSSW5CbUpRdE00OE02c3hrYytqK2loU1FiendwbHY0OWxG?=
 =?utf-8?B?SVlpdmpqY21WTHhqMEJnSllzQzNPVkRhSHZacGFGWnRSRHFyNTgwbGhiNHpP?=
 =?utf-8?Q?fn9XkIgUiXu131VM=3D?=
X-Exchange-RoutingPolicyChecked: EOM5sX45nqceETqfpOw83GJ8HRTgYhvDZ3NPU5qiMEA2/LUJaSpG25wtM6kj1O//jjYrgeGYQrt2siqTuhwNEeLwF8yxjMT35asgGtGWm5dTKIbvgX9c+DDPreGYs58dCrZdHa1o97LxQM4wFYZlfxgbj9jWtbp43y+au2gKg/LZcrBE6nf13tCR/6zpsYeC/7Kq6VutNL4vOU3Lhsx+XiExssHZf6mm3HmI/EQi08Yz0YOj488zQXfZRZDPO7PqNNdLJyyydjsk/BK1Ghg0T7qL8YpNfe2iXUkwf0a0mZwCYeyeptuMDkMr3i8qoZ2u+UdX6n3DGFNAqunLBymdKg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 51bcb023-9abf-45f1-6af4-08df5bf473f8
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8208.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 04:15:59.0086 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fmlhoUoz9H+IrxRXXZQbesyY9hBT/2ow8r22s1FcLeGj5GrslxoB7cc5lbMP996HIR/UJajozXFqQQ6w4Vz2zwV9e/qK7iPBfZokEvssrvU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB889816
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

The kms_vrr failure is unrelated: this series only changes the xe VM 
reference counting and BO destroy ordering.

On 15-12-2026 20:32, Patchwork wrote:
> Project List - Patchwork *Patch Details*
> *Series:* 	drm/xe: Fix device teardown from the final VM put (rev2)
> *URL:* 	https://patchwork.freedesktop.org/series/181288/
> *State:* 	failure
> *Details:* 
> https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/index.html
>
>
>   CI Bug Log - changes from
>   xe-6371-2adb902e67553993bad547b974bdb8c868554055_FULL ->
>   xe-pw-181288v2_FULL
>
>
>     Summary
>
> *FAILURE*
>
> Serious unknown changes coming with xe-pw-181288v2_FULL absolutely 
> need to be
> verified manually.
>
> If you think the reported changes have nothing to do with the changes
> introduced in xe-pw-181288v2_FULL, please notify your bug team 
> (I915-ci-infra@lists.freedesktop.org) to allow them
> to document this new failure mode, which will reduce false positives 
> in CI.
>
>
>     Participating hosts (3 -> 3)
>
> No changes in participating hosts
>
>
>     Possible new issues
>
> Here are the unknown changes that may have been introduced in 
> xe-pw-181288v2_FULL:
>
>
>       IGT changes
>
>
>         Possible regressions
>
>   * igt@kms_vrr@seamless-rr-switch-virtual-top-down@pipe-a-edp-1:
>       o shard-ptl: PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6371-2adb902e67553993bad547b974bdb8c868554055/shard-ptl-1/igt@kms_vrr@seamless-rr-switch-virtual-top-down@pipe-a-edp-1.html>
>         -> FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-3/igt@kms_vrr@seamless-rr-switch-virtual-top-down@pipe-a-edp-1.html>
>         +1 other test fail
>
>
>     Known issues
>
> Here are the changes found in xe-pw-181288v2_FULL that come from known 
> issues:
>
>
>       IGT changes
>
>
>         Issues hit
>
>  *
>
>     igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-hflip-async-flip:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-hflip-async-flip.html>
>         (Intel XE#3658
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/3658> /
>         Intel XE#7360
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7360>)
>  *
>
>     igt@kms_big_fb@linear-8bpp-rotate-270:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_big_fb@linear-8bpp-rotate-270.html>
>         (Intel XE#5901
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5901>) +1
>         other test skip
>  *
>
>     igt@kms_big_fb@x-tiled-max-hw-stride-64bpp-rotate-0:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-1/igt@kms_big_fb@x-tiled-max-hw-stride-64bpp-rotate-0.html>
>         (Intel XE#5808
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5808>) +3
>         other tests skip
>  *
>
>     igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-180:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-180.html>
>         (Intel XE#1124
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/1124>) +1
>         other test skip
>  *
>
>     igt@kms_bw@connected-linear-tiling-4-displays-target-3840x2160p:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_bw@connected-linear-tiling-4-displays-target-3840x2160p.html>
>         (Intel XE#8365
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8365>)
>  *
>
>     igt@kms_bw@linear-tiling-4-displays-target-2560x1440p:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-1/igt@kms_bw@linear-tiling-4-displays-target-2560x1440p.html>
>         (Intel XE#367
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/367>)
>  *
>
>     igt@kms_ccs@bad-pixel-format-4-tiled-dg2-mc-ccs:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_ccs@bad-pixel-format-4-tiled-dg2-mc-ccs.html>
>         (Intel XE#2887
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2887>) +1
>         other test skip
>  *
>
>     igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs.html>
>         (Intel XE#5822
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5822>) +4
>         other tests skip
>  *
>
>     igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs@pipe-d-dp-1:
>
>       o shard-bmg: NOTRUN -> INCOMPLETE
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-7/igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs@pipe-d-dp-1.html>
>         (Intel XE#7084
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7084> /
>         Intel XE#8150
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8150>)
>  *
>
>     igt@kms_chamelium_color_pipeline@plane-ctm3x4:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_chamelium_color_pipeline@plane-ctm3x4.html>
>         (Intel XE#7358
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7358>)
>  *
>
>     igt@kms_chamelium_edid@dp-edid-change-during-hibernate:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-1/igt@kms_chamelium_edid@dp-edid-change-during-hibernate.html>
>         (Intel XE#2252
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2252>) +3
>         other tests skip
>  *
>
>     igt@kms_chamelium_hpd@hdmi-hpd-after-hibernate:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_chamelium_hpd@hdmi-hpd-after-hibernate.html>
>         (Intel XE#373
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/373>) +1
>         other test skip
>  *
>
>     igt@kms_color_pipeline@plane-lut1d-lut1d@pipe-b-plane-3:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_color_pipeline@plane-lut1d-lut1d@pipe-b-plane-3.html>
>         (Intel XE#6969
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6969>) +7
>         other tests skip
>  *
>
>     igt@kms_content_protection@dp-mst-type-1:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-3/igt@kms_content_protection@dp-mst-type-1.html>
>         (Intel XE#5832
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5832> /
>         Intel XE#6974
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6974>)
>  *
>
>     igt@kms_content_protection@legacy-hdcp14:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_content_protection@legacy-hdcp14.html>
>         (Intel XE#7642
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7642>)
>  *
>
>     igt@kms_content_protection@uevent-hdcp14@pipe-a-dp-1:
>
>       o shard-bmg: NOTRUN -> FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-7/igt@kms_content_protection@uevent-hdcp14@pipe-a-dp-1.html>
>         (Intel XE#6707
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6707> /
>         Intel XE#7439
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7439>)
>  *
>
>     igt@kms_cursor_crc@cursor-offscreen-64x21:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_cursor_crc@cursor-offscreen-64x21.html>
>         (Intel XE#5900
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5900>) +1
>         other test skip
>  *
>
>     igt@kms_cursor_crc@cursor-onscreen-64x21:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_cursor_crc@cursor-onscreen-64x21.html>
>         (Intel XE#1424
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/1424>)
>  *
>
>     igt@kms_cursor_crc@cursor-suspend@pipe-a-dp-2:
>
>       o shard-bmg: NOTRUN -> DMESG-WARN
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-8/igt@kms_cursor_crc@cursor-suspend@pipe-a-dp-2.html>
>         (Intel XE#9906
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9906>) +8
>         other tests dmesg-warn
>  *
>
>     igt@kms_cursor_legacy@2x-cursor-vs-flip-legacy:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_cursor_legacy@2x-cursor-vs-flip-legacy.html>
>         (Intel XE#309
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/309> /
>         Intel XE#7343
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7343>)
>  *
>
>     igt@kms_cursor_legacy@cursorb-vs-flipa-varying-size:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_cursor_legacy@cursorb-vs-flipa-varying-size.html>
>         (Intel XE#5962
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5962> /
>         Intel XE#7343
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7343>) +1
>         other test skip
>  *
>
>     igt@kms_dp_linktrain_fallback@dsc-fallback:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_dp_linktrain_fallback@dsc-fallback.html>
>         (Intel XE#4331
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/4331> /
>         Intel XE#7227
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7227>)
>  *
>
>     igt@kms_dsc@dsc-with-bpc-formats-bigjoiner:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_dsc@dsc-with-bpc-formats-bigjoiner.html>
>         (Intel XE#8265
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8265>)
>  *
>
>     igt@kms_dsc@dsc-with-output-formats-with-bpc:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_dsc@dsc-with-output-formats-with-bpc.html>
>         (Intel XE#5907
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5907>) +1
>         other test skip
>  *
>
>     igt@kms_flip@2x-plain-flip-ts-check:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_flip@2x-plain-flip-ts-check.html>
>         (Intel XE#2316
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2316>)
>  *
>
>     igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytileccs-upscaling:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-5/igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytileccs-upscaling.html>
>         (Intel XE#7178
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7178> /
>         Intel XE#7351
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7351>)
>  *
>
>     igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-32bpp-xtile-downscaling:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-32bpp-xtile-downscaling.html>
>         (Intel XE#7178
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7178>) +2
>         other tests skip
>  *
>
>     igt@kms_frontbuffer_tracking@drrs-1p-primscrn-shrfb-plflip-blt:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-5/igt@kms_frontbuffer_tracking@drrs-1p-primscrn-shrfb-plflip-blt.html>
>         (Intel XE#2311
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2311>)
>  *
>
>     igt@kms_frontbuffer_tracking@drrs-abgr161616f-draw-mmap-wc:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-3/igt@kms_frontbuffer_tracking@drrs-abgr161616f-draw-mmap-wc.html>
>         (Intel XE#7061
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7061> /
>         Intel XE#7356
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7356>) +2
>         other tests skip
>  *
>
>     igt@kms_frontbuffer_tracking@drrs-slowdraw:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_frontbuffer_tracking@drrs-slowdraw.html>
>         (Intel XE#5800
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5800> /
>         Intel XE#6312
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6312>) +5
>         other tests skip
>  *
>
>     igt@kms_frontbuffer_tracking@drrshdr-1p-primscrn-pri-indfb-draw-blt:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-3/igt@kms_frontbuffer_tracking@drrshdr-1p-primscrn-pri-indfb-draw-blt.html>
>         (Intel XE#6312
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6312>) +4
>         other tests skip
>  *
>
>     igt@kms_frontbuffer_tracking@drrshdr-1p-rte:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_frontbuffer_tracking@drrshdr-1p-rte.html>
>         (Intel XE#6312
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6312>)
>  *
>
>     igt@kms_frontbuffer_tracking@fbc-1p-primscrn-spr-indfb-move:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-5/igt@kms_frontbuffer_tracking@fbc-1p-primscrn-spr-indfb-move.html>
>         (Intel XE#4141
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/4141>)
>  *
>
>     igt@kms_frontbuffer_tracking@fbc-abgr161616f-draw-mmap-wc:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_frontbuffer_tracking@fbc-abgr161616f-draw-mmap-wc.html>
>         (Intel XE#7061
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7061> /
>         Intel XE#7356
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7356>) +1
>         other test skip
>  *
>
>     igt@kms_frontbuffer_tracking@fbcdrrs-1p-primscrn-indfb-pgflip-blt:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_frontbuffer_tracking@fbcdrrs-1p-primscrn-indfb-pgflip-blt.html>
>         (Intel XE#6312
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6312> /
>         Intel XE#651
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/651>) +1
>         other test skip
>  *
>
>     igt@kms_frontbuffer_tracking@fbcdrrs-2p-scndscrn-spr-indfb-draw-mmap-wc:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_frontbuffer_tracking@fbcdrrs-2p-scndscrn-spr-indfb-draw-mmap-wc.html>
>         (Intel XE#5812
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5812>)
>         +21 other tests skip
>  *
>
>     igt@kms_frontbuffer_tracking@fbcdrrs-2p-scndscrn-spr-indfb-onoff:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_frontbuffer_tracking@fbcdrrs-2p-scndscrn-spr-indfb-onoff.html>
>         (Intel XE#656
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/656> /
>         Intel XE#7905
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7905>) +2
>         other tests skip
>  *
>
>     igt@kms_frontbuffer_tracking@fbcdrrshdr-tiling-y:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-3/igt@kms_frontbuffer_tracking@fbcdrrshdr-tiling-y.html>
>         (Intel XE#7399
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7399>)
>  *
>
>     igt@kms_frontbuffer_tracking@fbchdr-abgr161616f-draw-blt:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-3/igt@kms_frontbuffer_tracking@fbchdr-abgr161616f-draw-blt.html>
>         (Intel XE#7061
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7061>) +1
>         other test skip
>  *
>
>     igt@kms_frontbuffer_tracking@fbchdr-tiling-4:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_frontbuffer_tracking@fbchdr-tiling-4.html>
>         (Intel XE#7865
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7865>) +7
>         other tests skip
>  *
>
>     igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-scndscrn-cur-indfb-draw-mmap-wc:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-scndscrn-cur-indfb-draw-mmap-wc.html>
>         (Intel XE#7905
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7905>) +1
>         other test skip
>  *
>
>     igt@kms_frontbuffer_tracking@fbcpsrhdr-indfb-scaledprimary:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_frontbuffer_tracking@fbcpsrhdr-indfb-scaledprimary.html>
>         (Intel XE#7865
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7865>) +5
>         other tests skip
>  *
>
>     igt@kms_frontbuffer_tracking@hdr-argb161616f-draw-mmap-wc:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@kms_frontbuffer_tracking@hdr-argb161616f-draw-mmap-wc.html>
>         (Intel XE#7061
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7061>)
>  *
>
>     igt@kms_pipe_stress@stress-xrgb8888-yftiled:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-5/igt@kms_pipe_stress@stress-xrgb8888-yftiled.html>
>         (Intel XE#6912
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6912> /
>         Intel XE#7375
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7375>)
>  *
>
>     igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-3/igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier.html>
>         (Intel XE#7283
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7283>) +1
>         other test skip
>  *
>
>     igt@kms_plane_lowres@tiling-4:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-3/igt@kms_plane_lowres@tiling-4.html>
>         (Intel XE#5844
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5844>) +4
>         other tests skip
>  *
>
>     igt@kms_plane_multiple@tiling-y:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_plane_multiple@tiling-y.html>
>         (Intel XE#5020
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5020>)
>  *
>
>     igt@kms_pm_lpsp@kms-lpsp:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-5/igt@kms_pm_lpsp@kms-lpsp.html>
>         (Intel XE#2499
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2499>)
>  *
>
>     igt@kms_psr2_sf@fbc-pr-overlay-primary-update-sf-dmg-area:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-3/igt@kms_psr2_sf@fbc-pr-overlay-primary-update-sf-dmg-area.html>
>         (Intel XE#7304
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7304>) +1
>         other test skip
>  *
>
>     igt@kms_psr2_su@page_flip-xrgb8888:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_psr2_su@page_flip-xrgb8888.html>
>         (Intel XE#7413
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7413>)
>  *
>
>     igt@kms_rotation_crc@primary-y-tiled-reflect-x-180:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@kms_rotation_crc@primary-y-tiled-reflect-x-180.html>
>         (Intel XE#5813
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5813>)
>  *
>
>     igt@xe_cw_post_sync@walker-post-sync:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@xe_cw_post_sync@walker-post-sync.html>
>         (Intel XE#8608
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8608>)
>  *
>
>     igt@xe_evict@evict-cm-threads-small-multi-vm:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-1/igt@xe_evict@evict-cm-threads-small-multi-vm.html>
>         (Intel XE#5764
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5764>) +3
>         other tests skip
>  *
>
>     igt@xe_exec_balancer@no-exec-cm-parallel-userptr-rebind:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-1/igt@xe_exec_balancer@no-exec-cm-parallel-userptr-rebind.html>
>         (Intel XE#7482
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7482>) +6
>         other tests skip
>  *
>
>     igt@xe_exec_balancer@twice-virtual-basic:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@xe_exec_balancer@twice-virtual-basic.html>
>         (Intel XE#7482
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7482>) +2
>         other tests skip
>  *
>
>     igt@xe_exec_basic@multigpu-no-exec-null-defer-mmap:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@xe_exec_basic@multigpu-no-exec-null-defer-mmap.html>
>         (Intel XE#1392
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/1392>) +1
>         other test skip
>  *
>
>     igt@xe_exec_basic@multigpu-once-basic-defer-bind:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-3/igt@xe_exec_basic@multigpu-once-basic-defer-bind.html>
>         (Intel XE#5575
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5575> /
>         Intel XE#7484
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7484>) +4
>         other tests skip
>  *
>
>     igt@xe_exec_fault_mode@many-multi-queue-userptr-rebind:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@xe_exec_fault_mode@many-multi-queue-userptr-rebind.html>
>         (Intel XE#8374
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8374>) +5
>         other tests skip
>  *
>
>     igt@xe_exec_fault_mode@once-multi-queue-userptr-prefetch:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@xe_exec_fault_mode@once-multi-queue-userptr-prefetch.html>
>         (Intel XE#8374
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8374>)
>  *
>
>     igt@xe_exec_fault_mode@twice-multi-queue-invalid-fault:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-5/igt@xe_exec_fault_mode@twice-multi-queue-invalid-fault.html>
>         (Intel XE#8374
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8374>)
>  *
>
>     igt@xe_exec_multi_queue@few-execs-basic-smem:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@xe_exec_multi_queue@few-execs-basic-smem.html>
>         (Intel XE#8364
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364>) +2
>         other tests skip
>  *
>
>     igt@xe_exec_multi_queue@one-queue-basic:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-3/igt@xe_exec_multi_queue@one-queue-basic.html>
>         (Intel XE#8364
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364>) +9
>         other tests skip
>  *
>
>     igt@xe_exec_multi_queue@one-queue-preempt-mode-fault-basic:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-5/igt@xe_exec_multi_queue@one-queue-preempt-mode-fault-basic.html>
>         (Intel XE#8364
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364>)
>  *
>
>     igt@xe_exec_reset@cm-multi-queue-cat-error:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-3/igt@xe_exec_reset@cm-multi-queue-cat-error.html>
>         (Intel XE#8369
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8369>) +1
>         other test skip
>  *
>
>     igt@xe_exec_sip@oob-exception-thread-enabled-nosip@drm_xe_engine_class_compute0:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@xe_exec_sip@oob-exception-thread-enabled-nosip@drm_xe_engine_class_compute0.html>
>         (Intel XE#9966
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9966>) +1
>         other test skip
>  *
>
>     igt@xe_exec_sip@oob-exception-thread-enabled-nosip@drm_xe_engine_class_render0:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@xe_exec_sip@oob-exception-thread-enabled-nosip@drm_xe_engine_class_render0.html>
>         (Intel XE#9956
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9956>)
>  *
>
>     igt@xe_exec_threads@threads-multi-queue-cm-shared-vm-userptr-invalidate:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@xe_exec_threads@threads-multi-queue-cm-shared-vm-userptr-invalidate.html>
>         (Intel XE#8378
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8378>)
>  *
>
>     igt@xe_exec_threads@threads-multi-queue-hang-fd-userptr-invalidate-race:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@xe_exec_threads@threads-multi-queue-hang-fd-userptr-invalidate-race.html>
>         (Intel XE#8378
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8378>)
>  *
>
>     igt@xe_mmap@pci-membarrier-bad-object:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-3/igt@xe_mmap@pci-membarrier-bad-object.html>
>         (Intel XE#5100
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5100> /
>         Intel XE#7408
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7408>)
>  *
>
>     igt@xe_multigpu_svm@mgpu-coherency-conflict:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@xe_multigpu_svm@mgpu-coherency-conflict.html>
>         (Intel XE#6964
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6964>)
>  *
>
>     igt@xe_multigpu_svm@mgpu-pagefault-basic:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@xe_multigpu_svm@mgpu-pagefault-basic.html>
>         (Intel XE#6964
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6964>)
>  *
>
>     igt@xe_page_reclaim@binds-large-split:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@xe_page_reclaim@binds-large-split.html>
>         (Intel XE#7793
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7793>)
>  *
>
>     igt@xe_pm@s4-vm-bind-unbind-all:
>
>       o shard-ptl: PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6371-2adb902e67553993bad547b974bdb8c868554055/shard-ptl-4/igt@xe_pm@s4-vm-bind-unbind-all.html>
>         -> ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-4/igt@xe_pm@s4-vm-bind-unbind-all.html>
>         (Intel XE#9362
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9362>) +1
>         other test abort
>  *
>
>     igt@xe_pxp@pxp-stale-bo-exec-post-rpm:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-5/igt@xe_pxp@pxp-stale-bo-exec-post-rpm.html>
>         (Intel XE#4733
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/4733> /
>         Intel XE#7417
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7417>)
>  *
>
>     igt@xe_query@multigpu-query-uc-fw-version-huc:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@xe_query@multigpu-query-uc-fw-version-huc.html>
>         (Intel XE#6019
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6019>)
>  *
>
>     igt@xe_sriov_vram@vf-access-provisioned:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-5/igt@xe_sriov_vram@vf-access-provisioned.html>
>         (Intel XE#6376
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6376> /
>         Intel XE#7422
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7422>) +1
>         other test skip
>
>
>         Possible fixes
>
>  *
>
>     igt@kms_vrr@flip-dpms@pipe-a-edp-1:
>
>       o shard-ptl: FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6371-2adb902e67553993bad547b974bdb8c868554055/shard-ptl-1/igt@kms_vrr@flip-dpms@pipe-a-edp-1.html>
>         (Intel XE#4227
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/4227> /
>         Intel XE#7397
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7397>) ->
>         PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-1/igt@kms_vrr@flip-dpms@pipe-a-edp-1.html>
>         +3 other tests pass
>  *
>
>     igt@xe_pm@s4-basic-exec:
>
>       o shard-ptl: ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6371-2adb902e67553993bad547b974bdb8c868554055/shard-ptl-1/igt@xe_pm@s4-basic-exec.html>
>         (Intel XE#9362
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9362>) ->
>         PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-ptl-1/igt@xe_pm@s4-basic-exec.html>
>         +2 other tests pass
>  *
>
>     igt@xe_pm@s4-exec-after:
>
>       o shard-lnl: ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6371-2adb902e67553993bad547b974bdb8c868554055/shard-lnl-2/igt@xe_pm@s4-exec-after.html>
>         (Intel XE#9362
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9362>) ->
>         PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-4/igt@xe_pm@s4-exec-after.html>
>  *
>
>     igt@xe_pm@s4-mocs:
>
>       o shard-lnl: DMESG-WARN
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6371-2adb902e67553993bad547b974bdb8c868554055/shard-lnl-8/igt@xe_pm@s4-mocs.html>
>         (Intel XE#7727
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7727>) ->
>         PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-lnl-5/igt@xe_pm@s4-mocs.html>
>
>
>         Warnings
>
>  *
>
>     igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs@pipe-c-hdmi-a-3:
>
>       o shard-bmg: INCOMPLETE
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6371-2adb902e67553993bad547b974bdb8c868554055/shard-bmg-5/igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs@pipe-c-hdmi-a-3.html>
>         (Intel XE#7084
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7084> /
>         Intel XE#8150
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8150>) ->
>         DMESG-WARN
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-7/igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs@pipe-c-hdmi-a-3.html>
>         (Intel XE#9906
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9906>)
>  *
>
>     igt@kms_tiled_display@basic-test-pattern-with-chamelium:
>
>       o shard-bmg: SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6371-2adb902e67553993bad547b974bdb8c868554055/shard-bmg-6/igt@kms_tiled_display@basic-test-pattern-with-chamelium.html>
>         (Intel XE#2426
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2426> /
>         Intel XE#5848
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5848>) ->
>         SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-5/igt@kms_tiled_display@basic-test-pattern-with-chamelium.html>
>         (Intel XE#2509
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2509> /
>         Intel XE#7437
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7437>)
>  *
>
>     igt@xe_pm_residency@gt-c6-freeze@gt0:
>
>       o shard-bmg: DMESG-WARN
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6371-2adb902e67553993bad547b974bdb8c868554055/shard-bmg-5/igt@xe_pm_residency@gt-c6-freeze@gt0.html>
>         (Intel XE#9906
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9906>) ->
>         DMESG-FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-7/igt@xe_pm_residency@gt-c6-freeze@gt0.html>
>         (Intel XE#9906
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9906>) +1
>         other test dmesg-fail
>  *
>
>     igt@xe_survivability@runtime-survivability:
>
>       o shard-bmg: DMESG-WARN
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6371-2adb902e67553993bad547b974bdb8c868554055/shard-bmg-6/igt@xe_survivability@runtime-survivability.html>
>         (Intel XE#9762
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9762>) ->
>         DMESG-WARN
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181288v2/shard-bmg-5/igt@xe_survivability@runtime-survivability.html>
>         (Intel XE#9365
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9365>)
>
>
>     Build changes
>
>   * Linux: xe-6371-2adb902e67553993bad547b974bdb8c868554055 ->
>     xe-pw-181288v2
>
> IGT_9244: 9244
> xe-6371-2adb902e67553993bad547b974bdb8c868554055: 
> 2adb902e67553993bad547b974bdb8c868554055
> xe-pw-181288v2: 181288v2
>
