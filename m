Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EwWsg-0001Lr-Hv
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2006 22:42:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EwWse-0001LW-Gw
	for grub-devel@gnu.org; Tue, 10 Jan 2006 22:42:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EwWsd-0001LK-IZ
	for grub-devel@gnu.org; Tue, 10 Jan 2006 22:42:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EwWsd-0001LH-Es
	for grub-devel@gnu.org; Tue, 10 Jan 2006 22:42:35 -0500
Received: from [192.47.44.103] (helo=zanshin.gniibe.org)
	by monty-python.gnu.org with esmtp (TLS-1.0:RSA_AES_128_CBC_SHA:16)
	(Exim 4.34) id 1EwWvC-0006Ov-07
	for grub-devel@gnu.org; Tue, 10 Jan 2006 22:45:14 -0500
Received: from [150.82.173.134] by zanshin.gniibe.org with esmtpsa
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <gniibe@m17n.org>) id 1EwWqX-0000st-ER
	for grub-devel@gnu.org; Wed, 11 Jan 2006 12:40:25 +0900
Message-ID: <43C47E0B.5020600@m17n.org>
Date: Wed, 11 Jan 2006 12:39:55 +0900
From: NIIBE Yutaka <gniibe@m17n.org>
Organization: Free Software Initiative of Japan
User-Agent: Debian Thunderbird 1.0.7 (X11/20051017)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <8764ou330d.fsf@xs4all.nl> <43C30406.1060906@m17n.org>
	<877j982yjl.fsf@xs4all.nl>
In-Reply-To: <877j982yjl.fsf@xs4all.nl>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: Networking status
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
X-List-Received-Date: Wed, 11 Jan 2006 03:42:36 -0000

Thanks for your attention.

Marco Gerards wrote about my code:
> * Advantages
> - I assume it was tested a lot?
> - TCP+HTTP
> - DHCP, BOOTP and IPv6

* Disadvantages
  - non-modular implementation, assume ethernet
  - implementation which takes advantage of layer-violation

> After that we can have a look at your code, see how well TCP
> integrates.  What I am wondering is how complete it is, does it do
> retransmissions, slow start, congestion control, etc?

Don't expect much. :-)  It's a kind of hack.

TCP is not a separate module, but it's actually HTTP+TCP.  Client side
is assumed.  You know, retransmissions, slow start, congestion
control, or path MTU discovery, all the things are only (moslty)
required by server side.  I mean, my code doesn't implement this
because of no requirement.

Actually, before I have implemented it, I also had thought we need
such functionalities for TCP.  While coding it, I found that the
requirement for TCP is quite limited to download a kernel.

All that client side is needed is to send SYN, and

    GET /somewhere/kernel/image HTTP 1.x

and after that, it receive packets.  Receiving a packet, it sends ACK.
It is server side which need retransmission, or other things.

I say, it's a 'hack', because of it.  It's not full featured software,
but it works well (for the purpose).

> We should at least support TFTP because many people have a TFTP server
> anyways.  For example people use PXE to load GRUB from the network
> (TFTP), so it would be convenient to use TFTP as well for loading the
> kernel.

Yup, for GRUB, I see.

> But if you have a small TCP implementations that works well, be could
> have a look at how to create a module out of it.  It would also be
> very nice if NFS can be supported by GRUB 2 in that case, NFS is often
> available in the environments network booting is used and is capable
> of listing directory contents.

I have an experience of implementing NFS for bootloader, it was called
sh-boot (for SuperH architecture).  At that time, I took code from
etherboot, and it was not so difficult.

> But at first I want to have the core functionality so people can use
> it as the base of their code, for example for driver support.  At the
> moment TCP and HTTP, if possible, are not that important.

I see.  For GRUB, it's true.  HTTP boot has been (and *is*) important
for our project.

> Is FSIJ the company you work for and are they willing to assign their
> copyrights to the FSF?  Perhaps it might be better to discuss this
> off-list?

FSIJ, the Free Software Initiative of Japan, is non-profit
organization under Tokyo Metropolitan Government.  It's a sister
organization of FSFE, Free Software Foundation Europe.

So, please feel free to take any portion of code if you think it is
useful.

Currently, I'm not sure if you like my code, or my code is useful for
GRUB development.  I just want to support your hacking.

If you will carefully select features, you don't need to be afraid of
the Dragon, {TCP,UDP} / IPv4 or IPv6 protocol stack.  Because we don't
need full featured software, layer violation is your weapon, I'd say. :-)
-- 


