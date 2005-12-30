Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EsS9M-0000pI-Ub
	for mharc-grub-devel@gnu.org; Fri, 30 Dec 2005 16:51:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EsS9M-0000p9-2R
	for grub-devel@gnu.org; Fri, 30 Dec 2005 16:51:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EsS9I-0000oX-Dz
	for grub-devel@gnu.org; Fri, 30 Dec 2005 16:50:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EsS9I-0000oU-9x
	for grub-devel@gnu.org; Fri, 30 Dec 2005 16:50:56 -0500
Received: from [64.233.184.207] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EsS9s-0006Od-Nd
	for grub-devel@gnu.org; Fri, 30 Dec 2005 16:51:32 -0500
Received: by wproxy.gmail.com with SMTP id i31so1776729wra
	for <grub-devel@gnu.org>; Fri, 30 Dec 2005 13:49:26 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=bzfCa6EzWHBljjUqv0pS0MY1skWf4PB7Avlq9032oJpYWZ6yCh7DFMuM7QMR4iKTAxAZBECNXYeXTSmKKr2V3tJKvyF85q1FzutrSS+mXm8nUnAx+DMLUBedBJ08K55GFMJ8CWQpKW9aJPsbcuWH9Nano+8FdME4NnOWrcWkNBc=
Received: by 10.54.143.5 with SMTP id q5mr3814165wrd;
	Fri, 30 Dec 2005 13:49:26 -0800 (PST)
Received: by 10.54.67.2 with HTTP; Fri, 30 Dec 2005 13:49:26 -0800 (PST)
Message-ID: <c7dddeaa0512301349h6ef7e69aj813ea6798c17d01b@mail.gmail.com>
Date: Fri, 30 Dec 2005 23:49:26 +0200
From: Cyril Plisko <cyril.plisko@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <874q4qcm4i.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <59521b110512301020j3dd937afs5bd016bbbebb1b17@mail.gmail.com>
	<874q4qcm4i.fsf@xs4all.nl>
Cc: powerpc-discuss@opensolaris.org
Subject: Re: grub2 multiboot for ppc and system initalization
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
X-List-Received-Date: Fri, 30 Dec 2005 21:51:00 -0000

>
> > As in x86 and sparc, the multiboot strap is basically not the real kern=
el,
> > but a loader to load ramdisk and initializer of system before exitto un=
ix
> > module. Here comes several choices about the system initialization:
>
> Can you explain that?  Usually the kernel loaded by multiboot *is* a
> real kernel.  So I don't understand what you mean.  Perhaps you are
> confused by a single implementation.

I think Noah is talking about Solaris x86. Indeed Solaris x86 provides
multiboot compliant program which is not a real kernel, but rather an
aux module which assembles the kernel from the archive loaded by
GRUB. Anyway, that is a "single implementation" case.

> > 3. grub2 network is not available (Marco planned to work on it on Feb a=
s
> > posted from grub wiki), shall we port the solaris network stack
> > (src/stand/lib) for grub or wait?
>
> Please wait and who is we?

I believe that "we" would be Solaris/PPC developers. Some of us are on
this list.

--
Regards,
        Cyril


