Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768DC606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 25 Dec 2026 00:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g9P7zCPB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A46A10E89F;
	Fri, 25 Dec 2026 00:22:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37F3F10E89F
 for <intel-xe@lists.freedesktop.org>; Fri, 25 Dec 2026 00:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798158132; x=1829694132;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=hNU9u3A+rDE3orXzh7nP20r9w5ktm+DFmKBbMQirb18=;
 b=g9P7zCPB8Xu0G5vU5FZ2CX9zLWALGiWZA4PfPZzKajsXOKoc/5hAo0RS
 JJzWtHnbweIvcY+9ayMuMfSxI+C3mKoL3wRObrF5gPlg0JXqFNrYXU8Uy
 FZOBxc4cYbOmFHSxqQd2GUB4qAe4ZAOEnyNrMNdmajlLDyOPCI5zDjOQh
 2rezyHg+s0A9YqJrnLdztc3VmbHj/1zicTEQOtMZSNYRu76APvKZxJt2H
 +7ZrQxSOROCu4/Jbs1BnPoMHsCx+0JVZkDyYP3hw3pLUXVsLL3CbLA21i
 wWSt1rcckSoeb2A+U6srv+haqLEMbD7i6DbcdiCHl3zMcp/fRzVUi2Uem g==;
X-CSE-ConnectionGUID: nGGjUE2fTSi+DtlwPVzT8Q==
X-CSE-MsgGUID: f/IT0J1KTY+ORA83vLaq7w==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7197792"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7197792"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 16:22:12 -0800
X-CSE-ConnectionGUID: GPLCm+iWRn6x8iShvfzOyg==
X-CSE-MsgGUID: 0nGDTCv+SBKLE+9AH8/Dfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; d="scan'208";a="21567420"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 16:22:12 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 16:22:11 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 16:22:10 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.24) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 16:22:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UjwyuKm0/GDue3mz3jNLsphuonTTfBX0DiJ39oUOtkzmPc+wClnjNKTpFw2X9lRP8pmrvcIPw5IJAWDSeYyBKoDZBrfc3QCk8bBxvKyV1rRcwBlZE2IgYq73uHfS93frEh1Y/GKrtgEU888wvO8YoUzr5/K+0ntvl9LHR9P7pfW1s1HF1T2sAG5Cq4ChCXNt7gJNj/R/0en8YnGGOrKA/dqxICgO+fDXHTKOTUNeuw4tMEC5iPqrbo+3MBAcC1MTJEHDdnIk9TDhhuDFCO2Rm9Fm35emYPYdMlEHLuRlyJMt4EWz6m3ArUnj1KQpmdHFigkFYDIDmljEGOngLCDutg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hNU9u3A+rDE3orXzh7nP20r9w5ktm+DFmKBbMQirb18=;
 b=eYZRGYUoHm7xrxxUmJORWzMlo9Y/N91jEA+dYvqsK5yUML6uVuI7mAD7u/wJ7hcCsJZuxUygsn0a+bbkGJeXOLumgEgJRmbEJshpIk7Z9Ms1wMQXtpRrEnCft6ouRtB5aLatAz3BEJtSFjirXBLRCpm05XalWeBUJVp2wEs7ReaTvFBCjMGpO3AFMzQMstmCvbioaNniNB/p+N12ZtIj+hyTC++9qpPwE6Qfe9BiV0QWHd84dD9ePHoK92PDprlmaQAHIqh86yYwDmDG8FNoQ6QkQ++zrPsfEwCPKh8OvdxCFhI/hV/Ht/M1dHNIHPBVOG/LQUGY5RxJXsX/wAl4bA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by DM4PR11MB5995.namprd11.prod.outlook.com (2603:10b6:8:5e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 25 Dec
 2026 00:22:08 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 00:22:07 +0000
Message-ID: <90a0827f-3c16-46de-82e3-09494e32f8ca@intel.com>
Date: Thu, 24 Dec 2026 16:22:06 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/7] drm/xe/uc: Add FW file fallback support
To: "Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Filipchuk, Julia" <julia.filipchuk@intel.com>
References: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
 <20261223230344.241619-12-daniele.ceraolospurio@intel.com>
 <c639d1a5302acf8a7d715e657439826f709d70cb.camel@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <c639d1a5302acf8a7d715e657439826f709d70cb.camel@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0203.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::28) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|DM4PR11MB5995:EE_
