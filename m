Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F99606A690
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 09:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TIB2MkHK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF3CB10EDE7;
	Mon, 30 Nov 2026 09:28:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDF9810E24B
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 09:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796030924; x=1827566924;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=vahnMND1Degmtml4Rp+CoerKkkn62srvY2XCyEUz2m0=;
 b=TIB2MkHKw4x2ZlRZ3zm2VJk7iUzgDFLUxIWliinnbcA/BYyJ+GXx2a9l
 1kU/ui/sW/RHhN6LxfG8iP3BuKai6TYMcz4K7uKbOXb36aUGmva4p0AA8
 fvi9wMHkLnhQImvozjd9kmwEwTgadYCJhiwCc1zAcu58VGapRUT/5mcBg
 kZEHNma2bCr5LERkF+UbD9aOZYeML6+LhZ7JoxTFkNzNbP5G0uq+25L2s
 MS7wMJGNtcFZVhuUtfBOq6cwd2nx+RxVXEGbdkmp34KIqTKCGltZeECoD
 kI6G7igr+WSp9cb8D3EWBh2NHwMQEHk9UMU4PqHIswf/c7Gv/W3J0b/id w==;
X-CSE-ConnectionGUID: jQ1KAhWuQQiqji48xu7iyw==
X-CSE-MsgGUID: 2fdlyJcZR2uVMjXOwasfWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4859376"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4859376"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:28:43 -0800
X-CSE-ConnectionGUID: 3LnFVZSoSaiuHyGZO5fKMA==
X-CSE-MsgGUID: keq9TYzPRIqRQPp8HP2V9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13117940"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:28:43 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:28:42 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:28:42 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.52)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:28:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SxhESp++ett4WGdOxurwgUbh0BIWgy1/z7+3hdVViYVhAR9R1Z0jYreaV9wAQq4yQL/TvDdFHSt51Wr9YKmSjea/aNgOxZg1G0VpQp07YaM9dNHxONOv/sNWZY4gah8U0BFxBteHmVxM4U/DRtMDqryAs3K6bXXu5qmhmh63iIy+bRVRxsjYpQonYrYUNwu0qUAAxADDSyoAkEeaY0dIx1NlsoDRPAKB8CMmFhEAWnxOhbAp/azAOkENKgYC7e61EFcRZ9kgrN0kHEVhdnWISYOu3fNj3r+Eb07YM26PErqnnVoJ0JuFvX6k8308Al+cBbs8Li+s//JoFacAvNFPRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vahnMND1Degmtml4Rp+CoerKkkn62srvY2XCyEUz2m0=;
 b=cgEtHXZNlfrDJqRYcLCqf5cTRcEbbE1STi9aDTALLySFZCnNtITlJim08w2r7xgYIl8RbrVKGE9ux0MAzShDzQUBuvY2eI05xTbDijN68WPhvRnU1npBFouGK/CTdwYfC5/RZkzuoyksJJN5my+KEUWOqYTPVtV1/qhXqZJM/VWcRC0CbZoUWV35favIKmRlQPB0Nghk92At8J9iTTq5TTfoERimXoUYnAjZRbIUtsFsMRXONDCWXN2b4BB3GPQYzKN0JGg9oe6qL4NSdWtYaz4EFqfvJio+BwnOZ3c12QOybvdDsxFvr+IOKWY3kcvf0wsMZ3eUmrOmet+aVD6etQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN0PR11MB5709.namprd11.prod.outlook.com (2603:10b6:408:148::6)
 by SJ5PPF8AFAE74CF.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::841) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:28:40 +0000
Received: from BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c]) by BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 09:28:40 +0000
Message-ID: <e9418a72-c6ba-48ee-915f-7f9e3467a9af@intel.com>
Date: Mon, 30 Nov 2026 14:58:33 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V3 3/3] drm/xe/vram: stop decay worker from rescheduling
 itself forever
To: Tejas Upadhyay <tejas.upadhyay@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <himal.prasad.ghimiray@intel.com>, <matthew.brost@intel.com>
References: <20261126104552.3890797-5-tejas.upadhyay@intel.com>
 <20261126104552.3890797-8-tejas.upadhyay@intel.com>
