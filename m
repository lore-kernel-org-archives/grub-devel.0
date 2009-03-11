Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LhXKR-0003Qz-1y
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2009 18:55:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LhXKP-0003QK-Jv
	for grub-devel@gnu.org; Wed, 11 Mar 2009 18:55:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LhXKN-0003PD-W8
	for grub-devel@gnu.org; Wed, 11 Mar 2009 18:55:08 -0400
Received: from [199.232.76.173] (port=40134 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LhXKN-0003P5-Ix
	for grub-devel@gnu.org; Wed, 11 Mar 2009 18:55:07 -0400
Received: from main.gmane.org ([80.91.229.2]:59707 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1LhXKM-0001w7-Vo
	for grub-devel@gnu.org; Wed, 11 Mar 2009 18:55:07 -0400
Received: from root by ciao.gmane.org with local (Exim 4.43)
	id 1LhXKK-0008Pf-1L
	for grub-devel@gnu.org; Wed, 11 Mar 2009 22:55:04 +0000
Received: from 65.111.170.175 ([65.111.170.175])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 11 Mar 2009 22:55:03 +0000
Received: from grante by 65.111.170.175 with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Wed, 11 Mar 2009 22:55:03 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Grant Edwards <grante@visi.com>
Date: Wed, 11 Mar 2009 22:51:17 +0000 (UTC)
Message-ID: <gp9f95$f30$3@ger.gmane.org>
References: <gp6th0$qlr$1@ger.gmane.org> <gp6u7p$sc8$1@ger.gmane.org>
	<48f46e890903101858k73ca6673qc56dac25fad8d0d0@mail.gmail.com>
	<gp8k24$d44$1@ger.gmane.org> <gp9d0l$ad1$1@ger.gmane.org>
	<gp9emh$f30$1@ger.gmane.org> <49B83E6B.1040300@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: 65.111.170.175
User-Agent: slrn/pre0.9.9-102 (Linux)
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Boot delay when using grub.efi on Mac Mini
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
X-List-Received-Date: Wed, 11 Mar 2009 22:55:09 -0000

On 2009-03-11, phcoder <phcoder@gmail.com> wrote:
> Grant Edwards wrote:
>> On 2009-03-11, Grant Edwards <grante@visi.com> wrote:
>> 
>>> Moving grub from the EFI FAT32 partition to the HFS+ partition
>>> eliminates the 30-second delay.  In this case the status looks
>>> like this:
>> 
>> It's usable this way except it would be nice to have grub in a
>> second parition.  That way if I break grub, I can still hold
>> down the option key and select the OS-X HFS+ partition.
>
> You can always format an additional HFS+ partition

That sounds like something worth trying.  We don't know if it's
working because it's in an HFS+ partition or if it's working
because it's in the same parition as OS-X.

Maybe I'll stick in a USB flash drive with a GPT partition
table and an HFS+ partition.

-- 
Grant Edwards                   grante             Yow! -- I love KATRINKA
                                  at               because she drives a
                               visi.com            PONTIAC.  We're going
                                                   away now.  I fed the cat.



