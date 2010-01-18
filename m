Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NWmmc-0005sS-0H
	for mharc-grub-devel@gnu.org; Mon, 18 Jan 2010 03:16:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NWmmV-0005rF-OV
	for grub-devel@gnu.org; Mon, 18 Jan 2010 03:16:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NWmmP-0005pU-SB
	for grub-devel@gnu.org; Mon, 18 Jan 2010 03:16:13 -0500
Received: from [199.232.76.173] (port=37922 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NWmmO-0005pA-GZ
	for grub-devel@gnu.org; Mon, 18 Jan 2010 03:16:08 -0500
Received: from mx20.gnu.org ([199.232.41.8]:43615)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <fzielcke@z-51.de>) id 1NWmmN-0005sy-Jz
	for grub-devel@gnu.org; Mon, 18 Jan 2010 03:16:07 -0500
Received: from moutng.kundenserver.de ([212.227.126.187])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NWmmK-0006hd-QD
	for grub-devel@gnu.org; Mon, 18 Jan 2010 03:16:05 -0500
Received: from [85.180.19.61] (e180019061.adsl.alicedsl.de [85.180.19.61])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MPKwG-1NSMvx20LA-004PVl; Mon, 18 Jan 2010 09:16:02 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100118001016.GA12122@pina.cat>
References: <20100118001016.GA12122@pina.cat>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 18 Jan 2010 09:15:59 +0100
Message-ID: <1263802559.2728.9.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/arCza7v0BjkeXR8S11fUQE5KUntOuq/Q8+Yt
	ykOUj3a85Z6riu1sTgygcpgolB1bKCRIzcmIfX8NT232bVVKnb
	2TyqsdZMj3p9muQsmKL1g==
X-detected-operating-system: by mx20.gnu.org: Genre and OS details not
	recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: keyboard layout patches
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Jan 2010 08:16:16 -0000

Am Montag, den 18.01.2010, 00:10 +0000 schrieb Carles Pina i Estany:
> Hello,
> 
> I've done a first version of keyboard_layout. Find a patch attached, or
> check the branch:
> bzr.savannah.gnu.org/srv/bzr/grub/people/cpina/keyboard_layouts

Nice work, though I haven't yet looked at the patch itself.

> 
> How could grub-mkinstall (00_header.in) know the current keyboard in the
> system? I wold tweak 00_header.in to generate the keymap file and setup
> it.

I think that's completely distribution specific and maybe even can
depend on the window manager/desktop enviromnent you use (if you use
one).
So I suggest to just use a variable in /etc/default/grub for that.


-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



