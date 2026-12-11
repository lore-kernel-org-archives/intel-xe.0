Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09B2606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 23:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i0gPzj+m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3067B10E9F4;
	Fri, 11 Dec 2026 23:06:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29D2810E9F4
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 23:06:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797030396; x=1828566396;
 h=message-id:date:subject:to:references:from:in-reply-to:
 mime-version; bh=KlUKQ8d8f499HgMdiPuYpvWdP+cM1EVSvQuzhDIkiho=;
 b=i0gPzj+mdgxVEgLz76vQ82N9D13YXQci/8qRhlkcSLemSHThYjgqLhAa
 au9cW/BaBnbZ86/c2TiXbDNxZBFGyQjiy6Ccpw3xl3IOwKIG+ay64ymRI
 dMfFdnFpGQWTjG25ekK50cX/ytutCWcn4hQ36b0/qcd2yexPHXLBNopO+
 dge+7UxP2lLTaGYCnVvFn8IZS/vRI3LmlddtR5y2XPyglxZgeZJwsmSY1
 ezklewHLuC4mLIeHifE7IquDPzkpJkyY65cPRcEmC9xrCrVXcqqfKoYNT
 GFFif2jLI330OjE/1VDQr9e0AOelO94iKy67HjSdkkJmbBVWU0QjJnjFs w==;
X-CSE-ConnectionGUID: IkoTHzCeTTaQYe+ZeNl2Og==
X-CSE-MsgGUID: SGvGrHnbSkGFtUGLOWHeTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6040663"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; d="scan'208,217";a="6040663"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 15:06:32 -0800
X-CSE-ConnectionGUID: s62cSa18RIuyCKwbjbWNnw==
X-CSE-MsgGUID: v1CpaNzMRVyckp7gBvSbFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; d="scan'208,217";a="15772872"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 15:06:32 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 15:06:32 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 15:06:32 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.29) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 15:06:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tvz0P259GV9ZPrrMO7dydBiGlRi3tb3e5oQ5Ei4/72g+l34TXcDQXbhc3umIN4Mvsz+diBxTo1Dd26plok+9QtLv0DuTbhzeKOQnnAFg2h9bPKvwAWJw8ZemGAjlnEQl0VB/FegQM986SRngCRVqDQlrv81P412Ct49EGiiyD/B0A5kpjf/39aQ6CAUrGGxhqoLSqzycU9Y+1270iuYI/+3qzekXSf16If0Fle7GBLj5+i7FwRrgwnC4DMWT1+ccIACJaiwBfE9XSBTUst5TCSFs7hDvjvTwONbCq1DvHUEpqzbAnoV0TPBoVlWZA8zCdKtZgiCJyHhSq5iEfy9M1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KlUKQ8d8f499HgMdiPuYpvWdP+cM1EVSvQuzhDIkiho=;
 b=wLZ7VLBSvG0P8wZqaBoa/0JSgNbZFFYgKc/0cyrl7ekUX1OiNGol7B+AJ6AaO/eD0dbbFkSyYkxMiQnArHdIq0Qtp7ZneygpBXjy8zFnbSU1a2JJLRKVmmqpS4QSUk9U/jCUclpuIGOICMGIY2G3GH+HtpTb95cUfhZ3R5LT+zOcB33Zwq/sd+VJomJqQP/gZ7rPn+RNKuS71ll03Wtptgq2d2z5IUry/J/G6mlEuFdggcI3LYijDWzmzERm6XliEgkkCn3dg++Q1kz79x3vSXC2xzJkUHGvm+o8sMFUGw5tdCLwRRGknDzTNXC3G+MJ94DHHd59QD7g9T+QD7YZSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8) by DS2PR11MB154527.namprd11.prod.outlook.com
 (2603:10b6:8:3bf::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 23:06:24 +0000
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f]) by LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 23:06:24 +0000
Content-Type: multipart/alternative;
 boundary="------------6aDlAZawSooJBQ3UUIATUWey"
Message-ID: <e3d3fa07-af70-4fdc-b04c-963aa78dd06c@intel.com>
Date: Fri, 11 Dec 2026 15:06:21 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/xe/guc_pc: Refactor pc_adjust_freq_bounds for new
 changes
To: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>,
 <intel-xe@lists.freedesktop.org>
References: <20261211171307.2354707-4-balasubramani.vivekanandan@intel.com>
 <20261211171307.2354707-5-balasubramani.vivekanandan@intel.com>
