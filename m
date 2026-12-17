Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F8E606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 10:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3y4S1JY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC1AB10E00C;
	Thu, 17 Dec 2026 10:17:48 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 214B110E98B
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 10:17:43 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so301833f8f.1
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 02:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
 b=W3y4S1JYdl186xwQs2gWb036qFOQEplHGQGE3yq6aZ3hIvfLDKVSq5m4L9Iy3DGRep
 2i7jERWiTqQreR67aMIqdC6htBQ+t/RNQk1KgdWOHfOqcAl13xYo08Q2Etg7b9s9STb0
 xA4bEwlo+QoJCF2I8KiFXEkm978USnkmDtnOC/vhmN6osBr6VHsi+QcY3GacgS2l7s9V
 aQSAl/+batKgpVy39H70mQzMhbBnk/NuYpjdb3AmmOrSu9MH12tPh6UWx/7mNSpXQXec
 47cSVCVNzbl0PkW3/vgZu2ZKxVKrvRb44P1XDuup1lYJ5csijXZifHYWiowzJijuxUbX
 c4Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502661; x=1798107461;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
 b=QVwqoJ1PeAm1Q1DiiA24rSzPGI/Qed0OJi6l/8Q2HQvOAzWTarOXXaRxgdRU+wvFe2
 3+zZdVH3I5iyC+ftmH1GcM9Y2siWFuG/SHEpBSoPFKe9lRJuK4vWebGbrDpr2yBdZWKT
 p5OhGr16A/gDV1Hu0noe/Dy7jiZsYqv+rLBJRrIdVA/sSrcQHduJU1pv5zCSJlHuWzon
 9/qFcgRihNnGn6pib6aWWarJITMwWSrGDIn/gwa9kJloaHzjRoyPAVU6ods23EeJHFE3
 LL1EqEBuXRu760LoBEGV+HhttdD9IwNvDVxk80KICv7ayp6tyafes4U6yp3P3ohsdBXE
 bJjg==
X-Forwarded-Encrypted: i=1;
 AL+hErFA1o/XDvf+E5hgDpd6cosPPg6gjdgSbnhfWzNGetvpzxE45K7kRdbX4tI6RiMdNIMNNXUdgsgVBw==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHE1cgElHrZA8GtNT9Y2wlXCkmo2UWRJcUib1Dyo3zicOGpnQgt
 io88Dg7v7apFTmq7E8t4FOURMitHtyLxVh7U6TOaK1SyC/yofRQbWUSf
X-Gm-Gg: AZFdTZc2h7RP+r3F3ODFbPW8XWGIniVn2Br+7qq4+uD9Ep6f8PC0cgYl8yVxlI0p6LH
 aa+6NYPBXI+u1CBD6OPP4eLrsl2sA264ZgKBHs/10xiBeUQi78DxWfSIAujOsD+PZIgNColb96p
 Z7Ayp66cayknmnecAgRa/1iZPrmm+BcdTBxd3v8P/E42R672Gt0Ef7fP2fZxgTgUGsiIsfVyg0a
 Af8afxf7lLPeumC5Eu0ZmJKRGNlKk1XQrUgDBbexWu5rn7miuuawgCWpPgQU5TpZOXlL6Mbv4/U
 maZMPwhKsp5orQP2LWyzL5xk2FODs5KyoZulbfs/sFtbAq/Ell1WDtFA9weL1DgmVf9O7U+G8ik
 H+yUvji7Jd0OYwBETTbq1J6/pWpPwLFULj5+7Lbp9QNemYa33c2uAU1FvX9kX0W8fKrLF0E+P6k
 VgUQre06/tV2XcRKCFTGNg4qSRd94xep4w+Ox+po0McYJBZQmqas75SFOhxtrVMUX9joqpjHPgG
 BoMcDKbBrzZIPWQDnEhtqoQAebz9Efa0aVtkQL0RW6fFla5+69hO4xgCf/M6jozxVb+0TG3XmPv
 0Z/sMZWpZe+C8dA5xDzM4QWpxj/i5M/R2smaWSAjtXw9qdeJ/4eerra/jZmozBYipglVuYEA6l1
 T5Ewx6ZxRwOt3tD6j4YRFpMJKVVLULpfDKIqPJf5ml1WBED6fglIEhKvkNpYcmZBaDXVvov1sLL
 cGLmFdA38IR/AF4g==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id
 ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830; 
 Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
 dave.jiang@intel.com, alison.schofield@intel.com,
 vishal.l.verma@intel.com, djbw@kernel.org,
 karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org, yangxingui@huawei.com,
 James.Bottomley@hansenpartnership.com, mkp@kernel.org,
 jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
 carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
 qat-linux@intel.com, dmaengine@vger.kernel.org,
 linux-media@vger.kernel.org, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
 linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
 linux-staging@lists.linux.dev, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
 newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
 kobak@nvidia.com
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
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

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter

