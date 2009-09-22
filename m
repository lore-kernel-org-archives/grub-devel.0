Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mq6Ys-0002kr-9K
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2009 10:41:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mq6Yp-0002g7-N8
	for grub-devel@gnu.org; Tue, 22 Sep 2009 10:41:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mq6Yo-0002ew-U5
	for grub-devel@gnu.org; Tue, 22 Sep 2009 10:41:43 -0400
Received: from [199.232.76.173] (port=49095 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mq6Yo-0002ea-GP
	for grub-devel@gnu.org; Tue, 22 Sep 2009 10:41:42 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:56263)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mq6Yn-0000jj-Vu
	for grub-devel@gnu.org; Tue, 22 Sep 2009 10:41:42 -0400
Received: by fg-out-1718.google.com with SMTP id e21so1061438fga.12
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 07:41:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=dQvqKP1bp6wQ5CQosTqD02rPx6nIIgZnQrF5cXYp70Q=;
	b=LloX6dbqr+er4FOfv1ISd5KJSCs1Wzf97Fgyu6Vp/3xCErCoLmOk76Qkfc0V2FEAlH
	yBof3nzVPz9jdzAIaRtrPmCSF/m7qgxKrKDWSYVRconGUBRK/OAXmghcxIGNyaA1Jah7
	SJu3lY5cDNCVfEBGjwPHIZWvKGYg4heqwRSwQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=JKFQwPmWm+EuVdZGJoOuvNck/2K1QnxyYeh70VvYUQEvA2r3ieZ1IlSIZUdY0EJJwd
	mAtROE0woDvbUBdXNOOA+iQoYZNQ6YfCIPCkoCN6mndWhhpXZwirUY9JdW5iA3uHRpj/
	ARAqd/TWzOGE6XQDbAT1MTBIeCH/2qdwo+HEU=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.18.34 with SMTP id 34mr808942fgr.2.1253630500593; Tue, 22 
	Sep 2009 07:41:40 -0700 (PDT)
In-Reply-To: <4AB8E0DE.4040908@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de> <4AB689CA.3030404@gmail.com>
	<4AB7C750.3050200@zbh.uni-hamburg.de>
	<4AB7ECDD.8030007@zbh.uni-hamburg.de>
	<a5d587fb0909220701x20395bd9k2917cbc9b9a43a5c@mail.gmail.com>
	<4AB8E0DE.4040908@zbh.uni-hamburg.de>
Date: Tue, 22 Sep 2009 16:41:40 +0200
X-Google-Sender-Auth: 02f700940832abe8
Message-ID: <a5d587fb0909220741x17843680p11ddcab190ca4e64@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Tue, 22 Sep 2009 14:41:44 -0000

2009/9/22 Stefan Bienert <bienert@zbh.uni-hamburg.de>:
>>>> This is my grub-mkimage line:
>>>> grub-mkimage -o grub.efi part_gpt hfsplus fat ext2 normal chain boot
>>>> configfile part_apple appleldr
>>>>
>>>> Next I try to include all modules.
>>>>
>>>> greetings,
>>>>
>>>> Stefan
>>> OK, now I've included ALL modules BUT kernel in yesterdays SVN version
>>> and I'm at the same state as with 1.96: Menu appears, items can be
>>> choosed but the system hangs after giving some, what I guess is, video data.
>>>
>>>
>>
>> Why noefi?
>>
>> Doesn't this cause problems?
>
> There is no module noefi.mod in my lib/grub2/x86_64.
>

No, I mean this noefi:

>>  timeout=10
>>
>> menuentry "Gentoo Linux 3 NOAGB NOEFI" {
>>     root=(hd1,3)
>>     loadbios /boot/vbios.bin /boot/int10.bin
>>     linux /boot/kernel-2.6.27-gentoo-r8-n root=/dev/sda4 video=efifb
>> agp=off noefi
>> }
>>
>> menuentry "MacOSX" {
>>  root=(hd1,2)
>>  chainloader /usr/standalone/i386/boot.efi
>> }

I would just boot with video=efifb, no bioses, and no X.

For me X sort of works with agp and no bios but I guess this is quite
dependent on the graphics type.

Thanks

Michal


