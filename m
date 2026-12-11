Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8557B606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 13:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iB1/WZy8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DE9A1133BF;
	Fri, 11 Dec 2026 13:19:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF3A01133C9
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 13:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796995188; x=1828531188;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=Obyi5V2iJb6WCzkyk7VgLwYb5eIkgx3q2m0K9oILYy4=;
 b=iB1/WZy8+7xA+uDXduVaUcE9EB19T7bTlj+YNm25pBUcPN6BiSi6t22F
 ByNl5fModvLNaIPzgMDHQpgPC+QEFshXOU15yfrQcVM5wJTNyETr/RRVX
 q08rWOZtmqyAe55pozzd8ouj0jv+kRP7OZYY2CoL+EPdt3ohfSDtN1Q+F
 7JR5bddRKSd53sAZ97NcH3R2ViZdnCdYuqxj+CGQrAwIx9U4ibUz9/qLE
 8ke6xHBRzYb4wpJtaVTvrIRT14r0V1bPT6cxpo0n2yr/1w5v99keM3mWr
 AgH3kXLdTrcfDFaN5eL4DtB8VV0Fm6kAAR7QyiRSewSLeR3XAs+/OJchH g==;
X-CSE-ConnectionGUID: iTNBDhi+RvmpD6AwdVRNaw==
X-CSE-MsgGUID: 2QSk3B2eSPKMrnkjbNG+Hg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5963928"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5963928"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 05:19:47 -0800
X-CSE-ConnectionGUID: LIeiKq37QtmzVoo9x6GKIA==
X-CSE-MsgGUID: opeLHCwfQ82Hjw++2qRqxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15986165"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 05:19:47 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 05:19:46 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 05:19:46 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.3) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 05:19:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sc2vdQGRhTE7fcjHOe/bD4TAaqO4t/lGNHqSvt7E39ZgKZ3mdk5rF+cDK7dn2a0wSnTuTYyV32Hz6juhxUc0bySzCn9CnO9bgdk9wZVozKg2OiFUJzFlqW/L9ahNJELeBn3vw1L82AhfR2xBhDHEkCOOxoxENNlZrvwQVZczCphJPLQI2FZ+hDbbunPrcbS2Aqv4zEdNlFmZwVdQCtT14JQQv0+nsFN4AA2t8ZC9T5TLqMR3VsNEM2TFsBAqOUbxnUDaAMnaW3K84EhJHRC/oNlcR5sbQZ7gB78q1opIdzPWyH9LEKVBu/RqewKywc8FBKjjzh5T4Q+npHolOG7T6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Obyi5V2iJb6WCzkyk7VgLwYb5eIkgx3q2m0K9oILYy4=;
 b=jeGTfdoA+W6F1CaqUTeuhKCfIRyFNTEVfKBnT8py/Vf8XIuuzrV9ma5yhY2X8/Upk88y0UVP1XD0bsuq6f7qiylQFLUdLB5PNu2jyjM0tslcwicmg8HnBiaKuQtSbBVUFxGT2Q03cFAHXuu6PDeJljBuAxYXiwxqRGdK5dAF9CdSApERq4+HwjtTLS3FB5t7jc1oJrwRraWwpJK2eEjY/79hnRQfvRB6x5DcEUrr6jz5dEryNLza1cAfOOmLrmb4d4k7YF2i9r9mS0oOT+CfL247yIM4DG6hHQON5/IYgdexHJgHLeDZgxuwUoQmZZJkSW84zLnoXUhCOzhz+ccRKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 MW4PR11MB7104.namprd11.prod.outlook.com (2603:10b6:303:22e::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.11; Fri, 11 Dec 2026 13:19:39 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 13:19:39 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Rodrigo Vivi <rodrigo.vivi@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Badal Nilawar <badal.nilawar@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v2] drm/xe/hwmon: Remove registration_lock
Date: Fri, 11 Dec 2026 08:19:35 -0500
Message-ID: <20261211131934.2929766-2-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0138.namprd13.prod.outlook.com
 (2603:10b6:a03:2c6::23) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|MW4PR11MB7104:EE_
