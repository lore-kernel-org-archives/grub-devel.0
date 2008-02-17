Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JQiQb-0001H5-Hx
	for mharc-grub-devel@gnu.org; Sun, 17 Feb 2008 07:15:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JQiQZ-0001FG-Ox
	for grub-devel@gnu.org; Sun, 17 Feb 2008 07:15:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JQiQZ-0001F4-DN
	for grub-devel@gnu.org; Sun, 17 Feb 2008 07:15:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JQiQZ-0001F0-8a
	for grub-devel@gnu.org; Sun, 17 Feb 2008 07:15:27 -0500
Received: from bigbox.boeglin.org ([88.191.20.48])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex@boeglin.org>) id 1JQiQY-00075e-TJ
	for grub-devel@gnu.org; Sun, 17 Feb 2008 07:15:27 -0500
Received: by bigbox.boeglin.org (Postfix, from userid 1000)
	id 6EDD59408A; Sun, 17 Feb 2008 13:15:54 +0100 (CET)
Date: Sun, 17 Feb 2008 13:15:54 +0100
From: Alexandre Boeglin <alex@boeglin.org>
To: grub-devel@gnu.org
Message-ID: <20080217121554.GD8497@boeglin.org>
References: <20080217115240.GB8497@boeglin.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20080217115240.GB8497@boeglin.org>
User-Agent: Mutt/1.5.17+20080114 (2008-01-14)
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix GRUB_TICKS_PER_SECOND in include/grub/efi/time.h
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
X-List-Received-Date: Sun, 17 Feb 2008 12:15:28 -0000

Le dim 17 f=E9v 2008 =E0 12:52:40 +0100, Alexandre Boeglin a =E9crit :
> This small patch fixes grub_get_rtc on EFI architecture.

Ah, actually, it seems it's not good enough, as it still hangs on minute
leaps...

Alex


