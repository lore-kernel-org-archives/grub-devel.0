Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FlpLD-0001iQ-Ur
	for mharc-grub-devel@gnu.org; Thu, 01 Jun 2006 11:44:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FlpLC-0001i8-No
	for grub-devel@gnu.org; Thu, 01 Jun 2006 11:44:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FlpLA-0001hZ-7h
	for grub-devel@gnu.org; Thu, 01 Jun 2006 11:44:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FlpLA-0001hW-29
	for grub-devel@gnu.org; Thu, 01 Jun 2006 11:44:04 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FlpRQ-00029T-Qq
	for grub-devel@gnu.org; Thu, 01 Jun 2006 11:50:33 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 27D983CAD2ECE
	for <grub-devel@gnu.org>; Thu,  1 Jun 2006 19:19:06 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 0CAB83CAD2ECD
	for <grub-devel@gnu.org>; Thu,  1 Jun 2006 19:19:05 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 1 Jun 2006 17:44:01 +0200
User-Agent: KMail/1.8.2
References: <20060531152709.4fbc30b2@orps-it1.research.uq.edu.au>
In-Reply-To: <20060531152709.4fbc30b2@orps-it1.research.uq.edu.au>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200606011744.01961.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.490129, version=0.17.2
Subject: Re: grub-mkimage skipped by "make install"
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
X-List-Received-Date: Thu, 01 Jun 2006 15:44:06 -0000

On Wednesday 31 May 2006 07:27, Adam Nielsen wrote:
> Hi all,
>
> I'm just attempting to switch from LILO to GRUB, and after running
> "make install" and trying to figure out what to do next from the old
> docs (I can't find anything that explains roughly how to install
> GRUB2, so I could be doing this wrong) I get this error:
>
>   $ grub-install /dev/sda
>   /usr/sbin/grub-mkimage: Not found.
>
> Copying grub-mkimage from the compilation directory to /usr/sbin fixed
> the problem (I ran ./configure --prefix=/usr) so it looks like 'make
> install' isn't copying this file.
>
> I just thought someone out there might like to correct this if it's
> not supposed to happen!

This has been fixed in the CVS.

Thanks,
Okuji


