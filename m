Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGeku-0002kt-M3
	for mharc-grub-devel@gnu.org; Tue, 16 Jun 2009 15:55:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGekt-0002jg-Ft
	for grub-devel@gnu.org; Tue, 16 Jun 2009 15:55:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGeko-0002dE-Ps
	for grub-devel@gnu.org; Tue, 16 Jun 2009 15:55:38 -0400
Received: from [199.232.76.173] (port=44369 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGeko-0002cq-Hj
	for grub-devel@gnu.org; Tue, 16 Jun 2009 15:55:34 -0400
Received: from mx20.gnu.org ([199.232.41.8]:53427)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <fzielcke@z-51.de>) id 1MGekn-00084k-QS
	for grub-devel@gnu.org; Tue, 16 Jun 2009 15:55:34 -0400
Received: from moutng.kundenserver.de ([212.227.17.10])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MGekm-00036w-Eh
	for grub-devel@gnu.org; Tue, 16 Jun 2009 15:55:32 -0400
Received: from [85.180.13.222] (e180013222.adsl.alicedsl.de [85.180.13.222])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0MKt2u-1MGekj0Vxz-0005r3; Tue, 16 Jun 2009 21:55:29 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4A37F9BB.1030301@earthlink.net>
References: <4A37E264.4060501@cox.net> <4A37F4D1.5030502@earthlink.net>
	<d7ead6de0906161241of34d2dam9bc22d1ad0ccb4c4@mail.gmail.com>
	<4A37F9BB.1030301@earthlink.net>
Content-Type: text/plain
Date: Tue, 16 Jun 2009 21:55:28 +0200
Message-Id: <1245182128.3489.13.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19bdqsY1qVjTsmu9bpoQPSXQvzyLWPWQzIznMj
	ViaLZr5/WXyj1d3J9epytxS3hhxuw4DSkans6pC0gyO6EmaD6T
	Vx8MuBzhg3OkCR2teDI2XIBBXEt1H7X
X-Detected-Operating-System: by mx20.gnu.org: Genre and OS details not
	recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: A strange occurrence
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
X-List-Received-Date: Tue, 16 Jun 2009 19:55:39 -0000

Am Dienstag, den 16.06.2009, 15:59 -0400 schrieb BandiPat:
> Vladimir 'phcoder' Serbinenko wrote:
> 
> >     Here's what you do from a root shell:
> >     dd if=/dev/zero of=/dev/sdx bs=446 count=1
> >     (the "x" is the letter of your installed drive, "a" "b" )
> >     Also, for the "bs" number, never use more than "446" as anything
> >     larger will overwrite your partition table of the drive, pretty much
> >     rendering it useless without any partitions.
> > 
> > 440, not 446, otherwise you destroy serial number of the drive
> ============
> Thanks phcoder,
> Each time I find info about doing this, I also find more info about how 
> much to write.  I used 512 the first time I did it, quickly learning I 
> cleared out my partition table, then I found the 446 after I had to 
> rebuild my drive from scratch.  :-\
> 
> I had not found anything about the 440, but it's good to know so as not 
> to remove any pertinent drive data.
> 

You'd only need to look at the wikipedia MBR page for this:
http://en.wikipedia.org/wiki/Master_boot_record
-- 
Felix Zielcke



