Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IcNIg-0007ML-Qu
	for mharc-grub-devel@gnu.org; Mon, 01 Oct 2007 11:35:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IcNIf-0007MB-06
	for grub-devel@gnu.org; Mon, 01 Oct 2007 11:35:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IcNIe-0007Lz-9Y
	for grub-devel@gnu.org; Mon, 01 Oct 2007 11:35:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IcNIe-0007Lw-46
	for grub-devel@gnu.org; Mon, 01 Oct 2007 11:35:12 -0400
Received: from mail1.hyves.org ([85.17.99.182])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jeffrey@hyves.nl>) id 1IcNId-0005Tf-Na
	for grub-devel@gnu.org; Mon, 01 Oct 2007 11:35:11 -0400
Received: from [192.168.2.235] (82-204-44-50.dsl.bbeyond.nl [82.204.44.50])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail1.hyves.org (Postfix) with ESMTP id F005969820DA
	for <grub-devel@gnu.org>; Mon,  1 Oct 2007 17:34:40 +0200 (CEST)
Message-ID: <4701138E.9090001@hyves.nl>
Date: Mon, 01 Oct 2007 17:34:38 +0200
From: Jeffrey Lensen <jeffrey@hyves.nl>
User-Agent: Thunderbird 2.0.0.5 (X11/20070730)
MIME-Version: 1.0
To: grub-devel@gnu.org
X-Enigmail-Version: 0.95.1
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Grub and GPT support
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
X-List-Received-Date: Mon, 01 Oct 2007 15:35:13 -0000

Hello all,

I was wondering if someone could provide me with some information about
GPT support in Grub. I realize this isn't implemented yet, and that
there is a patch out there that's supposed to fix this isssue, but I'm
curious to find out if there is any progress in building support for GPT
in Grub.

We currently have about 50 servers in our collocation with 4.4TB
diskspace. I managed to create a LVM partition of 4.3TB and a boot and
root partition using Parted, but since the disk label is set to GPT, I
can't install Grub on the device.

If anyone has any tips on how to get Grub on these devices, that would
be very much appreciated, especially since we have another batch of
these type of servers coming up soon...

Thanks.

-- 
Jeffrey Lensen
System Administrator Hyves
hyves page: http://skyler.hyves.nl
mail/msn:   jeffrey@hyves.nl



