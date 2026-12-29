Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CD1606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 06:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XU1U9xWZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1A9110EA28;
	Tue, 29 Dec 2026 06:19:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94D5210E04F;
 Tue, 29 Dec 2026 06:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798525178; x=1830061178;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=JJaEUKDHkB3HMn/vg8/U77eplZ5pIlZnTCvCCfv3zLo=;
 b=XU1U9xWZIUm2AHvOU7GI372Mb5AVrf+x+VSek2DArpe2v7xNy1joULoj
 V0lkB5kXFBRG6Pc6cznL1zAhqaaEmImVggydyYdLz1kHmNUSkkQFH8wqb
 MADa3nYwq2Z3yWvA3hYOsmygohRjpw2vt6NnEZQrxPuwd6e4RcPvA7vnV
 CQUQMVzJoyxs/FFmfrsDjqSJdG0kbsoUJSYzjhRFyC697PrPr+OgxjBG9
 IYLSo3jPN56qDZS7L0Wgc0gG2oKuvqzxYgpT67R2dlBKpCPaWlej/Znx7
 6QDXWgI0YYPlZEN5x9vLZF4DGFudLMBlGqfksynl/XiLbMCvGtXp/q5zd A==;
X-CSE-ConnectionGUID: sq3ESb2ER8K4dsB4OpFwxA==
X-CSE-MsgGUID: UlLqCo9vS6aVZy4swj0BzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7493741"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7493741"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:19:37 -0800
X-CSE-ConnectionGUID: GdYZuYkQQVeOB73GQ/PXNQ==
X-CSE-MsgGUID: Ob4D5dkwQ96ShAzySInp0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20693784"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:19:37 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:19:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:19:36 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.26) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:19:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ntf6FQ9yv+VVOYGSuKriC14mFAvbMvppsh6clWOEF/S/yegHGq2SeD8Qgb0LVkp0N+gi2P+uqBdP5GEblvmfdMZOjQ7gqyRv7n/ebhhVXZnNuzv6LN3JqYwp6vWOKWCdsY5xRh432bEFgikaeYn4zrniDVJFLvSFFE1hx4VfwA4YIRH6BgwZxQJoZMnWHuItpnUVF7rJUaJPraw/QpkXuJyx8YVREyM9xP36Mqac7Zv2YmwKRjfxCaC/LAlOmRFeT2tnCR9PzI/ZJSO6x9ct7iH3qtnptn+HT1vyEZwoi8G5MZpU8hMroaczMBssrafp2PoAqqZIlRRcT/f0hd5sgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JJaEUKDHkB3HMn/vg8/U77eplZ5pIlZnTCvCCfv3zLo=;
 b=bj8Uek/vMzCCW+0vqAKSl6TH+hnPQtKQreIhGbTnjsHXxoICZydY9SPZAjmqwfVahQtU0CXnldnonF1CKWDqIWW1GEXXsuJNhSW3J5EpCokXgfKJa5JhXyqexnlvqBusE+jymgxFKglbiyFn8RJYJ3/sd2Ga1xNBQ1CcIyMcI1NNrxuIw+Y+bPmWee0I6xkm/A0y61WHl00uqS1yhUo6DEG+zjz7U3IWf3biyWepxFPDzdxhs3a74r1RM8MVyyqRbhmMh8HlkNRlzTHzlbDpxOuK1pxBJWztWcY61Zlr2sIcav/SZEJetqHu8NvYqYGjB1emZOeOe2KyzJ40nxF01A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by PH8PR11MB6684.namprd11.prod.outlook.com
 (2603:10b6:510:1c7::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 06:19:32 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:19:31 +0000
Message-ID: <203aafb5-069f-4e15-bb57-18e623078d02@intel.com>
Date: Tue, 29 Dec 2026 11:49:24 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 06/16] drm/i915/audio: Reset the Hblank Early fields on
 each enable
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-7-chaitanya.kumar.borah@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214093829.2227331-7-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0059.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ac::19) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|PH8PR11MB6684:EE_
X-MS-Office365-Filtering-Correlation-Id: b40ce871-005f-42a3-b422-08df6573b36b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: reTkFLv5DukXdq87szx1p/CCafCR7wawi/xmSEcel18bxuD43Dm1sOtRqRFcMQf8FcdqWc8zvFsqan0yEp47cyN0Zbzc25GSu8Mr6ea0KE75VsKK7hzESCdqVXkDVrCOjpy0cuCsPgjDKX/dvuANntvDaEuy67ECWXdmPbKCOKoIAZtgXbNv0y6FQ6Vn1m+Bm4fQfQad6pjcfqJUGRqyxERHCmB2wJYHAT8dCX39oao0lAkkLpetufDt2kI2xI4UgJofVB7iu6sGcajVh00a9d3PEdz3Et58Gil0IwuZQPm5bxuRXzymsEnHoqUcj+iK/RI1btX9EV5GkGqkthWPi1GG1Yz8A3CozRiiZUwWpRlVvQOJy9hxD4zE4XYdwHgsHGPzbDXCG/sClAiK8rQKT7eE+mIVzFmwhjwbDKPxB0P8Vw88uN2t+QSLfqayVFPat9Yxll9J/6nsXfhc+fwDXTDv/3VEi0HuUkcHlHtN4gI6d+v5Vz34PstxFL+Kdbo9N8dM4xqw+Q0Bcm4wEZNIlKLsnXBKoM7mz3TyLzc+sE8VlfjCwz56U1tfIG2WtME1BAr0kSGquDrmDKgKMXq+Nz0+dZRttJ0wnRhcQxpnOH3bCj6xC4RkTRoTUgLdL+Ss6FzbvpDSd0CJ9q+BcrF8HkXhsVJIPsHcVx+Y4ceOuBg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ejNyMk1JUm1IZ3FSNStXR2RvSHVYNk5TdjZ5bWVNZHhjNGRvYUM5VmVrT2Jw?=
 =?utf-8?B?VkZCWHpQUVdjVUVKU2duVk1uME15ZWxYWjlUdHoxSFgxZzVad05PcnN5WTdU?=
 =?utf-8?B?ajQxVEJqNUNXZjVZTmJGM3l0ajR1NE9DQ0JHaFlZUTNBdzhjLzU2NTdSWWR4?=
 =?utf-8?B?eTM1bTI1SzlZTDBrb2NHOGx2UlBJUjJQOE5keEN3R2pqMldDdTdXRCtnWUtU?=
 =?utf-8?B?TmV2M3FISEZPNklPZzFnTEg2dFpZVTRqWTU0dXJHRUxLTjBNV25meklnQm01?=
 =?utf-8?B?bHdQTFpxT3ZsU3lIcWtpL3FTbU9QMGsxUVoxZnE4SVdIWXRZWndMSGVpcTdv?=
 =?utf-8?B?QkpXdUhZK2pwcmVjRFB0WlBua3hCK0xYdTg3OWhiTGtldmJXYjltNEFpelJh?=
 =?utf-8?B?NW1qaUJmK1BtczBFbTBuMWlJeUk0Nm9GeG5wK1o4NlRQbWJCVWRHZDBPb1Vn?=
 =?utf-8?B?cXVtREJXV1pWV256dXprdGo3U3FPUVpodzFFNVFjbFFBK09JOHNCQ3UrUjEy?=
 =?utf-8?B?TTdoWHVzZEt1Q2pKK0E1b3pZeUM1azZ5U2EwYWMvNFI5SVh3eGRSTkZtMy9q?=
 =?utf-8?B?QlpweTQxNURpZzVHYXI5dVltdzA0LzQ3ZDNXMUozZVlNYTJ2TzNMcC9VQkZY?=
 =?utf-8?B?YnRHVmJsK09FMC9zdTREVW9tclhpOTZIbTFEK3hMN3dBTkZQblgya0JhRmhQ?=
 =?utf-8?B?VWw3WkNjdUFyZmRvZ291akZyTzliQmJtRlpWbzRSNHd1N1hJaWpMc0hjQ29W?=
 =?utf-8?B?STN3Q2VCSXc1OGcrRVVMR005U01VZHdnT3p1anBzQVZTMy9KUnlQM3BNTFB0?=
 =?utf-8?B?cmdldVFXS3F3M1V3QTd4cG1jNE9hWmQ1ckNXTTFNbElkOHkvWWUzTkdWdWFI?=
 =?utf-8?B?N3JjdGZXcW5UVmlMOU0wQVJLdWt6QjkzVGE5UEJiT3VlSUcxd0dMeHZhMkYz?=
 =?utf-8?B?RC9mSzJhUEtsKzk4NktlWERrU1kwZkFnUkkrQk9HSys0Z3NuSXRmemJ4WW9U?=
 =?utf-8?B?UWdIU3ZmRGtGcjk5bzEzcmZLK2RWT1RPQ0pWYVZ2bGFuUDBrR2pwTTlrMnJl?=
 =?utf-8?B?Nk1TYk5KSnlnSWpyTUN3cVY5MzJKekFBb3F0S1NnaUtPcU5HNzlPVSsydlhS?=
 =?utf-8?B?dkdZZ0JDR1phdGRtam16QkRaMzYzNVhPV2QvM3M5ZnBhd1kraUVkQjVqdzQr?=
 =?utf-8?B?YkMra3JaMHF5WW8waXVMOVNpUzUvcVRyMGpYNDAvdGJBVWtwcWdIbVFVZG5Y?=
 =?utf-8?B?K2xGTUh4b2QrcGNkbW1VNzdvaXhqYVM2QkVKbmRFK1Y3Qko3UmtuZExOSWFv?=
 =?utf-8?B?amM2OWRWV0poMXRJN2FzcUx6bkRjdmtiRTBud1pIelQ3cEl4UjNvdkNvdnBZ?=
 =?utf-8?B?WFc5MU85NXUwakJmcllacGFWMHNkYnlZQlBBYnhGK1BlbUltZUMwcGx3T2tX?=
 =?utf-8?B?NHVMbmJ2OEUxZFJpdm8wZ1dUVVdlU2w4U0x3akJyN2toRGN1SXBWM0gweThB?=
 =?utf-8?B?QTVNNU0xbjNzREJaS1pSdU1Bek1mKzJuTDcyWnBDRmZVd0duUFNmSktodERV?=
 =?utf-8?B?ZG8xbE5nVmVKNUtzZzVKR2NSSlFNS0xSQzg1T051a0xOZDR3WE5SbURlSWlq?=
 =?utf-8?B?dXR3cEdkdUgxakVLR2JObGRBOXBreEoxQkR2Ti9ZeEh5YmRTZE13RXg5UDJP?=
 =?utf-8?B?eEkyTStiL25IM3g2MDV6OE5OYTIyU3VNb0drZ09FbkRVSENCWDdpZGM3QUV5?=
 =?utf-8?B?VmJUcjVoNFhVZTRBcjNZeVRpb2JkbmtxckliR1FtS25jd05oK3prMGZobThl?=
 =?utf-8?B?Skw3MWFwYTlDMWxqU3J1QkZaMHdFWHpDMnBSWFVrSXJmVFdOa21EQ243eVlR?=
 =?utf-8?B?b3owaWFTdXMwd0M4Y0dXbXd5cW5Sdno4eGRsWlQ5TUxJay9XMXNWK29OS3lW?=
 =?utf-8?B?YU4wd1k3SUpnbXJWalhnbHh5VlhHRE9OMFhjMTNDRVg3TStJUGRvalRzb05S?=
 =?utf-8?B?WWFESVFta3B3UDlKdWhLUm04a0V2Nzh0UUdEeWtsT1gvT0pydGhOWFFGRU9r?=
 =?utf-8?B?dUJRTUMyQ2dIakQyYnR3dDVkczFDUjZRQ1gyazhwNjhtMmI5R3BHYm9qSTkz?=
 =?utf-8?B?M0lDdnREK3ZGNzFHK0xKRStGNElRZWV2Y0plQVZtRDA1NWJNYXBvSzJ5dlZk?=
 =?utf-8?B?WHU0TzlTR2gxRFJtOXhWdUhMWFNGd2VFT2k4Uyt6YmRMVGUxVEJJSkc1QTZ2?=
 =?utf-8?B?b3h3UzN3L1lJMUEvVG9RNThFaDduKzJMSUkvM0xBZTU0bUpEdU9uVEN0aGZY?=
 =?utf-8?B?SDR5eGtUQjY1L3RSeGNXK3dmWGNzUlJZcXZjeWNITTd3aUxGaWFzMUtjSWZn?=
 =?utf-8?Q?lPNycISTZFD9acBM=3D?=
