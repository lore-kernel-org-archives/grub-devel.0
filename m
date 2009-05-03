Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0bas-0002lN-Oe
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 09:18:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0bar-0002iy-0h
	for grub-devel@gnu.org; Sun, 03 May 2009 09:18:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0bal-0002aR-Cq
	for grub-devel@gnu.org; Sun, 03 May 2009 09:18:55 -0400
Received: from [199.232.76.173] (port=38104 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0bal-0002aJ-9Z
	for grub-devel@gnu.org; Sun, 03 May 2009 09:18:51 -0400
Received: from arnold.marlboro.edu ([206.192.68.78]:56711)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1M0bal-0002d7-0Q
	for grub-devel@gnu.org; Sun, 03 May 2009 09:18:51 -0400
Received: from akbar.marlboro.edu (akbar.marlboro.edu [10.1.2.5])
	by arnold.marlboro.edu (Postfix) with ESMTP id F30AA1787BF
	for <grub-devel@gnu.org>; Sun,  3 May 2009 09:18:07 -0400 (EDT)
Received: from xyz.marlboro.edu (xyz.marlboro.edu [10.1.2.29])
	by akbar.marlboro.edu (Postfix) with ESMTP id E42B211E55B
	for <grub-devel@gnu.org>; Sun,  3 May 2009 09:18:07 -0400 (EDT)
Received: from east.localnet (mdhcp5-34.marlboro.edu [10.1.5.34])
	by xyz.marlboro.edu (Postfix) with ESMTP id 0AB6F3AC3D2
	for <grub-devel@gnu.org>; Sun,  3 May 2009 09:18:07 -0400 (EDT)
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
To: grub-devel@gnu.org
Date: Sun, 3 May 2009 09:18:02 -0400
User-Agent: KMail/1.10.4 (Linux/2.6.27-11-generic; KDE/4.1.4; x86_64; ; )
References: <1239032043.8986.27.camel@mj> <1239664820.13208.50.camel@mj>
	<20090502113114.GA28362@thorin>
In-Reply-To: <20090502113114.GA28362@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200905030918.02859.ml@isaac.cedarswampstudios.org>
X-Marlboro-MailScanner-Information: Please contact techsupport@marlboro.edu
	for more information
X-Marlboro-MailScanner: Found to be clean, clean
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: F30AA1787BF.425EE
X-Marlboro-SpamCheck: not spam (whitelisted), SpamAssassin (not cached,
	score=-4.399, required 6, autolearn=disabled, ALL_TRUSTED -1.80,
	BAYES_00 -2.60)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1241961488.18876@psr8W7GqXvkOCllsQK55Rw
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Video mode fixes in linux loader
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
X-List-Received-Date: Sun, 03 May 2009 13:18:57 -0000

Robert Millan wrote:
> > > > Some
> > > > kernels may not support VESA modes at all.
> > >
> > > I don't think this is applicable;  all modern versions of Linux include
> > > vesa modesetting in its 16-bit entry code, and older versions are
> > > already detected by the new loader (user is prompted to use linux16).
> >
> > I can disable CONFIG_FB, and then the screen remains blank until X
> > starts.  It's entirely possible that some distros don't enable CONFIG_FB
> > to save memory, and I don't always enable it in the kernels I configure
> > myself.
>
> Makes sense for official GRUB.
>
> However, I'd still like to add a macro check that can be enabled on distros
> that ship Linux builds with CONFIG_FB and want to enable seamless mode
> transition (this will be the case for e.g. Debian).

Can we have GRUB2 not be distro-dependent, because I often depend on it to 
launch multiple different distros (and I'd rather not worry too much about 
which distro installed my grub2)?  It [i.e., whether to use seamless mode 
transition] can be a setting in the grub.cfg if necessary.

-Isaac