X-MS-Office365-Filtering-Correlation-Id: 1714800f-0709-4427-38c5-08df578968aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261022113327099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261009220027099003|261009221227099003|261009223327099003|261009223027099003|261009221727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 0HLq9Vo9GrcsSXbVIGJTODsULgLxxxcBXjZ1c/Pg8QhUaKrV2ZdpFfwR2+u01q01qKj2oNswkvBVkPjZE51/SQc8h2NQ+aB2wLCKyhpCOX6b2elr1gc4u8CGvRRfSYHHFEJVcKrs1EfFRVMRNWIub7aREpn/64I2eD+/qfzhTBbMnvVRabryi7LKCUivDkzs+IhWwUMFADDINeAJWPRrh2AcCVU3OWAxgJ6Ks8G2WY5jajPXkVcPPCNsK5gqxLGF2Qy3k3NxJ2866/CmdGhAM2xW9FL61ebnCcSZC+pVsK6xO7C46lZ6VVCipil1wroC2USfTQcFOcc/uUCeIOXioY8PT9xxe3fmtAM16UcCur/wDW3L051eaxWukB00qH0w+vbgJhqz/UUh1aS0CE3xTUkTmf+oeXJbn/noSr9HcIlHYwY3U31P8k0uYC43py41rAdRaR997feIl4pErQUEGNj+muVXVv3eLF+wSa4PZNKDGUOjQAJozyEa5muNLpA2VcHjhiu1ObvdclAhlvvHt5YNH/8UVAdFZxnWAU+W8nlcNImDMJXO15pNj2z81FtRUCFQD9CASgQsvgkA4meTrD6fNbNQ/rNSiCrz8QGh8464VTR6e/qEq0ID/0ixzAajPXXP0kbG2HgquZ75igcnnV/WLNGBT9rEZ7Nno/9Ye+Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022113327099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009220027099003)(261009221227099003)(261009223327099003)(261009223027099003)(261009221727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cUgrNS9mV1NUdStzd0VhdTlLVzBIYlUvOEI3ZHFuTUpFOFNqeXZ2WmxqVXR2?=
 =?utf-8?B?d3NUQnNEcjdBb04rYVh6RUhETUkwUEVKTUFmVDFvQWVaN0NaTEFLZzhYT3Qx?=
 =?utf-8?B?QjYxaThNR0hpSVhxUGozcXhKeGErazEwNkVOZE5uZE0xT1JKcHA2Yjg5dkNY?=
 =?utf-8?B?QTZLSlUrcGRISTRKMno1MWhWa1NwOEQwT3hCKzZJSUhEQ1dmTW8zenV0T05y?=
 =?utf-8?B?dWQ5MDFQTHVoQ3RYenJ4dGVEaTJDQnA4ZFVqbTJpUFo1UkFxMktKNklteFlj?=
 =?utf-8?B?VGkwMllhOEo1ZHpiWmpDcHprOVY2YzluM3BDWTVSTVhvbkFqZ255ZGRsazV6?=
 =?utf-8?B?bzNBWmVYSTM1UVYyZmdVMDh3bWYyb1poZ2ZrQ3R3SmQxQ3dmZjIxaUd5b29i?=
 =?utf-8?B?VDZDdTJrcDNKcWNkNHNvM2NpUVFvOXhJdWJ2VDc5YXBMUTJnaGs5bHVVQmlp?=
 =?utf-8?B?QnEvdnRwMmJuU0YreWRoRExHTVhLcE1HTHlEc0p3RGpRV0E0S0NoM3diUC9S?=
 =?utf-8?B?RXZnYW9JRC9ldkxyUmsvc25jMjA2Ui9HVVA0NzJKTFc2em9zbnNJTW5PeGdw?=
 =?utf-8?B?UGtaLzRGb3hXenBmWHA3dmhjR0RlRXhWL1AyZlJRU21VcGl4UDNvU3V5U3F5?=
 =?utf-8?B?elpkWkNMekdxMk90aGZOK0RnN0F3MnVUUVIvR3RvUnFtSHl6MDJXeDlHQm9Z?=
 =?utf-8?B?V2JoNC9CUXdVRXhCNE5aamNOWkFqUXV5ai96VFNSNWJwcFVndk1UU0tDZXlo?=
 =?utf-8?B?bEVLd2lvaE1kVGVvRW9aVVNaSXJBOW50amprWUU1TWwwK0lYRDVSaWpzK29a?=
 =?utf-8?B?d0o5Snd0ejgwc3h0alkvOXZ3emFHYW1iRCt4K2ljOXF2cy9iaU5oTng2cUZM?=
 =?utf-8?B?Q3BLQU1nZ2lIWnBBTkx5MjZkWVVkVHFIRWgrZVdhMVdWUGpSdGwrRDF1Zkli?=
 =?utf-8?B?OGhsWkxyOGhzRE4rejhjR2dSNlhKR2NYTkxWcUhIeXcrOStRandySTNON2lK?=
 =?utf-8?B?dFlMZTBJdTJsMWpYUzgxcUxXTGx0RFNKbXUzZW9kVThUamJIMUhmSnNSWCs4?=
 =?utf-8?B?SVVnQmV0QmFqL1JWcDFyWTlORDVxK1d2VVk2Ky9Hb3Q2c2FZVGpjUUQwb0Rw?=
 =?utf-8?B?eFp3SmY4UnMyZ3lXanl0ZkdkSldXOFlFeUp0cEJkakRvdHpFUWNxeWxENS9U?=
 =?utf-8?B?V0lUNnJheDJLc3pPNlhEY1Iya0RpSjl3VWJnd0FZeDNMZ3ZYeHZCN2xldURm?=
 =?utf-8?B?Z2VmR21jMEY5VHRvNGxacGRiNWNtcnczaGR4c2NvaUl6V0hNUXd6S3pFMndY?=
 =?utf-8?B?NUxlZU9LNE8yZmllcmtJWkZxcmlKY1NEbThRcDlxVTlsTGZXaUFoRm04a1Rt?=
 =?utf-8?B?VjFZNmo0NU43OVhFTWtGN3NNZDg3dGs5WE1KVFhCZVJhL3NYZVd2Mm1QYWZQ?=
 =?utf-8?B?amVpNlFQd3hnYjhqWmJqMVdQdGU2MjNiK3kyOTZhdnk5T0NJU1ZqZ3pVTk4w?=
 =?utf-8?B?VTBYMWRVRkFiTXdyeXkrZFIwSDU5bzBQcXZiOElVdkEwZVY4VzZrZDIrSXZE?=
 =?utf-8?B?cGN6V25JQWJ1ek5DT0wwQXVlZDZGVlUralNlM2Fvdm42M2xWOGYvU3hOc21Z?=
 =?utf-8?B?ZlBHMmNqSDFkcSt1ZWxIMW9QZ0k4L2xDaTlrODBQQjFhQnQweFBhTVM5ZkhV?=
 =?utf-8?B?azhnTEg4ZDBFY0ptZ0tXeVZmbVV5REMzenpKRm9aeWpKRDQvWklQT0xJUUND?=
 =?utf-8?B?M3YvTGNPbGZmTER0SlhGYkpyNjBKQWwzTUNPYW1NYnVaMmhRbnpmRWllWEho?=
 =?utf-8?B?eS9YT2s3QUNyTC8zTU9Cai8ySGhXQ2FJY0piWFByQmJVc2szLzJnVlJLSTBj?=
 =?utf-8?B?SUw2dW5uMTdmZWlBMEZGcVphb2gvM1F6d28vT0pqS1gvRTlrYm5OMEoyM0xk?=
 =?utf-8?B?bDhQNmpXdi84RE45SEdHZHJGV3FMbXRjWDc5OFVNTitNR3VUdWlmQmxBV1p4?=
 =?utf-8?B?L3piUVIwTlQrS3RQUEVzVXNDRXo1N2t3T0RPc1N6cUVTWThkM2hJMjNJbDNs?=
 =?utf-8?B?UnRENjJmVHZlcHNoSlA5TG9QZHJtS3kvLzNyQjhyK2tybjc5cHpieUl0Zlhx?=
 =?utf-8?B?ZUhZVXJtQVFlUWtWeXUrZDhNbHNTMlg1cVJmb1huVGRVTG02ZmhwQ0lDS1hE?=
 =?utf-8?B?enF2d2ZrZFUxSXN0M0ZwUGR3Z24yVHBwYmZFVmJKeW5JSUVwUVdNT0x5OWFz?=
 =?utf-8?B?Wjl0enFBZy9nOEdPZnJHTC9icTZHT3dEb0dDZnUvdFAxUHNIbVU4OGlMeld3?=
 =?utf-8?B?dEY3ZDlBallTaXlnckxrTjdNRGZ2V3VHWHduck9JRnFJWG1mcVFEZz09?=
X-Exchange-RoutingPolicyChecked: Hqeylod4wPUZ4kRArcxDe6u6v/4t3zlZGnQ1Kud5FHJ6DXKgOgkPiGLoTGpjomugVNrhJ9QDSo/eJRDH/2XFQODWRyqCfiXv4f7Kn4qYlZ6b9voGWimNg0A2wbyHaEGj6zXKSDGM4G9fyfYNidGgn1fA4+N16vtI6Pv9HAzJE1XF5tay5A0lt9xIxPoww5vU+sUiGmv9nA7W3elVPluUC/AuJq7M1DBnQdi9n57J/b+89ayUeaPM91sqK6BXpsrDZ96OJy0WnoQIZG9ED4T90X05CX175kB0OqvPRCnAvSbj6ZCW7wGmZGshgHmdbvwmC/CGBk4/tGzlcX+LxIsSYA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1714800f-0709-4427-38c5-08df578968aa
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:19:39.1192 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PQOozMH+y2Lf5ScG+eY8pN3fjXd/+0gw+uOYMivPTRXpFDDeZdqK9PxyCnkg1kdCMMAie5Qahmd47s74qz4XVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB7104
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

registration_lock protects code, not data. It is held across the whole
registration, which allocates memory and creates the sysfs files, and it
is taken from runtime suspend, so lockdep reports it on BMG, in CI on
xe_oa and xe_pm tests:

  kernfs_iattr_rwsem --> hwmon->registration_lock --> kernfs_rwsem

and on a B580 with xe_pm d3hot-basic-exec:

  hwmon->registration_lock --> fs_reclaim --> xe_rpm_nod3cold_map

The only data it guards is the state of the late binding work:
fan_refresh_pending and fan_worker_poll_count, and whether the work can
still run after the unregister. That state does not need a lock, the
work owns it:

- The probe sets it before queuing the work.
- xe_hwmon_suspend() cancels the work before setting it, and
  xe_hwmon_resume() and xe_hwmon_suspend_abort() only run after
  xe_hwmon_suspend().
- xe_hwmon_unregister() disables the work with
  disable_delayed_work_sync(), so a running update finishes, and it
  cannot be queued again, without checking xe->hwmon.

The fan data is still protected by hwmon_lock.

v2 (Rodrigo+LLM):
 - Drop the outdated comment on the drmm allocation (Piotr).

Fixes: 558c61e8b049 ("drm/xe/hwmon: Refresh fan data after late binding")
Cc: Karthik Poosa <karthik.poosa@intel.com>
Cc: Badal Nilawar <badal.nilawar@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_hwmon.c | 57 +++++++++--------------------------
 1 file changed, 14 insertions(+), 43 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 152699801e05..a914c64caea5 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -364,8 +364,6 @@ struct xe_hwmon {
 	struct device *hwmon_dev;
 	/** @xe: Xe device */
 	struct xe_device *xe;
-	/** @registration_lock: serialize registration with late binding updates */
-	struct mutex registration_lock;
 	/** @hwmon_lock: lock for rw attributes*/
 	struct mutex hwmon_lock;
 	/** @scl_shift_power: pkg power unit */
@@ -390,7 +388,12 @@ struct xe_hwmon {
 	struct xe_hwmon_thermal_info temp;
 	/** @tjmax_fan_control_state: saved TjMax fan-control state */
 	enum xe_tjmax_fan_control_state tjmax_fan_control_state;
-	/** @fan_post_lb_work: polls for fan firmware provisioning */
+	/**
+	 * @fan_post_lb_work: polls for fan firmware provisioning. It owns
+	 * @fan_worker_poll_count and @fan_refresh_pending: the probe and the PM
+	 * callbacks only touch them while the work is not queued nor running,
+	 * and xe_hwmon_unregister() disables it.
+	 */
 	struct delayed_work fan_post_lb_work;
 	/** @fan_worker_poll_count: polls since the fan firmware check was queued */
 	u8 fan_worker_poll_count;
@@ -3012,7 +3015,6 @@ int xe_hwmon_register(struct xe_device *xe)
 	if (IS_SRIOV_VF(xe))
 		return 0;
 
-	/* drmm keeps this state alive until late binding work is gone at device release. */
 	hwmon = drmm_kzalloc(&xe->drm, sizeof(*hwmon), GFP_KERNEL);
 	if (!hwmon)
 		return -ENOMEM;
@@ -3029,12 +3031,6 @@ int xe_hwmon_register(struct xe_device *xe)
 	if (ret)
 		return ret;
 
-	ret = drmm_mutex_init(&xe->drm, &hwmon->registration_lock);
-	if (ret)
-		return ret;
-
-	guard(mutex)(&hwmon->registration_lock);
-
 	/* There's only one instance of hwmon per device */
 	hwmon->xe = xe;
 	WRITE_ONCE(xe->hwmon, hwmon);
@@ -3089,20 +3085,11 @@ void xe_hwmon_unregister(struct xe_device *xe)
 	if (!hwmon)
 		return;
 
-	/* An in-flight late binding update finishes before xe->hwmon is cleared. */
-	mutex_lock(&hwmon->registration_lock);
-	if (READ_ONCE(xe->hwmon) != hwmon) {
-		mutex_unlock(&hwmon->registration_lock);
-		return;
-	}
 	WRITE_ONCE(xe->hwmon, NULL);
-	mutex_unlock(&hwmon->registration_lock);
-	cancel_delayed_work_sync(&hwmon->fan_post_lb_work);
 
-	/*
-	 * Sysfs callbacks may wait on hwmon_lock held by a late-bind update
-	 * that needs registration_lock.
-	 */
+	/* Wait for a late binding update, and do not let it run again. */
+	disable_delayed_work_sync(&hwmon->fan_post_lb_work);
+
 	hwmon_device_unregister(hwmon->hwmon_dev);
 }
 
@@ -3123,9 +3110,7 @@ void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
 
 	cancel_delayed_work_sync(&hwmon->fan_post_lb_work);
 
-	scoped_guard(mutex, &hwmon->registration_lock) {
-		hwmon->fan_refresh_pending = !runtime || xe->d3cold.allowed;
-	}
+	hwmon->fan_refresh_pending = !runtime || xe->d3cold.allowed;
 
 	/* Runtime suspend keeps the fan tables unless the device enters d3cold. */
 	if (runtime && !xe->d3cold.allowed) {
@@ -3181,16 +3166,14 @@ static void restart_fan_refresh(struct xe_hwmon *hwmon)
 {
 	struct xe_device *xe = hwmon->xe;
 
-	mutex_lock(&hwmon->registration_lock);
-	if (READ_ONCE(xe->hwmon) == hwmon &&
-	    hwmon->fan_refresh_pending &&
+	/* Called after xe_hwmon_suspend(), with the work cancelled. */
+	if (hwmon->fan_refresh_pending &&
 	    (xe->info.late_bind_mask & BIT(XE_LB_FW_FAN_CONTROL))) {
 		hwmon->fan_worker_poll_count = 0;
 		xe_dbg(xe, "restart fan firmware provisioning checks\n");
 		mod_delayed_work(system_dfl_wq, &hwmon->fan_post_lb_work,
 				 XE_FAN_WORKER_POLL_INTERVAL);
 	}
-	mutex_unlock(&hwmon->registration_lock);
 }
 
 /**
@@ -3272,13 +3255,8 @@ void xe_hwmon_resume(struct xe_device *xe, bool runtime)
 
 static void xe_hwmon_refresh_fan_data(struct xe_hwmon *hwmon)
 {
-	struct xe_device *xe = hwmon->xe;
 	int fan;
 
-	guard(mutex)(&hwmon->registration_lock);
-	if (READ_ONCE(xe->hwmon) != hwmon)
-		return;
-
 	guard(mutex)(&hwmon->hwmon_lock);
 
 	if (xe_hwmon_read_fan_control_info(hwmon))
@@ -3329,35 +3307,28 @@ static void fan_post_lb_worker(struct work_struct *work)
 
 	if (!(status & V1_FAN_SUPPORTED)) {
 		xe_dbg(xe, "fan firmware does not support fan control (status=%#x)\n", status);
-		mutex_lock(&hwmon->registration_lock);
 		hwmon->fan_refresh_pending = false;
-		mutex_unlock(&hwmon->registration_lock);
 		goto out;
 	}
 
 	if (status & V1_FAN_PROVISIONED) {
 		xe_dbg(xe, "fan firmware provisioned (status=%#x); refreshing fan data\n", status);
-		mutex_lock(&hwmon->registration_lock);
 		hwmon->fan_refresh_pending = false;
-		mutex_unlock(&hwmon->registration_lock);
 		xe_hwmon_refresh_fan_data(hwmon);
 		goto out;
 	}
 
 	retry_reason = "fan firmware not provisioned yet";
 retry:
-	mutex_lock(&hwmon->registration_lock);
-	if (READ_ONCE(xe->hwmon) == hwmon &&
-	    ++hwmon->fan_worker_poll_count < XE_FAN_WORKER_POLL_RETRIES) {
+	if (++hwmon->fan_worker_poll_count < XE_FAN_WORKER_POLL_RETRIES) {
 		xe_dbg(xe, "retry fan firmware provisioning check: %s (ret=%d, status=%#x, poll %u/%u)\n",
 		       retry_reason, ret, status, hwmon->fan_worker_poll_count,
 		       XE_FAN_WORKER_POLL_RETRIES);
 		mod_delayed_work(system_dfl_wq, &hwmon->fan_post_lb_work,
 				 XE_FAN_WORKER_POLL_INTERVAL);
-	} else if (READ_ONCE(xe->hwmon) == hwmon) {
+	} else {
 		xe_dbg(xe, "timed out waiting for fan firmware provisioning\n");
 	}
-	mutex_unlock(&hwmon->registration_lock);
 out:
 	if (active)
 		xe_pm_runtime_put(xe);
-- 
2.56.0

