Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1766606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 04:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2zdLwZU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F352910E211;
	Tue, 15 Dec 2026 04:28:43 +0000 (UTC)
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com
 [209.85.219.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57C2210FB73
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 01:27:35 +0000 (UTC)
Received: by mail-qv1-f49.google.com with SMTP id
 6a1803df08f44-921df8ee95bso1241546d6.3
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 17:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797298054; x=1797902854; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=COzT1Ru09MhdnHf+801CvHJv5Mpkk50IukNiI4ZlXAU=;
 b=j2zdLwZUoLwtVV5LPMB7PsjOi6Mwt6JCBxFgX8rIaEUsx7MZu/2ems5GrDiryMuoaR
 NfQHhh776+CNuAaPjIFBeYmW3Z1K1Rvd10FfNZpSs+t24NgaNOgRGmgAcbRlZimUpAC7
 7gdEkoseT2B3ZpvS6TtuPGpYDYB19pb79tRb4VQkf/3H0vnhIL8fn+/wmRWC/QoAPAs5
 E0/QKzvVzKSqSXdfPVL98+Bp1SKAwLfUznP0YDAuWHqJz1xQqYx73zssAIT7sy23s3+M
 sAZavZd5R1Dmqa2P6ihfUJmuWPH0S9mcogBr9tWpJznU1FuJJTfPPp78/aHHo4S3Ur5A
 mYdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797298054; x=1797902854;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=COzT1Ru09MhdnHf+801CvHJv5Mpkk50IukNiI4ZlXAU=;
 b=0AZGu3EhM2RWSSsNf4vE12O/0f7G/100Fwc9CKQE2p00GEviYLiqbZ/Yw+AHYICuAl
 sktE8iKdIxmvWn284X16xreXThlKm7LrxfPzYkPkeQSOT8A6G3up+CVfwszirWQWOAY7
 q7bjWngHVEm5Tzs3XqGPgvyCCCC/nZ7gE/DVcGYUU5Y7fncfuuxm5Q4l70Psp4miVamy
 k7plnl8kRZlMuS99W9kJ0l8fTUu6nRakjwuyKvwurr3mamwonyTyvbKTrU3Ugcq6svPu
 /x5PtTeuWdVK7kMmr8olGWFy/4VT+3WaWWqQUEehgmAXjAPGHz1eG5XL/Qb3h0rbwZE/
 omZg==
X-Forwarded-Encrypted: i=1;
 AL+hErGj/gMvxs4aSLI34FsxRCmrN89B2HHoJDzL6HOqekn+do5m4nV/IKVs6Jl09Xmr/1dHQLHmdwLNSQ==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/xvngDSMKKrqVjR9/rLwOl7KD55XQOL0ZDvGBdirRysT/9rfEV
 EE/TLfP1bNVQ3KOa0PyA/FxDOR5vTgOR7dDZp7eC1+RocwT8i3V3n8p1
X-Gm-Gg: AZFdTZcTg9HmCvGqujGj0/+A5qZkyurlR+1mp27rWxWsmkqDnpo24EJh53tiLflWEPB
 1eT4gxznpSHVff8OL9qpNbkqxY0B8bnO/mIDkcYYQREVlCLLQUIA2FsA0QEPqiG8Ol44gWydnLv
 Cn+r225+aJHwMvfhvHGoQtQZTfWwqNjho7AL+IB6tU4it4QZY/E6fnUF9YY1B/QfMQDJXMu5gCg
 xYSGNz/Z8pLomXJPl08FtcSg3MJPiYgrrJFKGX+l0rIe3erHA+Lc7hLZZ6V1wHKxXp+5HcYsrY0
 j827UwpkzbOmEqSfc9LtyiiNQQWtycukMHA9bdL/3duKM+gVEdDshZt8MHsFAzae26gLomDeFWm
 tFRmW4OZ7p2lLu7R8tenHGOcKDfmjzLxHjlOQOaEC53ZNoa0wKDL7XpVeJjqX+lAjNWfNJBumMM
 O+0T7sw4qIjwZOiNjc8BWItzOlWgFnXtGEGp4GWkceufmeHInjFb3Mtxp0VvunYtMQGTzUWFjNK
 prkrRvythYLKHhX6u+yrxk0r0yuarrp31+llCPF6GKgtj+FJSPQqh6Xz/VGKL9qQ6QKKYurOcGm
 raNtZHLJSvCLMNW+iFrRtl6ajV7k98naUvP8amPYUbW/chN9xS+wiE9ZwA7cnwsvYhZF079MKvl
 rgDHQNR7FvQ9uozJ/k8PJjSe3s3/1g4sb+Xx9rIA8JdOzonJzx+5xbIO2KFezD96+wfsef31K2C
 8rHGMhbw==
X-Received: by 2002:a05:620a:4694:b0:94a:d3ae:4a2e with SMTP id
 af79cd13be357-94b0022951bmr1524613685a.16.1797298053929; 
 Mon, 14 Dec 2026 17:27:33 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cad73065fsm55183485a.21.2026.12.14.17.27.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:27:33 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, rodrigo.vivi@intel.com,
 uma.shankar@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 ville.syrjala@linux.intel.com, jani.nikula@linux.intel.com,
 chaitanya.kumar.borah@intel.com, ankit.k.nautiyal@intel.com
Subject: [PATCH 3/3] drm/i915/hdmi: Allow fastset for GCP changes at 8 bpc
Date: Mon, 14 Dec 2026 20:27:27 -0500
Message-ID: <20261215012727.785000-4-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215012727.785000-1-alexandre.bury@gmail.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 04:28:42 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i915 sends the GCP packet on HDMI at 8 bpc too, which some firmware
doesn't: e.g. an Alder Lake-N firmware that sends only the AVI
infoframe. The first commit after boot then forces a full modeset, even
with the infoframes of the previous patch allowed to change.

VIDEO_DIP_CTL restricts the GCP DIP: "GCP is only supported with HDMI
when the bits per color is not equal to 8. GCP must be enabled prior to
enabling TRANS_DDI_FUNC_CTL for HDMI with bits per color not equal to 8
and disabled after disabling TRANS_DDI_FUNC_CTL" (ICL PRM, Vol 2c). The
ordering only applies to depths other than 8 bpc. i915 sends GCP at
8 bpc as well, and its data is always 0 there: no color indication,
and gcp_default_phase_possible() is false.

So at 8 bpc, let a fastset change the GCP packet, and write it in
intel_hdmi_fastset_infoframes(). When that turns the GCP DIP on, it
writes its single data register first. At other depths, including
6 bpc, a change of the GCP packet keeps forcing a full modeset.

Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18095
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Alexandre Bury <alexandre.bury@gmail.com>
---
 drivers/gpu/drm/i915/display/intel_display.c |  4 +-
 drivers/gpu/drm/i915/display/intel_hdmi.c    | 62 +++++++++++++++++---
 2 files changed, 56 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index c6b35c1e6..7a99254f8 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -5614,7 +5614,9 @@ intel_pipe_config_compare(const struct intel_crtc_state *current_config,
 
 	PIPE_CONF_CHECK_X_WITH_MASK(infoframes.enable,
 				    ~(exclude_infoframes | fastset_infoframes));
-	PIPE_CONF_CHECK_X(infoframes.gcp);
+	if (!(fastset_infoframes &
+	      intel_hdmi_infoframe_enable(HDMI_PACKET_TYPE_GENERAL_CONTROL)))
+		PIPE_CONF_CHECK_X(infoframes.gcp);
 	if (!(fastset_infoframes &
 	      intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_AVI)))
 		PIPE_CONF_CHECK_INFOFRAME(avi);
diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/i915/display/intel_hdmi.c
index 0d60e36e6..c87c44643 100644
--- a/drivers/gpu/drm/i915/display/intel_hdmi.c
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
@@ -1241,7 +1241,7 @@ static void vlv_set_infoframes(struct intel_encoder *encoder,
  * intel_hdmi_fastset_infoframes_mask - infoframes that a fastset can change
  * @crtc_state: the new CRTC state
  *
- * Returns: the infoframes.enable bits of the infoframes that
+ * Returns: the infoframes.enable bits of the infoframes and packets that
  * intel_hdmi_fastset_infoframes() can turn on or off and rewrite on the live
  * transcoder, so that a change in them doesn't need a full modeset. The data
  * of the HDR (DRM) infoframe can change on any fastset, but not its enable bit.
@@ -1249,14 +1249,28 @@ static void vlv_set_infoframes(struct intel_encoder *encoder,
 u32 intel_hdmi_fastset_infoframes_mask(const struct intel_crtc_state *crtc_state)
 {
 	struct intel_display *display = to_intel_display(crtc_state);
+	u32 mask;
 
 	if (!HAS_DDI(display) ||
 	    !intel_crtc_has_type(crtc_state, INTEL_OUTPUT_HDMI))
 		return 0;
 
-	return intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_AVI) |
+	mask = intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_AVI) |
 		intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_SPD) |
 		intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_VENDOR);
