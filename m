Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVQ9e-00080g-WF
	for mharc-grub-devel@gnu.org; Mon, 27 Jul 2009 09:22:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVQ9c-000800-NJ
	for grub-devel@gnu.org; Mon, 27 Jul 2009 09:22:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVQ9X-0007xf-IL
	for grub-devel@gnu.org; Mon, 27 Jul 2009 09:22:11 -0400
Received: from [199.232.76.173] (port=58801 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVQ9X-0007xZ-AH
	for grub-devel@gnu.org; Mon, 27 Jul 2009 09:22:07 -0400
Received: from mx20.gnu.org ([199.232.41.8]:31633)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <fzielcke@z-51.de>) id 1MVQ9X-0006Hg-0m
	for grub-devel@gnu.org; Mon, 27 Jul 2009 09:22:07 -0400
Received: from moutng.kundenserver.de ([212.227.126.187])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MVQ9V-00055F-NE
	for grub-devel@gnu.org; Mon, 27 Jul 2009 09:22:06 -0400
Received: from [85.180.34.178] (e180034178.adsl.alicedsl.de [85.180.34.178])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0MKuxg-1MVQ9S186o-0008K6; Mon, 27 Jul 2009 15:22:02 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1248692370.3597.8.camel@fz.local>
References: <ca0f59980907171117m77ee8bb9x2607a95359811fff@mail.gmail.com>
	<20090719000602.k42q2e5k5wo4o8oo-cebfxv@webmail.spamcop.net>
	<20090719004027.1xid5g640sww8wkg-cebfxv@webmail.spamcop.net>
	<ca0f59980907190204j228282fete7034df4618c1d04@mail.gmail.com>
	<1248122114.2907.55.camel@mj>
	<ca0f59980907251315w70f92395ha05bd8db70b6b20f@mail.gmail.com>
	<1248692370.3597.8.camel@fz.local>
Content-Type: text/plain
Date: Mon, 27 Jul 2009 15:22:52 +0200
Message-Id: <1248700972.3597.12.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+6fd3XhUeOHRAczFS0MNKs65idaVIVpWbzSuQ
	YA1UAbh725CBmGF7yKXswfuQgT9/j/JRq2+H6qiYTfnnHpUc/w
	uB2cO7mlfCXQoTuIZfu9A==
X-Detected-Operating-System: by mx20.gnu.org: Genre and OS details not
	recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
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
X-List-Received-Date: Mon, 27 Jul 2009 13:22:13 -0000

Am Montag, den 27.07.2009, 12:59 +0200 schrieb Felix Zielcke:
> Am Sonntag, den 26.07.2009, 04:15 +0800 schrieb Bean:
> > Hi,
> > 
> > This is an update version of the patch.
> > 
> 
> I have sent it to the one who reported the problem on Debian but he
> didn't reply yet.

Ok he replied now and it works for him too.

> So I just tested this now self.
> XFS with isize=256 512 and 2048 all work fine now.


-- 
Felix Zielcke
Proud Debian Maintainer



