Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2564606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 06:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pi99Ds3W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BE3B10E027;
	Tue, 22 Dec 2026 06:01:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3573E10E027
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 06:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797919313; x=1829455313;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Ruy1smziAImYS/CZt6a71GHl8zAxGFiHApZLzm6xm+E=;
 b=Pi99Ds3WBhnEm1im2LJ/MY5RJbFRmiO0Pguedo0drqdJCb2GTBbAAg9v
 Q39cUlaNDKhJfJm/Bq1U3gEXVb3FjIsj+udfy270oTa72YVlfi5JnfcEl
 OMVcu/JO69IT6Sa53LMW+PID9yGyQC2zZPYjkix9pdZj4muT+FjMa45DJ
 ZI4TYtlwRLr7JzSZYLybSPN0y7a9pWglutXPgKrtjgkpzv4EJJEXc25zO
 Srn00UY5wrEzOF2kn4FYqfdqRqD8pWLR+sBIc7gjULmaf8dnCmcjD8YFj
 46OJF6u77FJf81FCNcDcClVb5tRZ3RKqJtN1flnK2vbtkzzLce2PWvLb8 A==;
X-CSE-ConnectionGUID: I82D1kJxQqezyip6rAKHiw==
X-CSE-MsgGUID: OgilBHtFSSaCDF2R9m2t1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7029074"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7029074"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:01:53 -0800
X-CSE-ConnectionGUID: Oz9yDhBXQwG2jyKedxrVMg==
X-CSE-MsgGUID: MCXhHnwZS+Cgxt4ga2UCtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="10532904"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:01:51 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:01:48 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:01:48 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.8) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:01:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lcqu6T162mSy2TMoOGZfcOpmNHQtyftJ395S9FeKVpyZMIawubCvacll+GY6u3KE2SUgCeQmWe/snighxIAoc0UjTlGzsIvljcj5nfLQs8qu0/UvBAg1OOT5iXXFReFDWkT9ghGp3hgxJ7MsNOOJwUK/Ce5eSPrs8T+PvXd6/bMn9S191SdqjdKpDgpbqkf5bJeo2NHiO1nBhixgJEpVUCafly6szCR90LOWkbg1s8slJR8rlGBjX3UsAF54EW12SKCuOJ0wCTquL0+nA1z9e8VLmZsgkCS3DlIb9x6WDSTRE3v7xkJoXGm69P5tKWwPLomufP9Zp8MycHALxlCcbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ruy1smziAImYS/CZt6a71GHl8zAxGFiHApZLzm6xm+E=;
 b=JQ8/IXApNnL0D4xyOfcJ9hGqewXZgg/RcE1WoRdvi0f0SOiFyz3LJaZXQ3XZTZyJu/2bsfmq4g25yckFbJh5Lxfuj567YuDy2lkI64p2CjT2y5uyfEe908QNigWV2H8Tg5vis7YpKb4kmsvHvKv7DY4XbHfXK89neC1YnXwS1auNvNhf3cghJM/FtAORjLfwyNC2Qo2KkU1ygsui/pXyJ0wivuJZjb8lpMspltouF2a1iH6w6vewrVWl1VPCiv5cOGOObxB+44vmLugZ6/LOG7m8LsFEaFZ+KydMEdobWjs373rQbfi8mdqxF0R0MdSOqaKPsAhJ3BydREDSmJBNhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by CY8PR11MB7899.namprd11.prod.outlook.com
 (2603:10b6:930:7e::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:01:45 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d%8]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 06:01:43 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Laguna, Lukasz" <lukasz.laguna@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Piorkowski, Piotr" <piotr.piorkowski@intel.com>
Subject: RE: [PATCH v4 09/13] drm/xe/guc: Reserve relay pool element for PF
 requests on VF
Thread-Topic: [PATCH v4 09/13] drm/xe/guc: Reserve relay pool element for PF
 requests on VF
