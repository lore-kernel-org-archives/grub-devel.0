Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPKg3-0003lZ-UK
	for mharc-grub-devel@gnu.org; Fri, 10 Jul 2009 14:18:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPKg1-0003ig-Vp
	for grub-devel@gnu.org; Fri, 10 Jul 2009 14:18:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPKg0-0003fa-5j
	for grub-devel@gnu.org; Fri, 10 Jul 2009 14:18:29 -0400
Received: from [199.232.76.173] (port=44956 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPKfz-0003fG-Rn
	for grub-devel@gnu.org; Fri, 10 Jul 2009 14:18:27 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:45503 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1MPKfz-0007M2-HF
	for grub-devel@gnu.org; Fri, 10 Jul 2009 14:18:27 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 9F2F735C161;
	Fri, 10 Jul 2009 11:18:28 -0700 (PDT)
Date: Fri, 10 Jul 2009 11:18:28 -0700 (PDT)
Message-Id: <20090710.111828.59251298.davem@davemloft.net>
To: grub-devel@gnu.org, rmh@aybabtu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090710174115.GI17114@thorin>
References: <20090709160301.GA29422@thorin>
	<ca0f59980907100728y31203d4g262499d99230a138@mail.gmail.com>
	<20090710174115.GI17114@thorin>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: OLPC regression, ofdisk stops working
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
X-List-Received-Date: Fri, 10 Jul 2009 18:18:30 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Fri, 10 Jul 2009 19:41:15 +0200

> On Fri, Jul 10, 2009 at 10:28:03PM +0800, Bean wrote:
>> Hi,
>> 
>> There is something wrong with r2132, now childtype is a pointer, so
>> sizeof childtype == 4, the name would be truncated to 4 characters.
> 
> Bean, you never cease to amaze me.  I admit the "interesting, exactly
> the word size" idea crossed my head, but I didn't reach any conclussion
> out of it :-)
> 
> Nice catch.  Will you commit this, or want me to?

Good catch, I thought I had gotten all of those size
conversions correct, guess not :-/



