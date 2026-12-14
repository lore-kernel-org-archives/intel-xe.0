Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E4C606A69F
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W0FJMmqC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38FCC10F506;
	Mon, 14 Dec 2026 11:28:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E32B210F474;
 Mon, 14 Dec 2026 11:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797247707; x=1828783707;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=iuxh41Ribsfmjq3FAz2gbBwauB4LcHV7f2IlXXQcyvM=;
 b=W0FJMmqC1TZhLOkv0z/m79rfOQFTHWiLS+e/EnpXXSIx4ZTeY8/U5R2y
 hnLOF6TOCVZUDxxW0dpmyoV06l7/Oi5PgXibkNdxjdfTJ0KGikzB1o5ZR
 6rOEldFlNsmTfFYawZp7iPDWnvRVVcRV/Q2UtLtDgVRbu4iriIFUnJmcW
 NiRvp31UnFmJhJfctujVagCojd4+lnpthh6kGphiyd7fmwcg06FfN9xKA
 LGdApONJ+ga9ZeK21M4COSP3JIkZ4xq13DxeLRbfat3AQQLXrABHIdGOl
 VKN7wdh799tHJEwuE7Z+mI0HLoeEocnc6hq4fJivNEWJcWW4rWe4oa9l9 w==;
X-CSE-ConnectionGUID: pMOBJdCwRMCj0K49IboJYg==
X-CSE-MsgGUID: buwZzaRiR9SN/bGT1+sRaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="127816"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="127816"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:28:26 -0800
X-CSE-ConnectionGUID: 7yq530MfTYCxLXojejvgiw==
X-CSE-MsgGUID: 6DjXLEWtRpewbO61+BSsGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16626362"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:28:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:28:26 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 03:28:26 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.21) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:28:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X9cA09/ldt1W+rtKnne9JSeqBkrYYM9vi903J9pdXLjQtTjfYNgBTL3H6cSVULUOQha1CFjQk3g6tnG2+3Q1T+KejbVmGeIOMs+EYNwQht/xC+3pQS1KvZJd8t8FOBoiZYbY0awvjbt+ZHo0ZYbNUehy2Iqf6EnftCMYnZwyjN4W3Cg96jq3XReydxH63g7WKNzetk8q393Wh6aS9ssah17+x0yFmwzch3I6+uK6YVIyMLQo/gvbUT7/Ba33sFniifkjRS0+9CfRIIlT+q/LB6VUhELuvtfe0oFq43UCJwkaQONbr68qnC3Ok8nH3UF9V6rGsqhJZJDBMtNur/YsCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wXCY4HXcpwaHnsVx6fSpnGNdZ5a9v34+Acd32eRYAJw=;
 b=FtZkTwQuB0wykMglLMSbD58CjCxzwpOsLqn2DAszuFvwDu5aXs6CYVHsXcfIsJUTcuRpCspCTMmiKuZDoLs4Jv9kuQJ7/UyDKn+iATs274IC3YQf2apK17XtWa4Gu40W9hhM8iIVs8vTW7YHFL/HqnLepSGBT9KtYJKq3Qbtb8UftIoVHmD8vHkZwKYfJlktI4R+jU62WEsaSgAeTuQlbn8WpQVZMvEs19SrZ/MUbX7gf8RS9JxeuHe9hIrmu2xQUra1bPV2byJX2kxqCMphI2a0Q0T7hQN2lsuHLhkP8Xra45C2+zVMYS+j2S8/phZyrSYteP1CfM1lvbCeQytEIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by PH3PPFE994B740C.namprd11.prod.outlook.com
 (2603:10b6:518:1::d5b) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 11:28:22 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 11:28:22 +0000
