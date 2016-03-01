Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aaqln-0001ej-UW
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2016 15:19:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46788)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aaqll-0001bD-2B
	for grub-devel@gnu.org; Tue, 01 Mar 2016 15:19:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aaqlj-00056x-T4
	for grub-devel@gnu.org; Tue, 01 Mar 2016 15:19:44 -0500
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:38315)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aaqlj-00056i-KC
	for grub-devel@gnu.org; Tue, 01 Mar 2016 15:19:43 -0500
Received: by mail-wm0-x232.google.com with SMTP id l68so49817274wml.1
	for <grub-devel@gnu.org>; Tue, 01 Mar 2016 12:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=3Pnii3YpJJaxLlcC7BiZurJvqivEYyRbg7LWkcfpHlI=;
	b=cXwQfv1bOwPOd1Amn9U4wyTf6TxEdD5NSrHMkMeI5Ie0C15iY+9fJ5JaicbK7Njmcj
	iW7kwAG7cHSYg27KeliK89qwdSuj7x1SItORh3LFv9kUS4d5g23K7KmbR0Kp1lYbIqN0
	w2WbGURjGUjzm6FLpFLuz/HadneMW2izNaVyM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=3Pnii3YpJJaxLlcC7BiZurJvqivEYyRbg7LWkcfpHlI=;
	b=ZTqsAbcdAJJTFX6e27iFEnSndfNC6IUZNTc6H+tH4DTgcXYfu0Cq3pyNk2M2xHnpNi
	XnRVq64y3qqATteJ2fxuQnVddb1dp0rBl5i+9tWyNQnXxtwBo1OlJLqDev8z3bAmC8Mk
	Z/25Ep2TRUd/kL5TlWkyRiZmq8/Y95fv97NMixzXlHqStJ4ZRpGo5S/OUYWwiJG/Oupt
	2kjYHJVcZqkO5izPW59CW/lZ3TcimzeS8WvD785ipGNRCcFsdYzGtV/UB2VS2ZU8khaM
	93cY6Zvosy5+1lxNhH8rGPNK6LMzd8Hd6MW85+olBXTU5ZyQxvbDWGHOuXv6Vt+PmdeU
	KMHw==
X-Gm-Message-State: AD7BkJJboBFV4svGkQV9+KaD8u1+r0xBJZF4fjEl6jbXqv1kz9ZRTPwoPoh7tt0SFtT9Bgpo
X-Received: by 10.194.220.230 with SMTP id pz6mr21940019wjc.39.1456863583003; 
	Tue, 01 Mar 2016 12:19:43 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	d9sm32397263wjf.43.2016.03.01.12.19.42 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 01 Mar 2016 12:19:42 -0800 (PST)
Date: Tue, 1 Mar 2016 20:19:40 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/2] disk: Add support for device-specific malloc function
Message-ID: <20160301201940.GD2904@bivouac.eciton.net>
References: <1455898714-25127-2-git-send-email-leif.lindholm@linaro.org>
	<56CABF64.7020003@gmail.com>
	<20160222140255.GO1159@bivouac.eciton.net>
	<56CB3DB9.4050102@gmail.com>
	<20160224115921.GU1159@bivouac.eciton.net>
	<CAA91j0XqTGQ1jGB7AhJ7GKyn2EumdzYR+-SBty+uF3wz+oCj8Q@mail.gmail.com>
	<20160224135738.GV1159@bivouac.eciton.net>
	<56CDEB27.6060606@gmail.com>
	<CAF7UmSwm3d79Yw4Wz+xwpP97e4re6rsqxkyB5+r8=J6z2F8K2Q@mail.gmail.com>
	<56D5F188.6010306@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <56D5F188.6010306@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::232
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
X-List-Received-Date: Tue, 01 Mar 2016 20:19:46 -0000

On Tue, Mar 01, 2016 at 10:46:16PM +0300, Andrei Borzenkov wrote:
> >> I cannot reproduce it on x86_64 (also with mm-debug enabled) and I do
> >> not know how to load standalone image on ppc; is it possible to use QEMU
> >> to run ARM64 (I assume you have it)? If not what are options to test it?
> >>
> >> Anyway, there was one problem I fixed later (although I did not get any
> >> issue before as well), I attach updated version. Thank you for testing!
> > 
> > I can confirm that:
> > 1) The first patch exhibits no bad behaviour on QEMU [1].
> > 2) The second patch exhibits no bad behaviour on either QEMU nor HW.
> > 
> > This still generates fixups in efidisk for each call though.
> 
> Of course; it was intended to add framework for direct-to-cache IO, it
> did not change alignment.

Sure.

> > Could I rework my disk->malloc patch on top of this for 2.02 release?
> 
> Of course!

Splendid. Coming up.

> Not sure whether it is 2.02 material though, but we can keep
> it in next then. Hopefully 2.03 won't take so long :)

Well, it is a <=2x slowdown, and not just on platforms that previously
broke, but also on any platforms that specified alignment that was not
previously obeyed (but still worked).

> > /
> >     Leif
> > 
> > [1] qemu-system-aarch64 -m 1024 -cpu cortex-a57 -M virt -bios
> > QEMU_EFI.fd -nographic -hda fat:fat/
> > With QEMU_EFI.fd from
> > http://releases.linaro.org/components/kernel/uefi-linaro/16.02/debug/qemu64/
> > And fat/ being a directory holding the image generated with grub-mkstandalone.
> > 
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> > 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

