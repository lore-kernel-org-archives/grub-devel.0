Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mq765-0001cZ-6d
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2009 11:16:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mq762-0001bz-MX
	for grub-devel@gnu.org; Tue, 22 Sep 2009 11:16:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mq75z-0001b3-1a
	for grub-devel@gnu.org; Tue, 22 Sep 2009 11:16:02 -0400
Received: from [199.232.76.173] (port=54068 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mq75y-0001b0-Li
	for grub-devel@gnu.org; Tue, 22 Sep 2009 11:15:58 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:60673)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1Mq75y-0008DW-7S
	for grub-devel@gnu.org; Tue, 22 Sep 2009 11:15:58 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n8MFFuM1031544
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 17:15:56 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 58C71164D70
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 17:15:56 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 12346-05 for <grub-devel@gnu.org>;
	Tue, 22 Sep 2009 17:15:52 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id DD9E3164D1F
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 17:15:52 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id 6F6F01C0C29
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 17:15:52 +0200 (CEST)
Message-ID: <4AB8EA28.5010209@zbh.uni-hamburg.de>
Date: Tue, 22 Sep 2009 17:15:52 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090912)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<4AB689CA.3030404@gmail.com>	<4AB7C750.3050200@zbh.uni-hamburg.de>	<4AB7ECDD.8030007@zbh.uni-hamburg.de>	<a5d587fb0909220701x20395bd9k2917cbc9b9a43a5c@mail.gmail.com>	<4AB8E0DE.4040908@zbh.uni-hamburg.de>
	<a5d587fb0909220741x17843680p11ddcab190ca4e64@mail.gmail.com>
In-Reply-To: <a5d587fb0909220741x17843680p11ddcab190ca4e64@mail.gmail.com>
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
X-List-Received-Date: Tue, 22 Sep 2009 15:16:03 -0000

>>>  timeout=10
>>>
>>> menuentry "Gentoo Linux 3 NOAGB NOEFI" {
>>>     root=(hd1,3)
>>>     loadbios /boot/vbios.bin /boot/int10.bin
>>>     linux /boot/kernel-2.6.27-gentoo-r8-n root=/dev/sda4 video=efifb
>>> agp=off noefi
>>> }
>>>
>>> menuentry "MacOSX" {
>>>  root=(hd1,2)
>>>  chainloader /usr/standalone/i386/boot.efi
>>> }
> 
> I would just boot with video=efifb, no bioses, and no X.
> 
> For me X sort of works with agp and no bios but I guess this is quite
> dependent on the graphics type.
> 
> Thanks
> 
> Michal

I tried changing my menu entries vie 'e' in the menu. Nothing works,
only with video=efifb, without noefi and all other sorts of
combinations. Could it be that I need some different video=...?
The last line of my boot-attempts is always something like "Video line
length".

greetings,

Stefan


