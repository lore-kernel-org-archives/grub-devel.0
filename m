Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTfEB-0008LA-5Q
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 13:03:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTfE8-0008IS-Ga
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:03:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTfE1-0008A1-V4
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:03:35 -0400
Received: from [199.232.76.173] (port=59615 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTfE1-00089W-Mt
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:03:29 -0400
Received: from moutng.kundenserver.de ([212.227.126.186]:59472)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MTfE0-0007IC-R5
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:03:29 -0400
Received: from [85.180.36.146] (e180036146.adsl.alicedsl.de [85.180.36.146])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0MKv1o-1MTfDz2bYr-0008QD; Wed, 22 Jul 2009 19:03:27 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4A674145.9040200@redhat.com>
References: <4A674145.9040200@redhat.com>
Content-Type: text/plain
Date: Wed, 22 Jul 2009 19:04:13 +0200
Message-Id: <1248282253.3517.28.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19a33gZ3aEysnMUGdMR0Gu12xtAbOY2P/Q7Vo3
	8rnHAqCNXaGU43zrmRMvD9C5jxITlERwyaCA7jjhiW/MWQkj43
	P/wV8CDNzpPxWNN4yMp2w==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-0.97/btrfs: the files fsys_btrfs.c, btrfs.h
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
X-List-Received-Date: Wed, 22 Jul 2009 17:03:37 -0000

Am Mittwoch, den 22.07.2009, 18:41 +0200 schrieb Edward Shishkin:

Hi Edward,

> (CC linux-btrfs mailing list)

Uhm there is no CC?
I'm unsure now if I should CC it or not.

Anyway, nice to see that you work on btrfs for grub.
But grub-legacy is totally dead now, it would be better if you would put
your efforts into grub2.
Ubuntu karmic and Zenwalk will use it as default boot loader and for
Debian squeeze we plan it too.
The best would be if you could assign copyright to FSF but if it's not
possible (or you don't want to etc.) there would be grub-extras where we
could place the btrfs.mod.

-- 
Felix Zielcke



