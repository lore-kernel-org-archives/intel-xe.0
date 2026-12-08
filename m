Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C270606A334
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 13:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G40diKGh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF0D910E70B;
	Tue,  8 Dec 2026 13:41:12 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22A0910F739
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 00:11:12 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so39087705e9.3
 for <intel-xe@lists.freedesktop.org>; Mon, 07 Dec 2026 16:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796688670; x=1797293470; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FfPgydQE4+XgBwDb4PGlPNw47egRHpQbE2AJ8X4jrH8=;
 b=G40diKGhheUEt7VU4uWG2GpfF/yKiUV6qqqj4nA7+wQMWNvNoSOWGTW2xVBModM1U3
 +pU3xMCqTYJcUojyAfHXosI7WjQ5mKvzVmFRqA45//BWIuftfKkMzKI0CPIoGBpEdYKE
 bXHpPnUccIGNr/DBnDiMq2EZX3oaorPJ4nT1TaqCmSnda28aGfoLLCCHTmy7EqCny+c4
 0v8koZPZ6B9c+Lpw21/zM3nia/YPo7WWuZn2TEwKDUN6nP+IB/JU/u6Vgw5a9Y8gw/wy
 +Cc9IND0RvyFTZV46vQzC0mXBYz9ensYtOh/GtuHbNyPDFy3LSnroLgkPW3MQRK5A4cy
 F9wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796688670; x=1797293470;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FfPgydQE4+XgBwDb4PGlPNw47egRHpQbE2AJ8X4jrH8=;
 b=1yLHpyqxF/hO4AtuTvZpln+4SbF32zVygiF7TSgoMzZeqmCrrhupflZ9/JZcuZirzF
 6vXx2zwjCXyXm20/9Vq0ugehFO8giJCfZKQ2Z55biqndO5MExCnawQ7VvtTteP7ytt5k
 84UoeCRztTer5B6nGxF+PGOOjMWIz3xyEcvDNcctrMFSta/0cxjFSEFT8PCjnbWqCEYQ
 KuRZ6FTr2x4Tp1IztDY3VspTuVAiCBQfSxPRzaOsFSu2zVpXxVs+dbtx55wO+yciW/+x
 4ReVQx2/C0wJVcO1kEM5wM3ySldyrr5EOgax69J0ONS1RLqwZb+Pe+btMbXwIN7fYDBk
 DAGw==
X-Forwarded-Encrypted: i=1;
 AL+hErEgoFRr54JWpLWxVxhZGNY2uvBvPJg5OsAP2t0goR1bwPiHSvasDavp1HUsqnxvnkOHrLmMhgQLyA==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9+j/EeCCRQzmpNr8VRtwBd0pLvQKHAxh0TRQiwQEWS2+d9Izlm
 P4WPm/YfrH02hclIQSR8gPhdaNkIORW+4DQVhLAWVJqitnsPp9pkC7QZ
X-Gm-Gg: AZFdTZev2BjCZYXhm6VY7G98GSh+DK8RH/03fHLqzOMjhzl7b7HkD8gV1lcnyLdz4Ol
 SwKj1E8SAKCryv53z6tclBlJdWkh0/+tOXabGvf6dTGeWbq9u+WLdlE1tMJ9KTvFqz6HHd+lAvQ
 mXw/WE6YOZ9KsNeKzCAG8ON5k5ARK+6k4pfZ6K/miuiNW4jZ21BZ1HoBXLDnXB2xn6GgkvqeHET
 TPO+tCboPIj5WGHkyznP3L9XyYPrBA2hKOwwi7j3KwNdga3RW00XVEDP4koJdWGquIFci9lUQJU
 sPZ9ntTdtbnG6Y7gURdx/J2fGdzPhKuaZ5DwkfkZQosGkODS0li5duIlBEKXjNJIAuwaFx1/Iut
 R6YkBfcl9v47Al1TfS0mNLS+/MRQVrC4Y+5VkRkbRhZmJt5KZssgyrxMoX0+tzWCISTv5wpaOJ6
 Zt8MAxORfqV6gXMJn9jSv6lnkhIUmFFBi1Ffy/JvKIbpHCHegID0an3xOMHWA55cdam1Tcjxw+O
 rUI0YW2zyXt9pNrsVBbKuaFDNMT2ymXuaYWiY6XzrAHA18EWQp/30eNC9CYWZNqTzKHSG3G2VTR
 M0tm9sevFNoZZ/m0pHrOJJEUdPjrTqdjli41UJAY3RuIWYSEuZ8Lq820e9U=
