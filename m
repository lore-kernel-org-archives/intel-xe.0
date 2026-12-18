Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B2B606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 16:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SeIz7Bnr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0A5710E64A;
	Fri, 18 Dec 2026 16:10:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78C7110E728
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 16:10:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797610238; x=1829146238;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=u3Vykt5OicUICYDjoSauk8SjuAQUX88elMW9t/D9iCg=;
 b=SeIz7BnrdbTE9yLpVbmPqedjzqhP9gX/J+hv+mJqk9Y13z5NldxPBN5l
 koIVJW5cHlYDTKgEvSaOgFQOJdwxVbfq9HMh5R0Clx88fidgvYx2haAlx
 8AXYOCg8pqAhoT92n6iOvp6dLxRmPFrPANPedx01C/GJE8vJ6cEKyDD8c
 c5qqii+mZz1bhwzXV/FZMzAPDNkMXAYDhHr9k0chj5+acjS5h0wdXOxKu
 91i9f1CZp9KcIYp1iEouEp9n6CEy/nW4jMuNnwTitKEkV4+3ZtboF9iVj
 a6XpmCAYbjv8JJMSPLLybdesehgwPm7AStrOQbKO2gwnvPnlskurfSvYO A==;
X-CSE-ConnectionGUID: FhdSbHprTfqpzPRTbNCGeg==
X-CSE-MsgGUID: x4uuyqnOSQSUbIXC1dRAFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6780287"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6780287"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:10:38 -0800
X-CSE-ConnectionGUID: bySdvVwnS/KaHHL3jQZ0jg==
X-CSE-MsgGUID: QG7Lf9xnRMOgF6m7LQnKKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17962380"
Received: from manusebx-mobl.ger.corp.intel.com (HELO [10.245.80.139])
 ([10.245.80.139])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:10:37 -0800
Message-ID: <20ae39d7-36b5-4f3a-8d87-ce461252d5cb@linux.intel.com>
Date: Fri, 18 Dec 2026 17:10:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/12] drm/xe/guc: Update KLV helpers with driver KLVs
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-9-piotr.piorkowski@intel.com>
Content-Language: en-US
From: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
In-Reply-To: <20261208100715.967706-9-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM,

Reviewed-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>

