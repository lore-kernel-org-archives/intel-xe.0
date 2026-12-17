Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD71C606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 16:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nzJfgG1c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A771310E3FC;
	Thu, 17 Dec 2026 16:47:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B040F10EE1E
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 16:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797526057; x=1829062057;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=CsPwvav+hnDVqWrENfbVMswJvBR4KQDJw9jBC7HcSKI=;
 b=nzJfgG1cwFHO9h7aWjoXcwU3mIJn+ZOggoUq7WjuOhK0JNNJYpfh4i2R
 pDqfMlrBg4ZNgYKni7B7Do/hv713lqxWiguNNt+cUANaQP2f+qTk1jPhv
 0qEzOxzObi61e2h/wSZw2sdv93Ur7S7BdsXhTtDWo5uzbbWX6BrWEtAC6
 SvnfroAnu1lubjk+ux/f8NqsWy8EgV0j+c906A/ZSN1+QkkWeCho0nwrf
 e7vmwlKqQWzRQ6WDxs8aZdvhPaAXe0PY8tRV7+iqtQiKb6Wa1y31U7RYA
 8O5NO/Uor+BnX1xv6yZU+no9pjxWH5F9TcWvDxtr4PP548BNp8+FIeZ5H w==;
X-CSE-ConnectionGUID: NOTbTHk4R7KB1dnxIT/7zg==
X-CSE-MsgGUID: +T1bLKTfRqGz/tr8E7cshQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6575017"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6575017"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:47:36 -0800
X-CSE-ConnectionGUID: f+TZi4kFSbODuHWjYtfN0g==
X-CSE-MsgGUID: rTPLiftUQU+iEfA7DCIGmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19705051"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:47:35 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 08:47:35 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 08:47:35 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.8) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 08:47:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SnpMfmAY5mG4x9L7SK1VGZIibf2aIxHlmkPPvYnPCjc/sPHjDaeN9wfcNqWkzeDx2nyBysw6rOnKyYB6plQiBAuyjYXXRunG01VakO7d9vFjIqw04VSL7LPINOiKYVG/2AFvg2qfss19uLkrSXAMNfAYY6yhZDBWO9hHB6K8LRMmKC0X30SvScUEUWqTRQj1IyU3dCpmUaq5qMaI2tvkOlB1iqywNh93tqFiGhDZa+gxM2h8Qx5N1ZwQHiRnRj0PADta9wH5UUbnnxSVVzEuE2LwkvVUweXhrMWLWeZu4O28FzKCwJs2+Ehtg0Q8tfjYS9TckNInRd230JF242SZvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CsPwvav+hnDVqWrENfbVMswJvBR4KQDJw9jBC7HcSKI=;
 b=nrqvEVybEDQgO6E49hx81Vwe6dU/K1LknqtX0PkG+rXi9PEuzR5/+qRkXvnfaKbzOcxlETNkhBHZyKCIg0iFbmJdsEFdJX6uGJ9j0CmfJBAecAMAwIkKlpGRE13z+d5MQX1uPT5GvI5KtCfdPw9atdktGFbWAJSAlR9xJNRAjCM61P7TpX+xDQ8QkYbplwYGRMTBwXZVO4umyhgXmLsDFfYX0zNJ9EnbZNknzhTjWAZg2uHQljgF5R1ZJI/dtQ6Y5LsBf3/WU2yk2vMgnCfbSirFZ6MhhLylB8CQABZRMQRB1WHYcVeXuZJv+3nNXlzIzayrKWlxpK9IEIj5wxYwuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6214.namprd11.prod.outlook.com (2603:10b6:8:ac::7) by
 DSWPR11MB9581.namprd11.prod.outlook.com (2603:10b6:8:36e::12) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Thu, 17 Dec 2026 16:47:31 +0000
