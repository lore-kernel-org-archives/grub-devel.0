Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eyzXT-0001VA-5L
	for mharc-grub-devel@gnu.org; Thu, 22 Mar 2018 08:41:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57152)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eyzXR-0001Us-4Y
	for grub-devel@gnu.org; Thu, 22 Mar 2018 08:41:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eyzXO-0005PE-2U
	for grub-devel@gnu.org; Thu, 22 Mar 2018 08:41:49 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:56043)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1eyzXN-0005Om-N4
	for grub-devel@gnu.org; Thu, 22 Mar 2018 08:41:45 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1833238AbeCVMiY (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 22 Mar 2018 13:38:24 +0100
Date: Thu, 22 Mar 2018 13:38:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: John Lane <grub@jelmail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/7] Cryptomount support LUKS detached header
Message-ID: <20180322123824.GA7226@router-fw-old.local.net-space.pl>
References: <20180314094504.6177-1-grub@jelmail.com>
	<20180314130551.GC21143@router-fw-old.local.net-space.pl>
	<593f8408-d54b-ab12-2660-f15d55418acb@jelmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <593f8408-d54b-ab12-2660-f15d55418acb@jelmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 22 Mar 2018 12:41:50 -0000

Hi John,

On Wed, Mar 14, 2018 at 07:00:11PM +0000, John Lane wrote:
> On 14/03/18 13:05, Daniel Kiper wrote:
> > On Wed, Mar 14, 2018 at 09:44:58AM +0000, John Lane wrote:
> >> From: John Lane <john@lane.uk.net>
> >
> > I have just skimmed through the series. First of all, most if not
> > all patches beg for full blown commit messages. Just vague statements
> > in the subject are insufficient for me. And please add patch 0 which
> > introduces the series. git send-email --compose is your friend.
> >
> > Daniel
> >
>
> Sorry Daniel, this isn't something I do that often - submitting patches

Not a problem.

> to ML. Do you want me to resubmit them again, or is the below ok for you ?

Please resubmit whole patch series and do not forget to take into
account comments posted by others.

Daniel

