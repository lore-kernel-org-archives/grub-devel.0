Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JtqAY-0005qq-Sv
	for mharc-grub-devel@gnu.org; Wed, 07 May 2008 16:23:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JtqAW-0005qM-Rt
	for grub-devel@gnu.org; Wed, 07 May 2008 16:23:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JtqAV-0005q9-EH
	for grub-devel@gnu.org; Wed, 07 May 2008 16:23:15 -0400
Received: from [199.232.76.173] (port=39159 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JtqAV-0005q6-9b
	for grub-devel@gnu.org; Wed, 07 May 2008 16:23:15 -0400
Received: from dd1432.kasserver.com ([85.13.128.96])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <peterle@hottemptation.org>) id 1JtpZj-0005V5-Rf
	for grub-devel@gnu.org; Wed, 07 May 2008 15:45:16 -0400
Received: from [192.168.1.225] (ppp-88-217-50-222.dynamic.mnet-online.de
	[88.217.50.222])
	by dd1432.kasserver.com (Postfix) with ESMTP id 9056219C75D
	for <grub-devel@gnu.org>; Wed,  7 May 2008 21:45:14 +0200 (CEST)
From: Peter Weber <peterle@hottemptation.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980805070331k253e4654la3e85d7c888852c1@mail.gmail.com>
References: <1210114813.1721.3.camel@thinkpad.homenetwork>
	<ca0f59980805070331k253e4654la3e85d7c888852c1@mail.gmail.com>
Content-Type: text/plain
Date: Wed, 07 May 2008 21:47:49 +0200
Message-Id: <1210189669.2210.0.camel@thinkpad.homenetwork>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1.1 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: grub2 and efi-1.x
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
X-List-Received-Date: Wed, 07 May 2008 20:23:17 -0000

refit is just an interface and not an "bootloader", it need always
grub/lilo (legcay-bios) or elilo (efi) as far as i know

On Wed, 2008-05-07 at 18:31 +0800, Bean wrote:
> On Wed, May 7, 2008 at 7:00 AM, Peter Weber <peterle@hottemptation.org> wrote:
> > Hello,
> >  I've installed Gentoo-Linux x86_64 with ELILO-3.8 on my MacBook, but
> >  ELILO is not able to load my Linux because ELILO's 64bit-Support is only
> >  designed for UEFI-Systems (EFI-2.x).
> >  Apple uses only EFI-1.x on their hardware :-(
> >
> >  I want use x86_64 with EFI, so here is the big question: Does GRUB2
> >  support EFI-1.x and x86_64?
> >
> >  Thanks for your answers
> 
> Hi,
> 
> I recommend to use rEFIt, it works nicely on apple's intel mac.
> 



