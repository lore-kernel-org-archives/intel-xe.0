Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1D0606A32C
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 10:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hm/NL3yq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1869A10FD4E;
	Tue, 15 Dec 2026 10:30:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62C1110FD4E
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 10:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797330603; x=1828866603;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=29VwqqgDqeYHv8MED/IFugdIRSFcFD1iKbvasjtLMA4=;
 b=Hm/NL3yqmcVi42lcKPhLvDSCDCW8IhnDxMkIhOBAW5zAN50NWE4XRS6d
 K59aaxLuM+KCkohCMxLFcNBPns7uiD/UoyZerjk53JdG36iLNxDVrUKpm
 ZkCkenKUSm4pzFQJceD2OS0V5/7AbZdMPtzeiSMNY0ijG8vh3qTOShCI7
 N8CdxSie9SmBFxXhZAIKaqoodTFLYX9j2hZOnpHHuP87HjeO8B/bsgNoF
 Rte9i+fLRrU5DD+t7c1AxwwNECj7sU0A2yYj4wM8YY7uHa/ff3iSU89BO
 dtFsV8lf/zmsgkJAPtBC/KMTJ6VswjDsmSFNIl/9wLep3OPmIRCLy+nZv A==;
X-CSE-ConnectionGUID: QZhcn3ywTPKFyP8wXVUFIw==
X-CSE-MsgGUID: zSSO6UX/SciDdtOOOQ80PA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="139613"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="139613"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:30:03 -0800
X-CSE-ConnectionGUID: W9mTQMFlQK+AJuJtESn8hQ==
X-CSE-MsgGUID: +4+tsF5KQ4CPobS9YJqzBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="8503086"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:30:03 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:30:02 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:30:02 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.35) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:30:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UgyUtjNbrARQCTcYZdxwZMFZGB5+NZP6J3i8x15aGcxWRM4+1WgqYoD+zWhn4nRns4V5u3tnlZKIreaM4haRPKr1bsPp1h6eB2DXG0kqxMsBo9Xp5f6C4b/+SmTwfgq8toGyX3+2xiYTL4zGbqeKO6lMvSXvpL9Aw+rYf5yjpzbFs8v4+nEbhBt6ZL08ZRKt9dwygDO+lBinxCRyKifVCIemuGEH0k7ac5bpZBo4ofkxAOP2WvF2S56SxlE88eSi0FOGm0KlNPTAlapj3C7X28StSg9rux0SmCtXjMO6WWDW4O3RtwxMG7Wejzy4qk5QUNEbHFQtXrixRbGrJyOxAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9wF8JO2kvD6bOXfO8HGbaY+dKYAieElacfmo/Itibgs=;
 b=p64nvg/ZafOsjjsaWPd8SO0nKoKg16ZDBDFvAEb5PmozyJ5rX6MbRSInYzbsMZptIWPiuwmsvztFQYMxWo44/gxlebPMo5I4jeEtqflp2hr0LYSis7wQkfjEjvfui8dCrGFXhN9hSrL4Rdf7pqJUwNPTHE2yvoUHnmLMnJTQ0xC+LNYN4Re3E45XRIE1rFr0dcz77STD9/9Gj/L2c+M7R2CsLZCV8qZK4uZ58I0vlEHd1s1grWPjX6cnLhPMRHrbGwV8k0WGLxwCW/TqjeStCVwr/dhObvKAeLHA791/bscexlpF0ljVQG/cHUtuggIifVEOt+5mqz8/Bjcxynu4mQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by SA1PR11MB8393.namprd11.prod.outlook.com (2603:10b6:806:373::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 10:29:53 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:29:53 +0000
Message-ID: <3fcfccd4-2242-4906-8dab-3fa1248ac54b@intel.com>
Date: Tue, 15 Dec 2026 15:59:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe/ras: Improve error log messages
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
References: <20261215090625.2578950-2-mallesh.koujalagi@intel.com>
 <8124dc92-9fae-449c-84f2-57bd0a50e582@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <8124dc92-9fae-449c-84f2-57bd0a50e582@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN3PR01CA0090.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:9a::9) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|SA1PR11MB8393:EE_
