Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55158606A31F
	for <intel-xe@archiver.kernel.org>; Sat,  2 Jan 2027 12:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=dnehring@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Fv1E4f19
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CD5D10ED37;
	Sat,  2 Jan 2027 12:41:09 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDEF710E4B8
 for <intel-xe@lists.freedesktop.org>; Sat,  2 Jan 2027 12:41:02 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798893661; mf=PGRuZWhyaW5nQGdteC5uZXQ+;
 rt=PGludGVsLXhlQGxpc3RzLmZyZWVkZXNrdG9wLm9yZz4=; d=gmx.net;
 s=s31663417:rsa-sha256:Ikk8KCADGouLUtN+WK8fkxLIQqZS
 dDb4sPHDasMoocy/7PEI5OjfTMIhu6v3L5A1Dw+XJgFKun+39FtWUtTDrra0LRKGgMf7bBZtyhJ
 WQdfTu8iywIa/TlVNfo0kyFhK4q4THuNcppZlSKnf0QKvfnqTRs8p7lGjamPKNA2UgKF2GlYesd
 4VeNGfG2Pvghquujfyxx81xD5yNTbf3K6KyAcj/hjQ/A0ITINb9+GRvDzHrhYLTqr2zOEw4KwNO
 gKC3nA7VytJ7F0vxBJMaQyVQDycEf4FCs5g6eOdTRjgshPBpKKBPSMYOCM+8OWqEXH7vkHZkd6n
 qWO8vV4vQnfwIg==;
Message-Instance: m=1; h=sha256: Yda7F3gpy0c9kGNQ8dLcqGq9Vs5kooiaNrWkNEZfPig=:
 yKSReUUvyCknUWiSNEnsb+CtdUIzGKdpeEUXf143NxU=, sha512:
 922V2D/xDI4KkofIJrdu2NwJqHQexs40kCZXBV0zT6aHiBFNUwdywdAWA0fVeDwHP/CbjJtLTJf86rAwVflpAQ==:
 3kDzWTG0x4SK/sfdI6aCRDKU1FR61GnzAlbEVJTo/Qc9xkPpdmmXQwDwikjqpsKOraMxpZc+hQt3mIeKLLQklg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1798893642; x=1799498442; i=dnehring@gmx.net;
 bh=vzgtM24GshSg+a0yLBBNZFuQw4O2mYPKSDtLpEt9IwQ=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
 MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=Fv1E4f19ahRsI7ndwIZTcdudkmfX9oMfIW3zt7Y8LKXGUseSLT10q1u1UkaO2lHz
 ULiqqfll5Tl3n1Xf7kPp26O4jIOCBmLUtXXHK+1XavNjspqsTD8DjTBol8VazbVYB
 ISs19LR0HHqkvtlHD7NrLwx1CLun0Wo3VAz9OoScVyuezI2xbIVC2X2874igExxM8
 Pf7nLI6WeTZxjqO5NHFUt/HFlp9rJR6iiK6HtPCBImnygdf80IJBv+mtfOqjnmtYP
 1D1Jt9HiLj3LDQHvYS4QxJsqv5872w23FIQwVjEU6p5upPCUAt3fFh8x+6g1IGtlX
 wmmd4NENMbFKb6Y2aA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MfYPi-1yCQTZ34q8-00eVj7; Sat, 02
 Jan 2027 13:40:41 +0100
Received: by nuc.fritz.box (Postfix, from userid 1000)
 id 210B312A22E; Sat, 02 Jan 2027 13:40:40 +0100 (CET)
From: Dirk Nehring <dnehring@gmx.net>
To: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org, rodrigo.vivi@intel.com,
 uma.shankar@intel.com, Dirk Nehring <dnehring@gmx.net>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>,
 Mario Kleiner <mario.kleiner.de@gmail.com>
Subject: [PATCH] drm/i915/display: Dither from more than 8 bpc to 8 bpc
Date: Sat,  2 Jan 2027 13:40:18 +0100
Message-ID: <20270102124018.591898-1-dnehring@gmx.net>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:uC+zXYT2poEVeOo5BJyb42tsglxtYnL+8j8Scxhvr34ndOt2kZK
 R1FxfoDcm7Z/qu0SExjwOziHvS8mB7uYKefTD9OIsurH2XtuPmsLUJTMxASz26HFHeqs0R6
 E+fCDBi+Vu7zCRixC1D27Vp47BJeTe5Sv6YkAXA6cawz8IhL0R7PCloylo2q9HDCXxQFcrk
 ly11HyMZdZNUJNYdlLO6g==
