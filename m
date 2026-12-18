Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC86606A339
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwwN2mUq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A69C112772;
	Fri, 18 Dec 2026 08:24:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8302112772
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 08:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797582283; x=1829118283;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=hHhEZUpNiConuXXQBq3XhRr7hdW/AmMha4STKg1DZBg=;
 b=mwwN2mUqd5KEhznmED/XQ0nEtF0kyjsrynm086Y0eANeStBWba7PUjxd
 PA41U3GTF5M0Y777UxrmQSVlO4+vdGH8H9wdGPwRcKssMXZMLenDBaEjA
 wtIxGFI2yqhgNaVx07cwtL8+zf99B3AiJ97yZjm7iX2fGzTuqqIAgWshP
 mpFLZSXi48CGhczk6XDxzVYfAFNCNtzncLZOdm4olLBxq58/kDWUR2BR+
 dfBTidM5Lbwv3UtmwgKL90wIR6UKPBY2nVL98ansvZGagn09SE88pvdlf
 aXsDy4XED1tQBxcVeoMmMXJlT6vMbkONKrDHCuzDhjPg85MA65Qm47t1C w==;
X-CSE-ConnectionGUID: YKLqm/cwTOadAk4cUq8s/g==
X-CSE-MsgGUID: lbUp5ZqmTtic3UHoH/M1Wg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6740018"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6740018"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:24:42 -0800
X-CSE-ConnectionGUID: +bBW8+aaQrybSvTBUqrZFA==
X-CSE-MsgGUID: v/NeqwT/Qk+z9VTF8msdDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18098597"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:24:41 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:24:40 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 00:24:40 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.68) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:24:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bt/SJsm+ld/PNoB3M/eOKB6v4JNmhfFjefkK+xQPoR25JuyCIcpRqAluNXBpdFR7mgw3pCBCZ69MuTiCH6yw7V/x3WSlBi5gOFkCAZ3pL/64vAjMba0euucS7aGL10UzdBP74JnQtUs48HGC0o12FbtJBJLddtqpS/OLRrArFTpb1surWq/xDjC646KaMf8T8yZ4m4KbUJs/UVQbwtYkfOZLTJpfzb3E9jSb/a/ZTRC1yOf/79LHt/B1U1dH3IQoJRGTBa4+nJvN+KMtSvzhi0VyWQgISd0eh54z1ntsf3+dSYfO1vvrVSK4QshtWYGofyGKilLLmUjKGyhs8OqpCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hHhEZUpNiConuXXQBq3XhRr7hdW/AmMha4STKg1DZBg=;
 b=AS9t8rnajZw15SCiREvDapcpIZ+kDpgbLNf05EPgaGdBfM7UFintLAY36vZi4qwFj3/XLPL56ZNDXfMDSTHyQ4iEhp/NOiRhgGHfxJP+nxmQsyLTUJQhQ/wagN+y8ahOI+QDSuR8a/N0m5GoaNtPB3I8tlAuECWPtDXFY5BGf2mjFxmkRv6iy0SDHj3WplmNAGIwGH401r19tZ19V1q98MyB7k/LhbQzypdiFfngDqstiAWQ507BduPaClr5LD/FyTrSO2+WNDR6uI1f6XQLKuOb8GexMbE21Q6LDTCDkKkOesLIZ5lcagT0QJ4LbkSfpivNp5w7V5tDTAOrfPDWzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB6195.namprd11.prod.outlook.com (2603:10b6:208:3e9::8)
 by LV2PR11MB6047.namprd11.prod.outlook.com (2603:10b6:408:179::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 08:24:31 +0000
Received: from IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391]) by IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 08:24:31 +0000
Message-ID: <60c761e3-af0d-496a-87a4-ee3529de011b@intel.com>
Date: Fri, 18 Dec 2026 09:24:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 9/9] drm/xe/vf: Report page retirement status to the PF
To: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Winiarski, Michal" <michal.winiarski@intel.com>, "Piorkowski, Piotr"
 <piotr.piorkowski@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-10-lukasz.laguna@intel.com>
 <DM3PPF4C59643280B05272815608C8734C3815C2@DM3PPF4C5964328.namprd11.prod.outlook.com>
