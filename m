Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CAZPn-000741-Nk
	for mharc-grub-devel@gnu.org; Thu, 23 Sep 2004 15:38:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CAZPm-00073w-KH
	for grub-devel@gnu.org; Thu, 23 Sep 2004 15:38:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CAZPl-00073E-Qn
	for grub-devel@gnu.org; Thu, 23 Sep 2004 15:38:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CAZPl-00073A-OG
	for grub-devel@gnu.org; Thu, 23 Sep 2004 15:38:01 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CAZIw-0005Cf-Lm
	for grub-devel@gnu.org; Thu, 23 Sep 2004 15:30:58 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id CD2BB5B70; Thu, 23 Sep 2004 21:30:27 +0200 (CEST)
Date: Thu, 23 Sep 2004 21:30:27 +0200
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040923193027.GA20500@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200409231749.01954.lists@egidy.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200409231749.01954.lists@egidy.de>
User-Agent: Mutt/1.5.6i
Subject: Re: booting another system from running linux (kexec)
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
X-List-Received-Date: Thu, 23 Sep 2004 19:38:02 -0000

> Another way to solve this would be to add scripting, dhcp, rsync and writing 
> to linux-fs/ntfs directly into grub. But I think that is a huge task and not 
> flexible enough.
> 

That is what is grub2 supposed, It will have modules. Anyone can write
his own modules, and have grub2 installed from his distro. (If we will
not believe that, we will probably not choose to implement grub2, at
least in this way....). But grub2 is not stable (nor beta) yet. I don't
know if current state can be considered as alpha (probably yes).

Ad flexibility: you can always boot any system to do the hard work, and
then reboot the system from script. Grub then needs only to know that
hard work should be done. (This means no fs-write support, and you can
choose between compatibility with rsync, and other way of updating. If
your updates are stored centrally, you can use 'timestamps'. If
timestamp on your os is older than timpestamp obtained from server, the
hard work should be done.)
Scripting and dhcp are both issues that we want in grub2. Sounds this
reasonable to you?

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.72919708814



