Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BE1606A690
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 10:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e//Jo5C4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1A3110E563;
	Wed,  2 Dec 2026 10:38:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5130810E563
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 10:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796207930; x=1827743930;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=Kc/kyCTXi7Z9Pe4JYET12mZb4PfWU72qbqxQ9MHSxIk=;
 b=e//Jo5C4wv1AO7be9dXdTsykoqs1+3PaW9D2rimEIxeGEcRr2IZ0INfn
 Y4HEU/N2BryGd7TdZ2dDw7Z0MHwKHGDcS4gS+M6CZREQ9DRPM+NLhGnSz
 ugUp/vntBtJt2r8b6pDOjfGOWV9jDuMHgFCetT16cBd4eFADHF1iokj6Q
 lLkMLpeHA1qRD2ZlrxXE7ok2pndu9+f2LVx+oupIUnjAkAjaqMHjoo3hu
 tgSXGqVLH2Qwn/k3uglWajSGD/d8CKxt1Ld3rbma5/QKDYFW3RMWbxeAk
 1eeo6IuH5DakL9FzELN0gnA3AND7ZCh3Rx76LJwk8rRURiz+ia1X+6jOg A==;
X-CSE-ConnectionGUID: I//y+W6QSluO2sM45T/c6Q==
X-CSE-MsgGUID: gtdViWGVSDODUxxswdvJaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5089386"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5089386"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:38:49 -0800
X-CSE-ConnectionGUID: UpLHpDLmQZ6SCHowKli1hQ==
X-CSE-MsgGUID: M27NOzNFTLudeAzWrvU4NA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13589965"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:38:49 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:38:48 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 02:38:48 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.7) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:38:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D8vJZGrFEo6yYq+S5HKHLm0ohjuv6mGM2bVlEqtwEx80ZmnmTqczQVPI+DcR2yG4EucY6AN9zOJQTl/5U7DWEo1ncX33Orgo2aqRFCS7WuW9Ovkde66Ni/ZLrYgnCXZfMVHPSuGHkbrOaYJtAGhq5nGY6KEXlK3dbyJjRGq6q+IeA+1Vbxu1V00288wu0fgakeQAtp4SEuee/s3M3iMSxPdU/X5NF4CLZ6le7YHCZc/vwuDMZPOr7zS+UERcd0x5JCPOyBeRWTQod9DB1wKbjUrQw7f2rl68wNWHJHACKneAaLXdlbqiQ9byuJmhqIWX4bjfGO1si0iSvieUPuSRZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kc/kyCTXi7Z9Pe4JYET12mZb4PfWU72qbqxQ9MHSxIk=;
 b=NzqTmu7rB/GN38xaD2ewtMY1QcRB5a54t8zlbKWVa36Phxjh9wIUeBh7ny9nK0jB35J295juWbX1WGT/loZS4RRG4bs9cSNmpoFE8uNbj1C8BBbU09fhSLniP04WxqoEKe6M4NgSx6NjHJRqrvz8Rxiv9GQhReNVYLT58+m6HbBQg9FtPbDkPmTZz6MEf2JWyElzDVugSFW9VO2CmeFaJNM3KPc38LGFgH0mDHd0cC4Q9aX8tF4iUcMcMs4q5HoM3ilgTrmoQC8/Wg2+KncA9+x3xr8WgEnbZQehvChYt8cZEI4QVsUy7sERlfRxBbBFop9yebwTPzes0DO2VODyqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CY8PR11MB7011.namprd11.prod.outlook.com (2603:10b6:930:55::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:38:44 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:38:43 +0000
Date: Wed, 2 Dec 2026 11:38:40 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <satyanarayana.k.v.p@intel.com>,
 <tomasz.lis@intel.com>, <raag.jadav@intel.com>
Subject: Re: [PATCH 4/5] drm/xe/pf: Preserve VF PCI config space across PF FLR
Message-ID: <20261202103840.23psvym3sg6gh2o2@intel.com>
References: <20261130150315.1954064-1-lukasz.laguna@intel.com>
 <20261130150315.1954064-5-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130150315.1954064-5-lukasz.laguna@intel.com>
X-ClientProxiedBy: WA1PEPF00005B99.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::62e) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CY8PR11MB7011:EE_
X-MS-Office365-Filtering-Correlation-Id: c420de19-3952-4f79-5870-08df50607019
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|260925021911599003|10067099003|260925022911599003|56012099006|260925021311599003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 18omjGgowMFjl6SI71o8ZZU2hs7eA6SaqbSKatBeI/X7kL1dozjo2tnlnUw/ktvzeogeMR8+rRn96Eas9j0LQsrLD72mSQSCzVwflMCAM7A8BY7jIwJKTQATmYlxogRdo3H+wVz6++zIsw+CJgPa26dz9fKQHIPkObTfRi7I6WJsp3N871K6BQoaWgARwpKMW2pAZUwJdt/G5lv6Nk7sSIUhihYLpqXnGhKQA0o65k/7+Cc7fnpSaoExxYK7GgOlyFbD7so8+AMLR/m5ZHUjNgi0gTUw8EqUhOFKBwefOdk0Nxl0F5vpNO1cGHGXVjfa3dMP51tZT6o8bsVQV+Ia+9HNBKpeyMrg1wd74czGGsSorOjm9yOCxwmOhjMo7kio4Q+OP9Vb78z42RpDM3AesaKpb0aLS5EnXP+dNhOar36jiqiBA0+5k0kZrV9S74s6Yk7HL1AQqTgSLE4QjwlsQ9d0H2wmmOX+wrsQc9bhKI90/kn7iTm9YMBIRIcNRVLDUR0lvAP3Aha5nzys/ztotMIS+XS/TA3qfeg32XmZwpTsN6opKUJsIyBSI9mdole+wcru3qkTyHfBKG5YddSkczfJJAKaRDEy+lhjzqyjYJU1odca1gT6ela7gmLVee/k1itfnT634hZks9Rr53JnpJ0QgVUy4Kx6Onnf5EPzDDc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(260925021911599003)(10067099003)(260925022911599003)(56012099006)(260925021311599003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QnVtajlBejEyME8vVmpZdHdrcVg5Ny9yWlBvdWtMUHQ2U05rckxIcUgyeGVa?=
 =?utf-8?B?QnRqY3BQUUZyaEI2cjBNK3krTFRPc1E4TTBLZm91WllYckpGa3NQb1owQ0FQ?=
 =?utf-8?B?c2RXVE1iS0RzSXhzUHE5d3ZEWVFJcXlMTE45aHZDaThIVHkzUzlBcWpqdThC?=
 =?utf-8?B?cjFJU05PQkx2bytFK3A2c0ltTitaS2hvZ1NYYjJEazFXTEN1Z3RkUzFFeEhW?=
 =?utf-8?B?VDhWUjRsOWZZdjZVVGFSREVnc01XYkpTSFFqcEJ4TXVlWEU5bzVWNFdFRHpZ?=
 =?utf-8?B?dlBRWmh2U3ZmSWVJSHBsM0RWb1lSWDQ3WEo5TFFWUGxWUlhjWEp2N2xweTFV?=
 =?utf-8?B?bzZoM0dMVVpFbnBRTFVlQkNxZHNlUDVRYWJ4VzJwR2RpOXp3bTBvS3l5UDYw?=
 =?utf-8?B?TG5RbTFtWTYwdkRsZXA2eGZSQ3htTHpxSEZnOWgrL01TaWR6Uk1JMEFzNTJE?=
 =?utf-8?B?ODNyRzBoZ0hJQjdBL3BoSnU4MFd6Zm04QVFQNk1jQzB4ZHFoeHJseEhXNDlJ?=
 =?utf-8?B?UzcybHhvREFpOG9GS2diWEJHUVZuckJPV1daMVNWTzBZd1FVbXU2TldHbzZH?=
 =?utf-8?B?TDNHanVuenJJM2FCanNiL3kwcDNNczVJcWhwNzJKVFI0VHhtZmY5V05uYncz?=
 =?utf-8?B?NEZ4OEhwbU8ya1I1ZVdBUWxDVTVLRTNSQTA1Z2FUVUtJMWNYZ09EY3QrMExs?=
 =?utf-8?B?NlM0L1crUUJBbklIR3lKdTVFYXY1WGVsM3BXTlFDYzVoeWZEc3pkeGVVK2do?=
 =?utf-8?B?bDV0eWtobjZwcE13R1A4QzJUcHlwL2czNkR0cGRZMXhJMDRyZjMzMFFweHdk?=
 =?utf-8?B?dWc4cWRxNU9nVFhsRWdpempWVEttSGhEOHdnK28rclNYdGZvSkVIZm1JaXRi?=
 =?utf-8?B?bFVaN2lLeW8xdnlxZ1lHM1FISFYzQzJIT2I1TldORGRWTWt0OFlWcDJDUkl2?=
 =?utf-8?B?ZVdPWXdzQWxiNjEzYXBvV1hTZmp1TVZOdzFlMG4rdW8rTkhTMzJMK2JiMkhz?=
 =?utf-8?B?aGhubFRJekFWS3NrdjhEaTdzdUE5OXhITzhYUkMxL3VZOThsSXR1ZFRiRitQ?=
 =?utf-8?B?WEFQa2dmM3kzNTMwTHE3M1hZSWE1bGhOVUpkTnlvN3pyTFNTMG1sSS84KzBv?=
 =?utf-8?B?VVBROTA5MTh1SWxKN1hRZXU5dFJyTnE2REdBWGhlNkRzQ3pnb1BJTkZoR2RP?=
 =?utf-8?B?ZkhkSHpSYVFRZk9FWVQyeU5BeFFLbGNCQ01qNnlUUkZmY2tKK2V4VzZra0Rq?=
 =?utf-8?B?RzJHM2ZncWJhTG9mV21ObXJZazlJczBGUTg4eDQwUjNhdlk5Q0xCU0w3Vkc5?=
 =?utf-8?B?cnp4WUUrUXY3SFJtb3cwZ3FUbzU5bEVLWUxBMGdTSEN5dnUxZGc5YllHTEhq?=
 =?utf-8?B?YWQrWlNXN2ZhTGtUNUc4cjFaYzFNM0QzR3R4ZFIvZDZDTFFBZzA0U011aXc5?=
 =?utf-8?B?dytwZ2UxTXVMQjdsS3dNd2x2eTJ3SkJJMGpmYkhTM09PYVlPcDdpWHhWMlFP?=
 =?utf-8?B?T0l3OEl6UHhPY25NNVhRQ2IwZkFzc0QwZ2JrTTVmclE1Q2drdXlRODBicnJB?=
 =?utf-8?B?SEEwRnQwNTU5dXByVlJaNVJKWVo5U0hhQWt6WFZaYm53cGdhR21hV2Q3YU0y?=
 =?utf-8?B?K3FVYmI4aW1STHdaOTUyQjhySDFCWHBmOUYyT3RaYVRrV2ora1lxUVV5QVow?=
 =?utf-8?B?Qit2Ylk3U2xKTEhZMFJjTmc5TkgrSXRuRWU0aUh0V2ZCcTh4eDlDVjlsNTF6?=
 =?utf-8?B?TzU2cGIyK2lUQzhBZUdPL2txT0RNbHZrc1FyNjhjUEJkdTdqWXAwdDgzYXI0?=
 =?utf-8?B?SWRYVkNCWll4WVNUM0w0V01zNEdPQysrT096aHJXNXRodGxrcmdWN09URlZO?=
 =?utf-8?B?blFnYlhRRkhya3E4bkl5N25nNkk5QmVrOEp1QkR1WlRzMTd3RVk2K3R5aWxB?=
 =?utf-8?B?OGhhT0VSZ1M5L3dPSEpzdVhWTTZ6Q2lUMlZYczRhYjExWGZvN1o2R1FXOXZC?=
 =?utf-8?B?Q1Qvb1dGWmNMRDhRei91bDVDTFdsMkp6RTdoeHZiN01VOU53REVHNU5PdDBT?=
 =?utf-8?B?MjJDOHZ1ZXVyMUJlWW40VjdDeEozdzR1bzNrRUtTRzBGdzhzTFZiYkVTYk5C?=
 =?utf-8?B?RXpPTGpYN2NRMVhBNmNjL0J6bElEZFdsVTVHQ3hrU1NWMmVmQnpwcUQ1Y0xq?=
 =?utf-8?B?OUFuOWVlbGlWSHRBUjVCQU1FNzJXMG05bStONE9YaDZzOGFabnlnRndUQ2Yw?=
 =?utf-8?B?dS92NldqNU9oRStOY3BGcjhLVWdEb3Y4dEpaL0JaTU91TnpzaVc5NGs0S0Nz?=
 =?utf-8?B?TkhUSnF5cEs2RmVVRE85N2hlTWcrdmM2NTllUHRTTjh4b0lmTFg3RHMwemtJ?=
 =?utf-8?Q?Hmh5iOeK1Ryn1rCM=3D?=
X-Exchange-RoutingPolicyChecked: LGeQhzRS5zzcoaaoyLojOz683pzij240XHOoS7N66aJZjQf8ThNtQVht7EaJa+V/WvQ8Gi+U6uAinWeFREVGpXL42A47b1Gv/0JbG+G37thWVGbXORtd5NkBITFHH06dUjKbnJF6n7GtJ2DW5ziTR8H6NgCKSAjnpWc5M9Eo4RbkqE5pUkAYuGcU8Vy5a2DQQ0KFQj3lQ24X5IhGTeop/iMNSquyMwruFzMUsB/elpvpWSuDDFknCF1IzmOMGS1Bz4kIuNucwMSDZRNXEaZ/8uhTrQWuMFoAhPI2GmQgdpH1E/KOK5Dyjhb0rXHSt766Cfl8gt0Pw4qEIPo9E+LVng==
X-MS-Exchange-CrossTenant-Network-Message-Id: c420de19-3952-4f79-5870-08df50607019
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:38:43.9146 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ouT5CJMtnSD8s+dkTAFwNqC/n9YZ3zeykXEKkIkfsINU3B6MomG1iVlinhgiYlyobikxmSSqQ9neyz8wyxRpgxvb7az6bzX9YmYH7+axOg8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7011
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on pon [2026-lis-30 16:03:14 +0100]:
> On PF FLR, the PCI core doesn't preserve the config space of enabled
> VFs, so it's lost. Save the VF PCI state before PF FLR and restore it
> after the reset completes.
> 
> Add an SR-IOV pre-FLR step to the reset handler for saving the state,
> and restore it in the SR-IOV post-FLR step.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_pci_error.c |  2 ++
>  drivers/gpu/drm/xe/xe_pci_sriov.c | 38 +++++++++++++++++++++++++++++++
>  drivers/gpu/drm/xe/xe_pci_sriov.h | 10 ++++++++
>  drivers/gpu/drm/xe/xe_sriov.c     | 17 ++++++++++++++
>  drivers/gpu/drm/xe/xe_sriov.h     |  1 +
>  5 files changed, 68 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pci_error.c b/drivers/gpu/drm/xe/xe_pci_error.c
> index 9b54ae2d392f..ed3060071708 100644
> --- a/drivers/gpu/drm/xe/xe_pci_error.c
> +++ b/drivers/gpu/drm/xe/xe_pci_error.c
> @@ -264,6 +264,8 @@ static void xe_pci_reset_prepare(struct pci_dev *pdev)
>  		return;
>  	}
>  
> +	xe_sriov_pre_flr(xe);
> +
>  	/*
>  	 * The hardware could be in corrupted state and access unreliable, but we try to
>  	 * update data structures and cleanup any pending work to avoid side effects during
> diff --git a/drivers/gpu/drm/xe/xe_pci_sriov.c b/drivers/gpu/drm/xe/xe_pci_sriov.c
> index b0cfa6e46d8b..85454ed6d882 100644
> --- a/drivers/gpu/drm/xe/xe_pci_sriov.c
> +++ b/drivers/gpu/drm/xe/xe_pci_sriov.c
> @@ -307,3 +307,41 @@ struct pci_dev *xe_pci_sriov_get_vf_pdev(struct pci_dev *pdev, unsigned int vfid
>  					   pdev->bus->number,
>  					   pci_iov_virtfn_devfn(pdev, vfid - 1));
>  }
> +
> +/**
> + * xe_pci_sriov_save_vfs_state() - Save PCI state of all enabled VFs.
> + * @pdev: the PF's &pci_dev
> + */
> +void xe_pci_sriov_save_vfs_state(struct pci_dev *pdev)
> +{
> +	unsigned int num_vfs = pci_num_vf(pdev);
> +	struct pci_dev *vf_pdev;
> +	unsigned int n;
> +
> +	for (n = 1; n <= num_vfs; n++) {
> +		vf_pdev = xe_pci_sriov_get_vf_pdev(pdev, n);
> +		if (!vf_pdev)
> +			continue;
> +		pci_save_state(vf_pdev);
> +		pci_dev_put(vf_pdev);
> +	}
> +}
> +
> +/**
> + * xe_pci_sriov_restore_vfs_state() - Restore PCI state of all enabled VFs.
> + * @pdev: the PF's &pci_dev
> + */
> +void xe_pci_sriov_restore_vfs_state(struct pci_dev *pdev)
> +{
> +	unsigned int num_vfs = pci_num_vf(pdev);
> +	struct pci_dev *vf_pdev;
> +	unsigned int n;
> +
> +	for (n = 1; n <= num_vfs; n++) {
> +		vf_pdev = xe_pci_sriov_get_vf_pdev(pdev, n);
> +		if (!vf_pdev)
> +			continue;
> +		pci_restore_state(vf_pdev);
> +		pci_dev_put(vf_pdev);
> +	}
> +}
> diff --git a/drivers/gpu/drm/xe/xe_pci_sriov.h b/drivers/gpu/drm/xe/xe_pci_sriov.h
> index b9105d71dbb1..079edb0d220f 100644
> --- a/drivers/gpu/drm/xe/xe_pci_sriov.h
> +++ b/drivers/gpu/drm/xe/xe_pci_sriov.h
> @@ -11,11 +11,21 @@ struct pci_dev;
>  #ifdef CONFIG_PCI_IOV
>  int xe_pci_sriov_configure(struct pci_dev *pdev, int num_vfs);
>  struct pci_dev *xe_pci_sriov_get_vf_pdev(struct pci_dev *pdev, unsigned int vfid);
> +void xe_pci_sriov_save_vfs_state(struct pci_dev *pdev);
> +void xe_pci_sriov_restore_vfs_state(struct pci_dev *pdev);
>  #else
>  static inline int xe_pci_sriov_configure(struct pci_dev *pdev, int num_vfs)
>  {
>  	return 0;
>  }
> +
> +static inline void xe_pci_sriov_save_vfs_state(struct pci_dev *pdev)
> +{
> +}
> +
> +static inline void xe_pci_sriov_restore_vfs_state(struct pci_dev *pdev)
> +{
> +}
>  #endif
>  
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_sriov.c b/drivers/gpu/drm/xe/xe_sriov.c
> index 51b683abdb4a..af94f785f394 100644
> --- a/drivers/gpu/drm/xe/xe_sriov.c
> +++ b/drivers/gpu/drm/xe/xe_sriov.c
> @@ -13,8 +13,10 @@
>  #include "xe_device.h"
>  #include "xe_gt_sriov_vf.h"
>  #include "xe_mmio.h"
> +#include "xe_pci_sriov.h"
>  #include "xe_sriov.h"
>  #include "xe_sriov_pf.h"
> +#include "xe_sriov_pf_helpers.h"
>  #include "xe_sriov_vf.h"
>  #include "xe_sriov_vf_ccs.h"
>  
> @@ -176,6 +178,18 @@ int xe_sriov_init_late(struct xe_device *xe)
>  	return 0;
>  }
>  
> +/**
> + * xe_sriov_pre_flr() - Perform SR-IOV specific pre-FLR actions.
> + * @xe: the &xe_device
> + *
> + * This function should be called before PCIe FLR.
> + */
> +void xe_sriov_pre_flr(struct xe_device *xe)
> +{
> +	if (IS_SRIOV_PF(xe) && xe_sriov_pf_num_vfs(xe))
> +		xe_pci_sriov_save_vfs_state(to_pci_dev(xe->drm.dev));
> +}
> +
>  /**
>   * xe_sriov_post_flr() - Perform SR-IOV specific post-FLR actions.
>   * @xe: the &xe_device
> @@ -191,6 +205,9 @@ int xe_sriov_post_flr(struct xe_device *xe)
>  	int err;
>  	u8 id;
>  
> +	if (IS_SRIOV_PF(xe) && xe_sriov_pf_num_vfs(xe))
> +		xe_pci_sriov_restore_vfs_state(to_pci_dev(xe->drm.dev));
> +
>  	if (IS_SRIOV_VF(xe)) {
>  		/*
>  		 * Wait for GuC to accept the VF state reset. This indicates that PF
> diff --git a/drivers/gpu/drm/xe/xe_sriov.h b/drivers/gpu/drm/xe/xe_sriov.h
> index 444d1ad74926..609794a8cf9b 100644
> --- a/drivers/gpu/drm/xe/xe_sriov.h
> +++ b/drivers/gpu/drm/xe/xe_sriov.h
> @@ -19,6 +19,7 @@ void xe_sriov_probe_early(struct xe_device *xe);
>  void xe_sriov_print_info(struct xe_device *xe, struct drm_printer *p);
>  int xe_sriov_init(struct xe_device *xe);
>  int xe_sriov_init_late(struct xe_device *xe);
> +void xe_sriov_pre_flr(struct xe_device *xe);
>  int xe_sriov_post_flr(struct xe_device *xe);
>  
>  static inline enum xe_sriov_mode xe_device_sriov_mode(const struct xe_device *xe)

I think the VF config space restore might be too early here. xe_sriov_post_flr() runs before
xe_device_resume(), so the VFs get PCI_COMMAND_MEMORY/MASTER and MSI-X back while
GGTT, LMTT, LMEM_CFG and the VF configs in GuC are not restored yet. 
VF drivers are not stopped during PF FLR, so they could access LMEM before LMTT is set up.

Maybe it would be safer to restore the VFs after a successful xe_device_resume()?

Thanks
Piotr

> -- 
> 2.43.0
> 

-- 
