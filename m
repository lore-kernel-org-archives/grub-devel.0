Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N29yG-00064M-FM
	for mharc-grub-devel@gnu.org; Sun, 25 Oct 2009 16:45:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N29yD-00062y-Mt
	for grub-devel@gnu.org; Sun, 25 Oct 2009 16:45:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N29y9-00061K-5g
	for grub-devel@gnu.org; Sun, 25 Oct 2009 16:45:45 -0400
Received: from [199.232.76.173] (port=53475 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N29y8-00061D-Sg
	for grub-devel@gnu.org; Sun, 25 Oct 2009 16:45:40 -0400
Received: from moutng.kundenserver.de ([212.227.17.8]:52102)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N29y8-0006WL-91
	for grub-devel@gnu.org; Sun, 25 Oct 2009 16:45:40 -0400
Received: from [85.180.53.67] (e180053067.adsl.alicedsl.de [85.180.53.67])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0MMHYT-1N7ujG0M3B-008b9b; Sun, 25 Oct 2009 21:45:39 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ad2655cb0910251327n6badfcf2ic8877bd6b3452b4f@mail.gmail.com>
References: <ad2655cb0910251327n6badfcf2ic8877bd6b3452b4f@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Sun, 25 Oct 2009 21:45:38 +0100
Message-ID: <1256503538.3317.16.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19T3OfP1gI3KHnR9u4H263R/HJ0MOZJ6GgQvfI
	cfkBvOX1Zg2qGKqrPLOJwgC97IJKbRFS7wHYUdB2TYBql94azJ
	JKy+P5dXN6iIqiM6K5RvNfMeJNrNaUK
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub2 problems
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
X-List-Received-Date: Sun, 25 Oct 2009 20:45:46 -0000

Am Sonntag, den 25.10.2009, 20:27 +0000 schrieb James Courtier-Dutton:
> Hi,
> 
> What is the dependancy of the grub boot loader and the grub.cfg file.
> I had a perfectly working grub2 install.
> I changed my grub.cfg file, assuming that grub would automatically use
> the new one, but grub failed to boot showing massed of errors in the
> grub.cfg file it saw.
> This was fixed by re-installing grub2 using grub-install.  (ubuntu karmic)
> 
> Is this a grub bug, or is it by design?
> 

Did you choose the right device in the debconf prompt on package
install?
If you didn't then grub-install does not get run on package upgrades.
So it could be that the grub2 active in /boot/grub and MBR + embed area
didn't understand your changes.

It would help to see what those errors were.
sh.mod could have been broken/not loaded but that should only happen if
you did something which you shouldn't do, like using grub-mkimage
yourself.
Or the embed core.img was out of sync with /boot/grub but that should
only happen if you run grub-install on the wrong device or choose the
wrong device in the debconf prompt so the package does it wrong.

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



