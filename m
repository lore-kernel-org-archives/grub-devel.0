Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JPKpr-0006FA-Eu
	for mharc-grub-devel@gnu.org; Wed, 13 Feb 2008 11:51:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JPKpp-0006ER-5K
	for grub-devel@gnu.org; Wed, 13 Feb 2008 11:51:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JPKpn-0006Dg-MI
	for grub-devel@gnu.org; Wed, 13 Feb 2008 11:51:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JPKpn-0006DW-3p
	for grub-devel@gnu.org; Wed, 13 Feb 2008 11:51:47 -0500
Received: from ti-out-0910.google.com ([209.85.142.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JPKpm-0008Sa-If
	for grub-devel@gnu.org; Wed, 13 Feb 2008 11:51:46 -0500
Received: by ti-out-0910.google.com with SMTP id a20so83268tia.10
	for <grub-devel@gnu.org>; Wed, 13 Feb 2008 08:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=YBPiEe3rZkv3PA4D10G9GZAn2gJLdSuWGXptmID5sQY=;
	b=r39zTi3we5W+3eimGVNtmr2UOnz1R4ENz07AQhBOElKlR9nZs2QDlpkzcT+YtTGpiZ3HmUKvKWL2LQfNgIXF6QFJJhA9grS7QMZ9cJMD9TcFsWYSeAXa4zJaIcow97oYQytrZZkUn2Vp8gzTR6sQweMmKi0s8q1Zx8OeRZimxqk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Ep+ZVubCWkS/RSf4dxJ0p29jo++4gGVCpb/pFosar7MPG8q7Ybu12sF3E4UyHL2OvYtQLB1xvdJHbuni/Ybc8eOFiRQQuaIys9HEJuW4U1fze4jF/CfezvxA6u4DLfeNdGYc1VILT+qz/0dSgkjv2I31Atz4W/LM36Zn0HjDCjY=
Received: by 10.110.60.2 with SMTP id i2mr164079tia.11.1202921504474;
	Wed, 13 Feb 2008 08:51:44 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Wed, 13 Feb 2008 08:51:44 -0800 (PST)
Message-ID: <ca0f59980802130851x31082c14oc174304255736263@mail.gmail.com>
Date: Thu, 14 Feb 2008 00:51:44 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080213154041.GA30040@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802101428j33f31b63t3ec0f1d2575c78fb@mail.gmail.com>
	<ca0f59980802110628n5813d59bq7bc204c42ca6166e@mail.gmail.com>
	<ca0f59980802111245u20674c61h9435e19d3053c49a@mail.gmail.com>
	<ca0f59980802111246v35aadc23s85c0e12910950d6a@mail.gmail.com>
	<1202766709.5108.7.camel@k9.localnet> <20080212111902.GC18073@thorin>
	<ca0f59980802121047i1b482dacvb606b120fbdfc5b6@mail.gmail.com>
	<20080212193650.GA3319@thorin>
	<ca0f59980802130240nfa34e5fw8b02ddf297ea6c84@mail.gmail.com>
	<20080213154041.GA30040@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out support for multiboot and freebsd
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
X-List-Received-Date: Wed, 13 Feb 2008 16:51:49 -0000

On Feb 13, 2008 11:40 PM, Robert Millan <rmh@aybabtu.com> wrote:
>
> On Wed, Feb 13, 2008 at 06:40:14PM +0800, Bean wrote:
> > On Feb 13, 2008 3:36 AM, Robert Millan <rmh@aybabtu.com> wrote:
> > > On Wed, Feb 13, 2008 at 02:47:30AM +0800, Bean wrote:
> > > > +        /* ... and put our return address in its place (the kernel will ignore
> > > > +          it, but it expects %esp to point to it.  */
> > > > +        call *%eax
> > >
> > > Unmatched parenthesis here (sorry I guess that's my fault ;-)).
> >
> > Ok. I also fix the alloc magic broken problem, it's caused by
> > grub_elf_file, which will close the file when the elf magic is not
> > found. However, the upper level still use that file, that cause the
> > memory problem.
> >
> > The patch should be applied after the previous bsd.diff.
>
> You forgot the ChangeLog entry..
>
> > --- a/loader/multiboot2.c
> > +++ b/loader/multiboot2.c
> > @@ -371,6 +371,7 @@ grub_multiboot2 (int argc, char *argv[])
> >      }
> >    else
> >      {
> > +      grub_errno = 0;
> >        grub_dprintf ("loader", "Loading non-ELF multiboot 2 file.\n");
> >
> >        if (header)
>
> Why this?

After grub_elf_file have failed, the grub_errno would be set, we need
to reset it in order to test for another case.

-- 
Bean


