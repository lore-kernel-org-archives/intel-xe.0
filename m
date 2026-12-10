Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8102B606A329
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 13:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=RHg5FbvV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 482BD112AA9;
	Thu, 10 Dec 2026 13:35:56 +0000 (UTC)
Received: from mail-106109.protonmail.ch (mail-106109.protonmail.ch
 [79.135.106.109])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EBA010E23F
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 06:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1796883619; x=1797142819;
 bh=+roHfMkl4ar1qplQ6rWYJJ6gJ1+YIa3QvsMdiK2nsio=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=RHg5FbvVjtwy+CRa9ItqtzHjl1phwRj1wOTLXy9eLxHhBz4l5A7wktSnf3zZyVc5h
 JQi0OA9u7td/qauXO0iKqmM2JcikIHQBg6tGUjzR39JNJGdakogbOdA3/aVi4EVSdE
 I/9xTr6kxlPItAF9ABDbWElq4ycV2iyKVzG5EzMY/Aus482qtTx+xe0vrhmA+bei2T
 PuFlLZr/8ht7AzGgmki9zbD9DQb37i4egfm+SHs7x3eUt+miinppMKd71LZMt08lQ6
 Kg3zALuSjYlyZgVBC73e5lf0yvkjxhcW1vrxdJafToujA7Yv2nJaTxlgR94WOXRdn9
 N1i14IzRAs+Ng==
Date: Thu, 10 Dec 2026 06:20:13 +0000
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>
From: Dorian RICHARD <richard.dorian2@proton.me>
Cc: "jani.nikula@linux.intel.com" <jani.nikula@linux.intel.com>,
 "rodrigo.vivi@intel.com" <rodrigo.vivi@intel.com>
Subject: HDR10+ and HDMI VRR in i915/xe: any plans?
Message-ID: <iv4NfIu8WKlvOja9zy7722Wc2yM683ba59Y_9ZJAq4Wm50fnM27_hbrXRbqvxfkeur7tiOYlw1u_h7OH43Qo90XXMQRSS8Tz5NwFS95bEbY=@proton.me>
Feedback-ID: 184432149:user:proton
X-Pm-Message-ID: 41fa0ecdbb709ca358b3a236432a36a0c9735a14
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 10 Dec 2026 13:34:56 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello all,

I'm working on a Linux distribution for TV boxes. I've noticed the drivers =
don't do HDMI VRR and HDR10+ yet. Any idea if or when those might show up?=
=20

Cheers,
Dorian

