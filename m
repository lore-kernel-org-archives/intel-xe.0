Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127CE606A336
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 14:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hI4cjdQ/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D047A10F6B5;
	Mon, 21 Dec 2026 14:27:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3098D10F6B4
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 14:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797863219; x=1829399219;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=c0H7fkeYa9boPtJ8pJ4GlqMwC6XJSANWvCDLUFRbOxw=;
 b=hI4cjdQ/8Meu1RcP3NDGRUwiu9pPFT2AcEymnvGgCri46KeZAQbacPM4
 4MBiOQf/oPD7IcB6zSDByHdJI1ELQgnJJiAIFkxUdb3ao+1d8ODkpWC0q
 +g+DApt4QE37a1Jwp0W95W5WIwnuGDCfKnlndgKswBnuInzk7jlmiF+Vb
 D9v2yLW0hgxqhfDMItc7FOqto9GjGfZKcvco5X+S5HiORc0NbZGf29lVQ
 azXEAwdkRbAhPEcj3IU1HEbK7TV+FyKQXJZS/0GvWe1N6ayGDygVRg3UB
 3egTlZFah5QOm11PGDM1rEhn1oeEr5KmD6hIImsSFZdDNYfos/fAsc+bu Q==;
X-CSE-ConnectionGUID: GZoCEwfxSMahjNb18L6Oag==
X-CSE-MsgGUID: vnlg3gu/SwGdSvz8pNel/A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7015837"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7015837"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:26:58 -0800
X-CSE-ConnectionGUID: jqAHHNCvRFm4ZTW/tO3qRA==
X-CSE-MsgGUID: 6dlGOHtGTEyoQ0boJLjWFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="20401480"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:26:59 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:26:58 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:26:58 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.21) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:26:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U/OJGqE2Cl+L7IMWp1Q65EdhFDxM4p/7swS1FwFaYh6uU8fxP55b85V+rE55W6HfN4GRMCXnn3H/Lru5xyN9LpgE6Ask1Dv++Jcp/Om6fPATkFQfeQzB4YXUINOWocPAk9sGPXAj4mkQ2PNpx+UYKKVMadvGOkjSIuHMqhgqipSEDHiDCtx7ixvzhyt6lQZLtybMPMuLC5rCtgKAGE02DnyhcOy01PAdEtGPRxGCrUQbehvRgskiIswKqGkWP1rBKuIGDYMj/9ZxrPZTKG1LkIor7UNbidJX9GZEQagrJN/He7lWetb2p23zZdfQBteht6BcgI1pSvxcZUVuiMP7Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c0H7fkeYa9boPtJ8pJ4GlqMwC6XJSANWvCDLUFRbOxw=;
 b=I8k2S9YY+WkkaDc3NjPSI48PE3uJnHbZqGa/afuYuHN1mfouY4IV3/g59fz4JkllbtXNeJciaxYluK9gbLcj+8s+rvUot7rRW4sY282HW9mSjbMkzVMgmX7JLOh4/vIM86xBcpa+OTlZ9ut/NAdIcJ/jDng61BR2MtKOd+09YIhUX1YjK9Da/o2lJnkvejJKYTQKgQrNGN3TygXVSpacgAqy2/zi4KHeF946pMZYUTp7GEZGkbimUYepu/ELMihkxo7LYTLQESLqvWAEFWKtzyqm8SIhpEmAvL19S0TUKTjeP7p94aMZz8RBsFDnlqzWQwzCL3m6d40oBFkFfTE1kA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 PH0PR11MB4952.namprd11.prod.outlook.com (2603:10b6:510:40::15) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Mon, 21 Dec 2026 14:26:50 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:26:49 +0000
