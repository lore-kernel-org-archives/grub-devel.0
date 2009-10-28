Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3CFO-0000e7-AM
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2009 13:23:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3CFM-0000c2-4U
	for grub-devel@gnu.org; Wed, 28 Oct 2009 13:23:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3CFH-0000Vd-4e
	for grub-devel@gnu.org; Wed, 28 Oct 2009 13:23:43 -0400
Received: from [199.232.76.173] (port=51169 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3CFG-0000VJ-0H
	for grub-devel@gnu.org; Wed, 28 Oct 2009 13:23:38 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:61045)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N3CFF-0008UW-Ex
	for grub-devel@gnu.org; Wed, 28 Oct 2009 13:23:37 -0400
Received: from [85.180.49.145] (e180049145.adsl.alicedsl.de [85.180.49.145])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0MLkF5-1N41KF1v0d-000lty; Wed, 28 Oct 2009 18:23:36 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1256747953.12048.5.camel@fz.local>
References: <4AE7A573.4030002@gmail.com>
	<a5d587fb0910280434l2f436fbfo9c6e01f86f0ba57@mail.gmail.com>
	<4AE86AF8.1060000@gmail.com>  <1256747953.12048.5.camel@fz.local>
Content-Type: text/plain; charset="UTF-8"
Date: Wed, 28 Oct 2009 18:23:35 +0100
Message-ID: <1256750615.12048.8.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18DXc66DWt10G9i2dqBRkknFBiXsEiv4nNwfum
	H2+hvToeb7mNHUcFQ+omUzpfEYfAbIwoSbcwVV5N3huAhHSoPA
	amuuMbcG/tRqNmm+59iCQ==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-1.97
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
X-List-Received-Date: Wed, 28 Oct 2009 17:23:44 -0000

Am Mittwoch, den 28.10.2009, 17:39 +0100 schrieb Felix Zielcke:
> Am Mittwoch, den 28.10.2009, 11:02 -0500 schrieb Bruce Dubbs:
> > Since there is only one Makefile, I could take a shot at creating a
> > patch to 
> > address this problem.  Would you be interested in such a patch? 
> 
> That's wrong that there is just one Makefile. Well it's true that there
> is just one file named like that, but the main Makefiles are the
> conf/*.mk files generated from conf/*.rmk by genmk.rb.
> 
> There wasn't yet much talk about improving our build system.
> Bean just made it less complex in his lib branch (IIRC he called it
> something like that)
> But except of this nobody had much interest/time to improve or even
> directly replace our build system by something better.
> Okuji already objected against automake because according to him it
> doestn't satisfy the needs for our build system.

Uhm correction: I totally forgot about Vladimirs one Makefile
implementation.
Sorry Vladimir.

But IIRC even about this there wasn't much talk about.


-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



