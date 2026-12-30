Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D37606A335
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pprudlpc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1286010E221;
	Wed, 30 Dec 2026 09:42:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 785C510E52A
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 09:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798623718; x=1830159718;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=Sbj3tTFLh7EapK/ZE59VMkjYELP61zl9vX8yi1WG8vk=;
 b=PprudlpcZvcAAMOIUC2CcismD4ahbNO+Bd/iK4DbqYYOFU89e1S7Wwmr
 BMKjq2i/KFtwRiW/uEKmzg97aCfglBg1ju3gOHSbQYJWMQqXxvucHZb6v
 15lgg8sul8Jt/eTJmGr3SJ+vmD4QHhZM8hA6A71HOMZ4/pyynoxbhjnUK
 CqBK8mpZ5Fj9/x9cTpqMPLzpqZUzw/Tb7zKa/kNXUngagFsG08HtCX3UN
 D4/3PahCMcWHX81EiYpoPVrmXJbXEiXTQIlCWT0ciSTkRvblqy8l5/zZO
 Spyv5C3GuOEfxKPmYjogwGRy1AOcn58lS7XUwI5dsa0H1RaRh72DRCVge Q==;
X-CSE-ConnectionGUID: Ni0MpCluRnm8mHWpX05Q2A==
X-CSE-MsgGUID: 23vYZXd9Rn2QrM0hTkbbaA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7465229"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7465229"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:41:57 -0800
X-CSE-ConnectionGUID: wi/RiGaKSOye42ygeCBqbw==
X-CSE-MsgGUID: gnhYdo0bTvKtAaImJ1a6JQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20816787"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:41:56 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:41:55 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 01:41:55 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.48)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:41:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Iv74rRXGpNDVENpz43W4Z/ghJ8ggNriVMeRCrbI2djU5J80wLpIapE/wTRMqKf0req8AfeBsetvAMbJDnULtoNV2Ed4iqob6wVXi4N6C6k3KatU9R5glAP8nNiHPPQ9xlJaWRNcL5GeYhD4/8/K59OKFA0OPvhbu3q47Gr7L1oZeE5Sr1PYWIOthSbTAnF6rmwiupRAr3+Va3NA1ngKtpe4AuUHVfNiRX7swTQR+jkezPJ9kL6JDcBGphPoiNqOvttvVzp9uyS8/DkfoChG7sYTgayk8rFmFxpSjfWnszqjSO93WboEb0Kuz2C9vYZYldhwAOGU8lyDXMIG2rjmkDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sbj3tTFLh7EapK/ZE59VMkjYELP61zl9vX8yi1WG8vk=;
 b=g7+DtjnlHapzzcFLw/xZWqFgSa2KGAX5LJWeew2wGO5EBeSwUorImnkYfeuUfEeDQyGmB+zx/LRh22OL3iFD6cKnvgYTJaNy9nB51YAZY5Xn91RhLcW1hCv0+ytY7E260yMvtHwMYO7h2iyRKYeMv3WMo0mmYli3Yut1dSEIBg7hCR6ZMxw87AXSu5wW7KWZlNRxhmDdCgGMPwwE2mZp1kFOE7BR8UQPrBPnlrnqvJKI2DdnzsQqsAIN1zEYy1c2jj/v8EKc7YM6qX4bYsLf+W4nYh6gncH8HEYi+2FUmvDJSf7v1/fzRY1BYHgYx1sKkJGRxZYAu3+X3ZzkistKsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CH8PR11MB280672.namprd11.prod.outlook.com (2603:10b6:610:32d::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 09:41:47 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 09:41:46 +0000
Date: Wed, 30 Dec 2026 10:41:41 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>, =?utf-8?Q?Micha=C5=82?= Winiarski
 <michal.winiarski@intel.com>
Subject: Re: [RFC v3 10/11] drm/xe/guc: Allow VF to process error state from
 captured list
Message-ID: <20261230094141.2dhyf3hlc62wufww@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-23-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229112745.3342836-23-satyanarayana.k.v.p@intel.com>
X-ClientProxiedBy: TLZP290CA0010.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::9)
 To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CH8PR11MB280672:EE_
