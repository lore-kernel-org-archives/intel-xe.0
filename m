Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B385A606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 22:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bIGWINUr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 718D410E1CE;
	Fri, 18 Dec 2026 22:10:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E088410E1CE;
 Fri, 18 Dec 2026 22:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797631815; x=1829167815;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=U+2lBNFAeaBgbixH8KAerYHwAkapjEEV7Jt8Vq/z004=;
 b=bIGWINUrMRDWe7u97Zuw3NObQP0FhnXs12crGuCURONoIUUQmVSAEAZQ
 tmpRu3VwI+JR3SviwmprpE4Q+umynnW11eI82Qu25VWckNq1V//hk24b2
 UsdzJrLg2I+JJaZOPg6JVGPrO1nKIBq7Cc9m8la6h8WomsLdi/gNvl8jy
 CtVLlgUIWZawMETKkNxNpA5c/uVNhlOOCsbOPdoSlIsooWGEuvsVvYxek
 xhhDfl2vU8oRqQ/i3fH/Klm1yp19Rghl7WW3iVvl7KtegUsSMV63iSBBt
 P1PNHgGyFBrFyl4YPUUPylhhlTsu8l/YstPi+j+38NGH9oXH4Bq35Ktr3 Q==;
X-CSE-ConnectionGUID: ZrET8KOpRZGzYRgqiEsMZQ==
X-CSE-MsgGUID: hIl4FvujT8KU3dtufm3+JQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6723486"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6723486"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:10:15 -0800
X-CSE-ConnectionGUID: h10HYpclT8Ko+WblcuQfOw==
X-CSE-MsgGUID: PNw18T5vTR66ZB3P1wY34Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18413553"
Received: from amilburn-desk.amilburn-desk (HELO [10.245.244.239])
 ([10.245.244.239])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:10:13 -0800
Message-ID: <a8846352-92e9-4102-97f6-dc13865c9b8b@intel.com>
Date: Fri, 18 Dec 2026 23:09:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe: Share frontbuffer tracking per BO
To: Jani Nikula <jani.nikula@linux.intel.com>,
 Vinod Govindapillai <vinod.govindapillai@intel.com>,
 intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
Cc: uma.shankar@intel.com, antony.chen@intel.com,
 "Syrjala, Ville" <ville.syrjala@intel.com>
References: <20261215113255.446291-1-vinod.govindapillai@intel.com>
 <3efbc473e3614c4326905808780bf720a3444113@intel.com>
Content-Language: en-US
From: Maarten Lankhorst <maarten.lankhorst@intel.com>
In-Reply-To: <3efbc473e3614c4326905808780bf720a3444113@intel.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey,

If this ptch fixes things, it seems more like a userspace problem.
Are multiple framebuffers created for the same BO? Why?
AAnd if the compositor does create multiple framebuffers,
why are not all framebuffers invalidated by userspace in that case?

The kernel is correct here, if the patch exposes a problem, it's
caused by misbehaving userspace.

kind regards,
~Maarten Lankhorst

