Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0740A606A327
	for <intel-xe@archiver.kernel.org>; Sun, 13 Dec 2026 17:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kq/LUIwQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A99810F244;
	Sun, 13 Dec 2026 17:33:30 +0000 (UTC)
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com
 [209.85.217.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10ABF10E07F
 for <intel-xe@lists.freedesktop.org>; Sun, 13 Dec 2026 16:33:57 +0000 (UTC)
Received: by mail-vs1-f42.google.com with SMTP id
 ada2fe7eead31-7db7f87b82aso458029137.0
 for <intel-xe@lists.freedesktop.org>; Sun, 13 Dec 2026 08:33:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797179636; cv=none;
 d=google.com; s=arc-20260327;
 b=e4NzZAF8Dkw6iZexcIn5LNUeBcL3V2E4jlOdlHTWZSFezaBeAokfra3PFxzYL2oPYy
 KA9N/X6IDXXWu74fwdsy6KKLkx/HSTd4Cpim+KlPauxyZr7hQZcsHigZB64N744KTcMY
 +mMxjQ9QTtS6AkQkHGF3CLDWJjdP1/fXwISH3wZSv5Ch3PcJsAAs7/CcTkyAKNQYle4X
 a6cMBZTTkhdqdwccziOzB2iCIqT+254Ds7x3pHhPKL7+a8v1YkxBEDeBJKM6iZqu8B3C
 XqM7ch0ITRZqgdgoVkjlMbr/9G5Obopdk34ashJjpXAsVvWgzm2KPJDQJZ//8WQyWkOb
 K3hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ICZGDTj7ffLPXcFI4ZeLckFfv0K+e+PJP5hQFazDuLc=;
 fh=uEimTSh7CQoqAAqtUNiBDocyxamptsDtOda+ad+lSbY=;
 b=BY5WLQBn/dzHFO/shTjcdRizlJVln+v17T18cBdRDDA05BpQvp0LMdWSXc3XCEaLw6
 4HFWd1kKxK3/t/d9oArM6dK4pdEoV8Oyg4qOIhacW3GmlFnwK70ORkvgPBR9oNOP8ud8
 aiPVvjcd9WiRKHg6osnPTeLf7Ny30A3DVVzkwOpNdbxqEsCihJZ06j7Zq/dAKdV6ZqVW
 QtY65hvOyRcOmSSHhPeoJH27FqTVeX5WabfLf4H3pSgXeny1EWieZCafaX+TAkMFZ0EG
 GNsCw8HDp+QAtafEQx15MBGxkt6CnocqRXQiYzJS+WcI8hGU40kdDcYBtXFmUHa2Iroi
 4mRg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797179636; x=1797784436; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:subject:message-id:date
 :from:in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ICZGDTj7ffLPXcFI4ZeLckFfv0K+e+PJP5hQFazDuLc=;
 b=kq/LUIwQPtGa1KOcrnugwaXRWPppgiVdxnfNHWdahOwhoUUYzi/N4OBYk6oAN6wzrN
 l05UqBBed7Z1+3EI4wRjqZDs9+nVIghH/LsKHO08w2r/r2RHwlrHASTSIW61MdjDaPoL
 qAsd/eSvdseuCLp3fnVPYBlCYSV6doPAJG0tDdRnfylnudot0cdubmsy753zwXih+h3y
 XRZTC9FDOt7ULzCeFXLOMO/qT3gBn43JMXp8JgZ1EjBQ1/c4Zb5qBfLsrnlEN3NlDR19
 eI4AR/Eb40M5irYwQmyWlKP8fH+t+br6ISw9LV2lRA/l9P48FPnoXvhi009bsorYXt01
 h+vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797179636; x=1797784436;
 h=content-transfer-encoding:content-type:cc:subject:message-id:date
 :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ICZGDTj7ffLPXcFI4ZeLckFfv0K+e+PJP5hQFazDuLc=;
 b=RDiHvHCTYTGvTf4YtcVEZ56zrUpOxRfHtoQFJ6y7XGDbF7RnACKIRsqNiyReI4P8w8
 xw+vEBRlXRA5PkGL1xZLOLahUe05D5Acj5VsgyD2HogKqbmSBeRhP5l2d/vvNY32duWI
 /0tJzmDYfocDDiuvhKjY8lXxOcNuB32/0AVzU4UNUSM1Nuxb7U4rtHwgiyb1VcQpece2
 AIhNyDxP4Sm6VFYVmMPP6DWg+f5mc7gOEFVLVyNduQgKMxcvg9UnaQDLmJ17BCSEUSoR
 MJIzQOHm3fjOVkRPCR4J4tMpViaMgp308OPbbAPfvwquClNBhiX8jpOxjKuAyiF44iAv
 786Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGxvx/2wiKneRljnKo/RuHo8dF8j17fjDJRwjfEMeBloucg08YojCajzJh4f2vL7jNFofOIOqiV5g==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEkzuC73rSF8HeBR57g4EhUcyoCXwQ/E4XJvnmw0uP51clTGQeQ
 xag2ywFvTGDiv+Isd34rnErxXicfhLStcnlwffP48s7Px0jUjeyGlFmLixX3ImZX6jmvgoN6ppm
 QY9e33cI4pyZ0kTlAtLXqfRIYEidmjV0=
X-Gm-Gg: AZFdTZds8xu4oEhXb818Q0kvBndXs8XewroxXpjKDultpYSAVhzLj3hjcK5onIPaOeL
 Ia81jZgr8fclQf2UT5aeYS+4vpJ6dPhhjTt8zC9Ql6uSxI+Y6AzdamxQYcxYywVA+y9WKU0ioZB
 aJsOzBskCJC3uhgM6aafuC/kWo9OTq4+GaEQbnJhJvvgtbeAzD9dleKv9kSpGySTe6Oii/zfEt2
 lhnHERiuzdOAP8me2udpDOlxZcpGzxnD0n3d/DPL+9YMdQHJOCEoXE4yLyQeeJFtbxOiKdgLg6l
 Cgm8W7ZDW5n/sB6/gMOrNimF35x1K8CjcWad5z4tRKJmffzJOPTf5kM3eG+rEFv4DMuBiPTHiMH
 8W19qSx+DbmD1cioq64vaPn5kqHoFU2ZiDsXAjUnA/WKxmg7DQoSzNd77UiBBSDkMplD5vyrRW9
 F6oyOcDU2dbX8xpx13BbAc0EA1zoynrWbQgKahrUQFMZ5+QARiEa9fshKl
X-Received: by 2002:a05:6102:3746:b0:7db:75dc:714c with SMTP id
 ada2fe7eead31-7db8e1c3c59mt1671369137.23.1797179635749; Sun, 13 Dec 2026
 08:33:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-xps9520-psr-setup-time-v1-1-692c17859301@gmail.com>
In-Reply-To: <20261127-xps9520-psr-setup-time-v1-1-692c17859301@gmail.com>
From: Ani Aggarwal <antiani100@gmail.com>
Date: Sun, 13 Dec 2026 08:33:18 -0800
X-Gm-Features: Aa3M54pGGu5qhUwj4l8sGMlCytOjOIaIjPi_rWwKQf1BapBPhWXLGybR4_ryzMw
Message-ID: <CAOE9uVYKYpocOvv2aNJZsR63dzCxM1Ke1xpvooTzQSj11QVWhA@mail.gmail.com>
Subject: Re: [PATCH] drm/i915/psr: Add quirk to ignore PSR setup time on Dell
 XPS 15 9520
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 Jani Nikula <jani.nikula@linux.intel.com>,
 =?UTF-8?Q?Jouni_H=C3=B6gander?= <jouni.hogander@intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sun, 13 Dec 2026 17:33:25 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Gentle ping on this one, no rush. Happy to rework it if a different
approach is preferred (e.g. matching on the panel EDID instead of the
PCI subsystem ID).

The Xe.CI.FULL CI failures (xe_pmu on PTL, kms_hdmi_audio_bw skip on
BMG) look unrelated to me, since the quirk only matches 8086:46a6 /
1028:0b19.

Cheers,
Ani Aggarwal


On Fri, Nov 27, 2026 at 10:22=E2=80=AFAM Ani Aggarwal via B4 Relay
<devnull+antiani100.gmail.com@kernel.org> wrote:
>
> From: Ani Aggarwal <antiani100@gmail.com>
>
> The Samsung OLED panel (EDID SDC 0x414d, sink OUI ba:41:59) in the
> Dell XPS 15 9520 reports a PSR setup time of 330 us: DPCD 0x071 bits
> 3:1 are 000b, the default encoding. Its only mode, 3456x2160@60 with a
> 528.19 MHz pixel clock, htotal 4016 and vtotal 2192, has a 32 line
> vertical blank of about 243 us. intel_psr_entry_setup_frames()
> therefore rejects PSR on this display version 13 (ADL-P) platform:
>
>   PSR condition failed: PSR setup time (330 us) too long
>
> so the panel never gets PSR, DC5/DC6 are never entered and the package
> does not go below PC3 with the panel on.
>
> Forcing the check to pass (a 220 us setup time, which fits the vblank)
> lets PSR1 enable. The sink enters self refresh on a static screen, no
> PSR aux or sink errors were seen, and idle package C-state residency
> moves from PC2/PC3 to PC6 and PC8.
>
> Before display version 20 the setup time is only compared with the
> vblank length and is not programmed into the hardware, so add a DPCD
> quirk for this machine and panel that skips the check.
>
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17943
> Cc: stable@vger.kernel.org
> Signed-off-by: Ani Aggarwal <antiani100@gmail.com>
> ---
> Tested on 6.18.64 with this backported; build-tested with W=3D1 on
> drm-intel-next.
>
> This is my first patch, please let me know if I need to change anything!
> ---
>  drivers/gpu/drm/i915/display/intel_psr.c    |  9 +++++++++
>  drivers/gpu/drm/i915/display/intel_quirks.c | 16 ++++++++++++++++
>  drivers/gpu/drm/i915/display/intel_quirks.h |  1 +
>  3 files changed, 26 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i=
915/display/intel_psr.c
> index 438cb1502..5a7a35bfb 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> @@ -1347,6 +1347,15 @@ static int intel_psr_entry_setup_frames(struct int=
el_dp *intel_dp,
>                 return -ETIME;
>         }
>
> +       /*
> +        * Before display version 20 the setup time is only checked again=
st
> +        * the vblank length, never programmed, so a quirk can skip the c=
heck
> +        * for panels that report a setup time they don't need.
> +        */
> +       if (DISPLAY_VER(display) < 20 &&
> +           intel_has_dpcd_quirk(intel_dp, QUIRK_IGNORE_PSR_SETUP_TIME))
> +               return 0;
> +
>         if (intel_usecs_to_scanlines(adjusted_mode, psr_setup_time) >
>             adjusted_mode->crtc_vtotal - adjusted_mode->crtc_vdisplay - 1=
) {
>                 if (DISPLAY_VER(display) >=3D 20) {
> diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/dr=
m/i915/display/intel_quirks.c
> index ec3a79c87..cce29a9b6 100644
> --- a/drivers/gpu/drm/i915/display/intel_quirks.c
> +++ b/drivers/gpu/drm/i915/display/intel_quirks.c
> @@ -94,6 +94,14 @@ static void quirk_disable_edp_panel_replay(struct inte=
l_dp *intel_dp)
>         drm_info(display->drm, "Applying disable Panel Replay quirk\n");
>  }
>
> +static void quirk_ignore_psr_setup_time(struct intel_dp *intel_dp)
> +{
> +       struct intel_display *display =3D to_intel_display(intel_dp);
> +
> +       intel_set_dpcd_quirk(intel_dp, QUIRK_IGNORE_PSR_SETUP_TIME);
> +       drm_info(display->drm, "Applying ignore PSR setup time quirk\n");
> +}
> +
>  static void quirk_disable_psr2(struct intel_display *display)
>  {
>         intel_set_quirk(display, QUIRK_DISABLE_PSR2);
> @@ -303,6 +311,14 @@ static const struct intel_dpcd_quirk intel_dpcd_quir=
ks[] =3D {
>                 .sink_oui =3D SINK_OUI(0x00, 0x22, 0xb9),
>                 .hook =3D quirk_disable_edp_panel_replay,
>         },
> +       /* Dell XPS 15 9520 with the 3.5K OLED panel */
> +       {
> +               .device =3D 0x46a6,
> +               .subsystem_vendor =3D 0x1028,
> +               .subsystem_device =3D 0x0b19,
> +               .sink_oui =3D SINK_OUI(0xba, 0x41, 0x59),
> +               .hook =3D quirk_ignore_psr_setup_time,
> +       },
>         /* Dell XPS 16 DA16260 */
>         {
>                 .device =3D DEVICE_ID_ANY,
> diff --git a/drivers/gpu/drm/i915/display/intel_quirks.h b/drivers/gpu/dr=
m/i915/display/intel_quirks.h
> index c64d0fc39..1d05fd439 100644
> --- a/drivers/gpu/drm/i915/display/intel_quirks.h
> +++ b/drivers/gpu/drm/i915/display/intel_quirks.h
> @@ -25,6 +25,7 @@ enum intel_quirk_id {
>         QUIRK_DISABLE_PSR2,
>         QUIRK_ENABLE_DPCD_BACKLIGHT,
>         QUIRK_ALLOW_EDP_JOINER,
> +       QUIRK_IGNORE_PSR_SETUP_TIME,
>  };
>
>  void intel_init_quirks(struct intel_display *display);
>
> ---
> base-commit: accacc0e5e1f1446af365770e88d344b7786ac82
> change-id: 20261124-xps9520-psr-setup-time-c24d3512cf2b
>
> Best regards,
> --
> Ani Aggarwal <antiani100@gmail.com>
>
>
