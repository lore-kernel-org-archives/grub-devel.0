Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JH12W-00005n-08
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 13:06:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JH12T-00005i-No
	for grub-devel@gnu.org; Mon, 21 Jan 2008 13:06:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JH12R-00004q-8n
	for grub-devel@gnu.org; Mon, 21 Jan 2008 13:06:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JH12R-0008WO-3w
	for grub-devel@gnu.org; Mon, 21 Jan 2008 13:06:27 -0500
Received: from smtp-vbr8.xs4all.nl ([194.109.24.28])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JH12R-00037v-1W
	for grub-devel@gnu.org; Mon, 21 Jan 2008 13:06:27 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr8.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0LI6PxA070218
	for <grub-devel@gnu.org>; Mon, 21 Jan 2008 19:06:25 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080120142238.GA11485@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 21 Jan 2008 19:07:37 +0100
In-Reply-To: <20080120142238.GA11485@thorin> (Robert Millan's message of "Sun, 
	20 Jan 2008 15:22:38 +0100")
Message-ID: <878x2j832u.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] safety check in claim_heap()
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
X-List-Received-Date: Mon, 21 Jan 2008 18:06:30 -0000

Robert Millan <rmh@aybabtu.com> writes:

Hi,

> What do you think of adding this kind of checks?  I know it's not a
> perfect safegard, but it can save your day in some situations (it helped
> me during i386/ieee1275 port, when link address was 0x100000).

If this fixes the i386-ieee1275 port, this is fine to me.

--
Marco



