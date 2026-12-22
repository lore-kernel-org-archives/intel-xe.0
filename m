Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD1E606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 13:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XRo9Hgoo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EE0910E563;
	Tue, 22 Dec 2026 13:15:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7116510E435;
 Tue, 22 Dec 2026 13:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797945326; x=1829481326;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=aTTB6A8vw51iLBdYg6qfnOr4L+2kcjGfslX8S9Dz7MU=;
 b=XRo9Hgoojto9LjKpj95MUZBGsX0/zFb4VQXB5paq3pVji3U0Ee2m0WSB
 5i9v/dqS0dI24qrH0Z5V+IxbWbvjN8jMYt1J2eiNXrjx7sXe/3VL342KE
 wnQOim5m2izimwO9gIGebQhvVb2gOvU5GkJgI81jSORpz/Ylh2TudSwRS
 4KFYs7tzR98ttQI1hTLqtribip6RoQ9w2eJrYUPz/AjgSAbJ9CGM0c+1+
 ERkGDZ/XXdciqn/Q7ErKUObyX00rzXF2sKxNdAOPDAN4xpSDhjvof+7AN
 2xMz5aPuTrkUHmw0u3p9t4Ha4dJnCKyban6e613rAcYZfwL9v1k4EcbnX Q==;
X-CSE-ConnectionGUID: g+yoOUkNQt+JavcG7nfYTw==
X-CSE-MsgGUID: 05+YHjshS3GcIKcDs4+fZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7054906"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7054906"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:15:26 -0800
X-CSE-ConnectionGUID: ld+D16a1SeCqFymRnVWHYQ==
X-CSE-MsgGUID: ie7IRig/R9qMZmGnlhssKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19293794"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:15:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 05:15:25 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 05:15:25 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.65) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 05:15:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mSnBiA2JyTnKeL+bSXbhVbTErBvjPvtOcfdwphDeqQQdXlqwGTuqG3vz5FM8Avy/bAfvaU3A7F17ORK7tQs1KFrwGIWAI29MdZRQ2E80URj8bmeRkByeko4HbP9w3IckgnPXWJX0v1aiS3XRHXlrS1HC+ceMzgVLuhzlbzzFeo4WHpAPYmbQGQz1h/MICLbUMaeU7xbuQ38rI0DECiA43CfE3OOuLP319lf/hUE2vPmceWKXcftjnO1Z9z5+eqGfYBc+LmM/fXl7o0mZo1o3aQWARQz1nfuDFw7rdRVUOTFkyDrKmkKV58Ihq5fuB0sI+T9UD6Ec+IGPcqdkVPP0aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aTTB6A8vw51iLBdYg6qfnOr4L+2kcjGfslX8S9Dz7MU=;
 b=q2kxBEd4twNKMSjelTVo2EydH9iNc8jlRzoiBi4INRIDxNGPT7WItKDNsRXOPTHlSuM5abHk8MC6xi34DixEr2Na6SqYpKYR3esMvUfxrUiS3Rtho2OQrnVo7s+1lr6ELUVTkkumKFFVIeZWHvhxAgJA24b9Hi9TdNZDl1FhbK7prbSeojoposUq+/qMbgj0cGOxKs4wfXEEeRhpse6eclQV1219jhhuLp00uasA884umYLEWqBOWzWTaYEWshRb5+/7RO+qXdEwrS16Fjh7Y0scGnKRP8Uz3h5m+woZ9Tv2FMhuMQabHFC/m8UufwOzzqJj/YL5iYQCFB2nj1QqQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB533224.namprd11.prod.outlook.com (2603:10b6:8:46b::19)
 by MW3PR11MB4523.namprd11.prod.outlook.com (2603:10b6:303:5b::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 13:15:21 +0000
Received: from DS6PR11MB533224.namprd11.prod.outlook.com
 ([fe80::42d2:2116:225d:d046]) by DS6PR11MB533224.namprd11.prod.outlook.com
 ([fe80::42d2:2116:225d:d046%6]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 13:15:21 +0000
Message-ID: <940c0b16-17d3-49e4-8431-02004be3e0ef@intel.com>
Date: Tue, 22 Dec 2026 18:45:14 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] drm/i915/vrr: Use vrr.in_range to determine if we
 need the AS SDP
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 <intel-gfx@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Xizhe Tang <xizheTang2005@163.com>
References: <20260923164321.9230-1-ville.syrjala@linux.intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20260923164321.9230-1-ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0219.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b4::6) To DS6PR11MB533224.namprd11.prod.outlook.com
 (2603:10b6:8:46b::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB533224:EE_|MW3PR11MB4523:EE_
X-MS-Office365-Filtering-Correlation-Id: d3638eba-78cd-41bd-f316-08df602da180
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|261021123027099003|261009223027099003|261021121427099003|261026121527099003|261022075727099003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: RZQ5C3n/qSiYClGX3lSeCfjW9pN+YQZGm7dL7f57KUpS6Octa7zgPRW+ULZt7g6s90KGTgsmtFwkeotOshLRjV6NdM4nJlEQNY2xD0jliztPOGrZuIqO5K8T9t3+MID5vbGexOk+lvp8DWt1e5n30nRnVVm3RToU6mJGRPs2pT7arONFJ6sQ57z9gLryOA/qiynFFw2gV/Bm8k3cK44M6MqaJV+dF/BGkRIPFkWcoIJEPSmVH7XkIB+AFG403j8QbTrH7EaYEHjIqQug50tIr9Jf1kGbztg9CDznRGtt5sqFjRd93+x91nSwuP2HGnSMKiY1xkFQcZBJQvVFGKC6eZnoSBnR+gkdmL01kOiXS26xQX/fw+ZapfcDpoW7jkZxCPU82LAUMIFSpkmcPiA6SKzAQFf64qZ4u+P2hns/3AMHwFKtLpz0yzKFGOsToKXJtqvFMontfB4jt1mjDZ7yaQdkfJs4Lo50BG9zz9DjxpH/AI1sgQsEz/VYSbaITK8vouuJAPP/ocz19pY6bpTOPfFDOsoQqvQQUn6xnyPaZQ10oYQ5fHFZ1COgUTLpGp4I1LDDoNnHNKEHp0R15IUFEeshWXJVnOvixUZoH+arJ2QIB+c5fFYNy/Bfm2mW+iGI
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB533224.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003)(261026121527099003)(261022075727099003)(56012099006)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eVlodCs5dEQ2V0FSOHFXZ1g2QTFaZmpaWVo3M0dRWmNtMEdEMEVnb0JkN0JO?=
 =?utf-8?B?bllOZFdtMDNqOE1rVEp5U1htajhiWiswdENZNVExeEMrU3g2cW5UVEt1T0xU?=
 =?utf-8?B?a2U2dktYNVRGT2JwazNkMy82NzJraVl1TWN5aldpeGZ1Y1YydGY4a0tGK0dI?=
 =?utf-8?B?L2hpbjVUTFZUbFhkamN4Rnd5OWdJRE1NT0I4KzIyK0E2a094WTJaYzRHV3Jn?=
 =?utf-8?B?KzRETXBJYi8rMjlsK2ljZTJmN2xKaVkyb1ViTTBMT0Q3V2JNeGxDZi94WW5F?=
 =?utf-8?B?Y0Z6T3pFTmtxaXZaclpLaG5XSkREVUJqRlBxNWRsczcvWTcvREF6TDFYbVcv?=
 =?utf-8?B?YjdlaDN2aGZadnB2azI2YVpRdjFhZDZLR0VoSC83dUFVL3oyT0t1bWhteU4r?=
 =?utf-8?B?bVQ4TFp5QlYxeFF3aXZmdnY0OTJIa0thMmRJKzNMbDBGKzIzcjgweEJOQnFW?=
 =?utf-8?B?UzFranV4T293NTZZZlJ5YzY2RHVycjRmMVpNR0puQTVablg1WWl5SnFQMVE3?=
 =?utf-8?B?NTRQYzZZUWE5OFFnVHhmQldEVFVwMjRTc0hMNFY2SXgzY3pSenVYcGJlY1Rz?=
 =?utf-8?B?NWUwQWhpMW1JL2RybTRWa1M0WHp2b3ZwNW1SMFNYV2FkV0oydVJCdTVUdE5R?=
 =?utf-8?B?UEc0aXVQMFlIN3NhSGFhbE5VNDl1T1N4UEl5bm42c0lpRytSUkNXa2VJTEtK?=
 =?utf-8?B?cUMwa1ZJL3FIKzFEU2JJV1VKSE9uNjhsb2daZ0hsQmx5SS9pQ2hBanM1YUFw?=
 =?utf-8?B?djlrNlRVdWowclRGeWNoQXNhbmhYb2Q2K0l3cFMyVXBPeWR6ZXo1YmRkMDBh?=
 =?utf-8?B?MkxiWUoxcys4YlJLZFRLUDhFRzlYMUNjbExwZmpPM2dQYjRKV0k5b1ZUL2xw?=
 =?utf-8?B?VU9KUnErYjlVaGU5YVZGdXBTVWpvc3RVK25GNXFJbnBhZWRPYWc2ZE1pQUcz?=
 =?utf-8?B?N0dMZWJZaWczOTM5dmF2MjljOXVNcTBDZ1EzQVBZemhndDRMZ1paSlN3RjJT?=
 =?utf-8?B?M1Y5bXpoc0d1SVlvdThncHhESmhiOEt3YmpGMnZ5Y3lRTnhKNWVMNFVzM0Nz?=
 =?utf-8?B?cGpXbmpOTk1pZ0ViVmdQTS9NMWlKdTJEczAzWmZzcHh5dExMNzFhY2tEUmNm?=
 =?utf-8?B?bWlnZEErakcreWtWb0dVcmhCRXYxNEI4LzViL1dHQWJzdTlLbTAwd1YvVmFN?=
 =?utf-8?B?SWlNZUVNclgwT2ZwSmpic3V2S1BqMVZNOXIvcGtUcXhjd3BiYlZPUytyQjQy?=
 =?utf-8?B?cTB2THJSaCtEMFlrcVB0cks0NlZzcVhDU3VaU0pWNGpaVEJmN1B2UHFtSWtU?=
 =?utf-8?B?OURHTWlNcHE2SXdUODA2NVVsWGVKamhia1RnSWcvQTNQYWNpdzRQSWF0d3dF?=
 =?utf-8?B?ZDZxS0tUUXlHTjNWYWpPZ0RadUZ5WWRZT2tzbmFFaXphUTFEeWhxZWxIWENZ?=
 =?utf-8?B?Mkw4a0dUWlJMcEd0UmRzakEzNjJkZE1FQlNyOHk1aXB6SXRlYjN6RVYwcTJO?=
 =?utf-8?B?djhJaGUxOXBObGZYWDZIcUE3RUtPTXM2a2x5MnFiZEJxakkwT28zYlcyL0VX?=
 =?utf-8?B?Vm1JQ0lBUnd2ZFNFTTgyTHgrQUs4ODVscFVrMHNDdXpDTkw3ZWRkVVVWeTVn?=
 =?utf-8?B?UTVLaGprYTJ0Q3JpdjBDazIrcUFZYnJWbFJnNFY4OXQ3STNjLzJKTzlJc2RO?=
 =?utf-8?B?OTRlMHhzUnVMMnFBcUZNRkVWZ2VFZ3dOc1BMTjZYWXdrcUhTVG5OUlF2VEpJ?=
 =?utf-8?B?MEJBMzMxOXlDVWg5ckVSUjU4RUpIUGJhNDNTQ2VjcDZvNjgwUGNUbmMvdDRt?=
 =?utf-8?B?SXk0SGk3MXdBTXN4a0hBQUNrWkV4K01aQm8vTzNyeUJWZVlBazNVaENHODRG?=
 =?utf-8?B?UUtWQmpkZ09DUTR5Z3ZrZTNpSC92QWJ1czhubUMwcHpIL3BrWkFsRUZPZXFi?=
 =?utf-8?B?eDJucXd4WEhrUGlKazRPdmlyK1JaWHBIbXB1RFhYdTZFSzcxMUlFZWJsRjla?=
 =?utf-8?B?SGJkRGx2NzZPVDRtMGljYzR3T0lwemJJYjZlN09xMndLZmpJMzJCaWpwMFhP?=
 =?utf-8?B?eTZBTWQxQXJYZ01ZcCt2dHdZMlR4ZUlQUmVyZCs5Tk9KQ0poWGo0Z1JwN0RQ?=
 =?utf-8?B?T0VHVUJPNWI4R0NmZU1nUnF6bDVQaE13TzJmSmdUd1F4VHhCNWR6SEl1djda?=
 =?utf-8?B?ZGpUazFObTdUT2ExSzZ0bWJ4eTJtY055cmdWUVJwSzF2Nm52aFZGM1RFeTRa?=
 =?utf-8?B?YjlqU2VXUHRTcGpCSURtOFljUWxsTktFZm1aM1ZsU2x5VDBoN3V3V0Z3QTJR?=
 =?utf-8?B?MitHaXg1Q1NOQ1k5YVhoZnZMa1JFMURXbXBsVEE4R1hicnlHUFBsK3Fqckdo?=
 =?utf-8?Q?x0HqkGU5aC0LOkWo=3D?=
