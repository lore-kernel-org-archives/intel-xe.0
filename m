Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9065F608DFC3
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 19:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e1MCyfYR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49F5610E667;
	Mon, 21 Dec 2026 19:01:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 559FE10EE69
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 19:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797879704; x=1829415704;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=S2XT/CL1LntJcQIEPmi1InLfM+SSgk3cv/53G5Ys8Wk=;
 b=e1MCyfYRmOEGXOs3VslfpvnUOc+C7OvzWVO6M3avppaV1JHdJptFcbBn
 yAjWaCnEblStLtSTPy5YsktV5bq5TZI6naCKsChYY39LHwaLkEiJSh9+4
 3iEYOvM8rQCkLSm11APq6w9671TByjcnDX7b0rrFXh/5OPTGwcKS21w3G
 bBbtWwu2CZgRIP/eofGSc7q1FPzF+5ftMQUTtWZa8qVpAbKucCjNo3ZHV
 N+UbWGbwrv2SCn9TEjTpdjSigKhp+76y2Jd+cdQkzwyRrm8FUBmhzm+MH
 qKh7vL24svxc99Iuw0Rhku/E6wSJLkFGwbjgZT5KZFfY3bRbv/cORlSMH Q==;
X-CSE-ConnectionGUID: bI+aPDpuTFi/KJm6rR/ypA==
X-CSE-MsgGUID: u3EsWoeRTIWCWEK1JrL5iA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1733954"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="1733954"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 11:01:44 -0800
X-CSE-ConnectionGUID: n6MdIJM9QLKM9zDGIEdENw==
X-CSE-MsgGUID: ZAQErtRSRkWtyVQ9LDxfjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19366303"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 11:01:45 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 11:01:43 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 11:01:43 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.56) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 11:01:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GdgjG3axapIcVQvvep6yYfgy0CvqNjN1S4KFGCMLl7Q6cQmuTSrD648v4CUFX8ceuWMWoB7CsExs0cZz4B/riNowfoB0tqM+m5GUd+rHRh+DWtXTq3mVxDNK4HsJ2530kaumxcTtyGw4vVp2G7o4B45L6beaBcyIcEzCy5nd6C1zmtcXdSMLAu7hwVAF4NVNtf4eRVs1LhxSuTZgPv5Q5XGj4oCP/o0DgR4kXpffHbLlV59YKnIKDnBipux8Pg1BDGoTaNHrMbmY0nFqzpFznQ/u+zgWKmlMpaLlKHqrIm/FMuOIRmtSJIVEEIoE03N6tVsgaBeZQyaCGqiXESG2lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KdUGKdg/0+Ev7+c9hrUYnb60ranC7xJfPyoHOHu47ug=;
 b=GH9fImsf5qJXjceeuSkWriFRG1NPMAwKmblzsl5JEU2MSxrYch+9x8CVtUM4y9JF9KfHha/toRZy8TZA7ykiAEhEjjt5YX7o4SAU9LCtcBUZ76gWsIyduj0eDZ9hUEnYw28dQscL12E7kvtVviw51LVfZf2momcK5gHBJMOBfvfw3upSy36HA+e1w8wKJAgbveOzs+ScCgaiIe2DPts3pmcZsfCTcCTaxgPne5GWTxNr5n4gc7NICwI82Dr210guYPxtkBZsrW81MjCpUnYcfJoVME0SgA6is9wHaOXsXsW7danccJtXfr/GywmjjAcM3LjHLYb1U4FmbutfDhmLmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by SA3PR11MB984635.namprd11.prod.outlook.com (2603:10b6:806:5a5::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 19:01:39 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 19:01:39 +0000
Date: Mon, 21 Dec 2026 11:01:37 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Harish Chegondi <harish.chegondi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <matthew.d.roper@intel.com>,
 <sujaritha.sundaresan@intel.com>
Subject: Re: [PATCH v2 4/4] drm/xe/eu_stall: Apply and revert WA 14027054324
 in open and close
Message-ID: <ayl3kbsIDmFVReBx@soc-5CG1426VCC.clients.intel.com>
References: <cover.1797839857.git.harish.chegondi@intel.com>
 <ee3f376ca651e2ef46d27e43a9cd9f9b8a874ac6.1797839857.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <ee3f376ca651e2ef46d27e43a9cd9f9b8a874ac6.1797839857.git.harish.chegondi@intel.com>
X-ClientProxiedBy: MW4PR03CA0024.namprd03.prod.outlook.com
 (2603:10b6:303:8f::29) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|SA3PR11MB984635:EE_
X-MS-Office365-Filtering-Correlation-Id: f9097c19-e775-4936-0f0d-08df5f94d7db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|22082099003|18002099003|260925022911599003|260925021311599003|261021121427099003|260925021911599003|261102123227099003|261009223027099003|261028144727099003|261009220027099003|261009221727099003|261009221227099003|261026140227099003|261021135927099003|261026121527099003|261022105027099003|261022075727099003|261021123027099003|261009223327099003|10067099003;
X-Microsoft-Antispam-Message-Info: X6xYs+OUt0mMXNvUhxINqom+09J75c7S7CS/cxnkohpXVo0iweFkn5fCMBZWEFvKjI7A0/IgZC0Tid70+W5MuqtjGLQDvWbFNmdKdAQI3eT3JCHBJmm073AodrlUw3gJsIATmckkEp5ibb28Iqm7YOndL45tFugyKOPXkbmkbbqIgFjgNJaosF8rXUTCfyf5N0/nE2LulOgKvv3whWnlfvkMipRk36nHpocXdiULV4XBhmYolPruTnKpLUm8eWfbC8i/fNXkDHXTRZKZ8+nswjnFY0vxPsjN+vrrBxdpqGVfrHf0RF9c+naHX+bsZvHPz/NHR3J82sWbk40BOsMlOWtLcDAG4/4Z2bPdYZG1WyyDEx2fMbdiMJftWYXZSSpUaIN3OLikK9OXQAz+uGurjICVhVDrmS85xvCsGxkEoMc++/d/hMoVGfd9egBJlkpmOH1jR4K4zZpypPIi4qXyNgh3PNp4UvWSpNw1mm5xtfmuAEr6PbSqQZynHlXOgfV5nNBFmvzdoJtKjHjOhYqAuVxcvKAjulz78C5l5s2xf/cH3gOzBiL7tK+tLVWdC4qNQk4ETjhE2UEjsRXiwt48hLR8LIn+SQPNrW2f7P6N1wg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(261021121427099003)(260925021911599003)(261102123227099003)(261009223027099003)(261028144727099003)(261009220027099003)(261009221727099003)(261009221227099003)(261026140227099003)(261021135927099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021123027099003)(261009223327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NEFudmVYTUQzRXd3SUMvVXhBWVovZ2FnQTNCazdLQ2ZGYS9tb2k4OFMralRt?=
 =?utf-8?B?Y3FmZW1YVlgydzNBdEEvcy9RcVo4WUNpTFZ4SkMwUkhDYldHc0RmRlNob1pn?=
 =?utf-8?B?NktVTk1nOTQzUjQ4Uy9xZXQxTlpURFhlaTV6Y1lTY084eWloQUI2SlN0UFcw?=
 =?utf-8?B?T2htb2NnVkxiWDFhYTZkektoRTNSVjRDMHVYcFgyWVFTNWE0YjBSbmNpSHJa?=
 =?utf-8?B?QzdKNUU1ZFIvT21aQmU1YkUrRnMzbENmSTRiMUlTV0pBZk13TXJZYU8zT3hp?=
 =?utf-8?B?MExUbXpPdlRXTldRNndwbTVzRjB3MWJaV25IclVaUEZBOENXUHJ1cU9Pa2Jw?=
 =?utf-8?B?M3RCaU5pMkE4dHdaVWZSQTlUbm00MlEzZVhNSmlRMkwzd1FsYzJUTVUyYkZW?=
 =?utf-8?B?NDVGRFFCbWFNMllqeFZVanEvYjN6K0NsM29RU1ZDam1wRGxSU1JrcGU5K1R0?=
 =?utf-8?B?RnhTdFIvbGZiNEM5VXR6MWJSZHpRNU5ZaERRcktxYlFXTVNwSUtKUGdiaUdy?=
 =?utf-8?B?QjhES2l6QXdwUUo2MTh1Wk9GeHZOTzd2SWtkdzQ5dUFST0xiQmcvdkNnWGNG?=
 =?utf-8?B?L0tEd3VnZ0I4c1lLYmljQUhGTHNsM0NBRXlOeURzVnpaMUkxa0Z5dmV2SHNh?=
 =?utf-8?B?aEpyZHVUQUhqbTJ5K2g4Q2RObVlyWmladFA1T2JvSU56SWFUNlg4VnZ5ODkx?=
 =?utf-8?B?dXZKL1dCYlFSK1d4aThPbTJwbEtTVHFlT3lRN0YvU201c2Q5alVvVkFOREdN?=
 =?utf-8?B?RzQwd242R3pMeCs4R3NzYmlOaEdsMFF5OUY5T3VKNTMydVdMR2FnQlE4Q3Ns?=
 =?utf-8?B?UkdscE5sRjNodEdUem5jZU5MN0lkTk9raFpvVUsxZkMxRU93TDMzV1lGeHhG?=
 =?utf-8?B?WG5JdVV6K3VtSWpVOXgxa3EyOUZrM3NUa2lNRUR5SXNlNDlxUHAwbjlmbkVj?=
 =?utf-8?B?MXBLWUJUcnJNYmU4Z29IUk9sUkhUZ3F1eCt6WDlDekJGdHdmMk4zOFhSYzFR?=
 =?utf-8?B?QTY4Y3BqR1JjQ2FMdW1oZkxiNCtneElYM2hRUjA5Ulh6ZGx4RTdQSVhsVTBv?=
 =?utf-8?B?alRNdnl1VFQrU3gyUXlXV1lsSCtkREJmc05qNW9nc3BlNndtOU9VK1hoS3pw?=
 =?utf-8?B?SzVTSEFOOTlkaU9XRXFpd3FPSks4NzhJUzV3K0RHUFlSZ3RnSHdWN2IyOTFS?=
 =?utf-8?B?eklHZnZyekYrQTVBd0ZSdTN6YnJqekJETVo2L09zZlZXbUJIbWVESWRnL0ZQ?=
 =?utf-8?B?ZStDVUVMKzI0cTAzYW16Sk1hYlZsVU9aMU5Uc05sNHN2N0ZMN044M3IzRmwy?=
 =?utf-8?B?V21KSXlGN09RUTdEWDhpd1Zaamc3QVRkN2xaK084UnNJUDMxVkJIb0tuVXJD?=
 =?utf-8?B?K2dBd1dzeEZrUm1XUk1hdlp6YzVvMW40SHZxNnhLdlVuenJUaVhGanBiREh4?=
 =?utf-8?B?aVdnTUZqWnc0RUpUVkVtRTY1NzlRdWx1V2tCUFJRdkhhdEU1bFQ1TEYvT2Np?=
 =?utf-8?B?MUFia2xJS0lTM2lCS05oK296azZtTGxrd2s4YUlCbndZSWtTY3NrODZWQ25O?=
 =?utf-8?B?a0QvSXlLQXhKQzN5aVNvK25HaTNvYkpXSDVqVDVpcTA4VXV0OEZRMzk2T01H?=
 =?utf-8?B?T1FaMUhmMWJ6azBiU1dyWjVsTEQ5T3E3QnRuSERwMVFxVTZ5ZnpjNFVYNVZp?=
 =?utf-8?B?dkQ0NFVzbGlpalhmNXJkVEc0cCsrVFVSaFAxZXR1T1IvTlFoRFg5cDB6YzFS?=
 =?utf-8?B?T3o3WjdEbk9MYVZUdmNCcnVKL2FOd3liQWtQSWRsQmJwdVd2cmJaZ20vWUpC?=
 =?utf-8?B?aVF2cjR1K1NHRzJjQUxqSHhhV1FIZWU2YTd2UHFITXN6T20raU1KemJ6Q2hJ?=
 =?utf-8?B?VlJSR1gyRU9lTm5oRnlGczhzV3FUbGV6S2VHTlg5aEZsU2ZPWWxENmtWS29U?=
 =?utf-8?B?SFUyM1d4T0JqVlZNRVJXZHB2ZDZMMDFrbE12dkVnMjhYalY5cUdBQ2ZvMG1Y?=
 =?utf-8?B?WDZJWThOZHQ3bkQwRGFvT0xrWkw3WVkvNC9HdHkxZXY3MThBV041MjBJa1Zm?=
 =?utf-8?B?ODNOWTRHQ2FRTXlzVlRUVlh5Vjkwc2RVd3pSQkFYRnl1ektyeEZhSG5pME03?=
 =?utf-8?B?YU92ZlROOFNzNHlQbEpGY2gyMHB1OSttbm4vN2dWdjhxMFh4ZmN5eW9YVTdm?=
 =?utf-8?B?Q2gwM2d6a0NJVm4ydFo2TEQxcVFHU2dNRTdaam5zbVI4QkFuTWZDTTN2TUM2?=
 =?utf-8?B?YlhubDFjbm90RGRpbjNwbW14K0FqTmJMQlgvdUtUVERJd21TMUdzblVxcHpX?=
 =?utf-8?B?UFFYS2tWYUt4R1RDTW1CSW1iRWNjVmVHb2dtOWlHN3hkZ0Q0Sy9kUVdaUkVW?=
 =?utf-8?Q?moNYm/aZxmi+MUT7P+GOpLTGnIR39npDctHtG?=
X-Exchange-RoutingPolicyChecked: NqMN8LcxskFgIQZPzV8eQ/jM/tiAiWPjmJZjZBY2m5jeceZYJH2xBI5+ckbPSxM2Yg6J4ILdtFS5UXIx2xaos0RQaYJW7lkCPiiwcz9/D3aN38TULuuKtOl3PKjHhRJ1VBuah4kfXWgTeDuFmvL6HTvUssO4dzDj/tzbzdGv9pczTVgq88bopcG8f69bwGI8Ycq5RSvqcxt6vYgwNts1yWj+8+aKcbB4YigMK60n2VdYDHi5zElqekTXdose0Ur6TKwmHKU2AD4znjGZE+OyWLuBgOi/k3tzpBuTiTrIBT9zjgUC+37xcO+u1dffr5EItyOuQuZ4ZM3b7awUCg+hCw==
X-MS-Exchange-CrossTenant-Network-Message-Id: f9097c19-e775-4936-0f0d-08df5f94d7db
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 19:01:39.2663 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t/0H454KAqYXhi9PP5MSt9Wjw0CUb+X/dAxc0fqHSy8QaF4bfDMAXN99AwnW0JE3fdW+oRF7TEFr5gfVlCpP+C6Oi5LSxSNnMxTfNSoA7eI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB984635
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 12:19:38AM -0800, Harish Chegondi wrote:
>Apply WA 14027054324 in open() instead of enable(). This WA should be
>reverted only after all the EU stall data has been written to the
>memory buffer. Since EU stall data can be written to the memory buffer
>even after EU stall has been disabled, revert WA 14027054324 in close()
>
>Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
>Fixes: a1e4e62ebc79 ("drm/xe/eustall: Add WA 14027054324 support for graphics IP 35.11")
>---
>v2: Addressed review comments from Umesh and issues reported by Sashiko
>    https://sashiko.dev/#/patchset/cover.1797621892.git.harish.chegondi@intel.com?part=3
>
> drivers/gpu/drm/xe/xe_eu_stall.c | 55 +++++++++++++++++++++-----------
> 1 file changed, 37 insertions(+), 18 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
>index 59040a365568..dcc85b99930a 100644
>--- a/drivers/gpu/drm/xe/xe_eu_stall.c
>+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
>@@ -694,16 +694,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
> 	u16 group, instance;
> 	int xecore, ret = 0;
>
>-	if (XE_GT_WA(gt, 14027054324)) {
>-		/* Request the firmware to apply the workaround and wait for an ACK */
>-		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_ENABLE);
>-		ret = xe_mmio_wait32(&gt->mmio, SWF_SCRATCHPAD(0), SWF_EUSTALL_MASK,
>-				     ACK_EUSTALL_ENABLE, FW_WA_WAIT_TIMEOUT_US, NULL, false);
>-		if (ret) {
>-			xe_gt_err(gt, "Timeout polling for EU stall enable ACK from firmware\n");
>-			return ret;
>-		}
>-	}
> 	for_each_dss_steering(xecore, gt, group, instance) {
> 		write_ptr_reg = xe_gt_mcr_unicast_read(gt, XEHPC_EUSTALL_REPORT, group, instance);
> 		/* Clear any drop bits set and not cleared in the previous session. */
>@@ -755,6 +745,26 @@ static void eu_stall_data_buf_poll_work_fn(struct work_struct *work)
> 				   msecs_to_jiffies(POLL_PERIOD_MS));
> }

