Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27039606A32D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 11:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gtWf7qfv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E403E1127D5;
	Wed, 16 Dec 2026 11:43:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD85F1127CB
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 11:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797421392; x=1828957392;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=gYiZnpnWl7teP9q/ePk8+k1NMTKbZDB2aZMv/fuotLM=;
 b=gtWf7qfvOpCh/nreLiBdFqPeCx/ENNYY8fEQYOPYErU3X5n9g32at5ab
 bF9WVxbPA5wyrSeYYuhAMK0wQwPsZL2iag0y3yO3t+5IUWwV2a62Pbrrj
 R+pz0Rus1W+qZeGNmZrvjV20OdejpKWUAzhm/7SQfO+Z0hmBf4PXuL3Xl
 UOTDxhqyIyTY8ZwAKaSu1GuMz5vPAaJEZ3m/x0AID5H691tzTsApOVUbN
 qaQl1i6ep1oPfjJkKdRBpk/+UhcRvoVDdxAVd9i5ymvJZTGv1wEn1wUMZ
 ALNQrl+9Ri9LJs5LRZF/j+8h69zztykN8XnRy1w0sOVOJEBOkupkBG1FN g==;
X-CSE-ConnectionGUID: R7uP2pv9SoepeenyT+ZMQg==
X-CSE-MsgGUID: CndN2gPoRdCSpjU4OxeMtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6380071"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6380071"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:43:12 -0800
X-CSE-ConnectionGUID: 5JYBvkaTRPizWrOuLzZiGw==
X-CSE-MsgGUID: PWtJb3VUTiesy2PnA3pVSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17226935"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:43:12 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:43:11 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 03:43:11 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.25)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:43:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j+5AxpxLgaz7q95D7DcBgZtixqDvmzuU5fg2qlKTZIXimqegxTm1SMOPaL+98/4E/0VKpoX1hpRaKrgCVv1PzKF46ZE+0FSQVp5BI2eUa0XyGSKrcgakFGsANuB/qiGRNwc1sUo0zCLB2D2fWXLu3CwYzLLJKQ6inZ4Yd4jJt357qZoIvVBkKhLfqC5HghiqQVdGni7jpe1hfFT8zGNJcnKDw/zQEu8IbSKx31rnKnGbr3eNHb195MLrSR66mjCcYUdFs8xqDfBpAfOxbafYlNg7qTut3YAxpIsbKdDZlhAoltpNu6V0PbzV9TykyiSaPfQzZlYXPaaH/JJlciCdag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gYiZnpnWl7teP9q/ePk8+k1NMTKbZDB2aZMv/fuotLM=;
 b=FjXS02demge/4d+liWBy/fKkRFgDAsZVoSKRKLL7WkVOqr/ohE0iiPsTWL2/J0VTPLo1Mb+33Vc7fF2hlxAPhd1ANO1Qmt0ADISFA10e9DsdXc3qgh0HLExiGfv8vPXl1/bFGhN0WG586Ydo8nyEEzhEuVLY9JWhUqDpph2D+CgRqEG061Xczw0vUHmKGCM+ta38mlAldKDmJL96qYxWJu9ddoi372TA0COlN9oODGickKqtk5/TTZci7WIDB0LF65jOny7ArFFjEBK5cNwIaEl8Lly2PQ2Xcvychg8Eu6L/tMivUtRYO1JJ9Nvm8EyIgzZ1FmLMBVEHV+Ib3Y6wxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 SACPR11MB462209.namprd11.prod.outlook.com (2603:10b6:806:540::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 11:43:03 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0709.009; Wed, 16 Dec 2026
 11:43:03 +0000
Message-ID: <be24606a-0ddd-494b-82c3-ab7e8166805b@intel.com>
Date: Wed, 16 Dec 2026 17:12:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 2/3] drm/xe/ras: Skip page offline processing if page
 offline policy is disabled
To: Soham Purkait <soham.purkait@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261216063732.922450-5-soham.purkait@intel.com>
 <20261216063732.922450-7-soham.purkait@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261216063732.922450-7-soham.purkait@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0259.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21c::6) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|SACPR11MB462209:EE_
