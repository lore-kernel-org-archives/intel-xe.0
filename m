Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F23606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cx3ajqx/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F053611316D;
	Fri, 18 Dec 2026 08:41:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D36F10F038
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 08:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797583280; x=1829119280;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=j211RdD0LvCxpCqZhjcSVBG7NgjqLHVIe1aId6961JM=;
 b=cx3ajqx/kC2ckHFfEMvr/k39kDSduXs/dANfDKD+CfxY+iWSY6E2mp8c
 RY1o4Lbe/4o27ef00A1MrIVIJZT/lmF84TnqyB+8qUMc+Xr2oXVSKQ5xy
 xog2NyGfPgi7gpnn+bOQ2j8/AwT849qzu3QBL/tzccOZ7EioiDumhtnFa
 FxB3YwvPvcixBAtd2l8CWxWUKWoPrDA5//564omgTme7Dev+djZqgiH/U
 5KUG/4SPhU9fNG6GafzocrDZQDy6N0nz5CnxYA1C95f/N2HapuUs09sPz
 5nAnk/5tW3BJpLl+5gFnHvNngWi3trAsmt7TdKbzuFe2AawjsetlxpBT5 g==;
X-CSE-ConnectionGUID: 9ll61iq3TgmBExmvOj8OKA==
X-CSE-MsgGUID: IrK3Tgr9Sme7UIrDcQ94wg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6653771"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6653771"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:41:20 -0800
X-CSE-ConnectionGUID: V5NRDCMDTnOl/Pt+kCtkOA==
X-CSE-MsgGUID: Har5GdZvTguniBAqVcyGnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18102334"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:41:20 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:41:19 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 00:41:19 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.61) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:41:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Awy7mFobI3ca56x+CVrOljjSiABpQxlyJKEd+UNlT4zVSxTJinDNMEoZTbyQPHcCTRMCz968vxQh+KTTh36zeKAnAD9koczaA58SOl7G3jR6Xhae4VA+vpxqfkPMIDpDKtLsISJ6kwb4UBLiHIY0fFuG2I3RPKNehXAuY3pXmudUW0eHN0JEoJoXJFmh41u96CQyfbvOsJKb0LtXJLMGW6Zfw9iDvq4wUnU/vbRnohJeJoUhYoOs5COGpFtd/JTEEDcCcTLC8gk8zwVp0ffCQHtpE/ApmWQTfD8abtYL9XG3I2axML0/FHTrNN7tZON4bJaIRTmjHF0J+n59m34k3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j211RdD0LvCxpCqZhjcSVBG7NgjqLHVIe1aId6961JM=;
 b=BqUGNZ19qQcmoLEMku6hnHN+h2IRclDwSRIulbEHTgmO4YUyIyJ6Fd9ZVLey5vK/HaLB2Bm+uLElq3wc/ccoNZAz5xFEg/FFM7QdfTdd27OACp6Dnyp0jkylGifx78b/YDm1yCiTD5qqdn1xa4eAFVY5tuvCPA7aLgUgRzrzAReouu9i6KNpeeEBp8avXCoY1s41VaOEVv7kJXoqq5LSZhQ78wbBhmzazAOAYK0RHGD+0RwcoHATVuPHvtrt5i86tGyK78TfQOOQvtoiDcCjhFabLib06xC1bivkI033uOZLS+KrdZSO1emxHtoNte7vQcIwYB/oExNJlHZYzeHPWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH7PR11MB6403.namprd11.prod.outlook.com (2603:10b6:510:1f9::9)
 by SA3PR11MB538038.namprd11.prod.outlook.com (2603:10b6:806:589::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 08:41:17 +0000
Received: from PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7]) by PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 08:41:17 +0000
Message-ID: <15ec121f-2455-4e87-ad3c-120a3839d9dd@intel.com>
Date: Fri, 18 Dec 2026 14:11:09 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/xe/sysctrl: Add debugfs to read OCODE status
To: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <badal.nilawar@intel.com>,
 <riana.tauro@intel.com>, <karthik.poosa@intel.com>, <raag.jadav@intel.com>,
 <soham.purkait@intel.com>, <mallesh.koujalagi@intel.com>,
 <rodrigo.vivi@intel.com>
