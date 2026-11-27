Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2B1606A32D
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 14:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVIvLnGs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09F3110F0AC;
	Mon, 30 Nov 2026 13:59:57 +0000 (UTC)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C452910E576
 for <intel-xe@lists.freedesktop.org>; Fri, 27 Nov 2026 13:39:45 +0000 (UTC)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3b3e85baf7cso4758217a91.0
 for <intel-xe@lists.freedesktop.org>; Fri, 27 Nov 2026 05:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795786785; x=1796391585; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jsEuJpvlZZyQMdgxCFdQUwfLifMTW9CXYX26w+Rx/vg=;
 b=FVIvLnGsnQ6FtjhafIngnPdat0OYhaBs/KGoLQQfv+Xm3n87SVEsAPL0ClZ3Neholz
 6myxdBwy5ceLAnXBOroiZmUrBYGDUSRS30VmEb6bLPWPVIeefJ2tYX2g25Ridlf1Rd0e
 BRRDI7M0SFVq9WgKYfnxRKkaUq+gc+wWqrMSR0dCAO01imEOOmLh8UljpATcz6VgKrTu
 Cqik/Kk6/YVNZyjxj7IFJ9qGd3/s8MPUCr3WLBCnVPpooN9rQCQ/qE0fOMw6hPz1zRlp
 hQg+CEPvw8ehnPPXYNB/CEmzFXNKaBb0TyLv4X/VNwvAZ3DMQFtgtifmm3cF2BWv1BHW
 F2mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795786785; x=1796391585;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jsEuJpvlZZyQMdgxCFdQUwfLifMTW9CXYX26w+Rx/vg=;
 b=pb2IyVJB+i6QqdBMWRXoK9OpEeRlICC8mbIkuR4QtgC4uDX7iU4dNGTFaKbJi0mSmZ
 xvyENMUHb3588t9MnCwxqdLw9oFKj1V4gx5tSmkJzlS+fbZLC7W9moIxclQ7KNaIrQJX
 F0ycrfe1yT7mpDpPyzeJVeLVfXGKzxLlLcII68nSqsyUOsJ9ljXuyrn3uoWzzgISiy3p
 bgFSiDI+9d4cbx9BQwsWHuxU7NBdbwu7s8z3RbT64/ZCg3BSRaYdCSFfnAGUoJutYUjy
 eIlgPZRAGo7TK+hVpaFMwsck3AEPxSLKXXD2HFxUtAVQANC8GEPYN+XP/AH9i62fXdyO
 BAIg==
X-Forwarded-Encrypted: i=1;
 AL+hErHKb+9Sy6F7XPG/j/iDTRd2u4CthhwHU0ObsNR4HERlLuSzFA1zLf+OxQPL5O9/YvTmwR7kaRarDA==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/75u15A8rX4IPvGLvwuK88Ej7JNiwQUCDRFmjNW0IbH35VFbDL
 TbmvO8Q7hqXH+x9r3KESrUTByMZ/KYClprML5vuKnOebgCTLJSorwUJF
X-Gm-Gg: AZFdTZfk8ISzHogpHRUAcMta57Mp16XfVBDaQUHN6oLDURKnOVJeVQ0RxYw+cKIoA2w
 CoAPTNcEuNTF+oKozegOR4AjDcc/VE+c70k2a3bFDBI2e6AjSWosh5SM20AerVEnSGUcSXdKElQ
 bXUCWWWdOcB2XCZwNt2jAj8n/Tfm62+TqcVYUk7xalT/U+kM76+L9MAbbdJvZjC+RwjXGxIWs+u
 35n0mJwKCAMNAjiWfTAdl1BURqTjZ4eP0Is5rWUldICvq9/00E8ipz4740hjD2QSiZBQAg4Ej53
 9X3DyxDxpa0RAlhUVAjn+/SJ9xEybYL7961VM4/c/y1AEfp6ktILznkZ9K+GYWoEqUbvKmffb+l
 e4k1wr/v/UqhwX2XRc6GXI+d61VFb2yVM0asVJ7Y2eBupYajGvllo6NZpcDHzwPsS/vPsbgV6T4
 PZ5i51fcbfro7fvk30ZRG9LK3fdtsJaoze9ebjtBiN1GkCtUI3pKoYMidTmktN81qeEpwOVsuHB
 p9VzvXcbXTycuHzZseosu1X2rOnGdkqE7vfSIhRBCXBLl//XOWqL4p1n4hHl9kCjYA/l2DjYXVE
 NqIsB8B/W/NBFcfhEpCu8+W6xyzuBepzocxyAqBpQbZ4nJzHA54ntyrfXdN1EsxICkQMa2K6HAD
 39HyP/rjkL4gSfyiBlMN+C5MB5QvuAnwK7BBX4M9//AwCvFwPCQQf8fdFcKiw56OebuF+pxMwPP
 v94un9W+Mgyt8msusTDIHUT/53h8e5AIX5V0dGJOk=
X-Received: by 2002:a17:90b:3f0f:b0:3a0:b312:1fbe with SMTP id
 98e67ed59e1d1-3b41c9006d4mr33788171a91.23.1795786785058; 
 Fri, 27 Nov 2026 05:39:45 -0800 (PST)
