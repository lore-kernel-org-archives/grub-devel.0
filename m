Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgxFf-0003WQ-Ud
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 04:56:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgxFe-0003UZ-8S
	for grub-devel@gnu.org; Fri, 28 Aug 2009 04:56:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgxFZ-0003RS-Gm
	for grub-devel@gnu.org; Fri, 28 Aug 2009 04:56:05 -0400
Received: from [199.232.76.173] (port=39831 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgxFZ-0003RM-8O
	for grub-devel@gnu.org; Fri, 28 Aug 2009 04:56:01 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:57284)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MgxFY-0002sK-Cr
	for grub-devel@gnu.org; Fri, 28 Aug 2009 04:56:00 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id B61F84C8115
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 10:55:55 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 61CB04C80E6
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 10:55:52 +0200 (CEST)
Message-Id: <3055E3E6-3462-4F3E-BCEE-A33F98E87461@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090818175751.GA8971@thorin>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Fri, 28 Aug 2009 10:55:50 +0200
References: <20090818175751.GA8971@thorin>
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: pc.mod -> part_msdos.mod (etc)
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
X-List-Received-Date: Fri, 28 Aug 2009 08:56:06 -0000

> As was discussed in http://www.mail-archive.com/grub-devel@gnu.org/msg06210.html
> I intend to prefix all partmap modules with "part_" and rename "pc" to
> "part_msdos".
>
> If anyone has an objection, please say it now.

Is it normal that i see gpt when i do a lsmod instead of part_gpt ?

Regards,
Yves Blusseau


