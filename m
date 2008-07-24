Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLy0f-0003Xe-7f
	for mharc-grub-devel@gnu.org; Thu, 24 Jul 2008 06:25:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLy0Z-0003VL-QU
	for grub-devel@gnu.org; Thu, 24 Jul 2008 06:25:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLy0U-0003T9-FC
	for grub-devel@gnu.org; Thu, 24 Jul 2008 06:25:13 -0400
Received: from [199.232.76.173] (port=50608 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLy0S-0003SV-LG
	for grub-devel@gnu.org; Thu, 24 Jul 2008 06:25:09 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:52964)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KLy0S-0005WK-JJ
	for grub-devel@gnu.org; Thu, 24 Jul 2008 06:25:09 -0400
Received: from fz (e180054151.adsl.alicedsl.de [85.180.54.151])
	by mrelayeu.kundenserver.de (node=mrelayeu2) with ESMTP (Nemesis)
	id 0MKwtQ-1KLy0P2oit-0000zI; Thu, 24 Jul 2008 12:25:05 +0200
Message-ID: <7CB076DB82F943BD84B4E1E6B531BA2B@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <20080722133416.GB5524@archvile><20080722095021.p15u40gtyc88csco-cebfxv@webmail.spamcop.net><3FA357AE49694559941A663191155DE2@fz>
	<97F32CEDDCD1427F86F100EA28B4A6B4@fz>
Date: Thu, 24 Jul 2008 12:25:06 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=response
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX19VtG6OHOe8pgXtJQJms6Szxdvbf+eCeAtfB7m
	lggdFVvM0pfKPNXHCHsNU91RTPQS12hn0W8Sr1kWhLONYbuT8P
	o/b+mfSZVKlX6i3qwT7wILgf2LCpoth
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: Issue with boot != root and chainloading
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
X-List-Received-Date: Thu, 24 Jul 2008 10:25:17 -0000

From: "Felix Zielcke" <fzielcke@z-51.de>
...

Now did the same with my other disk and it worked.
I forgot I did first the mistake grub-install /dev/sdb
which I never did before.
I'll try if I can reproduce this somehow.

the VM hasn't a floppy assigned, and I've disabled floppy disk and controller in BIOS
There are only 3 scsi disks
Maybe the problem is grub-install sdb when sdb isn't in device.map or maybe it did even happen when it was there in.
 