Content-Language: en-US
From: "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
In-Reply-To: <20261211171307.2354707-5-balasubramani.vivekanandan@intel.com>
X-ClientProxiedBy: SJ0PR13CA0201.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::26) To LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB183078:EE_|DS2PR11MB154527:EE_
X-MS-Office365-Filtering-Correlation-Id: 8315b930-a9d3-4479-ab49-08df57db60a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021123027099003|261028144727099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261026121527099003|4143699003|56012099006|11063799006|8096899003|3023799007;
X-Microsoft-Antispam-Message-Info: MlBOPXPszu26Wny0WFqgtLqFRRxVz7FaQWm8QGYzTXNTOCt1t4uE48OwcGeiGHv/e3wkHsQzwhzD+3CMFchk9B1IckFfa+QffubSQgnoI+7IwUwHbvbCPR6dCqwlU2J6Msj1yCEFsxgZzcqJuZ0G9Wrq91bEhQgDlFgHpD3ji/Lw4L9WJdlckWJgTBwumOUDSRVJNs1KaDqlDw7j7NknVm/Fy18IX5LtSsyrZhGtMmtvak7icexquIA6vNYayTgz0uvfU9Vm91BpYAABh57R4MEFKo3OTZIunnFvR+H1W4evN+aWT11M2ORXx/DkF5fZsLlqEHZ80WxowZhyzzsHXzswpNSu4ty2anrbG2tnE9umpzWt4ZL2mQRgluZYjnzwlhMvuRiEtehYHBjqQLhViAD/OYtRIPqmgUUReOstkRu6tzUxGD2sd1J54N7H5YX/jTnFCCUbX/xHjH2txvziQa+qcBFAjBpHChSNy526iG0Q1EbbdXFRtIVJMxifinzDZps/r1rUXm+WyUUp8a8QkWlPAbFi+mqc2LR+44RqzCZ//+5YeGjCFKJKfbQ5GOp/2XAWFdlUyh/1tTuF5GSRc+Z4aEUsFWoWNMsAilaoN0SCSM8+Tw5s9sRIwY/E4K5zpcdBhFfnm5h04Tlbo/NccTlY2y04AWtsHdqNj8hxVVE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB183078.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261028144727099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261026121527099003)(4143699003)(56012099006)(11063799006)(8096899003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bTRpdDFGOEVRaVNaTUFaSEd6eERjcWZGY3BKYTlUVWJOdWVYRzVrUXpTd3Vp?=
 =?utf-8?B?UTBKNnNNS3VQZ3RsSjVQNXRWZ2FvU3U0N0o5UXZmbjlKZ0xzdTVNMHJ6N3Np?=
 =?utf-8?B?ZzdXUk1MMmdxYXZjK0F3UnRhVGt3K1k1ZWthQ0R6WE5ld0xEQXdIMEgyWUtP?=
 =?utf-8?B?VFZaR2kvbnBnajYzVkRnTlZCZ09RQlgyK0w0UlhxZ0w4WXFXZGlaTEFRS3Ex?=
 =?utf-8?B?QlZCZjhyeTBLWGRlbkc1VzhXMnI3eVEyUnIrWU0vaFpCbllFaVVXUHNXRU9p?=
 =?utf-8?B?Ly93bzZJd081WGNrYzFUem9QM0c5eGpFRUtqV25LWThnUG12Q3pFa2syNHBR?=
 =?utf-8?B?NDVqMmdlTFVjYXF5L2YwR3gxK0xxWHJFamo0WWJvNXkxTXNkU3hWTGtNYWJ2?=
 =?utf-8?B?TTVIQmVQdVN6UGtVWEd4Q2h3K0NwTGMyMWJmSFZiMDFUdjIwSHYwVURGdE5B?=
 =?utf-8?B?YnlueDdiRFRWL2F3YVJCNUc3YkFxUDc4VXJBbGZKYjV6MmY4T1pTcU5abE84?=
 =?utf-8?B?WUhmVG8raDhEaWh4aEtPdUR0dE41WDVHTlQrTzVKY1M4RTZuNzYrMlh3S1Vl?=
 =?utf-8?B?Ujk1dVZZdEZLWGZhaXRtL0g3QUxaT0ZXeFNQUklhNVJmL2FuWlIySVUwV1Ni?=
 =?utf-8?B?cmxPakp3cWk1Um82MG5jVmEzRVBxVEYzTTRhTmpPK3BhSlJ6MDhGZjBkYTd1?=
 =?utf-8?B?aERLUGpXUklBRGJ6aTJzVE9mOUFwYTJyMHlKNnFwai81MncvcFUzNFVBOW1W?=
 =?utf-8?B?ZkFndFI5UG1jeWVwTGFqQjUxU0dHa0JZK1RMQ2dNS0F3WlFoci9FNDQyeFdm?=
 =?utf-8?B?bWFMbUhaS21JcCszVzhOQ0dIYVpBVXJXclNQWklIY0tnVEdiYnh2Z3YwTGwz?=
 =?utf-8?B?K1pUR1QrdHFYd29nT1MwWGNrUjNsSk5RaktIWVZUYnFkV2ltTWpCNWEzSGh6?=
 =?utf-8?B?b1VJL01GdWpuK21Mb25SUDJWQmEvOUtPckFkWExQd2RnUzJWbVppcG12UFhR?=
 =?utf-8?B?VVpPMnUxSlk4QXZmNVhZQWV3V3JCTnNpaEVpUVlaaW9GYktraEVQN2o3N3hn?=
 =?utf-8?B?cDJxRTVNTWl0QlRGUmlGZXRSR09RN3FITzk5a0RtcjNpUm0ydTFFejJQd2hJ?=
 =?utf-8?B?M2pNd0l0RWpadHZET24rZDBMNUZMNDhXQlpTK2RZUHBNSjZLYS81UkgvZThS?=
 =?utf-8?B?QnB6YVl4dkFtY0pnTVVMTnVXckYvMVpjMXI1Ui9QYi9rOFRBRnY0TlZpeHJq?=
 =?utf-8?B?dExBMXN0eE96bWlxZnZWYWNoTTNFblhkTmZEckhzMmxmOHdTRFp0STRHbU5G?=
 =?utf-8?B?cVJEZ0MwNFNwMTYrTURxSmgyZEQvOEcyR1RRYXFwUHR3b0dmMFZ6VC9OaFIw?=
 =?utf-8?B?NmU0VTRDaU95WTFsbE1NWGswZFhFTnNTRnQrRS9lV01WS2k3Tjg2RzZRR2dQ?=
 =?utf-8?B?Mi8yUlhTTkVzbGRZcFM5ZUFYLzcxd01ORnhPWmQ5OWo3bVROWXVlbWtNMW02?=
 =?utf-8?B?UC9JcWhDMHdFeEE5RmpkL1plM1p1bkdtV2p6S2VkaVZPVlB0T0NhL25hU21h?=
 =?utf-8?B?R0JkZzVuRFVjN2pUeVh1TDdrdytjTEkrZ0U4NmI2dlZPQmNUenoxSWd1MERl?=
 =?utf-8?B?VEN0aVM0MFZITlVkeVZCNXdqL3lrWnBMOUpXdVB0RFJmREVIUUNQYTdPOEk3?=
 =?utf-8?B?YUE3VGhtVUdFSFpkSlhVZjI0V0o2U0JyMndFREw1VjBxbURjTVVyM1ovdWw4?=
 =?utf-8?B?VDVXdFNiQ1FwRU9lcUlyMHhRYmZpY095WkFSMEtLRjdLNTNHOUQ3dTAyN1Vm?=
 =?utf-8?B?d1N2eFhHSXQ4cGh4RGRpVyt5OENIOE5wSHp4U01XQm9vZHhJU1UxMWdOY2N5?=
 =?utf-8?B?MTlyVTlsYi9QN0dQYWtNaHA5TzhYTG9qY1Irb0xHREVaVTJFZXlXLzFBR01W?=
 =?utf-8?B?WWZMVzh4czBDeDV4MXNSOUhUcDVsUEZZNkJ0VHFWZDdETFUyQnhjY2llcG5R?=
 =?utf-8?B?cklPNklkalk3OExDaC9OcUxPdnZROXNnNzkyb3RCcFJRZnpWYkNaQkVBWFY0?=
 =?utf-8?B?UjlVZ0VkdVJHWk9raFRsaWpFOXgweVBDVTBQZFFPYThqZC9pWWhQbGVPSmwv?=
 =?utf-8?B?WjNqakUxV2MxRlhDaEUyckQwZnNibURhUXNhdUFlWHAySVlQbERQcHhIYXZG?=
 =?utf-8?B?VFZuUnB5ZkNUbXFUbnBoK3hOTktJTUZ2V2VHcFZDZXhwSlpRNnY5cDNmdDBh?=
 =?utf-8?B?Tlp4ZU5pTHJweWVXdm1nLzErQ1pZcXVmRjBQeUU2aExUT3dFNXdkRlM3K0g5?=
 =?utf-8?B?TEdobkVqLy9PZjFVMU44VHFuVEVXbTlvVjRWR1k2bEF0VkhrSlV4c1dvclZv?=
 =?utf-8?Q?TyREEdMhbCrNVR4c=3D?=
