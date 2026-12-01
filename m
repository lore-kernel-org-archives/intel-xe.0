Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC28606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 09:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MBc7UZgu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9032B10E95F;
	Tue,  1 Dec 2026 09:13:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A76B210F6B8
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 09:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796116419; x=1827652419;
 h=message-id:date:subject:to:references:from:in-reply-to:
 mime-version; bh=39DxLBkkjzdZDxzQtsbCdvMMoPTxxBuRlFQNGsXhOV4=;
 b=MBc7UZguHnW0wApzfQLQn1uQNdbJDNM8ku1lk3fljoox6TPsRAkZoak2
 eXM3RSnR1ujxCVUrGRcPPZYqsbzuAUVV9ZqcZnBj6VYMi+WyCPDtmlow0
 8UG8IZ008b+jfKI/02qPpkAwKbvCTCealU4Rq2LVXQ9qB65s1rN/6RCdA
 ZMtivsemcW55R5E7KfY7A3d5VwqY5T+8pPQyz8Fca5EsyWOM3+xCcGuvY
 8NXIRMngPy1mJbNRf0ZQkVBciy7rkNd/TfaQ5sp7YFfDZN2Y5FNtM0ZUw
 CRAEhspF4d+TdsBtiBvAeT4piXs2NZFt+TL1+thUEi2FsT2+xBQwCm1nW A==;
X-CSE-ConnectionGUID: ZzPqous9QEK1eKqxNMLuqg==
X-CSE-MsgGUID: 1X713sEqQ7G9nPTeGBpy1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4893114"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208,217";a="4893114"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:13:39 -0800
X-CSE-ConnectionGUID: j5cOF6l2QXuaeEsfBcHxCg==
X-CSE-MsgGUID: O2ueMw4aRpq0iKaWQtFJDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208,217";a="4650049"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:13:39 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 01:13:37 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 01:13:37 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.11) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 01:13:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j1AxiMiTPd5E/AUWBvBWvWxHY3qKNM2NuU1NwkJxT1zPDDjuxv1qvOMZH5dlT6SXGO+V+q6TOUK06yvP0n34StF95tFot/k7LnqafPD/4UxR2EiKM3JNhC4s55VKzWlulH6+c9BodpRTKCyTWv/uLqLF2M49FP1VnpIoUFGIKwZE82aOkFY4SXQKLf+Ojk2cBsw/Pn6y4KRwzMBrmZYOoT3PqYk8KpZC8tS6TqqVu183C++4RfmZ0aWqET3JkAvPFfMmc1ywtd5EGCJY+cQnPfivZfvn/1EgGi/Xx8thrKLR0PwEMSEpZowBuKE2Uuk2sfQPYy9lnLKuXdPaJlUwMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=39DxLBkkjzdZDxzQtsbCdvMMoPTxxBuRlFQNGsXhOV4=;
 b=Ck8GHjM8pfwF5ykjKvggJwPiIUSpp8ZUwzANSMv4TLwGqJKFhR5qO9GaU8VEztPE5TlnrPoJGmeJO77PH9Mu2wbLLJY8kxbdYWYCC0hpW52nSRovnuhVHH3MganQtQKks5cAOKCq61O6Kk4XXGsKgkeSnSAVDdA1dN96nLPexeC/Zcotei5MdG/Osr9a/sQEhtGBtnzFzYJxNS1Gp6+E/9lcB1HJoq1YSdorLEtr9WoJcbsxYHyoNpYk8UoTopQDV23ystnY8WATcfiJLtGXChnSLVXBkDbvocTh4kr5WmR7vKRm0arbCZxcg9090yP64mWvVVYKJuIh+rJV2LucSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV0PR11MB9792.namprd11.prod.outlook.com (2603:10b6:408:385::5)
 by SA3PR11MB8117.namprd11.prod.outlook.com (2603:10b6:806:2f0::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 09:13:35 +0000
Received: from LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8]) by LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 09:13:35 +0000
Content-Type: multipart/alternative;
 boundary="------------hA3p6LFuHgE1Gsp0qMCSJxF7"