X-Exchange-RoutingPolicyChecked: HfQu3Up/F/EuE1bGHJcSTVAP7Mmv0DDLda0PZX+Ry4pGRmDlq0io8p2jlwfj5DYpjB12Iz+7qOgohLBx+mUsDH8rhsPGMoJBKh9RQ4u1bruVIuOmMazRS7MS9X6Urm250kjHVKZ3eMwrRwMFJ3MyDlFUjOfRnrP6nekUoiiGm8PoPDR3fGzVbO4ius4L2STmB0nxrgViep8/CfxjV/28RGTPqOg1eN6SN2RvCFnMluOFDezRnm1emNRu6jPo3wDo0T/0/pX/X7ekFi6Bf85Ih9kYABSpQjmaBDo28VO2/yJsU8ijpt6sksHa2FxU3F7qZ/vm4lgxktr6mDYihSFzYg==
X-MS-Exchange-CrossTenant-Network-Message-Id: b40ce871-005f-42a3-b422-08df6573b36b
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:19:31.8507 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aHi65Aodx5f1sqMTLO50XfHtfxt2Sfd6Vp+seoM4jU0HDH/SK3mSwLX963MUVrdRBYvs2ihJVOYMrSWr/+3H5HSVF2Hv3OT8Ifm1j4xJwRA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6684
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 3:08 PM, Chaitanya Kumar Borah wrote:
> AUD_CONFIG_BE is read-modify-written, and the Hblank Early start
> count and the samples per line fields are cleared only in the 4k DSC
> branch. A modeset on the same transcoder that doesn't take that branch
> keeps the values programmed by an earlier one, for example the 128
> tcclk start count of a 4k DSC mode.
>
> Clear the two fields on every enable, so that a modeset which doesn't
> program them doesn't inherit the values of an earlier one. A cleared
> start count is 8 tcclks and a cleared samples per line is all the
> samples in the buffer.
>
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

