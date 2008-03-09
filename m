Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JYJbK-0001aT-Ju
	for mharc-grub-devel@gnu.org; Sun, 09 Mar 2008 07:21:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JYJbI-0001aD-SJ
	for grub-devel@gnu.org; Sun, 09 Mar 2008 07:21:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JYJbH-0001ZZ-3a
	for grub-devel@gnu.org; Sun, 09 Mar 2008 07:21:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JYJbG-0001ZV-WA
	for grub-devel@gnu.org; Sun, 09 Mar 2008 07:21:55 -0400
Received: from va27-cr1.mx.dnspark.net ([216.22.50.27])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <al@chilibi.org>) id 1JYJbG-0002X8-VK
	for grub-devel@gnu.org; Sun, 09 Mar 2008 07:21:55 -0400
Received: by va27-cr1.mx.dnspark.net (Postfix, from userid 45)
	id B1D71F73F1; Sun,  9 Mar 2008 06:21:53 -0500 (CDT)
Received: from msi.lan.chilibi.org (84-74-219-33.dclient.hispeed.ch
	[84.74.219.33]) (using TLSv1 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by va27-cr1.mx.dnspark.net (Postfix) with ESMTP id 50A67F7344
	for <grub-devel@gnu.org>; Sun,  9 Mar 2008 06:21:53 -0500 (CDT)
Received: from localhost ([127.0.0.1] ident=BTazxI85)
	by msi.lan.chilibi.org with esmtp (Exim 4.69)
	(envelope-from <al@chilibi.org>) id 1JYJbD-0007ll-Ih
	for grub-devel@gnu.org; Sun, 09 Mar 2008 12:21:51 +0100
From: Alain Greppin <al@chilibi.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <5cc84b460803081056x7d8f0b84id3d438f5a707bb11@mail.gmail.com>
References: <5cc84b460803081056x7d8f0b84id3d438f5a707bb11@mail.gmail.com>
Content-Type: text/plain
Date: Sun, 09 Mar 2008 12:21:49 +0100
Message-Id: <1205061709.29129.17.camel@msi.lan.chilibi.org>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 
Content-Transfer-Encoding: 7bit
X-Sanitizer: DNS Park mail filtering.  For more information see
X-Sanitizer: http://www.dnspark.com/services/mailProtection.php
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: RDB partition tables in AROS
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
X-List-Received-Date: Sun, 09 Mar 2008 11:21:57 -0000

On Sat, 2008-03-08 at 18:56 +0000, Kalamatee wrote:
> # The support shouldnt be limited to grub2 compiled on AROS only .. it
> should be possible to take grub2 from any linux flavour and so long as
> the modules are loaded and the correct grub.cfg entries present, load
> AROS from MBR embedded RDB/SFS partitions. (my comment on the #AROS
> IRC channel about the ifdef __AROS__'s)

Yes, sure. But we are not in the hurry; those __AROS__ code blocks are a
mean to show clearly what was modified. They will be removed once the
code is reviewved.
 
> # Some of the code appears to "expect" the correct modules to be
> loaded rather than check that they are? not sure how you should do
> this correctly but hopefully someone here can point out what needs
> corrected.

I tryed to keep dependencies to a minimum. But I don't know how to
overcome the amiga.mod -> pc.mod one. Waiting for advice...
 
> # AFAIK SFS can be in big or little endian so the code should check
> this before doing "grub_uint16_t nodescount =
> grub_be_to_cpu16(tree->nodes);"

We agreed whith M.Schulz, the SFS author on AROS, that SFS will be used
in it's big endian version also on little endian computers. The
performance difference is not woth the assle of maintaining two version.
And I suppose that SFS does actually exists only - on non AROS - only in
the big endian version. Can someone confirm this ?

Thanks,
Alain Greppin




