Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XIAKU-0008Ox-C9
	for mharc-grub-devel@gnu.org; Fri, 15 Aug 2014 01:45:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51359)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1XIAKM-0008Oj-Ky
	for grub-devel@gnu.org; Fri, 15 Aug 2014 01:45:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1XIAKG-00078x-Lp
	for grub-devel@gnu.org; Fri, 15 Aug 2014 01:45:26 -0400
Received: from mail-wg0-x229.google.com ([2a00:1450:400c:c00::229]:42704)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1XIAKG-00078t-De
	for grub-devel@gnu.org; Fri, 15 Aug 2014 01:45:20 -0400
Received: by mail-wg0-f41.google.com with SMTP id z12so1976965wgg.24
	for <grub-devel@gnu.org>; Thu, 14 Aug 2014 22:45:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=tJD8zGM0cNv7LFq2kIcNx8EPVUvDPI2yRlcR3v3711I=;
	b=Tk1nRZPnaFFhOJaWNp0vSDzC+No3R1uPiS93sgrQu/XYskcC9IrLKft5k84+jcPKkV
	GJYAHyzTqFFiZpxutj0594qnsH5mYUXH6bG3idt+Cqpb9Ae9198IlawAggcQ8Rbdjm6A
	eFFOngpu/doxHbRJWowIeoskNR9gmgeBl2UWM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
	:references:mime-version:content-type:content-transfer-encoding;
	bh=tJD8zGM0cNv7LFq2kIcNx8EPVUvDPI2yRlcR3v3711I=;
	b=EAO6vfR8djl8g24J8AjG/fWuKVtvlu08G7eoZ3jf8+GKvLR7HTNXlXJvQZro7Uy5wO
	GhrTB+KQMYuhZL/e9Sc/b2CXKnYAdEuksZ47hf25MHsOToGA9R2RQnLkfdag/vuS05D6
	zTncBHxP0PcZcfU/GyZ8SfASi3fy4GUIx67nq6ryEgbe5IDxOX7bZHi3eVsm4fdnZl6k
	yJ0/+wWp5P0WEZOb880YQ3dXScqou5wWpDJePqs6h38qsO0Tm673GPTEacaBkz7srOXa
	jDo2PD2vSiQ1aH6Ngi0mV6skxrp/+uUjQbukS3jX33Z9DulfKy9lQ/nVs5ECNxs8DmH9
	+pFw==
X-Gm-Message-State: ALoCoQn16wJcGfuFG4i+/xmIQs9KAFKBS46iqd0ZTagwpzsuyALD+pA1+A5bkkLMbETqCtyCsK/8
X-Received: by 10.180.37.241 with SMTP id b17mr18021703wik.70.1408081519204;
	Thu, 14 Aug 2014 22:45:19 -0700 (PDT)
Received: from rsbsd.rsb ([83.66.210.160])
	by mx.google.com with ESMTPSA id m5sm3389665wiz.19.2014.08.14.22.45.17
	for <multiple recipients>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 14 Aug 2014 22:45:18 -0700 (PDT)
Date: Fri, 15 Aug 2014 08:45:06 +0300
From: Beeblebrox <zaphod@berentweb.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: Two grub problems on FreeBSD
Message-ID: <20140815084506.066317d5@rsbsd.rsb>
In-Reply-To: <20140814214241.49788fc9@opensuse.site>
References: <20140814161724.1e376c65@rsbsd.rsb>
	<20140814210444.7bf9a68f@opensuse.site>
	<20140814203515.6bf3717a@rsbsd.rsb>
	<20140814214241.49788fc9@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::229
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Aug 2014 05:45:32 -0000


> So please try to bisect grub to find which commit broke it. The last
> commit related to zfs was Wed Dec 18 23:39:49 2013 so it must be
> something else (or something changed in your environment - compiler,
> linker ...)

That's not the issue - the commit that "broke it" was a zpool upgrade some =
3-4 moths ago. Since then, there has been a second zpool upgrade as well. T=
his means the grub code is two versions behind the latest zfs version on Fr=
eeBSD's head.

It's not grub code that broke, it's zfs code that moved ahead... grub-probe=
 could no longer detect the fs after my upgrade of the zpool.

--=20
FreeBSD_amd64_11-Current_RadeonKMS

