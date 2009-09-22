Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mq9G0-0005qs-JX
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2009 13:34:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mq9Fx-0005oa-Ex
	for grub-devel@gnu.org; Tue, 22 Sep 2009 13:34:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mq9Fs-0005m2-SJ
	for grub-devel@gnu.org; Tue, 22 Sep 2009 13:34:24 -0400
Received: from [199.232.76.173] (port=49497 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mq9Fs-0005lz-M8
	for grub-devel@gnu.org; Tue, 22 Sep 2009 13:34:20 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:64846)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1Mq9Fq-0007Er-79
	for grub-devel@gnu.org; Tue, 22 Sep 2009 13:34:19 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n8MHYGJ4066816
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 19:34:16 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 24AC8164D70
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 19:34:16 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 13666-04 for <grub-devel@gnu.org>;
	Tue, 22 Sep 2009 19:34:11 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 95AE2164D1F
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 19:34:11 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id 9F3C71C0C25
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 19:34:10 +0200 (CEST)
Message-ID: <4AB90A90.7000703@zbh.uni-hamburg.de>
Date: Tue, 22 Sep 2009 19:34:08 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090912)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<4AB689CA.3030404@gmail.com>	<4AB7C750.3050200@zbh.uni-hamburg.de>	<4AB7ECDD.8030007@zbh.uni-hamburg.de>	<a5d587fb0909220701x20395bd9k2917cbc9b9a43a5c@mail.gmail.com>	<4AB8E0DE.4040908@zbh.uni-hamburg.de>	<a5d587fb0909220741x17843680p11ddcab190ca4e64@mail.gmail.com>	<4AB8EA28.5010209@zbh.uni-hamburg.de>
	<a5d587fb0909220829g6ba446d7p20f8dd67291d4467@mail.gmail.com>
In-Reply-To: <a5d587fb0909220829g6ba446d7p20f8dd67291d4467@mail.gmail.com>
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
X-List-Received-Date: Tue, 22 Sep 2009 17:34:26 -0000

Michal Suchanek wrote:
> 2009/9/22 Stefan Bienert <bienert@zbh.uni-hamburg.de>:
>>>>>  timeout=10
>>>>>
>>>>> menuentry "Gentoo Linux 3 NOAGB NOEFI" {
>>>>>     root=(hd1,3)
>>>>>     loadbios /boot/vbios.bin /boot/int10.bin
>>>>>     linux /boot/kernel-2.6.27-gentoo-r8-n root=/dev/sda4 video=efifb
>>>>> agp=off noefi
>>>>> }
>>>>>
>>>>> menuentry "MacOSX" {
>>>>>  root=(hd1,2)
>>>>>  chainloader /usr/standalone/i386/boot.efi
>>>>> }
>>> I would just boot with video=efifb, no bioses, and no X.
>>>
>>> For me X sort of works with agp and no bios but I guess this is quite
>>> dependent on the graphics type.
>>>
>>> Thanks
>>>
>>> Michal
>> I tried changing my menu entries vie 'e' in the menu. Nothing works,
>> only with video=efifb, without noefi and all other sorts of
>> combinations. Could it be that I need some different video=...?
>> The last line of my boot-attempts is always something like "Video line
>> length".
> 
> Not likely, the only video that reasonably works without a bios is efifb.
> 
> On the other hand, if you boot with a video bios and with noefi you
> might get away with something like vga=normal, vga=ask  or
> video=vesafb or something like video=vga16fb.
> 
> Unfortunately. grub refuses to pass on vga=ask for me.
> 
> I am not sure what vbios is supposed to do for you. There is also the
> question when the graphics card is switched to vga. Normally the
> kernel expects the card to be in vga state so it should be probably
> done by grub.

OK...so, do we have any more dense tips, here? Sounds like the two of us
are somehow lost ;-) I tried playing around with video=... without any
success. Where can I find some docu on grub2 video and vga options?

greetings,

Stefan


