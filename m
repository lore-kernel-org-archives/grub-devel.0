Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gp0gy-0006NF-Ub
	for mharc-grub-devel@gnu.org; Tue, 28 Nov 2006 06:00:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gp0gv-0006KX-T8
	for grub-devel@gnu.org; Tue, 28 Nov 2006 05:59:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gp0gt-0006I8-2E
	for grub-devel@gnu.org; Tue, 28 Nov 2006 05:59:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gp0gs-0006Hw-T0
	for grub-devel@gnu.org; Tue, 28 Nov 2006 05:59:54 -0500
Received: from [82.94.249.43] (helo=neonescio.viaisn.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1Gp0gs-0000hN-PE
	for grub-devel@gnu.org; Tue, 28 Nov 2006 05:59:55 -0500
Received: from jeroen by neonescio.viaisn.org with local (Exim 4.50 #1)
	id 1Gp0gr-0003Ur-1B
	for grub-devel@gnu.org; Tue, 28 Nov 2006 11:59:53 +0100
Date: Tue, 28 Nov 2006 11:59:53 +0100
From: Jeroen Dekkers <jeroen@vrijschrift.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061128105953.GB13402@neonescio.viaisn.org>
References: <1163466980.1801.44.camel@basalt>
	<200611250356.51500.okuji@enbug.org>
	<1399.84.242.81.204.1164536314.squirrel@drak.ucw.cz>
	<200611280808.47507.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200611280808.47507.okuji@enbug.org>
User-Agent: Mutt/1.5.9i
Sender: Jeroen Dekkers <jeroen@dekkers.cx>
Subject: Re: [RFC] multiboot2 loader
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
X-List-Received-Date: Tue, 28 Nov 2006 10:59:58 -0000

On Tue, Nov 28, 2006 at 08:08:46AM +0100, Yoshinori K. Okuji wrote:
> On Sunday 26 November 2006 11:18, Tomáš Ebenlendr wrote:
> > What about having 
> > "Multiboot's" header as a part of "Multiboot project". 
> 
> Multiboot Specification is not a part of GRUB in any sense. It is discussed in 
> this list, only because that is the most realistic at the moment, as all 
> Multiboot developers are GRUB developers, too, AFAIK.

Not part of GRUB in any sense? It was developed by GRUB developers,
has always been living in the GRUB repository, the official GRUB
tarball includes it and AFAIK GRUB is the only bootloader to implement
it. Saying that multiboot isn't part of GRUB doesn't really make any
sense to me. It could as well have been named "GRUB boot protocol" and
nobody would consider that strange.

Jeroen Dekkers