Moving the WAs into this helper makes it harder to read the error 
handling during open. I would drop the helpers for the WAs and leave 
them as is in the calling function. The helper for reverting WAs is fine 
because we are not handling errors there, but I would drop that too.

Sashiko's comment on draining can be postponed to a later patch since 
the draining mechanism is still WIP, but the reset/suspend comment 
applies to this commit too.

Thanks,
Umesh

>
>+static int xe_eu_stall_apply_was(struct xe_gt *gt)
>+{
>+	int ret = 0;
>+
>+	if (XE_GT_WA(gt, 14027054324)) {
>+		/* Request the firmware to apply the workaround and wait for an ACK */
>+		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_ENABLE);
>+		ret = xe_mmio_wait32(&gt->mmio, SWF_SCRATCHPAD(0), SWF_EUSTALL_MASK,
>+				     ACK_EUSTALL_ENABLE, FW_WA_WAIT_TIMEOUT_US, NULL, false);
>+		if (ret) {
>+			xe_gt_err(gt, "Timeout polling for EU stall enable ACK from firmware\n");
>+			return ret;
>+		}
>+	}
>+	if (XE_GT_WA(gt, 22016596838))
>+		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
>+					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
>+	return ret;
>+}
>+
> static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
> 				   struct eu_stall_open_properties *props)
> {
>@@ -806,9 +816,11 @@ static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
> 		ret = -ETIMEDOUT;
> 		goto err_fw;
> 	}
>-	if (XE_GT_WA(gt, 22016596838))
>-		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
>-					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
>+
>+	ret = xe_eu_stall_apply_was(gt);
>+	if (ret)
>+		goto err_fw;
>+
> 	return 0;
> err_fw:
> 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
>@@ -878,6 +890,16 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
>
> 	cancel_delayed_work_sync(&stream->buf_poll_work);
>
>+	return ret;
>+}
>+
>+static void xe_eu_stall_revert_was(struct xe_gt *gt)
>+{
>+	int ret;
>+
>+	if (XE_GT_WA(gt, 22016596838))
>+		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
>+					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));
> 	if (XE_GT_WA(gt, 14027054324)) {
> 		/* Request the firmware to revert the workaround and wait for an ACK */
> 		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_DISABLE);
>@@ -886,8 +908,6 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
> 		if (ret)
> 			xe_gt_err(gt, "Timeout polling for EU stall disable ACK from firmware\n");
> 	}
>-
>-	return ret;
> }
>
> static void xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *stream)
>@@ -896,9 +916,7 @@ static void xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *stream)
>
> 	xe_eu_stall_disable_locked(stream);
> 	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
>-	if (XE_GT_WA(gt, 22016596838))
>-		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
>-					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));
>+	xe_eu_stall_revert_was(gt);
>
> 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
> 	xe_pm_runtime_put(gt_to_xe(gt));
>@@ -1000,6 +1018,7 @@ static int xe_eu_stall_stream_open_locked(struct drm_device *dev,
> 	return stream_fd;
>
> err_destroy:
>+	xe_eu_stall_revert_was(gt);
> 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
> 	xe_pm_runtime_put(gt_to_xe(gt));
> 	xe_eu_stall_data_buf_destroy(stream);
>-- 
>2.43.0
>
