Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JXzOk-00061y-VM
	for mharc-grub-devel@gnu.org; Sat, 08 Mar 2008 08:47:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JXzOj-00061g-4r
	for grub-devel@gnu.org; Sat, 08 Mar 2008 08:47:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JXzOg-00060e-EI
	for grub-devel@gnu.org; Sat, 08 Mar 2008 08:47:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JXzOg-00060b-8o
	for grub-devel@gnu.org; Sat, 08 Mar 2008 08:47:34 -0500
Received: from smtp-vbr3.xs4all.nl ([194.109.24.23])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JXzOf-0003A7-Ip
	for grub-devel@gnu.org; Sat, 08 Mar 2008 08:47:34 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr3.xs4all.nl (8.13.8/8.13.8) with ESMTP id m28DlSGo099599
	for <grub-devel@gnu.org>; Sat, 8 Mar 2008 14:47:32 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1204977538.598.43.camel@msi.lan.chilibi.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 08 Mar 2008 14:50:45 +0100
In-Reply-To: <1204977538.598.43.camel@msi.lan.chilibi.org> (Alain Greppin's
	message of "Sat, 08 Mar 2008 12:58:58 +0100")
Message-ID: <873ar1tjd6.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: RDB partition tables in AROS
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
X-List-Received-Date: Sat, 08 Mar 2008 13:47:37 -0000

Alain Greppin <al@chilibi.org> writes:

Hi,

> I'm participating in the AROS project which is an Amiga like system but
> on PC (some other machines also).
>
> To allow AROS be installed beside Linux and others, we needed to embed
> the RDB tables into the PC MBR, and this is the only way for AROS to
> boot from a PC BIOS.
>
> I've made some changes to GRUB2 to allow this. Can I have access to your
> source code repository ?

Please send in a patch(+ChangeLog entry).  How can we accept a patch of which we do not
know if it is good enough?

--
Marco



