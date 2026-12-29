Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36751606A330
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 05:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G4+bw9Fp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F084910E4C1;
	Tue, 29 Dec 2026 05:57:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE58810E2D6;
 Tue, 29 Dec 2026 05:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798523852; x=1830059852;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=V7ws2CqrHoYIl0zled2hbpFNxP/vRjPbxDc1ijWld5k=;
 b=G4+bw9Fpos4PlcJpSQD3OW2FJXT522P4xiy1Pveo58NR7nDVHEsZbpp4
 QyDRvdZrtYyIIG+JCCcCntTD7PmKrxu1rkddcmJy7d9fVJ2Hzf13RWrUc
 MJ05klcEw5R7cBvrgBipxm6bVv8id5HT8yQWLuDBBS7jm0/1HDyEKeIfX
 vAp9kAPbBxN5/quCRVl7i0bTerkDt+JOxzFObTXNc9J+bBcPWCu1dDBpE
 qa65T/71gfizffXRqncTwx0XqU8QX7P2Ostv4K6Jmpop0Z7vCEBiqLAFd
 RqIoguSQ6YByNnBXYsEu/L71aukAUIUjalAAacMwD9H3rBWsI+MKswfZG w==;
X-CSE-ConnectionGUID: 9F8HL5jpSm+uLQ+OVWq+KA==
X-CSE-MsgGUID: ZMmfwSkfQuaGh5zMrQBAuA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7470469"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7470469"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 21:57:31 -0800
X-CSE-ConnectionGUID: E/95gLnvTl+YadqMNmoLbQ==
X-CSE-MsgGUID: ALDUMEY8TqiBvXogy67qzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="17206588"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 21:57:32 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 21:57:30 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 21:57:30 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.58) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 21:57:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RSoBApEDk5wf6uFQMfZsPV+DaA8JGQi88ffSVUe4M73u17TRlSYW0InbNPhn5Rfz5je977xJI9I1zWTEGnSY3R+DK8PXNae0Cp9gNvXQKLtJc0xXx89LLivQtD91bzs5fBL8QmvSksNcBjS72JnLR6/wJemR9QHTWPMkxwez1v9Tta10DcH7/Oenvqv/+DBFidXOd9xu5xo4fUFjXoDLB7C4g9Q7eWPvMpCEGcbDfnTR8SqREFZpom7VwPQ2QEp8BEtpOoP/nqvGX1egEjl3iICnnxwVF92z6zs823lSet+dV6XNkorxVYijzS2ky/o+MqVxovcd+zML61rJn3F5LA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V7ws2CqrHoYIl0zled2hbpFNxP/vRjPbxDc1ijWld5k=;
 b=arP7w2zex3NLpQgL430Mvm+xvsCJ5+sYJv1oUz/tk/M6AwVWCi7af2RBHgvoAo7EJoEap6XIPtXqHM2PDDYJoxBJ2mwQNNguaQBPRGYkadfQjzjuSk6DZIJaK4LYcvU2flw6rqRsbgTPxtjV6y5cijNVa3DuYj/3573vKtWEK3MZK9MrcrpF5XbWVarN2TaO3nFUnuCAJP7tgRvH8mcvyDgIQ3wS1xDQsI9IdBybhIlol5XuY2FKsy8znT0QvqxMkmzRjexngPSPFxXLwI8PggweYHjDBGOW2p3nBq8BOfxtSbkO4V/hiwzEW4e0SyDgGWbPc9vIl8Uc0dCSDHqxIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by DS0PR11MB8017.namprd11.prod.outlook.com
 (2603:10b6:8:115::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 05:57:22 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 05:57:22 +0000
Message-ID: <8b852722-a41e-49d9-ae1d-a4252dd589d8@intel.com>
Date: Tue, 29 Dec 2026 11:27:16 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 05/16] drm/i915/audio: Rename enable_audio_dsc_wa()
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-6-chaitanya.kumar.borah@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214093829.2227331-6-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0013.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:179::11) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|DS0PR11MB8017:EE_
X-MS-Office365-Filtering-Correlation-Id: 01ccfbbd-120a-4cc3-97e6-08df65709abe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|22082099003|18002099003|10067099003|261021121427099003|261028144727099003|261021123027099003|261022105027099003|261009223027099003|261022075727099003|261026140227099003|261102123227099003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: P/IGXJLJz+G6FobofuvYOEzwvrwDuY/Sjyf2Cn7TJF+ccZYRn+gmtBqaViM0FHEqBvUZ0WGiD3GGb1+y78p16XcixpYwJtoYCupjAy8EQ7Vk4pUhpqtsWLihXPkFvv0qhExW6AKz2xwfs5FJu0BhSZkZCYu+K34rp5H6MaaRrZUnvv5FrpWtSjadL3uX2YiLYPSfFFw1a46x7O9e4suZBaj0ASjfy+qpIj0tFm/5WQuvUclmFLVqEprsfetLcCL6LGj3Kw7qlfBbrxXoSIt7RkM9d2ZfuEiP0lZaO1T7x98NCtl8zh3OPfbExoTLIDfU+JI3gdlAfXEru7P8cQPZ/14B3FKHguHOQABv44LCZx4STwqTtWlYRzEz7RFlzvaSMElsCLQ5SXBDfmIkA26YsY5ynsqP/o8ITq+kzeW+Br5dHHdz5TAdnBMh6Pp6k91Ki+DrI+C3hHWOSRaj7Jbw5TkDrMb94shKG4rkc5Byy/5PafkVOxHSiFqqdKBv9qDtbO4CieFnG4N+7qOYat2KvSv2sxFvbusZ7ZrepmnRF5fEJt4lBy03vN2e2GteFB3cbMUToQR574+WaZ9JeY/jdoGH8Wn/71AMiaQSSr2b/BMqU2a32u25vx52oGO26cjuf726TH3EnJDua/hwkzs9qCEdfY6dxBhSl1AaXFYk6QI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261028144727099003)(261021123027099003)(261022105027099003)(261009223027099003)(261022075727099003)(261026140227099003)(261102123227099003)(11063799006)(56012099006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q211RHh0QXV4dnBmRlg5QVBwYzNUZ0FXTzloenE3c0llMFZQTnhSc2N0SlVq?=
 =?utf-8?B?L1pGdjh4QVczRzJqeUJJWGFPMjBGN3NYWERJbDhVdVIzSW9HQ0tqdXc3Vlhj?=
 =?utf-8?B?dGRaTHRReUhJbVU4V1BXK052TnBScVoxRnp5N2drRFRiazBsTzBlTUcyYVNH?=
 =?utf-8?B?TVBtd3BQTkJWZ1Ura2lHd0tIcjNVMGNqODh4NnFLdHZFZFVFbDhVdENPVUdZ?=
 =?utf-8?B?cS9ZM3ZxS0M0bEM5azVaQzBXYmJHWUttdE1DSkFzdXhreWd0cUhZNGZqSUFY?=
 =?utf-8?B?YU82WVM3aEQ2cUN4N0FjazgzaXlZd1c1eHBhMWxhQ252SEhzVDU1eG5yZU5L?=
 =?utf-8?B?QnZ4V2NwZ2htbnBUdjVOYWhrbi94WHl0L1NPV2lEZzFTa1dGUGxRZnEzL1E0?=
 =?utf-8?B?aDFRd04rN0RpbHpyQnZHRzJaZWhZQ0tqb2RHdVVYWFVac2hjTVVZenA1aG1Y?=
 =?utf-8?B?VU5HQU9uSDVoWVVua29yVGU2bDlVbFhNcDdySjlhczUxN0RoQVFhWkFILzBT?=
 =?utf-8?B?VDlkTFRlQ0lpanVHb2JFUkhjRWYxVlVyTzJxaXAwb2dJL1I5NW9rUDlXcmYx?=
 =?utf-8?B?STVmYlpUQ3JyUzBoWDVHREhieTMybW9WR0ZvRlRBdE82WDVSV1NtYVNxbFFX?=
 =?utf-8?B?Z0l5TFRwSUc1TThENllmeXlJSHpsWml2N090ZlpKalRGcjUwaktyYU4yeCtH?=
 =?utf-8?B?MThCeXgxSzV6YTJ1aWI1YXc3dWtmQm5LdnJlWlJYd2xibTlrdGRLa2RvbTYv?=
 =?utf-8?B?OTBlUEhYbW1qQVJkNUhna2tYT09hQisya1pVdXhGblpudVZVYzZ4UHgweUlr?=
 =?utf-8?B?RWRwaWg0ZzZMeWJFemlTb1ZxcmN0YzJZeFE2STVVcVArZ3Q4QzNLa3hzTllQ?=
 =?utf-8?B?cXNRMlY1cGZzSk9EVXhlemhWSVVUaXQrcEkyYlI2STNVa0xlSUU2ZHZCVVpY?=
 =?utf-8?B?QXJweXBWenVKMFdZNnFhMXlpekI5RDFDVlpKZTVPN0tpeXRIcWdrd041UUdH?=
 =?utf-8?B?bG9oVWdjRDZsaUZVRk9QK09HYXJWSFJ0UVJ5Wm5lSFZZMzdodGJkMEhRWEsz?=
 =?utf-8?B?VkNZNHZ5RWNPVStRNkxnVGJEbW43a011OVdHTG5mY2VwM0tJcVlVYjZNVUF0?=
 =?utf-8?B?NjFEVVQzREZRclM2ZTZMSHJuSGNwMS94eTl5NVdaNGxpL1ZGTGx4OVNWSDVj?=
 =?utf-8?B?NlhlcE8xNGRMc1VKbTdkQXRyZzRLY0hXOFJtOWhTTVdFYXVieTljR210OU9G?=
 =?utf-8?B?RG5LWml0VlVoTUdRQ2tHQ01QalFud2RRSmVNejJXMmRMVXNHbDBvZVB6b3pi?=
 =?utf-8?B?K04vcGRGUkgvVE54VFhZeXZMNmhkeWg1aE1RM2pJcU90U21qK2thaDdCR1pq?=
 =?utf-8?B?Y3ZvYXJnMEQ3R0FPMjFYdUhUUHUwVDliT0Z2cElzSnk5ZzljM1FZekhDeGFD?=
 =?utf-8?B?anMzd3A3M3hVeUVCcXg0aEdzRCtwZmtVWXdRajVPM1hrMkk3a0RGZnYwdTdJ?=
 =?utf-8?B?ODRwTytTOG9EdE8rUlJlNGFpVnRKRDMyRlBpSGRrZlFXMU8wNkpLRXViR21h?=
 =?utf-8?B?cHVQWHZPN3FOZlhzeUg2RStPMXlLTkZDTjlmSW5uVFJXYjNMTXEwbmpDbWRn?=
 =?utf-8?B?eXJjbVl4a0k0Wk82NHlQODd3L3o4SmJxOVRzTHJhaVZ4YzVDc3VJamFTUlZz?=
 =?utf-8?B?RXJkcnZYMEhveFRVUnp1ODZucHU2RXNvRHl2TjQ5VnZIdFBYWWlocG01eHc2?=
 =?utf-8?B?UUNUNFFSRzN0cEFMYUFGd1p5MStZcGUvdWlxdDdybDBrRjdUV0xNTDk5U2Jj?=
 =?utf-8?B?bGZWNFQ1cVlSNjNxK1NhWTc0VDYrSk1Ib0IrQXdFMXRxV3Z4WkFIeHdFNURX?=
 =?utf-8?B?L2s5YVVORDZxK0dSQk5ZV3puc3NUeUdlZXF1TlhzKzY1M1dHdUpkcGg1ckRS?=
 =?utf-8?B?amRHUUpJVXhjeU1jVExwZHFNOG4rUTRJTWxLQ3lHOUlIVWdORDdTYm1oUjNt?=
 =?utf-8?B?cG5USituT01STllsZ1NPM1orRkZncEFtSnVXZmpDczgzSlZ5ZjM3R2lMOE5l?=
 =?utf-8?B?RnBSQ3h4WTJDRnozTHpHQVRrSWI2dmhCTVFpRmxDbGJaVXhwQXl2YmFoWkN6?=
 =?utf-8?B?UnI2VTlzcFFzN2JGNUladU9MMkpycGk1WEgrdjl4T2ovOFk4TC9LRnVKS3NE?=
 =?utf-8?B?THhVbE5hUitlNk9Da1NoU0ZXdW5NbGRRcmNOWjRodjhBWlQwMnU0bk4wLzJv?=
 =?utf-8?B?TmlVbTBoNmtPbnZvWGx2VWNiUzBjN04xNCs3NzlSN3RneUxZd2EweHRyNkFW?=
 =?utf-8?B?WGM1bTJsLzVVcnljWW5PMmdUSE9rUXZoUm11WHlDSkZvUmt5cVVmWkxwc3FM?=
 =?utf-8?Q?26y5iYmKFZgMH3Xs=3D?=
X-Exchange-RoutingPolicyChecked: JkcNZznft/xC6Z5n8H0/+O1jTGVqSuLJaDrXx9orDDRsI0aJvwoQ++Fh+QuozHzDMmt0FCQnkCzfws7T1pPrhCufUHSTuYlvF3w26Qs6VFgXSXGJ5X58IZEXGcROjK8kpyMLzdBIGmsr+iqwzVf4hxYpFyZP2NIPULIcZsy7ait8oZcGlEJW1SckaKiz9Y4z9H06LARXujFhktGJ/ZG7Dt4eX639f5V8pIBQ8q2Qv1SZA+i8gd7QQu9amTffh3TEcvD8yseR7MR2QlQiKhCVR1yiSSP9hZQbPACPvMOP40niKbITeESssDYfJrUfOtzCyZfYYO92xNUugabBCCYaew==
X-MS-Exchange-CrossTenant-Network-Message-Id: 01ccfbbd-120a-4cc3-97e6-08df65709abe
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 05:57:21.9707 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c3ALP+Z6xZvR2aNz1mgjSvr4C9woDc3OwRXqJmZ6dpsBGG91//djgLGTtn97LMn2+XXmRDY/MaFCsRmST4wrwdsJj5TdwQHzhSL1lqCXZ9w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8017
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 3:08 PM, Chaitanya Kumar Borah wrote:
> Besides applying the Audio WA for 4k DSC usecases, the function always
> enables the Hblank Early indication for DP on display version 11 and
> later, and it will also program the Hblank Early for the MSA placement
> WA. Rename it to enable_audio_hblank_early() to reflect this.
>
> No functional changes.
>
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

LGTM.

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>

> ---
>   drivers/gpu/drm/i915/display/intel_audio.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm/i915/display/intel_audio.c
> index 32f8c5e55319..e656f7cfd49e 100644
> --- a/drivers/gpu/drm/i915/display/intel_audio.c
> +++ b/drivers/gpu/drm/i915/display/intel_audio.c
> @@ -506,8 +506,8 @@ static unsigned int calc_samples_room(const struct intel_crtc_state *crtc_state)
>   		(pixel_clk * (48 / lanes + 2));
>   }
>   
> -static void enable_audio_dsc_wa(struct intel_encoder *encoder,
> -				const struct intel_crtc_state *crtc_state)
> +static void enable_audio_hblank_early(struct intel_encoder *encoder,
> +				      const struct intel_crtc_state *crtc_state)
>   {
>   	struct intel_display *display = to_intel_display(encoder);
>   	enum transcoder cpu_transcoder = crtc_state->cpu_transcoder;
> @@ -561,9 +561,9 @@ static void hsw_audio_codec_enable(struct intel_encoder *encoder,
>   
>   	mutex_lock(&display->audio.mutex);
>   
> -	/* Enable Audio WA for 4k DSC usecases */
> +	/* Hblank Early programming, including the Audio WA for 4k DSC */
>   	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP))
> -		enable_audio_dsc_wa(encoder, crtc_state);
> +		enable_audio_hblank_early(encoder, crtc_state);
>   
>   	intel_audio_sdp_split_update(crtc_state, true);
>   