Received: from DM4PR11MB6214.namprd11.prod.outlook.com
 ([fe80::2896:ebe:3c3:8584]) by DM4PR11MB6214.namprd11.prod.outlook.com
 ([fe80::2896:ebe:3c3:8584%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 16:47:29 +0000
Message-ID: <75cd914e-421a-4ebf-92e2-6c4e4dfc93ca@intel.com>
Date: Thu, 17 Dec 2026 17:47:05 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/7] drm/xe/vf: Make VF/PF ABI version check public
To: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
 <20261211101318.3556727-3-lukasz.laguna@intel.com>
 <20261214112129.j7bdpkxsttxflnkj@intel.com>
From: "Laguna, Lukasz" <lukasz.laguna@intel.com>
Content-Language: en-US
In-Reply-To: <20261214112129.j7bdpkxsttxflnkj@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIUP296CA0117.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:350::19) To IA1PR11MB6195.namprd11.prod.outlook.com
 (2603:10b6:208:3e9::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR11MB6214:EE_|DSWPR11MB9581:EE_
X-MS-Office365-Filtering-Correlation-Id: 23de4755-d638-499d-7231-08df5c5d66a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|56012099006|11063799006|4143699003|261009223027099003|18002099003|22082099003|261022105027099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: PTXIK8iRLOKvtmH5dtknf60q+G4omuWmXl3sgyhPEosQsVk7o73v3ONsLHCQ2WiF4dGtYsUB37tX1/2Q6gz5xQwm5vItJGv1h1wjrK3davUKQDXILQfVRe9AfJJo+/pSlPu/1j+HRIfhwTsnSlHhwXmYJd7GFLRkjkxTutEuCgn/eLPDw87QZ1Nt6lk5LAhDbbzZcmtTRa9n+c0+SrQXeh/iKxRzplyoZEPMHxaWDyWLs/kxZNlq2Nid44+Y0G27vn4KH6xe+AWL4EGdxWupGRe/7neFgvGODqRG0gavfyIFCjCz5ySD3mMOvqxOAHOYNYdcZhu2bdwvtC6Nnl9YpyaeMFmtx0AL3udWCGkyUhpDv7dll5AZFSzj15w3TzXXGCCf4BLqbvEIXS4Embpy5XSdbT563cw2BUehts3NtDAb2oP4wsMqHEwoHuJuIywlGpZ9UglPzbMhte9WqiX9HHOleiv9OIYi+KlwjC6jLlNuVMX7B/7VNbA6XRIk6F6in4cSN/UgNKPMrdgiuTkSRa88c9SGGXOQc6K+21vL2EyhEDQymJ9ih0fLCZWgHkdr84g48Vt05503M78wpad10PM7KCVHtPHygaaZjWeD9Cl0p+HloyeAOOaZwmzPlWzQ2rX/nteHcPiVHZ0FKHKVrT9RcIHwFISfBPlENDnBHBw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6214.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QS9xOUV0MUYxemcwMmxtMDBKNC9pSEFSamVoZ2wwTHlEbHFXSlA3NlFuN01G?=
 =?utf-8?B?QzdnYklYZUF6VURQMzZha1prS2V1RlVIZFRzMGJ6Y1Q0QTVGRjEyZ0RzSWJh?=
 =?utf-8?B?WU5YQ1F5MzdvWlVEUGdCUTl1aUlFcC9mSkZINVR0WmIwdjVzcDQvcFRuTUp5?=
 =?utf-8?B?Z2FxZHUxT0N4MERnVEx6UEhTUGdaMStpSHg3cmZCRXVZa1FVSUw4ZDFBZVF4?=
 =?utf-8?B?bTVhRTJrOGEyVndTTkluMTFtLzNQcEhRUyt0QldYWEZWclhpMmVYOENiclBP?=
 =?utf-8?B?UHlheEpRdVdVMVNTaTBNVXlkdmRUc05xbm41R3Ywa0J4YVJQMGJFTUU1aWI1?=
 =?utf-8?B?TFEyelBVK2NxMGh3UEg1VWJ6VXUycUxKU0hzQUJuRmZiSHpCZ24ybURlNDlV?=
 =?utf-8?B?N2lvQmdiZXVDK29VWG8wcWp0Y3JndFE3ZEwvUXFXY0lpaEM2bjlRZ05SR2Zx?=
 =?utf-8?B?WDh3WkloVmd0eml1dEh3Qjk0OWhDeFppQmJ1NDFkVXVWNDh0SHRuTkNYck1R?=
 =?utf-8?B?K2RlbVJORE5XSXYzaUVJMEtrN3ZZTm5UUlhVS2x0enRhRmxvQkRrWFI4NUNh?=
 =?utf-8?B?QlNSYjNZUldjQjNYRnI0WWFIY0NOQXZrdjdvWVJKd1o4aFV6US85MGdzd0dS?=
 =?utf-8?B?ZCtvZVdNUGxudE5VTzM4MkJUd3dnVTJvZHRNZFIxQmxudXpGTDdkZXhRWDhv?=
 =?utf-8?B?TmF6U1ZoeEFMM2dwbWNyWit5QnRHa1pGcjlFaWgzZU02NFVzZG1kV2VTRHEx?=
 =?utf-8?B?a3hSQURuN05VQ1hXQWN1ZGJQek15M0NlTlZOckJNK1RHTHgwY0VPWVY0ZXNl?=
 =?utf-8?B?TEVRbG0wSGRLamJXQkpPS2pRQTZmUUNVSVBNY0w4ZUFDL1BwbThrejU0S1E5?=
 =?utf-8?B?REJ5VkJKVGFpTjFOZTV3M090RmdqY0FGV0tidVc0d3luTkVNTCtjbG9IcXFm?=
 =?utf-8?B?Z0JEYnoxaklHWG9NRWM0YXZLQjd0dDh3R3lTWWk2QUVlanI2eXFYYjkvRHd4?=
 =?utf-8?B?WUZ2dFM1bmZXVWw3bkxuN241ZWg5L2RkV1p2RWIwWUhYcGZNVEl6akJ0TjJJ?=
 =?utf-8?B?WlF1dTVCYkd5c0wzem12dEJ6bDBJeHdDNXlIZlpSU0V3Q2I3dE0vMDJteUtl?=
 =?utf-8?B?bURoc3IycVQyTCs5VUtFTmYyei9pZ0xOV3B2b3laV1labk1RSHpFcXI0bnM1?=
 =?utf-8?B?WWxISnh1a2txaytUcWtZaEZ1Tk1wVjF4U1lrWXU5Z2tqZ1J0SEFMUDh6WTdj?=
 =?utf-8?B?SVhlZTY5d3c2endlRU1wenpNY1l1blJHaVJOSEJlNlhmYXBra0FzWEZodHRS?=
 =?utf-8?B?OElGUlEyYXVmNHA3ZzNvUkU1UndIaE5lVE04U0VQSkhHempjVklYSG0zNTZE?=
 =?utf-8?B?QmxsQXdsekNOR2NPOWVDb1NRTjVGUE12Z1NsZ2J6cGhpeUNiNGRPM21QVnJ3?=
 =?utf-8?B?bVhYT2taRnpwVmoyczFZYWRjbmd1WU50S0JDWDZKNTZIYzgwYU43SGxXN1RG?=
 =?utf-8?B?T2xlYitTQ29Bd0ZFbzVBNnhXOFBFcmdoSVY3cGVURU5lK0ZaWTV6ZjFSTWJZ?=
 =?utf-8?B?YXBBNVBxdkxnbEVCOHRMOFNhWXVsdGg2bFhZZ3dtdmFma0hmdzloUisraExx?=
 =?utf-8?B?d0RuS0hqWFh5OG13ZE1pZ3JVTzdONmU1MHF0OElVZDA4Y1FCbVAreHNtOW1V?=
 =?utf-8?B?bmFWeWNoNXN3WkJpMUdyQ0llV3J1UWNjL3IxZTB4K281MnRCTTlXRXFoZWxV?=
 =?utf-8?B?Q25Hb2pINUFUaWphb0ZWQmsyY3Y1cXNKYytodW9uMUdSWUcvZ1ZHMnJvTnVZ?=
 =?utf-8?B?SjMxeTNqYUgyVEM3TXlwTGt2dU1icEJtRTFlMmk4YmtvUElCYUl2WVVnMVVF?=
 =?utf-8?B?dmZjSlhGN0dobkZyMk52cjIrQ0lWaTF3dExlSVRRSHNHNDZOaVBlNGhDYW40?=
 =?utf-8?B?UkpLL0lTTEVVYnJLbWwxY2lBb3ZjK0svempVM0VXNHFTclFkOHk2R01lbHcr?=
 =?utf-8?B?cGhTZzNtbSt2Z2tRUmpXeHM2amRvenhNbGRrcGc4Ny8zbUZyMFBuWlVjUG93?=
 =?utf-8?B?c2RadGRXY0cwK3hjRFhkbkVGalo3Vjgvb3Z3cUN5bFk3ZlJ4WWUvRFR6WFlz?=
 =?utf-8?B?bGczKzY2N1lsbTBRdWR4YTFneWtEa204RVVBd0M3SXRIa0gxVnhFdkhkSE56?=
 =?utf-8?B?V1U0bXZ4NEEzMXUwZzdCS3JtdXZFK014QTcvSTF4UldoT1oySHExNnNiMFcx?=
 =?utf-8?B?SmtjKzRLVnNOOE1KMFYyMU0xaW5sSkptQTlieDNLTXNVSXBWT0d2UjI0NWg3?=
 =?utf-8?B?dXFMTXdBb0dEWm1EaC92VEV2L050WW9lYlNNTC92SHM0QVNyTXZlUT09?=
X-Exchange-RoutingPolicyChecked: H2A+i0jSnsQ/bpiGf3yI4FSdDI6AbStFNAPCANr0vw7xI4JnGsKoia0wbv7HV1r79JNyVF5C+77VkBcr6QSvFNG40X71yN8TfWm5ZbD4bywm4iG8bc04HBd+L9HOMcVTbCyYXiG6oJyvODzdPfI8U09HwvwLbWKx7sPjSOgHz824KXdMWc04PNPYc0LRnlNeaMTGd/eSnC9PIs5HdeHM5gtlIbL8f49P7LGw6dSgClDtXqb1yYSZI0i7PkluMuSZJaCKVhN9ykxf+rQa5dbBeyYEctzmAn+W1a5TklKYN1pI226Kcgg9ZGsXPblnWNeb78z8lM/C2tsHK74FdEdoVw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 23de4755-d638-499d-7231-08df5c5d66a8
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6195.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:47:29.0634 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J2uZ0OtdAtjmFufPVWUnPXLhM56Oyhoxpqpqzpbygw8oqmQVnUd7orXGu+/tLNOXBDQpZoNSdPLlkeSVxENvNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9581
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


On 12/14/2026 12:21, Piotr Piórkowski wrote:
> Lukasz Laguna <lukasz.laguna@intel.com> wrote on pią [2026-gru-11 11:12:33 +0100]:
>> The VF/PF ABI version check will also be needed outside of
>> xe_gt_sriov_vf.c. Rename it to xe_gt_sriov_vf_is_negotiated()
>> and make it public.
>>
>> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 14 ++++++++++++--
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf.h |  1 +
>>   2 files changed, 13 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
>> index f28af714e784..8e929e459d88 100644
>> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
>> @@ -1013,7 +1013,17 @@ void xe_gt_sriov_vf_migrated_event_handler(struct xe_gt *gt)
>>   	vf_start_migration_recovery(gt);
>>   }
>>   
>> -static bool vf_is_negotiated(struct xe_gt *gt, u16 major, u16 minor)
>> +/**
>> + * xe_gt_sriov_vf_is_negotiated() - Check if the VF/PF ABI version is supported.
>> + * @gt: the &xe_gt
>> + * @major: the major version of the VF/PF ABI
>> + * @minor: the minor version of the VF/PF ABI
>> + *
>> + * This function is for VF use only.
>> + *
>> + * Return: true if the negotiated VF/PF ABI version supports @major.@minor.
>> + */
>> +bool xe_gt_sriov_vf_is_negotiated(struct xe_gt *gt, u16 major, u16 minor)
>>   {
>>   	struct xe_device *xe = gt_to_xe(gt);
>>   
>> @@ -1067,7 +1077,7 @@ static int vf_query_runtime_info(struct xe_gt *gt)
>>   	xe_gt_assert(gt, limit);
>>   
>>   	/* this is part of the 1.0 PF/VF ABI */
>> -	if (!vf_is_negotiated(gt, 1, 0))
>> +	if (!xe_gt_sriov_vf_is_negotiated(gt, 1, 0))
>>   		return -ENOPKG;
>>   
>>   	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
>> index 89226420884a..5ce119553eee 100644
>> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
>> @@ -21,6 +21,7 @@ void xe_gt_sriov_vf_guc_versions(struct xe_gt *gt,
>>   int xe_gt_sriov_vf_query_config(struct xe_gt *gt);
>>   void xe_gt_sriov_vf_check_multi_queue(struct xe_gt *gt);
>>   int xe_gt_sriov_vf_connect(struct xe_gt *gt);
>> +bool xe_gt_sriov_vf_is_negotiated(struct xe_gt *gt, u16 major, u16 minor);
>>   int xe_gt_sriov_vf_query_runtime(struct xe_gt *gt);
>>   void xe_gt_sriov_vf_migrated_event_handler(struct xe_gt *gt);
> LGTM:
> Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

Thanks for rb, but please take a look again, as I converted the function 
from gt to device level.

>>   
>> -- 
>> 2.43.0
>>