X-MS-Office365-Filtering-Correlation-Id: d276b55d-8f1b-4fda-3a39-08df5b69bdfc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261009223027099003|261102123227099003|261026140227099003|261021121427099003|261028144727099003|261022105027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: wrK1ExIQD+fqUmlKURX/EjJ3zTf45hJugW339utK/OxDvcSB0KKWYGDJgtx3HsGAziXRViNlBlLM2XFit5/MCfpEUc3EeyFiR8KPP/+IfoAFNwgmfubffhyXBilOANo0QMkCByb3Xua3So6/mxjaY6MpwkPTQUOAPaZKf+SFDB/RdJm7N2cMZDSduNPrlDDWs4flb/HyLeQXQjE1AkIw0gudf4zqlb+o3zCzYF78iWTVIq/doj8DJIbiEag5ZW5vGf/QhIYFCom1EjLW3LeoZ2qvMf4/E6F9gICL0L9neFLkgleOpzEpGlmL+3S7xQ1B4TuKSS3V9JoQ6ocb0RTw7Yu8tKzOanf+XAZ5LolEzJMHRMCgWQroMqWuUDuJ/LIBJuxykLtDXgWEkD7vHnErcOHMO8k+EjOx8DPYlAoaKiTfHNK3KdKsOrzYQ6fHA88sif85JQz/JMwoxHGmpMqNYWac1mGt+gEPkkiQbURJfwsk5BTN9nsOb784w4lFsCpcX8lz8Myhd0iFQ3B8+SsHR+O34ZVeF3QjsAUDdryQUwmQ7z3GMq9RBfmVGWQYhh0xIOa/4Zn/XU4eHITsheI3mZP6P1YWdMuv9qIpB2MCdgC3DaPU9Eur7Fv9AhpBD9DuQ20+YuNXijC5R2XAINR2ruowUM7VX9HLLo0Nw1rzfxk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022105027099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cHlxRjExeExFb0w5SWpuOHdCdDVUODJqMzBlcEw2V2RQbWVkL0JTMzE2WUM3?=
 =?utf-8?B?Ui85cm9ITnUvZ3FNYmFCNHJFR0Y0MXdOdzc3bTdiVERqUVE1ckYzSW90SXJI?=
 =?utf-8?B?YzBYQVFMK3N5UHFqWkJDL3dGcTFFbUJkcHhvZUVsMEF5RTkxNlZ4NlR6Ny9p?=
 =?utf-8?B?VFBYRm1hYnc5Wk00Q29sVjlDaEluUXl3QWZzWTQ1Z1pWMGJuTXFyUUpXTW9M?=
 =?utf-8?B?RFhGRm1VMzEwS2RJRnN2QklNcGlMb2NaR0J2eG9sVS9CWUZHQVJLdFlQSkpD?=
 =?utf-8?B?MnN6cUZtYWRmM3hDOWwvZ1N5M1NhVTBGbC90enU4aHJaY3ZhTGRIOUJkcFUw?=
 =?utf-8?B?amlTdFZRWCt6UEsvSnJZT1FvU29kK1ZhcjRuMUV4eG4yM2dPRmJZTzNxZ085?=
 =?utf-8?B?Uk1zRmhYbUJNYkl2ZG42TkJVa0xyU3d4TkExbGxrZ2tVc0VSeHBjVTh1NXNJ?=
 =?utf-8?B?TGhaWU0vaGFvYWsxV2dEaUF6SXEvK3djd0RsVnR2b2phYWRnazJ5bXQzSUt2?=
 =?utf-8?B?VVpTa1NnZ2k0bGpOSTI5Z1dXZC8xai9DTnltdXJraHQ0N0pQWUh3Ri9Ubklp?=
 =?utf-8?B?UHdMQ2FKejlYZk5XbEJYVjhiSUt1QkFOWUo4NW1VRGpvc1VIVFdvVlM2NDRp?=
 =?utf-8?B?aEpabmYreDZ4VGpZUjJYR3RRN0pGemRXdDl4R0dKRjNubWJTbDBsaXkvSUgw?=
 =?utf-8?B?RHlzUTE5eHRPbytrTGxIZThVWUZnODRmOFJyT0FKQlVUd2ZTRzB6a1lLQnZu?=
 =?utf-8?B?SGpraENZWHhaOGhseDhKckZEb0M5NkxQMUlBTVNjWlNLRTArRTY4elFKNExp?=
 =?utf-8?B?ay9iMHBObVJIUnlqRlhCTlZDL1hIWVpnK1BjL0ZsK2t2MWhEM3JJRW9nbTNZ?=
 =?utf-8?B?UUtKbHNncW02Z2ZoVzBJb1BvY21wTklDN3ZtUjZUNFNmTkdXdllYUDRVMXlL?=
 =?utf-8?B?cFRUOHlwVkc1Wk5NSlhjeDRFWUhVWm1aY1V1STd6K1hxbC9vTmRmQ29jaHJs?=
 =?utf-8?B?T25lMXIwWTB1My9FWnpHbFp0aTNHdkxSK2taT3Y4VW1XRHNNcWZEK1JoaXNr?=
 =?utf-8?B?dkc3Y0VzdG9YQ3B6b3ZiUFA0YUF0VnM2czBIbjlRU2JsQzRXaU9OSGFYRkJP?=
 =?utf-8?B?OXhMQnd1bXJCMFR2TEF0QmVKTjFhd3JsZS96blplZTZwaGU1Q3VUOUFIc3Yw?=
 =?utf-8?B?ZnVxZ0xSTEhWUDNmd2Y3dlo5Y0ErWnJmTGxGejdRNndkUGsxcHdoTjh3emZm?=
 =?utf-8?B?Tm9jM1AzeENIYTlYMEhJYWpKMjJ3OW9QbjNsSXFDUlcvK3BTKzJDQ3o5c0dC?=
 =?utf-8?B?WE0yaS9vNnl2UlI0YTRVc0VrTWc5YUtmd0RiK0JqMHk3aWU5NmVudk1MdFYx?=
 =?utf-8?B?SzJZQVBQcWo2NkFyNEs2OTFnaW0vRis4K2RZUUE4R0hvWis1aWFxOEd0Lytj?=
 =?utf-8?B?T0c0SFpRZXVTMHkrZFJHckpxbGhKYlhEeWhLaFpnOElCSmZhdFN1RmJBSXZi?=
 =?utf-8?B?T2FOYnYxYWcyNWkxcHFRV3BsQTkyV05SL08vSkh6elRCQ2NyRXVJazQxL01l?=
 =?utf-8?B?cXJzd0Fab3E5TXhsQTJ4RXdMeDNUMjhnMWc5WkZFVjlKemxxR29ndUNuTXFw?=
 =?utf-8?B?K0IxTGxsMCtJTVZqL2NWUEFVQnAyUVhSeTcwRFUwT2pyeVFKT1hiUTVxbzA4?=
 =?utf-8?B?RU9USVY2TEo5Ulp2RWNRM3RCN3JVUG9KdXR0U0lQTU95eUxXTUZDbUtQVTlY?=
 =?utf-8?B?Y0VVUk9aWWtMcGxONFAyQzdCdmE4Slk3bXNlK1MwNGtZeTdGbTBHcjIzL0o5?=
 =?utf-8?B?RkxNNVZMcVBFSVgxVUdBZDlqUlppVVRzQ0E1ZmZBQXRrLzFLcUVPMnExVjRY?=
 =?utf-8?B?RU11WkRIS2hCYXJEYVplZlRzSmF3elhjajE3ZjVwYVpiclBwc3IrY1FWbS8w?=
 =?utf-8?B?NWxRb1RVVXZISE9JeVhGZFRtdXhicENGNjJjcEJXZ1hCd0JPbjBmc0xWbDAv?=
 =?utf-8?B?dWExUjlCaUFQUTRnNUg5bEk0OHR6NW9POGQ5N2RVbHlHa29vWngzM211cURM?=
 =?utf-8?B?cWlpUGgya01BZlVvUzI3SjQ1MmVXbXh0TkxvNWtucFVFWmdFVWlGenVibkdl?=
 =?utf-8?B?UkVoS3NzcVhWMFlvOUZpZEhyOHVSb1RkVmlmQ1RBdXVzY3YzNjVCbzlISzBF?=
 =?utf-8?B?MGlJcUlXZ1Z3Mno4YlFpUDQzMnJ4dXpQdndyRHkxV2k0STF6N25vTWpxSEhE?=
 =?utf-8?B?NTIvWk5Ba2dFaDNnZmNLWE1LbHlnVUxYV003M0s4N1cyTWlMSXl3WnNwcElo?=
 =?utf-8?B?YlJ0NElsWmVHS2RSL1ZwamlHWHAyM2R6cXNoM2RvSVZkOWpLNHhpdz09?=
