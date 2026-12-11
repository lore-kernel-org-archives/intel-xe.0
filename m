Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B312606A33A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 08:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ngp91oZT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 317EB10E926;
	Fri, 11 Dec 2026 08:48:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBD3D10E926
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 08:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796978885; x=1828514885;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=cKbAf5XetwWpJ+aQyG5GbJ7L9lkQCYSp4LEuRSyRa5w=;
 b=Ngp91oZTBAjB2Sjyp4+W6BDHkHTlw4c22RTLgkTV2TJP6V131bXZoNzg
 fmPwNZcf5mguuwy+QCmEfhI0+RQrxQEbFgtAv6ZeOAhshmXe20eBKBXzC
 eVLWgHMp37hv/I3ADkHXPG51BRoxerFvi1Rm6+/fstw+XnMZv494uMrpQ
 YXVC+BV57az7GQw+nfTzNSUjhWX/W/C0U6t/LCnhzf3XFCvn+SjsWJB7f
 liCCiwsKqQuMwNZkV3gYgGY8njvl9WHR1kNSMQq+Me/f9+J5MyxoobqNd
 xB8T1+UcxEhzO0cIh7X/E8SfUmBcOsdcZh/LUIWtEASJ+CcZgjJGw7u/j Q==;
X-CSE-ConnectionGUID: ktdqob4NT1exDK7G/nT/Sw==
X-CSE-MsgGUID: AZ58GtL/QRavfWgl0nSdHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6001835"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6001835"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 00:48:04 -0800
X-CSE-ConnectionGUID: OIfgAyD+Sm6cnZdI4azAnA==
X-CSE-MsgGUID: KwBtu2J4SYywyKhAc2pcQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15707842"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 00:48:05 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 00:48:03 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 00:48:03 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.5) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 00:48:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P9WxkoGZP7ojLi4FFIZaQ2BQmbQiwAcIt6khRnwM1h8HR3QN0gxKEzGaGb8rJszMCphqcsWPw9bHKpkPIBMfuFGVGTAaATre75gILBhPbVObFVIhUA0lqktiAypWjWX+5NbYTk8fQ4kkWIzb8STycQ7s+zfGvfzigexlQHPlvWqlDlbp16Eo6m2MNktCFH+dCeyhU3+d/Ts97hUcCyzGOQOXl3qtln9sRavISFXR4CvodLRcU9b2/Bckye2lId2T+BN+AFuHqP1rhUQlm3+oRRpb9Qmga2NXPIKapJpkFBg4GudvvPoiS3uaoevFPhdkX1t6RJcSVhAjLq1QexT6fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cKbAf5XetwWpJ+aQyG5GbJ7L9lkQCYSp4LEuRSyRa5w=;
 b=YxkNiST6s0spucTsvLbLamQ/sWiEWFOCsfGIRONFUZJF5vWMbH8M861laggoG3VIZMQoYH3lS9bMn8740kTCf3NQyg0K9Nu8DL3nX/aKbskvrOU2QatJ4fbwUn2P7wvn6QlP4kGRf7gXWkmqkaVPQxwAGAXBmFT0QkPak3qbx10po0UyUjIJdEQJGi6Ez7Gxzqz4hwurjrapqtRN9XzGn/JC5c8TjIWjC1IuJEv6BUSVHVUWhFf4SxPqotozu5b1BfK5MghJMRuBPOIa7ATzCG+kNDiDphhXvMzttqvPt7CCwlCIcLaIEt37o9rpot5P+UKR4zAtxy8VqZUQjMZ4XQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH7PR11MB6403.namprd11.prod.outlook.com (2603:10b6:510:1f9::9)
 by IA3PR11MB8985.namprd11.prod.outlook.com (2603:10b6:208:575::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:47:47 +0000
Received: from PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7]) by PH7PR11MB6403.namprd11.prod.outlook.com
 ([fe80::4c70:d60c:f6a0:e1b7%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:47:46 +0000
Message-ID: <90e621fa-a3f3-493e-92d7-a81544eb9099@intel.com>
Date: Fri, 11 Dec 2026 14:17:36 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/sysctrl: Add debugfs to read OCODE status
To: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <badal.nilawar@intel.com>,
 <riana.tauro@intel.com>, <karthik.poosa@intel.com>, <raag.jadav@intel.com>,
 <soham.purkait@intel.com>, <mallesh.koujalagi@intel.com>
References: <20261210084114.784237-1-hiresh.kumar.yadav@intel.com>
Content-Language: en-US
From: "Anirban, Sk" <sk.anirban@intel.com>
In-Reply-To: <20261210084114.784237-1-hiresh.kumar.yadav@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0170.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::7) To PH7PR11MB6403.namprd11.prod.outlook.com
 (2603:10b6:510:1f9::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR11MB6403:EE_|IA3PR11MB8985:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fed1df9-f6a4-4217-c34d-08df57636dc7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|56012099006|261028144727099003|10067099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: NmXMvqGml7Rb7La8RSXEE7kx1lsr9pnxWgDI21Gump1ccqiYqeEplJl+ym+1OE9ucWbZMsOBIuKmO/6bDOaGxKYFvCn2Ob3pJHJ0EmyQ03OzyNvOLlGuhT1Heg//S0A3/+y5lHJajnAynt+MklOsZY7Exgl3p+PLFG6uzawZU1P/Z65Esy/Cl1ymV1mtu9hJpQWa+MWPVApHg/HEHXEw1hGUxJYLZTmtSpTGv5UzGrPAmJ6NMlxgyAr0rc319IIobqH1fDPqZ40PkJXdRBZCLWM2Zqqo1AD4haoUh4dRK3NLyt5mMi1noDzhN6qF5JeSLmEul5PHF5xzX1rad7A5wuznNnWxHvyTeSxKVHsD6BmTtJb5fD1gjXkPbhRSMj0pw6uSlz3Rr2e/Dj1JEG7ig9vxpvvtqLtXIQ4ITMQRDXXo7pNijFKvSX1Rmfb6Kq2T6O97ivpPZYfa+fwKwEAmtLwMW/eXXxiyU6HsgewOQFKrvvaF+v8zZKVM4Nr09BcxDMqdH9CawZnQRScaIsDhhQBuyYiwbUraFdOQjSSLz7Kc4tKOO7CjRgwMM6rxJHT7d107Xd7JcE1Nzz31Jlstz9+IbgM1kWpJPpmNB7tSL3hIEIFdchvwvungJXPkWOq3g2eK/FedSPtFXj4wZ+c9eAqgSrwFL0NJMl9CWEbCOco=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR11MB6403.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ODZBNENwNEU2dVMyOEdYQjZEcUpwTGFZUnR1MDNTOUZMMnlRZkhPbTUva0do?=
 =?utf-8?B?QjdQRnlvaEs2b2d4YXh6TE9SYlB5RXNTcVFVNGRaY0N3QnRnQzZtZkZ2SEpX?=
 =?utf-8?B?U254eCs0Ny8vVDIyaTF3QitBVWJ0S2VwQXhCcTdYblJjS2p6S1lpNTQ4NXJV?=
 =?utf-8?B?dW8rdmp0cXNXYVBneENpNjc1Y2xIL2NnUXlwWGxuTEs1VWQzZmlnWlVmMVVh?=
 =?utf-8?B?V25EUXRFbmtwUHo2ZFhXbFRkM1RkUTJldEJxL3p6Rldkd1BCQzRZRjg4dmM4?=
 =?utf-8?B?QXdDeWs1cjlLUFhVTnp5TEF0elpMVE9oZC8yblpqeFQ2bTN1VTRVaGVFbUR4?=
 =?utf-8?B?WjFZcExMdWhaN1lIMXQ2V2Vzc2k2SHIvRHc2aS9rSkZYUVRjR2tkUEJheUhs?=
 =?utf-8?B?a1ZHYi9UUy9pb2dOQ0tpcGRxYkgxRmRId1dvZFNQaUROeUl4V0Rna1JIQyt3?=
 =?utf-8?B?ZXQ0ZVFNdEw1d1hGMUxySXI4MXNCMStCZm9GVHYyOTZnOUFNOVpCMzZ6ZjZj?=
 =?utf-8?B?Y1VHNVd3NDZrQXgrTHlTUnpsRHdqeTgrUU5iRVZSZTViUEVCUlJhVTlNNXJ4?=
 =?utf-8?B?NWFGVzM0ZGxnemlLelhFcHFwK2FGeVROc3FydzJLdW96U1V3cUozb2w5S0Ux?=
 =?utf-8?B?UzZMNXR5eTVMN1Bwa2Z2LzQvd3NzK1BvOVM3R1B1UlNXN0dkUzk2N3IwSE1u?=
 =?utf-8?B?RGxEV3RqdXpFbWZUSldCVDNSc09nZjRtOXc5QTQ1Tkk0Z0JJL1lCUGkvV1k2?=
 =?utf-8?B?YUZBNHNuV0NDVDJ6VmVPNk5BRDA2S1hvUlMzUnpjNU5GN04rc1REeHFVWVgr?=
 =?utf-8?B?WjQ2YlV6RmdWWWs0MTdibEphNzBSMGt6WFdpT3ZBOHlYUFVmbkFnK0dQZkZZ?=
 =?utf-8?B?cGNTbnp5SS9hWld2THA1L3dBV3FnWXVnWGFEMU5QNy9NUm5wUjFYR3lNREZB?=
 =?utf-8?B?VGRpZHVGamR1eGNIQ0NnS3BSNWFxTzJEOWVvMlFlUDRFNlA3TGVlVzVvWWw3?=
 =?utf-8?B?cHV4aXZpL3VpeXNSa1FJSldnalVzMjZoNGxFa2dsZmkzUFN0U0licUxDWWZC?=
 =?utf-8?B?MzQrRkhqTEllcGg4Yndna3dIc0owWTNGcXZOZXo4dDllZDJmT1Zabk9tSEVD?=
 =?utf-8?B?YmIrb2w4cVV4ck5MNUpCV3lOVnBZU1dFTTlzRzE1OHNUd0ZZSkpyYnpkUmk1?=
 =?utf-8?B?aHZ0anpKZGJscWpSekIvcWU5WnhlR1RVQ0F2S1FCUlR0a0pKUGhQZElFeFdJ?=
 =?utf-8?B?eDdGU3B6ZUZnMExZOE8vcFdBK3VXV1BWTDhWV2c4OGdZbXZjTTd5d2NsbGt3?=
 =?utf-8?B?a1JTWFAvQ3hHM3ZiV3Z5M1JCR05YQ255RitpNFJSd3lMVlVSRmY3N2g3UGha?=
 =?utf-8?B?c3lVSjJwWWNwQ2xxOTNIY2JqdEQ1YzE0NVg2bmVIWkVCMVUxSjFhcFdEVkd4?=
 =?utf-8?B?T282UExlWUptT215N1pYZWY2ZllFdjN6cjhocnkwa1JsM1BCRjhBTVA2U3lL?=
 =?utf-8?B?T3pHamsyak9OMG5PSDdLOFV4OTg4d0tkc3pHcnpQWlB3UE1LeUNQbDVmc3dj?=
 =?utf-8?B?K0w5MW4wOUNDbU5VbnIvc0ZZemVWbVprc3c3dTZWOWdHdVFHam5rbFp6RXVz?=
 =?utf-8?B?OXF5UW92V2NvQVpvUXNDTjNKdWtGM2I0UU0zVE5DcFpjcElQRFY1K0RSR0xy?=
 =?utf-8?B?UXlQakRYK1V1Y0NtR0ZWNnNFWURtZW1MN3FzRTlySWErbi8yYnh0V2w1aHJu?=
 =?utf-8?B?MzQ3MUZ0UWUyQTBLT2pVNi9XSzViZzFUb0F4WHIvbmdURFBZUWJCSkNEUGlo?=
 =?utf-8?B?SXRJRXJQbDMybk9LS0JidU5kaDNvRDUxalk1TkZSZDZZRjlSb2c0OXFhNGxN?=
 =?utf-8?B?bm0xZDZaNElDUUs0Y2g1M3Q0K3lvblg0TlRobzlFcXlKZm44UEYyaEZ1aDJT?=
 =?utf-8?B?WWZCSSswLyt5WG90cUdSaGxKd2IwMmxFUE5CaGN0S1pNOWFRdHFtSlFFUlB0?=
 =?utf-8?B?Ry9hSlJ1RlRHK3RhbVR4RXE2VUZXVXlhTHZxVW41em8zVDU4QmdvaHpzUkpJ?=
 =?utf-8?B?YVU0NmZ4MUtRcTBWWVFxZ1diMlQ1YjAybXdLcUhka1Flb1plSkpHS1BIZ2VJ?=
 =?utf-8?B?QTBnUkk2MTkybzFKNDhxR3p3U3ZNbDRwVUhtZnJpaGxORU00c1pmNVMydXFX?=
 =?utf-8?B?N1BMU2NrUzA1YU42eFlvdWlpY3phRllkVU50b0JEd1orSTA5a2tLbWhKMDNn?=
 =?utf-8?B?Qk1qSmI3NWFZYjhDWmdSWklreGtWODNmNEI3d3VNblNxUTRrNVM5cFhmOTNl?=
 =?utf-8?B?L214R1UrU0hxYmFTRmlDQVdqcVQwYVQ3OGNuVmpnd09IZENvSHI5UT09?=
X-Exchange-RoutingPolicyChecked: L/YCkeKp3J9oZ93DlADb/pSTfbIL5CN9faIT9K5Lf411ny9fA0soqDr490iZnESSLm3pmAt2mUZs4SzdH7LDIJGh/n90R/fGu8hoCYZAfzx4rDMrXEmXuJ+2kPghdLWaSy0LQVnjxXqEQvm7KM1yXCC1aapbSA/pwURscptDeTZr9FC17qD4/mAnFm8u3YyxzVbSiNyAQBaZBAwaGhxSn8ywAAdUx0EilUpp1uR9/lM4qr/aaCBSbTLJcbnf7bhZ3+lgvOgd1+l316+jtCbNtyxPGa/+mt1+Sk11EaoZsIjLkDgZfndLFOVwhyNndqV2FcG2h/nqOAVaDile/nDO8A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fed1df9-f6a4-4217-c34d-08df57636dc7
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6403.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:47:46.8379 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WlTD3VVhAwT//U5jNxFtXZdHHTlxasgCEBIj5MLWIesNHBHSpNFRDAo36A8rks62gVVTJMhYOXGDzHaSzdcqeg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8985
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hiresh,

On 10-12-2026 14:11, Hiresh Kumar Yadav wrote:
> Add a read-only debugfs file, sc/ocode_status, that reports whether the
> OCODE firmware is running on the System Controller.
>
> The file queries the application status through
> xe_sysctrl_is_oobmsm_fw_ready() under a runtime PM reference and prints
> "status: RUNNING" when OCODE is initialized, "status: NOT_RUNNING"
> otherwise. It lives next to the other sysctrl debugfs entries, so it is
> only created on platforms with a System Controller.
>
> This lets tests check the OCODE state after probe, resume, or a forced
> load, without parsing the kernel log.
>
> Signed-off-by: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
> ---
>
> Notes:
>      This is the status hook for an IGT test I am writing for the OCODE
>      late-bind flow (skip-if-running, and forced load via force_ocode_load).
>      The IGT patch will follow separately.
>
>   drivers/gpu/drm/xe/xe_sysctrl_debugfs.c | 17 +++++++++++++++++
>   1 file changed, 17 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c b/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
> index e0db099ef0ad..a93e663de735 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
> @@ -472,6 +472,20 @@ static const struct file_operations xe_sysctrl_mailbox_fops = {
>   	.release = single_release,
>   };
>   
> +static int xe_sysctrl_ocode_status_show(struct seq_file *m, void *data)
> +{
> +	struct xe_device *xe = m->private;
> +	bool ready;
> +
> +	scoped_guard(xe_pm_runtime, xe)
> +		ready = xe_sysctrl_is_oobmsm_fw_ready(xe);
> +
> +	seq_printf(m, "status: %s\n", ready ? "RUNNING" : "NOT_RUNNING");
> +
> +	return 0;
> +}
> +DEFINE_SHOW_ATTRIBUTE(xe_sysctrl_ocode_status);
> +
>   /**
>    * xe_sysctrl_debugfs_register - Register debugfs entries for System Controller
>    * @sc: xe_sysctrl instance
> @@ -497,4 +511,7 @@ void xe_sysctrl_debugfs_register(struct xe_sysctrl *sc, struct dentry *parent)
>   
>   	xe_sysctrl_register_entry(root, &sc->debugfs.mailbox, sc, "mailbox", 0, 0,
>   				  &xe_sysctrl_mailbox_fops);
> +
> +	debugfs_create_file("ocode_status", 0444, root, sc_to_xe(sc),
> +			    &xe_sysctrl_ocode_status_fops);

Let's limit the permission to owner only, the same pattern is being 
followed in the file also.

Thanks,
Anirban

>   }
