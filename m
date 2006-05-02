Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Faz15-0000NA-Fm
	for mharc-grub-devel@gnu.org; Tue, 02 May 2006 13:50:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Faz11-0000MI-N4
	for grub-devel@gnu.org; Tue, 02 May 2006 13:50:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Faz0z-0000Km-0d
	for grub-devel@gnu.org; Tue, 02 May 2006 13:50:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Faz0y-0000Kj-Qo
	for grub-devel@gnu.org; Tue, 02 May 2006 13:50:24 -0400
Received: from [194.109.24.27] (helo=smtp-vbr7.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52)
	id 1Faz0s-0003md-7o; Tue, 02 May 2006 13:50:18 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr7.xs4all.nl (8.13.6/8.13.6) with ESMTP id k42Ho3ii073800;
	Tue, 2 May 2006 19:50:04 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20060419175310.GA19052@nubol.oskuro.net>
	<15bb419c8982646ff2f1e0ad2fd3072a@penguinppc.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Tue, 02 May 2006 19:52:01 +0200
In-Reply-To: <15bb419c8982646ff2f1e0ad2fd3072a@penguinppc.org> (Hollis
	Blanchard's message of "Thu, 20 Apr 2006 20:18:01 -0500")
Message-ID: <87ejzcqpq6.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Cc: Jordi Mallach <jordi@gnu.org>
Subject: Re: Problems with GRUB2 on PPC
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
X-List-Received-Date: Tue, 02 May 2006 17:50:28 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> On Apr 19, 2006, at 12:53 PM, Jordi Mallach wrote:
>>
>> Hardware:
>> Apple PowerBook G4 15" 750Mhz, purchased on January 2005.
>
> This can't be right. Anyways, the most important question: what sort
> of video card is it?
>
>> OS: Debian unstable and Ubuntu dapper installed.
>>
>> 1st problem: when creating grub.cfg, I accidentally leftout the ".img"
>> suffix from the initrd line. When grub whined about a file not found, I
>> tab-completed it, but the changes wouldn't take effect until I manually
>> corrected it in grub.cfg after booting with yaboot.
>
> Marco, do you know if this would have been something broken recently
> with the scripting changes?

Not that I know of, but there are surely bugs.  If you can reproduce
something, please tell me.

--
Marco



