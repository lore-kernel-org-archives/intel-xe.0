Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E00606A687
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 12:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKXB7qnc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 336D210E7FB;
	Wed,  9 Dec 2026 12:51:54 +0000 (UTC)
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com
 [209.85.208.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 589D110FCBF
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 16:18:25 +0000 (UTC)
Received: by mail-lj1-f177.google.com with SMTP id
 38308e7fff4ca-3acef9307c7so10257621fa.2
 for <intel-xe@lists.freedesktop.org>; Tue, 08 Dec 2026 08:18:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746703; cv=none;
 d=google.com; s=arc-20260327;
 b=QmN/KnXXi4sI5j+tLPPcNl1hu2uHmZflxo9xG81FFL1/V8WVYt4o9txzuDAD+8i4hQ
 Djg+HeeUu4PDxojsHzHBEu8wyt21M08vIh7ghjvN/72Z+W7JxYaSzOvhdKOjrX9spwwB
 qJNcvzXgAsKhJS0xn337/bTwbTvNTKQeCfNU7c1f2w+WAEqVSV/zNOgtxMPV00nfdAuK
 5H9m8n7yWEweI4wKdDj/ngyBafua4M1fL7MXcQej7rfYLs1tb2qWUYNk90VBObh08Qj0
 gun7xgnn3EBumjFWSn0vGrvM1oD3+6MFDoVZR0WeotOT84rmesAwolqbIbPsXA7Kv5gF
 7WaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=x/hERlwZKIGlfctZGLx7Up7zHcOYiopyO8IZ8WPLRRg=;
 fh=m7k0GKCKzHmiFq/Tibm21iER1ITUIIYcxb1H52xOwz0=;
 b=ofY8esARazgz/Su94knYOHPZlMFb4trHmbxVmMS0rra+SBj6DvfOyAPS/oWOfFRyre
 kxnK442ZsiESlQELSLuxNTd2B/297f+PMSMxIpdvu9j1vy8kAgfTEFXymU3z9yehb7O5
 oX3wE+8Dn/lkHvXC1dquyAkXDifoXfgNfqeJ3W+s89OLRgYtvPQzMhqThNvqUFejxdZh
 X0tO2IoS2O4qUlx5xs0Z169SVD+LDPFzAuToWRIs/ArGiIGiMb1Upr4Rd4ZNe2NbAl0z
 RVGVLIq8lNtle6dR/Cc+kwPqhRRtEhi+vezwxAeCOLo412XAbBgYOr+ZYeYifVEjkKgU
 fbdA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796746703; x=1797351503; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=x/hERlwZKIGlfctZGLx7Up7zHcOYiopyO8IZ8WPLRRg=;
 b=HKXB7qnckmlshO8EjbCFU52Mj8n9vT0jRG6+xCfR2ZSbG7N2WJS83ehxA9CWD9ACh6
 KNo646PowMRoDr3VJu6GDUCeNN/zZZ+tIUditE+FlS0un7wI7DwlbNvyhuqPdEMRaPe1
 fnrhozuyjME6HhQLUGfue3sgbwBIk6DC01QpJlaxXFtrVWDkGzAGhbUw89iBl3azAZ40
 SI00u0JFUgV6ul8/sRWeJ8UxTjR6rLxmZwWJNnnhIrx+iopl9oUOqUPrr4xNQUeGGvpW
 zmNDBiw5YmWzMyT1jKYkbYGjWpeKqkdTf90/69cQaOTw8cNQuQf0IHaIuTFXmPfZHhg8
 hruQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796746703; x=1797351503;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=x/hERlwZKIGlfctZGLx7Up7zHcOYiopyO8IZ8WPLRRg=;
 b=vPbB9x90w3jlcPGFJ9bY7+y2QWWX+70NXiPpWF87GmV5+e61U1Fp0GkwMHFFX4DFy6
 l99+xdJPkwT/EXKgy8e1bk2GclOGkunNzXGckztf8a8BZdhZ7jIHvSm96TRd77QRJshP
 aPYbX4IaRqMTQ5sk6JRsKb6VfqlrMrzC50W+CPEVWgfmGOKlSIejs0bpcUzMQQihW0ze
 1WymePaHDX9a5EMO6mqhA1pcpFi8duuAoI+wiMiqc2zXC5jvxiGWihRS2LQ5FFz6joxy
 D5pCk+Z/WFi9NjjDxz25yJjQOnnGIAi6k5Y++UrPb/3LCcrq25qagcvtfcuMkTfJzQn6
 /lpg==
X-Forwarded-Encrypted: i=1;
 AL+hErEk5hy2MxGYrv6jkfPkAcG8M6tK3vPvspceuvilNOK9YbzTNEblICNwDxQ2CcRBR6EZU73O6634Lw==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG8uR/Um0XOT29JiifZWCoKJnnKa3n1KitjNBlstisRwdG6Crw/
 CInAipLf2PNbwO9NIhYI9V7IZIUK1zwlaKn8M6kmS26IDN+yZT1h1t47jf+9kbxejn+e+D5OC8I
 oB8Twx104hK9vzgm2f2+Z2Yh14OoKpdnYlQKg
X-Gm-Gg: AZFdTZfwV2s2bWXEVJou9tL3cpuiG3IJ/1BCobOO1V5vKi5f/C1B1s27RzryHu4TLoK
 pPA+hSRtgo5euUuH/jEWebDPDFoXPmgwOvbV9YzfOTWQ1Vtm7xLQ5g6G1+tYg+IejqD0lWlRT6y
 pBNd3mxCImWetFU8pwLafz5x/Sg+8SThCu+/f+M7mOF8xL/ISFUpiq0uIEKakSjJGYsgsvV+NDs
 MBmhIIKFjLrTcgazTO7FB5eTZkIqAb3I3dKou1DFA56qNn2lq4Zn4HmiVqsFYAKDybza2Yy833/
 xIEDSppUVjGc78BU/zyrPvdR3R02hvDoEg9WALpAlLlfd+8wU6ZwFF0N9/deq8gdvqwddl+vxOG
 a40pItgwfR3V1lr0rJL+Wk0XULezVieobyvhz4fFPIr8m0+ZQUkjcAWt+ItSpufWVkjNQDRnB1C
 HDaRopJGphoDGScp1Memp+cOPXdIs1p4K6RtuTzExMB7+aVZm6YPP9OEURXVwVsNywIDGzYn6Kl
 8NoO2/Sys8kSyO6E1NTziP3SbF2WD/5Zj/9PQ==
X-Received: by 2002:a05:6512:3047:b0:5bf:b90a:62de with SMTP id
 2adb3069b0e04-5c385f41d1amr3380956e87.5.1796746701673; Tue, 08 Dec 2026
 08:18:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jesus Gonzalez <jesusglezasenjo@gmail.com>
Date: Tue, 8 Dec 2026 17:17:45 +0100
X-Gm-Features: Aa3M54rXPFhiOjSJPc0pws5q0HS4QtJrrSZZOnsrVKeKJmUxXi0X8SAoIokQhY4
Message-ID: <CANvK7tD1_LCtbT0UETa=nbKokSKPj+eDouwpq3=-pRtcTXoMZA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/1] drm/xe: keep VM-bound WC BOs resident during
 reclaim
