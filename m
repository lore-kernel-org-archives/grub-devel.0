Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaTcz-0000P6-59
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 08:05:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaTcw-0000Ly-Sj
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:05:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaTcs-0000Ds-5w
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:05:22 -0400
Received: from [199.232.76.173] (port=32906 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaTcs-0000Dp-2b
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:05:18 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:43497)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MaTcr-0002wv-GH
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:05:17 -0400
Received: by bwz22 with SMTP id 22so2757703bwz.42
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 05:05:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=/w5xmzIjsw/TZKWo/mt1ILUCYXZ3X1LAuK0CUzE4kkg=;
	b=iOOq1O/HMQ/mzLEhXcFUxbm6foML2HNP7mXNlTRiAP8Osz3oPawA39ppC8rP5qgxA8
	CwRQBuj+o4SokJKX9qB/7yFgOQAa8A11q6yywgc0czpC5hFhyGKWpft3vp6xxsytda0f
	OiDLgTCQr4llj1cwRxkFd0HAwhKo3rN/6iXoI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=oNppvAWdOp89YXWaOOZiKLLq61ooXXezDZ7hqj37wuimSlEOmlW0JLXjdJ7eNkkkA1
	RKgAeREoqc67zqM+nR/LcsSf9+0FI2y6a9Dj9AIT3E+3AWEuom4hSMgV4T+nAlVIbkPr
	C/HNbf15ev0dc0EcSDZz8JmfdUFtwjrsWZEvM=
MIME-Version: 1.0
Received: by 10.204.66.17 with SMTP id l17mr5325454bki.108.1249905915758; Mon, 
	10 Aug 2009 05:05:15 -0700 (PDT)
In-Reply-To: <20090810110102.GP11691@riva.ucam.org>
References: <20090810110102.GP11691@riva.ucam.org>
Date: Mon, 10 Aug 2009 14:05:15 +0200
Message-ID: <d7ead6de0908100505w2e3f38b9o151db8fbc0c5870d@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Improve handling of "keep" in gfxpayload
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 10 Aug 2009 12:05:23 -0000

> This doesn't quite work perfectly yet. It's better than before - I've
> tested this, and if everything works properly then the result is a
> smooth zero-flicker transition, which is wonderful. However, if
> something goes wrong before the kernel starts a framebuffer then it has
> no way to display any text at all, and it doesn't seem to start one
> until relatively late for me. It may be that the next step here is to
> try to explicitly tell the kernel to set the correct VESA mode rather
> than using 0x0F04, but I thought I'd send this patch anyway in the
> meantime ...
What is the linux behaviour with 0x0F04? Does it just keep the mode?
What if the same mode is passed as a value? Does linux redoes the
modesetting? If 0x0F04 works ok I would prefer to always pass it when
kernel is booted in graphical mode. VESA mode numbers are an artifact
and when grub2 has its own graphical drivers it won't correspond to
anything.
>
> 2009-08-10 =A0Colin Watson =A0<cjwatson@ubuntu.com>
>
> =A0 =A0 =A0 =A0* include/grub/i386/linux.h (GRUB_LINUX_VID_MODE_CURRENT):=
 New
> =A0 =A0 =A0 =A0macro.
> =A0 =A0 =A0 =A0* loader/i386/linux.c (grub_linux_boot): If gfxpayload sta=
rts
> =A0 =A0 =A0 =A0with "keep", or if GRUB_ASSUME_LINUX_HAS_FB_SUPPORT is def=
ined,
> =A0 =A0 =A0 =A0then set the vid_mode boot parameter to
> =A0 =A0 =A0 =A0GRUB_LINUX_VID_MODE_CURRENT.
>
> Thanks,
>
> --
> Colin Watson =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 [cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


