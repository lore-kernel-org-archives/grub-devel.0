Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTGXV-0003TX-AM
	for mharc-grub-devel@gnu.org; Tue, 21 Jul 2009 10:41:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTGXT-0003R8-Ac
	for grub-devel@gnu.org; Tue, 21 Jul 2009 10:41:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTGXO-0003Kh-Il
	for grub-devel@gnu.org; Tue, 21 Jul 2009 10:41:54 -0400
Received: from [199.232.76.173] (port=53690 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTGXO-0003KS-CY
	for grub-devel@gnu.org; Tue, 21 Jul 2009 10:41:50 -0400
Received: from moutng.kundenserver.de ([212.227.17.8]:65266)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MTGXN-0002Nt-LG
	for grub-devel@gnu.org; Tue, 21 Jul 2009 10:41:50 -0400
Received: from [85.180.30.8] (e180030008.adsl.alicedsl.de [85.180.30.8])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0MKt2u-1MTGXM3Psj-000Ac2; Tue, 21 Jul 2009 16:41:49 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4A65D044.7090905@earthlink.net>
References: <4A65D044.7090905@earthlink.net>
Content-Type: text/plain
Date: Tue, 21 Jul 2009 16:42:33 +0200
Message-Id: <1248187353.7790.1.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19madSXLIlLqUAqsfoNOMkeYppVvAEkHxn6neB
	3RD/+bXWjJAwSBETbykPTJBHOPCRbLI5Or9CAtxc9vItfnUq9w
	R9+VYVuWQxjmzwDuS8XaGXlyCCLAXG5
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Grub2 problem?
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
X-List-Received-Date: Tue, 21 Jul 2009 14:41:55 -0000

Am Dienstag, den 21.07.2009, 10:27 -0400 schrieb BandiPat:
> Hi devs,
> I just received this email on our Zenwalk list, complaining about a 
> Grub2 failure to install with the latest Alpha release of the new 
> Zenwalk.  As you may know, Zenwalk is planning to be one of the first 
> distributions to release with Grub2 as it's primary bootloader, so we 
> are trying to get all the bugs worked out prior to final release.

Ubuntu karmic will use it as default bootloader too.

>   I 
> will include the user's email, plus his picture of the error.  At this 
> point I'm not sure it is a Grub2 error, but I'm hoping maybe you can at 
> least give me some input.  I believe the version is svn2383, so if it 
> was a problem, it may be fixed by the latest I just built, svn2430?  I'm 
> trying to get more details, but thought I should follow up with you guys 
> as well.  Here's the message and pic.
> 
> TIA
> Pat

The picture clearly shows that he has now to use --force option if he
really wants blocklists.

> ------------------
> 
>   -------- Original Message --------
> Subject: 6.2 alpha: grub install failure
>    Date: Mon, 20 Jul 2009 23:31:22 +0100
>    From: M.S.Colclough <m.s.colclough@bham.ac.uk>
>    Reply-To: zenwalk-vip@lists.zenwalk.org
>    To: zenwalk-vip@lists.zenwalk.org
> 
> 
> 
> I installed 6.2 alpha on a pc that had 6.0 and lilo (no previous install
> problems).  All defaults, Autopartition, followed by grub to MBR.
> "Something went wrong" said the message.  Indeed it has: installation
> looks OK, but unbootable (a broken lilo message: L 99).  sg2conf.log
> mutters about no post-mbr gap (see attached screenshot).
> 
> Somebody on the archlinux forums suggests "parted 1 set bios_grub on".
> I didn't try this because parted on the install disk is broken (no
> libparted)
> 
> Mark
> 
> --------------------
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Felix Zielcke



