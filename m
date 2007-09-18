Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IXQiQ-0004bY-3A
	for mharc-grub-devel@gnu.org; Mon, 17 Sep 2007 20:13:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IXQiN-0004Wf-TI
	for grub-devel@gnu.org; Mon, 17 Sep 2007 20:13:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IXQiN-0004Vb-24
	for grub-devel@gnu.org; Mon, 17 Sep 2007 20:13:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IXQiM-0004VK-Sg
	for grub-devel@gnu.org; Mon, 17 Sep 2007 20:13:18 -0400
Received: from mute.marlboro.edu ([206.192.68.75])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1IXQiM-0001bv-Kk
	for grub-devel@gnu.org; Mon, 17 Sep 2007 20:13:18 -0400
Received: from akbar.marlboro.edu (akbar.marlboro.edu [10.1.2.5])
	by mute.marlboro.edu (Postfix) with ESMTP id 462E21F97AE
	for <grub-devel@gnu.org>; Mon, 17 Sep 2007 20:13:13 -0400 (EDT)
Received: from xyz.marlboro.edu (xyz.marlboro.edu [10.1.2.29])
	by akbar.marlboro.edu (Postfix) with ESMTP id 405DF11E55B
	for <grub-devel@gnu.org>; Mon, 17 Sep 2007 20:13:13 -0400 (EDT)
Received: from [10.1.4.190] (mdhcp190.marlboro.edu [10.1.4.190])
	by xyz.marlboro.edu (Postfix) with ESMTP id 27C373AC30E
	for <grub-devel@gnu.org>; Mon, 17 Sep 2007 20:13:11 -0400 (EDT)
Message-ID: <46EF1809.90804@isaac.cedarswampstudios.org>
Date: Mon, 17 Sep 2007 21:12:57 -0300
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.4 (X11/20070705)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <47281e410709170723y490b53abm737fdc1e486b2227@mail.gmail.com>
In-Reply-To: <47281e410709170723y490b53abm737fdc1e486b2227@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Marlboro-MailScanner: Found to be clean, clean
X-Marlboro-MailScanner-From: id@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Information: Please contact techsupport@marlboro.edu
	for more information
X-Marlboro-SpamCheck: not spam (whitelisted), SpamAssassin (not cached,
	score=-1.799, required 6, autolearn=not spam, ALL_TRUSTED -1.80,
	BAYES_00 0.00)
X-MailScanner-From: id@isaac.cedarswampstudios.org
X-Detected-Kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Grub2 on a Macbook.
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
X-List-Received-Date: Tue, 18 Sep 2007 00:13:20 -0000

Eoin Hennessy wrote:
> Hello all,
> 
> I've been taking a look at grub2 on an EFI Apple Macbook. I've
> installed a build from CVS HEAD and I can chainload grub.efi via the
> rEFIt loader. When grub loads I'm seeing the 'grub rescue>' command
> prompt. As a test, I'd like to chainload OSX's boot.efi using the
> 'chainloader' command listed at [0] but the command is reported as
> 'unknown'. I've also tried the instructions at [1] but it allooks like
> grub.cfg is being ignored. Perhaps someone could point me in the right
> direction.

In May/June 2007 I failed at using Grub2 cvs - efi on my new MacBook 
too, with the same issue.  But I'm using Grub2 with legacy boot sequence 
to boot... because it understands GPT :)  and that works except the 
keyboard usually doesn't work during boot because of Apple's buggy bios.

I'm not sure if chainloading would work due to grub2 not understanding 
HFS+ ?  I tried putting grub2-efi and a linux kernel image on a 
FAT16/vfat partition.

Anyway I can probably help test anything if needed.

Isaac


