Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFU3V-0000ME-IU
	for mharc-grub-devel@gnu.org; Sun, 06 Jul 2008 09:13:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFU3T-0000Lo-IS
	for grub-devel@gnu.org; Sun, 06 Jul 2008 09:13:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFU3R-0000Lb-CH
	for grub-devel@gnu.org; Sun, 06 Jul 2008 09:13:26 -0400
Received: from [199.232.76.173] (port=49261 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFU3R-0000LY-5Y
	for grub-devel@gnu.org; Sun, 06 Jul 2008 09:13:25 -0400
Received: from moutng.kundenserver.de ([212.227.126.179]:54709)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KFU3R-00070G-1I
	for grub-devel@gnu.org; Sun, 06 Jul 2008 09:13:25 -0400
Received: from fz (e180040031.adsl.alicedsl.de [85.180.40.31])
	by mrelayeu.kundenserver.de (node=mrelayeu7) with ESMTP (Nemesis)
	id 0ML2xA-1KFU3F01DD-0006Jo; Sun, 06 Jul 2008 15:13:13 +0200
Message-ID: <A270F6C674464E2AA71750A269F4330C@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com><093372862DBE4609B5E55A4C604737C8@fz><1215264343.26019.156.camel@localhost><262BB7DC1FC147F1B3D090FC721CCB00@fz><1215281387.26019.165.camel@localhost>
	<ca0f59980807052151k2d7612ffg7176ed5da1b7003e@mail.gmail.com>
Date: Sun, 6 Jul 2008 15:12:51 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX1/LJSyMnyZgrEm1QsVbJv+tuzK7prSby33DDXI
	86cKsLCagHOyE6miXLlojZs2+b0VBpDDkGFTCMEXTYDKUeh4dH
	Iuxc68hSGtaTKMfY0Id7BdmaslF7BpR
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
X-List-Received-Date: Sun, 06 Jul 2008 13:13:28 -0000

From: "Bean" <bean123ch@gmail.com>
Sent: Sunday, July 06, 2008 6:51 AM
To: "The development of GRUB 2" <grub-devel@gnu.org>
Subject: Re: [PATCH] ext4 extent support

> I found the description of flex_bg:
>
> This feature relaxes check restrictions on where each block groups meta 
> data is
> located within the storage media. This allows for the allocation of 
> bitmaps or
> inode tables outside the block group boundaries in cases where bad blocks 
> forces
> us to look for new blocks which the owning block group can not satisfy. 
> This
> will also allow for new meta-data allocation schemes to improve 
> performance and
> scalability.
>
> The reallocation only occurs when bad blocks force us to use another
> block group, which is quite rare. So we should silently ignore this
> flag.
>

Hm, I just saw that there's a next branch in Tytso's ext4 git tree [1]
I always looked at the normal HEAD tree or whatever it's called on git, I 
don't know much about git slang :)
There in Documentation/filesystems/ext4.txt it says:

* ability to pack bitmaps and inode tables into larger virtual groups via 
the flex_bg feature
* Inode allocation using large virtual block groups via flex_bg

mke2fs man page [2] says:

Allow bitmaps and inode tables for a block group to be placed anywhere
on the storage media (use with -G option to group meta-data in order
to create a large virtual block group).

But because I don't know what that exactly means I'm not sure if GRUB code 
needs to be a bit changed for it or not :)

[1] 
http://git.kernel.org/?p=linux/kernel/git/tytso/ext4.git;a=tree;h=next;hb=next
[2] 
http://git.kernel.org/?p=fs/ext2/e2fsprogs.git;a=blob;f=misc/mke2fs.8.in;hb=HEAD 



