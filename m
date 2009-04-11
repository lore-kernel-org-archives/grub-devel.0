Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lsa9k-0003vv-90
	for mharc-grub-devel@gnu.org; Sat, 11 Apr 2009 06:09:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lsa9h-0003ut-JN
	for grub-devel@gnu.org; Sat, 11 Apr 2009 06:09:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lsa9g-0003uN-TB
	for grub-devel@gnu.org; Sat, 11 Apr 2009 06:09:45 -0400
Received: from [199.232.76.173] (port=52442 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lsa9g-0003uK-Lo
	for grub-devel@gnu.org; Sat, 11 Apr 2009 06:09:44 -0400
Received: from mail.nexedi.com ([91.121.25.85]:57564 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1Lsa9g-0007j4-Bm
	for grub-devel@gnu.org; Sat, 11 Apr 2009 06:09:44 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 7DC9E3D9FA
	for <grub-devel@gnu.org>; Sat, 11 Apr 2009 12:09:42 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 11 Apr 2009 19:09:48 +0900
User-Agent: KMail/1.9.10
References: <1232851143.23773.13.camel@localhost> <49DFD57E.9040905@gmail.com>
In-Reply-To: <49DFD57E.9040905@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200904111909.48927.okuji@enbug.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Build system improvement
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
X-List-Received-Date: Sat, 11 Apr 2009 10:09:46 -0000

On Saturday 11 April 2009 08:25:50 phcoder wrote:
> I don't see any stoppers to merge this patch

Personally, I don't like this so much. Is it so useful?

Regards,
Okuji

>
> Javier Mart=EDn wrote:
> > This patch modifies several files in the build system (mainly common.rmk
> > and genmk.rb) to reduce the general verbosity of the build process to a
> > manageable, semi-informative level. Thus, what currently appears as
> > "gcc" calls, several lines long each is turned into lines like:
> >
> > [M xfs.mod] COMPILE ../src/fs/xfs.c ->
> > xfs_mod-fs_xfs.o
> > [M xfs.mod] LINK xfs_mod-fs_xfs.o ->
> > pre-xfs.o
> > [M xfs.mod] Looking for EXPORTED SYMBOL definitions: pre-xfs.o
> >
> > And so on. The change also makes warning-hunting marginally easier,
> > though not by much since the patch intentionally shows a line for nearly
> > every process that did so previously. This behavior could be simplified
> > further if needed - this post is more of an RFC than anything else.
> > Also, it is by no means thorough or complete - only the most common
> > processes have been addressed - as I'm a bit busy with exams.
> >
> > The patch makes the new behavior the default one, so a new make-time
> > option is added: V (for "verbose"), which must have the value 1 in order
> > to get the behavior, as in "make V=3D1"
> >
> >
> > ------------------------------------------------------------------------
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel




