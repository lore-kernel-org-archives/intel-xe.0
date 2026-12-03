Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B32606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 17:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4gY9Gbt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E720112AC5;
	Thu,  3 Dec 2026 17:05:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B339112ABC
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 17:05:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BAFB644877;
 Thu,  3 Dec 2026 17:05:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54F31F0089F;
 Thu,  3 Dec 2026 17:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796317507;
 bh=19fDuvE+D1sDCOteoEkqL9fjmRBMphyt2bpB5sO/D6A=;
 h=Date:From:To:Cc:Subject;
 b=K4gY9Gbt9u/cLVOP6LQ6j/kDQJzaH7d/0NHuUYVDd1KoaBgrYzAjXONo+yAK0wGln
 WeVD3ZDvVA/wO8XB9B5lqo+G8HJSEKBc8uc3whHtnLyiF8iCK1/t14Y8ycMPPSeCXm
 jRQSl8pP2Y5wcuQti7hT0dGRFOzq1ZbxWkDIkZSy+CrHwXo8FS5wUJEcZFUUFD2dMq
 +zTP9ST2Vk9JQSUKwY1+OLRQxfqirMtB/wZXn+2R0VLLnqVAe+Z4S43imGimDlf/Dm
 jtAwLNsREes2E2Ca8e8sjZt4TVIuXZa9mhyc9PEOg4hmlxF2LsbmKq2I8w3ZVd+eWz
 uesEhNGPt7ZWw==
Date: Thu, 3 Dec 2026 17:05:03 +0000
From: Mark Brown <broonie@kernel.org>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 DRM XE List <intel-xe@lists.freedesktop.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the drm-xe tree
Message-ID: <axGhPywFaFB8t_vJ@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="CCINN4gAfBfc5EI0"
Content-Disposition: inline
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--CCINN4gAfBfc5EI0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

After merging the drm-xe tree, today's linux-next build (x86_64
allmodconfig) failed like this:

/tmp/next/build/drivers/gpu/drm/xe/xe_debugfs.c:124:3: error: misleading indentation; statement is not part of the previous 'if' [-Werror,-Wmisleading-indentation]
  124 |                 return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT, false) ?: size;
      |                 ^
/tmp/next/build/drivers/gpu/drm/xe/xe_debugfs.c:120:2: note: previous statement is here
  120 |         if (pfn == 0)
      |         ^

Caused by commit

   b2d368d1b266e (drm/xe/vram: don't let firmware-confirmed permanent bad pages decay back in)

I have used the tree from next-20261202 instead.

--CCINN4gAfBfc5EI0
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRoT4ACgkQJNaLcl1U
h9DSEAf/R14I1Ez04bgW3S7O3qbdIUE5JiG05ZocVXqijdWkUfDpWiagGcQQ7fqC
JG9w7BSCFPG4XhS4rFuDbD3zyJGtsUyYJeztGaKbnwCOikpQVNMDEqJhjZDF78Wi
VLQhDmV6sAHm6R+3h29+iFUFLiyrWEz3o8X3hUP2RkdBbQqL7xY1XQNM5UwBomMC
uWZBMDoXt/+fAyHvtMZIKaNxjSJxM+nRNOFM2VPCYmiPXizY8cSseiLtP5AiBeu3
B/fdfeNVxwP9WeSY/9lIQ8TchpZxoYG90yf/U4NVn8dhmXYu5QV56hRHBYQbuCEm
EvJ91NSJPJb8gkRcWF+nNifi1z6LUQ==
=jNYz
-----END PGP SIGNATURE-----

--CCINN4gAfBfc5EI0--