+
+	/*
+	 * "GCP is only supported with HDMI when the bits per color is not equal
+	 * to 8. GCP must be enabled prior to enabling TRANS_DDI_FUNC_CTL for
+	 * HDMI with bits per color not equal to 8 and disabled after disabling
+	 * TRANS_DDI_FUNC_CTL" (VIDEO_DIP_CTL). The ordering doesn't apply to
+	 * 8 bpc, where i915 sends GCP anyway, with no data. pipe_bpp is the same
+	 * in the old and the new state of a fastset.
+	 */
+	if (crtc_state->pipe_bpp == 24)
+		mask |= intel_hdmi_infoframe_enable(HDMI_PACKET_TYPE_GENERAL_CONTROL);
+
+	return mask;
 }
 
 static bool infoframe_is_enabled(const struct intel_crtc_state *crtc_state,
@@ -1265,6 +1279,34 @@ static bool infoframe_is_enabled(const struct intel_crtc_state *crtc_state,
 	return crtc_state->infoframes.enable & intel_hdmi_infoframe_enable(type);
 }
 
+static void hsw_update_gcp(struct intel_encoder *encoder,
+			   const struct intel_crtc_state *old_crtc_state,
+			   const struct intel_crtc_state *new_crtc_state,
+			   const struct drm_connector_state *conn_state)
+{
+	struct intel_display *display = to_intel_display(encoder);
+	unsigned int type = HDMI_PACKET_TYPE_GENERAL_CONTROL;
+	bool was_enabled = infoframe_is_enabled(old_crtc_state, type);
+	bool is_enabled = infoframe_is_enabled(new_crtc_state, type);
+	intel_reg_t reg;
+
+	if (was_enabled == is_enabled &&
+	    (!is_enabled ||
+	     old_crtc_state->infoframes.gcp == new_crtc_state->infoframes.gcp))
+		return;
+
+	reg = HSW_TVIDEO_DIP_CTL(display, new_crtc_state->cpu_transcoder);
+	if (!is_enabled) {
+		intel_de_rmw(display, reg, VIDEO_DIP_ENABLE_GCP_HSW, 0);
+		intel_de_posting_read(display, reg);
+		return;
+	}
+
+	intel_hdmi_set_gcp_infoframe(encoder, new_crtc_state, conn_state);
+	intel_de_rmw(display, reg, 0, VIDEO_DIP_ENABLE_GCP_HSW);
+	intel_de_posting_read(display, reg);
+}
+
 static void hsw_update_infoframe(struct intel_encoder *encoder,
 				 const struct intel_crtc_state *old_crtc_state,
 				 const struct intel_crtc_state *new_crtc_state,
@@ -1297,6 +1339,7 @@ static void hsw_fastset_infoframes(struct intel_encoder *encoder,
 				   const struct intel_crtc_state *crtc_state,
 				   const struct drm_connector_state *conn_state)
 {
+	hsw_update_gcp(encoder, old_crtc_state, crtc_state, conn_state);
 	hsw_update_infoframe(encoder, old_crtc_state, crtc_state,
 			     HDMI_INFOFRAME_TYPE_AVI,
 			     &old_crtc_state->infoframes.avi,
@@ -1320,13 +1363,14 @@ static void hsw_fastset_infoframes(struct intel_encoder *encoder,
  * @state: the atomic state of the fastset
  * @crtc: the CRTC
  *
- * Turns on or off and rewrites the AVI, SPD and vendor infoframes that the
- * fastset changes, and rewrites the HDR (DRM) infoframe if its data changed, of
- * the HDMI output of @crtc. intel_pipe_config_compare() only lets a fastset
- * turn on or off those in intel_hdmi_fastset_infoframes_mask(), and change
- * their data and that of the HDR infoframe. Called in the vblank evasion
- * critical section, so that no vblank falls between the infoframe writes and
- * the pipe register writes of the fastset.
+ * Turns on or off and rewrites the GCP packet and the AVI, SPD and vendor
+ * infoframes that the fastset changes, and rewrites the HDR (DRM) infoframe if
+ * its data changed, of the HDMI output of @crtc. intel_pipe_config_compare()
+ * only lets a fastset turn on or off those in
+ * intel_hdmi_fastset_infoframes_mask(), and change their data and that of the
+ * HDR infoframe. Called in the vblank evasion critical section, so that no
+ * vblank falls between the infoframe writes and the pipe register writes of
+ * the fastset.
  */
 void intel_hdmi_fastset_infoframes(struct intel_atomic_state *state,
 				   struct intel_crtc *crtc)
-- 
2.56.1