Message-ID: <bf0e2a54-4d31-4484-9e27-7966049bc4e5@intel.com>
Date: Mon, 21 Dec 2026 19:56:41 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/xe/vram: Use drm_info for VRAM information
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <aravind.iddamsetty@linux.intel.com>
References: <20261221115726.2627066-2-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261221115726.2627066-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0P287CA0006.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:d9::12) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|PH0PR11MB4952:EE_
X-MS-Office365-Filtering-Correlation-Id: 654da56a-622f-4d42-b0fb-08df5f6e7360
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|261021123027099003|261009223027099003|261021121427099003|10067099003|261022075727099003|261022105027099003|261022113327099003|261026140227099003|261028144727099003|261102123227099003|11063799006|56012099006|6133799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: rzQZk7QQeZwo2I4gcr/tGRoRXqSHJE6Ng4EO5uZ+PpDapma2Smv52MzW1TVnzjMiKdAXow9gSEiemsG3oXgOGdhYebFirxMI962Ko6Vzij6B/ArWPnsANfNpPmW3tCbvnUyAO6p4puKE89EhQPMbocX7ZJPNfAEBVlObk3v8TZEho4dvUetMxztJU6wizPaUeyhOpuRcw2q9a5PdTWjMQJRIk+Lz2LLuNNYwUD7GJ0wFzlTBufaOe7utArZpo/wg7iFjmm7R7KDVDbfRgMlLwIGPS4x6dxN9kZONba/AHx0ae4yP9IjBTHXnwcxYzf9zscdV9ctF9kz1BzUShtp51ZYpllc/5kzZN4xs2rnsJ0PaTeOX8KXayA0xpztKLLJQkSXjqvHOY8YbMd35/kqNEk2DJKvdGopPWK0/a4adR7bBV2zS+CR8ovngK2qACpCEb9CqsmXRHrT+4bwJkVX4AEdZyaC3tAaHspvVxCmvmiWTJa7gI1yoiUijlG0puSN6P1a50qavw7ipXKhraZkE8HG0sJx0Bt2AUMgD61p9BjB3yYGlsfetebdyRBMmXYJcaiW8MS80B70lR1DeB4ZTuuPUFBlnI512MZ6FVPZQ8SXdrv9LR0g4Wd8/FiAW74xlfFW3qqbSS/bGlpGwOGQR6Fxhcoo5Qx6mgwWKbhuwNOs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(261021123027099003)(261009223027099003)(261021121427099003)(10067099003)(261022075727099003)(261022105027099003)(261022113327099003)(261026140227099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U0lyTklSZTlCZW9oZHdoRUFybWNxQmJEbW54aHpXQzlHTHcrUEZ1TDNEcHp1?=
 =?utf-8?B?VlhBWTFiRnJKQVdLV0xON1c3R2c3aVBmTHZlUGJDcWtFQ2xZWWNicjE1Slky?=
 =?utf-8?B?WkVlMEpCQzlzRXRKTWR0SEh3aTJSUlFBQ1d4S1A2UFhKSmdrMHpiSmMvTW45?=
 =?utf-8?B?dTJYK0Q1bENzWFNLeitoTFFMaXBSOU9mc0RsT3hEVnNSdjBDMGVzTm1XVG54?=
 =?utf-8?B?WTNReWkvazVmajNkQnRBZzYydWs5TkhvNEZtOEV2cUVSZ2NOaEowbjhmcHZY?=
 =?utf-8?B?WFo3djMrZytwVEJ2blJ2eVlVdy9jNC9aWC9HM1dsV2FlV2syQ2Y2RVBTTkdK?=
 =?utf-8?B?QnBRckcrQThYcTBCQ1NMS1BYTzFXOWE2M2lPSnhnL1hXQkVuSlN0NE5weXBB?=
 =?utf-8?B?WDY1aXkxZFJROXJGL2RzSkZOVWw0YzZaVklDV0pTYTNEbU1tLzJxWFl1VmRB?=
 =?utf-8?B?c1huUTJDempWWk1CTWZtMEFWV3M0YTNVZTQ5YlQyWU5VZkY1YUtLaFJKd1RS?=
 =?utf-8?B?anFLc21va0wvY1UwSU1YQThEUE5lengycWNSem5qb1U3K0NvS2xLNzV3K0Zj?=
 =?utf-8?B?bTV1dlhoMjFKRVlSSm4rTXQ2SUNWaG9JMGgxbHp3QmxNZmxQMzdNMEpPSWcv?=
 =?utf-8?B?aVFBb2ZtRTYrTitsNDBrcXlFbTVwMWJObDZESGZnM016UGJ2cGdiU2UxeEI4?=
 =?utf-8?B?M3d4M0JldUxtWjVvUUJ5YVdFU3lWVWNKT2VZVUFkd0ZGTGdmblcrQ2d1dGox?=
 =?utf-8?B?bDB4K1B4V2lNRmw1Y3grN1U1TytJL0lGKzJBaEZra2FPWThlWll0TnJNUVA0?=
 =?utf-8?B?MGNoeCtBTFZIZ2N2Qm9ScGFzRmp0RjJLM1VnSmpYTDNaUStYOW9aaHppWFlP?=
 =?utf-8?B?Q3pPTkZxejRFN0YxdWlHM0dMWW9WRjdsTDd6VTNLWExLSFVTVUVZK2NpOUZQ?=
 =?utf-8?B?ZHU3dlpCSXpYZ2l3eTY1N0JsVm9ObVhCUU1tazlyTU5sTnMvb1JkRHk0aHV6?=
 =?utf-8?B?UHFMYmtKMzZUU1V5SnQ4MWxHa0RqNVVGNWhCdW5CWTBydjZsR2JZMHJSS2Fs?=
 =?utf-8?B?cGQzdkhOSzl2L0FZakNCTnVubXFTbzQwY0t0aGVVdDc1ZG9tSUtwSkRlRzI1?=
 =?utf-8?B?NFNnMnpaRlRVUER1QjI0RTNPRTVqbk5WOWFKc01qOUhWbmNSUVJZNEdONUtp?=
 =?utf-8?B?bkpCbVBWcEU3TFp4V2orVjBOSXl4YVlKc2ZEdWZoWUwwTHU5UVRaNzR6QjdR?=
 =?utf-8?B?Vk1FZmxsM3lqcVBpSDFwVGFsSFVQaTlmSmJ4N2dpVjExQ2pJVjlCSTlTQVJh?=
 =?utf-8?B?Mld5cnY5a0RSQ1BoM3I0UEZaVHkrVm5CdktBRmtOdWVPOHFUS2hkaVcvRGlB?=
 =?utf-8?B?ZkxBWFVuZWl5WEEwMmVadTM5aW9vZ2ZmWDZSazRyR2dVaERSUWRBYnY0dnNr?=
 =?utf-8?B?VVdRN1JJSFE3K0wrZ1VVWWR0UGZsczZkODYrQXY3UlcyS3NEei9UVGlvcDVw?=
 =?utf-8?B?TFFLY3duaUJQUkJITXBoYU9hb3NTUGl2ZGpLaU9NeHFBQTlNRlpySk80cnM4?=
 =?utf-8?B?bjBhWlNSWDNFc013TWIrSWtZK1JNK1lOZU9RNFU5Mm1KZFhhV256ZTFoY0lC?=
 =?utf-8?B?ZC82U3pFOUExRE1IcEVkZXFnQTczUy9GZ3I2NWFTNDIzWnlhUTZhK04wRTd2?=
 =?utf-8?B?RFU0OVpYcVpGY1hSclQwb05BNGZQWGNEOUhvSmIwYzVNUnZTWExtUVNVd0NJ?=
 =?utf-8?B?eU9adHl4ZldLb3J4RUtldGFZZTQ5S29BamhvTGlINll2THpyTVdnNm9nRGlK?=
 =?utf-8?B?a3M5bURDemxabk5RcDQ4OHhRZ0NlQUx3QVFuMldpRzRNTHNoSXFUbWNlSzRI?=
 =?utf-8?B?VE1MZG5qa0l4QnJHQXAxbld0Z25sTGNTZWF2dzNjS2VHU0YrOFpJUnFMSEJk?=
 =?utf-8?B?NjZXNUo3R21zem5BeStxQ0RyeHB3bUJoeVQzSk1WYUM0NFQ3NGp6b094aENr?=
 =?utf-8?B?ZHEvbHE5dU5oVStmSm8xZG9tb25STkV4ZTZaOE8ybTNodDBHM0ZHQ0V4Sy9x?=
 =?utf-8?B?ZFNGTVprNGN3d3BaNGFzYTVuMnBVQmJ3OVg2bXlpRzgvd01qU09PZDBBcTF4?=
 =?utf-8?B?WFprbjUzd0VpMGJjVlFlT0RkTG5WY0J5OGZFTjREbWFkcnJZZVl4ellkODNp?=
 =?utf-8?B?QVlGTHpjd01WTW0zVVdVdE9XMUV0WEM0R0JxYUt1Y3BmZUJkOGRHMjVkMTFo?=
 =?utf-8?B?c2dta09LUzU2REx0K1gzenA5SGZ3Zk5DSXlEVjBJalhHTTkxWE0vQVBRUUJW?=
 =?utf-8?B?eFlIWjBxZ1pLOU1DUjY0cE9KeEdmM1UrL1dQbkZXL1Z6ckk3TzdTdz09?=
X-Exchange-RoutingPolicyChecked: QiaDUFP7FrQMkj2CLXMqKKrbMMo7fPc8APss6/pnffRMfSi5uDAbMQRWgpSKMtpPLv74zR++yEp/tKRfRtWSANccOeQFQx/BMTd/7/wAlPofPYTjXU7wIGZPs3MWywTgVrIm4T6MLeYIjNk9DfUS2mFH1eYdsb79fxLrhIKA1ekr29Y35v50xm7k4cqgSvYfN5Lx4b+/5iLaEITiR5HK2ocq9f+9LXu6DpAcvpO6ckbtnpHEn2LV8r6tT7xpHmHVccZIuHnPBaMJyyH5Sizh0AZuHKOHP4IZxGo0KvQtzOkvP2ciL3x9WOccEhxpcesdpQZ1UJS5lxIMzpp1thGAJw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 654da56a-622f-4d42-b0fb-08df5f6e7360
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:26:49.8770 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QhkUjxefnHki3Q6y8dGDKUy3e3/xt/BfIBhdch3xA3wZr9600Te703i0ksnilLDFznJNmLhElqAFx8WFEMX0Ww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4952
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 21-12-2026 17:27, Mallesh Koujalagi wrote:
> VRAM size and range messages describe the device configuration,
> not errors. Use drm_info() to avoid reporting them with a SIGID.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Badal Nilawar <badal.nilawar@intel.com>
> Cc: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> Fixes: 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using structured xe_log API")
> Reviewed-by: Aravind Iddamsetty  <aravind.iddamsetty@linux.intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

Reviewed-by: Riana Tauro <riana.tauro@intel.com>

> ---
>   drivers/gpu/drm/xe/xe_vram.c | 27 ++++++++++++++-------------
>   1 file changed, 14 insertions(+), 13 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
> index 946970236208..6645570bb942 100644
> --- a/drivers/gpu/drm/xe/xe_vram.c
> +++ b/drivers/gpu/drm/xe/xe_vram.c
> @@ -229,15 +229,17 @@ struct xe_vram_region *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 pla
>   
>   static void print_vram_region_info(struct xe_device *xe, struct xe_vram_region *vram)
>   {
> +	struct drm_device *drm = &xe->drm;
> +
>   	if (vram->io_size < vram->usable_size)
> -		xe_log_info(xe, VRAM, "Small BAR device\n");
> -
> -	xe_log_info(xe, VRAM,
> -		    "[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
> -		    vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
> -	xe_log_info(xe, VRAM, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
> -		    vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physical_size,
> -		    &vram->io_start, vram->io_start + (u64)vram->io_size);
> +		drm_info(drm, "Small BAR device\n");
> +
> +	drm_info(drm,
> +		 "[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
> +		 vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
> +	drm_info(drm, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
> +		 vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physical_size,
> +		 &vram->io_start, vram->io_start + (u64)vram->io_size);
>   }
>   
>   static int vram_region_init(struct xe_device *xe, struct xe_vram_region *vram,
> @@ -324,8 +326,8 @@ int xe_vram_probe(struct xe_device *xe)
>   	err = determine_lmem_bar_size(xe, &lmem_bar);
>   	if (err)
>   		return err;
> -	xe_log_info(xe, VRAM, "VISIBLE VRAM: start %pa, size %#llx\n",
> -		    &lmem_bar.io_start, (u64)lmem_bar.io_size);
> +	drm_info(&xe->drm, "VISIBLE VRAM: start %pa, size %#llx\n",
> +		 &lmem_bar.io_start, (u64)lmem_bar.io_size);
>   
>   	remain_io_size = lmem_bar.io_size;
>   
> @@ -347,9 +349,8 @@ int xe_vram_probe(struct xe_device *xe)
>   			return err;
>   
>   		if (total_size > lmem_bar.io_size) {
> -			xe_log_info(xe, VRAM,
> -				    "Total size %#llx is larger than resource %#llx\n",
> -				    total_size, (u64)lmem_bar.io_size);
> +			drm_info(&xe->drm, "Total size %#llx is larger than resource %#llx\n",
> +				 total_size, (u64)lmem_bar.io_size);
>   		}
>   
>   		remain_io_size -= min_t(u64, tile->mem.vram->actual_physical_size, remain_io_size);
