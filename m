Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62EA606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 00:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eWRvXpeI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADEFF10EB2A;
	Tue,  8 Dec 2026 00:29:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C28C010EB2A
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 00:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796689771; x=1828225771;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=G4n6Ukk0hIR3GET48xIHVzJUVm+u7biptbhqci+cgpA=;
 b=eWRvXpeIRfHHx1ZHTJKTbTE0/a/DWszeNhh1CDZ4uLwYzrYJX5Yjcy12
 wRBUtwekWYFHcCtzzE4/cFY5NO+RIeqK38Ya/Ma56xpHC+wu435QRUBx3
 axtRP6XJKfQ99eisJUcoucE9bOgrGxNujm3mrwtslBSRybk5nXZ94DDOV
 jwAR5LcJQsRsAXAoJu6zjnaesPFFtijcqWIg5NV1Ti+SPBWLRvZmCZcci
 k7S3ayjTvjuFHZrlGYxJR7lL6PXq+Je8FzPnA2MY0LAHtawuHeZft9H0f
 LYOHIYxeJqa+VuHld/tlFjvp94USX8JhmU+8qvW0wbJxHPZZdpTILyV0N Q==;
X-CSE-ConnectionGUID: DkUVNFJSRzmiAe9gHmqzhg==
X-CSE-MsgGUID: lKNAcF0RRGCjGARr4GhIBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5477856"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5477856"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 16:29:31 -0800
X-CSE-ConnectionGUID: okdkoa0cTxKjMSCE23MtJA==
X-CSE-MsgGUID: ZajCIgRfTu+4rMd9zcNsbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15116947"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 16:29:30 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:29:29 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 16:29:29 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.57)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:29:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EgR+0PU2aF1pHWGAsE9Kepmbfo2R2OyFM/siYIJ0bnJ+47na9hLRyyN7TW3QAdBiPd1Qp1jiPQ8oUpSgxQlhT9UxFpLrjYGUdvFhekmKTP5ov3MdTukbSPlgLH59QgnpvDqMzJKvWXPe5q5sVmUvp58bXBwzEJjrJ34DWZumgATRt/pBPjZ30mTytXmRj1g+o7GqCibZm5us6NvVY2/b2JgJ4NOYQ4yBp8S/cT4AUxD/1KPa/lpJ4fe0j6jeKaR7RDOwRvWmvnZei0GlfXgjzqrDZYWHlSz5px/Yyo/6tYfv62PDtPqyP3Y++DYToZRe3RAb7KmLWC825hGuEn+KBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G4n6Ukk0hIR3GET48xIHVzJUVm+u7biptbhqci+cgpA=;
 b=dqf6kJIw06NNSKBwlya5eKajMykbq67I4bw6HHgaCsm+fwcwj0Pl0GgHyG7G2EEDyH8rJzz6CDT8M0a7xXVDCr5WvKSPveUkiS8GuTolgXy64Wey75d3QkSbD09kK5DOXjCuI6x8uMToOOl8prJGzCT+7bx2U4eHQFg5dQr014Im+IRfuKD+TuX1UiBQw0mX6IXKepOoRA/VRopbM3uIawZDp+Vnn/CLvnOgFcBzsaokBtJyeTVJ8Ro2R3KD1kXs6wTo/olklg6OQdk4vx+vaBK+L2z5GqfR1bjO+bzQh0VP5/GA14IGKNoB5g6O6JWQWH1nSvurQcqK/2dBu6kNBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by PH0PR11MB5782.namprd11.prod.outlook.com (2603:10b6:510:147::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:29:21 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:29:21 +0000
Message-ID: <fd56788a-14b9-47ee-93c4-98f6599f4bf4@intel.com>
Date: Mon, 7 Dec 2026 16:29:19 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 08/11] drm/xe/vf: Initialize GuC logging buffers during GuC
 setup
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
 <20261204144712.3520695-21-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261204144712.3520695-21-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0275.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::10) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|PH0PR11MB5782:EE_
