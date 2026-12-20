Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80C3606A31A
	for <intel-xe@archiver.kernel.org>; Sun, 20 Dec 2026 04:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O+BeDPtU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6BC2710E0CF;
	Sun, 20 Dec 2026 04:28:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 127E010E008;
 Sun, 20 Dec 2026 04:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797740878; x=1829276878;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=kIDjk9MMgRcVA1wuA8cA+TQKr1MLwDGXDJ3I1/Gg6iM=;
 b=O+BeDPtUBbWh/B0LCIyXeu+z8qx7/78aDA12tq2A5WGAzK7P1aefritJ
 cEDAREzE7m0oytiCyvXQ3qps/uz5vlt9lueBSGKw0P004uhlGqaoHQyk2
 XT4FBxtajHvw9sC8zcILdWy8ekMXmIqdStRPE0eeMlMhpPFN5tkSZ+TRI
 IZJ+4xk78cWDAxPhOaAQCpTdmUSBaqBzaTW2ec3N4UyUinnv5RmoN8jZ8
 xRcVI2Oc4BeawQESBgH7EKhRgHqzqJfBfy8avnp+95DQppjpyazl2Cemc
 5dRJ4O586upSuOqiU0nhSfHewy+OFhACVXIDspVr7tH1AAqOJYXEHE48v g==;
X-CSE-ConnectionGUID: S6mEXzoOQ6mrbgtk9YUNCA==
X-CSE-MsgGUID: KpFFJfqPTIW4xXf7AmgfLg==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6854931"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6854931"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 19 Dec 2026 20:27:57 -0800
X-CSE-ConnectionGUID: ATaOvYzkRaaXHh/UWuvxQA==
X-CSE-MsgGUID: ONLZ48ioQRube4OrwJqEHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; d="scan'208";a="18280016"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 19 Dec 2026 20:27:57 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 20:27:56 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sat, 19 Dec 2026 20:27:56 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.25) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 20:27:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j3d0nJ5BCNTbgMeV8FuvAG2iGys1g9Cd/yisw2J75b5p9WtU3Jwa0pQ4xB5h1Lu2HdAu9j5kjhNPYhYjCDJE5s4S44MITdsCoaqYQinlgzU2Tb1hWTgKZTXDwYt1U2OiACFrDno173qhMV0xyoZ3SJe5aGaYy/32Wkd7VW8NLcoZ/A+Q9TtzNG1xY+3eyVzRAzLQtYzCBoJuFAW0iUywYs3+K7uINEW7/Cr7NZFvSe89B5P2XNTUi8l7IsRN5wRVBZ3gOvhUtDmbFmckFsOvWVjy/K6ymZ+vIiiNj7v08WGm1cCWZg5mdYbyJKFzTx5plR6QTZLm3ZU6BJ7RFzVI6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kIDjk9MMgRcVA1wuA8cA+TQKr1MLwDGXDJ3I1/Gg6iM=;
 b=VXWBDcmYhSra6raZ2nrvMkePr5tzf44yVihSwjBFQEYS7SOjUfSuIB0iZVyRUbIUNN5dpuOmSE7x0Bqsje1y3It50+bXRrSPl3sMuk0j/2cwAE/fsWWeL6fFgUluk0LQp/WnmC4R1pV0vjhkudLzgqTV2j0Uei3Rg3s3xKgMKQyflOP+Kexj13Jinobupp3ff0joTr4yZW1npdVAgmFQywdT6+N+RERplU4jzxJFFmieZRB47+szAwXwtQF4OLMB4SxRCn5CR+jT5Jpmh//zuRKVts0Xa42Iete7N52hj3dqn1RfD4wC15T/AKTgWIg1dpL2lI12zt6mTkYBz1/RyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by CY5PR11MB6284.namprd11.prod.outlook.com
 (2603:10b6:930:20::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Sun, 20 Dec
 2026 04:27:53 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0731.005; Sun, 20 Dec 2026
 04:27:52 +0000
Message-ID: <120d1c7f-f63c-492f-a0a6-4313e2fd429c@intel.com>
Date: Sun, 20 Dec 2026 09:57:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/i915/dp: Compute VSC SDP late
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>
CC: "ville.syrjala@linux.intel.com" <ville.syrjala@linux.intel.com>
References: <20261217061212.3699388-1-ankit.k.nautiyal@intel.com>
 <b1f4cf464ea7e63b49277ded02c8943888e80736.camel@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <b1f4cf464ea7e63b49277ded02c8943888e80736.camel@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0133.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d2::7) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|CY5PR11MB6284:EE_
