Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ml0Hk-0004os-9c
	for mharc-grub-devel@gnu.org; Tue, 08 Sep 2009 08:59:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ml0Hi-0004oZ-Ng
	for grub-devel@gnu.org; Tue, 08 Sep 2009 08:58:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ml0He-0004nk-3O
	for grub-devel@gnu.org; Tue, 08 Sep 2009 08:58:58 -0400
Received: from [199.232.76.173] (port=51735 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ml0Hd-0004nW-TT
	for grub-devel@gnu.org; Tue, 08 Sep 2009 08:58:53 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:65525)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Ml0Hd-0005Cs-6F
	for grub-devel@gnu.org; Tue, 08 Sep 2009 08:58:53 -0400
Received: from [85.180.10.126] (e180010126.adsl.alicedsl.de [85.180.10.126])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0MKv1o-1Ml0HZ2qOB-000Hdj; Tue, 08 Sep 2009 14:58:50 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Tue, 08 Sep 2009 14:58:48 +0200
Message-Id: <1252414728.2872.2.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.91 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1++CTI2HKp3cGGkmGPkLR75vMsl9dXTHZZb5lN
	xJBZIeGB/ThHhMwNjj3rpFp46248eQP7KSPyViEEp8JtreumUM
	UgC9JsWDRSE+DRiKVIlVg==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: [Fwd: Re: Bug#545460: segfault during update of grub-pc package]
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
X-List-Received-Date: Tue, 08 Sep 2009 12:58:58 -0000

-------- Weitergeleitete Nachricht --------
> Von: Robert Ramiega <jedi@plukwa.net>
> An: Felix Zielcke <fzielcke@z-51.de>
> Kopie: 545460@bugs.debian.org
> Betreff: Re: Bug#545460: segfault during update of grub-pc package
> Datum: Tue, 8 Sep 2009 11:57:06 +0200

> 
> (gdb) r --device /dev/mapper/rhenvar-lvol0 --target=abstraction
> Starting program: /usr/sbin/grub-probe --device /dev/mapper/rhenvar-lvol0
> --target=abstraction
> 
> Program received signal SIGSEGV, Segmentation fault.
> 0x080490a8 in probe_raid_level (disk=0x0) at
> /home/work/src/grub2/util/grub-probe.c:94
> 94        if (disk->dev->id != GRUB_DISK_DEVICE_RAID_ID)
> (gdb) bt
> #0  0x080490a8 in probe_raid_level (disk=0x0) at
> /home/work/src/grub2/util/grub-probe.c:94
> #1  0x08049293 in probe (path=0x0, device_name=0xbffffea0
> "/dev/mapper/rhenvar-lvol0") at /home/work/src/grub2/util/grub-probe.c:167
> #2  0x0804982f in main (argc=4, argv=0xbffffd74) at
> /home/work/src/grub2/util/grub-probe.c:417

Should we just check if disk or disk-dev is NULL or is this a more
serious problem where something else needs a change?

-- 
Felix Zielcke
Proud Debian Maintainer



