Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE912606A682
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kMA21AuA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6A8410E93E;
	Tue, 22 Dec 2026 15:56:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EB0610E93E;
 Tue, 22 Dec 2026 15:56:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797955000; x=1829491000;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=uMYj8ICIEsSWNcIoHHrUZ9NKVsw36ErAKuJePcyAOhg=;
 b=kMA21AuAvZEqtjtbZsCIaCfGbROqTieF8U3fGiQ3SUJOjxlIkNWKPzek
 gXlXql0ppSW41V+D0bktUTVBSw4qmuE8n3Fi/VY+n2XlxEftMQy1zyAnZ
 eMiBS5wCS/bAI8yjaHSjkWDewcD55nVpbBtxPIk4fsHszetOvquuJQceo
 usy0yMkYuvk9HmqlmEjxrCEIS09/DTQbvWhoyiwxrt83YMi5c/CVnPe4D
 5ZmWGDNHa6/dGLg8G3TXavkxrS4qFhxlcFJl8QYdLPXyRzx8x8KT/wJmS
 V7SJJG1+w4ilcFPshSL1cESt90UANcSxTGmxZTuRfnZil0T0l5nGhqq43 w==;
X-CSE-ConnectionGUID: ZwEyrtg/QGKdbgRTThV1Bg==
X-CSE-MsgGUID: 9Pv9FyY0SXWs0Cx/u7LZzg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7084257"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7084257"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:56:40 -0800
X-CSE-ConnectionGUID: yp3fM9IMSUOe2TvRhrOKrw==
X-CSE-MsgGUID: dpzvs7pcQbGokh8be+hAVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19242101"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:56:38 -0800
Date: Tue, 22 Dec 2026 16:56:36 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
Cc: igt-dev@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 Matthew Brost <matthew.brost@intel.com>, Arvind Yadav <arvind.yadav@intel.com>,
 Nishit Sharma <nishit.sharma@intel.com>
Subject: Re: [PATCH i-g-t] tests/intel/xe_madvise: Add tests for partial
 unbind of a DONTNEED VMA
Message-ID: <st7wsfeanaojmyy2aisyw3gdksfbuxhplvpwindksggx4wsfo5@ontybpc6ek7d>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Baoli Zhang <baoli.zhang@linux.intel.com>, igt-dev@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, 
 Matthew Brost <matthew.brost@intel.com>, Arvind Yadav <arvind.yadav@intel.com>,
 Nishit Sharma <nishit.sharma@intel.com>
References: <20261218063317.109394-1-baoli.zhang@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218063317.109394-1-baoli.zhang@linux.intel.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Baoli,
On 2026-12-18 at 14:33:17 +0800, Baoli Zhang wrote:
> When part of a DONTNEED VMA is unbound, the kernel binds the parts left
> on both sides of the hole again, without validating the BO. If the
> shrinker has moved the BO out of TT before that, the BO has no sg table
> and xe_pt_stage_bind() hits a WARNING and a NULL pointer dereference.
> The kernel fix is "drm/xe: Fix NULL sg table dereference when binding a
> DONTNEED VMA".
> 
> Add subtests for this. Each one partially unbinds a DONTNEED BO, marks
> the remaining parts WILLNEED again and checks that GPU writes to them
> land at the right offsets in the BO:
> 
> - rebind: the BO is not shrunk, so its pages must stay mapped.
> - shrunk: the shrinker moves the BO out of TT first. This needs swap,
>   the subtests skip without it.
> - shrunk-mixed: the BO is also bound at a second address that stays
>   WILLNEED, so only the VMA is DONTNEED, not the BO.
> - rebind-scratch, shrunk-scratch: the same on a scratch VM.
> 
> Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>

Before merge, please look into fails:

* {igt@xe_madvise@partial-unbind-dontneed-shrunk-mixed} (NEW):                                                                                                                                    
- shard-ptl:          NOTRUN -> [ABORT][4] +2 other tests abort                                                                                                                                 
[4]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16360/shard-ptl-2/igt@xe_madvise@partial-unbind-dontneed-shrunk-mixed.html                                                                  
- shard-lnl:          NOTRUN -> [ABORT][5] +2 other tests abort                                                                                                                                 
[5]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16360/shard-lnl-2/igt@xe_madvise@partial-unbind-dontneed-shrunk-mixed.html                                                                  
- shard-bmg:          NOTRUN -> [ABORT][6] +1 other test abort                                                                                                                                  
[6]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16360/shard-bmg-6/igt@xe_madvise@partial-unbind-dontneed-shrunk-mixed.html                                                                  



Regards,
Kamil

> ---
>  tests/intel/xe_madvise.c | 194 +++++++++++++++++++++++++++++++++++++++
>  1 file changed, 194 insertions(+)
> 
> diff --git a/tests/intel/xe_madvise.c b/tests/intel/xe_madvise.c
> index 383115a74..0020dca92 100644
> --- a/tests/intel/xe_madvise.c
> +++ b/tests/intel/xe_madvise.c
> @@ -1105,6 +1105,191 @@ static void test_partial_unbind_dontneed(int fd)
>  	xe_vm_destroy(fd, vm);
>  }
>  
> +#define REMNANT_SHRINK		(1 << 0)
> +#define REMNANT_MIXED		(1 << 1)
> +#define REMNANT_SCRATCH		(1 << 2)
> +
> +#define REMNANT_BO_SIZE		SZ_64K
> +#define REMNANT_HOLE		SZ_16K
> +
> +/**
> + * SUBTEST: partial-unbind-dontneed-rebind
> + * Description: Partially unbind a DONTNEED BO, mark the remaining parts
> + *              WILLNEED again and check that GPU writes to them land in
> + *              the BO.
> + * Test category: functionality test
> + *
> + * SUBTEST: partial-unbind-dontneed-rebind-scratch
> + * Description: Same as partial-unbind-dontneed-rebind, on a scratch VM.
> + * Test category: functionality test
> + *
> + * SUBTEST: partial-unbind-dontneed-shrunk
> + * Description: Same as partial-unbind-dontneed-rebind, but let the shrinker
> + *              move the BO out of TT first. Needs swap.
> + * Test category: functionality test
> + *
> + * SUBTEST: partial-unbind-dontneed-shrunk-mixed
> + * Description: Same as partial-unbind-dontneed-shrunk, with the BO also
> + *              bound at a second address that stays WILLNEED.
> + * Test category: functionality test
> + *
> + * SUBTEST: partial-unbind-dontneed-shrunk-scratch
> + * Description: Same as partial-unbind-dontneed-shrunk, on a scratch VM.
> + * Test category: functionality test
> + */
> +static void test_partial_unbind_dontneed_rebind(int fd,
> +						struct drm_xe_engine_class_instance *hwe,
> +						unsigned int flags)
> +{
> +	const uint64_t addr = PURGEABLE_ADDR;
> +	const uint64_t addr2 = PURGEABLE_ADDR2;
> +	const uint64_t batch_addr = PURGEABLE_BATCH_ADDR;
> +	const size_t size = REMNANT_BO_SIZE;
> +	const size_t batch_size = PURGEABLE_BO_SIZE;
> +	/* BO offset, GPU address and value of each write */
> +	const struct {
> +		uint64_t offset, addr;
> +		uint32_t value;
> +	} writes[] = {
> +		{ 0x10, addr + 0x10, 0xdeadbeef },	/* before the hole */
> +		{ 0x8020, addr + 0x8020, 0xcafef00d },	/* after the hole */
> +		{ 0xc030, addr2 + 0xc030, 0x600dcafe },	/* second binding */
> +	};
> +	int num_writes = flags & REMNANT_MIXED ? 3 : 2;
> +	struct drm_xe_sync sync = {
> +		.type = DRM_XE_SYNC_TYPE_USER_FENCE,
> +		.flags = DRM_XE_SYNC_FLAG_SIGNAL,
> +		.timeline_value = PURGEABLE_FENCE_VAL,
> +	};
> +	/* The exec user fence is written by the GPU, so use a syncobj */
> +	struct drm_xe_sync exec_sync = {
> +		.type = DRM_XE_SYNC_TYPE_SYNCOBJ,
> +		.flags = DRM_XE_SYNC_FLAG_SIGNAL,
> +	};
> +	struct drm_xe_exec exec = {
> +		.num_batch_buffer = 1,
> +		.num_syncs = 1,
> +		.syncs = to_user_pointer(&exec_sync),
> +		.address = batch_addr,
> +	};
> +	uint32_t vm, bo, batch_bo, exec_queue, retained;
> +	uint64_t sync_val = 0;
> +	uint32_t *data, *batch;
> +	int b = 0;
> +
> +	/* The shrinker only backs up non-purgeable BOs when there is swap. */
> +	if (flags & REMNANT_SHRINK)
> +		igt_require_f(igt_get_total_swap_mb() > 0, "No free swap\n");
> +
> +	vm = xe_vm_create(fd, flags & REMNANT_SCRATCH ?
> +			  DRM_XE_VM_CREATE_FLAG_SCRATCH_PAGE : 0, 0);
> +	sync.addr = to_user_pointer(&sync_val);
> +
> +	/* System memory, so that the shrinker can move it out of TT */
> +	bo = xe_bo_create(fd, 0, size, system_memory(fd), 0);
> +	data = xe_bo_map(fd, bo, size);
> +	memset(data, 0, size);
> +	munmap(data, size);
> +
> +	xe_vm_bind_async(fd, vm, 0, bo, 0, addr, size, &sync, 1);
> +	xe_wait_ufence(fd, &sync_val, PURGEABLE_FENCE_VAL, 0, NSEC_PER_SEC);
> +
> +	if (flags & REMNANT_MIXED) {
> +		sync_val = 0;
> +		xe_vm_bind_async(fd, vm, 0, bo, 0, addr2, size, &sync, 1);
> +		xe_wait_ufence(fd, &sync_val, PURGEABLE_FENCE_VAL, 0,
> +			       NSEC_PER_SEC);
> +	}
> +
> +	/* The BO is idle and WILLNEED, so this moves it to SYSTEM */
> +	if (flags & REMNANT_SHRINK)
> +		igt_purge_vm_caches(fd);
> +
> +	retained = xe_vm_madvise_purgeable(fd, vm, addr, size,
> +					   DRM_XE_VMA_PURGEABLE_STATE_DONTNEED);
> +	igt_assert_eq(retained, 1);
> +
> +	/*
> +	 * The parts left on both sides of the hole keep DONTNEED, and the
> +	 * kernel binds them without validating the BO.
> +	 */
> +	sync_val = 0;
> +	xe_vm_unbind_async(fd, vm, 0, 0, addr + REMNANT_HOLE, REMNANT_HOLE,
> +			   &sync, 1);
> +	xe_wait_ufence(fd, &sync_val, PURGEABLE_FENCE_VAL, 0, NSEC_PER_SEC);
> +
> +	/* Not purged, so both parts must still have their content */
> +	retained = xe_vm_madvise_purgeable(fd, vm, addr, REMNANT_HOLE,
> +					   DRM_XE_VMA_PURGEABLE_STATE_WILLNEED);
> +	igt_assert_eq(retained, 1);
> +	retained = xe_vm_madvise_purgeable(fd, vm, addr + 2 * REMNANT_HOLE,
> +					   size - 2 * REMNANT_HOLE,
> +					   DRM_XE_VMA_PURGEABLE_STATE_WILLNEED);
> +	igt_assert_eq(retained, 1);
> +
> +	batch_bo = xe_bo_create(fd, vm, batch_size, vram_if_possible(fd, 0),
> +				DRM_XE_GEM_CREATE_FLAG_NEEDS_VISIBLE_VRAM);
> +	batch = xe_bo_map(fd, batch_bo, batch_size);
> +	for (int i = 0; i < num_writes; i++) {
> +		batch[b++] = MI_STORE_DWORD_IMM_GEN4;
> +		batch[b++] = writes[i].addr;
> +		batch[b++] = writes[i].addr >> 32;
> +		batch[b++] = writes[i].value;
> +	}
> +	batch[b++] = MI_BATCH_BUFFER_END;
> +	munmap(batch, batch_size);
> +
> +	sync_val = 0;
> +	xe_vm_bind_async(fd, vm, 0, batch_bo, 0, batch_addr, batch_size,
> +			 &sync, 1);
> +	xe_wait_ufence(fd, &sync_val, PURGEABLE_FENCE_VAL, 0, NSEC_PER_SEC);
> +
> +	/* The exec must map both parts to the BO's pages again */
> +	exec_queue = xe_exec_queue_create(fd, vm, hwe, 0);
> +	exec_sync.handle = syncobj_create(fd, 0);
> +	exec.exec_queue_id = exec_queue;
> +	xe_exec(fd, &exec);
> +	igt_assert(syncobj_wait(fd, &exec_sync.handle, 1, INT64_MAX, 0, NULL));
> +	syncobj_destroy(fd, exec_sync.handle);
> +
> +	data = xe_bo_map(fd, bo, size);
> +	for (int i = 0; i < num_writes; i++)
> +		igt_assert_f(data[writes[i].offset / 4] == writes[i].value,
> +			     "bo+0x%" PRIx64 ": 0x%08x, expected 0x%08x\n",
> +			     writes[i].offset, data[writes[i].offset / 4],
> +			     writes[i].value);
> +
> +	/* Nothing else in the BO may have changed */
> +	for (uint64_t offset = 0; offset < size; offset += 4) {
> +		bool written = false;
> +
> +		for (int i = 0; i < num_writes; i++)
> +			written |= offset == writes[i].offset;
> +		if (!written)
> +			igt_assert_f(!data[offset / 4],
> +				     "bo+0x%" PRIx64 ": stray write 0x%08x\n",
> +				     offset, data[offset / 4]);
> +	}
> +	munmap(data, size);
> +
> +	xe_exec_queue_destroy(fd, exec_queue);
> +	gem_close(fd, batch_bo);
> +	gem_close(fd, bo);
> +	xe_vm_destroy(fd, vm);
> +}
> +
> +static const struct section {
> +	const char *name;
> +	unsigned int flags;
> +} remnant_sections[] = {
> +	{ "rebind", 0 },
> +	{ "rebind-scratch", REMNANT_SCRATCH },
> +	{ "shrunk", REMNANT_SHRINK },
> +	{ "shrunk-mixed", REMNANT_SHRINK | REMNANT_MIXED },
> +	{ "shrunk-scratch", REMNANT_SHRINK | REMNANT_SCRATCH },
> +	{ NULL },
> +};
> +
>  int igt_main()
>  {
>  	struct drm_xe_engine_class_instance *hwe;
> @@ -1167,6 +1352,15 @@ int igt_main()
>  				test_partial_unbind_dontneed(fd);
>  				break;
>  			}
> +
> +		for (const struct section *s = remnant_sections; s->name; s++) {
> +			igt_subtest_f("partial-unbind-dontneed-%s", s->name)
> +				xe_for_each_engine(fd, hwe) {
> +					test_partial_unbind_dontneed_rebind(fd, hwe,
> +									    s->flags);
> +					break;
> +				}
> +		}
>  	}
>  
>  	igt_subtest_group() {
> -- 
> 2.43.0
> 