X-MS-Office365-Filtering-Correlation-Id: 6888bb15-1a0a-4a98-d4dc-08df54c24d72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|3023799007|22082099003|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: ACrTQOBiYZNsojkpE6pQEYNjmCQ3XyslzK3DvTNHebGsXaNMp55SabtL9fWxprauKJx0O1MUSz7v4V0iUEEhTCPGmTwsq0pEId1z7V7Vc3ErK2jdQuTAFyUSo2upT9N1PZU1wwplWKtrf4++oh83jjh3Z8FB4wV06vFvPMmrO8aUdMB27yhP9ovPmgMhilO0kE/IDEFG2AdSEckcKYSBNWhphMHdDDtIb56wFCdipR7dA+eGCL7wUbr5Nchjxtvt+fUJwj2bwZC4a6UJh2VRnxLmVZg2S/Y6Kdg8foNGNR8rq7y5hvtUNpGX2pyV2noNG2mEriv9FWB44dXotRkLaVV/C3C+CHPC2KWBTVK7/MmTOS1LSX4Y6mjp4o9BIX3FHwKd1qD2rD3atKJW+EotXq6flptlxuzIkGo7MQ9ALuPLFk0GJyPu9zgNdZRa4g5Zb3YJtYVprZvOAL1UsBNPM76rQgm9VSVuJbDmYAR718TUqXs/FLe6+3NfAvD0kXDHOHC0t45EJ9paBoPEzN4bMt4c5rAfWJpVJBc5OPEsC1duY3VJBXBqs0rfQpEHZU6NbDsAzHkljXM7somR2GNCF41kg7puqcWmDMm/M0njCKJH3p1tur/V3UDpbsEcdTJNmDZ1AOn+5jJvvPaWkqGvb090IOH9GNGSGzQ5mjazjts=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?REhRWWFsMTJ3ZDJraXYxWFNPV2tCbnNVTnBTVWgyQjZKa1d5blRMazlBbHhp?=
 =?utf-8?B?U0oxT2l2aldENzhkb3BwSHMrV01Lak9yWWVta1g1clRDdXQxM0hCMXdvanJJ?=
 =?utf-8?B?UjBkNXRwS3pzVDFZY3RFSUJiaFE2cjVLQjRmSHUzRVltbXYrQm9VRU92S2p1?=
 =?utf-8?B?U2RadVFaMWtVeWFhbGJnSURkYXgydWIwbGduWmp2emVKMWNVallCejJhSWN6?=
 =?utf-8?B?VE8rSnc5Zy9wMTluMUZPVHJEVTh1eW0yQ1AvMnNvcnh5Q3ZrVHhibWVzSVVV?=
 =?utf-8?B?V3VISnk4T0U4Snd3UzdNdlk1ZUIyWWpFclNXRU51WEdiUjlsOUtvOWFRTmVw?=
 =?utf-8?B?aUJ2YWp2ZXJ6RW4zY0ZTSUdzTlpYMFUwRkI4RjBjRkpUNndpTXlmdE5DUTA5?=
 =?utf-8?B?VFhLY1JibUR2Z2NVblFqNjdQUys4THhBbkFWenE4U3d5cEJmNlR6SlJxQjFZ?=
 =?utf-8?B?MmFBc0ZmM3VlVnRRa0dhS1RWbGJzUzlabUg1ekdWS2hkbFNLRXRRNVNXVVlW?=
 =?utf-8?B?bjlDNzY2TXU3Q2w5WEtmeHhsb1FKem8yODlsRWpENU5pY1RzMkxlNUN4ZnYr?=
 =?utf-8?B?NUk5dytSZVRoUGdrSHk1Y0gwUjlXZHdWQ1VOV04yc1J0ZVZ4dFc4SEw2TkNQ?=
 =?utf-8?B?RDd1eUd1S0xiT3lVMUtCeFFjcERpSmRMMUJ0RzdkUDhYeXlRaE5wSDFmM3dQ?=
 =?utf-8?B?TGF1ZGp1YlFBYWY0UUxCcVlScDU2YmJwek1oY1dRei80VFdYZDlBendESTl4?=
 =?utf-8?B?SnI2K0U0YXJjNm1OU25ZRGhieStPZFVUK3BYeVR4cStpRTh0OXY0TEt0d1RT?=
 =?utf-8?B?U0IxMFdYbHBmazQ1eDliRnlVRjk3TkptNUhWNnVNcjVYWGVlNkJuUklWajNz?=
 =?utf-8?B?N1BOTlZiTFZ5eFN1OUVLTzY2U0VBVC9GdGVuU1VTKzJ6ekpFanlTeXYraXI3?=
 =?utf-8?B?UmRURDhnUEkreWMxNFdCUVFydHhlZWQ3dnRldUlMaHBqcWg1anMxSjViMnhP?=
 =?utf-8?B?UDdmVFMvZ1QxZkNHbmNwUG9yemI5djV3MHlVWUJHZ28zSFpJODBUTFFVcXBI?=
 =?utf-8?B?V2o2bFNhNHB0NHYxODdzREs2ZTlNMU9OUXhWK1FRcXVTbkUvaUw0ZFpXcEVT?=
 =?utf-8?B?RWZPQWxIYTRWaDl5ZFVGR0t0V0liNldvanVaYnh2V0FQRU9FTUc3b3N0QVMy?=
 =?utf-8?B?V0hEclNEOXVYMUtpaDJITTcxYTdQc3JVV1R4MGt5TkxzMHRYOVhkKzY3OHdQ?=
 =?utf-8?B?c1JtMzlrazFWeFFhOWphNDJuOEFsU01lVFU4UDR1K2NyeU0vQVBCeHVvd0t2?=
 =?utf-8?B?VmxFUndSK1o2RDVjRU5saFltZEVJZk82UThRcy9iSSsvdUtsbnpFVzRKV1hj?=
 =?utf-8?B?WTRTVWRlVEkzQXFNdWxPWnNlcmpOSXpEekU0dEJIZk5XaXMwc2NXdEhHdE82?=
 =?utf-8?B?MFhic1NlMEk3OXdXL3pJRVJlNDhkRnVjK0JKRzFqQVFsaWkyQTlVMHpZaThV?=
 =?utf-8?B?OFBlREdaLzZiR2NYSXhGdmFsZS9nV21NZE1talYwMWVUdCtTYks5V0tWUE9Z?=
 =?utf-8?B?aVkyT0drUTY1ZTRsR1lvZnBWeCthdVdRR0FvRXY1Nm5ITVN0R2pjd0xDbUlV?=
 =?utf-8?B?RmwwWFlRRDVRdCs4QzdHN2J6dndxaGJVRXdVUmErN25RNnhpYjNEbW1kYzJ0?=
 =?utf-8?B?N2h4Q1F6YlpLUUdvZk1RMEZOa3Fackp0U3QxUXJTKzhaNVRZWHpjOGVCZnRs?=
 =?utf-8?B?S2JSL01OUFc5NzBtdzlyS2pFenAwR0dpNXJReHNrcVpaUlVxL1JMRjNHWXhO?=
 =?utf-8?B?cFNQUUtVNXlXNlZrNmhsRVB5OHV2T2hsNHZsRitKZ0RPMnMzTE5tRGdvd1Ra?=
 =?utf-8?B?V2RzV3pGekpxSmdOdDl0aG5GZjJlL2ZDNTJGeEVFbHI2cTNPZ3dNSzdscEFX?=
 =?utf-8?B?UnhSeHdlV3I2MEthSHZwY3BWSS9tTWNOK1lqZWlXcDE1SUJrMU1QNVdickR0?=
 =?utf-8?B?SjdXRzhSQ0Z1ai95NXlWU2Y1cm1iK0hMeVpOaFlWcmt4UFRyVTBnRXFiUVZO?=
 =?utf-8?B?bjBFMG9BNFpOU3d5azFSTE5RZURXdGUxSG01WWJhNFRRbGE3QWJPNDllNzdO?=
 =?utf-8?B?aDFPbFAxWnBqS2dPdUtQRWs2eVlYbVpNZWZaSldjNTdXWTQ0bmlXWm1DVUoy?=
 =?utf-8?B?TkZqMjZMbDZDUUlJRzk5YnRyRXJLYXFkVmVMUnJ6Ujlja0t2ZnRiRHdXTjlo?=
 =?utf-8?B?M1FMS05RRENwZkJISVBlTWZ1U2xhQ1JxNzMydjhFN0s5YnhvbTRhSllsT0l2?=
 =?utf-8?B?TU5DTTdyK3dON3dPVCthWGh2bWI0WEY5bXNlN1JwQTd1a0xVeDhvZGdMUmNV?=
 =?utf-8?Q?FEAjg6cg05Qef7Zo=3D?=
