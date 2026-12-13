Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BE2606A32C
	for <intel-xe@archiver.kernel.org>; Sun, 13 Dec 2026 17:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=delmaradv.com header.i=@delmaradv.com header.a=rsa-sha256 header.s=google header.b=cQ7V4wJq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E1E210E741;
	Sun, 13 Dec 2026 17:33:31 +0000 (UTC)
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com
 [209.85.208.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15E3310F1DB
 for <intel-xe@lists.freedesktop.org>; Sun, 13 Dec 2026 02:08:07 +0000 (UTC)
Received: by mail-lj1-f170.google.com with SMTP id
 38308e7fff4ca-3b04c79c9b6so16680151fa.0
 for <intel-xe@lists.freedesktop.org>; Sat, 12 Dec 2026 18:08:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797127685; cv=none;
 d=google.com; s=arc-20260327;
 b=GckSCIwZjJzodw2+G6RKbbZTfpipZkYXQesG3eje7FgrFhLMvSVB9Om228lRbyluOx
 h8bEOkBHCK5Q9Cg0Y+uV9ke6E/ZM5s9xUOJshat0WaVvRpkvUDkrIGoJGv7PWZHe9v+0
 VkurouDplgsyw9hlPTBsslcAbdhtUaCpbIwQY4Md9SwB+qZkimIDVq2gxdai5Awx97Dw
 zW04afkhjJuTLL9+89DmO9La0xbhu61JZ+nc6hEuG+YbTtYBKfJt4rWfw0YVpuUs8h+s
 asTcUaVjTF1jtgsAd9IstZGJtmekS7qqA6bNX4p4JneXgq0fhFEuOVeITMXGqWRfBs/2
 /K8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
 fh=71hXy9cOCIHKLtgMppx8Mq+d0ZFiyyWn/gJAn+4KMOQ=;
 b=Eb/QZHiKAj8n6lpX2c9K/oOPcTL7e3qSe1oeeJuEbRHui4AafYK4ZU3XJpZRgPZBks
 gUSjI4cjqciuFbdcDYhpPGXhkuGS6NZJKsKZFUrrpUZPVd9cvy19ExCJq97+P6IQOsLO
 1wjg0+hH6xqs1u0qf8YtHb5ESNMSVTHFO1KjGyohQ08eoIRPvjiXvDatslywvJQPfAal
 gY+1sQK0g4nRgl4IfcknKsKrpg1OaoM2vbH5LjczC63JpjKVREmbUVkn0P078VpmPk/4
 0dXazcFE3NMOXGHUtJ4BtBt6L9aKAHerak5nKJPnzIlwE+uV2Xno9DJv/KdqF2EHcKG0
 PaVQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=delmaradv.com; s=google; t=1797127685; x=1797732485;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
 b=cQ7V4wJqK1hHkcNQdgrpiXSD3++zEZ//K7VCNyQsvtih/H1gplgNHyn6a70VorGjTH
 PcnxDq/5Loflg4Z3xD+nwwW7lyfzpxv6uETXIz/Mb/GYELYwXE6QCsh8ys0SUQilSBFK
 Z9cUsenctHLHglVjb42UuSrMsWudgKJzzaCpQomHiNMN7h9VH1h8cuRexcE+bpDirAgO
 y0p+BhPgTgpzo4BwBUs5oLi+8Go6RUQiChmAJhZ4Jj6N28rsHHpN0at5CQrUGPC6EmJ9
 DVgGLN5jeT3x4e2+2v59bUw/BUWk0auYo3nIVBUyh7D7S77ZkFo4akGo2rmAlaeRiAlA
 nY/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797127685; x=1797732485;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
 b=vRzN4xWc35zOuUXEeuS5PcE3Z4Gb9dPJqb1LfXNtvJPYnPYiQC3C49GTaNhgwPwaqz
 vA2cQG+4yO0LPWwv3KzTeiBkLeDeqg8i/tLkqeli4feZcbV5bybt6HH2hDD8QP1dNeMP
 aKrm16JxQe60OGertRIjwS1N2Vy1k5qQB7XtIpcyuGf0bvPPlBOKIsjLf9T4gEU758f+
 3fWv+WXaJttgBYMWk37C2n22jhGPde4pxjU9q8+2xODjrDu4warLxH99h2+uIuwe+4NC
 /0i3SUzeUcYuSLsmZuPThXrHRIXeasIa25W7NzM/p0Fv0Z/mW7r4f7VA2511T8xnw0gj
 dfEw==
X-Forwarded-Encrypted: i=1;
 AL+hErFb51ojAMEc5XdzJKl/3V6cO7l1XdnJwF77YZ7CsHv9deoIDmvxS/NWoeQq+wxS4PVyWiIxb/p6JA==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFVyBYEWTbsWtSEZelylu3U5191GRFfSyCa7w2CzpDze9QPWk87
 DD818kBLpvWDWMUmk6ZRnogLHQ2U0WKRWHeZ+ntHaN3dMxtUu7anVPf1A0ls3h0Ps54pMd8drxo
 Rf9Krf7hfkSVEf6WvbsugIIKDa0Z4DrFbg5cgRtKEPA==
X-Gm-Gg: AZFdTZfqXltbfaQyzYykGYHXtSXpTRSwEy7R1e2wYtBwcsqUFY8cTi+O7kPRtyVJgHB
 ZlLIcloAfV1ilRgeWY8PK1NwcRemb34NKRgROlKtErDfYkn18Qz5G+iAKwH/W7sIIxm0JkRisJa
 khJZA5YWGNfDbV2gsbufu7wrwue1mk5hzUSTl9JFhI+1M+mGHI/X/4niss+N3tjZLvt72N5uwiM
 CMA4niByE8clePakUk08pITfwbQ77AS/zOI8cfvTwTXkrYom92Y7eCT5yNkme9AP1FGrXSo9jPG
 x/8F74BVKS6E3j6Z3uGTehbhoV+Xz+0Sul/wtO6amyUaQ7yue5UW8ch7f7LgIQKMoT6Sr604aUG
 Wdh4lbUFUpEokXqPDMMpjnxty694zKDsSg9jFlJ0iMHeMroBW5GERwfpbtHY5ncWy4dOxs3zMwR
 y0CEOfCab9KfU86sq13RtINTLWBcg8OdWFSlad95CP2rE7QvFrpe8vxQ4tn1aB/uAhLGpGdkG5B
 D3U+AF2f/SeE0oJy0gENpqNx4OTD7BuooRXRRoeDwTPhaOlmX/UeTUmjsIEiK0vHJGwWjtVRlDU
 ScywFylJiI7mXf7MxO/jq97Pl8N50IovkFQ=
X-Received: by 2002:a05:6512:a88:b0:5c3:a4f1:2528 with SMTP id
 2adb3069b0e04-5c5128df14bmr707045e87.10.1797127685274; Sat, 12 Dec 2026
 18:08:05 -0800 (PST)
Received: from 673534119842 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 03:08:04 +0100
From: Andrew Kellogg <kellogg@delmaradv.com>
In-Reply-To: <20261028070404.1913843-3-vidya.srinivas@intel.com>
References: <20261028070404.1913843-1-vidya.srinivas@intel.com>
 <20261028070404.1913843-3-vidya.srinivas@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 03:08:04 +0100
X-Gm-Features: Aa3M54r7YSxe-wau7mQk_V062QVgjaaENoXHU_ejelIRQTB6J40yQ-nHBcOXfJM
Message-ID: <CALDVwUhZ5LLDDcFFUgciz5z5ESkmuj1MOk7bxMNwu2RanS9stg@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] drm/i915/display: Disable pipe joiner on WCL
To: Vidya Srinivas <vidya.srinivas@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 stable@vger.kernel.org, regressions@lists.linux.dev, 
 Uma Shankar <uma.shankar@intel.com>, Jani Nikula <jani.nikula@linux.intel.com>,
 Charlton Lin <charlton.lin@intel.com>, 
 Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vidya,

