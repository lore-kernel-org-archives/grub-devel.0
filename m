Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UGVyq-0001Qi-1R
	for mharc-grub-devel@gnu.org; Fri, 15 Mar 2013 10:51:36 -0400
Received: from eggs.gnu.org ([208.118.235.92]:37075)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UGVyn-0001QN-D2
	for grub-devel@gnu.org; Fri, 15 Mar 2013 10:51:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UGVyl-00058m-Vo
	for grub-devel@gnu.org; Fri, 15 Mar 2013 10:51:33 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:50563)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UGVyl-00058e-S9
	for grub-devel@gnu.org; Fri, 15 Mar 2013 10:51:31 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id DB0DC232D1;
	Fri, 15 Mar 2013 10:51:29 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Fri, 15 Mar 2013 10:51:29 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Fri, 15 Mar 2013 10:51:29 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: USB3 3TB HDD boot
Message-ID: <20130315145129.GA1271@csclub.uwaterloo.ca>
References: <1360696755.21718.53.camel@pracovna>
	<CAN+r_44uOX0WarOGAu8XhbyZUfEohxzSBScB+it_woKUR0sfoQ@mail.gmail.com>
	<20130304191935.GF20462@csclub.uwaterloo.ca>
	<5134F71F.1040300@gmail.com>
	<20130304194307.GJ20462@csclub.uwaterloo.ca>
	<DA9F8AC9-ACE8-4028-A3C6-A699F0402B7E@colorremedies.com>
	<51359D36.1040105@gmail.com>
	<4C3F5BBE-86BD-488F-A5FE-9D834B428189@colorremedies.com>
	<20130315063812.4b84a40f@opensuse.site>
	<F2178D57-BC75-441E-A02C-7CF32A94C0FB@colorremedies.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <F2178D57-BC75-441E-A02C-7CF32A94C0FB@colorremedies.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 129.97.134.52
Cc: Andrey Borzenkov <arvidjaar@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Mar 2013 14:51:34 -0000

On Thu, Mar 14, 2013 at 08:56:18PM -0600, Chris Murphy wrote:
> Right, for a 4Kn drive, to read LBA 1 and get the GPT header I'd need:
> 
> sudo dd if=/dev/disk3 skip=8 count=1 2>/dev/null | hexdump -C

Wouldn't using 'bs=4096' make things simpler and more obvious?

-- 
Len Sorensen

