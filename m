Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CC5606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ckhcM61g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E6A910F1E7;
	Mon,  7 Dec 2026 10:47:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D98B10E572
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796640422; x=1828176422;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=zCDZ2Up132JIZ2u1/hQu94M5E91gzSHy4QfxlXOurh4=;
 b=ckhcM61gRqafaT5WreBMDnBCf2eSFtNtCrpHzRFVFprIL+ATx/orHeY7
 hkh7FmrqknQa6YthyH4H8rhnQXKca73AC1tYV9Wb/Pqsw8dcKsPgjCZU8
 J8Ird3EMp3j/lz2GLTN2Iv+u9gO0XUqcebwV94FD2//7TLXEEt6twyfVs
 B1ScBwevKKHH9/nvcwfP5EbSdcoDe3sm3jJ5Insbxs/PROwh/EDc0b/wv
 rTwcKSZ+7llKP2niyNiEnseRUSSe0Npt39HQnIQfadS8z97371JpBUuVx
 DabwbTEJAoBua+qbWXK+hbKuN7fkyFBOwtRLqb0SqVGmIz/C/2zDd2NLF A==;
X-CSE-ConnectionGUID: mMo+8LClRdKn3e8YAFOXpg==
X-CSE-MsgGUID: xv/mmWsnRp6CxIf/2ZcC0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5649175"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5649175"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:46:56 -0800
X-CSE-ConnectionGUID: d8erwpwwT6SnXJblykMo9g==
X-CSE-MsgGUID: QYZtaZPrTjeuDr5CkAolfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="6137936"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:46:56 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:46:55 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:46:55 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.50) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:46:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ot6x+pTxFCvN04MS5UJKfY4iVuxevr4EMkYT0R9Z6dF+UudWA3yuPn+XlfJ7G3Byx0Uucqu+Xot3UKjEP1z3AxvdYy3DF/p98balnDQX9Q5/X0xoL+Xeu1HNFMVqmnkghyPCq8OsepwtzoIQX0fhXk1Jp3qPViF7Kdu02p46sfPKUfgV9COjg1S215HBD6s5xxvnLOvkKuFL5Ma0wK6g08TqNGSpvbUtx8R2fJo6tWhice6TCp96eLbOFVCncJFIeym6YLu2RwGAdaIuhP4tbbmporuaRjrDly14nvpbko6Y33coW9LwV/H7PHYxcjSDdjv2BqsSBE1/OIOXkKrGrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zCDZ2Up132JIZ2u1/hQu94M5E91gzSHy4QfxlXOurh4=;
 b=M1ZS3OtJ8h8Wkm3wsvodblX4LnUbFS3hRmZ9J71h1p6UF2ZacFsh0dDctCWX9Mg8zDqNAl+XVm43SstCxiCKwPV7e7o6vNTtSZ2uGPkqp0mXUP9uE5LZiVuxmS8kTKcRq0qYzto2HXkaeatf161ycfpUCuAm6aFhnZBJ5Llmn0NfjfNM0QwONB2LQmo9EPpsVUcymmMTtNfQ3o94+n1DtTPKdvgJLA1LSaee0C1d699Zz9Cm0ifB8b+QzOB06v9XkWDL3bCHdK/tJu5uMcEc6NqQ3PMXoZwUUzcj+Nnum4N1x5FGl6+Kro5INAaY9uoGVP5r2ODXI/ZaD5gOMdBOEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV8PR11MB8698.namprd11.prod.outlook.com (2603:10b6:408:205::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:46:53 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:46:53 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v1 03/12] drm/xe/pf: Add new provisioning mode