X-Exchange-RoutingPolicyChecked: lUkC287Y2PqCmH6oAr09T8NCHitX6pD/KTVc8GO1UvYQaGIdnDqZ8BwtqHO0i6yLfmx20A0GJrQ9OPyOvOOTNs0jrgfNUvpDG6Yo7+LqkxZxZJ4ki6GCRe/smGrJ4sGJo1LjhdQIBjRNjMXmQ/NwlqxtpZCwdEun9DuPCLWttaUeZzRwN0AH8Mnol6lW/yK0K8EyEZGeV9JPBRH7DdltSK+LB+dceGpBw/BAuWY4zMz8digW8BB3cA0nHYrx/A1JtGrRfSpkREQse/k2p5aLZfRYXrNOzSGhMGn+MEGDLhiBhcNGnEWkaE1KdbnAQMKvZhJN5cYadiZjD065wVgEHg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6888bb15-1a0a-4a98-d4dc-08df54c24d72
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:29:21.1787 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /6lE3c7+A9iINdtdhcuBx3m/o0YSEFwVRVoMvoCrcBbbQmHcUXAvfdQxhFH1au3kEP3FWz+LakqMdMMUIBnYxmO3E0IpISPDwCrHGkIPKDU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5782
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 6:47 AM, Satyanarayana K V P wrote:
> Initialize VF GuC log and debug capture resources as part of GuC
> initialization, so their buffers are ready before the VF GuC load path
> registers them.