Fixes tag as suggested by Sashiko makes sense. I dont think we need to 
port this to stable kernels though, as no issue or bug is reported.


> ---
>   drivers/gpu/drm/i915/display/intel_audio.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm/i915/display/intel_audio.c
> index e656f7cfd49e..152198977463 100644
> --- a/drivers/gpu/drm/i915/display/intel_audio.c
> +++ b/drivers/gpu/drm/i915/display/intel_audio.c
> @@ -519,6 +519,10 @@ static void enable_audio_hblank_early(struct intel_encoder *encoder,
>   
>   	val = intel_de_read(display, AUD_CONFIG_BE);
>   
> +	/* Don't inherit the Hblank Early values of a previous modeset */
> +	val &= ~(HBLANK_START_COUNT_MASK(cpu_transcoder) |

hmm... this resets the value to 0 that corresponds to 8 pixels/symbols, 
but the default value as mentioned in HW is 32 pixels i.e. 010b.

Should this be reset to 010b instead?


Regards,

Ankit


> +		 NUMBER_SAMPLES_PER_LINE_MASK(cpu_transcoder));
> +
>   	if (DISPLAY_VER(display) == 11)
>   		val |= HBLANK_EARLY_ENABLE_ICL(cpu_transcoder);
>   	else if (DISPLAY_VER(display) >= 12)
> @@ -528,7 +532,6 @@ static void enable_audio_hblank_early(struct intel_encoder *encoder,
>   	    crtc_state->hw.adjusted_mode.hdisplay >= 3840 &&
>   	    crtc_state->hw.adjusted_mode.vdisplay >= 2160) {
>   		/* Get hblank early enable value required */
> -		val &= ~HBLANK_START_COUNT_MASK(cpu_transcoder);
>   		hblank_early_prog = calc_hblank_early_prog(encoder, crtc_state);
>   		if (hblank_early_prog < 32)
>   			val |= HBLANK_START_COUNT(cpu_transcoder, HBLANK_START_COUNT_32);
> @@ -540,7 +543,6 @@ static void enable_audio_hblank_early(struct intel_encoder *encoder,
>   			val |= HBLANK_START_COUNT(cpu_transcoder, HBLANK_START_COUNT_128);
>   
>   		/* Get samples room value required */
> -		val &= ~NUMBER_SAMPLES_PER_LINE_MASK(cpu_transcoder);
>   		samples_room = calc_samples_room(crtc_state);
>   		if (samples_room < 3)
>   			val |= NUMBER_SAMPLES_PER_LINE(cpu_transcoder, samples_room);
