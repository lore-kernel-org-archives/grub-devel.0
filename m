Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MljHk-0002jE-Js
	for mharc-grub-devel@gnu.org; Thu, 10 Sep 2009 09:02:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MljHi-0002io-KJ
	for grub-devel@gnu.org; Thu, 10 Sep 2009 09:01:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MljHd-0002hm-NF
	for grub-devel@gnu.org; Thu, 10 Sep 2009 09:01:57 -0400
Received: from [199.232.76.173] (port=50344 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MljHd-0002hj-Gf
	for grub-devel@gnu.org; Thu, 10 Sep 2009 09:01:53 -0400
Received: from moutng.kundenserver.de ([212.227.126.186]:59744)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MljHc-0005JC-JH
	for grub-devel@gnu.org; Thu, 10 Sep 2009 09:01:53 -0400
Received: from [85.180.61.118] (e180061118.adsl.alicedsl.de [85.180.61.118])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0MKuxg-1MljHb3B9x-000iDU; Thu, 10 Sep 2009 15:01:51 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <a5d587fb0909100539n4483c76eh110741add9f39f13@mail.gmail.com>
References: <4AA7B690.20909@gmail.com> <1252505468.2998.16.camel@fz.local>
	<a5d587fb0909090804o5ea8dcebke002718e1ad1d7d3@mail.gmail.com>
	<alpine.GSO.2.00.0909091240010.13483@oretfbsg.Jrfg.Fha.PBZ>
	<a5d587fb0909100539n4483c76eh110741add9f39f13@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 10 Sep 2009 15:01:51 +0200
Message-Id: <1252587711.2908.38.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.92 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/56BZUzTS+nwIeHASNA/IBm7yXA8aXABW0CtP
	MXiIVt0B12FBBf3CeadOuJaM6q1bcPpfSFe+QDAmSgBSI6ifk1
	e8DABnBXyFevoXMfeHKyA==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: PXEgrub development on grub2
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
X-List-Received-Date: Thu, 10 Sep 2009 13:01:59 -0000

Am Donnerstag, den 10.09.2009, 14:39 +0200 schrieb Michal Suchanek:
> 2009/9/9 Seth Goldberg <Seth.Goldberg@sun.com>:
> >
> >
> > Quoting Michal Suchanek, who wrote the following on Wed, 9 Sep 2009:
> >
> >> HEllo
> >>
> >> 2009/9/9 Felix Zielcke <fzielcke@z-51.de>:
> >>>
> >>> Am Mittwoch, den 09.09.2009, 17:07 +0300 schrieb Lars Nooden:
> >>>>
> >>>> I see that all new work is on Grub2.  What timeline is there for
> >>>> bringing the pxegrub functionality forward to grub2 from legacy grub?
> >>>>
> >>>> Regards
> >>>> -Lars
> >>>>
> >>>
> >>> I don't know what pxegrub can do, but GRUB 2 has PXE support:
> >>> http://grub.enbug.org/PXEBOOT
> >>>
> >>
> >> This would suffice for reading config and/or default from tftp so the
> >> boot selection can be changed remotely on systems that have PXE.
> >>
> >> Is it possible to do something similar on systems that do not have PXE
> >> (ie systems without PXE BIOS or Apple EFI)?
> >
> >  Have you looked at gPXE? http://etherboot.org/wiki/index.php
> >
> 
> It sounds good. Looks like gPXE should work on EFI.
> 
> I will try to build an image.
> 

Though that doestn't change that pxe.mod is currently only build for
i386-pc and nothing else

-- 
Felix Zielcke
Proud Debian Maintainer



