Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7A5606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H91bZ9b8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 463F010E4F9;
	Wed, 23 Dec 2026 11:42:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8863C10E3AC
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:42:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B2B0960239;
 Wed, 23 Dec 2026 11:42:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56BCF1F000DA;
 Wed, 23 Dec 2026 11:42:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798026148;
 bh=oWBvLFpyNIuDc1KKkgTTEofcMJ8b5flTA/vEjw1GZRY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=H91bZ9b8JXf22YmT85eTltHQI2QE8hYG8Vn5iaSGlON4v58ZBNZHzkr5Y24+WAG2S
 Q3+CYnHOfkB3dxy/ZD9SSUU8t6NcwprS4xVQ74WFueL07WU7i9Vrg2WjjZTb4ZwqcO
 C0TkENTDHRIgYxKP+futCTqLCEx09AKnaLt3nt744FMOyn3lD8DoS1hW7I3XAHv3S0
 GEBRFhGMKfXlKatw4Vf7aqw/qUd1M62CKjdAk40dSUgKWT0hFdRA13T2c9m1ywXXux
 MlqYYv5KgblVCecJRdV1tawlyIL/9Jppis/1aHFVd01dNquTX5IT/ZcOOGL5/0exC9
 /b3KDU5tc2cOw==
Message-ID: <sashiko-outbox-286014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 17/19] drm/xe/guc: Tell whether a relay message to a
 VF was sent
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223111900.1055181-38-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
 <20261223111900.1055181-38-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:42:27 +0000
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: xe_guc_relay_send_to_vf_sent() leaves sent false on
  post-H2G failures
- [Medium] drm/xe: relay_send_message_and_wait() resets sent on
  untrusted VF retry
--

commit 3b7688febccc529a9baeb9b0eea700f074f4ede9
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>

drm/xe/guc: Tell whether a relay message to a VF was sent

This commit adds xe_guc_relay_send_to_vf_sent() and threads a bool *sent
parameter through the GuC relay send path so PF callers can tell whether
a message was handed over to the GuC.

> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_gu=
c_relay.c
> index c3af4128ad725..31c6b283b0ec1 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c

[ ... ]

> @@ -447,9 +447,14 @@ static int relay_send_message_and_wait(struct xe_guc=
_relay *relay,
>  	spin_unlock(&relay->lock);
> =20
>  resend:
> +	/* the remote asked to resend, so it didn't act on the previous message=
 */
> +	if (sent)
> +		*sent =3D false;

[Severity: Medium]
Should *sent stay true once the first message has been sent instead of
being reset here?

The resend path is only reached after the VF replies with
GUC_HXG_TYPE_NO_RESPONSE_RETRY (-EAGAIN), which means the VF already
received the first message.  Because the VF is an untrusted guest, the PF
cannot assume it did not act on that message before asking for a resend.

If the resend then fails, *sent is returned as false even though the VF
already received the message, which can cause callers that retry on
!*sent to re-send an already processed request.

>  	ret =3D relay_send_transaction(relay, txn);
>  	if (unlikely(ret < 0))
>  		goto unlink;
> +	if (sent)
> +		*sent =3D true;

[Severity: Medium]
Can *sent remain false here even after the message was handed over to the
GuC?

relay_send_transaction() calls xe_guc_ct_send_block() ->
guc_ct_send_recv(), which writes the H2G and notifies GuC before waiting
for the G2H ack.  If that wait times out (-ETIME), the call returns an
error even though GuC already received the message.

Because *sent stays false when ret < 0, callers that retry on !*sent can
re-send a message the VF may already have received and acted on.  The
same check in relay_send_to() for GUC_HXG_TYPE_EVENT has the same issue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223111900.1055=
181-21-tejas.upadhyay@intel.com?part=3D17