Message-ID: <71e272e3-7b72-4f9c-9ef5-49afe630d963@intel.com>
Date: Mon, 14 Dec 2026 16:58:16 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 12/18] drm/i915/pipelock: Turn PSR, panel replay and
 LOBF off on pipelocked CRTCs
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
 <20261214050503.1231136-13-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214050503.1231136-13-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0027.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:17a::17) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|PH3PPFE994B740C:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a357ffb-2525-4857-54bd-08df59d55c9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|56012099006|4143699003|11063799006|6133799003|22082099003|18002099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|261022105027099003|261022075727099003|261022113327099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4oYw4wBsx1R3ENFVhTtPLDgp+jeHWkaVHqxq9GCtW4tJnpxWLqf+VNjEN7WsFDh/FUH8GtXjVvz262ClHaCdGueuMBTlA+NdtN4tSeodJ5HRbrOXxS8jVgY81q35+ZAGptUQ+m2VvQ9XT7UVLSfoOa8FATnjWxtOV0gHmsA+NVLFKMQktPMuLRaUvyyPdkOCkV9XTsv1ZZlfJyZyJuRdBSu4VY+3rwhUjCuY2/5fRqED3UgmhBKJg2b7a4gOq3Xgs/l0MLHW1SMovDvJF7y2KvcVEHGNDsaCerrCt95xn7Sjz8ANnZ4gFqCoOeDyoc4LsRF0dlMiZBF6dRdyZb6zYuvPJnzAwk1f3pBxXl3vv+y5rlQ9w4A+B6CwhKUKTwPKGILjDP7mi10QFT6QP2FyLfwq0nXS2kxQydTu26g9Lcr06L00bZ8/tJOOBzAYizS+iVpamoJ3ROO64gG3LxkD3hOO5RzwSddGdkq7XwECU94AZTiUY3Vlrd8D7qjS/3p84AWUwqwnFFLbYZ56Rf726wcpi0lRfSxBaOXDn8D08+s5kqknApsUnzMdVtCX6BHVafoDnN0iKuuDZgDfRGo6i90KcSCbvS9C1HU3DODlDNRF8KI8mshOJ6XtpLsxobvK
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q0Z3d0ZrN3JxNURHa21UdGs5WEVFR2VFMGhpNnJiQklWRlBaVHZCYVF4VXRI?=
 =?utf-8?B?SHBsYmRvS0dJeUxYS0ZIN21QRVFlamVUTHJmcWlxS09sOUFqTWp5eUF2endu?=
 =?utf-8?B?R0R4S2tIbU9Ec1lrL3RwY2l6YVhqWWdmbVVCcm5obkEyMStHUndIVjRqNlNB?=
 =?utf-8?B?bGEvTW1QbS8vU3NYWkVnQ1VuMnVIVXRMVFBacVJ0R0pEelhjOG55cmFzYlN0?=
 =?utf-8?B?M29TOGxPNDV1bk1rYXFpWVl5dGQwa1RYaFd0TTI5Vnc3aWtkQ2tRUkMvVGNK?=
 =?utf-8?B?MnZVZ21CdUx0OTljUUFLTW1VbG44Qzl6c2FKWUFzSC9WK09tTk1BNDRDa3FE?=
 =?utf-8?B?SWV1VGRGQ3dWYkthU1hFL3N4TFk4QlkwdGFyc2lEK3VHV1ZkSjJDTEZqc1hO?=
 =?utf-8?B?RU1FbHZRbmVEMGJza0ljTG9IMlpONldPbjNhZFZGUXBFTURsbmxjbGdZYms1?=
 =?utf-8?B?LzhTa3JEMmZKNDZnWVJ0V1l5ZEdibHd1dnpVb0lFam5uVG84WHVSR1hZMkcz?=
 =?utf-8?B?YVQ2RVVBaXhaeGtCMWFoamVBRHplRTJRM3BQeWR0ZkRGRGtNdEFpWVcwaXRk?=
 =?utf-8?B?T2NzOWpkZFluNURiN2I0QjlDejVDOG5KN3NlMUtDVlRWMXVSVnN0MTJDNUZS?=
 =?utf-8?B?RDByNFJ1RkpodmRBdWFqOWFVaXBZVTNtakN4UWhndUNMOEVjQVBkM2t5dFVI?=
 =?utf-8?B?ZVh4NVVsOEFMR1ZOLzZLQSt5R2d4blViOXg3dTJJQThZcnVPRklkaExVZERm?=
 =?utf-8?B?aGZNSnRVNDZKajY5TmU2bFQ3Yk4wcVZGQkVDdklsZnJEai9WeE1iK25GN2x3?=
 =?utf-8?B?YTk2dkVqQ3V1blJWcmVRdWZJSlZJK0Q0Z2pWcnR1MlU0ZDU5UHhyUVNHbS9r?=
 =?utf-8?B?akV2bG02SE9YcnEzUVRlci9YWWEzaUs2ZGI3b2Flay9rRlBRMnBkU2hvYlZk?=
 =?utf-8?B?d1MyQS9MandydTh4N1pCc3pXQVZIWGk5VmVZQ1didVRKWkdqQi9iNnBMWnBx?=
 =?utf-8?B?VmNaRmttYmVOeTg1M1BMdDEyYnBFUU8wd0EyZkMvMlZQbVVJZEg5NjBkV1J6?=
 =?utf-8?B?Y1FJclN0WS9xSm9hditxc3hZZGJGeUd3TVNXZmJ0MGJOVkZnQWtoeVVhY1dt?=
 =?utf-8?B?RkFERG1mYnU1QVFFc1g4WWpBT1djU1Q5YVpZanRFaFJydlRwbDFkd3FnaFNH?=
 =?utf-8?B?RlArOTlNbFhLMVVjcTduVEFtbUtYSmRVRW91OUo3ODNrOVJBK1hRYTBYUUMy?=
 =?utf-8?B?ZDNlaWc4bGRwNUdMS3hXZkwzV0VpcjNrNCtwYU43aVZrUWhsbVh6Tzd1U0g4?=
 =?utf-8?B?V1ZXeVIzZzEzcWxMVDVIODZ0RE9SdWJWcGVPTVV5aW9wdHVETkRvVERMT252?=
 =?utf-8?B?VHRDR3BIRzBWNURKSzJEV2lFK0tSckd0bmYzb0F5WkNWVkFpTWtrcEJiS1dk?=
 =?utf-8?B?TVBDamhTakpDd3RUYmpZYkthbEMzTWloN0NLM2pYUS9NVkRCL0pwMUdjK0pL?=
 =?utf-8?B?VUtJaEozbnBkbXAxUnZNMytlQjlaSDhWM2FaZFJDRHNmNzU5MWlpTXRtZS9S?=
 =?utf-8?B?dm1YOUFkd2w2cHAxVGE2VEwvQUJqS2VUaWFhSC9wYmcxTmZSSVluc3ZCTkxk?=
 =?utf-8?B?d0kvZXYyN2ZCWXJmUlNlblZZY0ZTS2QySDlvemE2Tk41UnBzQWtvdFY4cHRQ?=
 =?utf-8?B?anZKUmh1R0FrNnY5NyttTHVTWWx6bmhaMThzWXd6RWZycEZTL0hFVkJxZUp2?=
 =?utf-8?B?eWZkbnN0MWhRS2xBVmFGeU9JMzBkWEdJVlEvcTR3bmRiQXoyaHpMMWxIR2tz?=
 =?utf-8?B?WmxvS0E4TVRWVDdadW1KbWI2enVjVU5ZMDlhNlE5bUQ1aHprR1BqNjJwOUJw?=
 =?utf-8?B?RlYxT0VGV0tSWUFvSWdMSDMxdERFVURUdGZjRWFZWEo3T3gvTkZXejhaUUhr?=
 =?utf-8?B?NWRFSkN4eHlLWTFQQ0JWVzQvQzhCMzEyMVJEM2svTDY3SFo4Y2JmQzBPdUNz?=
 =?utf-8?B?akxiZnQzdWZXVC9LT2I2K0poMGIyY2dYMUpDMnZCaVl6UU9BR0NCeW9CdjN1?=
 =?utf-8?B?eW9kK3dRdWJOTDJ3WDJGaHZVL1NuOTA4bkNPRUc0L0dwRUIwd0o1SW90OWlZ?=
 =?utf-8?B?LzFwNDJFNkJ2eHh3Mk5WRkJLOCtnLzFqbFhBb3BRa0FyOEw5RHljd25oRjE0?=
 =?utf-8?B?YnFBaStObUJaY0N5VFV6WmNlWGV3UEdYQ1hQVDZhZ1pseG15bUM5cWZ3aEIz?=
 =?utf-8?B?UXQ0LzdrMnlyb2Q0R1VyVlR5L3BaQ2VMMzQ0c3k1Sm9GYWU5RmptTFpGUWtH?=
 =?utf-8?B?Mk93THAwQTYrWkVVVkp5MXlhcEZjQTMzTituLzZGQXVydmRNZTl3c3ZPYTdG?=
 =?utf-8?Q?UKORiz9nw1QuStbI=3D?=