X-MS-Office365-Filtering-Correlation-Id: baabc462-832b-4eba-2a98-08df66591ef6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261022075727099003|261009223027099003|261102123227099003|6133799003|4143699003|5023799004|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: XiUto5LEFrVHgO4NJyXVOOSYlqQ/subqDV8QFQry8bELtKP4vCkPCCJWjTMD9CaPzIswX/bhRQq5nf3O1FQLe0Nxli4uQ1MsZJniI38qJB+vslG3oGwgjxZUX3ZlAevI6eVg3X0tocBhlmKeedcPRUUqaoZSOrkOnvvx+ROAKSpyev1prODHHds9yMwDGfmdQ1bjn3cb93GmNHh7ZsQ4j1KokY/VYNoKg577oLy9iweWFDZtahKJTid7RRHMsOUdzzn9RNbw8PNHyj7m3sdrSICZalkzE+7er9TkxRdTLfaXwvf8cc0nu0MZLGKDeJQnLp9Zsn5rzG++bXO7i4Jmze7Vb1yYYRBHk1HtyVdSovDWVUtWOcPvUcm5ybJRg7LR0u7RSA3bhthd0eRlCt9gA7g86AMXpXYB7MN//FuVKWSo54TUkwBQOOIo1owiiuW60FYV2FaoD5fyqqHYFgO/lYvjqjNuJsC8/T2FwPlzF5zMu3lPFQuBrlKgwkL9/nwLa3Yai67rmZ5sUemtoXnQtRO6IIeMzyGHtphRn+NwjfhtBo/dSHvbDm8/bVGOmSEGk/WUqTIKWB52xJl9vl1YIVRqTaJp8kSawJ/eX5YdC/AGbhgJQmpnT8sa5Jut0jKEDl7QomnFPDU8nZwbPXqYQdjsUxl0npOp7Hxrjuwssj0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022075727099003)(261009223027099003)(261102123227099003)(6133799003)(4143699003)(5023799004)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b1ZMZHg3cWI2NCtwWFAvV3JkS3o0Q3ZJNWJIYzNDYm12VlU2U0xMY1V0cjNt?=
 =?utf-8?B?RGhrQlZqUmM3emtlQS9qc1FIY1VQWFFPTzhPMFZwM0hHeDAzYWZ2a25rZEdJ?=
 =?utf-8?B?WXUxL2VFQm1Fc01MN0gwN2xIOFduMVVraGxROHlwbkZnQ1J2b2JyRVg5MG1o?=
 =?utf-8?B?dzNzUnh5NW90TjI1YWVybWN2MEV3cXQveGNwRzA0VEsrT1VEcVVtWWl0YWls?=
 =?utf-8?B?NnNnNDA2OHRnOERaeURvQ1I3OCtRRlM5blZ0UGpYdzFjZjhhKy9SUDNWb3M5?=
 =?utf-8?B?ZXdUY1FhRVdENFJLSFc3bjZkMmtmdEdzMEM2ZUVqYVVOcTQ5THhOcnVhUk9H?=
 =?utf-8?B?RlRBYjFodDJENGQvdUMwOUwrMEgyU3N2WHlscXpXTVhCRHIvQWpnR3JlcXZi?=
 =?utf-8?B?VjVXTU1raGxCdkIrQ0FSckVZa0hBWFZ6aVNKenNnbkpoeGh5Qy9SMlRXNzE0?=
 =?utf-8?B?N2dRWnhrdFJaaThJWXNKODNWcE5kaDl1OWZYTGhudThoZC8xQ2RaSkpMWmto?=
 =?utf-8?B?RUpZUDdUb2VKTy9mUGZPc29BK0JpWGhCQjJ2Z2RCdW4rYi9CL1JVYzU3RVJQ?=
 =?utf-8?B?Sk1laSt4bjh6TDFXQ3d3SzJhNTg4QjJtVUY2YXFQUWxaT1RwTk1KbnovVDBx?=
 =?utf-8?B?alFVMGRpVlVlTzAxcUorb0xPL0djeVdwM2VQbnZDZ051eVE1ZnVNT1FoNktW?=
 =?utf-8?B?Y2tObnlmNWNzZFEzaFQ2bjB5eWsrNmlXQUxoL28xTkVYVlBmYlUzNVFnRDlV?=
 =?utf-8?B?bjlGWEZWbjcwanZsNEgrWnhiR3JxR3F3ckRhdXpBMUgwWFBKeHBCb1VtZGh2?=
 =?utf-8?B?aHArZWxmM1RaMkxobzlLSnR0ZklmYVRWUHdRTEpxbGhPNEhkYXF5alJuN2ps?=
 =?utf-8?B?Vm1LckpaNVBSdUNMdXlmZzlHMVFVY2tUb0V3NElqM3NHQ1hCWnhqMXM4MGxK?=
 =?utf-8?B?dGVCRkxYWkhKckpJUCsvQm1wRWw1OHNBTGNjUDJBeVJjMmsycGptdkVwWTNn?=
 =?utf-8?B?cUpHUWZzazlGajB0dmJQNjIyLzNhY0dmNlVsL0pKUmxReGF3VUd5ZlM1QjBj?=
 =?utf-8?B?MjVKUVZMUGxsTlorQTRSMDYxeFFqcFJlT1JuTldHSjNLTzFwYU00YmlzcXdP?=
 =?utf-8?B?SUF5OE42RmZTV2l5SXl3S2dwZmttdEVjMGlkVXhkOXdrREp4ZFgrNTRUWUJ3?=
 =?utf-8?B?aGxOQllWcDJ1MWVMeW9uQnlCQmFZS2laZGtSdzRpK01XdklKaGozMDdwM0cz?=
 =?utf-8?B?MDV5dGMxK0lWSU5uWHM0N1YyV08rMFFHTk5sL3hIUHltNnc5NGowWGxoRC9a?=
 =?utf-8?B?eDJYb3lJeUVZMkZza1p0MjI0MVQrUjBSdWRpclc0cDhHdGs1Mmh6WXRvQjFn?=
 =?utf-8?B?azhTVWJJeDkvTUZtVXFVblBQRXVMMWJwZnJLNnQxMm1aYmRPMlFwcTdYdGMz?=
 =?utf-8?B?YnhNYzZ3K2hzSUpCYnFyRFBQRnMyYVJhTEQyTk1OajZtcjVaUDV5bmlHUTVF?=
 =?utf-8?B?eVVJa3pzNkZscGFOL3ZROXdDN1k5bE9mMUoxdHRwMEt0ZHEvbllaNUp4WE1F?=
 =?utf-8?B?WENUK0Rua0c1NDBvTXdTNTVYTi9YZW5iVnRCalJic0hYSktGN2JsRWU1eUJr?=
 =?utf-8?B?bVdwZjNUNGI1aFNxR3lBRlF4M3U5SFROc3BQRWw0bDh4QnRoTWFLek1WMjEx?=
 =?utf-8?B?OENZd2hwQTlOWHY1TmhOaHpONFVBWFdoQ2NzVWdFeTRPZlY5RVgxaTVaMUhS?=
 =?utf-8?B?QkdBa2E5TTJjZ2JUYTkrd3lNeUxMVmJUOVk3WEp3MXNwSlFLVzNXd3FNVHFO?=
 =?utf-8?B?ZWEwOU9GbXgzYjBWQklDait1WTZOby9aSk5qenBwZ2JYVnNrcTlydGZ0L01F?=
 =?utf-8?B?SVhibkxoU0dLUDVUWU9oNEQ4bVdLaWF6SmpQMjd2dGlrWFc0QmpIem03WFBU?=
 =?utf-8?B?bk1VMWh2dlo2RFRWeW16dFZtUUZxVmJsREhqWXJxajVkcUlRK09zYTI5ZnNn?=
 =?utf-8?B?TUNwN0xndEcxK2g2cE1xTURXdXFhRGZYMjAyWnRUNWlYODBXY0xwZ0VRUzd2?=
 =?utf-8?B?c1hlMFFFMVZYVHJoMTQzOTMwYnFLNzhZS3NmTXV5YkdGTVRhWElkVUxGSGpi?=
 =?utf-8?B?Wm0zeVlLMjNBL2xOd1dhcU5uL0JFZUhlczduZGdLRDRFNGtGbkUvZmtwQ0hx?=
 =?utf-8?B?dmRDQVVHa3NqV0o1NHh4UmVpSXg1WUZxR09EMGVmM3djN1JmOUN5WDk3RUQv?=
 =?utf-8?B?dlRLaHV0OExEZE1YVkNXeUxzQ2xQM3IzRmlsOGxpQ3ZQclhoWHZJTEVFVmZq?=
 =?utf-8?B?KzJhMWNjS2hORmsvMG9WZ1d5RXliVlhqQ0VjQUdHdjl0aTNLOExJV0I1Qjk2?=
 =?utf-8?Q?x5B4MkFPu9wLzTgg=3D?=