Received: from LAPTOP-3B99V33A
 (ec2-18-138-229-8.ap-southeast-1.compute.amazonaws.com. [18.138.229.8])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41aab4729sm37846270a91.0.2026.11.27.05.39.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 27 Nov 2026 05:39:44 -0800 (PST)
From: "Bin Luo (University of Electronic Science and Technology of China)"
 <luob87709@gmail.com>
To: jani.nikula@linux.intel.com,
	rodrigo.vivi@intel.com
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/i915/display: hold frontbuffer ref across dirtyfb
 fence callback
Date: Fri, 27 Nov 2026 21:39:35 +0800
Message-ID: <20261127133935.1461-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 13:59:48 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

intel_user_framebuffer_dirty() stores the raw intel_frontbuffer pointer
in frontbuffer_fence_cb without taking a frontbuffer reference. If the
framebuffer is destroyed and its owner frontbuffer reference is dropped
before the reservation dma_fence signals,
intel_user_framebuffer_fence_wake() passes a freed intel_frontbuffer
pointer to intel_frontbuffer_queue_flush(), causing a use-after-free.

Take a frontbuffer reference via intel_parent_frontbuffer_ref() before
registering the fence callback, and embed a work_struct in
frontbuffer_fence_cb so intel_user_framebuffer_fence_wake() only
schedules the work item and drops the fence reference in atomic
dma_fence signaling context. Perform intel_frontbuffer_flush(), release
the frontbuffer reference with intel_parent_frontbuffer_put(), and free
cb from process context in intel_user_framebuffer_fence_work(). This
avoids calling intel_parent_frontbuffer_put() in atomic context, where
dropping the final reference can sleep on xe or deadlock on non-irqsafe
locks in i915.

Found by static code audit.

Fixes: 1bb2af547a4b ("drm/i915: Handle dma fences in dirtyfb callback")
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
Changes in v2:
- Embed struct work_struct in frontbuffer_fence_cb and move
  intel_frontbuffer_flush(), intel_parent_frontbuffer_put(), and kfree(cb)
  into intel_user_framebuffer_fence_work() so intel_parent_frontbuffer_put()
  is never invoked from atomic dma_fence signaling context (fixing the
  sleeping-in-atomic/deadlock issue flagged on v1).

Testing note:
Compile-tested on x86_64 with W=1 and KASAN for both i915
(drivers/gpu/drm/i915/display/intel_fb.o) and xe
(drivers/gpu/drm/xe/i915-display/intel_fb.o); not runtime-tested on
Intel display hardware.

 drivers/gpu/drm/i915/display/intel_fb.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_fb.c b/drivers/gpu/drm/i915/display/intel_fb.c
index 9d71f59..ee0665c 100644
--- a/drivers/gpu/drm/i915/display/intel_fb.c
+++ b/drivers/gpu/drm/i915/display/intel_fb.c
@@ -5,6 +5,7 @@
 
 #include <linux/dma-fence.h>
 #include <linux/dma-resv.h>
+#include <linux/workqueue.h>
 
 #include <drm/drm_blend.h>
 #include <drm/drm_gem.h>
@@ -2141,16 +2142,26 @@ static int intel_user_framebuffer_create_handle(struct drm_framebuffer *fb,
 
 struct frontbuffer_fence_cb {
 	struct dma_fence_cb base;
+	struct work_struct work;
 	struct intel_frontbuffer *front;
 };
 
+static void intel_user_framebuffer_fence_work(struct work_struct *work)
+{
+	struct frontbuffer_fence_cb *cb = container_of(work, typeof(*cb), work);
+	struct intel_frontbuffer *front = cb->front;
+
+	intel_frontbuffer_flush(front, ORIGIN_DIRTYFB);
+	intel_parent_frontbuffer_put(front->display, front);
+	kfree(cb);
+}
+
 static void intel_user_framebuffer_fence_wake(struct dma_fence *dma,
 					      struct dma_fence_cb *data)
 {
 	struct frontbuffer_fence_cb *cb = container_of(data, typeof(*cb), base);
 
-	intel_frontbuffer_queue_flush(cb->front);
-	kfree(cb);
+	schedule_work(&cb->work);
 	dma_fence_put(dma);
 }
 
@@ -2160,6 +2171,7 @@ static int intel_user_framebuffer_dirty(struct drm_framebuffer *fb,
 					struct drm_clip_rect *clips,
 					unsigned int num_clips)
 {
+	struct intel_display *display = to_intel_display(fb->dev);
 	struct drm_gem_object *obj = intel_fb_bo(fb);
 	struct intel_frontbuffer *front = to_intel_frontbuffer(fb);
 	struct dma_fence *fence;
@@ -2185,6 +2197,8 @@ static int intel_user_framebuffer_dirty(struct drm_framebuffer *fb,
 	}
 
 	cb->front = front;
+	INIT_WORK(&cb->work, intel_user_framebuffer_fence_work);
+	intel_parent_frontbuffer_ref(display, front);
 
 	intel_frontbuffer_invalidate(front, ORIGIN_DIRTYFB);
 
-- 
2.51.0.windows.1

