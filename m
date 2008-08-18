Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KVCCs-0002pK-D8
	for mharc-grub-devel@gnu.org; Mon, 18 Aug 2008 17:24:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KVCCq-0002mu-7A
	for grub-devel@gnu.org; Mon, 18 Aug 2008 17:24:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KVCCl-0002me-5F
	for grub-devel@gnu.org; Mon, 18 Aug 2008 17:24:03 -0400
Received: from [199.232.76.173] (port=41337 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KVCCl-0002mb-32
	for grub-devel@gnu.org; Mon, 18 Aug 2008 17:23:59 -0400
Received: from mail.gmx.net ([213.165.64.20]:35556)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <dn.tlp@gmx.net>) id 1KVCCk-0008BO-Hf
	for grub-devel@gnu.org; Mon, 18 Aug 2008 17:23:58 -0400
Received: (qmail invoked by alias); 18 Aug 2008 21:23:55 -0000
Received: from p4FCC6027.dip.t-dialin.net (EHLO quad.peter.home) [79.204.96.39]
	by mail.gmx.net (mp056) with SMTP; 18 Aug 2008 23:23:55 +0200
X-Authenticated: #228032
X-Provags-ID: V01U2FsdGVkX18TSqQuhg8Tyva26TjHQbxNqL34w+GZRThoLSTsB0
	vRvbsHBtR9zxYK
Date: Mon, 18 Aug 2008 23:23:54 +0200
From: Simon Peter <dn.tlp@gmx.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <20080818232354.63535872.dn.tlp@gmx.net>
In-Reply-To: <200808091911.33481.michael@gorven.za.net>
References: <200808091711.07211.michael@gorven.za.net>
	<87tzdudxeg.fsf@xs4all.nl>
	<200808091911.33481.michael@gorven.za.net>
X-Mailer: Sylpheed 2.5.0 (GTK+ 2.12.11; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Y-GMX-Trusted: 0
X-FuHaFi: 0.65
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 1)
Cc: Michael Gorven <michael@gorven.za.net>
Subject: Re: Crypto Patch: Legal Issues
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
X-List-Received-Date: Mon, 18 Aug 2008 21:24:04 -0000

> > I was about the review Simon's patch.  What is the best way to
> > proceed.  More than one person works on this and I am confused about
> > how to deal with this.  Would it help if Simons work got in first,
> > or didn't you continue with this, but did you just pick pieces of
> > code from him instead?
> I used his "crypto" module, which manages the available ciphers and
> hashes. I did however make some changes to that, and I also replaced
> Simon's AES and RIPEMD implementations with ones from libgcrypt. I
> gather that there was a problem with the license of those
> implementations, and so I think that it may be easier for me to
> submit Simon's patch along with mine. My "luks" module also has a lot
> of code in common with Simon's "devmapper" module (which handles
> non-LUKS encrypted partitions), and so I'm planning to incorporate
> that functionality in my "luks" module.

In the meantime, I've assigned copyright of my work (excluding the AES
and RIPEMD implementations) to the FSF. The documents are probably
already waiting in my mailbox at home. I'll get the signing done once
I'm back home at the end of this month.

 -- Simon