X-MS-Office365-Filtering-Correlation-Id: 525021ce-b1e1-4e4c-660c-08df5a965b6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261026135527099003|261028144727099003|261022115727099003|261026121527099003|261022105027099003|261022113327099003|261022075727099003|261026140227099003|261021133027099003|261021121427099003|261021130227099003|261021135927099003|261021123027099003|261102123227099003|261009223027099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info: aOoXxFxj7/OJePbEd0R33Rk/ydSrkP08avLKWfPFeSPOuyuLobq8i/bGWhhelMhJGMDIaRnGXPPMNh+sDyB9c0kvvGcrT7gw0jvPW+ewj9j4YxRU1S4RoFggaqqfo0My4WWif7pU/rbup3bjhFVu5ErvbnUxaTYPl7H5DRZLrqAugOo7sw/mNmMEajXsoj/MwfgAANv4hYGf2sAHTYLTl+ePXkf9wjpocI9ztZh4fMIiOnWQPGoeRHSGH6Ptb8ayJC/ifg5l2rqhQBbaD5i9Li/GPAFxzGudv2FLaZEsBlO0Mu0DV3tvkPatMEfXFN0Vl7DVeqz/Y5JpXACdV3R+/IvWSVAkLJyYdH9q7CU03pfTg/SkBeZzSqR+O0YSyDy6ie1yJaHEeLmgjJjvXYd7mTzpnxUhcu2Ff/uZBB7tJAIsklexrB5ys+Nqjz33sm48kNE3S5kkBmX7JUpeany1xoxlJWJiytti7mgPhNfjcZ/Cr5yvRWYISwXZpBJgkYErezhFCUE4cA4LTlKD4/iUoCzYRE1dLFyf5FS9DO30Hv93qMMZ/gKkCRmnDwTpFYcpOIIhmoH2E/mu8BGMgf4KI5H1b97SMZo26yIMp5oJl+q7HOK2kTKMUwQxYQqHxxOWWp+ImlyERaHAnNaFoZMXCLLXercQ5KbEnCD6jjBie2w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261026135527099003)(261028144727099003)(261022115727099003)(261026121527099003)(261022105027099003)(261022113327099003)(261022075727099003)(261026140227099003)(261021133027099003)(261021121427099003)(261021130227099003)(261021135927099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026130827099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TjVBSjZSWnRNMmlVWjZGeTlrLzFzMkk5cUs4M0NHazZ1bU4wdllUYmdTYXdY?=
 =?utf-8?B?aGVIMFpXd05qdzZUQVUvYTVYbCsrQkxCTnBiV0ZrRDNzaWhLMit2dUU1VkU3?=
 =?utf-8?B?TVFKaG0xMDVJUSt6eVg4NTByT2UrY3M0K2dzMGJaUVkvRjQyTHdBRk9MOVJ5?=
 =?utf-8?B?SFc5dHlTS3VXUjgwNGprMWtKNVc2cjlBaFM1QmIrS2RiS0VucktzRHJoR3Q2?=
 =?utf-8?B?OU9NOXhoRDBGSjNvMElvQVJHUGtwWXlaZVpMZ20wcmFpdk9PQU9xU0poTGJC?=
 =?utf-8?B?aUdscTMvTTJhVmlBRGVpMXIvQ1VNcUJDTlJwZ1RtWkFmRjNQcmFleEVLbVZp?=
 =?utf-8?B?YnJPQitzdVZyOE0rVkFncEZrb0N6SEduTllWVTNQeFExVEM4NFZ3cjhrZDhY?=
 =?utf-8?B?LzdscXBzM0tnOS9DRHNiK1I3TkZrQU9jRy9HWTZ3TmVPOFJxWGtuNjExZ2ls?=
 =?utf-8?B?YVpMODlLeXYrNVBrUjNTeXZqMDZGOXIxY1QxZFp5UzVnOGE1bVk2aFNxMFdR?=
 =?utf-8?B?NldXVWJxakJLWnFMdFFFbU1ZUVdkSi9ibURzc0Y0cG95OWdZWTd3cmlJdXc1?=
 =?utf-8?B?M3NFamFNRDdadjVRUVpZc1ZXeE1kSE0xa0IxVEh6a3VEUExqSkhERGExV2Jq?=
 =?utf-8?B?T3k3ekkzM3laR3N5d0pSZmZyYkhLTzBFYlV5YUJwTGQvVlo1TWsrVngyV1FN?=
 =?utf-8?B?QjU4UktCeW0rM2xXcDNsd09vTDZlc0tGZ1RIbFFwNXR1QUlrbDBPTmIvRlB6?=
 =?utf-8?B?cDV4QksxN1hhNElpOHNGZnUxUU56NHR5UUh5ZmphanZEMmR6UHg4KzVvekl1?=
 =?utf-8?B?cGZMQ2xXMFh4dUNkcm83QzJvZmQrWUdWNlV2eGdCWlJaNE5ubzNId2VRYnUx?=
 =?utf-8?B?MjFyY0JsWU1nWXE0OVB2TEdhOVU4SWsrdGhOallOMWpuenU5UjVRMlVqS1Zz?=
 =?utf-8?B?c2pDNk9odXRRSDFxVExZTzBpNDZKbVFtYUZFd0pyWHJSUU5JbTZPSGc2cXVo?=
 =?utf-8?B?OGpCUUV2eFI1M3RxM0RDczhGVnFTRm1kZW5zNTBsZFNEckVhVFlCYTdPNmVh?=
 =?utf-8?B?L0k1TmRDd2FZUFd1Y285ek81RmZoeW1sNzRmVUpZWjJkZm44NUR4SDkwcjdM?=
 =?utf-8?B?Uk1XMVVRYXRNMmlGTGRTeGI1YjZ3Mk5abnRUMkRTQlhRa3FvWTJlaUVtczRp?=
 =?utf-8?B?cThIOXd5L1BxUFJjVWZnMU1OeHM1cml0SHZkc0NGWFRqZEVOdjU2VzJQTFBw?=
 =?utf-8?B?WENpT1VwQ2pGdmY1bVZYYmlXNlpvVjdESW9lay9GSlpOK09YUjZvQnYwREJG?=
 =?utf-8?B?WXZzNHQ3SndVWE9KbnVWQzdLaFRSem0zU3RvOCtveG05OG15TUpDOHo5aWVv?=
 =?utf-8?B?dTZqMlZFOXdXQjZKaU9wSEZJY1JSV05Zd1NhZ3JqUFFlL1pibjBSa3JsUVBG?=
 =?utf-8?B?aFRSNDB3TXdDc3p3eVRqZisyWEVxWDlxS2NSVURmY0xEelpQWlVkbDRWMGha?=
 =?utf-8?B?V1kwZmc2TW0zM1BCZWxkTkI5bktocjhBUGtoQ2ZYSGFod28xRmd3eU10SFc4?=
 =?utf-8?B?QnBESlYxdGswb1YxenhNZzdseVRlRHE1SW5nMytDMHlnVElWUE1qdkQ4ZHE5?=
 =?utf-8?B?aFJHOTlJKzlXai8yeEYxZ1hTeSt2a1c5YzUveWlGdGZieENBMHFOdklPVk5C?=
 =?utf-8?B?RmY5bUVmMjFZaG5RVEQ2UWdrSkJuUGk3ek5LWHU1OVppNmVpcGF4dzZhT3R2?=
 =?utf-8?B?MkJrQ0JLWG1hWWhVZEZZcEVnZDgvbndidEdSRlk2YmRtcjZSTzFYSzlSRXBq?=
 =?utf-8?B?ei92K0xkNDdLS3hwVlVEK0p4d0dtd25yVnJEL3R0UUVxNGQ3WVkzOVE0ejI4?=
 =?utf-8?B?akxLeXE5YUpidWdVSmlyUnVPMjR0bnZlbU9qOXdVNzIzRnorak1IZ0NIYlFC?=
 =?utf-8?B?YnQwbFZOV3NmeUNuWkVlNDVYdUZzc2FpNFMrdnhSc0pDYzkycGFnNjlhL1hE?=
 =?utf-8?B?bnk3amZFeVBPTUxuNlZPNmNucVpnNUg3K1IxS205L1JjcDVSTDY1U1ppUUxT?=
 =?utf-8?B?dnFoYzQ2UEFmQTVrM1U2WFJweFVaQWxraFloNG5MQ21XeS8rL2V6TnBkWFpB?=
 =?utf-8?B?SkJDRmh2V0NmcHVkNzA3cktQdXVHc1VUdmZNRUJIZWpkWkZIY2ZYRm9rTkFr?=
 =?utf-8?B?R2E5TC92R0RhNTJUSndOZDlOVUR1LzJ5QUl1WkJXRkEza2x3ejdVVkdYVW9x?=
 =?utf-8?B?Y1AwMWtTVmd4b2ZwSkxabEpuR0xzUFB6UmV4YzdkQjhrY1ZnMExtakxGMUkv?=
 =?utf-8?B?a21GTkRobllrNHQ2TG5wQk1peE1YTlRKVWl6Z0FaQzRZYU9mRkxITXp1UVlQ?=
 =?utf-8?Q?s96lElYUODLe8ALE=3D?=
X-Exchange-RoutingPolicyChecked: MltnAKdN1VNA7kIMusIQMyA6KRL9Q0hFIY/3YZ+MCcsLAEJCVtl5NIUjzYAALBlpusocHgONOB4WDBB1H02l9WzDyeyud00wCvYTBrgmFeOKQQRX/PsEYgh8fqyqK1/IZNOYFGxthLJ00GYIKnox+UGUKkx0PiWh+H1VuVvFwntwqo20SPZmcyfUpyJFKNxFRuHD1EAMSxXHUtNf+OzqnFEbo6KH0lLvCXba4fuUF581J5PhuvXp4BOlJ+pf0tf2AC2tV0B8bqNgPNxqrYvkYdGk6SxXy5ub+kTotZ9lZGWdG9wWsPAt5Epgodyg5DMsUPwpuzmfujnQGu4WK/+RlQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 525021ce-b1e1-4e4c-660c-08df5a965b6e
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:29:53.7331 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yoxgMn9PTIJmP7ecUnWyZgX3ktIQVzeQcZG5H5WiUmIn+fKa3kptLqd8WR/6cxWQt2FIomSP0zui7yLjy0zCVftGxlwWp6CTT0SpoHlwId8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8393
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 15-12-2026 02:48 pm, Tauro, Riana wrote:
>
> On 15-12-2026 14:36, Mallesh Koujalagi wrote:
>> Replace generic "Unknown error" messages with more useful error
>> information for SoC internal and device memory errors.
>>
>> Log the raw error value for SoC errors and the error category for
>> device memory errors to help with debugging.
>
>
> you can mention currently unknown is used for generic errors which
> don't need special handling which is misleading
>
>
hmm, I'm going to update in commit message as below:

     "Currently, "Unknown" is logged for generic SoC internal and
     device memory errors that do not require special handling, which is
     misleading.

     Remove "Unknown" from these messages and include the error category
     for device memory errors to help with debugging."

>>
>> No functional change.
>>
>
> Add fixes tag.
Ok
>
>>
>> Cc: Riana Tauro <riana.tauro@intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 4 ++--
>>   1 file changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index 4c0ac21a114a..b14fd223e3ba 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -664,7 +664,7 @@ static u8 handle_soc_internal_errors(struct 
>> xe_device *xe, struct xe_ras_error_a
>>       memcpy(&raw_source, source, sizeof(raw_source));
>>       xe_log_comp(xe, 
>> ras_sev_to_cper_sev(arr->counter.common.severity), SOC_INTERNAL,
>>               &arr->counter, sizeof(arr->counter),
>> -            "Unknown error detected: 0x%08x\n", raw_source);
>> +            "error detected: 0x%08x\n", raw_source);
>>       return XE_RAS_RECOVERY_ACTION_RESET;
>>   }
>>   @@ -720,7 +720,7 @@ static u8 handle_device_memory_errors(struct 
>> xe_device *xe, struct xe_ras_error_
>>           break;
>>       default:
>>           xe_log_comp(xe, cper_sev, DEVICE_MEMORY, &arr->counter, 
>> sizeof(arr->counter),
>> -                "Unknown error detected\n");
>> +                "error detected 0x%08x\n", info->category);
>
> Add ":" 
Sure!
> Riana
>
>>           return XE_RAS_RECOVERY_ACTION_RESET;
>>       }