References: <20261217060939.1035576-1-hiresh.kumar.yadav@intel.com>
Content-Language: en-US
From: "Anirban, Sk" <sk.anirban@intel.com>
In-Reply-To: <20261217060939.1035576-1-hiresh.kumar.yadav@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0071.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ad::11) To PH7PR11MB6403.namprd11.prod.outlook.com
 (2603:10b6:510:1f9::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR11MB6403:EE_|SA3PR11MB538038:EE_
X-MS-Office365-Filtering-Correlation-Id: e0c5d553-2015-4b11-b907-08df5ce2ae83
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|261022105027099003|261102123227099003|10067099003|261009223027099003|261009221227099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|6133799003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: D34T0Vpy+3bSfXM4SoE9L6BOv5y2w/G9qezCbWpfgG7y64BMsXJ6/ROL+MCULy4gS/QhAM6Iz1Zaq/yRaa7OvVMG/dVVnB5nPFGgLkM8AS3+ruK87EUA+mPWRoO/lnhltuPc80f7XcU+yWFE1ky5LlSYGHUfx4/baHKiQhaermiJjWLCDKhZq8kCfMIYLiN/mDr2Y1LSaPy0fCCo0XzCxaSZCuRfVzNJsakcpO3q6bQup3nlB4uZuqUiQrqxAhJ9XtyWu5+J79reeArlrkTYLW0PO8n14JMyuGQHq2XV1NluDBzT/lOWdbqXtVNUtQDcSApyHLHhmjRc/QMnA2I0PjCJlNaSGPahMKqmp/Y7tgmkgMXjsO6/9G+kxYO5s8D6SuxjNBpkUvrIXuBjwQEhYezEcp2r/p6jYaFWkxBMjsFlMIfTcOSw7zPPN/DgxmdqW5Vgbt5E66nvmNvDr/08K0PH3t95J8PX5Rw/9BCiESemSPoX+HeYEYVepKdk555RsCG3NVKjEnKz/QseSQYvmYL3oq172SysQaBgO36ijy3OLzUt3m1kPyPpumjslK0VMRC9zLPcLVr2ZnnUWwGQ554HRfE9l0ngNjsoYQreNktPP9FuxKRaK9y4+atrRwI3kuA9Bdlbn15lktT3ZRCmh4RIN3A+vfmSaAulpzprkW0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR11MB6403.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(10067099003)(261009223027099003)(261009221227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(6133799003)(11063799006)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MmlWZDhmVXQrUnF1bTN6eUV4dFFFOUhTVUZST2ZtWU10UGhRRHFTRWVGQktl?=
 =?utf-8?B?U3BvRTcyWUM3aFdqVTRadVFZZ3ZWcllJQ1Jzei9hZjkzaStSM05aS2FFQVQv?=
 =?utf-8?B?WVc5a2U1OHRGbklQbk5STzRxemxBNlFJVFJ4VVlUKzVJR3ovbzZVVmd4M200?=
 =?utf-8?B?NTk1clMrcTlwRWdhWWkyLzVmc3I5MCtWeWxLc3NUSitTaUUrU09xbWNpYTZ1?=
 =?utf-8?B?VVJhYnUwRDA0NmR4SzYwSHRRMm95K25tbFNGN1lNWGhIczRyNXJRallrZWEw?=
 =?utf-8?B?aEtBY2x6QUpSRlY1aVdRWUZpajlHdjdkQTR1QzZTS3h6ak91S3A5ZG9aOGcr?=
 =?utf-8?B?cGRYbG1EVUV1ZWFJckN3ZUl3dDRIUVE4RUdEUk9mZy9VZGZNZ0x2a1RMUTNP?=
 =?utf-8?B?MDBTN1VzY0ZLbGxSVHkwK0VZUHhzTlpSZDZYNzhtcUxsQlh2d2srZ1pTNnR0?=
 =?utf-8?B?WDM1SGZTeGMzQVVKRWRaUzRxY0dyV2JSYXduUVhBOWdqcDhSK2lRUXUwNFpB?=
 =?utf-8?B?Um1RSWNya0FXZkZxbVU5L0JKVnY5eWJXamt2SStrRFNpQ1hBNDI1dGVDNlYy?=
 =?utf-8?B?MlAwVDIwM1JRL1UxbmkvT3k3OGc3VUFOcW1JclNQQTkvV3Ztdjg2bzZMWUdU?=
 =?utf-8?B?TUx3TkI0ZlZLNDdiT3BaclRUY2RLOEZuM0FSdGJUSXdVVWx1akFTNkRQZ3ph?=
 =?utf-8?B?UHdlc2swRVg5SUNrMmNTeWRmb2Z4RUpyWGdrdW1DV2M3N0l6QTF3ZkdwbTlE?=
 =?utf-8?B?eDdQNS9GOStOZmx6SmJCaStrT2Z5M1lWNXpxTlJGRkZra1RQWk9hVGFkYVRH?=
 =?utf-8?B?YkVnTHdVY2xpdlBGVHczKzY1dGNqemw5dU9mVHVKWWdmaGJlMDhrcm5PU3Fk?=
 =?utf-8?B?elZTL0JoZW81eUIvQ3haVmJjVzVVL045d3cvZDQzMytwK1dadWttUWZodVZM?=
 =?utf-8?B?RTNtL0poY0ZiVlVaSWZTMlRXMUFOZGdGR3lVcWhaM2cwbXJkVllqU3lTbFN2?=
 =?utf-8?B?cmE2bUJsYmg5Z2NvSUlHN3NyMG5oaEJlU1JkRkxoRWRCY0tvdmh0SXZLSEVk?=
 =?utf-8?B?TEVYVjZUSW9jOUlEelVBVGRUVmNxMFN2SndQc1ovT015Y3dyN3BRM1ZDVndm?=
 =?utf-8?B?dS9qbkdXeDMrZjhETGh2cnZSRnB4TUpoZGkyMUhTYmQ0R2FDSlN1ZGxvV1l0?=
 =?utf-8?B?blZFRW83Ty9BZElkbHpER2sySitDZFE3b1ZObjN0OWJPSUJMcFJWVmI0T29s?=
 =?utf-8?B?MmNhenlwM1RadUt2a1NBVFhxYkE3RTJHdkZWL3dYZUVRTE1yY0hsVVdoaWZU?=
 =?utf-8?B?b09zOHU2bVFCd0lUZmpsUzkrTFI0cm1EVTVxeUFadE9oaEZpaTIyTmxJMjE2?=
 =?utf-8?B?MDQ1STNlczZwUE90bHowd21ubzFzMWxoS3FFVW1QWlIrZi8wUHRUQjgrcEVs?=
 =?utf-8?B?aHBGTVZhNjdobldsZkxzQUVwVWRkc3RkalRYS0hNd2x0bUF6WUwzRDR2QUNU?=
 =?utf-8?B?SGExRVIwbm5XRmN3VVVaMXF2R2l6T0trb3ByU05adzZmN1p5ZlJiRWFMVzFs?=
 =?utf-8?B?OHJ0ZnIxQWFva0NHL1plaTBSRTh6N3JUbDJEMzNXcGFRYUdzL3B6aWhrbU9I?=
 =?utf-8?B?b3MwU1krcTQwaWhOM09sTVRhKzd0aVU2VnF1VHVuUVRYWmRuV1QzWHBsR3NF?=
 =?utf-8?B?Vldqd1RJMUhtK2xzUE1iNDRkU2dkTGVBV2tzYWFBWDBxZ3d5aXVGSFNPa0lI?=
 =?utf-8?B?dlQ2YjRXNjY1U1Z3MlZPYjhpK1hxTmN3RFFjMWpIaHN6aGE0SDNLTG03Q1Jr?=
 =?utf-8?B?RU5OSEN5aWtmaGJFOWhnaS9JdU5mV1UvOEdYVFpPYXBCNWhieFUxNG11bEFy?=
 =?utf-8?B?SytRUE9pTUZYMkhWaDJLZjVBTWI3bGtGOUxpRXZrM3crNnhkdS9DSitoVkds?=
 =?utf-8?B?eFlzSy85U0VIeHJIV0YrdUs3L01tUnBjVmY1UTNURDgvQlZTSTFVY1dHR2xn?=
 =?utf-8?B?N2NBcXd0NmVkTk9rTFU2bFVKOUVvWVRadjFwZzZxd0ZteFJpelVMMmN1azlI?=
 =?utf-8?B?S2c1eUtvWlJkUnU3d1VxZkRLbHMyRkNBT3hsbzRRTDIxM1A5dzg1TVBaS0xp?=
 =?utf-8?B?dVZyZE1PVXFtY1pXRDBRMEZBWUxIZGprZnB2S24zYVBVTzhEbGlIYld3T1B3?=
 =?utf-8?B?WE9KZ0RsQmlnaXQ5RHQwTTUxTVc1eDJZOTZ2OU12U01GQmZGRHduaTUyNkhl?=
 =?utf-8?B?bUZhVzdPT2x1RTFBT2pwUkZHMjJpL1l3YzJFdk9VSFViejNVdlRuSDU3Qyt0?=
 =?utf-8?B?bDFpc2taZUExZnhndWFBMnhaK0VPTnpFcmdrZ0hGVEc2MVlxSG5xQT09?=
X-Exchange-RoutingPolicyChecked: jf98qqZynXF2neJqfT2G9bDW1KXzVrBJPwLRVdQ+ltaemyS555YJ0nd3K2bUAKCeIznnAvZhYTvcnq8oMvHeHgPBZR0BIqI4rxAjtnWuFYxOuL5Ff3lnuafTizsf4gw38j06fuauQx9rnQ7Phiic8fvU2r4JYfN4El7bXZbVpLz30lQAxzwUeCzGM+NrW4twZRohgHphzcq9/ErxSFWNM6ftnauqno3xlhEWDrz1iMOQSWRIRQ/1Piaz1MG9K/eNvBGAPMHvk9kJzE/4rB7tqAdO+gCSfsTFcsx0RJTbsliqjyK49ZQY0ljhldKYe3IHzUwWvGtCVVJA6QnFDfmzvQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: e0c5d553-2015-4b11-b907-08df5ce2ae83
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6403.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:41:17.2046 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4W1coMu4SzqYsXyeglEdowaF0xkNrEkd7GFIfz+7q0FMxLH+i9ee6b6Y+tp1ZpHQzeuaxv2zJGc0UQWJe2L2yA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB538038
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

Hi,

On 17-12-2026 11:39, Hiresh Kumar Yadav wrote:
> Add a read-only debugfs file, sc/ocode_status, that reports whether the
> OCODE firmware is running on the System Controller.
>
> The file queries the application status through
> xe_sysctrl_oobmsm_fw_status() under a runtime PM reference and prints
> the state from enum xe_sysctrl_fw_status: invalid, not loaded, booted,
> initialized or comm failure. A mailbox failure can then be told apart
> from OCODE not being loaded or booted yet. The file lives next to the
> other sysctrl debugfs entries, so it is only created on platforms with
> a System Controller, and it is readable by the owner only.
>
> This lets tests check the OCODE state after probe, resume, or a forced
> load, without parsing the kernel log.
>
> v2:
> - Print the state from existing enum. (Rodrigo)
> - Limit the file permission to owner. (Anirban)
>
> v3:
> - Document both causes of comm failure in kernel doc. (Anirban)
> - Use lowercase status strings and drop default case. (Anirban)
>
> Signed-off-by: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_sysctrl.c         | 16 ++++++++++++
>   drivers/gpu/drm/xe/xe_sysctrl.h         |  1 +
>   drivers/gpu/drm/xe/xe_sysctrl_debugfs.c | 34 +++++++++++++++++++++++++
>   3 files changed, 51 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysctrl.c
> index d362e8156fca..6fe04d445575 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.c
> @@ -200,6 +200,22 @@ bool xe_sysctrl_is_oobmsm_fw_ready(struct xe_device *xe)
>   	       XE_SYSCTRL_FIRMWARE_APP_INITIALIZED;
>   }
>   
> +/**
> + * xe_sysctrl_oobmsm_fw_status() - Get oCode firmware lifecycle state
> + * @xe: xe device instance
> + *
> + * Callers must only invoke this on platforms where System Controller is
> + * present (xe->info.has_sysctrl).
> + *
> + * Return: oCode firmware state, %XE_SYSCTRL_FIRMWARE_COMM_FAILURE if the
> + * System Controller could not be queried or returned an unexpected response
> + * length
> + */
> +enum xe_sysctrl_fw_status xe_sysctrl_oobmsm_fw_status(struct xe_device *xe)
> +{
> +	return xe_sysctrl_check_app_status(xe, XE_SYSCTRL_APP_OCODE);
> +}
> +
>   /**
>    * xe_sysctrl_is_diag_fw_ready() - Check if diag firmware is fully initialized
>    * @xe: xe device instance
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.h b/drivers/gpu/drm/xe/xe_sysctrl.h
> index c0b6d4330c88..b1c75ae279d8 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.h
> @@ -21,6 +21,7 @@ int xe_sysctrl_init(struct xe_device *xe);
>   void xe_sysctrl_irq_handler(struct xe_device *xe, u32 master_ctl);
>   void xe_sysctrl_pm_resume(struct xe_device *xe);
>   bool xe_sysctrl_is_oobmsm_fw_ready(struct xe_device *xe);
> +enum xe_sysctrl_fw_status xe_sysctrl_oobmsm_fw_status(struct xe_device *xe);
>   bool xe_sysctrl_is_diag_fw_ready(struct xe_device *xe);
>   int xe_sysctrl_sdk_api_version(struct xe_device *xe, u16 *version);
>   
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c b/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
> index e0db099ef0ad..bc6b81f1c4e8 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
> @@ -472,6 +472,37 @@ static const struct file_operations xe_sysctrl_mailbox_fops = {
>   	.release = single_release,
>   };
>   
> +static const char *xe_sysctrl_fw_status_str(enum xe_sysctrl_fw_status status)
> +{
> +	switch (status) {
> +	case XE_SYSCTRL_FIRMWARE_APP_INVALID:
> +		return "invalid";
> +	case XE_SYSCTRL_FIRMWARE_APP_NOT_LOADED:
> +		return "not loaded";
> +	case XE_SYSCTRL_FIRMWARE_APP_BOOTED:
> +		return "booted";
> +	case XE_SYSCTRL_FIRMWARE_APP_INITIALIZED:
> +		return "initialized";
> +	case XE_SYSCTRL_FIRMWARE_COMM_FAILURE:
> +		return "comm failure";
> +	}
> +	return "unknown status";
> +}
> +
> +static int xe_sysctrl_ocode_status_show(struct seq_file *m, void *data)
> +{
> +	struct xe_device *xe = m->private;
> +	enum xe_sysctrl_fw_status status;
> +
> +	scoped_guard(xe_pm_runtime, xe)
> +		status = xe_sysctrl_oobmsm_fw_status(xe);
> +
> +	seq_printf(m, "status: %s\n", xe_sysctrl_fw_status_str(status));
> +
> +	return 0;
> +}
> +DEFINE_SHOW_ATTRIBUTE(xe_sysctrl_ocode_status);
> +
>   /**
>    * xe_sysctrl_debugfs_register - Register debugfs entries for System Controller
>    * @sc: xe_sysctrl instance
> @@ -497,4 +528,7 @@ void xe_sysctrl_debugfs_register(struct xe_sysctrl *sc, struct dentry *parent)
>   
>   	xe_sysctrl_register_entry(root, &sc->debugfs.mailbox, sc, "mailbox", 0, 0,
>   				  &xe_sysctrl_mailbox_fops);
> +
> +	debugfs_create_file("ocode_status", 0400, root, sc_to_xe(sc),
> +			    &xe_sysctrl_ocode_status_fops);
>   }
LGTM
Reviewed-by: Sk Anirban <sk.anirban@intel.com>
