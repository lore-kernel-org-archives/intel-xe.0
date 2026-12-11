Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C47B606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 13:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wut3HzBm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6634310E06D;
	Fri, 11 Dec 2026 13:07:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D826B10E988
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 13:07:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C417B62B75;
 Fri, 11 Dec 2026 13:07:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64D001F0092B;
 Fri, 11 Dec 2026 13:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796994420;
 bh=ufTIxZcR57IP00yJc1u8RLO34ugvkN0lGV5EqqJuAuo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Wut3HzBmPcJMbZDlBKRPPR2UK9wFEaPT4nKIt7TYUdpUbbiiRS4dKV22f5TdoNgZX
 XAcqQlWKRm06eAT+Yo1h262OSaI+NzP7qCX0oSxfwXDzAZI4plGGQbSaVpb3EDybP/
 zkaYR0LC5KicyImQiR9ywVcrSsYTNcVvZdS7MDe7xsVC2hd2ROG5kZHbR5hSssj+zs
 ukXQ/LoCLNco+t4F66ZLg3lCdofTmczfJHxaRtlwaMwfzTk2kL6NnyyQzbcqFdStD9
 nF3nnvLQ+xjnr9ldSot9rdn5X/KQeqyKtYol7UpNK7pob8LjuHuPThGUQgw+aWx4rF
 TaLuCMsKK5v2Q==
Message-ID: <sashiko-outbox-263466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] drm/xe/guc: Initialize GuC doorbells manager
 according to device mode
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261211125748.1342035-4-piotr.piorkowski@intel.com>
References: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
 <20261211125748.1342035-4-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:06:59 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: test_default() bypasses xe_guc_db_mgr_init() in KUnit
--

commit 68b59e5687f264807207117a09fd5a86b05d77f1
Author: Piotr Pi=C3=B3rkowski <piotr.piorkowski@intel.com>

drm/xe/guc: Initialize GuC doorbells manager according to device mode

This commit splits GuC doorbells manager initialization into native
xe_guc_db_mgr_init() and PF xe_guc_db_mgr_init_shared() paths, selects
between them based on device mode in xe_guc_init_post_hwconfig(), and
updates the KUnit tests accordingly.

> diff --git a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c b/drivers/gpu/=
drm/xe/tests/xe_guc_db_mgr_test.c
> index 8af7c83711e3c..9e180227c6804 100644
> --- a/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
> +++ b/drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c
> @@ -132,12 +132,23 @@ static void test_default(struct kunit *test)
>  {
>  	struct xe_guc_db_mgr *dbm =3D test->priv;
> =20
> -	KUNIT_ASSERT_EQ(test, xe_guc_db_mgr_init(dbm, ~0), 0);
> +	KUNIT_ASSERT_EQ(test, dbm_init(dbm, GUC_NUM_DOORBELLS, 0), 0);
>  	KUNIT_EXPECT_EQ(test, dbm->usable, GUC_NUM_DOORBELLS);
>  	KUNIT_EXPECT_EQ(test, xe_guc_db_mgr_max_shareable(dbm), 0);
>  	KUNIT_EXPECT_EQ(test, dbm_total(dbm), GUC_NUM_DOORBELLS);
>  }

[Severity: Low]
Should test_default() call xe_guc_db_mgr_init(dbm) instead of calling
the internal dbm_init() helper directly?

Calling dbm_init() here leaves xe_guc_db_mgr_init() and its !IS_SRIOV()
assertion without any KUnit coverage, even though guc_dbm_test_init()
sets up a native-mode device (XE_SRIOV_MODE_NONE) that can exercise it
directly, mirroring test_init_shared().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211125748.1342=
035-1-piotr.piorkowski@intel.com?part=3D3
