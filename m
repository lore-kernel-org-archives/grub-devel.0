Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mgz6h-0005Qo-Et
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 06:54:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mgz6e-0005Nu-On
	for grub-devel@gnu.org; Fri, 28 Aug 2009 06:54:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mgz6a-0005H7-1F
	for grub-devel@gnu.org; Fri, 28 Aug 2009 06:54:56 -0400
Received: from [199.232.76.173] (port=42995 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mgz6Z-0005Gl-QD
	for grub-devel@gnu.org; Fri, 28 Aug 2009 06:54:51 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:34027)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1Mgz6Z-0008OJ-4D
	for grub-devel@gnu.org; Fri, 28 Aug 2009 06:54:51 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id F2AC14C810B
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 12:54:47 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 375664C8068
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 12:54:43 +0200 (CEST)
Message-Id: <FDF3B901-BF8A-496D-B94F-7BBB6AB0AD85@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <3055E3E6-3462-4F3E-BCEE-A33F98E87461@zetam.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Fri, 28 Aug 2009 12:54:41 +0200
References: <20090818175751.GA8971@thorin>
	<3055E3E6-3462-4F3E-BCEE-A33F98E87461@zetam.org>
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
X-List-Received-Date: Fri, 28 Aug 2009 10:54:57 -0000

>> As was discussed in http://www.mail-archive.com/grub-devel@gnu.org/msg06210.html
>> I intend to prefix all partmap modules with "part_" and rename "pc"  
>> to
>> "part_msdos".
>>
>> If anyone has an objection, please say it now.
>
> Is it normal that i see gpt when i do a lsmod instead of part_gpt ?

Sorry i made a mistake. lsmod return part_gpt not gpt.

Yves