Thread-Index: AQHdkYgw0orVPlxgrEmSkZqd7WZYy7dokKQQ
Date: Tue, 22 Dec 2026 06:01:43 +0000
Message-ID: <DM3PPF4C596432861DB39C93EC33168312C8158A@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-10-lukasz.laguna@intel.com>
In-Reply-To: <20261221201453.691515-10-lukasz.laguna@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|CY8PR11MB7899:EE_
x-ms-office365-filtering-correlation-id: aa3b53b1-7253-4fd7-e036-08df5ff10dbf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|22082099003|18002099003|261026140227099003|261009223027099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|38070700021|10067099003|261028144727099003;
x-microsoft-antispam-message-info: 0LplEZxNGoEZh1WjR8E8VG2IXjsW6RlnDZBPagwxMEbASVh7/DuHndojxio+fOvoQo9vqRqXzaq90aPQN88p/kKrk7vHF3XbOQrW74xtiJabph/EoEe7hNnO3vTIYdI9wWG1OIoQByF2Sz9fzk1C366Pww4axHTkF3NUvzZgxFAlGnHYKQMj7ZNy/ff0cVtzVOgbUbg2d6azBqfuc/6VG961mpejKhjD20oclp+NfgxnBaAevViovLjq8mK5YjvN5nvJ8JeHmDtiOE+Tkzkx9PvA/Pl/PaCt1FrcaIlnFf7eVE4YCPkr79XImIjh43RHNGFnySP+02lwY+UYarN7YblZrDMO8t72e5QOx+PAziT+LgZV2+wabgjS2iVZ9renvgqAeUclsL6yaEPhc4wmc7Y/MCszYy5UxyrfcY9EgQLtsM9RWcdH2P560sBANl78A+vk/5t28pgPk+4yaeXh+sd1pZFQqm0++0VuMleR/hAzhX44dLxbzJS4rAWQDOqdi/Fm3hmt1NuDit4ceit0pXFOwwMQECEPEyRvsHJs8j9bGvPz9xAWXCF7U4Qcy//KSIJozm53BLjtqXmaPXYKRWPocVtk5QcJODzkpGRHcZcKITm0TQqyqqGQnsuJ5cShyAcNH1nHnxtXAW64+TEs9S4T1xAezQczJoNshd/fE3OMZ/hXbj6imFmaoC/9SKq88QG1/TS4NxN72q7DxCsmnVFLwd27cxISVnJhZqKJWxE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(261026140227099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(38070700021)(10067099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dHAzL1k2Wk1rc2toR2RwSVJSUk45WEdMUGVOcFBLWnVSOXBUNVNtSEg5eFlR?=
 =?utf-8?B?dDZieFNHSWxCNTR3Yld6VFN5c2NlVExRMkFYcEhMaEZPTnJlbE9xaDFmakhD?=
 =?utf-8?B?eUYrU3NBNUN5RnNOUXM3T3FEbm9YOFJnRjFXVFhGWkpWdFl6TnovZG5QM0Ir?=
 =?utf-8?B?bUwvaFRYdTV4NDh5ZEhFUEZQdFV4ZGtHM2JtZURhM2MrQ3VQVjRRNUdYa21K?=
 =?utf-8?B?V0V5WWd5QXBEa21kZm05N2FlMTF4dUNBZC93dHNOUWZNai8rNjhmNHNnYSsw?=
 =?utf-8?B?R0hhc2hRNlJoL3RUWVFtQmlhWVVJOXRVbXpWYmNYVW5sNUVhUkt3dFpKYzd1?=
 =?utf-8?B?WFp0RStxemNXckxlc3lsVHFpRmVLVzZXRE0rRXp5Q0laQm1vNWVsK3ZOQnMy?=
 =?utf-8?B?NEp4QW00dGJQMVZjSEE3QjN0YXN2NS9nYy82RE1sdHJkMTVxTXFBUVdQSVJO?=
 =?utf-8?B?bzEzbWluSlQvcU1jc0tVNENhTzlIQU1KaGpoMmhBMkNaQ1ZLTmFYbzdGOFha?=
 =?utf-8?B?amFBWXZqWGJGS0NQKzRJWkpZU3hheEdncUJhZ3k4eHBTdVZEQlhVOXQ0Rk9h?=
 =?utf-8?B?dmxqMGFQODJSK2pySlhlTTdTbE4yUlhDVkY1SHFKVzZrTmtpd1RlZFZyVUVP?=
 =?utf-8?B?WW9pWm92aUdsOGwrejNiOFlVdmJjempEdjRKSUY2RGNiY1NPYVE4Nk53Y2xq?=
 =?utf-8?B?U3owb1hqN1JrTTBRZmxvaFlwaGhzeDBwSUc5dUlRNkVYZFVSbnpjRFBVS1dv?=
 =?utf-8?B?Y0F2TnFoSys0V04zeHJ0MHFsRmlaeWpHaTdhOUdPdHVvMEFvY21jQXhSa0ZH?=
 =?utf-8?B?Wno0cWt0WjBDbHdoN3ByUXpMZ0kyN2VnTUlucER4WG0wOVJvMnRabmhIaDBE?=
 =?utf-8?B?K1ZBQ1NSbnhXd0RDRlZxM1R0VDZ6WTBTbUJCN0p6ODhOVG00dzlpY1BQSjA0?=
 =?utf-8?B?UmFwSjlzWEU1UkxNQmFVaitWeE5YR2xqaW9tQnhRZ09UUTRJYURXd0pseWl1?=
 =?utf-8?B?elJPenJjYXlUYktiRHd3T2hxTzMrYzVPN2Fab0xwSTV6L0YxM053cjVFSDY5?=
 =?utf-8?B?T3prRmtsOXJmOFNJR0dIWEllVWdqem90L0hSWG1LLzB5NGpyaVphSjdid29S?=
 =?utf-8?B?anh6ZW1xMWFKenhxbTRSSFBDYi9LK0lia0w2TWI0dkhJOEZFSzVETDRJNGpw?=
 =?utf-8?B?N0t0UlhQMEg3cm1sdHhDOFNTd2VrVkpvT1BGdnRJak8xSDNKYUxJc0J6YUJV?=
 =?utf-8?B?Y3ZPWjMrMG1FTWs0aHJkUzJMUkUvS0l5KzhGc0hEak5JNU9OYlZiOHJaOVdQ?=
 =?utf-8?B?RWJwUDJnNDg1YjFtRzVvckU2RzBwRzRYR0RNUEwvWld6YU9iTGU3RHFzdHc1?=
 =?utf-8?B?SXhtbWpRbjJ1TlRTQ0hDTDQwNTkrQUxxWlBzbDNqQ2lNT0tHZnRtMnVsaGdt?=
 =?utf-8?B?N0IvVTg4TzROR2M0eEZ2NUNEOFpac3hGNHpkSy9acWN1QlRLZG1qazJhTkJh?=
 =?utf-8?B?NUtBQWVBUDhCOU1rMXFzZ1h1dmdmeWRKc3VZYjd5bk9vZ29YVUduZGQ1cjZu?=
 =?utf-8?B?UGpQUEQvOFBjZVpBU2lYNjA5ZmVVbEtXeWh1S3NlVlVmM3F6U2hzUVc3bTJH?=
 =?utf-8?B?VU1QSU5oVFJTZFFRcndhS1IyaGhISTV3RlowUnc5MWxHMDFRMlk5UklyK1du?=
 =?utf-8?B?SUVwSWVPRGUzdGpOd2Mxa1gxZ3VDUXNSSXpmUVdtb2JBbXZ4c2pMWUs3OTBt?=
 =?utf-8?B?Vk5iOVpIYXN1dXlkM2QrUWJieGZsVmhNTy9TZWx0Z1VORFdabndscDRBR3Zm?=
 =?utf-8?B?TjBqNGpuRytPVFdiTmlPSUxvV0dYU0FHaG4zOEkvOHBmclRyNEdWWDU1ZWJN?=
 =?utf-8?B?SFoxOXlRblFSbVhmR0lyNWZSdzVqN0NLSUZmd1BsWThKQmI5MHBnVXltbEY1?=
 =?utf-8?B?c0Fqem82bVhSekxVS2FPWXNTQ0FOcmFjMVB2dEtPVm5iZDNLQjBCTkdhVE11?=
 =?utf-8?B?TkxOUHEvNVUyYU5WMTNMd3g2RnpEMmVFUTRsMmVNUFFnQlFsd2gzTDAvQXRB?=
 =?utf-8?B?Sk5vRjA0NSswcDFwUHBYUzhqYWFqOFRidlY5a0lZV2YxK0dvUFdwRWJEK3py?=
 =?utf-8?B?V0s5QmpnTmlJaGE4WnFnbktQaytpMGZvTVprenlRRzYwYWxPdVplbzBMenhk?=
 =?utf-8?B?Vk1xYlhEajVSMXd6cUo5YW1DcGkzdU5iaHVkdHgvZTNRMUpxSGpFam5NSVJG?=
 =?utf-8?B?T1Q2U0J1dkNRcVUva0RPMHdxSnY1YWozS2trNnA5RnI4Q0pEVzBjZTF3eVN3?=
 =?utf-8?B?NTlFSGUranpMRnN5TzBOWDBUeFdiblBsdEJiOWtxakVFVVNkcURmdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: RbKChzkIhQlm5zmulxyC+oPdR7ZednnBnB8rKVcPohXsp68iJa3J+d2R1ThpPI/VM+DYdDsq7MZL66ihJWFuHORN+iiJfBl8lAHhod9Wdefrn28zST09UJNAMiVz1TTIeM5CKnaS9NkkWESddzwytU/Val7FPNkvqBYvOvttULBSJ8fuSt5X8ZpHQLfBxQgPJTORgwWqMATq6o7R73y0dEOfnfBMkPn8bsheYdTcVetBzZj4N9+pV4iTWQt+1YNEeoIEztgp9e6YGz9XGRRQRHY++PCItLJrtzEHiwoF3bcm/zEi+BCMn9Jsp/9o8mQ/1ILl8cqYMZpbfl/46nX3Og==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa3b53b1-7253-4fd7-e036-08df5ff10dbf
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:01:43.1811 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1DCORcY/TNvchdkeRTEbReDl8pGKEgdShakp8hFtYEGXv9R/NbhAhIXZopFOb7h1iih9gHQzcdGdMmhre2d/TN0tv5jWfEqXJp4EczSjYiQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7899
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

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTGFndW5hLCBMdWthc3og
PGx1a2Fzei5sYWd1bmFAaW50ZWwuY29tPg0KPiBTZW50OiAyMiBEZWNlbWJlciAyMDI2IDAxOjQ1
DQo+IFRvOiBpbnRlbC14ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gQ2M6IFBpb3Jrb3dza2ks
IFBpb3RyIDxwaW90ci5waW9ya293c2tpQGludGVsLmNvbT47IFVwYWRoeWF5LCBUZWphcw0KPiA8
dGVqYXMudXBhZGh5YXlAaW50ZWwuY29tPjsgTGFndW5hLCBMdWthc3ogPGx1a2Fzei5sYWd1bmFA
aW50ZWwuY29tPg0KPiBTdWJqZWN0OiBbUEFUQ0ggdjQgMDkvMTNdIGRybS94ZS9ndWM6IFJlc2Vy
dmUgcmVsYXkgcG9vbCBlbGVtZW50IGZvciBQRg0KPiByZXF1ZXN0cyBvbiBWRg0KPiANCj4gVGhl
IHJlbGF5IG1lbXBvb2wgcmVzZXJ2ZXMgb25lIGVsZW1lbnQgZm9yIG91dGdvaW5nIG1lc3NhZ2Vz
IGFuZCBvbmUgZm9yDQo+IGVhY2ggcmVtb3RlIHRoYXQgY2FuIHNlbmQgcmVxdWVzdHMuIFNvIGZh
ciB0aGUgVkYgZGlkbid0IGhhbmRsZSBhbnkgcmVxdWVzdHMNCj4gZnJvbSB0aGUgUEYsIHNvIG5v
IGVsZW1lbnQgd2FzIHJlc2VydmVkIGZvciB0aGVtIGFuZCB0aGUgVkYgcG9vbCBoYWQgYSBzaW5n
bGUNCj4gZWxlbWVudC4NCj4gDQo+IEluIHByZXBhcmF0aW9uIGZvciB0aGUgVkYgaGFuZGxpbmcg
UEYgcmVxdWVzdHMsIHJlbmFtZQ0KPiByZWxheV9nZXRfdG90YWx2ZnMoKSB0byByZWxheV9nZXRf
bnVtX3JlbW90ZXMoKSBhbmQgbWFrZSBpdCByZXR1cm4gMSBvbiB0aGUNCj4gVkYsIHNvIHRoZSBW
RiByZXNlcnZlcyBhbiBlbGVtZW50IGZvciByZXF1ZXN0cyBmcm9tIHRoZSBQRi4NCj4gT3RoZXJ3
aXNlLCB1bmRlciBtZW1vcnkgcHJlc3N1cmUsIGEgcmVxdWVzdCBmcm9tIHRoZSBQRiBjb3VsZCBm
YWlsIHRvIGJlDQo+IGFsbG9jYXRlZCB3aGlsZSB0aGUgb25seSBlbGVtZW50IGlzIHVzZWQgYnkg
YW4gb3V0Z29pbmcgbWVzc2FnZS4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IEx1a2FzeiBMYWd1bmEg
PGx1a2Fzei5sYWd1bmFAaW50ZWwuY29tPg0KPiBSZXZpZXdlZC1ieTogUGlvdHIgUGnDs3Jrb3dz
a2kgPHBpb3RyLnBpb3Jrb3dza2lAaW50ZWwuY29tPg0KDQpMR1RNLA0KUmV2aWV3ZWQtYnk6IFRl
amFzIFVwYWRoeWF5IDx0ZWphcy51cGFkaHlheUBpbnRlbC5jb20+DQoNClRlamFzDQo+IC0tLQ0K
PiAgZHJpdmVycy9ncHUvZHJtL3hlL3Rlc3RzL3hlX2d1Y19yZWxheV90ZXN0LmMgfCAgNiArKyst
LS0NCj4gIGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9ndWNfcmVsYXkuYyAgICAgICAgICAgIHwgMTAg
KysrKystLS0tLQ0KPiAgMiBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDggZGVsZXRp
b25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL3Rlc3RzL3hlX2d1
Y19yZWxheV90ZXN0LmMNCj4gYi9kcml2ZXJzL2dwdS9kcm0veGUvdGVzdHMveGVfZ3VjX3JlbGF5
X3Rlc3QuYw0KPiBpbmRleCAxMzcwMTQ1MWI5MjMuLjcxNzczY2U0YjI1OSAxMDA2NDQNCj4gLS0t
IGEvZHJpdmVycy9ncHUvZHJtL3hlL3Rlc3RzL3hlX2d1Y19yZWxheV90ZXN0LmMNCj4gKysrIGIv
ZHJpdmVycy9ncHUvZHJtL3hlL3Rlc3RzL3hlX2d1Y19yZWxheV90ZXN0LmMNCj4gQEAgLTE3LDcg
KzE3LDcgQEANCj4gICNkZWZpbmUgVEVTVF9BQ1RJT04JMHhhDQo+ICAjZGVmaW5lIFRFU1RfREFU
QShuKQkoMHhkMCArIChuKSkNCj4gDQo+IC1zdGF0aWMgaW50IHJlcGxhY2VtZW50X3JlbGF5X2dl
dF90b3RhbHZmcyhzdHJ1Y3QgeGVfZ3VjX3JlbGF5ICpyZWxheSkNCj4gK3N0YXRpYyBpbnQgcmVw
bGFjZW1lbnRfcmVsYXlfZ2V0X251bV9yZW1vdGVzKHN0cnVjdCB4ZV9ndWNfcmVsYXkNCj4gKypy
ZWxheSkNCj4gIHsNCj4gIAlyZXR1cm4gVEVTVF9WRklEOw0KPiAgfQ0KPiBAQCAtMzksOCArMzks
OCBAQCBzdGF0aWMgaW50IHJlbGF5X3Rlc3RfaW5pdChzdHJ1Y3Qga3VuaXQgKnRlc3QpDQo+ICAJ
S1VOSVRfQVNTRVJUX0VRKHRlc3QsIHhlX3NyaW92X2luaXQoeGUpLCAwKTsNCj4gDQo+ICAJcmVs
YXkgPSAmeGVfZGV2aWNlX2dldF9ndCh4ZSwgMCktPnVjLmd1Yy5yZWxheTsNCj4gLQlrdW5pdF9h
Y3RpdmF0ZV9zdGF0aWNfc3R1Yih0ZXN0LCByZWxheV9nZXRfdG90YWx2ZnMsDQo+IC0JCQkJICAg
cmVwbGFjZW1lbnRfcmVsYXlfZ2V0X3RvdGFsdmZzKTsNCj4gKwlrdW5pdF9hY3RpdmF0ZV9zdGF0
aWNfc3R1Yih0ZXN0LCByZWxheV9nZXRfbnVtX3JlbW90ZXMsDQo+ICsJCQkJICAgcmVwbGFjZW1l
bnRfcmVsYXlfZ2V0X251bV9yZW1vdGVzKTsNCj4gDQo+ICAJS1VOSVRfQVNTRVJUX0VRKHRlc3Qs
IHhlX2d1Y19yZWxheV9pbml0KHJlbGF5KSwgMCk7DQo+ICAJS1VOSVRfRVhQRUNUX1RSVUUodGVz
dCwgcmVsYXlfaXNfcmVhZHkocmVsYXkpKTsgZGlmZiAtLWdpdA0KPiBhL2RyaXZlcnMvZ3B1L2Ry
bS94ZS94ZV9ndWNfcmVsYXkuYyBiL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9ndWNfcmVsYXkuYw0K
PiBpbmRleCBmMTJjZTY1NzNkOTkuLjc0MmRiOTljN2RjNSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVy
cy9ncHUvZHJtL3hlL3hlX2d1Y19yZWxheS5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS94ZS94
ZV9ndWNfcmVsYXkuYw0KPiBAQCAtNjksMTMgKzY5LDEzIEBAIHN0YXRpYyBzdHJ1Y3QgeGVfZGV2
aWNlICpyZWxheV90b194ZShzdHJ1Y3QNCj4geGVfZ3VjX3JlbGF5ICpyZWxheSkNCj4gICNkZWZp
bmUgcmVsYXlfbm90aWNlKHJlbGF5LCBtc2cuLi4pCXJlbGF5X3JhdGVsaW1pdF9wcmludGsoKHJl
bGF5KSwgbm90aWNlLA0KPiBtc2cpDQo+ICAjZGVmaW5lIHJlbGF5X2RlYnVnKHJlbGF5LCBtc2cu
Li4pCXJlbGF5X3JhdGVsaW1pdF9wcmludGsoKHJlbGF5KSwNCj4gZGJnX3ZlcmJvc2UsIG1zZykN
Cj4gDQo+IC1zdGF0aWMgaW50IHJlbGF5X2dldF90b3RhbHZmcyhzdHJ1Y3QgeGVfZ3VjX3JlbGF5
ICpyZWxheSkNCj4gK3N0YXRpYyBpbnQgcmVsYXlfZ2V0X251bV9yZW1vdGVzKHN0cnVjdCB4ZV9n
dWNfcmVsYXkgKnJlbGF5KQ0KPiAgew0KPiAgCXN0cnVjdCB4ZV9kZXZpY2UgKnhlID0gcmVsYXlf
dG9feGUocmVsYXkpOw0KPiAgCXN0cnVjdCBwY2lfZGV2ICpwZGV2ID0gdG9fcGNpX2Rldih4ZS0+
ZHJtLmRldik7DQo+IA0KPiAtCUtVTklUX1NUQVRJQ19TVFVCX1JFRElSRUNUKHJlbGF5X2dldF90
b3RhbHZmcywgcmVsYXkpOw0KPiAtCXJldHVybiBJU19TUklPVl9WRih4ZSkgPyAwIDogcGNpX3Ny
aW92X2dldF90b3RhbHZmcyhwZGV2KTsNCj4gKwlLVU5JVF9TVEFUSUNfU1RVQl9SRURJUkVDVChy
ZWxheV9nZXRfbnVtX3JlbW90ZXMsIHJlbGF5KTsNCj4gKwlyZXR1cm4gSVNfU1JJT1ZfVkYoeGUp
ID8gMSA6IHBjaV9zcmlvdl9nZXRfdG90YWx2ZnMocGRldik7DQo+ICB9DQo+IA0KPiAgc3RhdGlj
IGJvb2wgcmVsYXlfaXNfcmVhZHkoc3RydWN0IHhlX2d1Y19yZWxheSAqcmVsYXkpIEBAIC0zNTks
NyArMzU5LDcgQEANCj4gaW50IHhlX2d1Y19yZWxheV9pbml0KHN0cnVjdCB4ZV9ndWNfcmVsYXkg
KnJlbGF5KQ0KPiAgCQkJICAgICBYRV9SRUxBWV9ESUFHX1JBVEVMSU1JVF9CVVJTVCk7DQo+IA0K
PiAgCWVyciA9IG1lbXBvb2xfaW5pdF9rbWFsbG9jX3Bvb2woJnJlbGF5LT5wb29sLA0KPiBYRV9S
RUxBWV9NRU1QT09MX01JTl9OVU0gKw0KPiAtCQkJCQlyZWxheV9nZXRfdG90YWx2ZnMocmVsYXkp
LA0KPiArCQkJCQlyZWxheV9nZXRfbnVtX3JlbW90ZXMocmVsYXkpLA0KPiAgCQkJCQlzaXplb2Yo
c3RydWN0IHJlbGF5X3RyYW5zYWN0aW9uKSk7DQo+ICAJaWYgKGVycikNCj4gIAkJcmV0dXJuIGVy
cjsNCj4gQEAgLTk4Nyw3ICs5ODcsNyBAQCBpbnQgeGVfZ3VjX3JlbGF5X3Byb2Nlc3NfZ3VjMnBm
KHN0cnVjdCB4ZV9ndWNfcmVsYXkNCj4gKnJlbGF5LCBjb25zdCB1MzIgKm1zZywgdTMyDQo+ICAJ
b3JpZ2luID0gRklFTERfR0VUKEdVQzJQRl9SRUxBWV9GUk9NX1ZGX0VWRU5UX01TR18xX1ZGSUQs
DQo+IG1zZ1sxXSk7DQo+ICAJcmlkID0NCj4gRklFTERfR0VUKEdVQzJQRl9SRUxBWV9GUk9NX1ZG
X0VWRU5UX01TR18yX1JFTEFZX0lELCBtc2dbMl0pOw0KPiANCj4gLQlpZiAodW5saWtlbHkob3Jp
Z2luID4gcmVsYXlfZ2V0X3RvdGFsdmZzKHJlbGF5KSkpDQo+ICsJaWYgKHVubGlrZWx5KG9yaWdp
biA+IHJlbGF5X2dldF9udW1fcmVtb3RlcyhyZWxheSkpKQ0KPiAgCQlyZXR1cm4gLUVOT0VOVDsN
Cj4gDQo+ICAJZXJyID0gcmVsYXlfcHJvY2Vzc19tc2cocmVsYXksIG9yaWdpbiwgcmlkLA0KPiAt
LQ0KPiAyLjQzLjANCg0K
