Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MMUS0-0007ma-Fz
	for mharc-grub-devel@gnu.org; Thu, 02 Jul 2009 18:08:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MMURy-0007kQ-O4
	for grub-devel@gnu.org; Thu, 02 Jul 2009 18:08:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MMURu-0007gR-5n
	for grub-devel@gnu.org; Thu, 02 Jul 2009 18:08:14 -0400
Received: from [199.232.76.173] (port=42317 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MMURt-0007gK-SC
	for grub-devel@gnu.org; Thu, 02 Jul 2009 18:08:09 -0400
Received: from c60.cesmail.net ([216.154.195.49]:46698)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MMURt-0001D0-5w
	for grub-devel@gnu.org; Thu, 02 Jul 2009 18:08:09 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 02 Jul 2009 18:08:07 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id E216134C6D
	for <grub-devel@gnu.org>; Thu,  2 Jul 2009 18:15:44 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0907021402w47d48021w13e72fa59d8ecd2f@mail.gmail.com>
References: <d7ead6de0907021402w47d48021w13e72fa59d8ecd2f@mail.gmail.com>
Content-Type: text/plain
Date: Thu, 02 Jul 2009 18:08:05 -0400
Message-Id: <1246572485.20370.77.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Absence notice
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
X-List-Received-Date: Thu, 02 Jul 2009 22:08:15 -0000

On Thu, 2009-07-02 at 23:02 +0200, Vladimir 'phcoder' Serbinenko wrote:
> Hello. Tomorrow I go on my travel to France (RMLL) and won't be active
> till 14 July.

Bon voyage! :-)

>  I'll stay in contact but will not be able to review
> patches. I know that it doesn't change my status a lot right now -
> last week was pretty busy too. When I come back I'll catch up with the
> progress. If someone needs any of my patches in the trunk feel free to
> commit.
> Could someone review nested partition patch?

It doesn't apply in loader/i386/pc/chainloader.c at all.

I think some parts could be split and applied separately.  I don't think
there are any objections against supporting nested partitions.  But I
think it would be better to support letters for BSD partitions if it's
not too hard.

>  It changes sufficiently a
> lot to need a peer review and I need for clear network naming support
> (I plan to use a syntax like (ftp,192.168.1.1,21,user,pass)/grub.cfg )

I think the networking is better split from GRUB as a separate project
under GPLv2.  It would be a huge effort to reimplement networking under
GPLv3.  And I don't see it as a priority.  The priority should be
supplanting GRUB1, yaboot and other bootloaders currently in use.

> @Pavel: thank you very much for being so active and pushing project
> forward.Keep up with the good work

Thanks!

-- 
Regards,
Pavel Roskin


