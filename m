Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtFx3-0005Mh-37
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 02:47:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtFx0-0005Mb-WE
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:47:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtFwz-0005MP-He
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:47:25 -0400
Received: from [199.232.76.173] (port=44335 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtFwz-0005MM-Cb
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:47:25 -0400
Received: from mx20.gnu.org ([199.232.41.8]:14936)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <davem@davemloft.net>) id 1LtFwy-0001Nj-Rh
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:47:25 -0400
Received: from [74.93.104.97] (helo=sunset.davemloft.net)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LtFwy-0006kC-3y
	for grub-devel@gnu.org; Mon, 13 Apr 2009 02:47:24 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id B098E35C4AE
	for <grub-devel@gnu.org>; Sun, 12 Apr 2009 23:42:14 -0700 (PDT)
Date: Sun, 12 Apr 2009 23:42:14 -0700 (PDT)
Message-Id: <20090412.234214.248536893.davem@davemloft.net>
To: grub-devel@gnu.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <49E290C0.9030700@gmail.com>
References: <49E1C5FA.7080808@gmail.com>
	<20090412.180208.121488309.davem@davemloft.net>
	<49E290C0.9030700@gmail.com>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH]: grub: Fix ofdisk disk cache corruption.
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
X-List-Received-Date: Mon, 13 Apr 2009 06:47:27 -0000

From: phcoder <phcoder@gmail.com>
Date: Mon, 13 Apr 2009 03:09:20 +0200

> David Miller wrote:
>> Ummm, that's essentially what my code does, except that the "index"
>> is the address of the cached path entry itself.
> Sorry I totally misread your code. Now it's fine

Thanks for your review, I've thus committed this bug fix.


