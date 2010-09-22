Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OySQq-0006OL-Qu
	for mharc-grub-devel@gnu.org; Wed, 22 Sep 2010 12:44:32 -0400
Received: from [140.186.70.92] (port=50272 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OySQo-0006Nc-39
	for grub-devel@gnu.org; Wed, 22 Sep 2010 12:44:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OySQn-000360-1G
	for grub-devel@gnu.org; Wed, 22 Sep 2010 12:44:29 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:36597)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OySQm-00035q-VF
	for grub-devel@gnu.org; Wed, 22 Sep 2010 12:44:29 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 7399EB253;
	Wed, 22 Sep 2010 12:44:28 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 66A92123B8; Wed, 22 Sep 2010 12:44:28 -0400 (EDT)
Date: Wed, 22 Sep 2010 12:44:28 -0400
To: Phillip Susi <psusi@cfl.rr.com>
Message-ID: <20100922164428.GW8579@caffeine.csclub.uwaterloo.ca>
References: <1285054276.10425.39.camel@hp.my.own.domain>
	<20100921145445.GQ8579@caffeine.csclub.uwaterloo.ca>
	<4C9A2C8A.5070904@cfl.rr.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C9A2C8A.5070904@cfl.rr.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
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
X-List-Received-Date: Wed, 22 Sep 2010 16:44:31 -0000

On Wed, Sep 22, 2010 at 12:19:22PM -0400, Phillip Susi wrote:
> This sounds like a bug in grub.  It should not be looking for an EBR
> inside a non extended partition, so if there happens to be some old data
> there that looks like one, it should not matter.

Well it would appear that it does currently scan for partitions inside
all partition types.  After all msdos partitions tables may only exist
in MBR and extended partitions, but BSD and Solaris slices can exist in
other partitions, and those should be detected.  Perhaps the msdos
partition scanner needs to be tought the special rules that apply to
msdos partition tables as an exception.

-- 
Len Sorensen