UI-OutboundReport: notjunk:1;M01:P0:v9Dir+B6KP0=;lVpt/b/Qb+VqdU0nLsqEiLVlMXO
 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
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A 10 bpc picture on an 8 bpc output shows banding, because the pipe just
cuts off the low bits. Dithering is only used for 6 bpc outputs.

i915 used to dither whenever the primary plane had more bits than the
pipe, until commit d328c9d78d64 ("drm/i915: Select starting pipe bpp
irrespective or the primary plane") broke the comparison and 8 bpc
pictures were dithered on 8 bpc outputs as well. Commit e8fa4270536d
("drm/i915: Only dither on 6bpc panels") then limited dithering to
6 bpc, also because the framebuffer can change without a modeset.

Since Broadwell the dither bit is in PIPE_MISC, which is written on
every commit, so no modeset is needed. Track the visible planes with
more than 8 bpc, like c8_planes, and dither to 8 bpc only while there
is one. This also follows the PRM: "Dithering should be enabled when
selecting a pixel color depth higher or lower than the pixel color depth
of the frame buffer."

A pipe with only 8 bpc planes is still never dithered, so 8 bpc pictures
reach the output unchanged. Haswell and older have the dither bit in
registers that are only written on a modeset, they stay as they are.

Link: https://lists.freedesktop.org/archives/dri-devel/2015-August/087818.=
html
Cc: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Mario Kleiner <mario.kleiner.de@gmail.com>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dirk Nehring <dnehring@gmx.net>
=2D--
Tested on Kaby Lake (HD 610, HDMI, 8 bpc, 1080p50) with the patch on top
of 7.3.11:

- Switching between 8 and 10 bpc framebuffers on the primary plane and an
  overlay turns dithering on and off without a modeset.
- Pipe CRCs of pictures with only 8 bpc planes are the same with and
  without the patch, full and limited range.
- 10 bpc values 32 33 34 35 36 came out as 8 8 8 8 9 before. Now they
  average 7.25 7.50 7.75 8.00 8.25, so the ramp is even. The hardware
  dithers downwards: in full range black and white stay exact, in limited
  range black is a mix of 15 and 16.
- igt: kms_plane, kms_pipe_crc_basic, kms_color, kms_hdr, kms_atomic,
  kms_plane_alpha_blend, kms_plane_multiple, kms_cursor_crc and
  kms_invalid_mode give the same results as before. A new kms_dither
  subtest for 10 bpc on 8 bpc is sent to igt-dev.

drm-intel-next was only built (i915 and xe, W=3D1, no warnings), not run.
Not tested on display version 11 and later, and not with xe.

 drivers/gpu/drm/i915/display/intel_display.c  | 13 +++++++-
 .../drm/i915/display/intel_display_types.h    |  1 +
 drivers/gpu/drm/i915/display/intel_plane.c    | 31 +++++++++++++++++++
 3 files changed, 44 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/dr=
m/i915/display/intel_display.c
index 2c61f4277..2040999e8 100644
=2D-- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -4488,6 +4488,16 @@ static int intel_crtc_atomic_check(struct intel_ato=
mic_state *state,
 	if (ret)
 		return ret;
=20
+	/*
+	 * Dithering to 8 bpc also changes 8 bpc pixels, so do it only while
+	 * a plane with more than 8 bpc is visible. PIPE_MISC is updated on
+	 * every commit, no modeset needed.
+	 */
+	if ((DISPLAY_VER(display) >=3D 9 || display->platform.broadwell) &&
+	    crtc_state->pipe_bpp =3D=3D 8 * 3)
+		crtc_state->dither =3D crtc_state->hbd_planes &&
+			!crtc_state->dither_force_disable;
+
 	ret =3D intel_wm_compute(state, crtc);
 	if (ret) {
 		drm_dbg_kms(display->drm,
@@ -4998,7 +5008,8 @@ intel_modeset_pipe_config(struct intel_atomic_state =
*state,
=20
 	/* Dithering seems to not pass-through bits correctly when it should, so
 	 * only enable it on 6bpc panels and when its not a compliance
-	 * test requesting 6bpc video pattern.
+	 * test requesting 6bpc video pattern. For 8bpc output it depends on
+	 * the planes, see intel_crtc_atomic_check().
 	 */
 	crtc_state->dither =3D (crtc_state->pipe_bpp =3D=3D 6*3) &&
 		!crtc_state->dither_force_disable;
diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/=
gpu/drm/i915/display/intel_display_types.h
index fbc8e80c7..ba1db7ea7 100644
=2D-- a/drivers/gpu/drm/i915/display/intel_display_types.h
+++ b/drivers/gpu/drm/i915/display/intel_display_types.h
@@ -1300,6 +1300,7 @@ struct intel_crtc_state {
 	u8 scaled_planes;
 	u8 nv12_planes;
 	u8 c8_planes;
+	u8 hbd_planes; /* more than 8 bpc */
=20
 	/* bitmask of planes that will be updated during the commit */
 	u8 update_planes;
diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/=
i915/display/intel_plane.c
index 59fb76941..a4da3c7b2 100644
=2D-- a/drivers/gpu/drm/i915/display/intel_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_plane.c
@@ -646,6 +646,7 @@ void intel_plane_set_invisible(struct intel_crtc_state=
 *crtc_state,
 	crtc_state->scaled_planes &=3D ~BIT(plane->id);
 	crtc_state->nv12_planes &=3D ~BIT(plane->id);
 	crtc_state->c8_planes &=3D ~BIT(plane->id);
+	crtc_state->hbd_planes &=3D ~BIT(plane->id);
 	crtc_state->async_flip_planes &=3D ~BIT(plane->id);
 	crtc_state->data_rate[plane->id] =3D 0;
 	crtc_state->data_rate_y[plane->id] =3D 0;
@@ -656,6 +657,32 @@ void intel_plane_set_invisible(struct intel_crtc_stat=
e *crtc_state,
 	plane_state->uapi.visible =3D false;
 }
=20
+static bool intel_format_is_hbd(u32 format)
+{
+	switch (format) {
+	case DRM_FORMAT_XRGB2101010:
+	case DRM_FORMAT_XBGR2101010:
+	case DRM_FORMAT_ARGB2101010:
+	case DRM_FORMAT_ABGR2101010:
+	case DRM_FORMAT_XRGB16161616F:
+	case DRM_FORMAT_XBGR16161616F:
+	case DRM_FORMAT_ARGB16161616F:
+	case DRM_FORMAT_ABGR16161616F:
+	case DRM_FORMAT_P010:
+	case DRM_FORMAT_P012:
+	case DRM_FORMAT_P016:
+	case DRM_FORMAT_Y210:
+	case DRM_FORMAT_Y212:
+	case DRM_FORMAT_Y216:
+	case DRM_FORMAT_XVYU2101010:
+	case DRM_FORMAT_XVYU12_16161616:
+	case DRM_FORMAT_XVYU16161616:
+		return true;
+	default:
+		return false;
+	}
+}
+
 static bool intel_plane_is_scaled(const struct intel_plane_state *plane_s=
tate)
 {
 	int src_w =3D drm_rect_width(&plane_state->uapi.src) >> 16;
@@ -914,6 +941,10 @@ int intel_plane_atomic_check_with_state(const struct =
intel_crtc_state *old_crtc_
 	    fb->format->format =3D=3D DRM_FORMAT_C8)
 		new_crtc_state->c8_planes |=3D BIT(plane->id);
=20
+	if (new_plane_state->uapi.visible &&
+	    intel_format_is_hbd(fb->format->format))
+		new_crtc_state->hbd_planes |=3D BIT(plane->id);
+
 	if (new_plane_state->uapi.visible || old_plane_state->uapi.visible)
 		new_crtc_state->update_planes |=3D BIT(plane->id);
=20

base-commit: b8c4a697aec6ad31c219b3481512ac2c3677ca64
=2D-=20
2.98.0

