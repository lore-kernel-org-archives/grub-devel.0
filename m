Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Faxl2-0005D0-Py
	for mharc-grub-devel@gnu.org; Tue, 02 May 2006 12:29:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Faxl0-0005Al-Nv
	for grub-devel@gnu.org; Tue, 02 May 2006 12:29:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Faxkx-000581-QJ
	for grub-devel@gnu.org; Tue, 02 May 2006 12:29:50 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Faxkx-00057i-IL
	for grub-devel@gnu.org; Tue, 02 May 2006 12:29:47 -0400
Received: from [200.61.53.195] (helo=mail.corest.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Faxl8-000481-Vc
	for grub-devel@gnu.org; Tue, 02 May 2006 12:29:59 -0400
Received: from webmail.corest.com (lan-53-196.CORESECURITY.COM [200.61.53.196])
	by sin.core-sdi.com (mail system) with ESMTP id A7EFF1A6B08
	for <grub-devel@gnu.org>; Tue,  2 May 2006 16:29:44 +0000 (GMT)
Message-ID: <4457893F.3030703@corest.com>
Date: Tue, 02 May 2006 13:30:55 -0300
From: Gerardo Richarte <gera@corest.com>
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Subject: VbE and eltorito questions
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
X-List-Received-Date: Tue, 02 May 2006 16:29:51 -0000

Hi, I'm in the process of porting some old "OS" I made to take advantage
of GRUB's features.
There are 2 things I currently need, for which I have partial solutions.
But your master advice would be really wellcome!

I need to load a big module (20Megs). This is no problem for GRUB, I can
do it currently, but to test everything I'm using vmware and (now) an
ISO image with eltorito (using stage2_eltorito from ubuntu's GRUB 0.95).
I can also do it with and 0.97 I compiled.

I also need to set the video mode before jumping to my kernel. Here's
where the main problem comes in. I know I could do it if the multiboot
part for this was finished in grub, and I'm willing to implement this
support for grub (at least some partial support). This shouldn't be
complicated after all the code GRUB already has for VBE support (both in
Legacy and grub2).

Now, I have two different problems:

I can use vbeprobe and testvbe from ubuntu's 0.95. However, if I compile
my own grub (either 0.95 with ubuntu's patches or stock 0.97) vbe
doesn't really work. I get an empty list of available modes with
vbeprobe, and an error message saying that 0xffffff00 is not a valid
video mode. I don't know what's causing this.

Ignoring this fact, I hacked a new command: setvbe that does what
testvbe does, but doesn't exit the video mode nor waits a keypress. This
is my first attempt at coding multiboot support for video mode selection.

I also tried using GRUB2 for this, and found that I can set the video
mode using "terminal vesafb" after doing "set vbe_mode=0x141" for
example. This will change the video mode, and then continue with GRUB,
letting me boot my "OS" without switching back to the original video
mode (exactly what I need). However, I didn't find how to make an ISO
image with GRUB2 (allowing me to load a 20MB module, which evidently
doesn't feet in a floppy image :-)

    I have a few questions, any would solve my problem, but some will
not let me implement video mode selection for multiboot.

    How do I do an ISO image with GRUB2? (a la stage2_eltorito)?
    How do I compile GRUB Legacy with vbe support? (any configuration
trick?)
    How do I debug GRUB Legacy so I can find what the problem with vbe is?

    Do you think it's worth implementing the multiboot video mode
selection for GRUB?

    thanks a lot
    gera

PS: I read most GRUB's code looking for multiboot video mode selection
code, but I couldn't find it. If it's there, please tell me how to use it!
PS: When I say multiboot video mode selection I mean what's specified in
http://www.gnu.org/software/grub/manual/multiboot/multiboot.html#Header%20graphics%20fields