From: "Laguna, Lukasz" <lukasz.laguna@intel.com>
Content-Language: en-US
In-Reply-To: <DM3PPF4C59643280B05272815608C8734C3815C2@DM3PPF4C5964328.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: WA0P291CA0022.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::22) To DM4PR11MB6214.namprd11.prod.outlook.com
 (2603:10b6:8:ac::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB6195:EE_|LV2PR11MB6047:EE_
X-MS-Office365-Filtering-Correlation-Id: ddfbb7eb-7721-48b2-932b-08df5ce05665
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261026140227099003|261102123227099003|261028144727099003|261026121527099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: MG01JWfLCGcg2xe1fvnxmkJYx3NTtyGWs4eV996bKJpdRhaWSW+1LOb0DzclCVhsfOVQg1cWFbrjzZzovX3xrjz4V3bf3oA3FEYkzT3vEcqAh8rqAssjy401xdosZbg9QU2CUnJnBuMsKW2doyrI1/ZIMTT3OiEJ940Z8HmoqH1BgPxpxUp/zYCdNslckYRwlytVeL5q7HborCaPFID4RmsQW5baJgH2WakpvH6qOUtwTny+kNIXc3So9n33O072z8u2vDr4t3paA3uU//xeQao0JO0EYOVdi5MROCz486adEV0cRIAHg9q4h5vSVSnjCThA8Ff/woaywkdlL9hnnwjaLSLBjCmHa0eQVkRsPDHXlPJYwvxb/iQTdfoqeKWqdTsswxYXQ8OX+ffUXjrD6iV2ksX/hrEK8qNeAIbf15DAwzPTiiBzaO7+BfUn57sheZcdjq7jFi7uYON2ntmKvVUOi9dNc7HfdrR+s89bW2hHT5ekfh/Q4XjqjomVteoy9ov+9l9PWPjoXN3rcMq0DeXJPFSoc6GxePX8UVpKY8Sl8btmJ6E+Xw4CObiUFvTmjEj1ro51mwmUkLJLUjDXCYFrcSs6qAxnczfVY9exH0i1lvnty62uENx1ZunajF0B/5xtK0d2RMzIjP3E/kGl/doi7oTF+BWPd2lHJlIszmE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB6195.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102123227099003)(261028144727099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N2RUTWlabkVTZy9RQThVMWxRdXhwUVJVVS9OR2ZiaVJDWkN4VzRhT25za2to?=
 =?utf-8?B?WS9wNTFYTTY1bzNIQThkKzVRL1htTnFuSmdaZHgzZ2FuaisySGx0ZEw5emkr?=
 =?utf-8?B?WkdXYzFKRDd6dkVJVDZoRmE1SlhCdEJmbmRmRzVBckYvcVBaWlhTS1R1VDhw?=
 =?utf-8?B?bEo3cnpIMFNVanFsbC9odFhMN09Rb2NOK2F4VEYwUVZaWmZ1SGU5ODdBQlFK?=
 =?utf-8?B?NnFra0hBODZEVHZsWDd1bW5UaGlhRi9DVk9nVkpmWGlEbk5qc3F1eUhjaHMx?=
 =?utf-8?B?QVJidXc5S25CekxrSmlhWURKTHdKOXNsem5sd1J1R2p6WVIwS3JmNmJEU3RL?=
 =?utf-8?B?ZmZ4S0tUZEVxMVRObGU4MnNjNlJTRy9BNWFKeHBGRVV0QmJ1a2pHN013NHY5?=
 =?utf-8?B?dDhPZmF6dURBOHVyY0tFdUVsc2h0NlRaNmlobFB3OFo4T3dmYWtZTWdQWTBw?=
 =?utf-8?B?WTdRNFN5ZDY1VmM2aVZPNVZweHFzdHI0MHVpVVRSU2JSUmdCdFlHcDUzYzlX?=
 =?utf-8?B?SzNCUEc2Nit1WG8rQjZoNllzS253bFFXZyticktSU01PV3YzUngwOXpVUzhi?=
 =?utf-8?B?UkhVeC83NHBjem1LN203S2NnTk5XRWlUbm1MS0NHVXNUakREUVo4U2FRNlkx?=
 =?utf-8?B?OHlJcUFoV2ZHeWlqQTJKN2x2Y2ZlY21lRTRDYXIrci85b0x3TmNvNFNwbENv?=
 =?utf-8?B?NklWdk9YdXR5blRLZkp0VWxwSmlOUWlobXAza2hNNnNKeTROclJ2eThWRlVa?=
 =?utf-8?B?L3N5R1NIUis2QlJ3QW5uTkNOajBFekoyTFd1TUlRSUs4MHVVK3VZUXRoQkVn?=
 =?utf-8?B?dXNNVURXMklzbExIS21BWW1YVk15MnVHYzBFaWdEM2FNOGQxQzNaaVQrZHFy?=
 =?utf-8?B?WkVYbjgvSkdYQUxOdnh3Sm15MGtCb1FXL04zTnIvUDY3cFJGdEsvNzNKNWp4?=
 =?utf-8?B?VDZuTXpVNzd1QzdDbEFUcTVTckw1c3QybDNKcVpEVTQ3MjU0eUYvRUljakg2?=
 =?utf-8?B?cGQxcUxCTTZMQzh5UitGWmQyUldHN2lsalpaRHVsREVCNUs2NHJQUm5MSndC?=
 =?utf-8?B?V1F1TG1wVVJJZXBWMzg3VWtrajgyQ0pPV0lPRzZJcmpyMkNjUjdiMHRiS3BZ?=
 =?utf-8?B?NUlXVHlJaG5SSitpTlNHZ0RCd29XYTY0d0FOa3J0bElhL3VmbG5NNllDSjVQ?=
 =?utf-8?B?MXNlaXgxd3YzbFk1WUhlbWVpcEpKL2E5dnQwdjRBelBweDJKb3dqNUx0VXp4?=
 =?utf-8?B?YW1yRXo1ekovM3ljTVpFSkdvNGhNVXVMWm03WnFGQUlGK0Q5QmVEZTFMdzRq?=
 =?utf-8?B?NGZweGZUOCsxd3ZLcE8wRmp6c3UzR0lLdnZvc3dPL094ZUtUcnM4dHVTaU5s?=
 =?utf-8?B?cjZwWFhKd3I3TTVtRGlkUmZqWmlZRHdoUXFlOVBsVWdJNlIrZjBXNHZNcHdC?=
 =?utf-8?B?ZmdKamVMd2k2V01DU3pQWTd5SnNYL0gvSy9vRTR1dk5uK29QelBxUWlNZ0RR?=
 =?utf-8?B?MXJFL09JTmVUK0RHZ3lydGNDNURoRkZoQWRnSi9jcGVzNk96cFdYcXVoeFNz?=
 =?utf-8?B?SHhJRDlZS1N2KythLy9vbzBseUJMRzFHYSswR2dqUmFHc1lEbjh1VlJ4TGNB?=
 =?utf-8?B?RWtPQmdNSXFSdVJQR1BuZ0FWWjkwSTh2WE80NFJHa2RJczdFSGNTV1RQbXhm?=
 =?utf-8?B?a1BvazlQTVc0SzdUQTdOMkpMbXdhUk5jZUFYQ3NKZ3Vsa2NqL1ZHWHlmN3R4?=
 =?utf-8?B?QU1GbGgxbFhqNWhqSDg1dnBWY3hEY0xYR0FyMkZuQkRmVXpOQnpXNzFQSS8z?=
 =?utf-8?B?VENHMkd3UW1RNkFqYmhQWlAvejZCSDlCdWZ5NDh5T0RxZ292Rm5pOVVFdVRH?=
 =?utf-8?B?TnhTODc5ajBDR0tFYlpsZ1V1MnF3VU54MTNFNGVDWE5TWjVrc3lhTFZObEVp?=
 =?utf-8?B?WmFyd0ZtZlVKcnd2dERUL1NiK2tyVGNYUUx0UzdZbVdsNlU1SWxjSzRtU051?=
 =?utf-8?B?dUpoRG5oeWNCRGN3elc3aFZ6Tm56Y1o4S0tsRU1XUmlyWFNFQlFpY25BNEh1?=
 =?utf-8?B?cUlycjBjKytOdVhwVXVmaEs0YjZOUXhMbndYSWFGTFhQbW45Y0tLSElac3ZJ?=
 =?utf-8?B?SzBJRkFNTWttd3FGNWZBMktSaWdNajZSVG9OUUxyalhFYXlBK2NzUGlxUElB?=
 =?utf-8?B?WFFaYUNPcCt0S0tkR2phQlNKbGJDTDBVUk5Gek1MTG54V2I2a0RDTTRjMnlm?=
 =?utf-8?B?cGk1RHlvcHN0eDZZcU1qZFMzaUZBMzVBV0oyenNDejVFWGNVNFN4dm53S2tW?=
 =?utf-8?B?YTNOSy9kQ1RNWEJlNTdjTVBFVXpoUGlyMEh5QSt6RXJ1UWRmNmJJZz09?=
X-Exchange-RoutingPolicyChecked: ShhoERvSHHmmhTLfsbeUbYcwSlD+hJ28+JVQwShI/fzvXEOROd0cOAft7tNCYkglYvZIZ2X0ZEdejdAz0G/drrKio4xUmJIMq46QhtP+QhbUNTmYalkkP2jPj+0trda/6vVRd7nCM93HmS3GhXW9PUlubrnwNZIhNtn0Mp5fU5XOxRhmUkAnubUuJ759D/nBwjWviPOBvqB8suI8EdPWloGHozAFhG1A1z/YCeLXpoLZn8X5KQJyStCyVOuQWnqtZ2zOlPFaMFha23WFBsaAJ9NyXRIgTw1fQROhzxqUNrcxDMXWomTqztdq2yBmfNjShCZnD7P/K+XeuDCwdGyfJA==
X-MS-Exchange-CrossTenant-Network-Message-Id: ddfbb7eb-7721-48b2-932b-08df5ce05665
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6214.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:24:31.0466 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QoWudcplZCqDhzzm3nuruffq6iVQtqSq1hTBlLAQSQDHI7Qjl9TSx0f20qHfiYk7B47i0EcyZGK8wOdEbwtKVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB6047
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/18/2026 07:37, Upadhyay, Tejas wrote:
>
>> -----Original Message-----
>> From: Laguna, Lukasz <lukasz.laguna@intel.com>
>> Sent: 17 December 2026 22:14
>> To: intel-xe@lists.freedesktop.org
>> Cc: Winiarski, Michal <michal.winiarski@intel.com>; Piorkowski, Piotr
>> <piotr.piorkowski@intel.com>; Upadhyay, Tejas <tejas.upadhyay@intel.com>;
>> Laguna, Lukasz <lukasz.laguna@intel.com>
>> Subject: [PATCH v2 9/9] drm/xe/vf: Report page retirement status to the PF
>>
>> At init, the VF reserves the bad pages received from the PF, but the PF never
>> learns which of them could not be reserved.
>>
>> Add a helper to send VF2PF_PAGE_OFFLINE_DONE and use it after the query
>> to report each page that failed to be retired. Pages that were reserved are not
>> reported, as the PF treats them as retired unless told otherwise.
>>
>> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 43 +++++++++++++++++-
>> -
>>   1 file changed, 40 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> index cf8817e8ca2d..975ae7f246c4 100644
>> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> @@ -49,6 +49,39 @@ static int vf_reserve_bad_page(struct xe_tile *tile, u32
>> pfn)
>>   	return err;
>>   }
>>
>> +/* Return: 0 on success or a negative error code on failure. */ static
>> +int vf_send_page_offline_done(struct xe_gt *gt, u32 pfn, u32 status) {
>> +	u32 msg[VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN];
>> +
>> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>> +
>> +	/* this is part of the 1.1 PF/VF ABI */
>> +	if (!xe_sriov_vf_is_negotiated(gt_to_xe(gt), 1, 1))
>> +		return -ENOPKG;
>> +
>> +	msg[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN,
>> GUC_HXG_ORIGIN_HOST) |
>> +		 FIELD_PREP(GUC_HXG_MSG_0_TYPE,
>> GUC_HXG_TYPE_EVENT) |
>> +		 FIELD_PREP(GUC_HXG_EVENT_MSG_0_ACTION,
>> +
>> GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE) |
>> +
>> FIELD_PREP(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS, status);
>> +	msg[1] =
>> FIELD_PREP(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_VF_PFN, pfn);
>> +
>> +	return xe_guc_relay_send_to_pf(&gt->uc.guc.relay, msg,
>> +ARRAY_SIZE(msg), NULL, 0); }
>> +
>> +static void vf_report_page_offline_done(struct xe_gt *gt, u32 pfn, u32
>> +status) {
>> +	int err;
>> +
>> +	xe_gt_assert(gt, xe_gt_is_main_type(gt));
>> +
>> +	err = vf_send_page_offline_done(gt, pfn, status);
>> +	if (unlikely(err))
>> +		xe_gt_sriov_notice(gt, "Failed to report page %#x status %u
>> (%pe)\n",
>> +				   pfn, status, ERR_PTR(err));
>> +}
>> +
> For user layer, reporting stats of VF retired pages then will be handled by PF as clubbed with PF bad pages reporting!

Correct. I only log reporting failure here.

> Tejas
>>   /* Return: 0 on success or a negative error code on failure. */  static int
>> vf_query_and_reserve_bad_pages(struct xe_gt *gt)  { @@ -60,7 +93,7 @@
>> static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
>>   	u32 *pfns = response +
>> VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
>>   	u32 count, remaining, num, i;
>>   	u32 start = 0;
>> -	int ret;
>> +	int ret, err;
>>
>>   	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>>   	xe_gt_assert(gt, limit);
>> @@ -99,8 +132,12 @@ static int vf_query_and_reserve_bad_pages(struct
>> xe_gt *gt)
>>   	if (unlikely((u64)start + num + remaining > max_pages))
>>   		return -EPROTO;
>>
>> -	for (i = 0; i < num; i++)
>> -		vf_reserve_bad_page(tile, pfns[i]);
>> +	for (i = 0; i < num; i++) {
>> +		err = vf_reserve_bad_page(tile, pfns[i]);
>> +		if (err)
>> +			vf_report_page_offline_done(gt, pfns[i],
>> +
>> GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED);
>> +	}
>>
>>   	if (remaining) {
>>   		/* PF must make progress, otherwise we would loop forever
>> */
>> --
>> 2.43.0
