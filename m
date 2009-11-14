Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N9HeC-0006zU-PD
	for mharc-grub-devel@gnu.org; Sat, 14 Nov 2009 07:22:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N9HeA-0006yN-PG
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:22:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N9He6-0006wG-5A
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:22:30 -0500
Received: from [199.232.76.173] (port=39797 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N9He5-0006wA-Qe
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:22:25 -0500
Received: from mail.gmx.net ([213.165.64.20]:34139)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <dfnsonfsduifb@gmx.de>) id 1N9He5-00005W-2f
	for grub-devel@gnu.org; Sat, 14 Nov 2009 07:22:25 -0500
Received: (qmail invoked by alias); 14 Nov 2009 12:22:23 -0000
Received: from dslb-092-075-088-184.pools.arcor-ip.net (EHLO [192.168.2.2])
	[92.75.88.184]
	by mail.gmx.net (mp069) with SMTP; 14 Nov 2009 13:22:23 +0100
X-Authenticated: #20629184
X-Provags-ID: V01U2FsdGVkX1/KDyp7KkDKx67J8w36p4TtF42TdHdINZ1SBJecln
	YzYnKAALWMQFu2
Message-ID: <4AFEA0FF.7090002@gmx.de>
Date: Sat, 14 Nov 2009 13:22:23 +0100
From: Johannes Bauer <dfnsonfsduifb@gmx.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20091110)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4AFD9755.90805@gmx.de> <1258135011.2703.63.camel@fz.local>
In-Reply-To: <1258135011.2703.63.camel@fz.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Y-GMX-Trusted: 0
X-FuHaFi: 0.59
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Booting TrueCrypt Windows Hard Drive
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 14 Nov 2009 12:22:31 -0000

Felix Zielcke schrieb:

> On launchpad someone made a bugreport where removing the search and
> drivemap commands from the generated Win 7 menu entry by os-prober
> breaks booting it.
> So I removed drivemap command for Vista and 7.
> It wouldn't make much sense if the search line would break it.

Well, without the drivemap command, it doesn't boot up at all...

> Did you try without drivemap?

Yup. TrueCrypt immediately complains:

 TrueCrypt Boot Loader
Loader Damaged! Use Rescue Disk: [blabla]

> You could also try to directly chainload MBR with (hd1)

Well, that's the same as "chainloader (hd0,1)/boot/truecrypt.mbr", isn't
it? I tried it and they yielded the same result.

> Note that there's a difference if you use set root=(hd1,1) chainloader
> +1 or just chainloader (hd1,1)+1

The "chainloader (hd1,1)+1" which was what I originally tried does not
work at all since (hd1,1) is encrypted at that point and thus grub does
not know recognize the file format and won't boot - forcing the
chainload with "--force" causes the system to lock up at boot.

> So you could also play around a bit with them.
> The root device gets into %dl register and so the bootcode can make use
> of that one.
> If you specify the device inside chainloader command only GRUB itself
> knows that one.

Note that when I change the boot order in the BIOS to make the Windows
Disk the boot disk, the Windows boots up just fine. Is there any way
which is more "convincing" than drivemap?

Kind regards,
Johannes


