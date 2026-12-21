Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80570606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 14:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nKnSfXuB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4912210F6D7;
	Mon, 21 Dec 2026 14:37:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B34A10F6D7
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 14:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797863868; x=1829399868;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=jkA5QusZhGvYbtLoVVmS0jBORHjP7t0sxIsJBxnRYfc=;
 b=nKnSfXuBcQ66P6HVyeCzAWVwP1N2tsVt6zD2aoYwrUCqZ5yM1EH7Fm/D
 nA15cDxbuN0W4VU1rI89FgrjknmCCPVK+sGH2Q3vd+M7pXuGWRNmkw9Ra
 Y/IefJtk7MT1BaZ/x3eO88LJwNR74d3gJ7QWEgXQt2tozI+N2lfKpXWfm
 i6zOAL8B/LQmhz9Y3+m7h8FId63pkG0XppyGpe+hNczxuRr1k5IfrurZI
 zqfv02WJLreYA0xydKw3eUdNQBnngMMxeMRylifdI8URO8flyMEb1Ey8Q
 3dDwKuskJloI83+ZqRNZJHf8b1sFIfuWkxecQnc9ToDm1dDnEn/tPo1Ud w==;
X-CSE-ConnectionGUID: NFh9vWsLSaiG04SAhnyubw==
X-CSE-MsgGUID: Wf9OTiH0SG2x2AELdUFVVw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="216409"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="216409"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:37:47 -0800
X-CSE-ConnectionGUID: MTYwVpiMQM2nIjB5teRz5g==
X-CSE-MsgGUID: 64VawNkCReSTOhujA/sOcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19294639"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:37:47 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:37:46 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:37:46 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.35) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:37:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qGVBKJxO0g/s+NHbAjj1/baEv5OLAPOnYjiWpUowiZPK2yK4ismVTQMvoCXlfp3pkebv7efVgxMVARClUhZfV9/ZdZx3IMWSpCH/CjDAzuouiQ+q5DC45UNCy2YteYB0Ie2KqeiCQmmYIO/Lse6eH8oFmCAoI/+X+2mvR1wxqu6y4i251zNQmQ0Oy4AOtOzqgvxpxa4SzHNYa+ZVNzuiU4Cv4w4gKJet/PzUfVArtLFC0geIvRCNvm/5yCHHS1b2WWWZID43ttWFlcmN6EM2UGwrQQzGoNP2rYa4W25bWQrzHkmI4EMEqxPiGiTLleuPgDhC4DnpkJqeip8Nl1SgUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nr4Rp52cfNF1Rn0QgJJgHlBrJJz2wLiTF27Jeap8dFc=;
 b=DbXFShxGBU9jjVkYNIESpU+x7yUhx9VZrBS225nstGn5ALUAdcpt6BXIhOS0+Q0uqN4jTffoGsusUYGauvOcPtIIJt83RcurwT+RrNhqjBmXncZOg44C7P6ypbbNdtX3D3OhC8GA5jj3qYrgKIMmT5loWvO9YR3tNi+pSjyVqFOIKqrNPByYlKIVJMN2ACZ4g6dVsVNMDxLRdAcQVKq3ewFZ0otSR9AVwKOU4MquclBvDyGwf8dIIpBivf8T2Eif6GFuDNrn0bUbmUv9Cb5/ybzJTe8/u0MGI8YxPy+wVpm2zMsO3flrWxpxvg6oIzithW+la12IO/aMK3GdEqHPjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH0PR11MB5157.namprd11.prod.outlook.com (2603:10b6:510:3d::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:37:43 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 14:37:43 +0000
Date: Mon, 21 Dec 2026 15:37:39 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v3 09/13] drm/xe/guc: Reserve relay pool element for PF
 requests on VF
Message-ID: <20261221143739.chsgqnvwwz6oj5wl@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-10-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219153903.359273-10-lukasz.laguna@intel.com>
X-ClientProxiedBy: VE1PR08CA0021.eurprd08.prod.outlook.com
 (2603:10a6:803:104::47) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH0PR11MB5157:EE_
