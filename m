Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LuDow-0003F4-Hr
	for mharc-grub-devel@gnu.org; Wed, 15 Apr 2009 18:43:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LuDou-0003EO-P1
	for grub-devel@gnu.org; Wed, 15 Apr 2009 18:43:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LuDoq-0003Cj-4n
	for grub-devel@gnu.org; Wed, 15 Apr 2009 18:43:04 -0400
Received: from [199.232.76.173] (port=35394 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LuDop-0003Ce-Tq
	for grub-devel@gnu.org; Wed, 15 Apr 2009 18:42:59 -0400
Received: from fed1rmmtao102.cox.net ([68.230.241.44]:55066)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1LuDop-0000v3-DM
	for grub-devel@gnu.org; Wed, 15 Apr 2009 18:42:59 -0400
Received: from fed1rmimpo01.cox.net ([70.169.32.71]) by fed1rmmtao102.cox.net
	(InterMail vM.7.08.02.01 201-2186-121-102-20070209) with ESMTP
	id <20090415224255.QOUP6112.fed1rmmtao102.cox.net@fed1rmimpo01.cox.net>
	for <grub-devel@gnu.org>; Wed, 15 Apr 2009 18:42:55 -0400
Received: from mail.phx1.kidfixit.com ([70.176.72.70])
	by fed1rmimpo01.cox.net with bizsmtp
	id fyiu1b00H1Wz6ty03yivJv; Wed, 15 Apr 2009 18:42:55 -0400
X-Authority-Analysis: v=1.0 c=1 a=SL68Y_6ma8jYCKbDCDUA:9
	a=0SbY2twiC7MajCGAVUvWHE7Qh8oA:4
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id 7D626806BA72
	for <grub-devel@gnu.org>; Wed, 15 Apr 2009 22:42:54 +0000 (UTC)
References: <49E509D3.6080108@gmail.com>
Message-ID: <cone.1239835374.90546.3361.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 15 Apr 2009 15:42:54 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [PATCH] efiemu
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
X-List-Received-Date: Wed, 15 Apr 2009 22:43:05 -0000

Sounds like grub needs a git server (with /~user/stuff.git dirs) ....

I'll see about testing it with some various gear.

Thanks
-joey

phcoder writes:

> Hello here is rediff & update of my efiemu patch. Now it's patched on 
> top of following patch chain:
> bootmove->preboot->mmap->acpi
> Now to use it do ([32|64] means 32 for 32-bit version, 64 for 64-bit 
> version):
> efiemu_loadcore /grub/loadcore[32|64].o
> efiemu_pnvram [pnvram file if any]
> efiemu_prepare
> <commands to load OS using efiemu>
> -- 
> 
> Regards
> Vladimir 'phcoder' Serbinenko