X-Exchange-RoutingPolicyChecked: JYSsfk/jZIHI2+mZpQYpbKDBWc5MpMZk4I0KPWH1asS0hPilVenc3Mndkm8exOQyEWhg6Av5YMPds6+7+xeL2SnOiom95/Ajab8vJxzNmr+2t8vcS1ETSaX59gwqgEpdVSaxJ3z5R8dlZYqC1ALcQuTa+cVN18MKEQ1YsRxRjNxZwfAte9Zf6nFy4SewNapq01Mz55h3yNNL7ld52HbxAh+5Feav7aVhIKB6BuTkEQimVHZmSH+9tgm884JesoyQMOYIFyppxt6kG/UR0461G4nER+gCnl/mVZT2bYXimIZArOw01i9xLUKDHeF/EfpJuRJPcoyV3XnOXnmJnK496A==
X-MS-Exchange-CrossTenant-Network-Message-Id: d3638eba-78cd-41bd-f316-08df602da180
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB533224.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 13:15:21.2571 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /7K6JsAfRH7Vy6iOYNKItvOGypBvByUVRS0nAyS8nbgEMRk06ZEXYhQm70Ajoa0xuB2O9NAkYRxB4HXn5DKCMEG+R6HsraMjqC5cfHIO+3k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4523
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 9/23/2026 10:13 PM, Ville Syrjala wrote:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
>
> intel_vrr_possible() is seriously misnamed now. In the past it
> used to tell us whether VRR might get enabled (now or later),
> but now all it tell us whether we have something to program into
> the VRR timing generator registers (which we pretty much always
> do, even when we don't have a VRR monitor). Thus the use of
> intel_vrr_possible() in intel_dp_needs_as_sdp() is nonsense.
>
> Switch over the checking crtc_state->vrr.in_range instead, which
> actually tells us whether actual VRR timings might get used
> at some point. This is also what we use to program the DPCD
> DP_MSA_TIMING_PAR_IGNORE_EN bit. Thus we shall only transmit the
> AS SDP on VRR capable sinks, and only when the refresh rate is
> in the VRR range.
>
> The one slight snag with crtc_state->vrr.in_range is that we
> don't have readout for it since it is derived from DPCD/EDID
> which aren't part of readout. Thus the potential issue
> highlighted in the comment in intel_dp_update_downspread_ctrl()
> may now extend to the AS SDP bits as well. In particular if we
> end up taking the full modeset path during during initial_commit(),
> we may end up calculating the guardband differently than during
> a later proper userspace commit (which will have access to
> DPCD/EDID derived information). But the proper way to fix those
> issues might be to eliminate all reasons for a full modeset
> computation during initial_commit()...
>
> Cc: Xizhe Tang <xizheTang2005@163.com>
> Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
> Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9252
> Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>

Yeah, intel_vrr_possible() is true for almost any sink now, so 
vrr.in_range is the right check for whether the AS SDP is needed.

About the Closes tag: The corruption looks like the DIP write ordering 
issue fixed by commit ac7db76062c7 ("drm/i915/dip: Write the DIP header 
last"), the same root cause as drm/xe/kernel#9746.

Reviewed-by: Ankit Nautiyal ankit.k.nautiyal@intel.com


> ---
>   drivers/gpu/drm/i915/display/intel_dp.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index ffddf4b33728..98349aedd855 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -3113,7 +3113,7 @@ static bool intel_dp_needs_as_sdp(struct intel_dp *intel_dp,
>   	    !intel_psr_pr_async_video_timing_supported(intel_dp))
>   		return true;
>   
> -	return intel_vrr_possible(crtc_state);
> +	return crtc_state->vrr.in_range;
>   }
>   
>   static void intel_dp_compute_as_sdp(struct intel_dp *intel_dp,
