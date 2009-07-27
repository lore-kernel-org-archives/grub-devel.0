Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVNuq-00036j-Qy
	for mharc-grub-devel@gnu.org; Mon, 27 Jul 2009 06:58:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVNuo-00035W-Qz
	for grub-devel@gnu.org; Mon, 27 Jul 2009 06:58:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVNuk-00030v-3K
	for grub-devel@gnu.org; Mon, 27 Jul 2009 06:58:46 -0400
Received: from [199.232.76.173] (port=36025 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVNuj-00030Q-Pr
	for grub-devel@gnu.org; Mon, 27 Jul 2009 06:58:41 -0400
Received: from moutng.kundenserver.de ([212.227.17.9]:50986)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MVNuj-0002Eg-9a
	for grub-devel@gnu.org; Mon, 27 Jul 2009 06:58:41 -0400
Received: from [85.180.34.178] (e180034178.adsl.alicedsl.de [85.180.34.178])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0MKt2u-1MVNui0luv-000BTg; Mon, 27 Jul 2009 12:58:40 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980907251315w70f92395ha05bd8db70b6b20f@mail.gmail.com>
References: <ca0f59980907171117m77ee8bb9x2607a95359811fff@mail.gmail.com>
	<20090719000602.k42q2e5k5wo4o8oo-cebfxv@webmail.spamcop.net>
	<20090719004027.1xid5g640sww8wkg-cebfxv@webmail.spamcop.net>
	<ca0f59980907190204j228282fete7034df4618c1d04@mail.gmail.com>
	<1248122114.2907.55.camel@mj>
	<ca0f59980907251315w70f92395ha05bd8db70b6b20f@mail.gmail.com>
Content-Type: text/plain
Date: Mon, 27 Jul 2009 12:59:30 +0200
Message-Id: <1248692370.3597.8.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18mchNqAopGuPKQYZQG+bgfP+ame4FbeRV6JAO
	b1t79QLHSk3f9KXjjxgif6hipldeu9pNyo+8I8//4YMypTBRrZ
	Oso2cAmykFBWFMxk+SQBv65kZWXTo7x
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] xfs bug fix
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
X-List-Received-Date: Mon, 27 Jul 2009 10:58:47 -0000

Am Sonntag, den 26.07.2009, 04:15 +0800 schrieb Bean:
> Hi,
> 
> This is an update version of the patch.
> 

I have sent it to the one who reported the problem on Debian but he
didn't reply yet.
So I just tested this now self.
XFS with isize=256 512 and 2048 all work fine now.


-- 
Felix Zielcke
Proud Debian Maintainer



