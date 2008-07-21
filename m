Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KL29k-0005ds-BE
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2008 16:38:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KL29i-0005dO-7C
	for grub-devel@gnu.org; Mon, 21 Jul 2008 16:38:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KL29g-0005dC-ON
	for grub-devel@gnu.org; Mon, 21 Jul 2008 16:38:49 -0400
Received: from [199.232.76.173] (port=58917 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KL29g-0005d9-Ip
	for grub-devel@gnu.org; Mon, 21 Jul 2008 16:38:48 -0400
Received: from mail.gmx.net ([213.165.64.20]:56706)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <dn.tlp@gmx.net>) id 1KL29g-00007A-Dg
	for grub-devel@gnu.org; Mon, 21 Jul 2008 16:38:48 -0400
Received: (qmail invoked by alias); 21 Jul 2008 20:38:44 -0000
Received: from p4FCC4224.dip.t-dialin.net (EHLO quad.peter.home) [79.204.66.36]
	by mail.gmx.net (mp014) with SMTP; 21 Jul 2008 22:38:44 +0200
X-Authenticated: #228032
X-Provags-ID: V01U2FsdGVkX1+Y5uRNwzyYniQPRGJrmyQica7AJHNOMiCUH+zjbb
	a9Mokm6Q1Xhywr
Date: Mon, 21 Jul 2008 22:38:37 +0200
From: Simon Peter <dn.tlp@gmx.net>
To: Colin D Bennett <colin@gibibit.com>
Message-Id: <20080721223837.46c3e052.dn.tlp@gmx.net>
In-Reply-To: <20080721064824.5c5f840e@gibibit.com>
References: <20080721014952.257d99d4.dn.tlp@gmx.net>
	<20080721064824.5c5f840e@gibibit.com>
X-Mailer: Sylpheed 2.5.0 (GTK+ 2.12.8; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Y-GMX-Trusted: 0
X-FuHaFi: 0.71
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Strong Crypto Support for GRUB2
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
X-List-Received-Date: Mon, 21 Jul 2008 20:38:50 -0000

> > What's missing to get my code into GRUB2 mainline?
> I think you'll have to assign copyright to the FSF.

What part of it?

I learned that Michael Gorven already replaced the problematic parts
(RIPEMD and AES) with versions from libgcrypt. The rest of the code is
all GPL3. Is it about the extra copyright line with my name in it?

Simon


