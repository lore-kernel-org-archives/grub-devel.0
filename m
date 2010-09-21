Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oy9T7-0004EF-EW
	for mharc-grub-devel@gnu.org; Tue, 21 Sep 2010 16:29:37 -0400
Received: from [140.186.70.92] (port=46418 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oy9T5-0004Cd-2a
	for grub-devel@gnu.org; Tue, 21 Sep 2010 16:29:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <svante.signell@telia.com>) id 1Oy9T3-0008Gk-MX
	for grub-devel@gnu.org; Tue, 21 Sep 2010 16:29:34 -0400
Received: from smtp-out21.han.skanova.net ([195.67.226.208]:40589)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <svante.signell@telia.com>) id 1Oy9T3-0008GZ-EB
	for grub-devel@gnu.org; Tue, 21 Sep 2010 16:29:33 -0400
Received: from [192.168.0.6] (78.69.11.59) by smtp-out21.han.skanova.net
	(8.5.124.10) (authenticated as u84406617)
	id 4C7E10650081CD93; Tue, 21 Sep 2010 22:29:32 +0200
From: Svante Signell <svante.signell@telia.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100921201827.GR8579@caffeine.csclub.uwaterloo.ca>
References: <1285054276.10425.39.camel@hp.my.own.domain>
	<20100921145445.GQ8579@caffeine.csclub.uwaterloo.ca>
	<1285098134.10425.88.camel@hp.my.own.domain>
	<20100921201827.GR8579@caffeine.csclub.uwaterloo.ca>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 21 Sep 2010 22:29:35 +0200
Message-ID: <1285100975.32182.4.camel@hp.my.own.domain>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Cc: Sorensen <lsorense@csclub.uwaterloo.ca>,
	=?ISO-8859-1?Q?Gr=E9goire?= Sutre <gregoire.sutre@gmail.com>, Lennart@gnu.org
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
X-List-Received-Date: Tue, 21 Sep 2010 20:29:36 -0000

On Tue, 2010-09-21 at 16:18 -0400, Lennart Sorensen wrote:
[...]
> > So the solution is to blank out the first sector of /dev/sda3,
> > 
> > dd if=/dev/null of=/tmp/sda3 bs=512 count=1
> > 
> > to get rid of the warnings? Please confirm the command above is correct.
> 
> Not quite.
> 
> dd if=/dev/zero of=/tmp/sda3 bs=512 count=1

I see my mistake of output file in my previous mail, it should read /dev/sda3 instead
 of /tmp/sda3, right?

dd if=/dev/zero of=/dev/sda3 bs=512 count=1

> That should work.  /dev/null is for output.  You need input and a source
> of all zeros.
> 
> Probably want to save the original you dumped before on some other media
> just in case you need to restore it (although I highly doubt it).

Thanks!