Date: Mon,  7 Dec 2026 11:46:17 +0100
Message-Id: <20261207104626.649886-4-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207104626.649886-1-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::17) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV8PR11MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: d4128a6d-71ce-4327-1376-08df544f681a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|260925021911599003|260925021311599003|260925022911599003|261102123227099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: FFEZC6wt0cWJ3QY584fufqO6T5CI9C8YpySQ7A1MyZ2UGxeYPNcXcWvC/YNIpAaxzhpGjBlbj27J89uS/0Lz2Lwwu0HiRle81ckjo6sKRMIqshs62z91GTwBNVXm1uK+8XWHeoguwtfe/iPyZFz3+33WlG7sr+hbE/mRVQqzLEkyL4375VCyVDK63CZbGb9NzBjYdicOm5tW59q24fQywqScjrTUWXxPjR8+o8Ylk7rq4RbkB55nQDdBzYssFJj7VUsQZ8bUPcvq3/JZZjp8f/vk6qeWtJWoO8buAGFokt3wZroSia80nfKhaZAcuAt9mOwNJUNOQzqKJOzb/PqkB0QXrSRp+JX8bks7/GXbNAqb6Dy+mFt0kg3l3SHOSPj7fYje/engW91cr8CKr0m4s0guxZEWBORtMrYDOkUF1jsM8K0pnvlrrLyip3ldvzCZJtcdcNG7nVrTdH8YtDN5gcaaImLTGmTKP5K3qcSQ+j/F7JCmDzGpM32gfYd7+pB/CQ2g2LV4ghdZnfcc1eh58zPCx/uUyzz+HQ+kXaj9n9qWQH6k6kXQIsTq9T6pijJr2xSFuQlHmdHj4AREBurYlbbloCEGx1pmz5/4C2tkOfzCIEdwzOhA4xNuC0gT45yKKlkKiAgOT6SrhryMkAQ52THhVJnh2yRnMKP/+EZf3NE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261102123227099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NVRZR1BvL1pTVi9mWnJBVDBRemZVT2psT0hyNnBUQ0dBMFhFSjBSZk1XUmJy?=
 =?utf-8?B?a3lCMU5NNjU2c2Vtb0llTEo3SzVwNk9USUhnUjBoMDgyYTQrcjFodWgwcmhp?=
 =?utf-8?B?ekF2V0tlSG05K2J2SFo0QmNNSTV0WHJtemhUd09IbVp5RUF0WEg1ZmFTbkNv?=
 =?utf-8?B?Q2lOeDkxeTFvSGk0Z1VvZFpLUmlVbTNjL1EyTXduSU9vZmZuaVduUzZZd0Q0?=
 =?utf-8?B?VXp4TG5lUXllUUJ4WXFCVkkvVW1jSFdhM1RnS3VYbG5vZHE3dDJ2QVlQN2M1?=
 =?utf-8?B?YmNkeUErWTQzOExad1JQZEJxUk53RVV1UVRMcVVMMnVVY1Yyc2pwMHVsc3la?=
 =?utf-8?B?dE5JTHc1eHZaV0l6MFd2M3N5TkZtQzVDM0xUSXpsL2ZaRVF1cEQzeEV3VGNX?=
 =?utf-8?B?L2t1d0pnS24rdUR3S2NzaFB1dGtuMnhUYkltM2tyRDlUK2hYVGpBOE8vYmR5?=
 =?utf-8?B?dFJ5bGl6VjJKei9DTkhMVXFrYTRFbGF3bzRER2loZmlIcU9KNUdZWTIwQVpI?=
 =?utf-8?B?cDBwSVRTTnpoQnFkaTk5OFg4OW9sWGt4K0ZDMllETktkeUNvd1FrZnhaQ2dD?=
 =?utf-8?B?dUl3UVpKQi9LbE9NcE5PdGE4d3k3bjZRckRFYVdzWStVWHFnekpXMWpsaTJw?=
 =?utf-8?B?OWZjZzdhaUFyczBDNG5lVENJQ1FKYWpMaWRwbkpPanljMHlSU1c0TWNsVU54?=
 =?utf-8?B?REI5UWtrMm42T1NTc0xDNE10T1gwOHdTeEVoMlNUUGMvSFNib2QvYnJFeUpw?=
 =?utf-8?B?VGxaV3R3c3JQNzgwaU4vaktPd1R0N3NPYTROL3pZRDVpUnlIUW9zWWF2RGpv?=
 =?utf-8?B?RlVvakx0UDdEVTB4ZURkN3hIVzhHcVpYd3VQZDdpSThmVktqSkp0R296YVlu?=
 =?utf-8?B?NzJOaTFtdVNFbkdIK014SXIwc0F2MGFYWmdTelpBL1h5V2d1RG9EcnBoUitL?=
 =?utf-8?B?Z21kaWYySEg2YmVVUWI0RGZwb0ZYemFKZXdWRnhla1l3VzJ3dzM5aDRCTEpK?=
 =?utf-8?B?aXZGZ203cHZtS2E3ZEJOM01PdTYwbVpQWmtpdU1Ub3lpQmd0N3JKUVFNY3ha?=
 =?utf-8?B?VzFWdFRyQWw2d2JCODVIQ0hQb2ZPbGZmSGdYQ0k4bnowR3lISXNvS2ozc1I4?=
 =?utf-8?B?MVRsWXg0OWpCb3RTZWcwVExleTVLb3lwY2xXeTAycWtaYzVhUzRXNFFnZVdN?=
 =?utf-8?B?cEZkak5pS013OWV3cDMrWUU1NlZGRlR0aVBhZHVqK2dzTnluOGVZSzRaWGpX?=
 =?utf-8?B?ai90dGd4R01zQlAvMjkyWmZnYnN5TjVmRWdiYzlPYjBRaENueTVwdEhPV2g1?=
 =?utf-8?B?cWVrWVlaSmI3cEdrQTBxNXhPWEJ2eThiNTNjdStkMFpIVzJqWnlZM0U4OE1Y?=
 =?utf-8?B?UDRWQjdQV2NiUXc3SVpIb00yaDliTTF6RjFIN3pWUkI3RDd6L2dxdlB0cmtR?=
 =?utf-8?B?Y3FJOW9CREhndjUxc0dMSzJNQUorQ1FabjF5NUtoTnpwKzVSZi9vRGpxekFO?=
 =?utf-8?B?L2pzMlZvS05FUWFmNmZkMjVXaVpwYWN0V3JQWVNLTDVJVld2UHI0S1R6UXpw?=
 =?utf-8?B?MnVnbXl0RkovREg1dmFaTGkwaFFHSzh6MktzRWJ0eUVzODI5cHpycWFsS0s5?=
 =?utf-8?B?VWpPeVJIV3VJc1d0Y0xweDRncnI5alNRZUtYRU5yNHN6K095WXcwY3hXRkJ0?=
 =?utf-8?B?NS9ieUkvMVlRaFJ4dWJybHdtZFRRa2lnWjhjZ1RRTHVkQzNUNU1oUENpTGlD?=
 =?utf-8?B?N2RoMjh5djhhV2hsdUVYQmFtQ1BCWlAzZ0ZQNlAwSFpYbWo3OTFxUmVKcXBX?=
 =?utf-8?B?aVBqb3Rhd0xYcmNaYUlreCtzWGUyS091QkdEREdZendOZzF0QnVsMWJhZ1lT?=
 =?utf-8?B?VE1mdmtLZllYNE9uZkFKNi9ZR1RDanVsWWgxUk53N1VkMmpoTEgzOGgxNzdH?=
 =?utf-8?B?REs5S29GS2xUUFJqUk9XSzB1WlBzUS9sN1NlNTFkSmtxZ2Z3S0FaTCswMzQr?=
 =?utf-8?B?NGNvZFh5a2pYTW40Vk92WGRBUVRUMGxuQmVnME81d2pnbmVteFhtUUxLQkQ1?=
 =?utf-8?B?N2N2L0dEc0tMWnp3aXo3ckU1NTZuY0dHbkF2cVZEOFFXelgvY1Y1Rjl2OHcw?=
 =?utf-8?B?M3U3NW4vZXlUT3o3dDBqSWtqb1IwczN1MWNrS1JoaXpWNXBPbVp1K2hHMzhu?=
 =?utf-8?B?L0lKMWdvV2Y4NXB4dWRYejkweWhoaGdMalk4a1Y4TUlBTktrS0Q5R283ZWR3?=
 =?utf-8?B?NVBUcDNYS0ZwcS8rNXVySHd0TVB1TnZZcDZ0VWcrVGNibE4zKzN3QlE5aVhI?=
 =?utf-8?B?OVlaSFpOZTJoNzFZZHRYLzJZT1pIdVJ1NUg0SjAwUFNHNG9uTEtUMS9ZQjJ2?=
 =?utf-8?Q?OOgJp1W25Q6ofFNI=3D?=
