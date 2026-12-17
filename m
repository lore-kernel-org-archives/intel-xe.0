Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2224B606A32E
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 10:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7nsUH/O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC354112ED0;
	Thu, 17 Dec 2026 10:08:22 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A77AF10EAFA
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so320978f8f.3
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
 b=l7nsUH/OcbDLRBAvDeiFQBXiRLH0FhHoTcuQHKdDfzgDQmdtpXCEtria2P7ChV5P7l
 Y8Ya7/D1Ws5UB3IdwrpWqijseBGS1TMwp5iKf9iRoSzuFEPeVxs1J8/+y/I8PixvYbAQ
 l8Wz/VM7UZihmRzRSCZnBNj9eG3BYoy2MH5abY1vN8HmTB/LOoZE6q/iMqbGIJVLC7dg
 whJ5y9xhyr0acOYu7nGGl27/YZ4gUfRSmMWldeelgHo4K+rXBE413YyYk2Q91pJOJVOZ
 Fy8L2Zn8y4jQ8gcwbdXejoSVCn0nJVvNjHm0WMX1K+cUE5TATrm8jJXO8ZuhZkQQm5yg
 y0vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502095; x=1798106895;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
 b=sFeXvrB2ya+uDMOEyO4+Al0IWNMbPdPKNjC9UW8apjsqL6XPxW3CCWg4tvNdkKyGTA
 ZEDZLRgbBq5nUP+5g+sVYIhJDZ+Qa6O+rUAe+CrEu327XSZSPod7u9Kif8vxmg3UuFfm
 sYH5q5tz5FkL0dE9GoZSU7kHDPxsPyvCwDs604MLeHA6oBLaf1BYukNNaBLewsgPZ9su
 z7QnJEEKfxLACIbrXm6mDYKWz+FD8D0hycYZQ/oHy6Sb83N5orQ1spLCZpadgnTZv99R
 eV5udJeYm9JxHYs8fm+20ioaFaQxe+Xhb+FprnFrdiu6VXHZ2/gNodem3M+ULy9O1kpw
 hbZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHkBbUIOwZJGfgaxfQrGiXIp5Wk5Z6pXIkBmBVlmOJQDSqhUEiYHXId7yqSxmQTHMP6UfDic9UwRQ==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGZ8dk8SclSQUxKNndYJ5oSr07+WJIv/RnuvvbCKC78kl0Z6yzu
 l6IgZnPLtCC55MHBUDvCfUWMvP7SzNuBh+C/A2HomZxBwgWdHLJLdzaw
X-Gm-Gg: AZFdTZf0/3LLIp4G2AXXt3WjlRqusCdfFBmVfOkrbchz6AGw+GyhTU1PO/R2mIT2mqR
 eVetZB5fIun6mPdBKffhDbNqTLQYUiPDTSM4Wkrtia7UvmZo8Axz6WDsfYO0bQ21KnC0AHGUQh6
 Cw/Thy1dKZsluZEW8RXC80Dizyn2HUX2Gxyl8Rnkmdqakd8oxwl0qHbPtL/zIBJY4L4XEgmRLTq
 OqejJSyAoc1ITn6ouehi6N7lmOtSNZvZc+rGjLdZwgoezs4owS5t8T7u4MQcemaRlofhI3/XEgX
 mZQHbyMaHdW04R0hg7VCUTsnh3Arbvu/dZi9hNS6n1TWoTMecEUneBzMixdEDhGG6VUsg+Stdv1
 AWaZeun4W8wiZn4/E9wmLN395yT1tSmtofKRVEAI6uMcIPx3QwVfXKmW891DcQ8kbILvFGNPll0
 MHPrGTXHHS2/sFZsn++TQ+gMJs88ZpdkrbZLi9a6T1pHW6fpZTxChYxaKEnfo5aUVD5C5f2gIno
 T6lwcDYklfU+PpfsF3l/psajbjV/1jQKPs3xvppcn7XfsnwAaDRG3+/+7kXS0JkEED2Y7E1KNGo
 zCrT199lWNJ5W4/hz2X9Xvh+i27wVB9uMeT4mucKgEUTAoPxmBpzfURiS1yQrShg21N9o18iHWG
 R1yGeRUGa8/ULjwYF4TXuCdKsyvKnHnHjTi/OP8B80j1QkoTQ8eLhzBeszy7OePSXWrumM4Hq0P
 0VrCpmgsxYQrg5xQ==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id
 ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781; 
 Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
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
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

