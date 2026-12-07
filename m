Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60940606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WZbrN+9j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DE5C10E435;
	Mon,  7 Dec 2026 10:46:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E33C910E435
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796640406; x=1828176406;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=VrKi5E+QTJ4RA3RjdX8KR7Z74jt8CcgxsE/dj07sEg4=;
 b=WZbrN+9j0DH+THIG4Cg5nUX+2U5fl5+cJJxh7Hjm8vmO/+ZOBFOmBX0K
 MI6WV8WbqJsMXyGbpEZJavplPaqeYqVLq+mYpTllGxXYat7dGH+tjSVnH
 /Q1Z04aEbRr9wqr2jf6FghgcrEb36riVYWE3Bl2a9wob6hkmJyWEXK7I5
 NWGrpy9TidQfTYJG7YN5RvBGLMBOT9wfbY9BKQkqYLilcT69ny/6LV+LI
 w1apfXcFUR0A1sJNPkR2cECB0/PkIUL7Y3ToZWsGJaHK/WAb3sXQCgRB2
 PxaJeCBuEKCWSIIIBYTxo6R3OD4coI34sXMjDafBLYlGyr1I41PsmH0ue A==;
X-CSE-ConnectionGUID: /jw6oB/9S/CQUtSQXbviYQ==
X-CSE-MsgGUID: YoTLA/eVRuKokeE5DZWExg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5565219"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5565219"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:46:45 -0800
X-CSE-ConnectionGUID: PLryaeAyTmOABBG+LZFIRQ==
X-CSE-MsgGUID: EVIJMwu5ROSFp+m29bXfYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15255675"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:46:45 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:46:44 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:46:44 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.28) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:46:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H1uDcWHX5vYXkUB+cTS/taizzDWZxXUzJD3GPLyuHbLR8igmB4+/tBQtWFcZahp88/oWqjOLsBimPAesQktni1c82zrBG4ygL2RA+5L18OhZGkqbElyRpAEzNdeqNwHEh8f39jz7HXbR6D/SJB46eszhWhIn7qmwJ6wHQ3UJKtBt5aiJES5F+q/s0pcbjrYxYyz1o53kU8sDRXavWKitvD2Or49T6ke35QaKMx25Li9pg1u5N50RwPytQwRXcPm/lE0M628+5fVAZ6EO9dvoleLaymdHTFXE+ZRu8m7U7zSZuiPaPSxtjcpWDiAivL7/zeEKFWGr8I1HfDzZWgxoLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VrKi5E+QTJ4RA3RjdX8KR7Z74jt8CcgxsE/dj07sEg4=;
 b=qVvxa+4/9J4CqE2qGpDl1opIm9KypscYoWvIZzzHMeLkLh7aYdK/KjH1B8gIOGhXyytO33nzw1tAC/PL6zh0zjo7y8+DprdRFfOOwEqPJVCRFEWFPpQgUrnnNk3Rj/z+C1m/SAwvwJ/DO3GwkVRZa3PYgecVcaSufph0qF9gMTJUaHxC9BShW1hXcoGM3dkO4AYI2HaofDollrEy26j+PLFhv4QMWYKvIZFeFKOWeu8JeOV5CkPy7szTYuPEX1nxPOdmj90pKztDgIUhSl+0T/XXfXcepwOlOlCO3VuWvV1MO3RSNQkuTCIRWTrJbRO713UVlDtcC4yGZIT78K31dQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV8PR11MB8698.namprd11.prod.outlook.com (2603:10b6:408:205::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:46:36 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:46:36 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v1 00/12] Add support for VGPU profiles