Message-ID: <2b52c302-688b-4995-a559-b7fd8d42fb13@intel.com>
Date: Tue, 1 Dec 2026 14:43:28 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/5] drm/xe/i2c: Expose AMC alert reason through sysfs
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261127061333.1019047-7-badal.nilawar@intel.com>
 <20261127061333.1019047-11-badal.nilawar@intel.com>
 <sashiko-outbox-236738@kernel.org>
Content-Language: en-US
From: "Nilawar, Badal" <badal.nilawar@intel.com>
In-Reply-To: <sashiko-outbox-236738@kernel.org>
X-ClientProxiedBy: MA5PR01CA0065.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b7::17) To LV0PR11MB9792.namprd11.prod.outlook.com
 (2603:10b6:408:385::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV0PR11MB9792:EE_|SA3PR11MB8117:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d2a8684-a7a3-47ba-c02a-08df4f8b60cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|56012099006|10067099003|261028144727099003|261022113327099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|13003099007|8096899003;
X-Microsoft-Antispam-Message-Info: lL6Gj2n7Yn2qpFrmjfuxhYzn9U98Tfr4K8eUhPYXFaxzJ2fdj40aifpD4JSHeKgUzzzH3T6o5uRDuseW5VLmNiQY/CFYdinJlkOhI7z/f/0KFn8sBak6yceYKjT8ITAqisHcZ6qzUBhLLw7W5b+4762YZ/0igpKRoaBCJ/kIYY4lSpAxqUDJtFaBjCSRSLrqAgEX0GQa5+u4hjXSie+eXcpUulXWr/1/iYUxMpryNv2mPUpOyNWbnFbsIFl3ChqCHXdX1I5uo5m1zLccddtZvO5Z5lDCSEbDXDE1zMT/G8FGLILzZi7OkBo6yjaXDWjZP6lW9zB2FGD0ksZTeeJlV51oQfYCyiVl6VUW+CtoBAROBbBzo/5stp0zawn3jFiO6rsALZdp6na8H7AlmMVjOy5TJ5BJZWiXggALIuXmjyzM2dOtMvCg0COy7NVlYZnNkxSvwTbRjDK7qwY0mcUM7t7WnNuZqNACisrjS8lTNCfLo7s5mvrxO9CEnFMgVeE039KdBYVPlmy+usx23bkk681iY1BbdBd/av8s/rUBc2C5HXOcLGGibKl0XUWV74h90njWxWmpCjf+eS34GFTi7JEv7CLda682BPtOYlpvPLA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV0PR11MB9792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(10067099003)(261028144727099003)(261022113327099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(13003099007)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VWxucC9CV1BoTForQ3RJNVdQTkZCNFdpbndWeEhhalFpOFg2aHlXWkNFNWpT?=
 =?utf-8?B?NUFlNEtZM0g3RUhNNExEbWRweTAvQkdGQVd6L3BzRlFkaERPRnUwVEJNaVBX?=
 =?utf-8?B?a2JhNGx3MWFZUjB6N1Bqci9GK3d6OFdpcGJpSVhwV1A1ZUdXb09Mc2c0QVpV?=
 =?utf-8?B?Uis0ODN4c0w1NVZZTlJkWVVtR3Nrd3h1Y0tzSGh4ZnA0RVlobHhtUERLV0o3?=
 =?utf-8?B?Q2c4RWFnNUFSR3BMUktQd0pmdDJ2RThXRXFHUmx5azlTQTZEeXhDUXk2VzRW?=
 =?utf-8?B?eWlMK3kvMlhHbHFQU3l0cFFNV3BETWFBODk4OGVDY0tKOXZsVTZlQmxZWHAv?=
 =?utf-8?B?VXdDdU84dmZWMzdiQzBiNnBmYm1VdEpJVHh5c1VLcm9YRGhYN2VrRkh4Sm9B?=
 =?utf-8?B?eXhqbmJFeTlNS003WHd4SnU5eFZkK2NvbUlCZ1FqYVFGOXEyZHRHSDJsbXFY?=
 =?utf-8?B?Z3lkNGE2akZ6OFp4TkszZFcvMXFvVHRxNjV3RGx2RHBhTlNFQW9LWlowZk8w?=
 =?utf-8?B?S2w2S0QrQjJPL2pSVjlRSGRvWnJ2WDVrem9nV0RNVjdlQWFLS3VHcitmeG4x?=
 =?utf-8?B?WWVucmRGbm1NVUtINVVsdVJzeTJ6R3NNak14K2VSMVRLTjRKaFV6aFZYODRP?=
 =?utf-8?B?SmxYVkVSNURhOGxldmJWVWk1REFMMHZmVDlyUTJNNTAxekNnVnNncmJsWlgr?=
 =?utf-8?B?UVdjOFJzcnIrWSt0czMvOUtUaGRnaGhvWEVhVUxGc3A4MVhpVkt6ZG93N2pB?=
 =?utf-8?B?LytYZlI4UktIVTF4b3hTQUQ5ekdUbDVjWUVYTENMWUhVWXhIb1pvUjV6MWI1?=
 =?utf-8?B?c3RJdk9HOGNZYjJWUTFLVUhpZ2kyNVhDOHFZZ255c1ZuMUNFWGdmYWpocE02?=
 =?utf-8?B?TndxS0NRRjhPVFM2VVErOU5XbUVwNVg0cE05Qy9SeHJqa2hZRXV0Wm9HdVR2?=
 =?utf-8?B?QjRVclE1bm9GUFNHUTZ1SDhHNktHU1h4MDFGWWR6MUxhcm5qUDdZSm94VEs5?=
 =?utf-8?B?VTJMS01SeCtRSTByaEZXdG0rMW5scnF3U0tTNEVaTjFHNWdLVlhUY08wUTQw?=
 =?utf-8?B?K0FTcmQ3TzJCQ0t6cjQ2TGhsaXRWR1M0eXo2L3lOakRwbGpleSs1MHBPWnpK?=
 =?utf-8?B?VTBsQ2tBcmhDaFJYTHlPelUxcFRvNXJNYmgwb1lvREx2eDhRalpRYnhqVm1a?=
 =?utf-8?B?OGE2N25GQ1pGZ25JOWVGaURkbjlYYVF3dWJQMExiYnBlSDlReTRoM0lNV0wz?=
 =?utf-8?B?bXJMQnNXbWJDcUV4Tms3MnNVZDZBdFBSQll3M2ZJbEVrcUM4RUhqeXlzSWxp?=
 =?utf-8?B?ZFRRbmR1T1RJUHRUWGFMZjVDalBQWlhrRldXRGtsRDFRV2ZIa0VXWE9hVjRh?=
 =?utf-8?B?bC9qelFzZ2pjcW5wYTM1ZHFMVnVONi8zT0NvWTJKVS8wV3N2N3BreHdzdXdr?=
 =?utf-8?B?UC9TOXRoMWZ6NW9Jbk01ZVF3bUlLT25laGRvVEZrenNVNnRsL1daUXFwVlY4?=
 =?utf-8?B?d1RDUVcrc3VjODBlZ0xSR2FpUDExdmRUOFZ3cnEyMngyZ3NWTFMyU2UrT1Y0?=
 =?utf-8?B?YzlKQ3JuNXZhYjM1Qnc1dS9WTkZxR0x3eU1Fcmp6MDN4MGRvcjNiT1hQT1Er?=
 =?utf-8?B?czBNVEg4TlFmRFNvUU9mTTZHSE5taStxOHZGRGh3ejc0MVdGR253OHg5eUhP?=
 =?utf-8?B?VjFCOUJFR1JaazNUbkh2cS9NU2Zla01tTEN5eE8zNVRXcEwvQllnR01WR1JS?=
 =?utf-8?B?cnVZMFlZMU5kSlV2RmRBUXpQYXpIc3VZcUQ0cDJ2blErQ1pPRGQ0V3hodXI1?=
 =?utf-8?B?am0yeG5IbmtJOHdMVlNIQ0pVSlMzREdYVm11TG1Oa2pDTmhESmZZVnVMTmJX?=
 =?utf-8?B?N1NJUFVrajFIS2FoUHV5MjlHL3BUTG9QbW1Ic2traEZJR044WXdRZGNGT2Fi?=
 =?utf-8?B?NWJ4TlI1V1NSTXRYYnZnSlNaQVJYNWhHalRsbFkwdk9GbVAreXF4QjFnWFls?=
 =?utf-8?B?T1oyeHJFVHZidGRHN0paVFBFRjlqWU96bkg2blpOUllKSm1KdWFZMW9WdlFr?=
 =?utf-8?B?dmhUMFdKRmJsUSsyMDMzcHNtQzM5Wjd1eTU2L1g0RnoxaEdyeEdnOG1xR1J2?=
 =?utf-8?B?aXRuOUFXUG5OZVdNVHhkc2RMMEk2KzRzczFQc1haTTBFaCtjZEtWek84NGxV?=
 =?utf-8?B?MkpUMndzNnlJN3k4eVFWVlVlc0VRZ2ZOSjJ0SUN6dXp3ak1RZVJwdnNtM1Ez?=
 =?utf-8?B?M0hNL0RFWnJGc3RpWWhvUERMb1hOVERRWEQ0c01ESFc4NjRmTW5PYjZDSExU?=
 =?utf-8?B?STVmVHpidGJIcDlLM2tFazRZcENRVHdLTGpsTURJRU85NzluUitldz09?=
X-Exchange-RoutingPolicyChecked: Er14EYOMLgtY5AT91Ts1J/6yuRNgnaQpSFfbe8awm7ls9ws7viXYL6cIJiarCzxtJsz8YHXz6Wv5AQzJDMWAXYocXYMAQUivvuHcUImLOAopocOSRpZBS470A/XpxPu/p2+VJdPrLaHGKDCBcAeSXpzMzy8EARB1pMo6YFadiG1talY6Lex/Un8x0VbWBQNaA4Jjnp6lmyvgW+3zGS3WVfMMgaRo0+pWwTd32eagsrgp6wsypPuUNcoZpdeJMw5ZvmwO8jqUpNTpFI/sOEu+h//K+CTXWLqir9ZouSlZltxqQY9hWu2WDNc3Ia+SqTSLnghrFtOU9tdQnlK6E12AJQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d2a8684-a7a3-47ba-c02a-08df4f8b60cb
X-MS-Exchange-CrossTenant-AuthSource: LV0PR11MB9792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:13:35.6109 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Gq1i4u3e0CPmp29poUzzjAem+C5WWTp3JpHxiWVTPacTHl0NqeTiV5nBexxOzZfISgd9EnUY0o9swNWX9YHryQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB8117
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------hA3p6LFuHgE1Gsp0qMCSJxF7
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 27-11-2026 12:00, sashiko-bot@kernel.org wrote:
>> @@ -202,13 +255,21 @@ int xe_amc_init(struct xe_i2c *i2c)
>>   	i2c->amc = amc;
>>   	amc->i2c = i2c;
>>   
>> -	return 0;
>> +	ret = amc_create_alert_sysfs(i2c);
>> +	if (ret) {
>> +		kfree(i2c->amc);
>> +		i2c->amc = NULL;
>> +	}
>> +
>> +	return ret;
>>   }
>>   
>>   void xe_amc_exit(struct xe_i2c *i2c)
>>   {
>>   	if (i2c->amc) {
>> +		amc_remove_alert_sysfs(i2c);
>>   		cancel_work_sync(&i2c->amc->work);
>>   		kfree(i2c->amc);
>> +		i2c->amc = NULL;
>>   	}
>>   }
> [Severity: Critical]
> This problem wasn't introduced by this patch, but can xe_amc_exit() race
> with an in-flight SMBus alert interrupt and cause a use-after-free in
> xe_amc_handle_alert() [1]?
>
> In xe_i2c_remove(), xe_i2c_irq_reset() disables hardware interrupts and
> immediately calls xe_amc_exit() without waiting for in-flight interrupt
> handlers to finish:
>
> drivers/gpu/drm/xe/xe_i2c.c:xe_i2c_handle_smbus_alert() {
> 	...
> 	if (stat & DW_IC_SMBUS_INTR_ALERT && i2c->amc)
> 		xe_amc_handle_alert(i2c);
> }
>
> CPU0                              CPU1
> xe_i2c_remove()
>    xe_i2c_irq_reset()
>                                    xe_i2c_handle_smbus_alert()
>                                      if (... && i2c->amc)
>    xe_amc_exit()
>      cancel_work_sync(&i2c->amc->work)
>      kfree(i2c->amc)
>      i2c->amc = NULL
>                                        xe_amc_handle_alert()
>                                          queue_work(..., &i2c->amc->work)
>                                            <-- use-after-free
>
> Queuing the freed work_struct corrupts the workqueue lists and crashes the
> kernel.  Synchronizing the IRQ after xe_i2c_irq_reset() before running
> xe_amc_exit() would prevent the handler from racing with teardown.

This is per-existing issue, will handle this in separate patch.

Thanks,
Badal

>
> [1]https://sashiko.dev/#/bug/linux-e2bb2e7e-d158-4981-a226-338921893668
--------------hA3p6LFuHgE1Gsp0qMCSJxF7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 27-11-2026 12:00,
      <a class="moz-txt-link-abbreviated" href="mailto:sashiko-bot@kernel.org">sashiko-bot@kernel.org</a> wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:sashiko-outbox-236738@kernel.org">
      <pre class="moz-quote-pre" wrap=""><blockquote type="cite" style="color: #007cff;"><pre wrap="" class="moz-quote-pre">@@ -202,13 +255,21 @@ int xe_amc_init(struct xe_i2c *i2c)
 	i2c-&gt;amc = amc;
 	amc-&gt;i2c = i2c;
 
-	return 0;
+	ret = amc_create_alert_sysfs(i2c);
+	if (ret) {
+		kfree(i2c-&gt;amc);
+		i2c-&gt;amc = NULL;
+	}
+
+	return ret;
 }
 
 void xe_amc_exit(struct xe_i2c *i2c)
 {
 	if (i2c-&gt;amc) {
+		amc_remove_alert_sysfs(i2c);
 		cancel_work_sync(&amp;i2c-&gt;amc-&gt;work);
 		kfree(i2c-&gt;amc);
+		i2c-&gt;amc = NULL;
 	}
 }