Content-Language: en-US
From: "Yadav, Arvind" <arvind.yadav@intel.com>
In-Reply-To: <20261126104552.3890797-8-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0141.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d2::6) To BN0PR11MB5709.namprd11.prod.outlook.com
 (2603:10b6:408:148::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR11MB5709:EE_|SJ5PPF8AFAE74CF:EE_
X-MS-Office365-Filtering-Correlation-Id: 51c62ba5-144b-4497-5a2a-08df4ec4519b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|5023799004|11063799006|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: VJ5ZIA8XtXqBKtbvt66X5c1FVVayd5PYWINvn3tUXk2A7+qI6rbC8nOwMUjW983mJS8OvGovaprLJIRIG24VQ1CEUFuVhl/XdBwTBKPs4Xa3ffdi1Yu/xfdKmJMbpkwdjsDLwG8aFU1fMvFe/ZPN7PgkGxfLvl1wguz6bG1dGj+tFbOHAK+63a0YYkplJuCfSNUW/uQ8PHlNFL6vWfprQT76m7ac9QVMnQAWqMgaL1vHgBFFOvyGpck1kPNmRK3t9Sn5mIk5y6jyOCk9BNLuosNxSftyigo/FaT+iL4jhj4Nu83uOT61dUtqDRjO8LCJAgDwVotDBLjCe03wfdlH5OTJDnjVj2/Cs7sBv4wz2IHihzstycSbb9d2IHS7U9e//4i/jiE1fG5sMW+pwREpEodNsa4mbh728CwnjcYPFtL4KYkqsO+J5UwWRFIf97EHi2gVKsd82m70u8KkV1rXBQ8C1in/ehccUc49GT+hkr7O5dWQsfN3AW0KYdRSNj3NJgCvS6P260fV3s4TzFmwCXZtqFb+ihPBEEv52s0L1LlP+gYtUqtXfr/riS0agqQA1laEvVsy/cIVsAuDNFWiWW6x0nRWn9pIX5g+W/ZqRUiJTBeHnY37KyLK16Wv/KKZ7Xkei3Shr6gk345cJVWEVUS9IC8UxKFRF4Rmbn2kBy0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR11MB5709.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(5023799004)(11063799006)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RVJzVjFZbFlVMHNQWEJhMTBuRnlUZnM0Z0lnV016blRxQTk3cTE5ZDkzam1S?=
 =?utf-8?B?MTRsVUJnR0NBSlR3bHgzRm5WaEY1WWZaUXEvS0pRckpYSm8yUDZ6TFBmUlRi?=
 =?utf-8?B?VDllTWx5RXRUSVhrcHlUZUFnendqODF0WTZrRlFSaUlTcWROeWN4dVNCeGtv?=
 =?utf-8?B?amNiSWZKVTVneWZETnM0UzhRaW9QOUszcEc0YzlnTlVUU0R4Qzl5YjNnbGc4?=
 =?utf-8?B?NFVYMDU4VXoxclp0V1VWSXBuZ0ZLK3h3RTZqb3RTTm5kM1UzT3lLSXd6c3Nm?=
 =?utf-8?B?bU1oUTlOUUFaT2VrU0p3RStQa1JpaEF5L0ZMbnduZFNDRGxOaVc3V0tXQVgr?=
 =?utf-8?B?dmJKRzBCWG0rQkV3dVVaVmlIZzhWQmlMQnJBcTdCQmJQTzRVejFZWW5UdFNn?=
 =?utf-8?B?VWZ5VC83amFFNFFCRFVCMTR3cW1FaTV4VERZMGcwZmNETFpPTCswOWxvVWxJ?=
 =?utf-8?B?anR1a0doWXQrVmpVcm5mbDJycG1NM0pYUG9uSXdpSDFXUTRhdWhkd295aGN3?=
 =?utf-8?B?eHpQc3l5bjU4QmZURzgwS1graE1lTHM3R3JRK3Fnb0lTVWg4L0dZbnhkdHNG?=
 =?utf-8?B?U2x0Q3Byc2FVNmNxRXhHdU5YWmxDMDgwS3ZGNzFrcXhNUXNzVmJCTzhXb1VQ?=
 =?utf-8?B?VkVjcFp4QW1NeXdRNWYzU0hJWDB0TWlreVJKNWxLRXR4V3A1T1N6UkNDdWFv?=
 =?utf-8?B?Q1dsdHVDaC9VMnEzTDRGVTF4WDNJTzBmK3lvdlVySlNEZmd1cGg5UGprNHBJ?=
 =?utf-8?B?K1doVFkzOWMyMXo0aHZwRjB2Q2RBQzdWcXNXeEo2V045NkdiMzNObkJGUGJt?=
 =?utf-8?B?bWNmYXZzMFFGb09CYjhjNlRHWHgvQThKMCtsRy9qVTZPckRSbXlkQllXS05n?=
 =?utf-8?B?cWE1L0VHbEVEQW0wYWh0QkM2WnJaUHhVUXZQbitIcHRpQkJKUzNDeVE4Z3p1?=
 =?utf-8?B?UkVudlVBanJZRWd5VnB2MUVNb3V3aU1hM2ZNM0U3ek9Xd2kveGtWNmttbkNs?=
 =?utf-8?B?dFFPakRNLzdJRHdHMDl4bk1QWG44dDN5L3hvcnNYbEtkVFFpV1BrZjVTZVRj?=
 =?utf-8?B?YWRnK2l1cU13TzlpK3g4bEM4cG9UcmF1cVBObGN1Y1FxaCtJa1locTJSTG9C?=
 =?utf-8?B?d0FaYmw1S2lDMkNsOVQ4bFFMeEpSMVYxSk55WUI3bDdjdExyUmw3SVJBVCtw?=
 =?utf-8?B?Um56ZEpSVTJHN0VsYVAzUGpZWnhvTHI1Z3ZWcUJiSDdiMyszenJMRjUxQ1Fn?=
 =?utf-8?B?UHVRL2ZZTnVBT3pOVCtWTXFIdVQ4UHRYU2V5c3BOenJSeVpydDFmWUZtME05?=
 =?utf-8?B?eklaQ1NZZ05zVXM1WDJwYkhyRmloLzA3a3ZJVWZtNUs2ODFUc3c4MHRqUmlP?=
 =?utf-8?B?RDdPc0RmSDRxejdYUDhQRUVzVG5mUFB5Tm1nZXZuZklMOUxoMlIxOG5QTWdz?=
 =?utf-8?B?Rkd1VHB5eTZScjNWMDZUQUlGT0tJNWVtcHI2NE52K0FOMW1ud3haQVgwdlBs?=
 =?utf-8?B?Wk44VEpyUzh6V2w1bHR2NE1nT3Jub1FER3ZSLzM3YmdtVGtsSmswSVlEaWhF?=
 =?utf-8?B?NXJ6WE1LbnZxU05TaEE3QlZJK0RDeVBRcXdpRDhCL2RnVlFsMXFuREYzaGhQ?=
 =?utf-8?B?SnNFNHdEa0lFMWJVYjUwSmcxWGhHT3EyckhZL1hYSU15eTRhcXVwdEliYWJh?=
 =?utf-8?B?OHBKN25yc0hPbnZpUUx4R2J1SnlMcU1PV2JFYm5UVEY2Y09PcDhsbGpJa1Zz?=
 =?utf-8?B?cTU4VTc0UThnMXNQVWYrOFRMSGNHc084d2V4bGxYQ1Z3VjluUjNQYkgwVzhl?=
 =?utf-8?B?YjBrbElQUzJyUVZEZVVrUW5hKy9hZElES0kvQ3FXdTNtZjI2YkFveS9KbUh1?=
 =?utf-8?B?VUVHY3dRbnlOMHozZEFRbTRidDlsVStKRWt5dTg0ak8ybzk2YlRXRXhrMHk2?=
 =?utf-8?B?MTNtdXlwck1CUUlrLzFzekVOSCttTkxLcGxMN2FWSGZPOFhWQnlPbnlTOXpT?=
 =?utf-8?B?ZXZRbkk3MjZXdGh1SWZsaXZ2bHAvRlNOd1hsSFpodmpIb0MwTkhtOHVLUTEy?=
 =?utf-8?B?Z1l4Z3BTeXpmemgwaEszZit4dFJzNnBxNE1yM0thOEg3ZzZyZmVBTmJJK0di?=
 =?utf-8?B?MUl2blBLQ3ZwbktZWkNGWituQjdZT1Q4WnlhbUQvV0QwZ0lmT3hwU2xGUzVI?=
 =?utf-8?B?OThDOU05NXRtWWJMdDVJeWF1c2FiaWRmeHlDZDR1SkUzb1ZDQ3NlUzZPVTZm?=
 =?utf-8?B?VmswNEtISXl1SCsrYzRSZ2pXZFlQYzVNRGVUWGhLSFBnenVOQkNXSTBSVkZU?=
 =?utf-8?B?Qi81R1lVbCtuWEN3VUF6bXkxVVptTHBWYVRISTdiSlRNeHByWGZYUT09?=
X-Exchange-RoutingPolicyChecked: ngcrItUW0TpQmoqiiHsr9zIz5hjsqEOBKDgWvm8PZawDxxhPlPiDjEHJkKuM5UZOFfc1peH77gWrs2DVOSlVqHyaep4J6HNQdXWb8nVKH3oZHmZjgiyCDYT6PSCk2z5hlVgfwzSEz9ld1jHcw2LwDWa5tSgTZZlGI0bYVBPcf7mZDgeZV1jBUCNQ3hoDUimtScBA6Y8j0H29Bxfpvp0dnOBX+3/GDd872Tuner6t3F9yhWZOGJcPOXTjaLxggJUunMQ9BZq2cKgGKZo1ZvuX/1jgcgl+FaVed9whqzAGAA+RgUHghxEuS0iHdLl71+NIzrM3xSTkNg/xrrK2j/A4yQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 51c62ba5-144b-4497-5a2a-08df4ec4519b
X-MS-Exchange-CrossTenant-AuthSource: BN0PR11MB5709.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:28:40.1446 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tIsFAI1ptz4qTXJsxfXsbfocIQH/haTeGkHv4XrbXC06gpmnyg8+sF5dANkAQ9f5WWH7WQ3wQzeH9BqX5L18dg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF8AFAE74CF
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 26-11-2026 16:15, Tejas Upadhyay wrote:
> xe_ttm_vram_decay_gc_worker() unconditionally called
> schedule_delayed_work() at its tail, so once the worker started (on
> the first SOFT-offlined page) it kept waking up forever at the decay
> period, even after every SOFT entry had long since decayed away or
> been promoted to HARD. The reservation path already re-arms the worker
> appears, so the perpetual self-reschedule serves no purpose once the
> list has nothing left to track.
>
> Track whether any SOFT entries remain after the sweep and only
> reschedule in that case, letting the worker go idle otherwise.
>
> Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 15 ++++++++++-----
>   1 file changed, 10 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index 5aee3e135143..0dede12799bd 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -383,17 +383,20 @@ static void xe_ttm_vram_decay_gc_worker(struct work_struct *work)
>   	struct xe_device *xe = ttm_to_xe_device(mgr->manager.bdev);
>   	unsigned long now = jiffies;
>   	unsigned long decay;
> +	bool soft_remaining = false;
>   
>   	mutex_lock(&mgr->lock);
>   	decay = mgr->decay_interval_jiffies;
>   	if (!decay)
> -		goto reschedule;
> +		goto unlock;
>   
>   	list_for_each_entry_safe(pos, n, &mgr->offlined_pages, offlined_link) {
>   		if (pos->mode != XE_PAGE_OFFLINE_SOFT)
>   			continue;
> -		if (!time_after(now, pos->last_seen + decay))
> +		if (!time_after(now, pos->last_seen + decay)) {


Can we use time_before(now, pos->last_seen + decay) here? If the timeout 
is 30 seconds and the worker runs at exactly 30 seconds, the page has 
already expired. The current check makes it wait another 30 seconds.

Otherwise LGTM.
Reviewed-by: Arvind Yadav <arvind.yadav@intel.com>



> +			soft_remaining = true;
>   			continue;
> +		}
>   
>   		list_del(&pos->offlined_link);
>   		xe_ttm_vram_buddy_free(mgr, &pos->blocks, pos->used_visible_size);
> @@ -404,9 +407,11 @@ static void xe_ttm_vram_decay_gc_worker(struct work_struct *work)
>   		kfree(pos);
>   	}
>   
> -reschedule:
> -	schedule_delayed_work(&mgr->decay_gc_work,
> -			      xe_ttm_vram_decay_gc_period(mgr));
> +	/* Nothing left to track; re-armed on demand when a new SOFT entry appears */
> +	if (soft_remaining)
> +		schedule_delayed_work(&mgr->decay_gc_work,
> +				      xe_ttm_vram_decay_gc_period(mgr));
> +unlock:
>   	mutex_unlock(&mgr->lock);
>   }
>   
