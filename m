Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1INSec-0006cU-GZ
	for mharc-grub-devel@gnu.org; Tue, 21 Aug 2007 08:16:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1INSea-0006ac-AP
	for grub-devel@gnu.org; Tue, 21 Aug 2007 08:16:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1INSeY-0006Zi-Jt
	for grub-devel@gnu.org; Tue, 21 Aug 2007 08:16:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1INSeY-0006Zf-FY
	for grub-devel@gnu.org; Tue, 21 Aug 2007 08:16:10 -0400
Received: from smtp5-g19.free.fr ([212.27.42.35])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <tgingold@free.fr>) id 1INSeY-0006mp-GF
	for grub-devel@gnu.org; Tue, 21 Aug 2007 08:16:10 -0400
Received: from smtp5-g19.free.fr (localhost.localdomain [127.0.0.1])
	by smtp5-g19.free.fr (Postfix) with ESMTP id 8FDB8448B1;
	Tue, 21 Aug 2007 14:16:08 +0200 (CEST)
Received: from imp3-g19.free.fr (imp3-g19.free.fr [212.27.42.3])
	by smtp5-g19.free.fr (Postfix) with ESMTP id 8018E43D21;
	Tue, 21 Aug 2007 14:16:08 +0200 (CEST)
Received: by imp3-g19.free.fr (Postfix, from userid 33)
	id 68C1812644; Tue, 21 Aug 2007 14:16:08 +0200 (CEST)
Received: from 74-93-19-209-Connecticut.hfc.comcastbusiness.net
	(74-93-19-209-Connecticut.hfc.comcastbusiness.net [74.93.19.209]) 
	by imp.free.fr (IMP) with HTTP 
	for <tgingold@212.27.42.70>; Tue, 21 Aug 2007 14:16:08 +0200
Message-ID: <1187698568.46cad78834141@imp.free.fr>
Date: Tue, 21 Aug 2007 14:16:08 +0200
From: tgingold@free.fr
To: The development of GRUB 2 <grub-devel@gnu.org>,
	"Yoshinori K. Okuji" <okuji@enbug.org>
References: <200708072126.31267.okuji@enbug.org>
In-Reply-To: <200708072126.31267.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 74.93.19.209
Content-Transfer-Encoding: quoted-printable
X-Detected-Kernel: Linux 2.4 (Google crawlbot)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: pending patches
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
X-List-Received-Date: Tue, 21 Aug 2007 12:16:12 -0000

Quoting "Yoshinori K. Okuji" <okuji@enbug.org>:

> Hello,
>
> So, if you know any patches I should take a look, please remind me. Wha=
t I
> can
> recall are:
>
> - IA-64 port. I think I can find it myself.

I plan to work again on the ia64 port soon.

There are three different parts/issues:

* ia64 specific files: no real issues, the copyright assignment process i=
s
  completed.

* build issue: the old patch uses objdump+tricks to convert from ELF to P=
E/COFF
 (EFI object format).  A small part of the trick is based on an HP start.=
S which
 is not assigned to FSF.
  During work on EFI, I have written a standalone ELF to PE/COFF converte=
d.  I
  still have to mark it work within the grub framework.  Not a lot of wor=
k but
  it requires a few hours.

* modules: Dynamically loading modules requires handling relocation, whic=
h is
  a nightmare on ia64.  On the other side, because it's ia64 and EFI this
  feature is certainly not a must have (this should be discussed more len=
gthly).
  This is currently working by prelinking required modules.
  I think the pre-link method is a good idea (it simplifies porting work)=
,
  is not target dependent but patches common files.

This is the current status.
I am very interested in having an ia64 port of grub (almost required for =
Xen).
Tristan.