X-MS-Office365-Filtering-Correlation-Id: 00ffb455-699b-4349-fac7-08df621d1bc7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|261223233116899003|376014|4143699003|11063799006|5023799004|56012099006|3023799007|22082099003|18002099003|261021123027099003|261009223027099003|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: VXukQP0TQq+qWHqYMS/bX4VHPWuC5vqGKZFET0+T7Vl+Cvkq3G/MD8LEGdJQulhOy5kcDeFJG5/Ga9RRbKWrb4/uBRuGc2sBp5qufPq/jlTAFjAxHjFoeCiSyqurUKdwA3KR4wn/OzuR1hlsXo+6bEivAUWBSSxvbZ1R3Sbwdv1CWjRXYtSFRamjIcwpwAJX14C85gc1+Ts87fh/logJ985y9hp5ExX9nQAjSegtiJ8vCTQY3o414hPV+3jUl+S+hykV3zQvgWkF86LnVX5yAsLDWPzHJv2DzD1H4J3xIRAUYSZUM3bUR3klsdLU88bjIAymktTgtJATk5XliJT4/7xG8zosIpa/JW0oEB+kKLAFUWfTAv2TE6SPh4ZvmefLOfGv9/PRVJ0e8RV63IVRvFd5lT2dD9OyVfGHMmIp/i0GBzeJqHbB1WUmsLPisJOBBdHq1AxyER6vpbXWb/ICx5EtmwLIK9FG5nw7QK729GuJXxaxYbkSAPVknNNtgy1B0OBPCkmwGz3ycbJZqbl27DlFYVTSHoJjjtLAn1w+Hec5m//TXQTP1whUwBkdn305U8EY66zZPjAUC+62sQsid58xiS5m+0giDPRLcIyIDSA14XXOF4zWZWfx1SFjs8txbM3ZlPwvXMdIlxpZ7DbKiYC8WKdp1FC8lrozmkfMhAo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(261223233116899003)(376014)(4143699003)(11063799006)(5023799004)(56012099006)(3023799007)(22082099003)(18002099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M1kvOHFBUHNobHk0dklSS0dndUlWL05XbzQrci8wbHpoaUZDMWsxc3JXaVNW?=
 =?utf-8?B?aE1uWDNTUWxjZmZuSm52c3NvOExZYVJ3dm0wWVN6ZGNLZDR2cW5ZYlFLang3?=
 =?utf-8?B?WWhjbm5iZE9LMkJiNllQeG9SL0hZMjNjQ2lwZFFqK3JiRm5mTFptNFoyajR5?=
 =?utf-8?B?U1Zja0VvUDJHdVZrRTNIaktGYTNhSkxlRHNMSy80M2JFNVNuNnJMZjZvMlVr?=
 =?utf-8?B?UHZTZ2VHUWQvcTgwdHFuT21vSWMrREs3RWtla3luK0NzNmtiTDROUDhxYm12?=
 =?utf-8?B?RFV6NHpFMUVkemJpalBSSXdVMGoxMjgyQVJETXNIVnlLSWgzZ3RWbmtZTENv?=
 =?utf-8?B?YVlJbFJPYXJoRlVHVHJzMFlMWFkvTEt6bGRkMUNIOHdPb0J5dGRUZUF6eGYw?=
 =?utf-8?B?NTlOMXEwai81VS8yeFZOT2dybHIzTjB1M3NnY1UrVlVydTgvWHF3aVF6d2xm?=
 =?utf-8?B?WDVmNFRjWnZPQ2J1Y25lRU96ZVdzcXlvT0F4blZwUk1vbXF6RUpVM3g4OXl4?=
 =?utf-8?B?dWtqS3FwY3BvVG9KWTJnWEZyYnhCN09vczM4NTk2NHZ5bENjNlNiTkMyZXZI?=
 =?utf-8?B?M1B2VGFOVklJdlpyclJlQlM4dGtUZGNNL1NTMW5reDF3VTNiNTNtdUROanBF?=
 =?utf-8?B?bkRreDUzVENnWDA1QmRUTXJIeWVRNVQvQ2k3MHJ0d0Rqa09xcFZpQzk1SGRB?=
 =?utf-8?B?M2l1N05aOFhSY2ZHZzR4ZDhPOEgyWENQNmJZL25qaW1QakNWaU80b3JjUzhJ?=
 =?utf-8?B?VnhrSDVMT3c3TjcrY29YMkpOWHZocVVyRmJGMElIcHJ2UjBJYnJZVmV3S2JC?=
 =?utf-8?B?aGhVZlVKU21TcVVHVDlPUGdjUE1HUjVzUnpwNzdUUm53UUNQY1c4ZGswcXpp?=
 =?utf-8?B?Z1VoSHNiQUNvZ3NmQ0hqb0RDQTZWTmk0aTZoUmNvTFZYM0hqQ3c2Ymlnc3Qx?=
 =?utf-8?B?dG5vTWFadFRzL0g3azR0MUVBbVpjSk54M21tWXBQT043dFExNVcyTWFLWGMx?=
 =?utf-8?B?NGltMUdrVjExeVRQQngzQ3ZKSGhDVmQyR2wxY0ZKY3Bvd25VcG0vUXBOa3FI?=
 =?utf-8?B?TWg0aHBZSUZiMktvMERISjJZZkwvdTRXQ1BPQ3F5M0h1YmV2WHQyNXZZL1VG?=
 =?utf-8?B?a2kyWVB6QUFRNTAraDZsSzJwZ3BLcU1xUCtpK2J5N1d2UklRa0NkMi9pcDVj?=
 =?utf-8?B?Z04rcjBlalRDM1ZhR0xTMWJPejZHdkZQdUhWQ0hXMDRyUzNSYnB3MWlGeXJ6?=
 =?utf-8?B?ZUpza24rTU9Fc0tJOStIZy9sM3ZuaE1JV1pEL1lIZWJBRzJ2Q25HZlhmS3h1?=
 =?utf-8?B?b29qc1c2ckFGZWtmcHJzaG14K0pUVE5HakhycENrUjk2VFBXKzFCSFRSTXFi?=
 =?utf-8?B?OG8raE5lT2ZlUWp2WENqYXBaUE4wVXZsTUhXK3RxMEhzSFJYVmd0ZHhEY3E1?=
 =?utf-8?B?NG55akxyUFBHdE8yWDNsZjNKMGtHSndYSVNzZitBNjc0alo2dmhWV3psSHVq?=
 =?utf-8?B?V2tTbW1ldENFc24wR2dkTmxyVjF4bWxKWGRKVStXSkNROURZNjRaUDNFcWQw?=
 =?utf-8?B?Y1ZLZ2RBWkZ5TDYxTmtTelhkTHoxRUdOZ1pwL1BTWFh3RGpFcmw1ZmlKTEpB?=
 =?utf-8?B?NFIxYzhiQ2JtRWxhb0VRb0JCTFJSNzc3ZUxqaGl6WjYwL1NRS1Rmc2N3eEsz?=
 =?utf-8?B?dlFYRktkcU5hTnVaR0RPcjlhUkVVL0psZW5wZk44aG1TZFU3aXQvc3p3Kzhs?=
 =?utf-8?B?Tkp3SU1IZGF6aDMwb3JqNFdadnVYZk55bk40TGVTR2dBckRSVHBYdEZsUEpa?=
 =?utf-8?B?NlpoRUR3WGd1enlVV1IxMkdIcUdFZktjcDBwNmxyODNFU2FVOE83ZVZ3VCt5?=
 =?utf-8?B?ZUJ1b2ZobXlEUkFNR2tUWW1OZ05uTUVuMkJOMkplMXFIZ0xCejZwSWEzNUll?=
 =?utf-8?B?TjZNZXRKN256NkVCZkthU2pYNzVpYXNRZjVIWnR3aEZjYnF2UFRYN1ljN05Z?=
 =?utf-8?B?QVQxMGRKTHh3WnRtckRqRDQ4T2loWHBuT084akZSRHdhZThvVG9EZHRJQW45?=
 =?utf-8?B?aWt6WlRoanFRSEROMk5tM2JHdVpNTU9kM2tMN1E3UDdqT1hLbEVTNDB1WGs4?=
 =?utf-8?B?Ui9kV01FYkpyWkRpVlY3Wis2clJEOWVmeXNUdmJoRWlOdnpqYk10a05jWlZZ?=
 =?utf-8?B?Zjk4VEU4Rmo5RHNiT2FseG9TYWFMa1V4NjlTVnZUbUZESW1icStTMlN3bXZD?=
 =?utf-8?B?bWxZM3ZNK2h3c3RvdjkrSGVnOVpHYlFad2FVVXV1NnpGaWtDQms0T2toNS9r?=
 =?utf-8?B?WDl4bGZvVWk0aWUrbklqbmxwcUFocmNrTDc0UEJPaHRqUTltWWw0WmxwdExJ?=
 =?utf-8?Q?T+BjMae1HpnOg6fk=3D?=
X-Exchange-RoutingPolicyChecked: mnr3MxYIrBuPfi3h0FO/TB9sAoX+/jDE/UfXSZKzst4DACAGLncOx9Cy/MIws+k6gaE6nlsLrcCjnfPZ7Ut4v6aQCxynFNdcjpje6A11MwUJOHDfFvY5HTJJ1mKvFrhczhU6XSQlFVyulyCirHFgwlejDRlmdg1KXm/gIvmMSdWDULDKS7FKu+Uzsih048lQfHl/7x8O4+eF4oGO0o4WJF4Yh9uEwqKPMKdLlJKq1IjZw3kYUJbi4ULdbIljNPjTuW+VYrAHa6DmznCYmaIFvoDBFay6N9wV1XJ2ETZ7RUq3+accEsBDd5595Av7e5OnA/EMEr02IybanlV6K8YQrQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 00ffb455-699b-4349-fac7-08df621d1bc7
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 00:22:07.0874 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SJ7ic0HmwupxcN8sPLL4vrw50WuZSiZPcdd8De6fejRblVrCZgsDuQvskuWEup03Ue6Sc9FcEliuwmX1dSXQN58Q6hNZ6GpKbAdEYnXZpho=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5995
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/24/2026 11:16 AM, Teres Alexis, Alan Previn wrote:
> On Wed, 2026-12-23 at 23:03 +0000, Daniele Ceraolo Spurio wrote:
>> The GSC team is splitting their PTL release to have a dedicated fork for
>> WCL. Since we currently ship WCL with the PTL GSC release, we need to
>> support both binaries, with a preference for the WCL one.
>> To do so, we need support for falling back to an older entry in the
>> binary list. This complicates the version tracking a bit, because now we
>> have a main wanted version (the one of the newer binary), but also
>> minimal versions to check against for the fallback binary; for example,
>> if we fell back from GuC v71 to GuC v70, the wanted version would be
>> v71 but the one we want to compare against for the fall-back binary is
>> v70. To track both of those, a new "comparison" version has been added,
>> which is used just to check against what's in the fetched binary.
>>
>> Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>> Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
>> Cc: Julia Filipchuk <julia.filipchuk@intel.com>
>> ---
>> v2: Make sure the wanted_path works cleanly with VFs and overrides
>> (Sashiko), make prints cleaner in case of fallback
>> v3: Clear GSC wanted_path on VF, always print fw->path when the FW is
>> not found, always print fallback path (Sashiko)
>> ---
>>   drivers/gpu/drm/xe/xe_uc_fw.c       | 85 ++++++++++++++++++++++++-----
>>   drivers/gpu/drm/xe/xe_uc_fw_types.h |  9 +++
>>   2 files changed, 80 insertions(+), 14 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_uc_fw.c b/drivers/gpu/drm/xe/xe_uc_fw.c
>> index 64b1e51c02ab..0f519aced99a 100644
>> --- a/drivers/gpu/drm/xe/xe_uc_fw.c
>> +++ b/drivers/gpu/drm/xe/xe_uc_fw.c
>> @@ -233,7 +233,7 @@ void xe_uc_fw_change_status(struct xe_uc_fw *uc_fw, enum xe_uc_fw_status status)
>>   }
>>   #endif
>>   
>> -static void
>> +static bool
>>   uc_fw_auto_select(struct xe_device *xe, struct xe_uc_fw *uc_fw)
>>   {
>>   	static const struct uc_fw_entry entries_guc[] = {
>> @@ -274,12 +274,31 @@ uc_fw_auto_select(struct xe_device *xe, struct xe_uc_fw *uc_fw)
>>   		    entries[i].gt_type != gt->info.type)
>>   			continue;
>>   
>> +		if (uc_fw->path) {
>> +			/*
>> +			 * Continuing an earlier search after a found blob
>> +			 * failed to load. Once the previously chosen path has
> alan: nit? : should this comment be "... after prior blob path was not found"?
> (instead of found and failed to load?)

true, will fix

>> +			 * been found, clear it out and let the search continue
>> +			 * from there.
>> +			 */
>>
> alan:[snip]
>
>> @@ -1046,8 +1098,13 @@ void xe_uc_fw_print(struct xe_uc_fw *uc_fw, struct drm_printer *p)
>>   {
>>   	int i;
>>   
>> -	drm_printf(p, "%s firmware: %s\n",
>> -		   xe_uc_fw_type_repr(uc_fw->type), uc_fw->path);
>> +	if (uc_fw->path != uc_fw->wanted_path && !xe_uc_fw_is_overridden(uc_fw))
>> +		drm_printf(p, "%s firmware: %s [wanted %s]\n",
>> +			   xe_uc_fw_type_repr(uc_fw->type), uc_fw->path, uc_fw->wanted_path);
>> +	else
>> +		drm_printf(p, "%s firmware: %s\n",
>> +			   xe_uc_fw_type_repr(uc_fw->type), uc_fw->path);
> alan: low: I feel like previously when its user-overidden-path we still get both the current vs
> wanted paths but after this change, we never get that comparison if its user-overriden.
> Perhaps we can just add a string after uc_fw->path :
> xe_uc_fw_is_overridden(uc_fw)? "user-path" : "default-path"

Nothing has changed for the user-override case, the new code only 
applies when xe_uc_fw_is_overridden is false. The print for the wanted 
FW is there a few lines below.

Daniele

>
>> +
>>   	drm_printf(p, "\tstatus: %s\n",
>>   		   xe_uc_fw_status_repr(uc_fw->status));
>>   
>>
> alan:[snip]
>
> alan: everything else looks good.. since i only had nits:
> Reviewed-by: Alan Previn <alan.previn.teres.alexis@intel.com>

