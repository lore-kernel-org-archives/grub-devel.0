Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OyA7H-0003kd-8K
	for mharc-grub-devel@gnu.org; Tue, 21 Sep 2010 17:11:07 -0400
Received: from [140.186.70.92] (port=55998 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OyA7D-0003g2-Ji
	for grub-devel@gnu.org; Tue, 21 Sep 2010 17:11:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OyA7C-00061J-Fp
	for grub-devel@gnu.org; Tue, 21 Sep 2010 17:11:03 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:57382)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OyA7C-00061D-CI
	for grub-devel@gnu.org; Tue, 21 Sep 2010 17:11:02 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id C6A4BAC52;
	Tue, 21 Sep 2010 17:11:01 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id BA731ACDA; Tue, 21 Sep 2010 17:11:01 -0400 (EDT)
Date: Tue, 21 Sep 2010 17:11:01 -0400
To: Svante Signell <svante.signell@telia.com>
Message-ID: <20100921211101.GS8579@caffeine.csclub.uwaterloo.ca>
References: <1285054276.10425.39.camel@hp.my.own.domain>
	<20100921145445.GQ8579@caffeine.csclub.uwaterloo.ca>
	<1285098134.10425.88.camel@hp.my.own.domain>
	<20100921201827.GR8579@caffeine.csclub.uwaterloo.ca>
	<1285100975.32182.4.camel@hp.my.own.domain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1285100975.32182.4.camel@hp.my.own.domain>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	=?utf-8?B?R3LDqWdvaXJl?= Sutre <gregoire.sutre@gmail.com>,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: Improperly nested partitions, help needed!
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 21 Sep 2010 21:11:04 -0000

On Tue, Sep 21, 2010 at 10:29:35PM +0200, Svante Signell wrote:
> I see my mistake of output file in my previous mail, it should read /dev/sda3 instead
>  of /tmp/sda3, right?
> 
> dd if=/dev/zero of=/dev/sda3 bs=512 count=1

Right.

-- 
Len Sorensen

