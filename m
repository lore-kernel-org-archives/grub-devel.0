Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHEAN-00071c-5t
	for mharc-grub-devel@gnu.org; Fri, 11 Jul 2008 04:39:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHEAK-0006zi-JI
	for grub-devel@gnu.org; Fri, 11 Jul 2008 04:39:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHEAI-0006yH-L5
	for grub-devel@gnu.org; Fri, 11 Jul 2008 04:39:43 -0400
Received: from [199.232.76.173] (port=57030 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHEAI-0006y4-6q
	for grub-devel@gnu.org; Fri, 11 Jul 2008 04:39:42 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:49611)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KHEAH-0004m3-Lb
	for grub-devel@gnu.org; Fri, 11 Jul 2008 04:39:42 -0400
Received: from fz (e180050190.adsl.alicedsl.de [85.180.50.190])
	by mrelayeu.kundenserver.de (node=mrelayeu0) with ESMTP (Nemesis)
	id 0MKwh2-1KHEAG2wjC-0000xC; Fri, 11 Jul 2008 10:39:40 +0200
Message-ID: <2A763A121BC1406BB029D5488C4E5A10@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com><D3847051B34641FA9E3E67FBBDEF6C01@fz><ca0f59980807110025m3ad93c8at706dcde24131dd97@mail.gmail.com><AE1B09919A134F0E9D76869E67654202@fz>
	<ca0f59980807110117ycd1b586s5ed66d60e7e46e9f@mail.gmail.com>
Date: Fri, 11 Jul 2008 10:39:33 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX1+Yl02DqJHauvOEry4qhbIeD9tOBOpMmVq9A5k
	YrQm5iPGzu66oJx6z05QTB9/XCsO+CrwyHKJPvr/9zrDwQVGRL
	zdEbgAOIWkaKNloNkOMhvO32L49A7JS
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
X-List-Received-Date: Fri, 11 Jul 2008 08:39:44 -0000

From: "Bean" <bean123ch@gmail.com>
Sent: Friday, July 11, 2008 10:17 AM
To: "The development of GRUB 2" <grub-devel@gnu.org>
Subject: Re: [PATCH] ext4 extent support

> Hi,
>
> Is the image empty ? Perhaps you can add a few files to it. Also, you
> can use grub-fstest to check if grub can access it, For example:
>

Urm, yeah sorry, didn't think that it could be more helpful with files on it
I copied now my /boot to it
Seems like 1,9 MB is too big for the mailing list, message returned
So i just uploaded to rapidshare

http://rapidshare.com/files/128833892/ext4.img.bz2.html

But if you like i'll send it to you offlist

> grub-fstest ext4.img ls /
> grub-fstest ext4.img ls /boot
> grub-fstest ext4.img hex /boot/grub.cfg

just with ext4.img it didn't worked, it complained about not using an
absolute path

# grub2/grub-fstest /root/ext4.img ls /
lost+found/ grub/ System.map-2.6.26-rc9 config-2.6.26-rc9 vmlinuz-2.6.26-rc9
# grub2/grub-fstest /root/ext4.img ls /grub/
_linux.mod amiga.mod ascii.pff biosdisk.mod bitmap.mod cdboot.img [...]
vbeinfo.mod video.mod
# grub2/grub-fstest /root/ext4.img hex /grub/grub.cfg
00000000  23 0a 23 20 44 4f 20 4e  4f 54 20 45 44 49 54 20  |#.# DO NOT EDIT
|
00000010  54 48 49 53 20 46 49 4c  45 0a 23 0a 23 20 49 74  |THIS FILE.#.#
It|
00000020  20 69 73 20 61 75 74 6f  6d 61 74 69 63 61 6c 6c  | is
automaticall|
[...]
00000470  44 20 2f 65 74 63 2f 67  72 75 62 2e 64 2f 33 30  |D
/etc/grub.d/30|
00000480  5f 6f 73 2d 70 72 6f 62  65 72 20 23 23 23 0a     |_os-prober
###.|
# grub2/grub-fstest /root/ext4.img hex /vmlinuz-2.6.26-rc9
grub-fstest: error: read error at offset 0.
# grub2/grub-fstest /root/ext4.img ls /vmlinuz-2.6.26-rc9
vmlinuz-2.6.26-rc9 



