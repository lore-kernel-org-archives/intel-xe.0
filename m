Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A00E606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 23:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eNoWRxVZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B49610E6FB;
	Thu,  3 Dec 2026 23:19:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00FFD10E6FB
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 23:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796339945; x=1827875945;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=wA2WE6E2kjV5S1lKIDnqPfUETf6AwiuFV3ZNgcXp4+I=;
 b=eNoWRxVZPwFT8CtI3PmM+NxB1InHWmBiUXKQsjQEnON3yK+dCevhsMVv
 h/LfkZnCCdllIHvDCN1g0AQakHnq/hekq66lfPQB8DwysqYpV9u9nYPf2
 XpwdqO2vgi5Z2yqVTpdu4vhsx7wplTS2LrVW1KM53Hc/qGqSyMFSMWrwT
 QoJGjnXERuQlV42Ikv9YzuqyF8a4vt8CedxPo51INBkMXTdv3ce+3+T36
 HW8JfYuge/IAMnG+3C9jro7/GYIBOmZ+6L6j/mJZE8eINe2SkqmCRlWr3
 l539d6M0CMhB58DCc0oOurTtcwZX6FkQU11EKsA1iWKUndCIdlJWQCrYj w==;
X-CSE-ConnectionGUID: h8rxG2eXQTG51tOEQOj7Fw==
X-CSE-MsgGUID: hL0NzD1QQEyPm8tzLAUHPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5420021"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5420021"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:19:05 -0800
X-CSE-ConnectionGUID: YpwX0+Y/RxKDKur7rjfZCw==
X-CSE-MsgGUID: kZ+vjURvQ4uorHj23MKzPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13767287"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:19:04 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:19:04 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 15:19:04 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.58) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:19:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QWq8VGJr/0vy3w00TS6dZB/dJyee/Vt0RmwPB50ZFvpvSLjovxI8PXgohKMIaHHRckaHkIW1/0CFT5BPUkPXE79xBC5yzgc4EcekYrFEol5zqNJAfg5K8H50WrOOZ82Ndk5OT4XOUeFrc9ZBcApj70aZ8djg7/7LXbMlPz/YRy/lUmQQiydDS/E1KeFrTslAkdXTao+TZMnHNezjpbXPmnI9lDX2GvmXUObpZ0SoRCY7PXgjDdY+IjhmflN/227MuJAQghjImpwG1UNshJx5I4jjjfZhes+Il5RqIr3zw7w8IzKQBpvr8TPE3/lyH7A4mooNI7VyX7JzQBL0bSuV8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wA2WE6E2kjV5S1lKIDnqPfUETf6AwiuFV3ZNgcXp4+I=;
 b=UfK+HECUn6aBQbh4gZXmZrCai2j+ApeFFGBGHkJ1BBrmKit1Crr6vC1TQhGgsVRoWIqTj0Zor8JHlvWHGLDLZX12WLdlSzg8uecu+/BzhOOZRuVNMaVnY+52PM8APtqWDHLzUsGHWOAcvW4tb1IhdRTqeoXW5z6+/DShF4O8xUBKIiA5m1KoqQVqEI8LLWhiNtD4TcR7IWTeQ9HCGkXD249FTYRoVE0pV02FPy1OC1ltUCgG24a9r0MiO9u7KCy6qgU0fctoZSyRlgkvkjYABZaW/CULr44ua0N6ecN6Z1SBDbaFrc67+Xg/fuOYnt+4KJ0M6frwg3iHEfBc9MkkwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ0PR11MB5117.namprd11.prod.outlook.com (2603:10b6:a03:2d0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 23:18:54 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 23:18:54 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matt
 Atwood" <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Varun Gupta <varun.gupta@intel.com>
Subject: [PATCH v3 1/5] drm/xe/vf: Don't use multi-queue if it is disabled in
 GuC
Date: Fri,  4 Dec 2026 00:18:31 +0100
Message-Id: <20261203231835.437637-2-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203231835.437637-1-piotr.piorkowski@intel.com>
References: <20261203231835.437637-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1P191CA0012.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:800:1ba::15) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ0PR11MB5117:EE_
X-MS-Office365-Filtering-Correlation-Id: d196b122-45da-45c5-646b-08df5193cc4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: D1cDDAgFeItE2nAtZ/+4FdwZJ2yUa0mcGTJwWq330MR+KIKgGu8ptOSsgx0xcpX6lW3A6/CRAAzX5EZmKIc0NRLWuBLs8P+T8n2VjeghrvFwwKUCovUjwJbJKbX7ttXjfYk36hpPwIcCL+2n8SnHBjV/8UkJRGw8FZsMarhK5StxgN6yjeW4fO9h61oWduR7XybE5MzL4J85N25zLMJAAyzBoFwVkig84A2PEv6ATwBEEAvMs3WsyJ/expniYjWoDamGdFsvajWToaEWBom0zTDtiv+5IoXCNNVqMU4unt3ljJFAiA2FIduKlwEOEWIFUazlyYOZQZ2hMTXCx8NOM1+x6I1PaxhojFyKaOTcoiX5nqWcDl9LlKw4C28HskQjH/zsmM4o6biWfilezpczhez0xutTRpyYgyCcrJ2p2OhqvGNjzqqfaVbJtud5sx7zsozEari9S8x2Et1TMeqql86iwmm9Gua9A3dfZ3H37q56/6NZi8NMjZEM6WCLbxZI0CHuiIALalYCQ/yx3Unun0zz+PBzf/Pxf8EGKScvQ8ww+N6bpx9R9o81+3O/8TmYzJu1yNeptXizmo5+PaTdTDLDjzZ+OEtDFhzqEfxvYIp1syu5+5pdGxsukF2jYqbFw6np7sxDnArr/6FCCtT7eTsGnm7FYz3qZb3bsU+ZkUk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a0YrY0tsQVE1eEdJT1VDcWdrWS9OWEoxUnJFZG1SazM5Nm9qNlZ3cEwwRStV?=
 =?utf-8?B?eGlpd3Y5WDExSC9nU1hYRTRhM2MxNysvL0ZXQ0tMcTh0elZ2V0lQbmF5R3M2?=
 =?utf-8?B?SCtRS3o3NE4xaktsblNmNDhkOGVpMnJCeWExeTZLL0hkajFCRUlXVFlsZWQ2?=
 =?utf-8?B?amJxLzNLdGw3VzYzeGNvV3JkbjRYOEJsVDlja2JXSTNwUjZMODVMWFhSSEFj?=
 =?utf-8?B?M2NFTlJSaHI1Tk9xZW4vV2I0bTU5c2cwTndtbzcvZFdJUXdvNUtiTDg1UlJa?=
 =?utf-8?B?UTl4YWUrdEJpN3Zvc0xtSk1vSlhUQmtuempFYk1wOWduL0FyR1lIeHFxQmpy?=
 =?utf-8?B?Snd4dnJHVHRvVDl5azdSZ21yTWk3WGpMQmREeUVkMnRVeU9QZ01sdGsyQzI1?=
 =?utf-8?B?aEh0eXlWUGlROVhJMVYzdFg5UEhnSUF6S1Q2OURFTmhpUFV2Z2RENzRIYndp?=
 =?utf-8?B?M1dlQkJZa21zV3orMzZmS3RGbHRJNnZwU0ZOSU4rdGgySG83aHE5NEhNaHZI?=
 =?utf-8?B?TGUrU05nWnNNcURTYmo2UWhkb0ZiMDFhbHZ6MXp0YW5HSHNKdzZvOFBSVWpZ?=
 =?utf-8?B?aFVLNFdXZ1VPWXZXcVVBR0h6REt5elppRU9qRUhMQTRLLzREd1JJZGl2cWNj?=
 =?utf-8?B?UnhHVm15aUJGM01GU0ZKUmVlZ0JOcCs0VFQvN2FjMlFBc3ZDQjlUS0twbm9O?=
 =?utf-8?B?dzhEY0FNRExBT2JjL1VPSHNUNEdqRndwMys1aWNpc09aYU1SUE11NFpEeTdR?=
 =?utf-8?B?QWVSTEpLMXR6Y3VIcXZsSlE3OTdCMGZwUUg1R1dCZ2hxeEczeGZDVWFST3FN?=
 =?utf-8?B?b3VCZFJxaG4yM3lNWVphVXFZd0VraGdvYmRnTURqRjFJRnMveTdCaUZTK1d6?=
 =?utf-8?B?dlUxSDB3azZqZmZURG0xUzV2UXAvb1FnYkJxREdIRzRsQ1BNdTEvN3NSTExT?=
 =?utf-8?B?Q1lkZkk4Z0I1cmVpajh3ckJFVVF3eDgrNEJRaXg1SHl2QkN0TU5RQjFVb1kz?=
 =?utf-8?B?U0FEN05pSVVLbXJWcUVpNnUzUXROd2grQWtBSG83R0VOZkIvWWRqODdzdlNF?=
 =?utf-8?B?NUtsdzIyTFZOampvbXphS29Bb0tQbzhybWRtM1lNeXYwdkc3NkFWVmJHODhx?=
 =?utf-8?B?QWZNM1ZPbCs4cWtCS0tOaHlZNXY4RmV6bXFrSDlwaEhPa0diSUFIWXMvcytt?=
 =?utf-8?B?YUhYMlVOUFB5SFZHMk5YdEM3amg0WWtiZWZMQVpjTnkxcDNNQ0ZRMTZSMGpn?=
 =?utf-8?B?M1FBVHo2djIvWVZnT3NzZDNERHk0YWg1ZGs4bUNZdUE2ejlzbDBJY3k5K2NF?=
 =?utf-8?B?Mmw5WWgvMXc3clR0dUE2bHY2NEQ3WTFtbzkrUm5sYXVEcnI4a1MxVW9PbjRZ?=
 =?utf-8?B?K204TVVtWmh5ZmN5Q3lXbDZIOGpyVFEwNkJ5VldOQk14c1RoTEFSd2dRZTdE?=
 =?utf-8?B?YWx6TFdGelZST0pjL1hranNCZWt0S04vWTNuQituMXIraUZkZE5FeVNGTkdu?=
 =?utf-8?B?L2N4YnJLY3NsQUJDMGdJMkQrVUFONXJmSXBQVmo1a2doVUNLeTIxcXZCNmpj?=
 =?utf-8?B?MGcwUmhubXdiamVDSkpSUkZGb3AxbG14NGRIYTI1L2c2SmJkL3U5UXN1S09K?=
 =?utf-8?B?TzVUejVUK1Z6NjZ2YzJpK3lvSWpZb3hKbTg4TklDcnJlZVNSMkJVekhqT0RP?=
 =?utf-8?B?UVFleWJSRVUxbkxhZXpoTzBCOFpUZFJCaWhkbkRXR2NCNkM5RGRBZlkxOEJI?=
 =?utf-8?B?ck1BSkxaTmUybFcvM2I4WjF6NG5DMU5TYkdIeHM0Q3o5ckFPR0lkZVFZRDdy?=
 =?utf-8?B?bmIyWTBZRy9Mejc5TWo1cjREMnc3RHBPYUQ1dEIzQ2lQREZFa01KOGVsbUdF?=
 =?utf-8?B?TmtmWU5RS3BBY0Jqd2lDLzQ2ZGdkZGs3L3ZqSDlWWEUrenl0ZDk1ekNuMWFY?=
 =?utf-8?B?NFpRUTNiWHpNODlRenVRdEVsUnJvdW1pbGJITmUxWWhvWlMxSzVJNnFXVXg2?=
 =?utf-8?B?Ymo5VXA1VDNHR1gvYjdMUlpRbkxsYTZWTkhUWmc3bFJmVFh1ZzF3K0hGalNT?=
 =?utf-8?B?OG4rUC9LcmdFQ0RZb1JHVTZkREdmN3d2Qk4vcjljN0NvRUpPeldOQlhOTVI5?=
 =?utf-8?B?Rms5VndiejJrejlXcEFsMFZWV1RaWkJCWU91V2VZNGJyeTZUcnRITFpnVkJS?=
 =?utf-8?B?NnJ5aHB4MTlVOVV2SzJ2encrZS9wam5XKy9MMFZtalF1ZmtiT25KQjh1VWNt?=
 =?utf-8?B?K0x4VERtS1lKaG40dWNjZ0VzUkFMNHhEOER2dmE3Tlo2YitPYVlHZHN3KzdW?=
 =?utf-8?B?aStIMDYzWE1jeFV2ZnRrNEt4SG5pd0VHWmFhQjAyeDVvNFoxSkdzdzZhdnJh?=
 =?utf-8?Q?Pp+otwrj4azf42zI=3D?=
