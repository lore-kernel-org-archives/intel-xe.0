Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8283606A693
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 14:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjygbcGP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A936210F0B1;
	Mon, 30 Nov 2026 13:59:59 +0000 (UTC)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F46B10E94B
 for <intel-xe@lists.freedesktop.org>; Thu, 26 Nov 2026 06:08:26 +0000 (UTC)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3b3a42a4bcdso2845305a91.0
 for <intel-xe@lists.freedesktop.org>; Wed, 25 Nov 2026 22:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795673306; x=1796278106; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2yyDoeUfOAGstlBUWiMGIeqYp1mC1ESfIoYKc0SeXTw=;
 b=yjygbcGPPm9Y4y3XRhKEjrd69DwNnq8dVS/XqHHum6AQCRkSA2rEZR3AuAefjnmKoo
 duaeYc7yiR7zbpD4oY3X9CuMBDr9LJFfyUFJdajW2qWoWP9Tqy5OIaVdmpTYuvyPtAls
 91bqYXH7NUI3AOCuH20ULHFhF8N6iymAZToqORCs+8cXX6GcM5+KQ5cOO/Cushay+G2u
 4kX65vlbF1406C4h+ylxr5BSGL+Ta4xGQH/nowe2tXFJ/K3JGS//wOl+H0fAZ6fymbNw
 DsEbVHJoBGvkzJZjuOPEjHLU545DnVKem1BQioP7ubT45TEtzLG1gki8fsO3yZjp41wI
 GOrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795673306; x=1796278106;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2yyDoeUfOAGstlBUWiMGIeqYp1mC1ESfIoYKc0SeXTw=;
 b=W+P8bzkyg3CBPQTStm7aRcNMcRFwn3SVBuBubKI0v4Ds+jkPhSxJclpWW/MOKEmGG4
 9st0+MEPTYpfXnnHz4lkoPMapTb+UPqfiBpzSD0y6RGrkqPFMV1B+5Gj1wPMxpH7mEkb
 n5YMXk/y6HrcvAkxZSH4+8C8U6ngT2SUsWYIS4aB3bDwulmTKTpizNmxAotU3AEztLYf
 f7+zoP9p5pjvDgEtyqe7MZmfsKwz1L5kzTM8oXj1yW3nS/z0PWYhARBkTfEOVkQsl7r1
 Ttj9W8VR+q2GFPuYjsms7NJO2pNXLu0HEMstThpDouX2kddK/mA/AP3StLP+jHQry0qK
 8rmw==
X-Forwarded-Encrypted: i=1;
 AL+hErGmK4PHljQzNHW/own14/CgwADtZ8PfvwYiujCKXN9NlOWAEVNzo1Blbf6ldAXMdlBPCm7BtSRIQQ==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z83hEknGifJF0xy/lww+zOeA5iauojFss0xS4xwDuAw+EhsNcgf
 MtdMIEwRXqZiyYrszqNdPN1xNPuv6MH43fhwwtYZRkdPA1tZdrDRnVFP
X-Gm-Gg: AZFdTZejoDyeFPAp1plWxN4s2RqcKU5anLWrR5leNW461DnSfGrQ02xesafS5RmF4Fb
 TROTc9tLN8RoOXxAK31K9KfoTKEYRPRefU3JmfDprxmW6j/JoIncKNszhab6W3VIdhJlzO7KKti
 kHK/30X6nxYnawLsko9V0VonOcxc60gS7GZf5PQ4GwMwcg6j2GlP+XRj5ISCCXXRIkGDKQWZSQc
 c7BEqXSWOJXKBz4EtnuF6Wkbd3HRD2MK/ymlX4JcI4jJumt4c6sGGCthsAW1DpDydy69QllaTU3
 Qf1g8BjJsDbHsYYXGC/HLnxOgeDRASYyIZwLIVxjFMPB9e73tvQOqsfsTT4rLCxckfWg1g8Q4qr
 sc5V1vOGHSp8AUuwyLzysY+gLyYGlG4ehqPM7EjtZrFis44Sf9QDyRNrRWlUw5Fz0EZHPRO4xVj
 u7m5bbZb6WNMqBQbF8J/mqDWbDSQtrMwIOiytRRmkgsXH6MJe37fZVQxa6u+fLI3xzMDZe1X7sQ
 yt8qimsOIYpqPEWoSPbzOQEY4l8s5LDXoqJNShjwEE8muyjjhISW6Hej8E2J9n9lclug5cvBRUA
 UEXNPhg3qX3gys6Eq457tOBkffGzL7G4HV7Ds5h9di2YRd/f6KYviCSe12OGw6+pHWLQRT4cVKO
 RJGqdVOlr1H/1fgZVQm0r1KKqhtkboialM7Iq6Vm7dsaXGHEmFtoTmbGabKMEXd5mFSDdn/LgkN
 tIt28qY7OS5dECIrK7AlTlQ6eNH3EbHsDK0ANQ16E5VQ==
