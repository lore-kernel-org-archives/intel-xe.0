Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BF5606A33E
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 03:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TAr1qXXq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CEC010E083;
	Thu,  3 Dec 2026 03:01:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8AB310E083
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 03:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796266867; x=1827802867;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=4Mp6x53XlyfvMoZE7J5K5l8BYoeavUbhsXqL51jDvqM=;
 b=TAr1qXXqz+USv/qMKHrVk64AAXBBlLeIX9KvDB1wp3xuqtBkeLzvXDeK
 LpA00Mg4pewxJDmizZ6r5qE4jDwRYJBzL3VhOYldgJVnM5YsAE4+sYJwY
 1DW/qeksiBytquzY4ChLvMfd1MsvAGSDSzgjUaqMuRJ5MeVK5XpGWBIPE
 tIr5kep0TFRdK42RHE2UdrvPyYm8R3qoKO3HySc3zSJMF9d3Mcvm23+1b
 w50DEeXAY7Dzwx818ZU6MdENd6m2xph8pJtXNmDnesr++c18UOOO+o7Dt
 NP3+KZk11a2QJfruBWws3GOBW6op2mOcaP4P5KOzQFc1NS5NiNFTBOYZ0 g==;
X-CSE-ConnectionGUID: 2CEBMAZtQQa+6EWf9yEgTA==
X-CSE-MsgGUID: vt9Rl3bNTYSrYf65eZ3QKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5125929"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5125929"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:01:07 -0800
X-CSE-ConnectionGUID: frNlj/eOSOC4XWiBTRBu6Q==
X-CSE-MsgGUID: xdpwZ2RVQwmhvm9pNRI5vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15433423"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:01:06 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:01:05 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:01:05 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.27) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:01:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k0X6JraqcTzUuqBBLjvi4KfjEp5sS/iQI6Un5J5jgJnIFbck6gbITcJ3rY5JX5NA6F7S6RbKZxWMXuY4Vq7QMkBOh8/J29l5YvkniGOECjoqj850Wgw8aOqNgqJ3rOx5wswTT6mx/HBKZhFU4NB5D1RWG9OBdxOzCKEcGy9pO7eUWVHJmAHv3Lj+5NUDWCWI8E8wclppHC9VXtPCNrcuTwS1+/smG4sOxOp9sr51RaX4LelDfbtmv4lfaIbCm1gYIGrqbIinOub4KLPhw+pSIK4D6mYQ8S/qZatcrR7NAQI3lWyfjmNMvmATrbaSZpVYpkqWyCVV+3rumNl+IipX3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Mp6x53XlyfvMoZE7J5K5l8BYoeavUbhsXqL51jDvqM=;
 b=jfCHVFiC8j3WVKI4ueD3+0PPGruqrvv5yF4xjC3CnSrTdJVB3CX+NCZPGtVPKZ27dlJN/QLXSubAZrzswCQchtMbxuOW6MqLHjP/uq0DxmkTz5amPBugzxLccOXvuCyGlk/nctOPYGMpK0ryxZNfFEnnNUgQAOfxLPWhoENIciYXSQMAy8o6FUpzurc5D2aEtm/tCLv95uaTo7hcYpeM63uka1+wybiYxayaH57H80wqTsEmxq5JFHv+RhCU3HNYQbXp1U2b/iVI/4kX16DzJGnFT5oHCooSzq/4bapU8otNgEPZOaNkco/piQKuu2BzpcvMgqqpWmkxaV60jtW2mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB6000.namprd11.prod.outlook.com (2603:10b6:408:17c::12)
 by DS4PPF6915D992B.namprd11.prod.outlook.com (2603:10b6:f:fc02::29)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 03:00:58 +0000
Received: from LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390]) by LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:00:58 +0000
Date: Wed, 2 Dec 2026 22:00:55 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
Subject: Re: =?utf-8?B?4pyXIFhlLkNJLkJBVDogZmFpbHVy?=
 =?utf-8?Q?e_for_series_starting_with_=5Bv7=2C1=2F2?= =?utf-8?Q?=5D?= drm/xe:
 Disallow freq changes while mert cap is active