X-Exchange-RoutingPolicyChecked: mXWfoljEaQmAGVku2tBr+9stP5O15o/+Y1cXK1NpLBchGeJHh+mbTF3vDx9vSzYyuQY1GL42Xoma8gqYDE8wQFX8TVtBNjolfTice0+EEqkB+BKQpH0c0eaAQBoisSV8dZOVc+Z8Gy/G3D17pw+U8dUTHu0UyTifHgvqHZsVFfVITBnBA/u0Zxqyub3D5KapeTC2TGO+p0oM4I37Ny7UaAFaGnJF6iAH/8UB/RnWIp4q/c6g47qDd4+MTB1lZtrSgAnZPfsgII4VcX2tgvsHkTXELXLjW77Y9U+yZ+e2UsT4BqSi3gzJ4+8VNnRsrsB8rBK+Or4wBuMrPGSpYiFOKg==
X-MS-Exchange-CrossTenant-Network-Message-Id: d196b122-45da-45c5-646b-08df5193cc4c
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 23:18:54.0873 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZmtDPKDyoEVCYxS8vgtH1lAMBuNxwHoHXlyk6jbuEqeciNp9H5m3uJINvUgca1WLEonXsd9qP1jSSwccI6/3vSFCUtKXtx4vKzGYhvcAdJA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5117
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Multi-queue can be disabled via configfs on the PF, which also disables
it in the GuC shared with the VFs. A VF only knows its own configfs
setting, so it may still try to use multi-queue.

