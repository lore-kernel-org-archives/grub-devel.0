Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BYmmE-0000cN-SR
	for mharc-grub-devel@gnu.org; Fri, 11 Jun 2004 10:13:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BYmmC-0000c6-Nx
	for grub-devel@gnu.org; Fri, 11 Jun 2004 10:13:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BYmmB-0000bn-1x
	for grub-devel@gnu.org; Fri, 11 Jun 2004 10:13:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BYmmA-0000bk-Vy
	for grub-devel@gnu.org; Fri, 11 Jun 2004 10:12:59 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BYmlO-0002so-VI
	for grub-devel@gnu.org; Fri, 11 Jun 2004 10:12:11 -0400
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id F08CDF0D2C38
	for <grub-devel@gnu.org>; Fri, 11 Jun 2004 10:12:08 -0400 (EDT)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 11 Jun 2004 16:15:56 +0200
User-Agent: KMail/1.6.1
References: <600B91D5E4B8D211A58C00902724252C01BC06BB@piramida.hermes.si>
In-Reply-To: <600B91D5E4B8D211A58C00902724252C01BC06BB@piramida.hermes.si>
MIME-Version: 1.0
Content-Disposition: inline
Content-Type: text/plain;
  charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
Message-Id: <200406111615.56874.okuji@enbug.org>
Subject: Re: Grub 1 troubleshooting, linux boot delayed problem
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Fri, 11 Jun 2004 14:13:01 -0000

Your question is irrevalent with this list. Read the manual and/or the=20
web site for information on where to use.

=2E.. Why do people send questions to this list again and again? Is it so=20
unclear?

Okuji

On Friday 11 June 2004 10:48, David Balazic wrote:
> Hi!
>
> I found no other place, so I'll ask here.
>
> I have a problem booting linux with grub ( v 0.9.something ).
>
> I use the commands ( in the grub shell that boots from my HD ):
> root (hd0,0)
> kernel /vmlinuz-2.6.xxx ro root=3Ddev/hda2
> initrd /initrd-2.xxx
> boot
>
> After entering the "boot" command, the screen is cleared and then
> nothing happens for 93 seconds.
> After that linux boot normally ( beginning with the message
> "Uncompressing linux..." and so on ).
> If I trim the kernel command line to only "kernel /vmlinuz-2.6.xxx
> ro" , then the delay is 10 seconds.
>
> If I change the operating mode of the IDE adapter in BIOS to RAID,
> then the delay is infinite ( I waited
> 8 hours ). Note that GRUB still loads andit can browse and "cat"
> files on the disk, so it is not a disk
> access problem.
>
> Can someone tell me how to find out what GRUB is doing after the
> "boot" command ?
> I tried to run "debug on" first, but it makes no change at all.
>
> Maybe this is a linux kernel problem.
>
> Any help appreciated !
>
> Regards,
> David Bala=BEic
>
> P.S.: It is a Fedora Core 2 system, the exact version numbers are
> grub-0.94-5 , kernel-2.6.5-1.358
>
> P.P.S.: I know this is Red Hat related, but my question is general :
> What is happening between
> the GRUB "boot" command and linux printing "Uncompressing linux..." ?
> ---------------------------------------------------------------------
>------- -----------
> http://noepatents.org/           Innovation, not litigation !
> ---
> David Balazic                      mailto:david.balazic@hermes.si
> HERMES Softlab                 http://www.hermes-softlab.com
> Zagrebska cesta 104            Phone: +386 2 450 8851
> SI-2000 Maribor
> Slovenija
> ---------------------------------------------------------------------
>------- -----------
> "Be excellent to each other." -
> Bill S. Preston, Esq. & "Ted" Theodore Logan
> ---------------------------------------------------------------------
>------- -----------
>
>
>
>
>
>
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