Message-ID: <axDbZw2fV6bfc9VU@intel.com>
References: <20261202180655.2231347-3-vinay.belgaumkar@intel.com>
 <179623849574.28200.1455114511892600582@8b00d9f022d5>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179623849574.28200.1455114511892600582@8b00d9f022d5>
X-ClientProxiedBy: SJ0PR13CA0208.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::33) To LV2PR11MB6000.namprd11.prod.outlook.com
 (2603:10b6:408:17c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB6000:EE_|DS4PPF6915D992B:EE_
X-MS-Office365-Filtering-Correlation-Id: 7843f0f9-bddf-4cc0-2998-08df50e9a7d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261009223027099003|4143699003|11063799006|5023799004|13003099007;
X-Microsoft-Antispam-Message-Info: rVgSp3L9xPliSc/C46az3I90VUfHK65Sa4bCtzXww+TIUiRd77E+nUe+yTy0l0TsLVdCfFzeZMiRooUCeMIW097UjErXKXR05yI7y9Fz9Il2K6WE8hJn9c6l6jXHxm/qlt9er3SJ/fy2woMl1mMdkBNcJscTuWiFsIpQLAiCwWd/raU3h5svtF7oz2yLQHohXzEvBN8FHReGy/qlYCHQWw9mUD1cEYL/JxOGc7tvsOS1VGmqpOgdkwJNjbwCHTKHNULmQLHqCwx7FXAFGq9ZzPcqVS8p/f3QqqrzxQUUI+0O1qxeM9aiDS9yVOh15JPCbYDnjRDrZKo/GoeGSDUSLyK65eNZ7Ze2M27VotwSZB5bLJQn+jx0e07l1LgPSSTwuGdZeC0gorfF8F0IdY5qKhc/EMEMcn+cs0oFIUR2aTKWw4yKvnwX37BEdKqQ0f+l/eL8BtajgOwDNS+P0CMqPtt5lEeVn6W7B/35wTQgdIiHChomCIjrKVzM8oZdJuOjLLkLb7YOQWHhRGm6QMpxUnr50EnL4GI9KO7UUflcnO/rDKhWRhBCl8sEh6bPQz8rI23gwt++p99IU4dolJYW4nORABssXQAlY2mKtGTbaRk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB6000.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y0JValpxL0RlOGE4YURZQktMWjIzdDR2QW5EcEtISENockFCR2xhK0RvSkdQ?=
 =?utf-8?B?ZW5GVUNxQW1GY2ZDRUkrOTB5cVNrOHdvRDhOMHVST2NMdDEydER3cFJwcjlH?=
 =?utf-8?B?bG9kOFBiVlZ4Tm5lZFZORVN1eVVBS1ZXWm1hck03MUQzWlRCS3pVRzd0ZFFI?=
 =?utf-8?B?aWcway93UHUwVkZ6S2EyUGMxaWxVUCtVaVJPdnhYZTFwcEZKSUw0alNrYUJq?=
 =?utf-8?B?YWpTODhzUTVjMnNoTzBWWEJLcXZYcnJVV0RKaHVxcHhmcmxoQ2NlMzlaMHh4?=
 =?utf-8?B?d1YydEN5YnVrSFhOTksyOTNzdklYcFcyMWtzdHRycE1mamRTUFhJeVBSK3I4?=
 =?utf-8?B?Q2t1N3J1M1diQWxlUjM1NHNUU1JEQjRZcW56VEFRd2E5Z3NaUFpCT2hNYzV6?=
 =?utf-8?B?SDRFU2NHV1dLUi9URVRNTUVUc2JOTjV0VzVIRG51MVMxUEJURDg4OXFSenUr?=
 =?utf-8?B?UC9maXJiY0sycXRabCtwZmNzWjZSOTJiaFlqNTA3cWJySXAxNk9EMHJCalJL?=
 =?utf-8?B?UW9JdHYxM2Jna2RmS0c2K0ZUWmZFVFdnbHZheWszV2dyWnRMKzNSNzlnTjdk?=
 =?utf-8?B?L0I2OTNaTVMwQkdBSmptNHFwaVcvUERPSFlqdXFBQmlYSUU5VlE2NE8rTlYx?=
 =?utf-8?B?SWdrY0NHS0ZPL0JVQWhVK2hZRU1jN0J1dUtxREE4aDdSNlIxbG9rcGdGRU9H?=
 =?utf-8?B?U243TzF5UTJVcitXQUdPcFFTb2xLTjhpTmpRdjljWTBpSG1zb291VnYrRXZG?=
 =?utf-8?B?L1VJcTRXUk9STnFSczRZcVJMbWdQdzdWZUoybEV5d25XSklvSHZBdkI0ZDhj?=
 =?utf-8?B?R2xkbVhPd3AxbjhxNlphdDU1THJzamZ1bGc3K3lPZnR6TlRGYjV1bkcxNCtj?=
 =?utf-8?B?ZFd5dUdXTUdvUWNIM2RNKzlpMk83VklzTTE3M09hMi9JYzJFbjQ5TVI2ZWhr?=
 =?utf-8?B?bFNLOHRSSUxOenpYUC9EUGlnYkxySEk5U1RJdmxmQ0dBVW11RW9HUEVuc2J4?=
 =?utf-8?B?UUwxWlhwUUxpSWF1NU5ZMWxISk55d3JEdHJBMXRLRXlyYnFXUW0zTUxldEhX?=
 =?utf-8?B?SXZNVklDZnltOFVvMGh3VGlpdFJER05yRkptZG9ra21WWldNWEJyTzFyMVN5?=
 =?utf-8?B?bzRvQ0ZvZ0thaGc2enp3anNYcUgvQVEvSXRKQXZtOVpNMktzWDBPTkk1TXJH?=
 =?utf-8?B?a3FGQWFDYnNpbjNlaGdMWks5YllZaGpMb0Fac1dlU3lkYWxoQzY2d2pNRm1Z?=
 =?utf-8?B?SWFCeHI3bHpISGgwekNHSkVtRTY3SnJ6bzF2eXFENlB5OENVamlyZHVHYSt1?=
 =?utf-8?B?ajlVUE1BS01NeEQ5TUZVMHA4ZVNVQjdvVVhEbmF3YmZvWDM4NGdCVzl1Vk0z?=
 =?utf-8?B?cFJMS2pNWmQ2YlREMlZsSlRsVmRuYnB6Y21PQUhXcEQ0MVZCSGpQM0I0UWky?=
 =?utf-8?B?MHk2S1I2MVhITTZsNXJNNFlPZUp4MlowVVc2NHcrQi9nSUFKempLamVMSU0z?=
 =?utf-8?B?TXorMHpkSU16ekVVdVVSR0tuTWxpbjJPbnpLUGNsVUpleUdFb3VGTUUzQTdP?=
 =?utf-8?B?UDRmeEY4YU9YOVM2ZnExbFJqYXQ2bWhMTHBMcGdCdHpVSFRDZnBVa0lkWWl1?=
 =?utf-8?B?UlV6Y2hQVjBuai9nUVdxNFJhU1JOQ2lHZFBIanRxRDZWVU1jZFcwQjRsUGV0?=
 =?utf-8?B?eW5ia1BWbFpEMm5CeGY3eFowdk9DMGtTOXpIS3pJVGRJSDlPaWhpVTFOMEYz?=
 =?utf-8?B?NzdTejZDSDBleEZCSENpS0JueFNRSWdWMTZEVGFVOWFKOGdUSTJFeDduTXd5?=
 =?utf-8?B?OXhsNy9KSVE5TW9QUmNMRmIvQndwa1BxTkY1eDY4NHNOdEJ5S0k1cjlQaHJ6?=
 =?utf-8?B?NVY5bzNFK0J2c2EvT1AwOEpTN2Nmejh4U3hqQlpYRVRVSHFGTW52ODRKZkVq?=
 =?utf-8?B?dG5ySkIrTXBvbGpNalpEV3BrbVV2dE1maGkrbEQzOW94dXhab29SOFhKTnlU?=
 =?utf-8?B?UWJEZDA5djJkN0RCbWJVQWlSY2NIa0VtTUM1NlZUNlI4RllhMVl4YlhxRGlP?=
 =?utf-8?B?Si8zcU40VTNSRWI2NWx5MjVyOGl2bXlOaVVmT2Y5MzBpRVptNk9IODg2RmJT?=
 =?utf-8?B?YzBCV1pTejI1VWlXRm5EWUNqU0I1b0lVaWZyTmc3bVZiRnIvMWRXMmhRbVcy?=
 =?utf-8?B?dXowZ2dOMG5qckF2eDB3VDVOR0xxTnFWV1ZtMVNQa1N3bVczQkZSSHljbkVL?=
 =?utf-8?B?cm1MSTZXMFBFT1hyZ3prUnpOK2Y0NzVwS0puZ202ZThleGphUVd1dzhvblFQ?=
 =?utf-8?B?cjhPdlh1THB2WCtsRlFkZGJIUlAvSEcyTGRjMURFMHluK0ZNRXhLZz09?=
X-Exchange-RoutingPolicyChecked: kpWuhBP8wQ+m9o82APz3kjwTQlAlCOK3/DcBTx5A2dNJ9G5bn/ZTxtRmVdyvOC8hW8ls7QfGi74QJFlBEeDozxgtB5iPTNiz6BuEPgYh+QQdua7SQnGWOqCyZ6T3DJWUVbTkei3RtL+Jpo2bume9Z5yzRqVDf389MjYgc7+iCHdB3pwjzk8rgQLGPZkDQAPZ3ASJhoJEn6aiH5sfOm1TzpVreELeJYQi6Ljmh49MZjmAvjwmmxasNPHU9PHvAz2zjwJmS6E8rTZ4ocku7bdqAuD7XY7Z7dQUdKALeSsCfOMNjznpuK1f2+DLzYAMJbKEE53ej4WfJhWMiSCjisO3Tg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7843f0f9-bddf-4cc0-2998-08df50e9a7d4
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB6000.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:00:58.6402 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FM5+Eaxmf6IYNre4cIYc6hxKrJre1+QErDi3LJI6D8obWF1i2R+Ewl1GYWb/RlH4XAsQ6OLgHVdA669zJotjUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF6915D992B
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 07:08:15PM -0000, Patchwork wrote:
> Patch Details                                                                   
>                                                                                 
> Series:  series starting with [v7,1/2] drm/xe: Disallow freq changes while mert 
>          cap is active                                                          
> URL:     [1]https://patchwork.freedesktop.org/series/180339/                    
> State:   failure                                                                
> Details: [2]https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/index.html 
>                                                                                 
>  CI Bug Log - changes from xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4_BAT 
>                              -> xe-pw-180339v1_BAT                              
>                                                                                 
> Summary                                                                         
>                                                                                 
> FAILURE                                                                         
>                                                                                 
> Serious unknown changes coming with xe-pw-180339v1_BAT absolutely need to be    
> verified manually.                                                              
>                                                                                 
> If you think the reported changes have nothing to do with the changes           
> introduced in xe-pw-180339v1_BAT, please notify your bug team                   
> (I915-ci-infra@lists.freedesktop.org) to allow them                             
> to document this new failure mode, which will reduce false positives in CI.     
>                                                                                 
> Participating hosts (12 -> 12)                                                  
>                                                                                 
> No changes in participating hosts                                               
>                                                                                 
> Possible new issues                                                             
>                                                                                 
> Here are the unknown changes that may have been introduced in                   
> xe-pw-180339v1_BAT:                                                             
>                                                                                 
>   IGT changes                                                                   
>                                                                                 
>     Possible regressions                                                        
>                                                                                 
>   • igt@xe_gt_freq@freq_basic_api:                                              
>                                                                                 
>        • bat-adlp-7: [3]PASS -> [4]FAIL +2 other tests fail                     
>        • bat-atsm-2: [5]PASS -> [6]FAIL +1 other test fail                      
>        • bat-wcl-2: [7]PASS -> [8]FAIL +1 other test fail                       
>        • bat-nvls-1: [9]PASS -> [10]FAIL +1 other test fail                     
>        • bat-lnl-2: [11]PASS -> [12]FAIL +1 other test fail                     
>        • bat-ptl-2: [13]PASS -> [14]FAIL +1 other test fail                     
>        • bat-wcl-1: [15]PASS -> [16]FAIL +1 other test fail                     
>   • igt@xe_gt_freq@freq_fixed_idle:                                             
>                                                                                 
>        • bat-ptl-1: [17]PASS -> [18]FAIL +1 other test fail                     
>        • bat-lnl-1: [19]PASS -> [20]FAIL +1 other test fail                     

This is a regression that we should try to avoid...

What about keeping the automatic ignore when min < RPe, and adding the
knob on top?

        ignore = knob || min < RPe

Then nothing changes for current users, and the knob still allows
running below RPe without touching min_freq.

Maybe also follow i915's slpc_ignore_eff_freq naming (1 = always
ignore, 0 = default), since use_rpe=1 wouldn't really force RPe anymore.

