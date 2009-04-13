Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtAds-0000Mx-Ll
	for mharc-grub-devel@gnu.org; Sun, 12 Apr 2009 21:07:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtAdq-0000MR-3k
	for grub-devel@gnu.org; Sun, 12 Apr 2009 21:07:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtAdp-0000MD-O5
	for grub-devel@gnu.org; Sun, 12 Apr 2009 21:07:17 -0400
Received: from [199.232.76.173] (port=56770 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtAdp-0000MA-Hm
	for grub-devel@gnu.org; Sun, 12 Apr 2009 21:07:17 -0400
Received: from [74.93.104.97] (port=41408 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>)
	id 1LtAdo-0002Ku-5G; Sun, 12 Apr 2009 21:07:16 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 316ABC8C0DD;
	Sun, 12 Apr 2009 18:07:07 -0700 (PDT)
Date: Sun, 12 Apr 2009 18:07:07 -0700 (PDT)
Message-Id: <20090412.180707.168779439.davem@davemloft.net>
To: grub-devel@gnu.org, proski@gnu.org
From: David Miller <davem@davemloft.net>
In-Reply-To: <1239571489.14481.24.camel@ct>
References: <200904111909.48927.okuji@enbug.org>
	<200904110830.02945.colin@gibibit.com>
	<1239571489.14481.24.camel@ct>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: okuji@enbug.org
Subject: Re: [PATCH] Build system improvement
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
X-List-Received-Date: Mon, 13 Apr 2009 01:07:18 -0000

From: Pavel Roskin <proski@gnu.org>
Date: Sun, 12 Apr 2009 17:24:49 -0400

> On Sat, 2009-04-11 at 08:29 -0700, Colin D Bennett wrote:
> 
>> If we could build with -Werror, then it wouldn't be so hard to find the 
>> warnings since the build would abort...
> 
> It's also possible to redirect stderr to a file so that the build
> doesn't stumble on the first warning.

I'm iffy about this.

There are some hard warnings to get rid of.

For example when building certain grub-* tools there is no way
to get around the current redefinitions we get of LONG_MAX and
friends.  (one comes in via grub headers, then the stdio.h include
gets us the system definition, we can't use ifdef guards because
the grub headers come in and define things first)


