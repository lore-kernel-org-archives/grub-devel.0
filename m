Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JlFBV-0001aV-O7
	for mharc-grub-devel@gnu.org; Sun, 13 Apr 2008 23:16:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JlFBT-0001XQ-Ve
	for grub-devel@gnu.org; Sun, 13 Apr 2008 23:16:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JlFBS-0001U5-8j
	for grub-devel@gnu.org; Sun, 13 Apr 2008 23:16:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JlFBR-0001TN-Vj
	for grub-devel@gnu.org; Sun, 13 Apr 2008 23:16:42 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JlFBR-00085q-Jb
	for grub-devel@gnu.org; Sun, 13 Apr 2008 23:16:41 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 13 Apr 2008 23:16:40 -0400
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 54C04619058
	for <grub-devel@gnu.org>; Sun, 13 Apr 2008 23:16:40 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <7EFCC64C5EDA4A2189B87856219D5FAB@JerryPC>
References: <D9ABFF67D4DD4866BF5E002A7BDEA530@JerryPC>
	<1208139234.5319.44.camel@dv>
	<7EFCC64C5EDA4A2189B87856219D5FAB@JerryPC>
Content-Type: text/plain
Date: Sun, 13 Apr 2008 23:16:39 -0400
Message-Id: <1208142999.17576.15.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 (2.12.3-3.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: RE: GRUB2 and Multiboot?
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
X-List-Received-Date: Mon, 14 Apr 2008 03:16:44 -0000

On Sun, 2008-04-13 at 20:52 -0600, Julian Salazar wrote:
> Sorry if I wasn't more specific, but I was talking about the multiboot draft
> at http://grub.enbug.org/MultibootDraft, specifically the Multiboot
> Information Format.

Oh, I see.

It seems to me that the code implements a more thought out standard.  0
is MULTIBOOT2_TAG_RESERVED1 there.

The code was committed by Jerone Young, but I don't know who maintains
the specification.  It's quite possible that the code has never been
tested on a real kernel.

> > Or maybe you mean that the kernel should tell the bootloader whether the
> > control should be passed to it in the 64-bit mode?
> 
> Exactly what I mean - maybe there should a flag of some kind, or a
> parameter...

I see.  Anyway, I don't feel qualified about discussing the proposed
standard.

-- 
Regards,
Pavel Roskin