X-Received: by 2002:a05:600c:1384:b0:4bb:e25c:e9f6 with SMTP id
 5b1f17b1804b1-4bbeb8eed24mr258104305e9.30.1796688670074; 
 Mon, 07 Dec 2026 16:11:10 -0800 (PST)
Received: from gandalf.magpie-herring.ts.net ([87.74.73.69])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bf478bsm24686515e9.11.2026.12.07.16.11.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 16:11:09 -0800 (PST)
From: Zak Brighton Knight <zakbrightonknight@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Zak Brighton Knight <zakbrightonknight@gmail.com>
Subject: [PATCH v2] drm/i915/backlight: Keep ACPI backlight requests while the
 panel is off
Date: Tue,  8 Dec 2026 00:10:32 +0000
Message-ID: <20261208001032.2762766-1-zakbrightonknight@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261103140235.1032320-1-zakbrightonknight@gmail.com>
References: <20261103140235.1032320-1-zakbrightonknight@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 13:41:11 +0000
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

intel_backlight_set_acpi() drops brightness requests from the ACPI
video driver when the connector has no crtc. Mutter detaches the
connector from its crtc when it turns the screen off, so a request
made then is lost. The ACPI video driver still reports the new level,
but the panel comes back on at the old one.

GNOME's login screen dims the screen and turns it off. On the next key
press it restores the brightness before the screen is back on. A
ThinkPad T520 came back dim this way.

Keep the level as intel_panel_set_backlight() does, so it is applied
at the next backlight enable. Skip only the hardware write when there
is no crtc. Some platforms need the crtc for that write. That is why
commit 260d8f98ef9d ("drm/i915: Remove most INVALID_PIPE checks from
the backlight code") kept the check for the driver init race.

Fixes: 752aa88a1e78 ("drm/i915: make backlight functions take a connector")
Signed-off-by: Zak Brighton Knight <zakbrightonknight@gmail.com>
Signed-off-by: Zak Brighton Knight <zakbrightonknight@gmail.com>
---
v2:
- Shorter commit message. No code change.
- The AI note moved below the cut.

v1: https://lore.kernel.org/all/20261103140235.1032320-1-zakbrightonknight@gmail.com/

Intel CI didn't run on v1 because my address isn't on its allowlist.
Could someone trigger it for this version please?

Tested on the T520 with v7.4-rc1 plus this patch and lockdep on. A level
set while the screen is off is now kept, also across a suspend. v1 has
the details, including one corner case that changes.

I couldn't test the case the check was kept for. That is a BIOS request
during driver init, before the modeset readout has set the crtc. The
driver used to ignore such a request. Now it saves the level and applies
it at the next backlight enable.

An AI coding assistant (Claude by Anthropic) helped find the cause and
draft this patch.

 drivers/gpu/drm/i915/display/intel_backlight.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_backlight.c b/drivers/gpu/drm/i915/display/intel_backlight.c
index b128896cb1c2..2310a9258b1b 100644
--- a/drivers/gpu/drm/i915/display/intel_backlight.c
+++ b/drivers/gpu/drm/i915/display/intel_backlight.c
@@ -310,13 +310,7 @@ void intel_backlight_set_acpi(const struct drm_connector_state *conn_state,
 	struct intel_panel *panel = &connector->panel;
 	u32 hw_level;
 
-	/*
-	 * Lack of crtc may occur during driver init because
-	 * connection_mutex isn't held across the entire backlight
-	 * setup + modeset readout, and the BIOS can issue the
-	 * requests at any time.
-	 */
-	if (!panel->backlight.present || !conn_state->crtc)
+	if (!panel->backlight.present)
 		return;
 
 	mutex_lock(&display->backlight.lock);
@@ -332,7 +326,15 @@ void intel_backlight_set_acpi(const struct drm_connector_state *conn_state,
 					 panel->backlight.level,
 					 panel->backlight.device->props.max_brightness);
 
-	if (panel->backlight.enabled)
+	/*
+	 * Lack of crtc may occur during driver init because
+	 * connection_mutex isn't held across the entire backlight
+	 * setup + modeset readout, and the BIOS can issue the
+	 * requests at any time. There's no crtc either while
+	 * userspace has the panel turned off. Keep the level
+	 * anyway, it's applied when the backlight is next enabled.
+	 */
+	if (panel->backlight.enabled && conn_state->crtc)
 		intel_panel_actually_set_backlight(conn_state, hw_level);
 
 	mutex_unlock(&display->backlight.lock);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.0

