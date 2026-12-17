Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC3D606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fqfdAVpS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1FBB10E58B;
	Thu, 17 Dec 2026 15:56:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED0731131B2
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 15:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797523008; x=1829059008;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=g57O2NsFi0P7820wMPQJgTuS4M/IqnBmclEG5rCySZk=;
 b=fqfdAVpS3H24K19f98PInaMj+A1bOwY3Tst90NpJraa69JXaEItJnBAj
 aB4OVWPnTFPrEBdQL+Nfur+RcyJd1P4ycOxaHEjTgcqtc+1MY2nZ3SyFu
 f57/WlMmyuIHSaqjN8LuRAM1Eui/FpkmxlDfSB4M5fcCdJbvLzZSlmqVd
 q42lx46rA+qPxwbKkASde5EtTn4nMPaIwyomBYSmWgqF05PEqCq4m8fW/
 GYyX7Ahnu/zgSO9TmoNFe5e3phhplSoKilLHgJmEptLxp6etEoiKEUN2e
 k2HFdGsmaoyLMNXVt/w4CUOSE301IaOImCTZWKB63VTqzTO/dEqGR8a51 Q==;
X-CSE-ConnectionGUID: /FDbOBHyQRCH7UKceK5NFw==
X-CSE-MsgGUID: VCwciYefQJClgF0hUoij6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="172177"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="172177"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:56:44 -0800
X-CSE-ConnectionGUID: FNMydHDWRgGFpOQurGNRAA==
X-CSE-MsgGUID: Crdv+iOoS1e7jXhwF62BMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17764171"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:56:42 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 07:56:41 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 07:56:41 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.67) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 07:56:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bO7Yz2IxKgbrCHu2+JZz5sBmFi9fsu/lnFZMVE16rPrwtQgGajsitidT9NZYhKLrKgeA6DYs3nJZp9n1+opsdmxjQcjvMxNHg7LJ6nM1rzfQio06wzpF7218F1TfJE9BO4jLz2DcLj3cFUcHl9XG8uADWbLWIDrsZhstmE9rpDhsjtBKt2Fv5aPFn2uXoib4JO8kgqlNeyVNDC/Q35VAEzeFmUoZipXTweVUCDzg6xjRjn461tAXT+QBkqc0nPmLTZgf1qAU5jQVTmFmqXDWOFnYBYQyqwcjhbLbKvWMBW62Y+5egqmTR64T1J5kIbU5zgk1bP4+CiQK+H7VA0PsNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZsjOiYvgz6W0UJWW5dpzwfH6Q3I9VowfODtAXDM9HwA=;
 b=N0i66WuIuvoi+1hv4ytK/d4b1BinKUI2b/9SYnvU1D93mZj6Ad6Z0+vxwZLCbqQJgBO+Nlkz9uHWPKEOUgTn/Cez5HNavVxwocOVOSRHQNiv9ULJN44wFTH84S+Uxo1n3T5luD7EhZqHSujh1pMdIUyyAJLPIOvpxum9tJ6VVrcIiNR6RQGDP7C0dqSvtMElyAtlRJffehyPfR1nAmEtTaTW4tJJK5twZNo1J82JvEVuvjWQshKZbP2fws0Z5NyqO+ofwD7HzfDWC0ti8PhKJ5vw0+lXAdfctoCPfNvL0dSArZZJIG3arjFuPD4A4wG14v2sq2Ecnn+g0qkIvtcA/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by DS7PR11MB6174.namprd11.prod.outlook.com
 (2603:10b6:8:9a::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 15:56:38 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 15:56:38 +0000
Message-ID: <3731c712-7e21-47dd-813b-066e6ef13f55@intel.com>
Date: Thu, 17 Dec 2026 21:26:32 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/vsec: Do not wait again for an ocode firmware that
 failed to load
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>,
 "Nilawar, Badal" <badal.nilawar@intel.com>
CC: "Michael J. Ruhl" <michael.j.ruhl@intel.com>
References: <20261216164348.1120500-2-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261216164348.1120500-2-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0026.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:b8::14) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|DS7PR11MB6174:EE_
X-MS-Office365-Filtering-Correlation-Id: 63d2d60b-da22-462c-3dfb-08df5c5655b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|261021121427099003|261021123027099003|261022113327099003|261022105027099003|261026140227099003|261026121527099003|56012099006|261009223027099003|261028144727099003|261102123227099003|11063799006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: wP7SR22c9UVkzfJjz40QMiY62FFpu+C60THNWvk/Uvt0Jp92mEKclZZnErgEu/IgdOq+B6WhN0/9cG4rz/hITlpsxtZbGa9sjrpViw+mReS965oCSeduBwIKWsTCBWLOIs2JbqalaLv2sW9PKVc42vOHWWLaZ/IDqNR3QVBcGjWKASZbVdTGfTPdyuLvJErh1QBojpXE9T8NDxpKJ9p7BIxb67KAR3IfW8tK5Z5P5M+I52VUye9w3ww0nzO0xrUduyFqk1l0NRW+KXhufgE3+/xraTZytwOpyEYG+1siGumloQvWXPrZ9jfaStVuuLVljArQ+emTouNlocGLMDXgt3JTI1UQKX7RoskJI5fGdsSfyv6MdrcUHcL/Q9iTXecnvrblr1b7txzhhhxLI8RNG8hIbF/aN+GtJhm7EqWwDEMm9IKc7U/xMJM4jomECf0MJqvJwsVBYdHOU6IXbqAG/cX+K3B6Lzkx6tSPi3ilS4Jj5R3DLlQqbCTfYX/JXePGQn8FQoradV97vBHpGlfYDTlT01BTQtl/R7CalWFMnkfG9zwm8wDHom0uc9gmGEMG+VoUS3VYvAKUOhDQ5yHB6lUuiKf6kolf5V7qA1SS1bdoWBUwHCjbp6EDe5cAJkmAPG0ReT3ggfOSzxnlfH5ZbIneEvZdZJ8WzVt4/4QOF24=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261021121427099003)(261021123027099003)(261022113327099003)(261022105027099003)(261026140227099003)(261026121527099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(11063799006)(10067099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z2J2ZHR6UjJMaXZNUWsyQkhUWFdZUkt3OXBKYnJXQWVFS2QrdFl6emlKaElq?=
 =?utf-8?B?eGFQMGNlMjdFYmtxc0pnS2dWSDhianpQZUE0VGRKSDZ1L2ErTXNWeVNkWmt1?=
 =?utf-8?B?QU1vWno1azRPWXFuSEJKdE5HbHRuSDNJVHMwdHFsYm8xYnNyazcyQ0ZGbXoz?=
 =?utf-8?B?Q21JNUQ4dU5hSm16TUlzd1VYY3RqaTR4WDJOR3NWK0ZQWWtMaWVQN1c3WFYy?=
 =?utf-8?B?UWs4a1ZyUFRTd3pCSjZqVE9ON3JvcnZQazBUMmRQbGpzTTRHaDFwdE1ZcVVi?=
 =?utf-8?B?SzBiYzBjYjFjekhNR3ZDMDVqVWdwRkVKRjBLdHRhM0RlZGZDa2RkQWF2dERO?=
 =?utf-8?B?ZjV1Rk1FWlJRMFMyUjZSd3B6Y1B0WmVWM3RncDZzNmUvNXJnaUxrazZ5SVJS?=
 =?utf-8?B?N1hITEZnTUN4SzFWZXNKVmxPd3IwY2NHbDRncnZDRXNpVnpxN3dKQjh1Rzlr?=
 =?utf-8?B?TGl5TGZYQUFFTkJCeStjcldnVlVOUUZEQmdwQ2xKdDh4K3RpKzB6MFhCMmVq?=
 =?utf-8?B?Vm9xaEpYeGlyQm5iK01RTUpzZVhaMVVSejVpZ2ErMDBZZVZOYnFldCtMaGM3?=
 =?utf-8?B?T0k4ekdoakZvU1F5NEh5T2N3RHRwd1BJb0YrV1NkYU14SmNFZm1XeTYyVzEw?=
 =?utf-8?B?NlJzakNhV0xFcUROVW1vTlo3OEkwZnVDWmlmaENydFF6Y3lZMTlTZGRLRkU1?=
 =?utf-8?B?OWdISk4vTFB2SlVvcWxvWjFzL1kzRnpSOHByNjdLRG9NaGVsUFlHZHUxVWJz?=
 =?utf-8?B?S3VPVWFaV2JDdjF2T3RpVkJRSjdUc2ZJS0ZHYzB5T0RUQnRzM0xkQkl4M1Zx?=
 =?utf-8?B?SEtsL3ZpMHVsa2g0TlkzWTl4ZFpENnZxaklvSmFMUzBOR201bzhpcUdjSERm?=
 =?utf-8?B?cHlTKzJycW95a3VvQlpvaC92cXZud29YcjdaWnl0MTNQaHRyS1NXd0JCR0Zr?=
 =?utf-8?B?RnRxTGxIcmlZQmUzSXlOTVJPOGh4WkdvaFMvbUprK20xd0dXeFFROWxQOWl6?=
 =?utf-8?B?NWNLM2JaRkkvSVh3b0ErcldHblpIdUZuT094MkQ3US9hUHhlQTRRS3BpamFy?=
 =?utf-8?B?MjIrZHlRSVpxQmZWZE4zd2dmWS9pa2tNTHhIdlZ2Y2oyTkNEaUlDVU9DUDRS?=
 =?utf-8?B?L2hwT2ZIWWl4cUpBNmg3V0xDYmc0UlhwRldXSUZnT1owanNsOEJsRm5nTEZq?=
 =?utf-8?B?cDV3ZVcxZVdDa1lQRXBZamxpalVFNjdhdVlTeFNTWmIxVXg3WnBYck5RRWFa?=
 =?utf-8?B?S2YvQkdBK2lwRE5RL29MWitEc3I2eUpWM3AwV2tiQUZQa0RYemFBT0crVEFm?=
 =?utf-8?B?YlZCdlY1NHJrZFpTelgvR1UwYzQ2M29BYTBtV2orSVlKMEdnRTJmaFYwTDhB?=
 =?utf-8?B?aXFVSVdGM1hjOHc5SnJwNmpYRjdRNXhZZTdsSStJOGc0QktrWnhBbXJadE9h?=
 =?utf-8?B?Mzk2QWFWa1RET0VMM0pUNzFqa2FJclhuVFVEeUszeVZYTjI2TG5BdUlaV0NX?=
 =?utf-8?B?ZTFNSk1tem8rM1Z5ajNPM0hhMFJWUFZyVVUrMWZTaWVaVjJNU3NDYTJ4a2JG?=
 =?utf-8?B?VlBHZW1aVmJrZWJmNkRiMXFVU2lHUGs2YTlWckZqRTVGSlpFVkxQM3BDV0FN?=
 =?utf-8?B?RlJyQkt5OEhNK1RQSHQrZkR6VmhwL3NzY1djR3BQMnEwVmltYjdqRndqc2h5?=
 =?utf-8?B?eDFxTjRDV2tMVlpMSmhHQVNmd21uT2dETy8rUDhGOEh2bDRhNzcxTzJsaUN3?=
 =?utf-8?B?NG9acy9zcFNsVjBoNmtlV1lGZUNBcHRMMXVxTlErd2VrVFZIZzBYd1RiWVU2?=
 =?utf-8?B?ck9BaHhCTTQ4SjVIb2NnWGZJQzNOS2pVM1FkdzkxaS81SUZzREJ4Y3hQaGk1?=
 =?utf-8?B?Sjl3ZyswdjlWZmpYUW5UZDRUL2pSUTBYdFlyQmNhRmQ0ZUMrMHIwSEtBUWl2?=
 =?utf-8?B?MUhRN0RHQ0lMR2FmNHBMRWFQOU01OEl1WDN4VzZHaEttNklXUS9QdkhQWXpW?=
 =?utf-8?B?ekhoVlltUUdYOXJ3MUlDdzV4T3pyK29BMm0zU2ZFbXVHa2JVTnVOS3hEbzhS?=
 =?utf-8?B?OVZKbkZBMFZwS3RBWVR2c0ttVnErQjVIQzR2dUQ0b3F6TDJVdW4rL3FNajd0?=
 =?utf-8?B?NzgySnAxZjV5a0x5N3NFSnpFNkJhVDZYcG1BV0M4YzliWForSE92c3hjSlh5?=
 =?utf-8?B?VHZKZHpqUW9EazRiVTNncGN1VTBndUtZdW1VWmM0RzBTWkFKcmFobnVZU0R1?=
 =?utf-8?B?ZXBjTENJR2RvZmc0WXNPUGFIa2lIYTh2Z3d6bHlEVGhTanRES2tic2RRdWs0?=
 =?utf-8?B?cnJZYjh6N2RKNW05MVVZWXBKVTNXckEvN2pEa3c3aXg5UitYTVU0dz09?=
X-Exchange-RoutingPolicyChecked: hRkUVBL9emWgydqMUgCxOxbjzyJjq4c+m8A3cxW57IhlrzVbP31KXo5yaV93niIx1Egtj39YZKKfHE2Luo5Jd5UvChCVKtHQ5otQWRlEIEg0b/NsSXuxWXseRNcBKldbasJVzqFcq+HLW9CrqaqCDtbAk5GvR9UXfPT6W4JILhMnVnVukjZI/RYHQ4e2+HCNvdP3BIqljPywLJtAfOLHGvzRWjN72ZcSOnCkbjB5CYzO2R5aLwkPXf/fmq6Y6DKlwvKs1Feq3/DL09yzleRObT2XbOlMvBrZQIHDNJFhbsBDk656M15yYNt4PURdeWp3iWXVJnt0bLV+/rSV0qmNcg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 63d2d60b-da22-462c-3dfb-08df5c5655b8
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:56:38.8045 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rRTNltedVOne73nd+5X1JkltahBNiGvm1WL/JsDpOm6xE3+ngW9ZuUCs9H5bxuGal0IJdbVsBzwlbW3bueN5nw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6174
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 16-12-2026 22:13, Rodrigo Vivi wrote:
> On CRI, the late-bind probe worker waits up to 20 seconds for the ocode
> firmware, and gives up if it is not ready by then. But every PMT read
> waits up to 20 seconds again in wait_for_fw(), so with the ocode
> firmware missing, each read blocks for 20 seconds, even long after the
> probe gave up. hwmon does it with hwmon_lock held.
>
> Remember that the probe gave up, and then only check once in
> wait_for_fw() whether the firmware came up late, instead of waiting for
> it again. The error returned to the callers does not change.
>
> The ocode firmware failing to load means something is wrong with the
> device, so also report it as an error, once, saying that the PMT
> telemetry is not available, instead of a warning about the late
> binding.
>
> Fixes: 3b4cc31db440 ("drm/xe/vsec: Support late bind fw information")
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Cc: Karthik Poosa <karthik.poosa@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_device_types.h |  2 ++
>   drivers/gpu/drm/xe/xe_vsec.c         | 11 ++++++++++-
>   2 files changed, 12 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
> index b1674a9e6c8c..d268718cd1b1 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -505,6 +505,8 @@ struct xe_device {
>   		struct mutex lock;
>   		/** @pmt.base_offset: device specific base offset */
>   		u64 base_offset;
> +		/** @pmt.ocode_failed: late-bind probe gave up waiting for the ocode firmware */
> +		bool ocode_failed;
>   		/** @pmt.work: support late-bind probe */
>   		struct delayed_work work;
>   		/** @pmt.retry_count: late-bind probe retry */
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 33a5237cf5b4..6f34a05f832d 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -327,7 +327,9 @@ static void cri_late_bind_probe_work(struct work_struct *work)
>   
>   	/* wait up to 20 seconds */
>   	if (xe->pmt.retry_count == VSEC_LATE_BIND_RETRY) {
> -		drm_warn(&xe->drm, "PMT probe: Late Binding failed to complete\n");
> +		drm_err(&xe->drm, "ocode firmware not ready after %d ms, PMT telemetry is not available\n",
> +			VSEC_LATE_BIND_RETRY * VSEC_LATE_BIND_DELAY_MSEC);
> +		WRITE_ONCE(xe->pmt.ocode_failed, true);
>   		xe_pm_runtime_put(xe);
>   		return;
>   	}
> @@ -344,6 +346,13 @@ static bool wait_for_fw(struct xe_device *xe)
>   	if (xe->info.platform != XE_CRESCENTISLAND || xe->pmt.survivability_mode)
>   		return true;
>   
> +	if (READ_ONCE(xe->pmt.ocode_failed)) {
> +		if (!xe_sysctrl_is_oobmsm_fw_ready(xe))
> +			return false;
> +		WRITE_ONCE(xe->pmt.ocode_failed, false);
> +		return true;
> +	}
> +
>   	while (retries--) {
>   		if (xe_sysctrl_is_oobmsm_fw_ready(xe))
>   			return true;
>
+Badal

LGTM.

Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>

