Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mq9RL-0004vc-Br
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2009 13:46:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mq9RH-0004uf-US
	for grub-devel@gnu.org; Tue, 22 Sep 2009 13:46:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mq9RD-0004tj-EL
	for grub-devel@gnu.org; Tue, 22 Sep 2009 13:46:07 -0400
Received: from [199.232.76.173] (port=48102 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mq9RD-0004tc-9p
	for grub-devel@gnu.org; Tue, 22 Sep 2009 13:46:03 -0400
Received: from moutng.kundenserver.de ([212.227.17.10]:56084)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Mq9RC-0000xI-La
	for grub-devel@gnu.org; Tue, 22 Sep 2009 13:46:03 -0400
Received: from [85.180.51.189] (e180051189.adsl.alicedsl.de [85.180.51.189])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0MKt2u-1Mq9RA1BYn-000Fo0; Tue, 22 Sep 2009 19:46:00 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4AB90A90.7000703@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<4AB689CA.3030404@gmail.com>	<4AB7C750.3050200@zbh.uni-hamburg.de>
	<4AB7ECDD.8030007@zbh.uni-hamburg.de>
	<a5d587fb0909220701x20395bd9k2917cbc9b9a43a5c@mail.gmail.com>
	<4AB8E0DE.4040908@zbh.uni-hamburg.de>
	<a5d587fb0909220741x17843680p11ddcab190ca4e64@mail.gmail.com>
	<4AB8EA28.5010209@zbh.uni-hamburg.de>
	<a5d587fb0909220829g6ba446d7p20f8dd67291d4467@mail.gmail.com>
	<4AB90A90.7000703@zbh.uni-hamburg.de>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 22 Sep 2009 19:42:55 +0200
Message-Id: <1253641375.2840.32.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.92 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18213OaayEP9xi5W609lu+06aCAFbJF5/wW1+V
	jImQhUHJzJkkiajiIpARgVlTs50bV9qx0p1HLRleW8+kjyh048
	AUzDJmRHtZ8sZRUGYR6KenkIAHhwTJi
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Grub2 and Efi (MacBook 5,1)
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
X-List-Received-Date: Tue, 22 Sep 2009 17:46:08 -0000

Am Dienstag, den 22.09.2009, 19:34 +0200 schrieb Stefan Bienert:
> Michal Suchanek wrote:
> > 
> > Unfortunately. grub refuses to pass on vga=ask for me.

vga=ask only works with the old linux loader, linux16.
But that isn't avaible in EFI because in EFI you can't load the kernel
with its 16 bit entry point.


> > I am not sure what vbios is supposed to do for you. There is also the
> > question when the graphics card is switched to vga. Normally the
> > kernel expects the card to be in vga state so it should be probably
> > done by grub.
> 
> OK...so, do we have any more dense tips, here? Sounds like the two of us
> are somehow lost ;-) I tried playing around with video=... without any
> success. Where can I find some docu on grub2 video and vga options?
> 

you're searching in the wrong place. video and vga are options for the
Linux kernel.
Though vga= is parsed by grub, because the kernel excepts it's value in
a different format then in the standard commandline.
Note that `set gfxpayload=1024x768x16' (or whatever resolution/depth you
want) is now the prefered way with the new Linux loader.

-- 
Felix Zielcke
Proud Debian Maintainer