On 12/8/2026 11:07 AM, Piórkowski, Piotr wrote:
> From: Michal Wajdeczko <michal.wajdeczko@intel.com>
>
> Add recently added KLVs to the xe_guc_klv_key_to_string() helper.
> Also treat the VGPU profile KLVs as group keys, so their content is
> printed recursively. Since printed KLVs may come from the user, limit
> the depth of such recursion to not exhaust the kernel stack.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>   .../drm/xe/tests/xe_guc_klv_helpers_kunit.c   | 19 ++++
>   drivers/gpu/drm/xe/xe_guc_klv_helpers.c       | 90 ++++++++++++++-----
>   2 files changed, 86 insertions(+), 23 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/tests/xe_guc_klv_helpers_kunit.c b/drivers/gpu/drm/xe/tests/xe_guc_klv_helpers_kunit.c
> index 4f7c81c9ebb8d..35ac759792d4d 100644
> --- a/drivers/gpu/drm/xe/tests/xe_guc_klv_helpers_kunit.c
> +++ b/drivers/gpu/drm/xe/tests/xe_guc_klv_helpers_kunit.c
> @@ -707,8 +707,27 @@ static void test_print(struct kunit *test)
>   	xe_guc_klv_print(klvs, ARRAY_SIZE(klvs), &p);
>   }
>   
> +static void test_print_nested(struct kunit *test)
> +{
> +	struct drm_printer p = drm_kunit_printer();
> +	const unsigned int depth = 1000;
> +	unsigned int n;
> +	u32 *klvs;
> +
> +	klvs = kunit_kcalloc(test, depth, sizeof(u32), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, klvs);
> +
> +	/* deeply nested groups must not exhaust the stack */
> +	for (n = 0; n < depth; n++)
> +		klvs[n] = PREP_GUC_KLV(TEST_GROUP_KEY, depth - n - 1);
> +
> +	kunit_activate_static_stub(test, is_group_key, fake_is_group_key);
> +	xe_guc_klv_print(klvs, depth, &p);
> +}
> +
>   static struct kunit_case guc_klv_helpers_test_cases[] = {
>   	KUNIT_CASE(test_count),
> +	KUNIT_CASE(test_print_nested),
>   	KUNIT_CASE(test_encode_u32),
>   	KUNIT_CASE(test_encode_u64),
>   	KUNIT_CASE(test_encode_string),
> diff --git a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
> index dafb5b74e4509..055ff12206458 100644
> --- a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
> +++ b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
> @@ -17,7 +17,15 @@
>   static bool is_group_key(u16 key)
>   {
>   	KUNIT_STATIC_STUB_REDIRECT(is_group_key, key);
> -	return false;
> +
> +	switch (key) {
> +	case XE_KLV_VGPU_PROFILE_KEY:
> +	case XE_KLV_VGPU_PF_CONFIG_KEY:
> +	case XE_KLV_VGPU_VF_CONFIG_KEY:
> +		return true;
> +	default:
> +		return false;
> +	}
>   }
>   
>   static bool is_reserved_key(u16 key)
> @@ -92,6 +100,24 @@ const char *xe_guc_klv_key_to_string(u16 key)
>   	case MIGRATION_KLV_DEVICE_REVID_KEY:
>   		return "migration_revid";
>   
> +	/* VGPU profile KLVs */
> +	case XE_KLV_VGPU_PROFILE_KEY:
> +		return "vgpu_profile";
> +	case XE_KLV_VGPU_NAME_ID_KEY:
> +		return "vgpu_name_id";
> +	case XE_KLV_VGPU_NUM_VFS_KEY:
> +		return "vgpu_num_vfs";
> +	case XE_KLV_VGPU_DESCRIPTION_KEY:
> +		return "vgpu_description";
> +	case XE_KLV_VGPU_PF_CONFIG_KEY:
> +		return "vgpu_pf_config";
> +	case XE_KLV_VGPU_VF_CONFIG_KEY:
> +		return "vgpu_vf_config";
> +	case XE_KLV_VGPU_BLOB_VERSION_KEY:
> +		return "vgpu_blob_version";
> +	case XE_KLV_VGPU_DEVIDS_KEY:
> +		return "vgpu_devids";
> +
>   	default:
>   		if (is_reserved_key(key))
>   			return "(reserved)";
> @@ -99,27 +125,25 @@ const char *xe_guc_klv_key_to_string(u16 key)
>   	}
>   }
>   
> -/**
> - * xe_guc_klv_print_one() - Print single `GuC KLV`_.
> - * @key: KLV key
> - * @len: KLV length (in u32 dwords) of the KLV @value
> - * @value: KLV value (as array of @len u32 dwords)
> - * @p: the &drm_printer
> - *
> - * The buffer may contain more than one KLV.
> - */
> -void xe_guc_klv_print_one(u16 key, u16 len, const u32 *value, struct drm_printer *p)
> +/* KLVs to print may come from the user, don't let nested groups exhaust the stack */
> +#define KLV_PRINT_MAX_DEPTH	4
> +
> +static void klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p,
> +		      unsigned int depth);
> +
> +static void klv_print_one(u16 key, u16 len, const u32 *value, struct drm_printer *p,
> +			  unsigned int depth)
>   {
>   	const char *name = xe_guc_klv_key_to_string(key);
>   
> -	if (is_group_key(key)) {
> +	if (is_group_key(key) && depth < KLV_PRINT_MAX_DEPTH) {
>   		struct drm_printer gp = drm_line_printer(p, name, 0);
>   
>   		drm_printf(p, "{ key %#06x : group %u dwords } # %s\n",
>   			   key, len, name);
>   
>   		/* print group recursively */
> -		xe_guc_klv_print(value, len, &gp);
> +		klv_print(value, len, &gp, depth + 1);
>   		return;
>   	}
>   
> @@ -143,15 +167,8 @@ void xe_guc_klv_print_one(u16 key, u16 len, const u32 *value, struct drm_printer
>   	}
>   }
>   
> -/**
> - * xe_guc_klv_print - Print content of the buffer with `GuC KLV`_.
> - * @klvs: the buffer with KLVs
> - * @num_dwords: number of dwords (u32) available in the buffer
> - * @p: the &drm_printer
> - *
> - * The buffer may contain more than one KLV.
> - */
> -void xe_guc_klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p)
> +static void klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p,
> +		      unsigned int depth)
>   {
>   	while (num_dwords >= GUC_KLV_LEN_MIN) {
>   		u32 key = FIELD_GET(GUC_KLV_0_KEY, klvs[0]);
> @@ -168,7 +185,7 @@ void xe_guc_klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p)
>   			return;
>   		}
>   
> -		xe_guc_klv_print_one(key, len, klvs, p);
> +		klv_print_one(key, len, klvs, p, depth);
>   
>   		klvs += len;
>   		num_dwords -= len;
> @@ -178,6 +195,33 @@ void xe_guc_klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p)
>   	BUILD_BUG_ON(GUC_KLV_LEN_MIN > 1);
>   }
>   
> +/**
> + * xe_guc_klv_print_one() - Print single `GuC KLV`_.
> + * @key: KLV key
> + * @len: KLV length (in u32 dwords) of the KLV @value
> + * @value: KLV value (as array of @len u32 dwords)
> + * @p: the &drm_printer
> + *
> + * The buffer may contain more than one KLV.
> + */
> +void xe_guc_klv_print_one(u16 key, u16 len, const u32 *value, struct drm_printer *p)
> +{
> +	klv_print_one(key, len, value, p, 0);
> +}
> +
> +/**
> + * xe_guc_klv_print - Print content of the buffer with `GuC KLV`_.
> + * @klvs: the buffer with KLVs
> + * @num_dwords: number of dwords (u32) available in the buffer
> + * @p: the &drm_printer
> + *
> + * The buffer may contain more than one KLV.
> + */
> +void xe_guc_klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p)
> +{
> +	klv_print(klvs, num_dwords, p, 0);
> +}
> +
>   /**
>    * xe_guc_klv_count - Count KLVs present in the buffer.
>    * @klvs: the buffer with KLVs
