Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982F1606A330
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 13:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzgolHl9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60C3A112201;
	Wed,  2 Dec 2026 13:51:07 +0000 (UTC)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B78A10FC8E
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 07:00:23 +0000 (UTC)
Received: by mail-dl1-f49.google.com with SMTP id
 a92af1059eb24-1b3ae17c535so723964c88.2
 for <intel-xe@lists.freedesktop.org>; Tue, 01 Dec 2026 23:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796194823; x=1796799623; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ruuQl8Ux6hVXqhgV3VV2721AqKd1gr/1eBN+eAfiWm0=;
 b=qzgolHl9qgptTSeGRScx5hUhWhJJ4c8ePgJWMSrOwE/khyqY6Ul/TPHsUK0/8JxrCN
 9pYYTFJvnGsbm6xnAsrbSFzYtoY7TGyL272c7FB6DOLV8Tdp3WQABeK7MkFxy/f3lczq
 wocnXqfe9ELLJVW3FRasgSCy4R2PURviFeGv/f7w0AXa6mPjHi/tRN8/vh1e14H8rQrO
 pqzl5a3luMQ+TPpSrTDGoLK/8qD9NMkNO4LugUXKfWJkc7Vo0YgoTndPJpMKRqGc7iCQ
 ttV+GvkbG28Ch3VeY7BmwnrJpiaQDD4UspSnDovcPZYgcexZ3BD5xlhPZgeG0OFtjD/y
 dbVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796194823; x=1796799623;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ruuQl8Ux6hVXqhgV3VV2721AqKd1gr/1eBN+eAfiWm0=;
 b=YQ0IOTJ2TD2WD3CzPLyyXSSl1uaoq7+tJ3S1TcWhUCcVeD5764kMH9tzqcf+EQyBD/
 jHrRicNYT2TXS3zuQnvex/okplzuvNIUfb82NH22PECLjGDbUjt3YfA5rWZY7rSh9fQt
 g5OzNd3WDeuw7X2JLiP40y3r3HW7PZ/fApOCXR5DSSWBpzUYjr2SLwolwao5Z6fokQgX
 j4c5azLbW1vE5zny9RwWSnGN88/amYTsetO14R8459QkguLHYzcTBy3jDFhv90SeTcSW
 H6MBuIyifBmWR/H6j4duU0DDQEP4sbepDomj9ljJOtr7evEZGkPVynLx6NIKwNjpQ/oi
 3LHg==
X-Forwarded-Encrypted: i=1;
 AL+hErF07sDqfQ5h18TZxo+9BiuIqaO4fxYD/8VEUvD7VycNGn11Gk2Tkt7kDedqGsj7gio7SXcs0MHJQw==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Z16GhHFCsZrVmWKoIYBK7n+VQs9QbIExecYJcDaRhVFLuzfNS
 R3at+MLj5WkJeBGij+TZGbkDXQ8EXyr2O8KI/BRv+Y3KkCC+SVNVDm/B
X-Gm-Gg: AZFdTZcJB6tQvozoDR/KeQ8KBmQlIppIaP1DUWIP4JO5zY8HybqID13jP3lOZ9q9X+B
 3GJF9dzjPG/AijJpgs23UWsAr3EyzKI5e6BpMobGRSuV8CG3jQN0wfYNe6OFp/q3guQWLJ/mKFf
 FPHvILG64+8yKIBv54FRfTnCdbYotuw7qpzMr5KiqeOo+C6wa5sVDeBnqgR0XzcGDncUa0fMqHr
 WrNLtOLenSviIavcu1dAZNPInCbI6Divs5wHJ+W7pZIvCO+14t2Nut2+gllFj0/0M4LZjAFHFSF
 oD2vj0I+15omkQQUdBCFCvS2fAUpnsER1CcsusNVK+7TvC1vWLh5RXy1JaCAg4Er8S5HtZ6eSLw
 fOtEZPhF9eO4qCLK+d252J5sOsmyX2iLHD2zXZBNDv5XlBFgO868VmDSb2JBYAODoe+sp2oumxI
 3vbYUQtUx0eYFDeCVNN8UW2Oz5Ti31dzzIzliPzjJmhQfTj233oppN+vDs05ZYlLfTV0zWCMPZM
 i0Pn4fwkYLt2xLl8XCiUYVCiR3uYYhxHVgkGKXnLBo1UenFmYukaNmfJ1cm9jl6Tl1eB3hPrBeL
 0wF0Dvd9Mi+U0/ZTgo2Tcl2ZUeX5tY4g7Pn+GcIMhm7z7gNnCmCXz4yxvQDy13/EvKZ0KbNIDZb
 c2VQQfGk220qruzXKocogGF7turQW+F64wUQKIRvLtnJfZQ0DuXXoB8eqrWzZnRkY7m03Ky/6xe
 fK2fQXT/SSOmvHPhI7W0v6emGEMiPKAaPwREglbrNW+on3t0igvNv0AqNn8RL5tKullbb97JtF
X-Received: by 2002:a05:7022:f516:b0:17f:641e:7f6b with SMTP id
 a92af1059eb24-1b556850c86mr50826146c88.1.1796194822333; 
 Tue, 01 Dec 2026 23:00:22 -0800 (PST)
Received: from cachyos-aura ([106.222.179.191])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55ff0e4e6sm82669687c88.11.2026.12.01.23.00.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 23:00:21 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: =?UTF-8?q?Tales=20A=2E=20Mendon=C3=A7a?= <talesam@gmail.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/xe: Map Wa_22016122933 buffers WC on the CPU side
Date: Wed,  2 Dec 2026 12:30:14 +0530
Message-ID: <20261202070014.1435189-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261018192639.97118-1-talesam@gmail.com>
References: <20261018192639.97118-1-talesam@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 02 Dec 2026 13:51:04 +0000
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matt, Daniele, Thomas, Rodrigo,

Ping on this one. It is the CPU-WC variant Tales asked about on 31 Aug
[1], with the GPU side left UC for i915 parity.

d5b0bf3f37f1 ("drm/xe: Implement Wa_22016122933") is in v7.4-rc5 and
shipped in 7.3.4, and on its own it adds about 3 s to xe probe and 2.5 s
to every s2idle resume on ARL-H. This patch has a Fixes: tag for it and
Tales's Reviewed-by and Tested-by above, and it still applies to
drm-xe-fixes.

Two more ARL-H machines have run it, reported on drm/xe#8678 [2]. Probe
dropped from 3.0-4.3 s to 0.5-1.6 s, and neither saw a TLB invalidation
timeout.

Intel CI never ran on it. Patchwork series 175580 stopped at
LGCI.VerificationFailed because my address is not on the CI allowlist.
Could someone trigger a retest?

[1] https://lore.kernel.org/intel-xe/CAHBRX4G2OEk2gDvpbDTt_NDWteSzngmU2E+9hGKFP9h=aBpd4A@mail.gmail.com/
[2] https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/8678

Thanks,
Navon