X-Exchange-RoutingPolicyChecked: jtNy4+SVBk/ixh6i+JH8WHQuQVM+DgMyAX5c44wmSfq+ng7iCYn8r/Jjcx6a0I5jhH5ORDgHXDPxwgfxXKtAlk1qPvTXoKDEUJ4h5tLsOVCe5DZzvnsRfelT5v0bqN4uqjwFDBGqv8jQvY23LvSKMk9qJk7QPq49ygtEntu3IfM6KVd7cxy+XrMwZGemyr6MSmuAhsxPFWmnIHP+YheU/jrg3tBaztIbZFFKi9R3CeG2ghbSHI56wBe4jmDP/81Pkuoh+cIm78Yn0zJMdDOgTKauAVZs5x86adRp0XP+u4SD0mmlgzv0NEUbmc31dRDGiWkUEPbpgDid65DAknyG5w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8315b930-a9d3-4479-ab49-08df57db60a3
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB183078.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 23:06:24.1404 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YB0jllpxbpmnuTKi0+vU77xossf7GX1IwTE5oJD4FoQ4eA3bjURdCdC3SOlJ6RyK8qI2N1s21dzTcjdzx6SiSLOb3CH+qEAmEAxXPcY2U0c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR11MB154527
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------6aDlAZawSooJBQ3UUIATUWey
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/11/2026 9:13 AM, Balasubramani Vivekanandan wrote:
> pc_adjust_freq_bounds fails when trying to adjust the minimum frequency
> to BMG_MIN_FREQ if the rp0 is set below it.
No need to mention the bug for this patch since it is just doing a 
refactor.
> pc_adjust_freq_bounds should be refactored to avoid sending GuC command
> multiple times to set the frequency, when implementing the fix.

