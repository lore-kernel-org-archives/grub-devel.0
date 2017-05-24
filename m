Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dDUa7-0006jm-34
	for mharc-grub-devel@gnu.org; Wed, 24 May 2017 07:35:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51458)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dDUa4-0006hB-MP
	for grub-devel@gnu.org; Wed, 24 May 2017 07:35:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dDUa3-0000AY-O4
	for grub-devel@gnu.org; Wed, 24 May 2017 07:35:56 -0400
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:35314)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dDUa3-00009p-BA
	for grub-devel@gnu.org; Wed, 24 May 2017 07:35:55 -0400
Received: by mail-wm0-x22c.google.com with SMTP id b84so61781838wmh.0
	for <grub-devel@gnu.org>; Wed, 24 May 2017 04:35:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=XEXO3oDZr0da5b5jshqrh9ZMH9+TpTwA9XxfGe4iprg=;
	b=QJ0TS1K/NUHduBEiPSi8WetQPV8M8Jl2g+QnzeCYSZK8yL7XaWlZ0qfXGocMEvSv5Z
	GScOf2kgrvRiXQhq1U8jidd1Fhp9VZuTK9p5JBv330dfUKSN7j2Dru+MTBDEMT3dXnFz
	76t9d/7+EhU7GjzdsBcWA3Rt1XEoDUqEMbyes=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=XEXO3oDZr0da5b5jshqrh9ZMH9+TpTwA9XxfGe4iprg=;
	b=VQXzQeOtd9mx6zZzLOnkOIi/ndfmPWSOOlEO3r2qHQUHEHTDiRWN1F9YQ+48V2nI2K
	HhwVUnJG39sSa0Pe0eW3JRMSLGSSM3j7vCNjRYOLD6hWwkNDJ/Ka5pXCh7Aj+WP7HWHs
	UTB0oel84AmgR8Xj/FvBS14xij2hzRCHOIa5jirEYjDHbPjyaS6F9Pk+MVu7kMiT/URj
	UKVKu719CFgEdgTx+Cq/PUwiux+sXb9oXRkxh2O3v7Ewpt0vuDh8Yv1od3I/y/4DOcRc
	UMr1A2aXJ+zaqjZ2mlfQm/J26DqcgFckmEHE+XxHC/V+LDTpHP9ZgvCQ9Pccm+F+ynQf
	yfmA==
X-Gm-Message-State: AODbwcDk4HtCUF6IM206iHm66xBiYG8bj/kd9YKnvonOqnMXwcUDnY4h
	4Ly8a2TS+0KIsN0stUhNtQ==
X-Received: by 10.223.133.97 with SMTP id 88mr18870251wrh.166.1495625753739;
	Wed, 24 May 2017 04:35:53 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	u76sm5337412wrb.27.2017.05.24.04.35.53 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 24 May 2017 04:35:53 -0700 (PDT)
Date: Wed, 24 May 2017 12:35:51 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: "arm_coreboot: Support DMA" breaks arm64
Message-ID: <20170524113551.GF32240@bivouac.eciton.net>
References: <CAF7UmSw0GfWDiLEwf2f6JnWrJ-Qpx3Rp1OZJ-DNUJx1VrerX3w@mail.gmail.com>
	<CAEaD8JNBu87EbiWZYGREkeZYF+6fnOFrkKhxEW5doWfb7zUQhQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JNBu87EbiWZYGREkeZYF+6fnOFrkKhxEW5doWfb7zUQhQ@mail.gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::22c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 24 May 2017 11:35:57 -0000

Apologies for delay, got knocked out by a bad cold.

On Thu, May 11, 2017 at 06:33:34PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> > Thoughts?
> >
> I don't think that functions in cache.h are used outside of kernel on arm64
> currently. We can just remove cache.h from the list of exported headers

That's true. So, would something like the below be acceptable?

/
    Leif

diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
index 1045138..622f946 100644
--- a/grub-core/Makefile.am
+++ b/grub-core/Makefile.am
@@ -66,7 +66,9 @@ CLEANFILES += grub_script.yy.c grub_script.yy.h

 include $(srcdir)/Makefile.core.am

+if !COND_arm64
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/cache.h
+endif
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/command.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/device.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/disk.h

