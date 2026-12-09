Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB0D606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 17:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kIwv6Jg7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1F1710EC47;
	Wed,  9 Dec 2026 17:48:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38BA410EC3D
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 17:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796838500; x=1828374500;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=q/TPr8HlGDiKmaxQp74AMy1XJZLki74qIhDZpTV70eU=;
 b=kIwv6Jg7auIN4oFQoJXk5Agzp3eaB3H0URs2WNKpQb2XQqGCN8q2nIQ/
 AOYi6c9dtn+pFv1zG55Mhhxz9OS7r1s7Zdr17fI2U+QJaYPmksPbTeVJY
 OANp8hAowynDzBcITmkzLIX5REaIR/zjIH3660RAYieyN/GTjhFcYOsHL
 g1DU3EAi1uOLrhPK5XKD34OKulc4EhMtiu7tlglnLvniM11EDistdCOKJ
 57TLWaF26yOqgqMzQU4Q7HW4q0iWzlH14lThW+M7+Gb8O7K55pd9fA5Fo
 iyzHaRPxk3CFZn7/5STo4zijnwrKE9Q7iIW5c6v6AaY0EsNh0YN6bZ4/U A==;
X-CSE-ConnectionGUID: NfNWSbjWQMODy0n5BXSBVQ==
X-CSE-MsgGUID: QrX1n9xDSUmibhd094/HRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="325407"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="325407"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:48:15 -0800
X-CSE-ConnectionGUID: HDxFd2PSR6i+ANaw7NNPIg==
X-CSE-MsgGUID: 8IHkEJY/ThGgBpSfryhrCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15495418"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:48:15 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 09:48:15 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 09:48:15 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.23) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 09:48:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R0fdKlYdgqjKiT6HCiw8jEHn2Uo3pmUPCJXi3dXW1OCAARXht+cXnb+np98y3xTX+Z7h4Y4gkLKbe5Qt9lPlgVh7k8GkX8/Es6zyOeWvd4Uxd/Yr0Fz2YWoAO0y5EdyaNImpL8qJSJNX4CFTEWNMfnn0/yefLb+Xuw7Mf4uoOKcO3YcxTMgZ/zNnJUo9pd6j3uYrxhKCokITeo32N64unfitKjXQljxfTSRfxsEDYx8LGmnTJUrb18ndKP72/Z68UNom/FMxLseDpPZLLHuRLe3Vxa1B3LrxufsU3aP3R7YR+lZoOGBYW1sJ76h9ZpRHa9dMLbvZyx6DFDWNTQsvnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uwBTZ1lCRAo5JRsUJ4doMTYLxWlvXuFLqA6DrHvQ/l8=;
 b=THg4ql2ASWwPKXqdWLpd6tGa8udQCvg8TxhvP3v+yc/0/qbys2twg4IPbuQCcJWsP68hRIcaSfriucazDDLuFDSVmnSJeObXENJakqmkXLZsS8Kocb19+ZtREMSQjSLmEGKQuQxXLnwWyWJC+y6tfc9YNVPbxJCd+FxwcuH0eNo4bmZ4NVkQEYJhmKLtlDNPl50FuZJ0Yb8WQyilx7ZBs+FfORM50Z1t72aQqptbSghJdfgnMa3Q8rF7OtmClcMMbGoPJpqtzgj6tgVoqv0ruZ5BzoO0tUYudFCwALxEshfrJnt9Al23YSJ9WW4DanhOkC52zmcn5DLHk5/zPQgV5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by CH3PR11MB7844.namprd11.prod.outlook.com
 (2603:10b6:610:12a::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 17:48:10 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 17:48:10 +0000
Message-ID: <cc6af85c-d36c-4664-9c55-2084d0ac14b0@intel.com>
Date: Wed, 9 Dec 2026 23:18:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 14/15] drm/xe/pcode: Read the pcode version as defined in
 the PMT telemetry
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <michael.j.ruhl@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-31-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261203201003.2301159-31-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0302.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21e::19) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|CH3PR11MB7844:EE_
X-MS-Office365-Filtering-Correlation-Id: 78d4a8d0-98b2-4acd-0970-08df561c970e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|56012099006|261026140227099003|261022075727099003|261021121427099003|261022113327099003|261028144727099003|261022105027099003|261022115727099003|10067099003|261026121527099003|261021130227099003|261021135927099003|261026135527099003|261021133027099003|261026130827099003|261021123027099003|261102123227099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: ePQ6fr8FJJWbJnKzN3HHJ+zbLw5r7kSJDzAH9LYv4CTLKMlywecl2mFrA5B6srvN2boiB3hqITZ/C1QR6jFw12XgoE8OlAspxl+uJPmDVfCQwveHIvaSQeb6AU66yYGaO30O2p2SOSUr4LJvlLuffsB961e+qsU2DooMJI8bdL0VNXrahrBfn36fYHcMc4O+YJTQa4bfmZWFwTu7llc5XzFx9xBeaRy65LK6vimFj4kOBTZpqdwl+pKzvxwyP5fCcCH1H56+mXwQ56fnR8pdNru+rM1rbZpq1+9hoynAjaC2EQkQMgsL8oNqi263SAC9C7kUNqAW7Cb5JDtrXs36v7pbMFcRsmjAWM9HyqYu2h+T6JGFdI3tZwjQA/cJ1njFU6eUjeNuOcazWp2S8/SUUso8n0KKY9/YAbqJ6WFdnzDmSNlpVZS2QAthJFIWWUQC4e8aNo+qe4ertoFfNg8GYxZnwT2pPnCdcfB/jj3ffNn+b4zub4HE9XYvBHGtt4OcxkHXRtldjzM/zol5y+xbS1GFcp/J+/CowEQFMPh+3zKe3FGTovp14CCMrNqYx43w/+wbQEFZ5MkhomQXA93YNrQqAhOgjMKIiKtFXGY1A+ngxzNsEV2JKS8Ia5RD9ZWAAx3Tmk3UaYEqFdYUr38VNxS9YrOiPk9PsaS4AaBIi/Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(56012099006)(261026140227099003)(261022075727099003)(261021121427099003)(261022113327099003)(261028144727099003)(261022105027099003)(261022115727099003)(10067099003)(261026121527099003)(261021130227099003)(261021135927099003)(261026135527099003)(261021133027099003)(261026130827099003)(261021123027099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZGdsQ1ZhOHFMQ0FUMGVHVGQ5dW9xM3ZXZW56ZzJQTlhmcHI1VkQxVjRtZDBK?=
 =?utf-8?B?cXBkYjlNMzN4VUV1dzl3THdSV1hVVDZxRE9iN0E3U3lQUVFyZ2h4MzI2KzQ4?=
 =?utf-8?B?UlF1bmFBdGg1azRpZS8vS1o1eHJka2czL3JKczNlcXV2RDVtYXhnOFFJMEpj?=
 =?utf-8?B?a0ZVanBtTlhsNW1EUXdVNUlIVWc1RzJzSGJpN1hiTHpHcGtGNnpBRjYwcU9T?=
 =?utf-8?B?MGpOSWFDL1ltRWNHcUExR1ZpdFo5MjQyNHBJUThqV01Dd0JpVVJFY002R2lY?=
 =?utf-8?B?L2M0bGdkM0tvVU5xK3NvUnBiYkVmNTFDRnRvVVpIcmh6Y3UwVlNwdHV3SWY2?=
 =?utf-8?B?T1hxbm5kYVY0NHZsSkhjY1hMVXVmVkp5cnZwZDJqRHh4U00yN1FpTldUOThR?=
 =?utf-8?B?blRRNnFSc1FzU0VBdUU2NHNpejVwTnZSckxLNW1vZ3piTllYUlk1WGF5OW1S?=
 =?utf-8?B?OWpraHlPYytRN3kxQXduNW1pZTRIY3h3cTdtMGtaOWJJbDJBTWY5U3luaVVt?=
 =?utf-8?B?bjFscHJjMG1YdmFGMzBsclB6cENaeTE0ekw0UWxSZ0V6Qm9oRUtrcTN3M08v?=
 =?utf-8?B?UE1GS0ZTWnorN1YwbGZScEhUUXpQb2NoY1ZpdlNuSVZYMTJ0aFc2ajNqQloz?=
 =?utf-8?B?RU9GVHZ2S2srTzdGYVBGS1ViZGtmZmwzVjdoRW1VSkx0T1JPU25MT0hHeVc4?=
 =?utf-8?B?OGoxdmc4RXJwWEs4VWJFZExyUCtybjRVL25WQ1ZqdFczZmMvbnE3TjliMlFV?=
 =?utf-8?B?bC9sdHhOc1QyYlkwY21DVXdGTm9rd3ZVZnpFWWI1OGxLUVJCVjI5TGhMQnFY?=
 =?utf-8?B?RW5Vdi90aWpYV0wwbmhLRWJQOUJmamRMcnhQN2tJZFVuQ0xQS2piclBmd1FP?=
 =?utf-8?B?MDJHTnNodjhQT3R2ZjBzT2hCbExzSFRoYnE2MWYxdXR6YmdZZ0lFZThiWXR1?=
 =?utf-8?B?MFpZTFN0cXBPWHJuTWgyWU5MZ3lYcmRMNFc4NWJteTh6ZHZCUXQ2b2ZLVVZ4?=
 =?utf-8?B?M2ZwL1Q4aXBHYS9leXo5eFpGTityVGhxT3FiNXJvSGcwa1VicTcwUWJtNlhn?=
 =?utf-8?B?Nm1TR1ZndEdNcWhmTllFRzVRQm1TemZzNGZXVVVTMzVPYTNBeW1PMVpoemNQ?=
 =?utf-8?B?bG96V3JYdjgyclFyRmI3bGp3aUNxMHM3YjRIUDZLNmJ5aS91SytiZFJ0Q2VH?=
 =?utf-8?B?dVdUaWVjcTlERnZESGQwM1c1SjFGdXJZUUlIeFhwbllUZ0FNV3VQeWUxN3lw?=
 =?utf-8?B?Mis1RjM1NEQ1V3pYMkhMYW9GTjB2djM2SkhkVU82Q29aWFhrNXo1T0FUVjdu?=
 =?utf-8?B?cE1OODBwdUpqejZ4bTRZVXlETHN0NlFoenF2emhxcmtWdGsxVzJuby96WG1K?=
 =?utf-8?B?RzRON2FybEVyNGVKTFQ0K0ZIYTNabGxja24vSE84aHlrVlFSdWN6cG5kMVk0?=
 =?utf-8?B?dlMvNnBsQTN3L1QzdEtPMFBrajkzd1kwR0RQby9zbG5EMkxQZXNid1Qzcnlq?=
 =?utf-8?B?VCtDSm1WbWpJUUhYY1ovV2wvUUFqK0E2eEc0cnZuTExBWm9SM1Y5QjZJbUlT?=
 =?utf-8?B?cTBuMVZ6SXVhemZlaUNaaVIvSm5QZWo3eGF6bzFjUnRGWUVWbDdXbUhmanE4?=
 =?utf-8?B?YXFBVTl0UmNQb1doZ3hUOExjMXN0SGFnWWh1Z1NZOXFaY2drWVd2TUQ0UFg2?=
 =?utf-8?B?aE4yU1hQKzU3dGN1bFBYc1Z5bEdtdk9qZC9LbnQ3QzZqUE5jR1Z4QVRCK1Ex?=
 =?utf-8?B?WC9MeUJvSlFqWEx6My8weHJsSkZUTWVXY3dQYlo1WDgzRTlTQlhOaHE3Wnp6?=
 =?utf-8?B?T0hGRzQxZHF6T0NmKzBtbVFLMUM4SitCQncwemR1VWVnamxnUlgyUVVENSta?=
 =?utf-8?B?bTFOWkZxbWVRRmFDTkx6Z1k3emlmcERrckVWZ2hoRFRkUXFEQ1NUeTZiYzVJ?=
 =?utf-8?B?bXFHQTVXZ0pFYnlBMExFK0pRQXhTUkY0aTh0QW1pSFBmNzFnQXBmWVZGZm9S?=
 =?utf-8?B?L3VzWVdMYzByejZUaEpucUVDM2JYa2ZuMmJ0WUJJWS81aTlzamtrVW44VG5p?=
 =?utf-8?B?RmVXWTEwdlE1Z00vS08zSzVRZUt2NHJCbC9UK2ZIbzJKbHpKM3hmdmtwL0k1?=
 =?utf-8?B?NklFcHVIRTVaZ3kzQjJsYVRuMzVRK0l2QmdnMnJuV0VXdEFNd0ZmZExPWU9i?=
 =?utf-8?B?eDRkeE53M2l1Um1GRzUyZ1NSNFE1YmpKTWVxN09KdFV0WVZLRzZWcExzUmM0?=
 =?utf-8?B?bXdnZ3gzWTB2NEMzMlRvOUpBSWxBNVZZc0RKZ0xXNUFjczV1ekp5TXRORXg5?=
 =?utf-8?B?WlNKekxkVVdTWS9tU2NHYndlcDhIR1l5azZmUzdSdmxFM3g4aEpydz09?=
X-Exchange-RoutingPolicyChecked: jPSh8PD8zIrSgj9FP4F4vPQWkN9F8JOl8qFACzGN+lYJhWML77xMahnPmcYiGgfWDg4mPxvsQ+SlHKs3427SRBxWPBvUmWOx/Y1CI1xNUxxQl8TaTMm7pLnLrpEOsIWMEn83VJ/dBZBKVg3vJzk3kX2Z5/7ZyflG7IWbyfEV/qc2ymQ95Oqyd4aRBgcfGfST0u3h7YwNkzZNmAz3Mnl0j5l6YQHmx/0Yuee8E6TpUhW5GqV4YN9t9vjMGQ32HaDIhEOEgoQsb5XeX+NFdgVh0LzVR1Naug+1yG3JcSpnqLYP7Opa46WF2IFT03L2wEXLJkmSyuliPwrKBX7n6ZygnQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 78d4a8d0-98b2-4acd-0970-08df561c970e
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:48:10.6214 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mF/TlIhwoPWDo5rjbo5fQzMnE34BgwmUOCkkuhLI9CvTS+hIULkGHuNMcRzcxcO68IT97whq/zuyCeNY8yb+dw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7844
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 04-12-2026 01:40, Rodrigo Vivi wrote:
> The pcode version is read by copying its whole SampleGroup into struct
> xe_pcode_version, which takes bits 31:16 as the major version. In the PMT
> telemetry, those bits have PLATFORM_VERSION and STEPPING_VERSION, and only
> bits 31:24 are MAJOR_VERSION.
>
> Read the MINOR_VERSION, MAJOR_VERSION and ENGINEERING_VERSION samples
> instead.
>
> Behavior change: the major version in debugfs pcode_info and in the pcode
> version debug message is now MAJOR_VERSION, like 1 where it showed 273,
> 0x111, with PLATFORM_VERSION and STEPPING_VERSION 1. The minor and
> engineering versions do not change.
Previous pversion of pcode_info was aligned with GfxFwInfo output.
Do you want to retain that or we can retain both ?
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_pcode.c | 15 ++++++++++-----
>   drivers/gpu/drm/xe/xe_vsec.c  | 20 ++++++++++++--------
>   drivers/gpu/drm/xe/xe_vsec.h  |  8 ++++++--
>   3 files changed, 28 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
> index 58f9044ab1e8..29d0ba3232ba 100644
> --- a/drivers/gpu/drm/xe/xe_pcode.c
> +++ b/drivers/gpu/drm/xe/xe_pcode.c
> @@ -413,19 +413,24 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO); /* See xe_pci_probe */
>    */
>   int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *version)
>   {
> -	u64 val;
> +	u64 minor, major, engg;
>   	int ret;
>   
> -	BUILD_BUG_ON(sizeof(*version) != sizeof(val));
> -
>   	guard(xe_pm_runtime)(xe);
>   
> -	ret = xe_pmt_read_sample(xe, XE_PMT_PUNIT_VERSION, &val);
> +	ret = xe_pmt_read_sample(xe, XE_PMT_MINOR_VERSION, &minor);
> +	if (!ret)
> +		ret = xe_pmt_read_sample(xe, XE_PMT_MAJOR_VERSION, &major);
> +	if (!ret)
> +		ret = xe_pmt_read_sample(xe, XE_PMT_ENGINEERING_VERSION, &engg);
>   	if (ret) {
>   		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n", ERR_PTR(ret));
>   		return ret;
>   	}
> -	memcpy(version, &val, sizeof(*version));
> +
> +	version->minor = minor;
> +	version->major = major;
> +	version->engg = engg;
>   	xe_dbg(xe, "pcode version major %u minor %u engg %u\n", version->major,
>   	       version->minor, version->engg);
>   	return 0;
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 6db8733bef83..485cdc625517 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -791,8 +791,9 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
>   	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
> -	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
> -	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> +	[XE_PMT_MINOR_VERSION]			= XE_PMT_SAMPLE(20, 16, 0, 15),
> +	[XE_PMT_MAJOR_VERSION]			= XE_PMT_SAMPLE(20, 8, 24, 31),
> +	[XE_PMT_ENGINEERING_VERSION]		= XE_PMT_SAMPLE(20, 32, 32, 63),
>   	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
>   	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
>   	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> @@ -810,8 +811,9 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
>   	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
> -	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
> -	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> +	[XE_PMT_MINOR_VERSION]			= XE_PMT_SAMPLE(20, 16, 0, 15),
> +	[XE_PMT_MAJOR_VERSION]			= XE_PMT_SAMPLE(20, 8, 24, 31),
> +	[XE_PMT_ENGINEERING_VERSION]		= XE_PMT_SAMPLE(20, 32, 32, 63),
>   	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
>   	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
>   	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> @@ -829,8 +831,9 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
>   	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
> -	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
> -	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> +	[XE_PMT_MINOR_VERSION]			= XE_PMT_SAMPLE(20, 16, 0, 15),
> +	[XE_PMT_MAJOR_VERSION]			= XE_PMT_SAMPLE(20, 8, 24, 31),
> +	[XE_PMT_ENGINEERING_VERSION]		= XE_PMT_SAMPLE(20, 32, 32, 63),
>   	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
>   	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
>   	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> @@ -844,8 +847,9 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
>   
>   /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
>   static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
> -	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
> -	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> +	[XE_PMT_MINOR_VERSION]			= XE_PMT_SAMPLE(20, 16, 0, 15),
> +	[XE_PMT_MAJOR_VERSION]			= XE_PMT_SAMPLE(20, 8, 24, 31),
> +	[XE_PMT_ENGINEERING_VERSION]		= XE_PMT_SAMPLE(20, 32, 32, 63),
>   	/* The BMG offsets, not the ones of this revision */
>   	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
>   	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index dea53a646bfd..f761f3a37eb3 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -16,7 +16,9 @@ struct xe_device;
>    * @XE_PMT_FAN1_PWM: PWM of fan 1
>    * @XE_PMT_FAN2_PWM: PWM of fan 2
>    * @XE_PMT_FAN3_PWM: PWM of fan 3
> - * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
> + * @XE_PMT_MINOR_VERSION: PUNIT firmware minor version
> + * @XE_PMT_MAJOR_VERSION: PUNIT firmware major version
> + * @XE_PMT_ENGINEERING_VERSION: PUNIT firmware engineering version
>    * @XE_PMT_G2_RESIDENCY: package G2 residency
>    * @XE_PMT_G6_RESIDENCY: package G6 residency
>    * @XE_PMT_G7_RESIDENCY: package G7 residency
> @@ -38,7 +40,9 @@ enum xe_pmt_sample {
>   	XE_PMT_FAN1_PWM,
>   	XE_PMT_FAN2_PWM,
>   	XE_PMT_FAN3_PWM,
> -	XE_PMT_PUNIT_VERSION,
> +	XE_PMT_MINOR_VERSION,
> +	XE_PMT_MAJOR_VERSION,
> +	XE_PMT_ENGINEERING_VERSION,
>   	XE_PMT_G2_RESIDENCY,
>   	XE_PMT_G6_RESIDENCY,
>   	XE_PMT_G7_RESIDENCY,
