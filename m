Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ltd9B-0006aF-4I
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 03:33:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ltd98-0006XH-Ap
	for grub-devel@gnu.org; Tue, 14 Apr 2009 03:33:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ltd8z-0006RT-1O
	for grub-devel@gnu.org; Tue, 14 Apr 2009 03:33:25 -0400
Received: from [199.232.76.173] (port=39573 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ltd8y-0006RE-Op
	for grub-devel@gnu.org; Tue, 14 Apr 2009 03:33:20 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:52114)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Ltd8w-0005Vr-He
	for grub-devel@gnu.org; Tue, 14 Apr 2009 03:33:19 -0400
Received: from [85.180.9.135] (e180009135.adsl.alicedsl.de [85.180.9.135])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0MKv1o-1Ltd8u46PW-000jr9; Tue, 14 Apr 2009 09:33:17 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <49E3E0FB.1070907@verizon.net>
References: <49E3E0FB.1070907@verizon.net>
Content-Type: text/plain
Date: Tue, 14 Apr 2009 09:33:15 +0200
Message-Id: <1239694395.3718.5.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19L9sZP+35uD7JgaFL5UDFuL6SHdAJAozSzbS1
	tTgJaAXRsBjXstZDEiMB8ZyIi64F4vp9HmzWPT8xQqe0FWQhKd
	PMJ/cA5yy0RBd+BicZIAQ==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Tue, 14 Apr 2009 07:33:31 -0000

Am Montag, den 13.04.2009, 21:03 -0400 schrieb John Stanley:
> Hi all,
> I was wondering what the current status of a grub2 port of the grub-0.97 
> "map" and "rootnoverify" commands is?  I have found some work done to 
> this end in the "drivemap.patch" work, but I find nothing more recent 
> than drivemap.patch.8 dated around Aug 2008.

The current status of it are exactly what you found out.
I don't know if that'll ever change.


> Could anyone give me any pointers/direction on what might be happening 
> here? Could it be that the "norootverify"-functionality of grub-legasy 
> is lacking here? Or, perhaps, that the "--force" option is not being 
> honored ?

rootnoverify isn't needed anymore, because root is now just a variable
and not anymore a command which tried to verify it. So basically
rootnoverify is default now.
chainloader --force just skips the check for 0xaa55, normally it
shouldn't be needed with a valid windows bootsector.
-- 
Felix Zielcke



