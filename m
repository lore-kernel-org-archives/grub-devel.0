Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mibnm-0001Qr-Kz
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 18:26:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mibnk-0001PU-Nd
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:26:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mibnj-0001Oh-QN
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:26:08 -0400
Received: from [199.232.76.173] (port=32965 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mibnj-0001OZ-Jw
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:26:07 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:46515 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Mibnj-0006ZW-70
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:26:07 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 9D5F0C8C405;
	Tue,  1 Sep 2009 15:26:18 -0700 (PDT)
Date: Tue, 01 Sep 2009 15:26:18 -0700 (PDT)
Message-Id: <20090901.152618.221299341.davem@davemloft.net>
To: grub-devel@gnu.org, blusseau@zetam.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <69BDFFD8-BF4F-4BFD-AE3C-A0C9A1A90A49@zetam.org>
References: <d7ead6de0909010642yd2e4a96r565ce5328d65b078@mail.gmail.com>
	<ca0f59980909010843w2bf56745j138f479732b1f721@mail.gmail.com>
	<69BDFFD8-BF4F-4BFD-AE3C-A0C9A1A90A49@zetam.org>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [RFC] Eliminate NESTED_ATTR_FUNC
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
X-List-Received-Date: Tue, 01 Sep 2009 22:26:09 -0000

From: Yves Blusseau <blusseau@zetam.org>
Date: Tue, 1 Sep 2009 21:30:01 +0200

> =

> Le 1 sept. 09 =E0 17:43, Bean a =E9crit :
> =

>> IMO, if we are to tackle the NESTED_FUNC_ATTR issue, we should do it=

>> properly by removing nested function, this also has other advantages=
,
>> like allowing to run tools on systems like OSX that doesn't allow to=

>> execute code in stack by default.
> =

> Agree with Bean, it's the last "issue" that made that we can't run
> tool on OSX directly.

I agree too, fixing the root issue would be a much better
cure for this rather than alienating everyone who happens
to be using older tools on their computer.