X-Exchange-RoutingPolicyChecked: dAbiMJK6QECMYFD7exCc3/JbyoHDhtRe6a2kn35ZJRVLV96kUgi5BS7WDpEsOhasS9t2jozSiq/aMqSre4spHYQ0HHI4SaBxmbF9CYRwfa+ley57XLZIhxNEeuXYFlLwCJWhRkGiHCffB41iK+GqS7CbSmwbIrGD8IEmz9qGh8xHpgsCy7WF91epkFx/T+/T4pnzOQeyqNM+aps8+ZzO47JR6kDEyRhrItvmWVsyZT/g9c0j547qLmETZ40cEXVXMKP53Tyzwa1FDO3gmdraAq9FKzKLzf/lrAIRs27aZvDzN8QqvKkdhJWnrUExgWML5IZ4wSSmLd8DCGFtzJzynA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d276b55d-8f1b-4fda-3a39-08df5b69bdfc
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:43:03.1205 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CeB6VF1ZEomuV2klrK0gpArM32BEqnZCp6gIIEhttkyBNjymUNt4Jf2VSJk9FChjlmazFlTK3b7kYofF8GEToQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR11MB462209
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 16-12-2026 12:07, Soham Purkait wrote:
> Fetching and handling the offline list and queue serves no purpose when
> the vram page offline policy is disabled.
>
> Fixes: 6d8ad0217f9d ("drm/xe/xe_ras: Add support to query page offline queue and list")

Unnecessary new line

With the above fix
Reviewed-by: Riana Tauro <riana.tauro@intel.com>

>
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 3 +++
>   1 file changed, 3 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 9568c41b0a69..7760a0d77804 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -423,6 +423,9 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>   	size_t rlen;
>   	int ret, i;
>   
> +	if (!xe_ras_get_enable_vram_page_offline(xe))
> +		return;
> +
>   	list_req = req;
>   
>   	xe_sysctrl_create_command(&command, XE_SYSCTRL_GROUP_GFSP, cmd, req, req_size, resp,
