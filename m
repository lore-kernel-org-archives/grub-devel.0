Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFBMb-0005NX-Ic
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 13:15:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFBMZ-0005KT-Qi
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:15:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFBMX-0005GD-V5
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:15:55 -0400
Received: from [199.232.76.173] (port=57623 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFBMX-0005G0-Q4
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:15:53 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:52080)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KFBMX-0000Xn-FS
	for grub-devel@gnu.org; Sat, 05 Jul 2008 13:15:53 -0400
Received: from fz (e180017065.adsl.alicedsl.de [85.180.17.65])
	by mrelayeu.kundenserver.de (node=mrelayeu7) with ESMTP (Nemesis)
	id 0ML2xA-1KFBMW0qmg-0006KE; Sat, 05 Jul 2008 19:15:52 +0200
Message-ID: <262BB7DC1FC147F1B3D090FC721CCB00@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com><093372862DBE4609B5E55A4C604737C8@fz>
	<1215264343.26019.156.camel@localhost>
Date: Sat, 5 Jul 2008 19:15:33 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="utf-8"; reply-type=original
Content-Transfer-Encoding: 8bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX1+1vx0ZScwSUJUzyx1wkXIBtmHyWPoSsETTozP
	6lsaPpYFhYr/vxob5Sacu6AFv7zBkGzhBYf3EAdr3JkMHQlIBk
	gFQ3XlZSE+BhaXsK4ZkSw9m1fdotFUt
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] ext4 extent support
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
X-List-Received-Date: Sat, 05 Jul 2008 17:15:56 -0000

From: "JavierMartín" <lordhabbit@gmail.com>
Sent: Saturday, July 05, 2008 3:25 PM
To: "The development of GRUB 2" <grub-devel@gnu.org>
Subject: Re: [PATCH] ext4 extent support

>I think flex_bg support is unimplemented right now (at least I didn't
>see it anywhere), but it "worked" because it's not being used? Just a
>guess

I just checked.
Kernel 2.6.26-rc8 has a bit code with flex_bg
e2fsprogs 1.41WIP from Debian experimantel has a bit more code with flex 
(not much with flex_bg more flexbg or just _flex)
But I don't know much C so I don't understand the code :)
Anyway I think the most important ext4 support are extents, because you can 
enable them by just remounting to ext4 as long as you don't use noextents 
mount option
flex_bg can only be enabled by mkfs.ext4(dev) not afterwards with tune2fs 
but it's default enabled in mke2fs.conf for ext4(dev)
uninit_bg isn't enabled by default and can be enabled afterwards with 
tune2fs but resize2fs isn't currently working with it 