To: Matthew Brost <matthew.brost@intel.com>
Cc: Neil Zhong <neil.zhong@ugreen.com>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 09 Dec 2026 12:51:48 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matt,

This is another reproducer of the problem in this thread, on a
different platform (Lunar Lake, 32 GiB, Wayland/niri, no video
playback). Full logs are attached to
https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9943.

Machine: Lenovo Yoga Slim 7 14ILL10, LNL Arc 130V/140V (8086:64a0),
32 GiB, 8 GiB zram swap, vm.swappiness=3D10. Fedora 45 kernel
7.3.8-300.fc45, niri 26.04, Firefox 161.0, Mesa 26.2.8.

Reproducer (fresh boot, idle desktop, Firefox open):

1. drop_caches, then dd ~28 GiB of files until MemFree < 1.5 GiB.
2. Run an anonymous memory hog (every page touched) until
   MemAvailable is about 2.7 GiB; keep it alive.
3. Run "btrfs filesystem du -s /.snapshots/*/snapshot" (28 snapshots,
   about 110 s).
4. Stop the hog.

Steps 1 and 3 alone do not reproduce it. 3 of 3 runs on stock.

A/B, 3 runs each, stock ttm vs ttm_backup_bytes_avail() returning 0.
Swap-out (~1.9-2.1M pages) and kswapd scan (~8.7-9.6M) are the same
in both sets.

                              stock             no backup
  kswapd xe_bo_move           796/708/1067      0/0/0
  stalls >=3D 100 ms            5/6/6 (17)        1/0/1 (2)

The 2 remaining stalls are the Quickshell bar re-reading its text
pages from disk, not GPU related. With stock, niri waited 240 ms in
drm_exec_lock_contended and a Firefox render thread 165 ms in
drm_exec_lock_obj.

kswapd is woken at order 9 from ttm_pool_alloc_page() by the render
threads themselves (QSGRenderThread, Firefox Renderer), with only 1-67
free order-9 blocks in the Normal zone and ~20 GiB available. This
matches your fragmentation-driven reclaim analysis.

I am willing to test the priority series and the fragmentation series
(or drm-tip) on this machine.

Jes=C3=BAs