On 12/15/26 13:30, Jani Nikula wrote:
> On Tue, 15 Dec 2026, Vinod Govindapillai <vinod.govindapillai@intel.com> wrote:
>> Multiple framebuffers can reference the same XE buffer object. Track
>> frontbuffer plane bits on the BO rather than separately for each
>> framebuffer, so DIRTYFB notifications reach FBC and PSR correctly.
>>
>> Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/8282
>> Suggested-by: Uma Shankar <uma.shankar@intel.com>
>> Signed-off-by: Vinod Govindapillai <vinod.govindapillai@intel.com>
>> ---
>>  drivers/gpu/drm/xe/display/xe_display.c     |  2 +
>>  drivers/gpu/drm/xe/display/xe_frontbuffer.c | 44 +++++++++++++++++++--
>>  drivers/gpu/drm/xe/xe_bo_types.h            |  3 ++
>>  drivers/gpu/drm/xe/xe_device_types.h        |  4 ++
>>  4 files changed, 50 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
>> index 9f452a1317f8b..01218d7faed02 100644
>> --- a/drivers/gpu/drm/xe/display/xe_display.c
>> +++ b/drivers/gpu/drm/xe/display/xe_display.c
>> @@ -503,6 +503,8 @@ int xe_display_probe(struct xe_device *xe)
>>  	if (!xe->info.probe_display)
>>  		goto no_display;
>>  
>> +	spin_lock_init(&xe->frontbuffer_lock);
>> +
>>  	display = intel_display_device_probe(pdev, &parent);
>>  	if (IS_ERR(display))
>>  		return PTR_ERR(display);
>> diff --git a/drivers/gpu/drm/xe/display/xe_frontbuffer.c b/drivers/gpu/drm/xe/display/xe_frontbuffer.c
>> index 113fc017ee948..74cd4b6dd2970 100644
>> --- a/drivers/gpu/drm/xe/display/xe_frontbuffer.c
>> +++ b/drivers/gpu/drm/xe/display/xe_frontbuffer.c
>> @@ -1,10 +1,13 @@
>>  // SPDX-License-Identifier: MIT
>>  /* Copyright © 2026 Intel Corporation */
>>  
>> +#include <linux/spinlock.h>
>> +
>>  #include <drm/drm_gem.h>
>>  #include <drm/intel/display_parent_interface.h>
>>  
>>  #include "intel_frontbuffer.h"
>> +#include "xe_bo.h"
>>  #include "xe_frontbuffer.h"
>>  
>>  struct xe_frontbuffer {
>> @@ -15,7 +18,18 @@ struct xe_frontbuffer {
>>  
>>  static struct intel_frontbuffer *xe_frontbuffer_get(struct drm_gem_object *obj)
>>  {
>> -	struct xe_frontbuffer *front;
>> +	struct xe_bo *bo = gem_to_xe_bo(obj);
>> +	struct xe_device *xe = xe_bo_device(bo);
>> +	struct xe_frontbuffer *front, *cur;
>> +
>> +	spin_lock(&xe->frontbuffer_lock);
>> +	cur = bo->frontbuffer;
>> +	if (cur)
>> +		kref_get(&cur->ref);
>> +	spin_unlock(&xe->frontbuffer_lock);
>> +
>> +	if (cur)
>> +		return &cur->base;
>>  
>>  	front = kmalloc_obj(*front);
>>  	if (!front)
>> @@ -28,7 +42,23 @@ static struct intel_frontbuffer *xe_frontbuffer_get(struct drm_gem_object *obj)
>>  	drm_gem_object_get(obj);
>>  	front->obj = obj;
>>  
>> -	return &front->base;
>> +	spin_lock(&xe->frontbuffer_lock);
>> +	cur = bo->frontbuffer;
>> +	if (cur) {
>> +		kref_get(&cur->ref);
>> +	} else {
>> +		cur = front;
>> +		bo->frontbuffer = cur;
>> +	}
>> +	spin_unlock(&xe->frontbuffer_lock);
>> +
>> +	if (cur != front) {
>> +		intel_frontbuffer_fini(&front->base);
>> +		drm_gem_object_put(front->obj);
>> +		kfree(front);
>> +	}
>> +
>> +	return &cur->base;
>>  }
>>  
>>  static void xe_frontbuffer_ref(struct intel_frontbuffer *_front)
>> @@ -40,9 +70,15 @@ static void xe_frontbuffer_ref(struct intel_frontbuffer *_front)
>>  }
>>  
>>  static void frontbuffer_release(struct kref *ref)
>> +	__releases(&xe->frontbuffer_lock)
>>  {
>>  	struct xe_frontbuffer *front =
>>  		container_of(ref, typeof(*front), ref);
>> +	struct xe_bo *bo = gem_to_xe_bo(front->obj);
>> +	struct xe_device *xe = xe_bo_device(bo);
>> +
>> +	bo->frontbuffer = NULL;
>> +	spin_unlock(&xe->frontbuffer_lock);
>>  
>>  	intel_frontbuffer_fini(&front->base);
>>  
>> @@ -55,8 +91,10 @@ static void xe_frontbuffer_put(struct intel_frontbuffer *_front)
>>  {
>>  	struct xe_frontbuffer *front =
>>  		container_of(_front, typeof(*front), base);
>> +	struct xe_bo *bo = gem_to_xe_bo(front->obj);
>> +	struct xe_device *xe = xe_bo_device(bo);
>>  
>> -	kref_put(&front->ref, frontbuffer_release);
>> +	kref_put_lock(&front->ref, frontbuffer_release, &xe->frontbuffer_lock);
>>  }
>>  
>>  static void xe_frontbuffer_flush_for_display(struct intel_frontbuffer *front)
>> diff --git a/drivers/gpu/drm/xe/xe_bo_types.h b/drivers/gpu/drm/xe/xe_bo_types.h
>> index beae25d3ad4be..46ffeeb184508 100644
>> --- a/drivers/gpu/drm/xe/xe_bo_types.h
>> +++ b/drivers/gpu/drm/xe/xe_bo_types.h
>> @@ -21,6 +21,7 @@ struct xe_device;
>>  struct xe_mem_pool_node;
>>  struct xe_vm;
>>  struct xe_exec_queue;
>> +struct xe_frontbuffer;
>>  
>>  #define XE_BO_MAX_PLACEMENTS	3
>>  
>> @@ -39,6 +40,8 @@ struct xe_exec_queue;
>>  struct xe_bo {
>>  	/** @ttm: TTM base buffer object */
>>  	struct ttm_buffer_object ttm;
>> +	/** @frontbuffer: Shared display frontbuffer, protected by xe_frontbuffer_lock */
>> +	struct xe_frontbuffer *frontbuffer;
>>  	/** @backup_obj: The backup object when pinned and suspended (vram only) */
>>  	struct xe_bo *backup_obj;
>>  	/** @parent_obj: Ref to parent bo if this a backup_obj */
>> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
>> index b1674a9e6c8c2..f45e3d3cba70e 100644
>> --- a/drivers/gpu/drm/xe/xe_device_types.h
>> +++ b/drivers/gpu/drm/xe/xe_device_types.h
>> @@ -7,6 +7,7 @@
>>  #define _XE_DEVICE_TYPES_H_
>>  
>>  #include <linux/pci.h>
>> +#include <linux/spinlock_types.h>
>>  #include <linux/workqueue.h>
>>  
>>  #include <drm/drm_device.h>
>> @@ -99,6 +100,9 @@ struct xe_device {
>>  #if IS_ENABLED(CONFIG_DRM_XE_DISPLAY)
>>  	/** @display: display device data, must be placed after drm device member */
>>  	struct intel_display *display;
>> +
>> +	/** @frontbuffer_lock: Protects BO frontbuffer lookup and lifetime. */
>> +	spinlock_t frontbuffer_lock;
> Without looking into the problem or the solution *at all*, the code
> smell for this line is bad.
>
> We've worked so hard to minimize all display-related stuff to the one
> pointer above, and adding more feels like a small defeat. This sticks
> out like a sore thumb.
>
>
> BR,
> Jani.
>
>>  #endif
>>  
>>  	/** @devcoredump: device coredump */