X-MS-Office365-Filtering-Correlation-Id: bfb42395-4f2b-4ee7-d82d-08df5f6ff8e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: /SL2dUS09s0dcb5UgnpjU4vVGwd7+gdfIvDF2ai+nkQ3sq7MF9CkFXNLhUc2RY0uVi2pcUdPriz5BpwqpUXFkZ4o9WIyPSSucWwPsxtNVvr/tsUP53Oy6WCLYlTqeWiG358hsChfy94lJE55mIhaJlQ8Wt0YyhPW47qZYKDYXP83A/BOBoh0gTGsTOUVS46v2enwy57LFQeJ55zsJO7EZR9OcPcKoey0CC3wvw6eT3FJWisdX6+ut6HfVQR2s1RDBfS47uBxTQgCN+rWcKd3i3i5wyS9uKIEcZ8ueaYfECXK6xzMT7Gfqvw6WIdx44rpTjJGPdZsPsiQOXlnZhnhMWHO9UO9kYPeWT2s2c8z7uR7bPqCGR6tTjv36m6+JUtfI4ZKhSjaDRFskxRItKt2in8ee5X0WiFsorPbYXWKqkaetlQaUEu6xeBe6zQUQZ21yjDTubZTKCMNmyBznSQJMQbsFCJXOxyTHkDOsOSGuUubX0bqYjdOaFQHh52ABsaWVXaXQ31LxP06vBd1ZAXXA0JLcZnw7AQ+mWAXovxyQpXQI7hmSyNaokO7kYDtGr7iIED4yQaQkNlPn3h01kk0RkYkt/GwAXbj0CYo8Mm6X56VfHp82xeasGKGHYYBfJ5g2GS2ihPN+wPGt80U2zi4AW3ZUBwBjJgEIVooEiZcKD0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bnVXcGNOblNkK253ZmE2L29paFJNR2YrM1pwWUt4Y3FLUWtobHg3TGlmVjFJ?=
 =?utf-8?B?emVGTkNDR2RVOU5lNFVPQ09jTXBZeFY5Z1RMS0NvbVIwOFZidjZka1N0RzRM?=
 =?utf-8?B?RlAwczN2andvVWREQnRDbXpQcCtQaWZoZnI2bzN0YVBiemlzOThPRmNiemFh?=
 =?utf-8?B?OGxSczh1Wmk3VE9Yalp4V1Ura042eGg3TzZyNTI5ZkJoTzVWd0hNMmhZcWRS?=
 =?utf-8?B?WGJnZnpLQnQzYWQ1QS9rdEpZTi9saFhXb3B2aURidFNWcmk2RTI4R2tSNGs4?=
 =?utf-8?B?YWk4aEtqM1pjMGc4YW9HN25Ec2g1ZEZJVklLODJQa2JiWTkyaTYrd3UwS0Vh?=
 =?utf-8?B?cXJ3czZ2SmJObXJUY0JqMHNMYU5MNlVVZG1KNlQ0QUtUcGMvWFh0eEkvemJW?=
 =?utf-8?B?Uy85UFo3YmpsL2lDakNvMEU2WmRiYUdnd1cyS3MrQVViUFlWZExuSlVwbEhT?=
 =?utf-8?B?ZXNVQkprS2xqRlovNWU3bkZXVHczVW9jQVRVd3k3TkdQK3AyVmRCbmVKcWNU?=
 =?utf-8?B?TzJhZkxCYmNaNlJ3STNMTVU5YVVaVWx3bVY1cVYybU9SU1ZPNjBONTdVdUtk?=
 =?utf-8?B?dDB0bStjMjZCTCt1cURZaUN3aVhZSTNrd1hYWkZmMkZlamdjNXpOTmpyeGxZ?=
 =?utf-8?B?NTZEbVhaQjN1VnJKaUtoY29QdnUzNWJtTFE5N1EwQU8rbTRwQUtnMVRmQ2Nk?=
 =?utf-8?B?YWMwWHJ6dldGdGVyREFlUEFBemVHcXhqWTNFVjNNWE90aFlLN3ZnVVZGYW1n?=
 =?utf-8?B?Ri9JSnlaK3B2SDh0RkQzcmNla1JQM0tGSGtsWjJBODVjelFIc3VKT2RsakZk?=
 =?utf-8?B?alY2dEdHTjRKRHJQL3ZwamJFYmpFUGdLZUlVMStLVlpoQnE0bmdHTDJRMjBr?=
 =?utf-8?B?a1BNSnNDN3hYNGhoQnBnRThjWk1NZWtEdjFsMFRmamhjaWVCV1g2ODcrVm5u?=
 =?utf-8?B?UlZzS1o3TFZOYitneDh3VzhHRE9SS1RFeWJ0VjQxbTBZaXlhbDFuaFRDZ3Qw?=
 =?utf-8?B?aG1UNHZuRXMwTVZQSnR2eWVBVnRpQXJxL2ROM1NrYjFqM0pJMHdqL015MEU0?=
 =?utf-8?B?NGphNmtDMHpBNkpSWGlCTFRsZ2RFcTZZNnlDMXpoV1ExRVFWcVl1aEc4QjQx?=
 =?utf-8?B?azV5bTFmQXpZVUVCM3BuZktscUxSaC9COXROOU9ySm5mMTRxSzBRU0s2aE84?=
 =?utf-8?B?NzN5RHlCSVNwaU9wOTJqQm9KNDg2aGRTM0w1T0c5OTVJY3NMTTZQMUlJNGRV?=
 =?utf-8?B?cWppMm5ncjhDZ0JXTDVLa2hOdzI3dkxJcmNFOTlmdjNYSHlxQ1R3U1FYaEhT?=
 =?utf-8?B?QVZES21LUHQ0aUVSZkZVVDJSLy95UVIwMXNubFY1dmJ1TVFJMnlwNm9ZeUhY?=
 =?utf-8?B?bXBJN3VrN3VieWZVL1EvcUQvRUJQR0tHVTcrQi9rN0V5K094RitrZStyWkcx?=
 =?utf-8?B?azF0M04zdFgwU2dvaWJJSEEzSXBxZTlTOUNoOGw1OXZxZTYwRmFmU1pDZTZI?=
 =?utf-8?B?dkhNSnZielJMTEU4S0luNlRpSjJvbGsxQmxlM2RPTnIxL0xlTDczcmxpVGZT?=
 =?utf-8?B?SGh3M01JS3RkdFVvdFFPbEpxWDZlK2dQU3pNYTErb1RaazYvY3NEV3lKUmFt?=
 =?utf-8?B?UUNrWURKcFErQVdJdkZQNm55OEhiMG9qSW8rdmpqenZQN21jVVRNNFVrN0xm?=
 =?utf-8?B?MkNxbXNkckpZY3lacWVuUG5ZR012L3JVdG45VDJCUG9oclVpY0hyR3N4MzR3?=
 =?utf-8?B?bzdtVDdGR1ZmOTdWZWxaWWtaK3hKdjJ2Q3c2eFhHSXZrQisrYitzWTlaUmVF?=
 =?utf-8?B?cGJwYUE1aExkRmRtSW44R3B5ZE83OHV5T042dTFvVjQzaDZCcHBpTWdHNklJ?=
 =?utf-8?B?alNELzFXc0NSUUMzYlhRSitVVnRLaXZITlAxdkVqV0tpVVJuQmY2MU5pRUU2?=
 =?utf-8?B?Ky9wNnZGeHlldEI2MUx2by9USlNTcjd5UFI3Y3pLZXRkMjE4T0N3M0c0NGpQ?=
 =?utf-8?B?eUZxTHdSelM5Z2pjQUZRTHowTG81NWM1azRWMmFNcW1Sa1BuSysrZjNlK29r?=
 =?utf-8?B?NmdNeHYwR0Ntc29xdS93RHFQQVVSZGVJdFNjdyttU1NHaUI4ckdMNVBiRXJB?=
 =?utf-8?B?UCt3bkI1amxTY08vbDhBb3AyTnU4WlpSWEh5Y2dtUGtxaEE1TDRDUi9rYkpB?=
 =?utf-8?B?elNvK2Y0eUxxZi85Y3NlN1J6cU56a2t0UDdEZW5LS043UmsyYmlxUEMrcmtJ?=
 =?utf-8?B?Y0RBRjEzbGE1T1htOXB2ZW5LbGJtOExTVGpFRmZQUlAyNU1xeGhxc0pvV1FH?=
 =?utf-8?B?K1phQ3BhZkhEZXFoRUVWUDg3KzZ1VUxEdm1CSFBtblNwWnNJeHNYNThWNUxB?=
 =?utf-8?Q?VA3W3+9LiEZg/V4o=3D?=
