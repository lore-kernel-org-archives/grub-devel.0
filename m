Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DIiXY-0004cC-6Q
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2005 03:32:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DIiXP-0004Xb-V8
	for grub-devel@gnu.org; Tue, 05 Apr 2005 03:31:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DIiXK-0004Th-7R
	for grub-devel@gnu.org; Tue, 05 Apr 2005 03:31:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DIiXI-0004MF-Is
	for grub-devel@gnu.org; Tue, 05 Apr 2005 03:31:45 -0400
Received: from [212.71.128.78] (helo=drak.ucw.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DIixQ-0004jK-1D
	for grub-devel@gnu.org; Tue, 05 Apr 2005 03:58:44 -0400
Received: by drak.ucw.cz (Postfix, from userid 1015)
	id 1BA607C; Tue,  5 Apr 2005 09:58:06 +0200 (CEST)
Date: Tue, 5 Apr 2005 09:58:06 +0200
From: Tomas 'Ebik' Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050405075806.GB5941@drak.ucw.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
User-Agent: Mutt/1.5.6+20040907i
Subject: Re: partition layouts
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
X-List-Received-Date: Tue, 05 Apr 2005 07:31:56 -0000

> I've been thinking about how to install grub2 on an Open Firmware 
> system. Here's one possibility:
> 	/boot -- Linux-native filesystem (e.g. ext3)
> 		holds kernels, initrd, etc
> 	/boot/grub -- firmware-native filesystem (on Mac HFS+, on others 
> 	FAT, etc)
> 		holds grub executable, grub.cfg, modules
> 
> The grub ELF file must live on a firmware-native filesystem. When run, 
> it can find out what partition it was booted from, so that is a natural 
> place to load grub.cfg from as well (and why not modules while we're at 
> it?). Thus this is the value of the "prefix" GRUB environment variable.
> 
> When booting kernels from another partition though, we're left with 
> something like this:
> 	title Linux
> 		linux (hd,7)/vmlinux-foo root=/dev/hda12
> 		initrd (hd,7)/initrd-foo
> 
> [To summarize:
> (hd,5) -- /boot/grub
> (hd,7) -- /boot
> (hd,11) -- /
> ]
> 

Just simple question. Why /boot is separated partition now? (Well, in
cases that / is readable by grub). We can recommend users not to use
/boot as separate partition to not confuse themselves and
to not partition drive too much.
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 