X-MS-Office365-Filtering-Correlation-Id: 41e01fa5-c17a-4783-adfe-08df5e519cc0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|56012099006|4143699003|11063799006|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|261022075727099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: YIP3CgzVr6hF/5C1l/oJOr3kbiZ4JVAuOUfUOsB53HWeVV+0dzZUbh19oT5gW9csMK1VWyIRQw6+tMv2/XM2GTj7CsKGun4cYz9NOw5xiocEJXqv7udtiK2MOOoZz18MQy+lrFglNBlXv9FnlEfNNOmwzzabSfei+50ubyD7rUDc6MVKmwh2jLrxRm60lBl1btY933c3aCu3jxjKLQPAZooYrj9xgwo8zT5dFkiipSq7jK1A478Apm/T2PSEqCCZCcVsb6MCaCpEIm9MHjXn1KhPzrl5+mQJJGpiOCuQ/8yQpMRtzKPX/E4EUX/DwTZhuqlzqCvwNu18ZCpBaRznUzSwx7B7DGKNeCCj6PCg92yBxs49RVHD391zSxqEQcLGRvsl2VKVUdyOw4xz86duk894RgDLFoHiBgkwOkgQqW5HZMP8y850IBX79Hk/QZdsMlKWanQQZxqYqfXvlzO4aFT6DXlAxW3KjqiyYsT5i+f1auJxzAz3645ik7npMEhJMzDjuvOYr6HUKQ0dHxqK5eAQZ667FXOT5l25LmpLzpuf3Gmb+3pYp9/w6wUORU6Ujl1vjJOEx1F97iq3bXBudQzXGUAYqRcxkCXETnTJpHyQnCCaEE85U1fdLnjLJbZzl8CbQrbrmBthC6AY/kHwoow7jiA3adZvfq9RERPIuWo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022075727099003)(261009223027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d0lzc3lzeXJkbkNaL0NLUTRyQW9UTzJYQmN1SisrWDVPbHFUZ2tDUlVRQ2lR?=
 =?utf-8?B?SGZ4WnNJS0g0T1ZXZkwxTjc2YkRtVGY0QWxsYVZmQTd1cVlhbFVEQUlUWlQ0?=
 =?utf-8?B?dlcvV0cvQjVCd0dEZFdYdVBtTUMybWdFQ2MrM3J0V1k5eTFMZmhuVzlXeVpV?=
 =?utf-8?B?b2g1RER3ZG5EVENlek50RWh6NkkvZGhDRmJpYU81UU94N1VDangxU1pnMkpv?=
 =?utf-8?B?UXhvS1F4QnJnNmk2S21tWVVlWnQ0blpaVlgrdnYyaGlkMjZKa3p2NURxYjhh?=
 =?utf-8?B?TXhzcC81WEp2N3poN3drdXUyTTdJSXBpUFBodElNSEZWazdKckpuSGNZWiti?=
 =?utf-8?B?OTV5MTJ5eW1mcFVIQW50Vms0WkYyNFFMc3hnUXNtcU1zTHBUVkdRYUR2VEgv?=
 =?utf-8?B?NVU0ODJiWW5WUGhTa2ZYeXJjT0FvS01rTlREU3RTT3lVL2hPU2dka253SHJU?=
 =?utf-8?B?cGtGb0cvSWc5alliMlZKblo2aHZIZ014YzJwWW1MZmJPR0YrWnRCYXJ0Q1lo?=
 =?utf-8?B?OG1tU296U3hEYzgrTVdud0JDU0EzUVJTZzJBSHJvNFQrS05yRTVweGhmM2l6?=
 =?utf-8?B?Qm9FWm91b2ZRYTJDTzk2akhVVEFKOEhRenYxVE00eUdJaEU1c0lTaUY3VEJ3?=
 =?utf-8?B?bStLV3ZaU2NwNVVUL1J1OUVTdUV0STl0RkRNT2g4QnVZa3ordFQ1Z1ZEZkVU?=
 =?utf-8?B?d0RoSGxuZ3ZJeWZzazBzVmNSUWFYRG1sK0owbmhPT29mWUxrVzNITk55RmJj?=
 =?utf-8?B?WmZ4WWRkbjFhUndhdlVhazZsMHVoQWFMb3ZGVkRRMUYxdDRVUThkWjJndjdP?=
 =?utf-8?B?KzkyUkFnT0xFM3UyUXBxcFMvZ0tqVlFwZWx2bTc1ckVGenkzSjVFMk9pZlo0?=
 =?utf-8?B?OGxrbFVwTlZqQ1ZiZmZNL1hCcHhDWWVvcENyczl5OE9iOUZ0S2hMcVMxanhU?=
 =?utf-8?B?S3JhR29kamwvOFdvWmNNUDVlazEzUjJsbG1iMW5BSi9nQUFrOGxBeHF5UzNJ?=
 =?utf-8?B?NkVvQkZ6enp3MEthbmtLb3NHUG8ycjg5LzcwVmRtSHpMdkxxMWRBaVdKYTJ0?=
 =?utf-8?B?eGJXelNTMTFldmNFSjdGbjYzTExjdnFzOFlmd0ZPcEpMWGtVWTNrTlQ0dlVs?=
 =?utf-8?B?dlFYWFErczlYVkZWV241WGhMTzMxVnVGNjV5R0hqc2M4RFlMWmNJVDBVNU1F?=
 =?utf-8?B?bFZWVTlidUptVjhNUjh5N1lOR3VpSmVPRjQ2bHBlWC9XNDNYTEN3NStVM1JQ?=
 =?utf-8?B?ZktNNFdrejFlOCtjR2g2Z0V1bGhWaFdjZUl3R01GWWlYd0drTitTVjA4aU92?=
 =?utf-8?B?VEN2SVhHbDZ6akxyR2pxSWZDNnlwMGlxSjBETnRhck56bXBrLzhaNmM4V3kz?=
 =?utf-8?B?c0t6bXFOZEFYYW5rQndqcnV0WTJwV2pLSHVmY1dWODRmejVSZi9pV2dFNnNX?=
 =?utf-8?B?UWFkcXZmY08zek8rOFRTT0ZFSXZlM092aDVxKzBhMjROR3cwcTh4T21Pc2hn?=
 =?utf-8?B?ditneWVYZ09reUJjbGdaTHR4My95OHdlVzdrZ2ZqdElVRmU5TnJNTk1GZW85?=
 =?utf-8?B?ZGlEbGdLbXB3Yzc2Zis1eG5uZ1F1dmRyaGtlS3dna2R6UjI2NWpjamplVTV4?=
 =?utf-8?B?ZVBGaFN6VjNpdVVHY25SWjJnazk1amZ3UGJwdk4veGFaZkNKOGR2T1RrT1pB?=
 =?utf-8?B?Uzc0aytQKzdldnZLeUlWZVFSRno5RVZxTDJtRkt3Q3pZd3h3L0krUHk5OTJv?=
 =?utf-8?B?YVcrZnA3S24xYm1BZHNTc2kwellHQS8zVkhJQ3Z0NHFsc0tvQ3daY0ljeTd3?=
 =?utf-8?B?T0hvNm1hVzV5dDdLWGswc2RRYzY3M0lSdEpDVEFOdmR3RmNQMjVzTjNZMzNl?=
 =?utf-8?B?dlhPVS9ucE9DU2xTbUNCTDhXV3A2MWxsM1l1RDJVMTlpaUdOQzYyWmZ4RWVt?=
 =?utf-8?B?OVdKTU5RUDVqMURtOFJrL09QYW9abUxJQ3BkME9lS0ZHcVUra2ljWEVweWJJ?=
 =?utf-8?B?Rm9DY0VFOWt0TVRlU2VNbXljdVFCVWsyZllpTG5VcVE2NGgvV2VJTVJVNGF2?=
 =?utf-8?B?ZUJBMnEzRGg3NEJmV0FjQ0Y2VTdva0h0Nm9UY1d5cHhlOWlGTUZMbG5GeGFy?=
 =?utf-8?B?WjJNWXNFYXJ5UG9HTkVKZDlPRFpSNnVsdjZmOHl1Y3BDN25KNnNDdjB4cDNN?=
 =?utf-8?B?VWIxZS80cnpidW1DbXMvanNCbG4xQ25uUU93R01sTG5oQUxqekVtOVJqRDlU?=
 =?utf-8?B?Z1hTWC9zSVNOTis4VEVlcXZKS0F6MWNVRmlYZlA2U2lvNDkyUURWakVuZTZr?=
 =?utf-8?B?SDJMZFpWYnlsbmt4MElhY1VDMFRsbG5zeFJzWGlxckVEc25xajV0Kzcxc2ZT?=
 =?utf-8?Q?Gdp4hWLuRPMSTMA8=3D?=
X-Exchange-RoutingPolicyChecked: Mozp4kFzpUyVk0ENf+MkEwmYmrG91TsNkWhHK6jROVUFZtqdkeUZm9dYEJIbRyU8MrREFRzvtudjoLjsuuU50ySdnCm1Sv32d7e9OUnA3GrL17RIdl+z0v2cRa/46buwB6e/Zkclfagpz0CEhSeDXqK6RVjtAVBcYVQrep9a0rEJRbosEb6/EUnm59MxoQzEBe5wbCvoeOY384w4wzwNX+v0mYOoeg2hAHpEs7ySA9J6tNO4yr+0gpu+KqQLE7EeB2vgs0WKJHw79m7s+oyG2eaVytagvWlca+88+eyhfH2VRChXblDW1ytgjo0lAGZCeWGKaXV7YymLmUQZAjpA/A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 41e01fa5-c17a-4783-adfe-08df5e519cc0
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 04:27:52.9012 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Wx65w6SjLA/GnWu8vcEZyR3TNB20JOCfmG6E63GFgPGtXxOkrwz/7Aen7gQ/BbfCN9/+sCDs8q9mCu2IaL/evN1EXtjM4yZ6c72uVjz5eP4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6284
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/18/2026 5:42 PM, Hogander, Jouni wrote:
> On Thu, 2026-12-17 at 11:42 +0530, Ankit Nautiyal wrote:
>> The VSC SDP has fields that depend on PSR and Panel Replay being
>> enabled. Since these can get disabled in
>> intel_psr_compute_config_late(),
>> due to an insufficient guardband or wake lines, the VSC SDP fields
>> can
>> become stale.
>>
>> Instead of computing the VSC SDP in the compute_config phase, compute
>> it
>> in the compute_config_late phase, as that is the point where we are
>> actually sure about PSR/PR enablement.
>>
>> Also, while computing the optimized guardband, always assume that the
>> VSC SDP will be enabled. This doesn't have much impact on the
>> guardband
>> requirement, as the GMP SDP, which we already assume to be enabled,
>> takes more lines than the VSC SDP.
> “takes at least as many lines as VSC SDP". (In
> intel_dp_get_lines_for_cmn_sdp_tl they are same.)

