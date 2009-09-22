Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mq9mE-0002WZ-RC
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2009 14:07:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mq9mD-0002Ui-LM
	for grub-devel@gnu.org; Tue, 22 Sep 2009 14:07:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mq9m9-0002ND-N4
	for grub-devel@gnu.org; Tue, 22 Sep 2009 14:07:45 -0400
Received: from [199.232.76.173] (port=57761 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mq9m9-0002MW-EU
	for grub-devel@gnu.org; Tue, 22 Sep 2009 14:07:41 -0400
Received: from moutng.kundenserver.de ([212.227.17.9]:60367)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Mq9m8-0004jq-P1
	for grub-devel@gnu.org; Tue, 22 Sep 2009 14:07:41 -0400
Received: from [85.180.51.189] (e180051189.adsl.alicedsl.de [85.180.51.189])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0MKt2u-1Mq9m72acp-000Gzu; Tue, 22 Sep 2009 20:07:39 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4AB90F3F.7020904@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<4AB689CA.3030404@gmail.com>	<4AB7C750.3050200@zbh.uni-hamburg.de>
	<4AB7ECDD.8030007@zbh.uni-hamburg.de>
	<a5d587fb0909220701x20395bd9k2917cbc9b9a43a5c@mail.gmail.com>
	<4AB8E0DE.4040908@zbh.uni-hamburg.de>
	<a5d587fb0909220741x17843680p11ddcab190ca4e64@mail.gmail.com>
	<4AB8EA28.5010209@zbh.uni-hamburg.de>
	<a5d587fb0909220829g6ba446d7p20f8dd67291d4467@mail.gmail.com>
	<4AB90A90.7000703@zbh.uni-hamburg.de>
	<1253641375.2840.32.camel@fz.local>
	<4AB90F3F.7020904@zbh.uni-hamburg.de>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 22 Sep 2009 20:07:38 +0200
Message-Id: <1253642858.22288.6.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.92 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/FBXxv6jizXOjZ0TuOufG0UAeyW9u3hxvQpFd
	Rw3t2RKx27bMsRutJFxaX9NcM0M/RCad+BPb9GAWCqLiwgr1Qs
	s1pSiXahHr6/+H41CSsPwWtA3FEVM0w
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
X-List-Received-Date: Tue, 22 Sep 2009 18:07:46 -0000

Am Dienstag, den 22.09.2009, 19:54 +0200 schrieb Stefan Bienert:
> Felix Zielcke wrote:
> > Am Dienstag, den 22.09.2009, 19:34 +0200 schrieb Stefan Bienert:
> >> Michal Suchanek wrote:
> >>> Unfortunately. grub refuses to pass on vga=ask for me.
> > 
> > vga=ask only works with the old linux loader, linux16.
> > But that isn't avaible in EFI because in EFI you can't load the kernel
> > with its 16 bit entry point.
> > 
> > 
> >>> I am not sure what vbios is supposed to do for you. There is also the
> >>> question when the graphics card is switched to vga. Normally the
> >>> kernel expects the card to be in vga state so it should be probably
> >>> done by grub.
> >> OK...so, do we have any more dense tips, here? Sounds like the two of us
> >> are somehow lost ;-) I tried playing around with video=... without any
> >> success. Where can I find some docu on grub2 video and vga options?
> >>
> 
> > you're searching in the wrong place. video and vga are options for the
> > Linux kernel.
> > Though vga= is parsed by grub, because the kernel excepts it's value in
> > a different format then in the standard commandline.
> > Note that `set gfxpayload=1024x768x16' (or whatever resolution/depth you
> > want) is now the prefered way with the new Linux loader.
> 
> AHA! Well, confusion rises ...
> 
> So, my grub-legacy configuration uses none of video or vga options...is
> there a way to test if efifb is working with my kernel, anyway? I think
> a hint where to search should be enough.
> 
> Just to get this right: If I use any framebuffer beside efifb, I need to
> load a video bios?

I don't have any EFI system myself and thus never used it, so I can't
help wit that.
> And last, but not least: What does "Linux loader" mean?
> 

The linux or linux16 commands in GRUB 2.


-- 
Felix Zielcke
Proud Debian Maintainer



