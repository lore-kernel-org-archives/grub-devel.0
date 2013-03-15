Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UGYpC-0005VW-MR
	for mharc-grub-devel@gnu.org; Fri, 15 Mar 2013 13:53:50 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60908)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UGYp8-0005Uy-J5
	for grub-devel@gnu.org; Fri, 15 Mar 2013 13:53:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UGYp7-0007Fx-3H
	for grub-devel@gnu.org; Fri, 15 Mar 2013 13:53:46 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:50169)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1UGYp6-0007Fr-V6
	for grub-devel@gnu.org; Fri, 15 Mar 2013 13:53:45 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 5DB8920BFD
	for <grub-devel@gnu.org>; Fri, 15 Mar 2013 13:53:43 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Fri, 15 Mar 2013 13:53:43 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Fri, 15 Mar 2013 13:53:43 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: USB3 3TB HDD boot
Message-ID: <20130315175343.GB1271@csclub.uwaterloo.ca>
References: <20130304191935.GF20462@csclub.uwaterloo.ca>
	<5134F71F.1040300@gmail.com>
	<20130304194307.GJ20462@csclub.uwaterloo.ca>
	<DA9F8AC9-ACE8-4028-A3C6-A699F0402B7E@colorremedies.com>
	<51359D36.1040105@gmail.com>
	<4C3F5BBE-86BD-488F-A5FE-9D834B428189@colorremedies.com>
	<20130315063812.4b84a40f@opensuse.site>
	<F2178D57-BC75-441E-A02C-7CF32A94C0FB@colorremedies.com>
	<20130315145129.GA1271@csclub.uwaterloo.ca>
	<318BCF38-E9A6-4AE3-907B-21F22CC00A4B@colorremedies.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <318BCF38-E9A6-4AE3-907B-21F22CC00A4B@colorremedies.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 129.97.134.52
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
X-List-Received-Date: Fri, 15 Mar 2013 17:53:48 -0000

On Fri, Mar 15, 2013 at 09:59:22AM -0600, Chris Murphy wrote:
> How would it?
> 
> These structures are still predicated on a 512 byte block. The MBR is always 512 bytes, but on a 4096/4096 4Kn drive, LBA 0 is 4096 bytes. So if I don't want to see 3584 bytes of useless garbage, I can't set the dd block size to 4096, or I get extra information.

Well if you want to get LBA 1 on a 4096 byte sector device, using dd
bs=4096 skip=1 count=1 would get that sector and make it more obvious
which sector you are getting (to me at least).

So yeah you get extra stuff that way, but it is what is really there
after all.  If you only wanted 92 bytes you could have used a bs=128 as
well and gotten even less junk.

> If I want to see just the GPT header, which while only ~92 bytes, by spec it gets its own sector, there's far less superfluous information using a bs of 512 bytes than 4096 bytes.

True, although the drive has to read 4096 bytes no matter how much you
ask for.

-- 
Len Sorensen