You are right! With the default stagger they indeed take the same lines.

I will update the commit message with the same while pushing.


Thanks & Regards,

Ankit

>
>
> Bspec: 68921
>
> Consider these. Anyways your patch is (w/wo):
>
> Reviewed-by: Jouni Högander <jouni.hogander@intel.com>
>
>> Fixes: 0d7f4e99217f ("drm/i915/display: Introduce
>> dp/psr_compute_config_late()")
>> Cc: Jouni Högander <jouni.hogander@intel.com>
>> Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
>> ---
>>   drivers/gpu/drm/i915/display/intel_dp.c | 16 +++++++++++-----
>>   1 file changed, 11 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c
>> b/drivers/gpu/drm/i915/display/intel_dp.c
>> index bc7d86d83cc9..ab6de70a4390 100644
>> --- a/drivers/gpu/drm/i915/display/intel_dp.c
>> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
>> @@ -3884,7 +3884,6 @@ intel_dp_compute_config(struct
>> intel_atomic_state *state,
>>   	intel_dp_compute_as_sdp(intel_dp, pipe_config);
>>   	intel_alpm_lobf_compute_config(intel_dp, pipe_config,
>> conn_state);
>>   	intel_dp_drrs_compute_config(connector, pipe_config,
>> link_bpp_x16);
>> -	intel_dp_compute_vsc_sdp(intel_dp, pipe_config, conn_state);
>>   	intel_dp_compute_hdr_metadata_infoframe_sdp(intel_dp,
>> pipe_config, conn_state);
>>   
>>   	return intel_dp_tunnel_atomic_compute_stream_bw(state,
>> intel_dp, connector,
>> @@ -7633,11 +7632,17 @@ void intel_dp_mst_resume(struct intel_display
>> *display)
>>   }
>>   
>>   static
>> -int intel_dp_sdp_compute_config_late(struct intel_crtc_state
>> *crtc_state)
>> +int intel_dp_sdp_compute_config_late(struct intel_dp *intel_dp,
>> +				     struct intel_crtc_state
>> *crtc_state,
>> +				     struct drm_connector_state
>> *conn_state)
>>   {
>>   	struct intel_display *display =
>> to_intel_display(crtc_state);
>>   	int guardband = intel_crtc_vblank_length(crtc_state);
>> -	int min_sdp_guardband =
>> intel_dp_sdp_min_guardband(crtc_state, false);
>> +	int min_sdp_guardband;
>> +
>> +	intel_dp_compute_vsc_sdp(intel_dp, crtc_state, conn_state);
>> +
>> +	min_sdp_guardband = intel_dp_sdp_min_guardband(crtc_state,
>> false);
>>   
>>   	if (guardband < min_sdp_guardband) {
>>   		drm_dbg_kms(display->drm, "guardband %d < min sdp
>> guardband %d\n",
>> @@ -7659,7 +7664,7 @@ int intel_dp_compute_config_late(struct
>> intel_encoder *encoder,
>>   
>>   	intel_psr_compute_config_late(intel_dp, crtc_state);
>>   
>> -	ret = intel_dp_sdp_compute_config_late(crtc_state);
>> +	ret = intel_dp_sdp_compute_config_late(intel_dp, crtc_state,
>> conn_state);
>>   	if (ret)
>>   		return ret;
>>   
>> @@ -7759,7 +7764,8 @@ int intel_dp_sdp_min_guardband(const struct
>> intel_crtc_state *crtc_state,
>>   		sdp_guardband = max(sdp_guardband,
>>   				
>> intel_dp_get_lines_for_sdp(crtc_state, DP_SDP_ADAPTIVE_SYNC));
>>   
>> -	if (crtc_state->infoframes.enable &
>> +	if (assume_all_enabled ||
>> +	    crtc_state->infoframes.enable &
>>   	    intel_hdmi_infoframe_enable(DP_SDP_VSC))
>>   		sdp_guardband = max(sdp_guardband,
>>   				
>> intel_dp_get_lines_for_sdp(crtc_state, DP_SDP_VSC));