>                                                                                 
> Known issues                                                                    
>                                                                                 
> Here are the changes found in xe-pw-180339v1_BAT that come from known issues:   
>                                                                                 
>   IGT changes                                                                   
>                                                                                 
>     Possible fixes                                                              
>                                                                                 
>   • igt@core_hotunplug@unbind-rebind:                                           
>        • bat-bmg-1: [21]ABORT ([22]Intel XE#9841) -> [23]PASS                   
>                                                                                 
> Build changes                                                                   
>                                                                                 
>   • Linux: xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4 -> xe-pw-180339v1   
>                                                                                 
> IGT_9222: 9222                                                                  
> xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4:                               
> a334437751e824069fca9dde813b6d0014f9a7a4                                        
> xe-pw-180339v1: 180339v1                                                        
> 
> References
> 
>    Visible links
>    1. https://patchwork.freedesktop.org/series/180339/
>    2. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/index.html
>    3. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-adlp-7/igt@xe_gt_freq@freq_basic_api.html
>    4. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-adlp-7/igt@xe_gt_freq@freq_basic_api.html
>    5. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-atsm-2/igt@xe_gt_freq@freq_basic_api.html
>    6. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-atsm-2/igt@xe_gt_freq@freq_basic_api.html
>    7. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-wcl-2/igt@xe_gt_freq@freq_basic_api.html
>    8. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-wcl-2/igt@xe_gt_freq@freq_basic_api.html
>    9. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-nvls-1/igt@xe_gt_freq@freq_basic_api.html
>   10. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-nvls-1/igt@xe_gt_freq@freq_basic_api.html
>   11. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-lnl-2/igt@xe_gt_freq@freq_basic_api.html
>   12. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-lnl-2/igt@xe_gt_freq@freq_basic_api.html
>   13. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-ptl-2/igt@xe_gt_freq@freq_basic_api.html
>   14. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-ptl-2/igt@xe_gt_freq@freq_basic_api.html
>   15. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-wcl-1/igt@xe_gt_freq@freq_basic_api.html
>   16. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-wcl-1/igt@xe_gt_freq@freq_basic_api.html
>   17. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-ptl-1/igt@xe_gt_freq@freq_fixed_idle.html
>   18. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-ptl-1/igt@xe_gt_freq@freq_fixed_idle.html
>   19. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-lnl-1/igt@xe_gt_freq@freq_fixed_idle.html
>   20. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-lnl-1/igt@xe_gt_freq@freq_fixed_idle.html
>   21. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html
>   22. https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841
>   23. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html