X-Exchange-RoutingPolicyChecked: GkheUo3hUsHyPXf0T+B4dyLobtpxCf9Eh0god7J+KXD/CT8KUDDHdeFsUSTUJprJh7dub7+sgWSfo2FWpt1YDzgRG+vesQBTrzVFWWHI1VACmZOZn0iohJKsnYyV4yZvtEjLULZseJDY0LWDc3rRJz6XPtyF2vUXGfbI0TWvefbnQrVzr+SrUWtzuaE7JLuVn2JJf6MkJkWxz5/U7Dp1/F7E9maHj8qiKDN67j0e7HEGru9yn9F1fxokfOhMZHPy9JREu8OnnRlofRSedmnlL2xvyLpaBYNbsCzm7jRGwQ8WhjrJXupKp5aXtE0j83HosD4QRCmrm2wLHIvk26F7nw==
X-MS-Exchange-CrossTenant-Network-Message-Id: bfb42395-4f2b-4ee7-d82d-08df5f6ff8e3
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:37:43.2931 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kXtKzG4+H9ydMzL++O6nYdOOdW7OHUe0a9H2jsJYhf+PHvD6UybNsGncw/4RFDawJkM4eD2MvdX367HHnD5bTItJcBHaKpxhMzEYkr8LObw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5157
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