X-Exchange-RoutingPolicyChecked: kSjAd3lbVNP3QN2PfW6SFga2xYMa+QeKrWhULl0rswvffsFhhrUiM2VnazfaSLfp76fv7G9+O2IXIAELnmUv3E9e0PEF8N55x1a7hB2JO+/D5ioPLM06ABaYdOsRV7YthN1RCH3XWMMI5PM5BltlpkQ3gH6aLBK1xYPHjvu9IzXqONaJD/0+oGK8OpAJA07VCUOLa6sQvB4OzOiOMWyRZoKDziGb6CaZVYBD4di4yw88HAbzRDdLDd1jYPW0mrZv3MlM6Ff/SbzpTuOeRh85EO8r3zY/b+pLAV5yImETubdnIEGO5Tl2YNFLAEwrIWPcnwusQA7CK1J7GJGNItfRsA==
X-MS-Exchange-CrossTenant-Network-Message-Id: baabc462-832b-4eba-2a98-08df66591ef6
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:41:46.8493 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y121cIdPXAEDoZo2QRW/BqxaQFCO+08OGeoP6a4Yi2oEvsLWfutKgeqOCorztTqrdvkxBlsAKTLYy8snJSoukuSeiQ+eIs7OsAW/38AJRRM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR11MB280672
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Satyanarayana K V P <satyanarayana.k.v.p@intel.com> wrote on wto [2026-gru-29 16:57:56 +0530]:
> Starting with GuC 70.85.0 (VF compatibility version 1.48.0), a VF can
> be given access to its own debug state capture buffers. Allow VF to
> process the captured data and show MMIO data in the devcoredump.
> 
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> ---
> V2 -> V3:
> - Fixed review comments (Daniele & Sashiko).
> 
> V1 -> V2:
> - New commit.
> ---
>  drivers/gpu/drm/xe/xe_guc_capture.c | 6 ------
>  drivers/gpu/drm/xe/xe_hw_engine.c   | 8 ++++----
>  2 files changed, 4 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
> index 95fad3762090..f982a7d9f848 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.c
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.c
> @@ -2122,9 +2122,6 @@ xe_guc_capture_get_matching_and_lock(struct xe_exec_queue *q)
>  	if (!xe_device_uc_enabled(xe))
>  		return NULL;
>  
> -	if (IS_SRIOV_VF(xe))
> -		return NULL;
> -
>  	ss = &xe->devcoredump.snapshot;
>  	if (ss->matched_node && ss->matched_node->source == XE_ENGINE_CAPTURE_SOURCE_GUC)
>  		return ss->matched_node;
> @@ -2185,9 +2182,6 @@ xe_engine_snapshot_capture_for_queue(struct xe_exec_queue *q)
>  	enum xe_hw_engine_id id;
>  	u32 adj_logical_mask = q->logical_mask;
>  
> -	if (IS_SRIOV_VF(xe))
> -		return;
> -

