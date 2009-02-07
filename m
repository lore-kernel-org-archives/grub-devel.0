Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LVsum-0005Au-Bw
	for mharc-grub-devel@gnu.org; Sat, 07 Feb 2009 14:32:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LVsuk-0005AR-Et
	for grub-devel@gnu.org; Sat, 07 Feb 2009 14:32:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LVsuj-0005A8-Gt
	for grub-devel@gnu.org; Sat, 07 Feb 2009 14:32:29 -0500
Received: from [199.232.76.173] (port=38062 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LVsuj-0005A5-Cw
	for grub-devel@gnu.org; Sat, 07 Feb 2009 14:32:29 -0500
Received: from moutng.kundenserver.de ([212.227.17.10]:61521)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LVsui-0004XA-TL
	for grub-devel@gnu.org; Sat, 07 Feb 2009 14:32:29 -0500
Received: from [85.180.62.134] (e180062134.adsl.alicedsl.de [85.180.62.134])
	by mrelayeu.kundenserver.de (node=mrelayeu3) with ESMTP (Nemesis)
	id 0MKxQS-1LVsui0LCd-00069m; Sat, 07 Feb 2009 20:32:28 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1233935204.3420.3.camel@fz.local>
References: <1233866360.3426.31.camel@fz.local>  <498BD389.60902@gmail.com>
	<1233935204.3420.3.camel@fz.local>
Content-Type: text/plain
Date: Sat, 07 Feb 2009 20:32:32 +0100
Message-Id: <1234035152.3506.7.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19qzCjRghYMYCPv0XdV/qkor+Jt+NiB7bYVibG
	atdNfYmHARoSdA94mROFGb1CiZ2YGn7cUMzFzfW5Olrr3Awu7M
	9Rrnk4UqXkeGz4tAcENgQIfiW/Fb+dE
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] try to avoid false positives on FAT filesystem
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
X-List-Received-Date: Sat, 07 Feb 2009 19:32:30 -0000

Am Freitag, den 06.02.2009, 16:46 +0100 schrieb Felix Zielcke:

> But yes the best would be to probe for FAT at last but I don't know how
> to change the order, in fs.lst FAT is listed after ext2 but it seems
> that FAT is checked before ext2.

Ok for grub-probe and probable grub-emu it seems to easy.
The order of the source files decides this.
So if nobody objects I'd like to move fs/fat.c before fs/ext2.c so it
gets checked last.
This would fix the bug for at least the people who get fat.mod instead
of ext2.mod inside of core.img because there /boot filesystem is
screwed.

-- 
Felix Zielcke