X-Exchange-RoutingPolicyChecked: YlwsKCKJM0MOzWbi646m/ADRxzjaS4UaYJU9jfbxDhPrbqpzuX/YJFDRi5MiTBmarHkkUOS2gNOudTWP+cxBasMlgmk4Z6wRTrX48oaPia3G6Re/6nxxTNPrgUK2RDzMNJxOLR3jbJphfmg5OLUQ/5ZDs81CdMT49JGHmP+glbO5nT5uI7JbzZoM4/FKSq8n0fDiuUgXv1VC0OaLLHt2NHcYJ3EQswRMmSWFw4MH4pWHAmT3I4Nd2EJDYC6QNjTukZPDNG37whCmOjaxOlycac6SbJl3rsZX+M9EdbcuZNFru2a/QbEG0sX9xFddhSqVCYyeZL8QZXjvN1D3QGryTw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d4128a6d-71ce-4327-1376-08df544f681a
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:46:53.7060 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rtOB55r8bmBJ3zee9LQ5MhARZRA5ZXY/yhooUAR25r27wnxn5GYaA1g6ijtTxan/iv5VOOcO9eK/NhAvFrXTWvuQ4e8Q4/aiJ8LHlNnCZUE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8698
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

In addition to existing AUTO and CUSTOM modes, define PROFILE mode,
which will be used to indicate that VFs provisioning was based on
the data from the VGPU profile. In this mode, during VFs disabling,
VFs will be unprovisioned, same as in the AUTO mode.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c       | 15 ++++++++++++---
 drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h |  4 ++++
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 0ad1b51142f6b..1d03b2c89694c 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -21,6 +21,8 @@ static const char *mode_to_string(enum xe_sriov_provisioning_mode mode)
 		return "auto";
 	case XE_SRIOV_PROVISIONING_MODE_CUSTOM:
 		return "custom";
