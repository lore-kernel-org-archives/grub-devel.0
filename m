Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xc9Ue-0005vy-0J
	for mharc-grub-devel@gnu.org; Thu, 09 Oct 2014 04:54:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44092)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xc9Ub-0005uA-71
	for grub-devel@gnu.org; Thu, 09 Oct 2014 04:54:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xc9UY-00083Z-LQ
	for grub-devel@gnu.org; Thu, 09 Oct 2014 04:54:37 -0400
Received: from mail-qg0-x22d.google.com ([2607:f8b0:400d:c04::22d]:61713)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xc9UY-00083V-H5
	for grub-devel@gnu.org; Thu, 09 Oct 2014 04:54:34 -0400
Received: by mail-qg0-f45.google.com with SMTP id q107so1027650qgd.4
	for <grub-devel@gnu.org>; Thu, 09 Oct 2014 01:54:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=MIQFInysFlsp2ybGAW2zCMkYhYnRZej3V19ZPb3pWc0=;
	b=Dl5Y/r/cua90IK192oV4GTzAxju0uEI+pbueU4G9yuKG+ibjYO/2u5V92mRnG62vOL
	B/hCp7Q4Df31zZU6YPjL+e3Xh9obKgik0j8CYL3zDtC7/8iTY1BCTpIiQqTx27XenPEX
	GDYLJV0FB6tkhZQeIZn1FBJbKAcRlfouzGoYdalm48cq4zhwwlPSanmgo7uDAAx8bwN2
	hoqailvG1eteuo98+GY1tM18MU2YG9V1eZXp/vaRWtWGMCBL3e2RUt0TML4IHVgMrnjc
	O387/NPSwcPV+u9EcKqwwFTg4u2XbL1qnSULUOZPvQi54EDJTQHOtt5qDViCO4jAv4YX
	pwAA==
MIME-Version: 1.0
X-Received: by 10.224.12.74 with SMTP id w10mr10626111qaw.49.1412844873901;
	Thu, 09 Oct 2014 01:54:33 -0700 (PDT)
Received: by 10.140.225.136 with HTTP; Thu, 9 Oct 2014 01:54:33 -0700 (PDT)
In-Reply-To: <CALZkKAZZgiHPoiS7Sbq_wmPA1R=m52T2HyMjLOSOxOnjDejuPw@mail.gmail.com>
References: <CALZkKAZZgiHPoiS7Sbq_wmPA1R=m52T2HyMjLOSOxOnjDejuPw@mail.gmail.com>
Date: Thu, 9 Oct 2014 12:54:33 +0400
Message-ID: <CAA91j0URY5RLNrnukna9EO9UvN_Bu9iBpPwBuQDL_H0_eOBitg@mail.gmail.com>
Subject: Re: How to statically linked a library to GRUB2?
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::22d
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
X-List-Received-Date: Thu, 09 Oct 2014 08:54:38 -0000

On Thu, Oct 9, 2014 at 3:31 AM, Madeline Dor <madeline.dor@gmail.com> wrote:
> Hi experts,
>
> I am new to GRUB2 and I have a library (libuser.a) that I would like to
> statically linked to GRUB2.  Is this possible?

Unlikely. Everything under grub-core does not use any external
libraries, it is compiled in standalone mode (this is *the* bootloader
that runs on bare metal).

>
> I have looked at grub2/grub-core's Makefile.core.def and I saw:
>
> module = {
>     name = regexp;
>     common = commands/regexp.c;
>     common = commands/wildcard.c
>     ldadd = libgnulib.a;
>     cflags = '$(CFLAGS_POSIX) $(CFLAGS_GNULIB)';
>     cppflags = '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB)'
> };
>
> What does ldadd do? Where does libgnulib.a live? I tried to search for
> libgnulib.a in the grub directory but I couldn't find it. I also tried to
> search online but couldn't find any info.
>

It is built when grub is built. Sources are inside of grub-core.

> Thanks.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