This patch took away display modes that worked on 7.2 for at least two
owners of the Dell XPS 13 DX13260 (Wildcat Lake, board 0865D8), so I
wanted to report it here.

My setup is a 5120x1440 ultrawide on USB-C DP alt mode (2 lanes HBR3,
through a dock, DSC on). On 7.2.15 the driver joins two pipes and the
monitor runs at 144 Hz (about 1306 MHz pixel clock), 10-bit. On 7.3.6
every mode above the single-pipe limit is rejected with CLOCK_HIGH,
including 120 Hz (966.8 MHz, just over the 960 MHz single-pipe maximum),
and the desktop falls back to 60 Hz.

With only the intel_dp_has_joiner() change reverted on 7.3.6, 144 Hz
works again. I have used it daily for two weeks, including dock
reconnects, with no underruns or corruption that I have noticed. The one
oddity is a WARN in snd_hda_spdif_ctls_unassign() at boot from the DP
audio ELD update. It shows up on stock 7.2.15 with the joiner active
too, not only with the revert.

A second owner of the same model reported a similar result on a Dell
U2725QE: 3840x2160 at 120 Hz used joined pipes B and C with DSC on
7.2.15, was rejected on 7.3.6, and came back with a joiner exception
for this model:
https://github.com/omacom/omarchy-pkgs/pull/3788

The commit message says joining is not supported and points to the
documented 4K60 maximum. Could you say what goes wrong when the joiner
is used on WCL? Is it a hardware problem that some configurations will
hit (underruns, hangs, power), or is the mode just not validated? If it
is the latter, would you accept an opt-in, such as a quirk for systems
known to work or a module parameter, instead of rejecting these modes
for everyone?

Omarchy, the distribution I use, plans to carry a model-specific quirk
for now, but I would rather this got sorted out upstream.

Thanks,
Andrew Kellogg
