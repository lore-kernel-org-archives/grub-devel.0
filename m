Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KH3jQ-0002bo-Jq
	for mharc-grub-devel@gnu.org; Thu, 10 Jul 2008 17:31:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KH3jM-0002YV-PK
	for grub-devel@gnu.org; Thu, 10 Jul 2008 17:31:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KH3jK-0002Wj-K7
	for grub-devel@gnu.org; Thu, 10 Jul 2008 17:31:12 -0400
Received: from [199.232.76.173] (port=50059 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KH3jK-0002Wb-Al
	for grub-devel@gnu.org; Thu, 10 Jul 2008 17:31:10 -0400
Received: from moutng.kundenserver.de ([212.227.126.174]:57083)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KH3jJ-0002nu-OB
	for grub-devel@gnu.org; Thu, 10 Jul 2008 17:31:10 -0400
Received: from fz (e180034040.adsl.alicedsl.de [85.180.34.40])
	by mrelayeu.kundenserver.de (node=mrelayeu4) with ESMTP (Nemesis)
	id 0ML21M-1KH3j73IbC-0006PY; Thu, 10 Jul 2008 23:30:58 +0200
Message-ID: <D3847051B34641FA9E3E67FBBDEF6C01@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com>
Date: Thu, 10 Jul 2008 23:30:48 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX1/IpMqKyOQhA8ADZ8pZ1DyrXrK4OMNJcC3KPRJ
	7qsC3tiyqEPgEvS1vy4A6EU11LjuOwAVM7a3K5ismSa60BtqA/
	XTU9bxjW6tT9kfPib6N6E9cxsr1zKqw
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
X-List-Received-Date: Thu, 10 Jul 2008 21:31:13 -0000

From: "Bean" <bean123ch@gmail.com>
Sent: Friday, July 04, 2008 7:59 PM
To: "The development of GRUB 2" <grub-devel@gnu.org>
Subject: [PATCH] ext4 extent support

> Hi,
>
> This patch add support for extents in ext4.
>
> -- 
> Bean
>

Any news? Will it be committed soon?
Just saw that there's a commit on e2fsprogs 1.41 wich enables uninit_bg 
enables for ext4 by default.
It would be very nice if grub would support that, too :)

huge_file,dir_nlink,extra_isize are enabled now, too but these are ROCOMPAT 
features so no need to worry

Tytso wants to get e2fsprogs 1.41 into lenny [1]
Woudn' be that bad if grub would support ext4 on lenny

[1] http://lists.debian.org/debian-release/2008/07/msg00120.html 



