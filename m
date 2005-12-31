Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EsVjq-0008Jp-Q4
	for mharc-grub-devel@gnu.org; Fri, 30 Dec 2005 20:40:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EsVjp-0008JS-BG
	for grub-devel@gnu.org; Fri, 30 Dec 2005 20:40:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EsVjn-0008JG-NT
	for grub-devel@gnu.org; Fri, 30 Dec 2005 20:40:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EsVjn-0008JD-KJ
	for grub-devel@gnu.org; Fri, 30 Dec 2005 20:40:51 -0500
Received: from [81.228.11.98] (helo=pne-smtpout1-sn1.fre.skanova.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EsVkP-000667-On
	for grub-devel@gnu.org; Fri, 30 Dec 2005 20:41:29 -0500
Received: from [80.222.173.234] (80.222.173.234) by
	pne-smtpout1-sn1.fre.skanova.net (7.2.069.1)
	id 43B539020001B043 for grub-devel@gnu.org;
	Sat, 31 Dec 2005 02:39:19 +0100
Message-ID: <43B5E16A.8090505@nic.fi>
Date: Sat, 31 Dec 2005 03:39:54 +0200
From: =?UTF-8?B?VmVzYSBKw6TDpHNrZWzDpGluZW4=?= <chaac@nic.fi>
User-Agent: Thunderbird 1.5 (Windows/20051201)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.93.2.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: Quoted-Printable
Subject: Update on video subsystem draft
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
X-List-Received-Date: Sat, 31 Dec 2005 01:40:53 -0000

I have made some updates to wiki . Changed some parameters from
grub_[u]int32_t to standard C types ([unsigned] int). Added functions
used to manage and use render targets.

Here is the URL there:
http://grub.enbug.org/VideoSubsystem

I also decided to release sneak peak of current version for those
wanting to see what there is currently.

WARNING! This sneak peak is not usable and is only released in order to
get feedback of its functionality. It is not optimized in any way at the
moment and contains debug code that will slow it down and render
unnecessary debug pixels. Also note that code is not synched lately with
CVS so other parts is not up to date.

There is currently some issues with videoterm, screen is only rendered
when terminal refresh is called. Actually I would like to get more
information what each terminal function is supposed to do and how they
should be used. At the moment you have to blindly write commands at this
point as command line is not refreshed all the time :).

I would like to have some feedback on following areas:
- Is there all needed video API's present? If not give a description
what functionality is required and let's see where that should be
implemented.
- You are of course free to provide optimization ideas. At this point I
have only considered dirty regions.
- What would be a good way to debug code like this :)... I have VMware
running here and could use one of it's devices to get debug messages but
at the moment there is no code to support this.
- Other issues?

Here is the URL for sneak peak:
http://jumi.lut.fi/~vjaaskel/grub2/grub2-video-20051231.tar.gz

Quick guide:
# mkdir grubtmp
# cd grubtmp
tar -xzvf grub2-video-20051231.tar.gz
# Please study makegrub script if it needs some changes for your system.
cd grub2.video
./configure
make
../makegrub

Thanks,
Vesa J=C3=A4=C3=A4skel=C3=A4inen


