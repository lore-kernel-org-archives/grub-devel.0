Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LUSA6-0003Sr-QN
	for mharc-grub-devel@gnu.org; Tue, 03 Feb 2009 15:46:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LUSA4-0003Rb-OJ
	for grub-devel@gnu.org; Tue, 03 Feb 2009 15:46:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LUSA2-0003Qw-Vw
	for grub-devel@gnu.org; Tue, 03 Feb 2009 15:46:23 -0500
Received: from [199.232.76.173] (port=42946 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LUSA2-0003Qt-Pl
	for grub-devel@gnu.org; Tue, 03 Feb 2009 15:46:22 -0500
Received: from moutng.kundenserver.de ([212.227.126.171]:54291)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LUSA2-0003hV-6r
	for grub-devel@gnu.org; Tue, 03 Feb 2009 15:46:22 -0500
Received: from [85.180.22.18] (e180022018.adsl.alicedsl.de [85.180.22.18])
	by mrelayeu.kundenserver.de (node=mrelayeu5) with ESMTP (Nemesis)
	id 0ML25U-1LUSA033wc-0000h9; Tue, 03 Feb 2009 21:46:20 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4988A7A0.4000206@earthlink.net>
References: <4988A7A0.4000206@earthlink.net>
Content-Type: text/plain
Date: Tue, 03 Feb 2009 21:46:21 +0100
Message-Id: <1233693981.3434.10.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19GeiKqInBmaDKo2m+g0FYeXMPMEz1MmHiRhBc
	QLvt0R5j1NtT+OKIdipQvpPBpaV63WrNbbj7uxNjgBnfXsUw2h
	9lJYU+UBBBpUDTaGJRVuzabAJwzyR8V
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Grub2 background images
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
X-List-Received-Date: Tue, 03 Feb 2009 20:46:25 -0000

Am Dienstag, den 03.02.2009, 15:22 -0500 schrieb BandiPat:

> Now on to my questions.  I have built the new svn as a Zenwalk package. 
>   When updating Grub2 with new versions, is it advisable to run 
> grub-install again, so that new or revised files get copied to your 
> /boot/grub directory or is just upgrading all that is necessary for 
> grub2 to take advantage of the new stuff?

Yes you need to run grub-install to really update it.

> Next, I followed your instructions Felix, but am still not able to get a 
> background image to display.  I will include my grub.cfg, so you guys 
> might look at that.  Thanks again for all the help!  Since switching 
> over to Grub2, it has been stable & reliable with my XFS partitions. 
> I'm actually thinking it might be a good time for you guys to release 
> another version.  1.97 would be good, but I honestly think 2.0beta1 is 
> obtainable.  It's a good program.

There was already some talk about releasing 1.97 but it has stopped.

> grub.cfg follows:

Your config is generated without the graphical terminal stuff.
It should look like this:

if loadfont /usr/share/grub/ascii.pf2 ; then
  set gfxmode=640x480
  insmod gfxterm
  insmod vbe
  terminal_output gfxterm
fi
insmod png
backgroung_image /boot/grub/ZenGrub.png

-- 
Felix Zielcke



