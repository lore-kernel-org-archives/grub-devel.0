Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FlJEj-0005io-JM
	for mharc-grub-devel@gnu.org; Wed, 31 May 2006 01:27:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FlJEg-0005iS-RC
	for grub-devel@gnu.org; Wed, 31 May 2006 01:27:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FlJEe-0005iG-FP
	for grub-devel@gnu.org; Wed, 31 May 2006 01:27:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FlJEe-0005iD-9u
	for grub-devel@gnu.org; Wed, 31 May 2006 01:27:12 -0400
Received: from [130.102.149.128] (helo=mailhub2.uq.edu.au)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FlJKa-0006Jc-OD
	for grub-devel@gnu.org; Wed, 31 May 2006 01:33:21 -0400
Received: from smtp2.uq.edu.au (smtp2.uq.edu.au [130.102.149.129])
	by mailhub2.uq.edu.au (8.13.6/8.13.6) with ESMTP id k4V5RA67014654
	for <grub-devel@gnu.org>; Wed, 31 May 2006 15:27:10 +1000 (EST)
Received: from orps-it1.research.uq.edu.au (orps-it1.research.uq.edu.au
	[192.168.173.208])
	by smtp2.uq.edu.au (8.13.6/8.13.6) with ESMTP id k4V5R9Xt014649
	for <grub-devel@gnu.org>; Wed, 31 May 2006 15:27:09 +1000 (EST)
Date: Wed, 31 May 2006 15:27:09 +1000
From: Adam Nielsen <adam.nielsen@uq.edu.au>
To: grub-devel@gnu.org
Message-ID: <20060531152709.4fbc30b2@orps-it1.research.uq.edu.au>
X-Mailer: Sylpheed-Claws 1.9.100 (GTK+ 2.6.1; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 2.51 on UQ Mailhub on 130.102.149.128
Subject: grub-mkimage skipped by "make install"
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
X-List-Received-Date: Wed, 31 May 2006 05:27:14 -0000

Hi all,

I'm just attempting to switch from LILO to GRUB, and after running
"make install" and trying to figure out what to do next from the old
docs (I can't find anything that explains roughly how to install
GRUB2, so I could be doing this wrong) I get this error:

  $ grub-install /dev/sda
  /usr/sbin/grub-mkimage: Not found.

Copying grub-mkimage from the compilation directory to /usr/sbin fixed
the problem (I ran ./configure --prefix=/usr) so it looks like 'make
install' isn't copying this file.

I just thought someone out there might like to correct this if it's
not supposed to happen!

Cheers,
Adam.