Query GUC_FEATURE_KLV_DISABLE_MULTI_QUEUE from the GuC at VF probe and
clear the multi-queue engine class mask if multi-queue is disabled. If
the GuC can't report it, keep multi-queue enabled as before.

Add xe_gt_disable_multi_queue() for that and use it also when
multi-queue is disabled via configfs.

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Cc: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_gt.h          | 10 ++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 38 +++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h |  1 +
 drivers/gpu/drm/xe/xe_guc.c         |  2 ++
 drivers/gpu/drm/xe/xe_pci.c         |  2 +-
 5 files changed, 52 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_gt.h b/drivers/gpu/drm/xe/xe_gt.h
index 1c701dd98edc3..d4784e49420f3 100644
--- a/drivers/gpu/drm/xe/xe_gt.h
+++ b/drivers/gpu/drm/xe/xe_gt.h
@@ -176,4 +176,14 @@ static inline bool xe_gt_has_multi_queue(const struct xe_gt *gt)
 	return gt && gt->info.multi_queue_engine_class_mask;
 }
 
+/**
+ * xe_gt_disable_multi_queue() - Disable multi-queue on all engine classes.
+ *
+ * @gt: the GT object
+ */
+static inline void xe_gt_disable_multi_queue(struct xe_gt *gt)
+{
+	gt->info.multi_queue_engine_class_mask = 0;
+}
+
 #endif
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index 60f1b29358f93..6cad30e4a892b 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -19,6 +19,7 @@
 #include "xe_assert.h"
 #include "xe_device.h"
 #include "xe_ggtt.h"