After this change, the TDR (guc_exec_queue_timedout_job()) does the early
manual capture also on VF. But VF can't read engine regs, so there is
nothing to capture there. It only allocates a snapshot, and if the job
was not really hung (rearm), that snapshot can leak later.
Can we just skip this early capture on VF?

Thanks,
Piotr

>  	for_each_hw_engine(hwe, q->gt, id) {
>  		if (hwe->class != q->hwe->class ||
>  		    !(BIT(hwe->logical_instance) & adj_logical_mask)) {
> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
> index c578afb54966..5d481ca7336e 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c
> @@ -1126,10 +1126,6 @@ xe_hw_engine_snapshot_capture(struct xe_hw_engine *hwe, struct xe_exec_queue *q)
>  	snapshot->mmio_base = hwe->mmio_base;
>  	snapshot->kernel_reserved = xe_hw_engine_is_reserved(hwe);
>  
> -	/* no more VF accessible data below this point */
> -	if (IS_SRIOV_VF(gt_to_xe(hwe->gt)))
> -		return snapshot;
> -
>  	if (q) {
>  		/* If got guc capture, set source to GuC */
>  		node = xe_guc_capture_get_matching_and_lock(q);
> @@ -1143,6 +1139,10 @@ xe_hw_engine_snapshot_capture(struct xe_hw_engine *hwe, struct xe_exec_queue *q)
>  		}
>  	}
>  
> +	/* no more VF accessible data below this point */
> +	if (IS_SRIOV_VF(gt_to_xe(hwe->gt)))
> +		return snapshot;
> +
>  	/* otherwise, do manual capture */
>  	xe_engine_manual_capture(hwe, snapshot);
>  	xe_gt_dbg(hwe->gt, "Proceeding with manual engine snapshot");
> -- 
> 2.53.0
> 

-- 
