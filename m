Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mq9ZI-0007tG-BG
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2009 13:54:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mq9ZG-0007s8-W1
	for grub-devel@gnu.org; Tue, 22 Sep 2009 13:54:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mq9ZC-0007ol-FO
	for grub-devel@gnu.org; Tue, 22 Sep 2009 13:54:22 -0400
Received: from [199.232.76.173] (port=43251 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mq9ZC-0007oV-1J
	for grub-devel@gnu.org; Tue, 22 Sep 2009 13:54:18 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:65309)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1Mq9ZB-0002IU-7Y
	for grub-devel@gnu.org; Tue, 22 Sep 2009 13:54:17 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n8MHsCqh049716
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 19:54:13 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id BE263164D70
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 19:54:12 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 13848-07 for <grub-devel@gnu.org>;
	Tue, 22 Sep 2009 19:54:08 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 2D5E7164D1F
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 19:54:08 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id AD9EF1C0C25
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 19:54:07 +0200 (CEST)
Message-ID: <4AB90F3F.7020904@zbh.uni-hamburg.de>
Date: Tue, 22 Sep 2009 19:54:07 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090912)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<4AB689CA.3030404@gmail.com>	<4AB7C750.3050200@zbh.uni-hamburg.de>	<4AB7ECDD.8030007@zbh.uni-hamburg.de>	<a5d587fb0909220701x20395bd9k2917cbc9b9a43a5c@mail.gmail.com>	<4AB8E0DE.4040908@zbh.uni-hamburg.de>	<a5d587fb0909220741x17843680p11ddcab190ca4e64@mail.gmail.com>	<4AB8EA28.5010209@zbh.uni-hamburg.de>	<a5d587fb0909220829g6ba446d7p20f8dd67291d4467@mail.gmail.com>	<4AB90A90.7000703@zbh.uni-hamburg.de>
	<1253641375.2840.32.camel@fz.local>
In-Reply-To: <1253641375.2840.32.camel@fz.local>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: AIX 4.3.2 and earlier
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
X-List-Received-Date: Tue, 22 Sep 2009 17:54:23 -0000

Felix Zielcke wrote:
> Am Dienstag, den 22.09.2009, 19:34 +0200 schrieb Stefan Bienert:
>> Michal Suchanek wrote:
>>> Unfortunately. grub refuses to pass on vga=ask for me.
> 
> vga=ask only works with the old linux loader, linux16.
> But that isn't avaible in EFI because in EFI you can't load the kernel
> with its 16 bit entry point.
> 
> 
>>> I am not sure what vbios is supposed to do for you. There is also the
>>> question when the graphics card is switched to vga. Normally the
>>> kernel expects the card to be in vga state so it should be probably
>>> done by grub.
>> OK...so, do we have any more dense tips, here? Sounds like the two of us
>> are somehow lost ;-) I tried playing around with video=... without any
>> success. Where can I find some docu on grub2 video and vga options?
>>

> you're searching in the wrong place. video and vga are options for the
> Linux kernel.
> Though vga= is parsed by grub, because the kernel excepts it's value in
> a different format then in the standard commandline.
> Note that `set gfxpayload=1024x768x16' (or whatever resolution/depth you
> want) is now the prefered way with the new Linux loader.

AHA! Well, confusion rises ...

So, my grub-legacy configuration uses none of video or vga options...is
there a way to test if efifb is working with my kernel, anyway? I think
a hint where to search should be enough.

Just to get this right: If I use any framebuffer beside efifb, I need to
load a video bios?

And last, but not least: What does "Linux loader" mean?

greetings,

Stefan


