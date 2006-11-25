Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gnnis-0004JZ-Qz
	for mharc-grub-devel@gnu.org; Fri, 24 Nov 2006 21:56:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gnnir-0004Ip-Hc
	for grub-devel@gnu.org; Fri, 24 Nov 2006 21:56:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gnniq-0004IC-Cn
	for grub-devel@gnu.org; Fri, 24 Nov 2006 21:56:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gnniq-0004I6-7w
	for grub-devel@gnu.org; Fri, 24 Nov 2006 21:56:56 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gnniq-0006p0-3W
	for grub-devel@gnu.org; Fri, 24 Nov 2006 21:56:56 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id E20283C79B06D
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 06:46:22 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 7FBF53C79B06C
	for <grub-devel@gnu.org>; Sat, 25 Nov 2006 06:46:22 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 25 Nov 2006 03:56:50 +0100
User-Agent: KMail/1.8.2
References: <1163466980.1801.44.camel@basalt>
	<200611152315.22348.okuji@enbug.org>
	<1163630906.8873.134.camel@basalt>
In-Reply-To: <1163630906.8873.134.camel@basalt>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200611250356.51500.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.015852, version=0.17.2
Subject: Re: [RFC] multiboot2 loader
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
X-List-Received-Date: Sat, 25 Nov 2006 02:56:57 -0000

On Wednesday 15 November 2006 23:48, Hollis Blanchard wrote:
> > > An exception is exactly what I am proposing. What is your objection?
> >
> > The GNU Project endorses the use of GPL to promote freedom. Don't forget
> > that GRUB is a part of GNU.
>
> The GNU project also includes GCC, which is used to build non-Free
> software. In fact GCC even contains libgcc, which is *linked* with
> non-free software.

GCC is a project to be used as a tool to make another program. GRUB is not.

> The GNU project also includes glibc, which is linked with (almost?) all
> non-Free software on Linux.

GNU Libc is a project to be used as a library to make another program. GRUB is 
not.

> The GNU project also uses the LGPL license, which allows all sorts of
> Free software to be used with non-Free software.

We have never been in favour of LGPL. LGPL is just a workaround, and should 
not be used whenever possible.

> GRUB itself is used to boot non-Free operating systems.

This is a different story. One may use, say, GNU Emacs to make proprietary 
software. But this does not require that GNU Emacs be non-copyleft.

> There is plenty of precedent here. So I still see nothing wrong with
> putting a header file, which describes an interface, under a non-GPL
> license.

Because GRUB is not a library. The spec is available independently, so you can 
write your own header easily. Nothing prevents you from doing this.

Okuji