X-Received: by 2002:a17:90b:2ecb:b0:3ac:8446:c1a5 with SMTP id
 98e67ed59e1d1-3b41c988620mr17565188a91.48.1795673305926; 
 Wed, 25 Nov 2026 22:08:25 -0800 (PST)
Received: from LAPTOP-3B99V33A
 (ec2-3-38-183-164.ap-northeast-2.compute.amazonaws.com. [3.38.183.164])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad92c07sm31324076a91.13.2026.11.25.22.08.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Nov 2026 22:08:25 -0800 (PST)
From: "Bin Luo (University of Electronic Science and Technology of China)"
 <luob87709@gmail.com>
To: jani.nikula@linux.intel.com,
	rodrigo.vivi@intel.com
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/i915/display: hold frontbuffer ref across dirtyfb fence
 callback
Date: Thu, 26 Nov 2026 14:08:18 +0800
Message-ID: <20261126060818.1654-1-luob87709@gmail.com>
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
registering the fence callback, and release it via
intel_parent_frontbuffer_put() in intel_user_framebuffer_fence_wake()
after queuing the flush.

Fixes: 1bb2af547a4b ("drm/i915: Handle dma fences in dirtyfb callback")
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
Found by code inspection. Compile-tested on x86_64 with W=1 and KASAN
for both i915 (drivers/gpu/drm/i915/display/intel_fb.o) and xe
(drivers/gpu/drm/xe/i915-display/intel_fb.o); not runtime-tested on
Intel display hardware.

 drivers/gpu/drm/i915/display/intel_fb.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_fb.c b/drivers/gpu/drm/i915/display/intel_fb.c
index 9d71f59..3bbbedc 100644
--- a/drivers/gpu/drm/i915/display/intel_fb.c
+++ b/drivers/gpu/drm/i915/display/intel_fb.c
@@ -2148,8 +2148,10 @@ static void intel_user_framebuffer_fence_wake(struct dma_fence *dma,
 					      struct dma_fence_cb *data)
 {
 	struct frontbuffer_fence_cb *cb = container_of(data, typeof(*cb), base);
+	struct intel_frontbuffer *front = cb->front;
 
-	intel_frontbuffer_queue_flush(cb->front);
+	intel_frontbuffer_queue_flush(front);
+	intel_parent_frontbuffer_put(front->display, front);
 	kfree(cb);
 	dma_fence_put(dma);
 }
@@ -2160,6 +2162,7 @@ static int intel_user_framebuffer_dirty(struct drm_framebuffer *fb,
 					struct drm_clip_rect *clips,
 					unsigned int num_clips)
 {
+	struct intel_display *display = to_intel_display(fb->dev);
 	struct drm_gem_object *obj = intel_fb_bo(fb);
 	struct intel_frontbuffer *front = to_intel_frontbuffer(fb);
 	struct dma_fence *fence;
@@ -2185,6 +2188,7 @@ static int intel_user_framebuffer_dirty(struct drm_framebuffer *fb,
 	}
 
 	cb->front = front;
+	intel_parent_frontbuffer_ref(display, front);
 
 	intel_frontbuffer_invalidate(front, ORIGIN_DIRTYFB);
 
-- 
2.43.0