This patch is also hooking up the dumping of the logs, which should 
probably be split to its own patch

> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_guc.c           |  73 ++++++++++---
>   drivers/gpu/drm/xe/xe_guc_ct.c        |   3 +
>   drivers/gpu/drm/xe/xe_guc_debugfs.c   |  35 +++++++
>   drivers/gpu/drm/xe/xe_guc_log.c       | 143 +++++++++++++++++++++++++-
>   drivers/gpu/drm/xe/xe_guc_log.h       |   5 +-
>   drivers/gpu/drm/xe/xe_guc_log_types.h |   6 ++
>   6 files changed, 248 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index b0d8cc35de62..7af24e557f2b 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -260,10 +260,31 @@ static void guc_print_params(struct xe_guc *guc)
>   		xe_gt_dbg(gt, "GuC param[%2d] = 0x%08x\n", i, params[i]);
>   }
>   
> +static void guc_init_params_vf(struct xe_guc *guc)
> +{
> +	bool debug_capt_en = xe_guc_debug_capture_support(&guc->ads);
> +	bool guc_log_en = xe_guc_log_vf_supported(&guc->log);
> +	u32 *params = guc->params;
> +
> +	params[GUC_CTL_LOG_PARAMS] = guc_log_en ? guc_ctl_log_params_flags(guc) : 0;
> +	params[GUC_CTL_DEBUG] = guc_log_en ? guc_ctl_debug_flags(guc) : 0;
> +	params[GUC_CTL_ADS] = debug_capt_en ? guc_ctl_ads_flags(guc) : 0;
> +	params[GUC_CTL_FEATURE] = 0;
> +	params[GUC_CTL_WA] = 0;
> +	params[GUC_CTL_DEVID] = guc_ctl_devid(guc);

Where are those values used? the VF should have no way of setting any of 
those parameters with the GuC.

> +
> +	guc_print_params(guc);
> +}
> +
>   static void guc_init_params(struct xe_guc *guc)
>   {
>   	u32 *params = guc->params;
>   
> +	if (IS_SRIOV_VF(guc_to_xe(guc))) {
> +		guc_init_params_vf(guc);
> +		return;
> +	}
> +
>   	params[GUC_CTL_LOG_PARAMS] = guc_ctl_log_params_flags(guc);
>   	params[GUC_CTL_FEATURE] = 0;
>   	params[GUC_CTL_DEBUG] = guc_ctl_debug_flags(guc);
> @@ -796,6 +817,44 @@ int xe_guc_init_noalloc(struct xe_guc *guc)
>   	return ret;
>   }
>   
> +static int guc_init_vf(struct xe_guc *guc)
> +{
> +	struct xe_device *xe = guc_to_xe(guc);
> +	struct xe_gt *gt = guc_to_gt(guc);
> +	int ret;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(xe));
> +
> +	ret = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_hw, guc);
> +	if (ret)
> +		goto out;
> +
> +	xe_sriov_vf_debug_log_init_early(xe);
> +
> +	ret = xe_guc_log_init(&guc->log);
> +	if (ret)
> +		goto out;
> +
> +	ret = xe_guc_capture_init(guc);
> +	if (ret)
> +		goto out;
> +
> +	ret = xe_guc_ads_init(&guc->ads);
> +	if (ret)
> +		goto out;
> +
> +	ret = xe_guc_ct_init(&guc->ct);
> +	if (ret)
> +		goto out;
> +
> +	guc_init_params(guc);
> +
> +	return 0;
> +out:
> +	xe_log_err(gt, GUC, ret, "Initialization error\n");
> +	return ret;
> +}
> +
>   int xe_guc_init(struct xe_guc *guc)
>   {
>   	struct xe_device *xe = guc_to_xe(guc);
> @@ -826,18 +885,8 @@ int xe_guc_init(struct xe_guc *guc)
>   		xe_gt_notice(gt, "indirect ring state requires WA in GuC submit ver 1.26+\n");
>   	}
>   
> -	if (IS_SRIOV_VF(xe)) {
> -		ret = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_hw, guc);
> -		if (ret)
> -			goto out;
> -
> -		xe_sriov_vf_debug_log_init_early(xe);
> -
> -		ret = xe_guc_ct_init(&guc->ct);
> -		if (ret)
> -			goto out;
> -		return 0;
> -	}
> +	if (IS_SRIOV_VF(xe))
> +		return guc_init_vf(guc);
>   
>   	ret = xe_guc_log_init(&guc->log);
>   	if (ret)
> diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
> index 121955ac4abf..3cc1851b96ad 100644
> --- a/drivers/gpu/drm/xe/xe_guc_ct.c
> +++ b/drivers/gpu/drm/xe/xe_guc_ct.c
> @@ -1863,6 +1863,9 @@ static int process_g2h_msg(struct xe_guc_ct *ct, u32 *msg, u32 len)
>   	case XE_GUC_ACTION_NOTIFY_FLUSH_LOG_BUFFER_TO_FILE:
>   		/* FIXME: Handle this */
>   		break;
> +	case XE_GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY:
> +		ret = xe_guc_log_vf_handler(&guc->log, payload, adj_len);
> +		break;
>   	case XE_GUC_ACTION_NOTIFY_MEMORY_CAT_ERROR:
>   		ret = xe_guc_exec_queue_memory_cat_error_handler(guc, payload,
>   								 adj_len);
> diff --git a/drivers/gpu/drm/xe/xe_guc_debugfs.c b/drivers/gpu/drm/xe/xe_guc_debugfs.c
> index 2f23119686d4..bc5f10a34236 100644
> --- a/drivers/gpu/drm/xe/xe_guc_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_guc_debugfs.c
> @@ -5,6 +5,8 @@
>   
>   #include "xe_guc_debugfs.h"
>   
> +#include <linux/zstd.h>
> +
>   #include <drm/drm_debugfs.h>
>   #include <drm/drm_managed.h>
>   
> @@ -104,6 +106,35 @@ static int guc_pc(struct xe_guc *guc, struct drm_printer *p)
>   	return 0;
>   }
>   
> +static int guc_log_vf(struct xe_guc *guc, struct drm_printer *p)
> +{
> +	struct seq_file *m = p->arg;
> +	size_t size;
> +	char *buf;
> +
> +	size = xe_guc_log_vf_size(&guc->log);
> +	if (!size) {
> +		drm_printf(p, "GuC log capture from VF is not supported / disabled by PF!!!\n");
> +		return 0;
> +	}
> +
> +	if (IS_ENABLED(CONFIG_DRM_XE_COMPRESS_DUMP))
> +		size = max(size, zstd_compress_bound(size));
> +
> +	if (seq_get_buf(m, &buf) <= size) {
> +		seq_commit(m, -1);
> +		return 0;
> +	}
> +
> +	xe_guc_log_vf_print(&guc->log, p);
> +
> +	return 0;
> +}
> +
> +static const struct drm_info_list vf_only_debugfs_list[] = {
> +	{ "guc_log", .show = guc_debugfs_show, .data = guc_log_vf },
> +};

