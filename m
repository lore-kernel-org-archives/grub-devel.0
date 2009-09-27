Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrvBO-0004FV-3y
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 10:57:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrvBL-0004F9-CM
	for grub-devel@gnu.org; Sun, 27 Sep 2009 10:56:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrvBG-0004Eu-V4
	for grub-devel@gnu.org; Sun, 27 Sep 2009 10:56:58 -0400
Received: from [199.232.76.173] (port=54243 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrvBG-0004Er-Oz
	for grub-devel@gnu.org; Sun, 27 Sep 2009 10:56:54 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:56695)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MrvBG-0006RR-3t
	for grub-devel@gnu.org; Sun, 27 Sep 2009 10:56:54 -0400
Received: from [85.180.3.117] (e180003117.adsl.alicedsl.de [85.180.3.117])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0MWORa-1MtRcc0yIk-00XaVi; Sun, 27 Sep 2009 16:56:52 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4ABF7C6D.8020606@gmail.com>
References: <4ABF7C6D.8020606@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Sun, 27 Sep 2009 16:56:51 +0200
Message-Id: <1254063411.2872.3.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.0 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+kJrEjXcLo46plq97wQWITUW7HRc+07z077Qg
	+kvTeh6yjs1yiKE83Upl/1ygb7DiEiDFLJm/cO2qrPOnBtprDP
	1PkzUdhLmLbCxQsEZi/eg==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Current Grub2 & problem with /boot on different drive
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
X-List-Received-Date: Sun, 27 Sep 2009 14:57:00 -0000

Am Sonntag, den 27.09.2009, 07:53 -0700 schrieb Dean Loros:
> I have looked as far as I can via Google to try to get into a terminal
> similar to how things were done in grub. There is little to no
> information available--I was very fluent in how to do things with
> grub--I am at a loss as to achieve this in grub2.  
> 

Vladimir means to press `c' when the menu gets shown and to type `set'
and then tell us the output.

> On 09/25/2009 12:36 PM, Dean Loros wrote: 
> > Hi Vladimir--
> > 
> > I am unclear as to your meaning of "set"----I have defined /dev/sda
> > in console as the grub install to MBR & my /boot is in /dev/sdc1.
> > This is after I installed the .deb from Colin's PPA that included
> > the patch. So I would think that I am using your patched grub2.
> > Please correct me if I have not understood you.
> > 
> > Cheers!!!
> > Dean
> > 
> > On Fri, Sep 25, 2009 at 7:21 AM, Vladimir 'phcoder' Serbinenko
> > <phcoder@gmail.com> wrote:
> >         Dean Loros wrote:
> >         > I have installed the patched Grub2 that Colin has in his
> >         PPA & done the
> >         > normal updating that he requested including confirming
> >         that it is
> >         > installed to my first drive. It is the only grub installed
> >         on my system,
> >         > so I feel very certain that I was using it during my timed
> >         run last
> >         > evening. To re-confirm:
> >         >
> >         > dean@linux:~/Desktop$ sudo grub-install /dev/sda
> >         > Installation finished. No error reported.
> >         > This is the contents of the device
> >         map /boot/grub/device.map.
> >         > Check if this is correct or not. If any of the lines is
> >         incorrect,
> >         > fix it and re-run the script `grub-install'.
> >         >
> >         > (hd0)    /dev/sda
> >         > (hd1)    /dev/sdb
> >         > (hd2)    /dev/sdc
> >         > (hd3)    /dev/sdd
> >         > dean@linux:~/Desktop$ grub-install -v
> >         > grub-install (GNU GRUB 1.97~beta3)
> >         >
> >         > Is there anything else you want me to check?
> >         >
> >         >
> >         
> >         I already said: try "set" from grub console
> >         > Cheers!!!
> >         > Dean
> >         
> >         
> Dean Loros
> autocrosser at ubuntuforums.org
> Performance by Design Ltd.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Felix Zielcke
Proud Debian Maintainer