+	case XE_SRIOV_PROVISIONING_MODE_PROFILE:
+		return "profile";
 	default:
 		return "<invalid>";
 	}
@@ -33,6 +35,13 @@ static bool pf_auto_provisioning_mode(struct xe_device *xe)
 	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_AUTO;
 }
 
+static bool pf_custom_provisioning_mode(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+
+	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_CUSTOM;
+}
+
 static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
 {
 	struct xe_gt *gt;
@@ -106,7 +115,7 @@ int xe_sriov_pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs)
 
 	guard(mutex)(xe_sriov_pf_master_mutex(xe));
 
-	if (!pf_auto_provisioning_mode(xe))
+	if (pf_custom_provisioning_mode(xe))
 		return 0;
 
 	pf_unprovision_vfs(xe, num_vfs);
@@ -148,7 +157,7 @@ int xe_sriov_pf_reprovision_default(struct xe_device *xe)
 
 	guard(mutex)(xe_sriov_pf_master_mutex(xe));
 
-	if (!pf_auto_provisioning_mode(xe))
+	if (pf_custom_provisioning_mode(xe))
 		return 0;
 
 	return pf_reprovision_default(xe);
@@ -195,7 +204,7 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
  * @xe: the PF &xe_device
  * @mode: the new VFs provisioning mode
  *
- * When changing from AUTO to CUSTOM mode, any already allocated VFs resources
+ * When changing to CUSTOM mode, any already allocated VFs resources
  * will remain allocated and will not be released upon VFs disabling.
  *
  * When changing back to AUTO mode, if VFs are not enabled, already allocated
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
index a847b8a4c4da0..c8882474068bd 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision_types.h
@@ -18,10 +18,14 @@
  * @XE_SRIOV_PROVISIONING_MODE_CUSTOM: Explicit VFs provisioning using uABI interfaces.
  *                                     VFs resources remains allocated regardless if
  *                                     VFs are enabled or not.
+ * @XE_SRIOV_PROVISIONING_MODE_PROFILE: VFs provisioned using predefined VGPU profile.
+ *                                      All VFs resources will be released when disabling VFs
+ *                                      and the mode will change back to the auto mode.
  */
 enum xe_sriov_provisioning_mode {
 	XE_SRIOV_PROVISIONING_MODE_AUTO,
 	XE_SRIOV_PROVISIONING_MODE_CUSTOM,
+	XE_SRIOV_PROVISIONING_MODE_PROFILE,
 };
 static_assert(XE_SRIOV_PROVISIONING_MODE_AUTO == 0);
 
-- 
2.34.1