Date: Mon,  7 Dec 2026 11:46:14 +0100
Message-Id: <20261207104626.649886-1-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0006.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::16) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV8PR11MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: 39726245-c7ea-4b5f-ee4b-08df544f5db7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|5023799004|6133799003|261009223027099003|261009221227099003|3023799007|18002099003|56012099006|10067099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: m32lu1h7QPsGf/UQhNQmWKNa0UIoH60Ke35PSp8fLtOW019G3YFHsZMpsOMbFWdOX68E4SwlVtkyz4hzvhDAVDVS0aojSnuMsm+GnoQGF4ZVwKDnpIojkJMnyEAS2t/TJpCtyJwwe5LPOUYIYft/HnEC4ndx+O3pv8eifACL+bViuGCSioB942iUO31CTbLRhnATwsUdIWwdD5Dj9xbbQefzMGs85tDYhxSzc6iBl0N7sO3m48W1L1rcPBXsvmC2YqKfxdZE58DEBX6o1F5ngmXuSoh41kfNVCjmcyc3XKYo5gn4rPINoDS9GFdz1ej879A1J3xIeye1xCRT4Hou/gZa4AzbCY1bG/016WpBpxkXSlAK4G7CXeyEAm+ZXqy+ADCV9Msmhgz4G8vnKQ2JyTZG/S1TCZIIIRaU/1/fZ+Of3cr5YYII3yL4FO9BB06U0b1R83e7/FBLInGV55q0cXfwAplcuxgXpv1HK4nEhDPRa+Gy7juMRg2bFzUKtZeF0e/yMAxFfP8dAZBmHB7dcmvmgVH/f6KpGzcUC6W606MoWgPXOwVMgbH8zO/CSBh5kp1liDZsckJ9mjSDKaYt4ZcdtWfpemrysdA2mQ6QI3/nFtCE1zrxMnoxkWMUw3GeEH6HrwTJAruS/y81/gPrW0qVJL1j1ft+Bi1FsQPsG60=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(5023799004)(6133799003)(261009223027099003)(261009221227099003)(3023799007)(18002099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z202T1ZIaWRGQjNNYUx4cDdjSklHSDZxUVpWa1cwaEg2Mi93WkZrMm1zWStE?=
 =?utf-8?B?dmdGZjJTL1JZUW1mck85aG0vd2hneXhoaHJLWGxFOUgvSUR2em5QMDZzMSsw?=
 =?utf-8?B?WjNIemdraytBOHVhYXZUNjdwS21VZVRpZnppaHpJVHV3Z0UzM252NjhJSytN?=
 =?utf-8?B?MVFiWER3Mksxc3h6WUF5Y0tlMGc3UUlOTGVHdnRPTEg4T2dxWWlxK25zR3hm?=
 =?utf-8?B?c3hCbG14VmYvWlZNWjBJeWVwdXFsQ2wrc0FSMzE4ditxRWZoZUJ0ZW9wSlJn?=
 =?utf-8?B?Zm02RllaSTViNXNMbDVCcU9FYldpMnd3Z0lZRmo5Si9sUHZpY2l3NlFNU25U?=
 =?utf-8?B?UHRPcU9RbmVNT3VJMjFOUTgvdDFaMnpKNE5iT2JWL0dZbkZsUGdockloUmpU?=
 =?utf-8?B?eHNjWUo4aStlbFFaOEg1UW9zdjNmeGJONksxdWttRGlOZkM0RWdDYXkwQUc2?=
 =?utf-8?B?TU4zaFVyTlVmSTBxdVk1TjA3OTdqU3NHVUx5dmk2N1dWTnJ0QUl2aGdWZWgw?=
 =?utf-8?B?VTJpN3hRSGpFRXpCRGQ0OUFJVndVT0o1NXdNQmc1c0REVkxrYW5YWWthQUhT?=
 =?utf-8?B?L0g2YUl0eTJLYzJvMmJzdnBiMWg0ZEdEcnNOYjNlK3FCUlBiaDV2MDl6OENC?=
 =?utf-8?B?djZqV0VVODQ4eTVhalU2TDFJaXhhNGw0WjhhNFlqclg1SW1WNlJORmlBVjB3?=
 =?utf-8?B?eWdTMnFkeFBNNDZHUjVieXhmeUZPcFJQVHJpaUNMMDJTMWhnMnhwdG9WOEUx?=
 =?utf-8?B?VUcwQU0xeldqNUQvaUkxeGU0TVdhWHV3V25nQnRIc1FKdjlzc2RZM2kvdVBr?=
 =?utf-8?B?dmU2TFVLZ2tKR1VTMjZYRXJYQmM3SVlGcFdUbWZDTUxTeVZpUE5hU2pBL0li?=
 =?utf-8?B?WTdCQTMzZ1ptL3AxK3ZIZkQwZjBJN3R1d1oxRVo1RXJEcXkwZ1hBblMyVjQr?=
 =?utf-8?B?cHF0dndzYXZuZnlKWmJwUjJRNlJaN0NYYVA4RDNyaEwzZWhzOVpyRVd1K1lO?=
 =?utf-8?B?Q2cvamdtdGN3R0RreTIreFlUY3NIcjU5Zkx4NEkyZytWSCtQKzdTeUVDNDlx?=
 =?utf-8?B?Z09CUjRvclBqU0VrWlN4T0RwcDRLbUhCWGR1M2trMlpnczNhNmtSdWVaLzVh?=
 =?utf-8?B?b0xNMUlBMlRnME56djRRNi92Yno3WlY1d1NzVjlveUZVby9CZkpxRVdYRnNz?=
 =?utf-8?B?UU9sMGZac0RweHdReGExdFNhL3Q0b0UxSnpBemNwdXgvNWtTU0p1Z0FqRTRX?=
 =?utf-8?B?K3pma1RFblhORVozNTlRd29wV2hUS2s0R3FYc0twQmNqZWtnUEwvT3k2ZlV5?=
 =?utf-8?B?RkFDZSs3VWNhamRhRThPcWtBTEkweU9CaE43a294bmVOUWNmdlMySzNJYVVH?=
 =?utf-8?B?Vk5wc0s5dUFScnpaQllERnVaV016MmxCVlJQVnBWWm9OT3ZsN083U0F6QnZU?=
 =?utf-8?B?Slc3VmtpTVpMR2xjWWZnWjdRRVNNc0JMcVljeFlFL0xYL2tBNTdNYU1iQno3?=
 =?utf-8?B?SnRKZFlhU0xEMGlPMXVqaG95R2QrYXRaTW5YUEpLdkVsYVVPbkJGcHllVXVT?=
 =?utf-8?B?Q0pmczgxNmJDSnM1WlB2S0pUMms1QXRqNUVnY01lc3JmY1BjOFNJaGdKS3ZN?=
 =?utf-8?B?VWZwbkVsT2xkM1pKMnl5ZGg5VWZVYm5NR2Nnd2J5NlRzNEFXQ2ozL0F5TVI5?=
 =?utf-8?B?WW4vOGovVnFUWU5QRlVZT0ttZkxnMC9FdlNzVCtRaTVGQ1Mva2MyZDFnMmZx?=
 =?utf-8?B?RThxcVFRME5MeUl2RnlyQ2ZDN0JTcG5RSjJzb0hyaFNlL1VINyttMG93ODJn?=
 =?utf-8?B?S2xqNTJEVEhYYlg3eVBnU1AxWCt4dUZ2dU8vOUkvenJ1VThZZ2RzRzc5bkNF?=
 =?utf-8?B?V0lJQ3JwcHlzYmFZeVhNNlNGUWk4QlBjSEJIZHh6QXdmQkF1N0ZXSzNlemlT?=
 =?utf-8?B?MFR3by9mS3ArU3pVVTk5WWpvTmNHOUQxUlZMYmw3NmVpbTlXYW9CT2NVNkph?=
 =?utf-8?B?MHhYVHYvQVRTbGtYWkwvdWgzd3BGcDFqN2pTR25RdjlrTEtOZjl6UWl2UEo3?=
 =?utf-8?B?NjlZUEV4ZVZjUEdVWEZ0Y0Y1V1BnZEdHWGQ5YmsraWpEOHloZVpxTlZSUmZm?=
 =?utf-8?B?Z2d3WVZ3WjJ3dklmMzJpWXNUOUZnMUVkaVdaeU5IRkpGSkpXdEs4bWVxNnhJ?=
 =?utf-8?B?Tld6T29PcFpDR0lIaS9udjI5dGRiY214ZXJjWlFRWVp5NUI1bmRHR1ozcXpm?=
 =?utf-8?B?bVlYc2tWOFNQUExxL3F5QWtpdUdJM1paVkltTEx3bDVSMTFjWUFtbEhsVE9t?=
 =?utf-8?B?VGh6MEhhUTRCalF0cmdjcU1FZmswMDIyMUZwU0xIRm44dFkxYVVDWlhpWUFN?=
 =?utf-8?Q?bD7friZNxEGHKfKQ=3D?=
X-Exchange-RoutingPolicyChecked: MHwHzMKJwBWd5r/CCJOa4BqKJQlx6z5swVzLzDqY6yhHNai3EuCcV3vn6ZYenSJuTnnOnk59y4rfHbLRD0RptPcGfgcgZTIf6tEg8ZF3IARRH3K7GoemjjwlC8Q8gwl6v8JXfR+1M/jaAoO6EXy7XDHrqiQ5zcGIYxaMtTUAsMOljV3lPcZNh5QR3iKXWJc/BCxGgPwrcAPgOpl3uuzAZIMF1G6bxtGzT8cl/EgbYbCdmCDjGPAhjXPsl5i3CVmsCR6b969ZODsqabUByP6D06g7l9UqYGuxlEFKzfxk5bb9+NI2+k4WlLUQQ+lrkLKEaDZdMZoDxWnK8aI/1tnf3Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 39726245-c7ea-4b5f-ee4b-08df544f5db7
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:46:36.2815 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zsD50QOZ8MHSSkkF+kbet31E5+zfkLg/YAfpXwUjqL+fK7YHLl30s4AgSL0/dZi40ECFS5irvuQgQNvHxSuKhKihoV2MkM3unGS2488aZzM=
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

The VGPU profile is a predefined configuration of the PF and VFs,
which declares how the SR-IOV capable device can be partitioned to
meet the expected performance of the specific workloads. Instead of
tweaking each VF resource and scheduling parameter separately, the
administrator can just select the profile, and the PF driver will
provision the PF and VFs using the profile and enable as many VFs
as the profile defines.

The profiles are not hardcoded in the driver. They are imported from
a binary blob, encoded as KLVs, as almost all parameters are already
defined as GuC VF config KLVs. The blob format is versioned and a
single blob can describe profiles for many devices. For now, the blob
can be imported using the debugfs:

	# cat profiles.bin > /sys/kernel/debug/dri/0000:03:00.0/sriov/profiles_import

The available profiles are listed, and can be selected, using the new
provisioning_mode debugfs file, together with the existing auto and
custom provisioning modes:

	# cat /sys/kernel/debug/dri/0000:03:00.0/sriov/provisioning_mode
	[auto] custom VGPU_1 VGPU_2
	# echo VGPU_2 > /sys/kernel/debug/dri/0000:03:00.0/sriov/provisioning_mode

Selecting the profile disables any enabled VFs, unless any of them is
assigned, provisions the PF and VFs using the profile and enables the
VFs. Once the VFs are disabled, the mode changes back to auto.

The blob format and the profile import are documented in the new
Documentation/gpu/xe/xe_sriov_profiles.rst, and the import is covered
by the KUnit tests.

A follow-up series will allow to provide the profiles using configfs
and to select them using sysfs, so it will also work on production
systems without debugfs.

Michal Wajdeczko (11):
  drm/xe/pf: Introduce VGPU Profile
  drm/xe/pf: Show VGPU profiles details in debugfs
  drm/xe/pf: Add new provisioning mode
  drm/xe/pf: Enumerate provisioning modes
  drm/xe/pf: Provision VFs using VGPU profile
  drm/xe/pf: Reconfigure VFs using VGPU profile
  drm/xe/pf: Define VGPU profile KLVs
  drm/xe/guc: Update KLV helpers with driver KLVs
  drm/xe/pf: Prepare to import VGPU Profiles
  drm/xe/pf: Import VGPU profiles using debugfs
  drm/xe/pf: Allow to select VGPU profile using debugfs

Piotr Piórkowski (1):
  drm/xe/kunit: Test VGPU profiles import

 Documentation/gpu/xe/index.rst                |   1 +
 Documentation/gpu/xe/xe_sriov_profiles.rst    |  26 +
 drivers/gpu/drm/xe/Makefile                   |   1 +
 drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h   |  48 +-
 .../drm/xe/tests/xe_guc_klv_helpers_kunit.c   |  19 +
 .../drm/xe/tests/xe_sriov_pf_profiles_kunit.c | 960 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_guc_klv_helpers.c       |  90 +-
 drivers/gpu/drm/xe/xe_pci_sriov.c             | 100 ++
 drivers/gpu/drm/xe/xe_pci_sriov.h             |   8 +
 drivers/gpu/drm/xe/xe_sriov_pf.c              |   5 +
 drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c      | 291 ++++++
 drivers/gpu/drm/xe/xe_sriov_pf_helpers.h      |  14 +
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c     | 917 +++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h     |  34 +
 .../gpu/drm/xe/xe_sriov_pf_profiles_types.h   |  76 ++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 257 ++++-
 drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |   2 +
 .../gpu/drm/xe/xe_sriov_pf_provision_types.h  |   8 +
 drivers/gpu/drm/xe/xe_sriov_pf_types.h        |   4 +
 19 files changed, 2833 insertions(+), 28 deletions(-)
 create mode 100644 Documentation/gpu/xe/xe_sriov_profiles.rst
 create mode 100644 drivers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c
 create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
 create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
 create mode 100644 drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h

-- 
2.34.1