Reword to something like-

"Refactor pc_adjust_freq_bounds() by consolidating the H2G commands to 
set min/max GT frequency."

LGTM,

Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

>
> Signed-off-by: Balasubramani Vivekanandan<balasubramani.vivekanandan@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_guc_pc.c | 28 +++++++++++++---------------
>   1 file changed, 13 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
> index 9558d7196a51a..7765b96264f5f 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c
> @@ -912,7 +912,7 @@ static bool pc_needs_min_freq_change(struct xe_guc_pc *pc)
>   static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
>   {
>   	int ret;
> -	u32 min_freq;
> +	u32 min_freq, max_freq;
>   
>   	lockdep_assert_held(&pc->freq_lock);
>   
> @@ -925,24 +925,13 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
>   	 * overclocking. Let's adjust it to the Hardware RP0, which is the
>   	 * regular maximum
>   	 */
> -	if (pc_get_max_freq(pc) > pc->rp0_freq) {
> -		ret = pc_set_max_freq(pc, pc->rp0_freq);
> -		if (ret)
> -			goto out;
> -	}
> +	max_freq = min(pc_get_max_freq(pc), pc->rp0_freq);
>   
>   	/*
>   	 * Same thing happens for Server platforms where min is listed as
>   	 * RPMax
>   	 */
> -	min_freq = pc_get_min_freq(pc);
> -	if (min_freq > pc->rp0_freq) {
> -		ret = pc_set_min_freq(pc, pc->rp0_freq);
> -		if (ret)
> -			goto out;
> -
> -		min_freq = pc->rp0_freq;
> -	}
> +	min_freq = min(pc_get_min_freq(pc), pc->rp0_freq);
>   
>   	/*
>   	 * Setting GT RP min frequency to 1.2GHz by default for
> @@ -956,7 +945,16 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
>   	 *
>   	 */
>   	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
> -		ret = pc_set_min_freq(pc, BMG_MIN_FREQ);
> +		min_freq = BMG_MIN_FREQ;
> +
> +	if (max_freq != pc_get_max_freq(pc)) {
> +		ret = pc_set_max_freq(pc, max_freq);
> +		if (ret)
> +			goto out;
> +	}
> +
> +	if (min_freq != pc_get_min_freq(pc))
> +		ret = pc_set_min_freq(pc, min_freq);
>   
>   out:
>   	return ret;
--------------6aDlAZawSooJBQ3UUIATUWey
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 12/11/2026 9:13 AM, Balasubramani
      Vivekanandan wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261211171307.2354707-5-balasubramani.vivekanandan@intel.com">
      <pre wrap="" class="moz-quote-pre">pc_adjust_freq_bounds fails when trying to adjust the minimum frequency
to BMG_MIN_FREQ if the rp0 is set below it.</pre>
    </blockquote>
    No need to mention the bug for this patch since it is just doing a
    refactor.
    <blockquote type="cite" cite="mid:20261211171307.2354707-5-balasubramani.vivekanandan@intel.com">
      <pre wrap="" class="moz-quote-pre">
pc_adjust_freq_bounds should be refactored to avoid sending GuC command
multiple times to set the frequency, when implementing the fix.</pre>
    </blockquote>
    <p>Reword to something like-</p>
    <p>&quot;Refactor&nbsp;<span style="white-space: pre-wrap">pc_adjust_freq_bounds() by consolidating the H2G commands to set min/max GT frequency.&quot;</span></p>
    <p><span style="white-space: pre-wrap">LGTM,</span></p>
    <p><span style="white-space: pre-wrap">Reviewed-by: Vinay Belgaumkar <a class="moz-txt-link-rfc2396E" href="mailto:vinay.belgaumkar@intel.com">&lt;vinay.belgaumkar@intel.com&gt;</a></span></p>
    <blockquote type="cite" cite="mid:20261211171307.2354707-5-balasubramani.vivekanandan@intel.com">
      <pre wrap="" class="moz-quote-pre">

Signed-off-by: Balasubramani Vivekanandan <a class="moz-txt-link-rfc2396E" href="mailto:balasubramani.vivekanandan@intel.com">&lt;balasubramani.vivekanandan@intel.com&gt;</a>
---
 drivers/gpu/drm/xe/xe_guc_pc.c | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
index 9558d7196a51a..7765b96264f5f 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc.c
+++ b/drivers/gpu/drm/xe/xe_guc_pc.c
@@ -912,7 +912,7 @@ static bool pc_needs_min_freq_change(struct xe_guc_pc *pc)
 static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 {
 	int ret;
-	u32 min_freq;
+	u32 min_freq, max_freq;
 
 	lockdep_assert_held(&amp;pc-&gt;freq_lock);
 
@@ -925,24 +925,13 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 	 * overclocking. Let's adjust it to the Hardware RP0, which is the
 	 * regular maximum
 	 */
-	if (pc_get_max_freq(pc) &gt; pc-&gt;rp0_freq) {
-		ret = pc_set_max_freq(pc, pc-&gt;rp0_freq);
-		if (ret)
-			goto out;
-	}
+	max_freq = min(pc_get_max_freq(pc), pc-&gt;rp0_freq);
 
 	/*
 	 * Same thing happens for Server platforms where min is listed as
 	 * RPMax
 	 */
-	min_freq = pc_get_min_freq(pc);
-	if (min_freq &gt; pc-&gt;rp0_freq) {
-		ret = pc_set_min_freq(pc, pc-&gt;rp0_freq);
-		if (ret)
-			goto out;
-
-		min_freq = pc-&gt;rp0_freq;
-	}
+	min_freq = min(pc_get_min_freq(pc), pc-&gt;rp0_freq);
 
 	/*
 	 * Setting GT RP min frequency to 1.2GHz by default for
@@ -956,7 +945,16 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 	 *
 	 */
 	if (pc_needs_min_freq_change(pc) &amp;&amp; min_freq &lt; BMG_MIN_FREQ)
-		ret = pc_set_min_freq(pc, BMG_MIN_FREQ);
+		min_freq = BMG_MIN_FREQ;
+
+	if (max_freq != pc_get_max_freq(pc)) {
+		ret = pc_set_max_freq(pc, max_freq);
+		if (ret)
+			goto out;
+	}
+
+	if (min_freq != pc_get_min_freq(pc))
+		ret = pc_set_min_freq(pc, min_freq);
 
 out:
 	return ret;
</pre>
    </blockquote>
  </body>
</html>

--------------6aDlAZawSooJBQ3UUIATUWey--
