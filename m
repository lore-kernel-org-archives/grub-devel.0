Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LkEiu-0007FF-TT
	for mharc-grub-devel@gnu.org; Thu, 19 Mar 2009 05:39:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LkEis-0007F7-R2
	for grub-devel@gnu.org; Thu, 19 Mar 2009 05:39:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LkEio-0007Em-H9
	for grub-devel@gnu.org; Thu, 19 Mar 2009 05:39:34 -0400
Received: from [199.232.76.173] (port=41695 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LkEio-0007Ej-A0
	for grub-devel@gnu.org; Thu, 19 Mar 2009 05:39:30 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:59566)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LkEin-0003Qe-QC
	for grub-devel@gnu.org; Thu, 19 Mar 2009 05:39:30 -0400
Received: from [85.180.63.170] (e180063170.adsl.alicedsl.de [85.180.63.170])
	by mrelayeu.kundenserver.de (node=mrelayeu7) with ESMTP (Nemesis)
	id 0ML2xA-1LkEim2gIp-0007ki; Thu, 19 Mar 2009 10:39:28 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1237450989.3441.9.camel@localhost.localdomain>
References: <1237398886.3415.1.camel@fz.local>
	<1237450989.3441.9.camel@localhost.localdomain>
Content-Type: text/plain
Date: Thu, 19 Mar 2009 10:39:40 +0100
Message-Id: <1237455580.3428.1.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+eJJLepTt2f8fgeQjs9qCME/1fTqjCiHkU2wk
	YT8ckXLMLjW7M2qd4aoqkqjwKD5n6TI6YJnywmSwkyhDqO478/
	aocNZfVAqSBez1LV6a70x9U4E1LkM2I
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [Fwd: Re: Bug#520286: ext2 module fails to recognize ext4
 files with extents on big endian]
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
X-List-Received-Date: Thu, 19 Mar 2009 09:39:35 -0000

Am Donnerstag, den 19.03.2009, 04:23 -0400 schrieb Pavel Roskin:

> I don't have the beginning of this thread, but I confirm that the check
> for EXT4_EXTENTS_FLAG won't work on big-endian machines.  What's worse,
> the bug might affect ext2 and ext3 on such machines as well.  So please
> go ahead even if that's not a complete fix.

There was no thread here about this, this has been only reported on
Debian BTS [0] and my forwarded mail contains everything important from
that one.

I commited this now.

[0] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=520286
-- 
Felix Zielcke