+#include "xe_gt.h"
 #include "xe_gt_sriov_printk.h"
 #include "xe_gt_sriov_vf.h"
 #include "xe_gt_sriov_vf_types.h"
@@ -728,6 +729,43 @@ int xe_gt_sriov_vf_query_config(struct xe_gt *gt)
 	return 0;
 }
 
+/**
+ * xe_gt_sriov_vf_check_multi_queue() - Check if multi-queue is enabled in GuC.
+ * @gt: the &xe_gt
+ *
+ * The GuC is shared with the PF, which may have disabled multi-queue in it.
+ * Query the GuC and don't use multi-queue on the VF if it is disabled there.
+ * If the GuC can't report it, assume multi-queue is enabled.
+ *
+ * This function is for VF use only.
+ */
+void xe_gt_sriov_vf_check_multi_queue(struct xe_gt *gt)
+{
+	u32 disabled;
+	int err;
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+
+	if (!xe_gt_has_multi_queue(gt))
+		return;
+
+	err = guc_action_query_single_klv32(&gt->uc.guc,
+					    GUC_FEATURE_KLV_DISABLE_MULTI_QUEUE,
+					    &disabled);
+	if (err) {
+		xe_gt_sriov_dbg(gt, "Failed to query multi-queue status (%pe), assuming enabled\n",
+				ERR_PTR(err));
+		return;
+	}
+
+	xe_gt_sriov_dbg(gt, "multi-queue %s\n", str_enabled_disabled(!disabled));
+
+	if (disabled) {
+		xe_gt_sriov_info(gt, "Multi-queue disabled by the PF\n");
+		xe_gt_disable_multi_queue(gt);
+	}
+}
+
 /**
  * xe_gt_sriov_vf_sched_groups_enabled() - Check if PF has enabled multiple
  * scheduler groups
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
index d171a8242a342..89226420884a7 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
@@ -19,6 +19,7 @@ void xe_gt_sriov_vf_guc_versions(struct xe_gt *gt,
 				 struct xe_uc_fw_version *wanted,
 				 struct xe_uc_fw_version *found);
 int xe_gt_sriov_vf_query_config(struct xe_gt *gt);
+void xe_gt_sriov_vf_check_multi_queue(struct xe_gt *gt);
 int xe_gt_sriov_vf_connect(struct xe_gt *gt);
 int xe_gt_sriov_vf_query_runtime(struct xe_gt *gt);
 void xe_gt_sriov_vf_migrated_event_handler(struct xe_gt *gt);
diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
index 00df83460022d..2201038774138 100644
--- a/drivers/gpu/drm/xe/xe_guc.c
+++ b/drivers/gpu/drm/xe/xe_guc.c
@@ -763,6 +763,8 @@ static int vf_guc_init_noalloc(struct xe_guc *guc)
 	if (err)
 		return err;
 
+	xe_gt_sriov_vf_check_multi_queue(gt);
+
 	return 0;
 }
 
diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 0c6bc82d917ba..b319abf7009eb 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -932,7 +932,7 @@ static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
 	gt->info.multi_queue_engine_class_mask = graphics_desc->multi_queue_engine_class_mask;
 	if (!xe_configfs_get_enable_multi_queue(to_pci_dev(xe->drm.dev))) {
 		xe_gt_info(gt, "Multi-queue disabled via configfs\n");
-		gt->info.multi_queue_engine_class_mask = 0;
+		xe_gt_disable_multi_queue(gt);
 	}
 	gt->info.engine_mask = graphics_desc->hw_engine_mask;
 	gt->info.num_geometry_xecore_fuse_regs = graphics_desc->num_geometry_xecore_fuse_regs;
-- 
2.34.1