Lukasz Laguna <lukasz.laguna@intel.com> wrote on sob [2026-gru-19 16:38:56 +0100]:
> The relay mempool reserves one element for outgoing messages and one
> for each remote that can send requests. So far the VF didn't handle
> any requests from the PF, so no element was reserved for them and the
> VF pool had a single element.
> 
> In preparation for the VF handling PF requests, rename
> relay_get_totalvfs() to relay_get_num_remotes() and make it return 1
> on the VF, so the VF reserves an element for requests from the PF.
> Otherwise, under memory pressure, a request from the PF could fail to
> be allocated while the only element is used by an outgoing message.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  drivers/gpu/drm/xe/tests/xe_guc_relay_test.c |  6 +++---
>  drivers/gpu/drm/xe/xe_guc_relay.c            | 10 +++++-----
>  2 files changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c b/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c
> index 13701451b923..71773ce4b259 100644
> --- a/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c
> +++ b/drivers/gpu/drm/xe/tests/xe_guc_relay_test.c
> @@ -17,7 +17,7 @@
>  #define TEST_ACTION	0xa
>  #define TEST_DATA(n)	(0xd0 + (n))
>  
> -static int replacement_relay_get_totalvfs(struct xe_guc_relay *relay)
> +static int replacement_relay_get_num_remotes(struct xe_guc_relay *relay)
>  {
>  	return TEST_VFID;
>  }
> @@ -39,8 +39,8 @@ static int relay_test_init(struct kunit *test)
>  	KUNIT_ASSERT_EQ(test, xe_sriov_init(xe), 0);
>  
>  	relay = &xe_device_get_gt(xe, 0)->uc.guc.relay;
> -	kunit_activate_static_stub(test, relay_get_totalvfs,
> -				   replacement_relay_get_totalvfs);
> +	kunit_activate_static_stub(test, relay_get_num_remotes,
> +				   replacement_relay_get_num_remotes);
>  
>  	KUNIT_ASSERT_EQ(test, xe_guc_relay_init(relay), 0);
>  	KUNIT_EXPECT_TRUE(test, relay_is_ready(relay));
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
> index b37f71cf4a57..6a1be6f8dd57 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -71,13 +71,13 @@ static struct xe_device *relay_to_xe(struct xe_guc_relay *relay)
>  #define relay_notice(relay, msg...)	relay_ratelimit_printk((relay), notice, msg)
>  #define relay_debug(relay, msg...)	relay_ratelimit_printk((relay), dbg_verbose, msg)
>  
> -static int relay_get_totalvfs(struct xe_guc_relay *relay)
> +static int relay_get_num_remotes(struct xe_guc_relay *relay)
>  {
>  	struct xe_device *xe = relay_to_xe(relay);
>  	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
>  
> -	KUNIT_STATIC_STUB_REDIRECT(relay_get_totalvfs, relay);
> -	return IS_SRIOV_VF(xe) ? 0 : pci_sriov_get_totalvfs(pdev);
> +	KUNIT_STATIC_STUB_REDIRECT(relay_get_num_remotes, relay);
> +	return IS_SRIOV_VF(xe) ? 1 : pci_sriov_get_totalvfs(pdev);
>  }
>  
>  static bool relay_is_ready(struct xe_guc_relay *relay)
> @@ -361,7 +361,7 @@ int xe_guc_relay_init(struct xe_guc_relay *relay)
>  			     XE_RELAY_DIAG_RATELIMIT_BURST);
>  
>  	err = mempool_init_kmalloc_pool(&relay->pool, XE_RELAY_MEMPOOL_MIN_NUM +
> -					relay_get_totalvfs(relay),
> +					relay_get_num_remotes(relay),
>  					sizeof(struct relay_transaction));
>  	if (err)
>  		return err;
> @@ -973,7 +973,7 @@ int xe_guc_relay_process_guc2pf(struct xe_guc_relay *relay, const u32 *msg, u32
>  	origin = FIELD_GET(GUC2PF_RELAY_FROM_VF_EVENT_MSG_1_VFID, msg[1]);
>  	rid = FIELD_GET(GUC2PF_RELAY_FROM_VF_EVENT_MSG_2_RELAY_ID, msg[2]);
>  
> -	if (unlikely(origin > relay_get_totalvfs(relay)))
> +	if (unlikely(origin > relay_get_num_remotes(relay)))
>  		return -ENOENT;
>  
>  	err = relay_process_msg(relay, origin, rid,


LGTM:
Reviewed-by: Piotr Piorkowski <piotr.piorkowski@intel.com>


> -- 
> 2.43.0
> 

-- 