X-Exchange-RoutingPolicyChecked: SvCaRopcal5obedud/6MxjNdDTC8dZr/q2zFRSkP0c79PaZhOraL2tJhXSgqoSF9IqZgghNPYN+P+0OFseZUeqUnqQA+Jcrztz5aNFWmJ6f2oanqGahy0ZnJ6uHxRW3NXwTvlaoDt/kdm9V01gqhBrbZLUyZ76KMw/d7God3VY4thtxjOpuIFM515Xm96YDy+oKPTSnC3nRRX3JXRQTTqNeTA8mWHz8yt4Z79JDMJkc87BiUXxBTZfYqfOx3nfeMpez1tzFWoxj4VbV6BML9oLc0pgNKa/phPlZV+E2perjhNUf7zuwCkmk38Daq+NJ6x6dY6vtji9ki5UfXGxIQeQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a357ffb-2525-4857-54bd-08df59d55c9c
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:28:22.7197 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1b0CFtW7d7mvLBXBZHiQs/iWwnB5/4cxYp4Hj6GE2X7JmQ3TLazPdAr8Xzg041nIFdmoP/YeXFfr/HWwyEDHUqnhzRkWsJGYCPPNO4amfPM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFE994B740C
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 10:34 AM, Suraj Kandpal wrote:
> PSR, panel replay and LOBF can't be used on a pipelocked transcoder.
> Whether a CRTC is in a pipelock group is only known in the late
> config, so turn them off in their late config when it is.
> Recompute the VSC SDP after that, so it doesn't carry the panel replay
> revision. Panel replay is enabled in the sink regardless of the CRTC
> state, so write it as disabled there for a pipelocked tile.
>
> Bspec: 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
> v8 -> v9:
> - New patch, split out of "Compute pipelock groups for DP tiled displays" (Ankit)
>
>   drivers/gpu/drm/i915/display/intel_alpm.c     |  2 ++
>   drivers/gpu/drm/i915/display/intel_ddi.c      |  2 +-
>   drivers/gpu/drm/i915/display/intel_dp.c       |  7 ++++++
>   drivers/gpu/drm/i915/display/intel_pipelock.c |  8 +++++++
>   drivers/gpu/drm/i915/display/intel_pipelock.h |  2 ++
>   drivers/gpu/drm/i915/display/intel_psr.c      | 22 +++++++++++++++----
>   drivers/gpu/drm/i915/display/intel_psr.h      |  3 ++-
>   7 files changed, 40 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
> index 897b24c7fafd..01a8e52f9bb0 100644
> --- a/drivers/gpu/drm/i915/display/intel_alpm.c
> +++ b/drivers/gpu/drm/i915/display/intel_alpm.c
> @@ -14,6 +14,7 @@
>   #include "intel_display_utils.h"
>   #include "intel_dp.h"
>   #include "intel_dp_aux.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   #include "intel_psr_regs.h"
>   #include "intel_vrr.h"
> @@ -293,6 +294,7 @@ void intel_alpm_lobf_compute_config_late(struct intel_dp *intel_dp,
>   		return;
>   
>   	if (crtc_state->has_psr ||
> +	    intel_pipelock_enabled(crtc_state) ||
>   	    !intel_vrr_is_fixed_rr(crtc_state) ||
>   	    !intel_alpm_lobf_is_window1_sufficient(crtc_state)) {
>   		crtc_state->has_lobf = false;
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index 393a3ed79160..a4831f2d5f16 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -3012,7 +3012,7 @@ static void intel_ddi_pre_enable_dp(struct intel_atomic_state *state,
>   					    crtc_state);
>   
>   	/* Panel replay has to be enabled in sink dpcd before link training. */
> -	intel_psr_panel_replay_enable_sink(enc_to_intel_dp(encoder));
> +	intel_psr_panel_replay_enable_sink(enc_to_intel_dp(encoder), crtc_state);
>   
>   	if (DISPLAY_VER(display) >= 14)
>   		mtl_ddi_pre_enable_dp(state, encoder, crtc_state, conn_state);
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index 1a144a5ef921..1b5faa29c485 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -94,6 +94,7 @@
>   #include "intel_panel.h"
>   #include "intel_pch_display.h"
>   #include "intel_pfit.h"
> +#include "intel_pipelock.h"
>   #include "intel_pps.h"
>   #include "intel_psr.h"
>   #include "intel_quirks.h"
> @@ -7659,6 +7660,12 @@ int intel_dp_compute_config_late(struct intel_encoder *encoder,
>   
>   	intel_psr_compute_config_late(intel_dp, crtc_state);
>   
> +	if (intel_pipelock_enabled(crtc_state)) {
> +		crtc_state->infoframes.enable &= ~intel_hdmi_infoframe_enable(DP_SDP_VSC);
> +		memset(&crtc_state->infoframes.vsc, 0, sizeof(crtc_state->infoframes.vsc));
> +		intel_dp_compute_vsc_sdp(intel_dp, crtc_state, conn_state);
> +	}

This perhaps should be tackled even for other cases where psr/pr gets 
reset inside intel_psr_compute_config_late().

IMO this recomputing of vsc_sdp should be in 
intel_dp_sdp_compute_config_late() irrespective of Pipe lock.

I am also wondering if we should move the intel_dp_compute_vsc_sdp() 
late only. But then guardband computation will need to assume that it 
will be always enabled.

In anycase this change is not required specific for pipelock and should 
be dropped.


> +
>   	ret = intel_dp_sdp_compute_config_late(crtc_state);
>   	if (ret)
>   		return ret;
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
> index 41bbd96ecbe0..4f8facffc060 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
> @@ -3,6 +3,7 @@
>    * Copyright © 2026 Intel Corporation
>    */
>   
> +#include "intel_display.h"
>   #include "intel_display_core.h"
>   #include "intel_display_types.h"
>   #include "intel_pipelock.h"
> @@ -67,3 +68,10 @@ bool intel_pipelock_connector_possible(const struct intel_connector *connector)
>   		connector->base.connector_type == DRM_MODE_CONNECTOR_DisplayPort &&
>   		!connector->mst.dp;
>   }
> +
> +bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +
> +	return HAS_PIPELOCK(display) && intel_crtc_in_sync_group(crtc_state);
> +}
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
> index b08b10f8da34..ac930dac1bde 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.h
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
> @@ -9,7 +9,9 @@
>   #include <linux/types.h>
>   
>   struct intel_connector;
> +struct intel_crtc_state;
>   
>   bool intel_pipelock_connector_possible(const struct intel_connector *connector);
> +bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state);
>   
>   #endif /* __INTEL_PIPELOCK_H__ */
> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
> index 6c68d63a2c55..0eed052e1710 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> @@ -51,6 +51,7 @@
>   #include "intel_dsb.h"
>   #include "intel_frontbuffer.h"
>   #include "intel_hdmi.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   #include "intel_psr_regs.h"
>   #include "intel_quirks.h"
> @@ -851,16 +852,19 @@ static void intel_psr_enable_sink(struct intel_dp *intel_dp,
>   		drm_dp_dpcd_write_byte(&intel_dp->aux, DP_SET_POWER, DP_SET_POWER_D0);
>   }
>   
> -void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp)
> +void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp,
> +					const struct intel_crtc_state *crtc_state)
>   {
>   	/*
>   	 * NOTE: We might want to trigger mode set when
>   	 * disabling/enabling Panel Replay via debugfs interface to
>   	 * ensure this bit is cleared/set accordingly.
>   	 */
> -	if (CAN_PANEL_REPLAY(intel_dp) && panel_replay_global_enabled(intel_dp))
> -		drm_dp_dpcd_write_byte(&intel_dp->aux, PANEL_REPLAY_CONFIG,
> -				       DP_PANEL_REPLAY_ENABLE);
> +	if (!CAN_PANEL_REPLAY(intel_dp) || !panel_replay_global_enabled(intel_dp))
> +		return;
> +
> +	drm_dp_dpcd_write_byte(&intel_dp->aux, PANEL_REPLAY_CONFIG,
> +			       intel_pipelock_enabled(crtc_state) ? 0 : DP_PANEL_REPLAY_ENABLE);

We do not reset the sink PANEL_REPLAY_CONFIG even before this.

There is more detailed reasoning in [1]. So lets drop this change form 
this patch.

[1] https://patchwork.freedesktop.org/series/143317/

Regards,

Ankit


>   }
>   
>   static u32 intel_psr1_get_tp_time(struct intel_dp *intel_dp)
> @@ -4727,6 +4731,16 @@ void intel_psr_compute_config_late(struct intel_dp *intel_dp,
>   	int vblank = intel_crtc_vblank_length(crtc_state);
>   	int wake_lines;
>   
> +	if (intel_pipelock_enabled(crtc_state) &&
> +	    (crtc_state->has_psr || crtc_state->has_panel_replay)) {
> +		drm_dbg_kms(display->drm, "PSR condition failed: Tiled display with pipelock\n");
> +		crtc_state->has_psr = false;
> +		crtc_state->has_panel_replay = false;
> +		crtc_state->has_sel_update = false;
> +		crtc_state->enable_psr2_su_region_et = false;
> +		crtc_state->enable_psr2_sel_fetch = false;
> +	}
> +
>   	if (intel_psr_needs_alpm_aux_less(intel_dp, crtc_state))
>   		wake_lines = crtc_state->alpm_state.aux_less_wake_lines;
>   	else if (intel_psr_needs_alpm(intel_dp, crtc_state))
> diff --git a/drivers/gpu/drm/i915/display/intel_psr.h b/drivers/gpu/drm/i915/display/intel_psr.h
> index d545fdaa0de7..3ae8738fd871 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.h
> +++ b/drivers/gpu/drm/i915/display/intel_psr.h
> @@ -29,7 +29,8 @@ bool intel_encoder_can_psr(struct intel_encoder *encoder);
>   bool intel_psr_needs_aux_io_power(struct intel_encoder *encoder,
>   				  const struct intel_crtc_state *crtc_state);
>   void intel_psr_init_dpcd(struct intel_dp *intel_dp, struct intel_connector *connector);
> -void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp);
> +void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp,
> +					const struct intel_crtc_state *crtc_state);
>   void intel_psr_pre_plane_update(struct intel_atomic_state *state,
>   				struct intel_crtc *crtc);
>   void intel_psr_post_plane_update(struct intel_atomic_state *state,