Can't we just move the existing guc_log debugfs to the 
vf_safe_debugfs_list and then internally do an if (VF) return guc_log_vf() ?

> +
>   /*
>    * only for GuC debugfs files which can be safely used on the VF as well:
>    * - without access to the GuC privileged registers
> @@ -144,5 +175,9 @@ void xe_guc_debugfs_register(struct xe_guc *guc, struct dentry *parent)
>   			drm_debugfs_create_files(slpc_debugfs_list,
>   						 ARRAY_SIZE(slpc_debugfs_list),
>   						 parent, minor);
> +	} else {
> +		drm_debugfs_create_files(vf_only_debugfs_list,
> +					 ARRAY_SIZE(vf_only_debugfs_list),
> +					 parent, minor);
>   	}
>   }
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
> index 0ed905c739dd..e2cf275b7fd7 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.c
> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
> @@ -13,6 +13,7 @@
>   #include <linux/utsname.h>
>   #include <drm/drm_managed.h>
>   
> +#include "abi/guc_actions_abi.h"
>   #include "abi/guc_lfd_abi.h"
>   #include "regs/xe_guc_regs.h"
>   #include "xe_bo.h"
> @@ -21,6 +22,7 @@
>   #include "xe_gt_printk.h"
>   #include "xe_gt_types.h"
>   #include "xe_guc.h"
> +#include "xe_guc_ct.h"
>   #include "xe_map.h"
>   #include "xe_mmio.h"
>   #include "xe_module.h"
> @@ -45,6 +47,8 @@
>   #define GUC_LOG_BUFFER_STATE_HEADER_LENGTH	4096
>   #define GUC_LOG_BUFFER_INIT_CONFIG		3
>   
> +#define GUC_LOG_VF_READY_TIMEOUT               (5 * HZ)
> +
>   struct guc_log_buffer_entry_list {
>   	u32 offset;
>   	u32 rd_ptr;
> @@ -223,8 +227,13 @@ struct xe_guc_log_snapshot *xe_guc_log_snapshot_capture(struct xe_guc_log *log,
>   
>   	snapshot->ktime = ktime_get_boottime_ns();
>   	snapshot->level = log->level;
> -	snapshot->ver_found = guc->fw.versions.found[XE_UC_FW_VER_RELEASE];
> -	snapshot->ver_want = guc->fw.versions.wanted;
> +	if (!IS_SRIOV_VF(xe)) {
> +		snapshot->ver_found = guc->fw.versions.found[XE_UC_FW_VER_RELEASE];
> +		snapshot->ver_want = guc->fw.versions.wanted;
> +	} else {
> +		snapshot->ver_found = gt->sriov.vf.guc_version;
> +		snapshot->ver_want = gt->sriov.vf.wanted_guc_version;
> +	}
>   	snapshot->path = guc->fw.path;
>   
>   	return snapshot;
> @@ -825,8 +834,9 @@ bool xe_guc_log_vf_supported(struct xe_guc_log *log)
>   	return gt->sriov.vf.debug_log.guc_log_enabled;
>   }
>   
> -static size_t guc_log_size(struct xe_gt *gt)
> +static size_t guc_log_size(struct xe_guc_log *log)

Why change this in this patch?

>   {
> +	struct xe_gt *gt = log_to_gt(log);
>   	u32 size = GUC_LOG_SIZE;
>   	int err;
>   
> @@ -857,12 +867,22 @@ int xe_guc_log_init(struct xe_guc_log *log)
>   	struct xe_device *xe = log_to_xe(log);
>   	struct xe_gt *gt = log_to_gt(log);
>   	struct xe_tile *tile = gt_to_tile(gt);
> -	size_t size = guc_log_size(gt);
> +	size_t size = guc_log_size(log);
>   	struct xe_bo *bo;
> +	int err;
>   
>   	if (!size)
>   		return 0;
>   
> +	if (IS_SRIOV_VF(xe)) {
> +		err = drmm_mutex_init(&xe->drm, &log->vf_log_capture_lock);
> +		if (err) {
> +			gt->sriov.vf.debug_log.guc_log_enabled = false;
> +			return err;
> +		}
> +		init_completion(&log->vf_log_ready);
> +	}
> +
>   	bo = xe_managed_bo_create_pin_map(xe, tile, size,
>   					  XE_BO_FLAG_SYSTEM |
>   					  XE_BO_FLAG_GGTT |
> @@ -935,3 +955,118 @@ int xe_guc_log_init_vf(struct xe_guc_log *log)
>   
>   	return xe_gt_sriov_vf_register_guc_log_buff(gt, xe_bo_ggtt_addr(bo));
>   }
> +
> +/**
> + * xe_guc_log_vf_size - Get the size of the VF log buffer.
> + * @log: The log object.
> + *
> + * Return: The size of the VF log buffer.
> + */
> +size_t xe_guc_log_vf_size(struct xe_guc_log *log)
> +{
> +	return xe_guc_log_vf_supported(log) ? xe_bo_size(log->bo) : 0;
> +}
> +
> +/**
> + * xe_guc_log_vf_handler - Handle GuC notifications for VF log messages
> + * @log: The log object.
> + * @msg: The message received from the GuC.
> + * @len: The length of the message.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_guc_log_vf_handler(struct xe_guc_log *log, u32 *msg, u32 len)
> +{
> +	complete(&log->vf_log_ready);
> +	return 0;
> +}
> +
> +static int xe_guc_log_vf_request_snapshot_mmio_locked(struct xe_guc_log *log)
> +{
> +	struct xe_guc *guc = log_to_guc(log);
> +	struct xe_gt *gt = log_to_gt(log);
> +	int ret;
> +	u32 request[GUC_HXG_REQUEST_MSG_MIN_LEN] = {
> +		FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +			FIELD_PREP(GUC_HXG_MSG_0_TYPE,  GUC_HXG_TYPE_REQUEST) |
> +			FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
> +				   XE_GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO),
> +	};
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_notice(gt, "Requesting Guc log using MMIO mode\n");

Why is this a notice? below as well

> +
> +	ret = xe_guc_mmio_send(guc, request, ARRAY_SIZE(request));
> +
> +	return ret > 0 ? -EPROTO : ret;
> +}
> +
> +static int xe_guc_log_vf_request_snapshot_ct_locked(struct xe_guc_log *log)
> +{
> +	struct xe_guc *guc = log_to_guc(log);
> +	struct xe_gt *gt = log_to_gt(log);
> +	int ret;
> +	u32 action[] = {
> +		XE_GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS,
> +	};
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_notice(gt, "Requesting Guc log using CTB mode\n");
> +
> +	reinit_completion(&log->vf_log_ready);
> +	ret = xe_guc_ct_send(&guc->ct, action, ARRAY_SIZE(action), 0, 0);
> +	if (ret < 0) {
> +		xe_gt_err(gt, "Failed to request GuC log snapshot from GuC: %d\n", ret);
> +		return ret;
> +	} else if (!wait_for_completion_timeout(&log->vf_log_ready,
> +						GUC_LOG_VF_READY_TIMEOUT)) {
> +		xe_gt_err(gt, "Timedout waiting for Guc log capture!\n");
> +		return -ETIMEDOUT;
> +	}
> +	return 0;
> +}
> +
> +/**
> + * xe_guc_log_vf_request_snapshot - Request GuC log from the VF.
> + * @log: The log object.
> + *
> + * If CTB mode is enabled, it will use the CTB method; otherwise,
> + * it will use MMIO.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_guc_log_vf_request_snapshot(struct xe_guc_log *log)
> +{
> +	struct xe_guc *guc = log_to_guc(log);
> +	bool ct_mode = xe_guc_ct_enabled(&guc->ct);
> +
> +	xe_gt_assert(guc_to_gt(guc), IS_SRIOV_VF(guc_to_xe(guc)));
> +
> +	if (!xe_guc_log_vf_supported(log))
> +		return 0;
> +
> +	guard(mutex)(&log->vf_log_capture_lock);
> +
> +	if (ct_mode)
> +		return xe_guc_log_vf_request_snapshot_ct_locked(log);
> +	else
> +		return xe_guc_log_vf_request_snapshot_mmio_locked(log);

What happens if a reset occurs while we're waiting for the logs to be 
populated?

Daniele

> +}
> +
> +/**
> + * xe_guc_log_vf_print - Request and print the VF log using the appropriate method (MMIO or CTB)
> + * @log: The log object.
> + * @p: The DRM printer to use for output.
> + */
> +void xe_guc_log_vf_print(struct xe_guc_log *log, struct drm_printer *p)
> +{
> +	int err;
> +
> +	err = xe_guc_log_vf_request_snapshot(log);
> +	if (err < 0) {
> +		drm_printf(p, "Error in capturing Guc log!!\n");
> +		return;
> +	}
> +
> +	xe_guc_log_print(log, p);
> +}
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.h b/drivers/gpu/drm/xe/xe_guc_log.h
> index 225e2e274cf4..c98d7f3ca653 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.h
> +++ b/drivers/gpu/drm/xe/xe_guc_log.h
> @@ -83,5 +83,8 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log,
>   
>   bool xe_guc_log_vf_supported(struct xe_guc_log *log);
>   int xe_guc_log_init_vf(struct xe_guc_log *log);
> -
> +int xe_guc_log_vf_request_snapshot(struct xe_guc_log *log);
> +size_t xe_guc_log_vf_size(struct xe_guc_log *log);
> +int xe_guc_log_vf_handler(struct xe_guc_log *log, u32 *msg, u32 len);
> +void xe_guc_log_vf_print(struct xe_guc_log *log, struct drm_printer *p);
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_log_types.h b/drivers/gpu/drm/xe/xe_guc_log_types.h
> index a38e9619c95d..cce96b35a7e0 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log_types.h
> +++ b/drivers/gpu/drm/xe/xe_guc_log_types.h
> @@ -6,6 +6,8 @@
>   #ifndef _XE_GUC_LOG_TYPES_H_
>   #define _XE_GUC_LOG_TYPES_H_
>   
> +#include <linux/completion.h>
> +#include <linux/mutex.h>
>   #include <linux/types.h>
>   #include "abi/guc_log_abi.h"
>   
> @@ -72,6 +74,10 @@ struct xe_guc_log {
>   		u32 overflow;
>   		u32 flush;
>   	} stats[GUC_LOG_BUFFER_TYPE_MAX];
> +	/** @vf_log_capture_lock: serializes VF log requests. */
> +	struct mutex vf_log_capture_lock;
> +	/** @vf_log_ready: signalled when GuC notifies the VF that log is ready */
> +	struct completion vf_log_ready;
>   };
>   
>   #endif

