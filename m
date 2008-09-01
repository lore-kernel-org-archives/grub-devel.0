Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KaBIt-000495-O2
	for mharc-grub-devel@gnu.org; Mon, 01 Sep 2008 11:26:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KaBIs-00048d-Io
	for grub-devel@gnu.org; Mon, 01 Sep 2008 11:26:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KaBIq-000479-15
	for grub-devel@gnu.org; Mon, 01 Sep 2008 11:26:53 -0400
Received: from [199.232.76.173] (port=60694 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KaBIp-000472-PF
	for grub-devel@gnu.org; Mon, 01 Sep 2008 11:26:51 -0400
Received: from mail.gmx.net ([213.165.64.20]:38757)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <dn.tlp@gmx.net>) id 1KaBIp-0000oJ-KV
	for grub-devel@gnu.org; Mon, 01 Sep 2008 11:26:52 -0400
Received: (qmail invoked by alias); 01 Sep 2008 15:26:48 -0000
Received: from ikdesk17.inf.ethz.ch (EHLO ikdesk17.ethz.ch) [129.132.130.27]
	by mail.gmx.net (mp031) with SMTP; 01 Sep 2008 17:26:48 +0200
X-Authenticated: #228032
X-Provags-ID: V01U2FsdGVkX1/yEWV19yby6T4F6SVjrM+Tc0Cl6pLugTDK8LObRe
	V90A+znpxOADvB
Date: Mon, 1 Sep 2008 17:26:46 +0200
From: Simon Peter <dn.tlp@gmx.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <20080901172646.941ff40e.dn.tlp@gmx.net>
In-Reply-To: <20080831025941.GA2739@imp.flyn.org>
References: <200808091711.07211.michael@gorven.za.net>
	<200808091911.33481.michael@gorven.za.net>
	<20080818232354.63535872.dn.tlp@gmx.net>
	<200808182339.13470.michael@gorven.za.net>
	<20080831025941.GA2739@imp.flyn.org>
X-Mailer: Sylpheed 2.5.0 (GTK+ 2.12.8; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Y-GMX-Trusted: 0
X-FuHaFi: 0.67
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Cc: "W. Michael Petullo" <mike@flyn.org>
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
X-List-Received-Date: Mon, 01 Sep 2008 15:26:54 -0000

> >> In the meantime, I've assigned copyright of my work (excluding the
> >> AES and RIPEMD implementations) to the FSF. The documents are
> >> probably already waiting in my mailbox at home. I'll get the
> >> signing done once I'm back home at the end of this month.
> > I assume that I shall need to do this as well. What is the
> > procedure for this? I couldn't find anything on the GRUB wiki, and
> > can't find any forms on the FSF website.
> Is anyone reviewing Michael's patch? It seems that when he mentions
> it, no one follows up other than to make a brief comment. I am
> presently using it and it works quite well. I would like to see it in
> GRUB2's mainstream tree. This is a significant new capability.

I'd like to join Mike in petitioning for the incorporation of Michael's
patch into GRUB. This feature is badly needed for a secure bootup.

Furthermore, my work is not really useful to end-users without all the
ciphers that Michael implemented.

Simon