</pre></blockquote><pre wrap="" class="moz-quote-pre">[Severity: Critical]
This problem wasn't introduced by this patch, but can xe_amc_exit() race
with an in-flight SMBus alert interrupt and cause a use-after-free in
xe_amc_handle_alert() [1]?

In xe_i2c_remove(), xe_i2c_irq_reset() disables hardware interrupts and
immediately calls xe_amc_exit() without waiting for in-flight interrupt
handlers to finish:

drivers/gpu/drm/xe/xe_i2c.c:xe_i2c_handle_smbus_alert() {
	...
	if (stat &amp; DW_IC_SMBUS_INTR_ALERT &amp;&amp; i2c-&gt;amc)
		xe_amc_handle_alert(i2c);
}

CPU0                              CPU1
xe_i2c_remove()
  xe_i2c_irq_reset()
                                  xe_i2c_handle_smbus_alert()
                                    if (... &amp;&amp; i2c-&gt;amc)
  xe_amc_exit()
    cancel_work_sync(&amp;i2c-&gt;amc-&gt;work)
    kfree(i2c-&gt;amc)
    i2c-&gt;amc = NULL
                                      xe_amc_handle_alert()
                                        queue_work(..., &amp;i2c-&gt;amc-&gt;work)
                                          &lt;-- use-after-free

Queuing the freed work_struct corrupts the workqueue lists and crashes the
kernel.  Synchronizing the IRQ after xe_i2c_irq_reset() before running
xe_amc_exit() would prevent the handler from racing with teardown.</pre></pre>
    </blockquote>
    <p>This is per-existing issue, will handle this in separate patch.&nbsp;</p>
    <p>Thanks,<br>
      Badal</p>
    <blockquote type="cite" cite="mid:sashiko-outbox-236738@kernel.org">
      <pre class="moz-quote-pre" wrap=""><pre wrap="" class="moz-quote-pre">

[1] <a class="moz-txt-link-freetext" href="https://sashiko.dev/#/bug/linux-e2bb2e7e-d158-4981-a226-338921893668" moz-do-not-send="true">https://sashiko.dev/#/bug/linux-e2bb2e7e-d158-4981-a226-338921893668</a>
</pre></pre>
    </blockquote>
  </body>
</html>

--------------hA3p6LFuHgE1Gsp0qMCSJxF7--
