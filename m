Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jOiCT-0005pT-VY
	for mharc-grub-devel@gnu.org; Wed, 15 Apr 2020 09:35:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39017)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <lsorense@csclub.uwaterloo.ca>) id 1jOiCR-0005pH-26
 for grub-devel@gnu.org; Wed, 15 Apr 2020 09:35:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <lsorense@csclub.uwaterloo.ca>) id 1jOiCP-0004cv-VO
 for grub-devel@gnu.org; Wed, 15 Apr 2020 09:35:30 -0400
Received: from caffeine.csclub.uwaterloo.ca
 ([2620:101:f000:4901:c5c:0:caff:e12e]:33749)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1jOiCP-0004c7-SA
 for grub-devel@gnu.org; Wed, 15 Apr 2020 09:35:29 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id 7F18146377B; Wed, 15 Apr 2020 09:35:28 -0400 (EDT)
Date: Wed, 15 Apr 2020 09:35:28 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>, Flavio Suligoi <f.suligoi@asem.it>
Subject: Re: [PATCH v2] version: add a module to get GRUB version
Message-ID: <20200415133528.wfgshauqxhprmqtc@csclub.uwaterloo.ca>
References: <1586952276-27366-1-git-send-email-f.suligoi@asem.it>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1586952276-27366-1-git-send-email-f.suligoi@asem.it>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2620:101:f000:4901:c5c:0:caff:e12e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 15 Apr 2020 13:35:33 -0000

On Wed, Apr 15, 2020 at 02:04:36PM +0200, Flavio Suligoi wrote:
> Sometimes, writing a custom grub.cfg configuration file,
> especially with embedded systems, it is indispensable
> to know the version of the running GRUB.
> This is essential for every automatic sw update procedure.

You can't actually assume that the grub binary on the running system is
the same version as the one currently booting the system.  It probably
tends to be if the distribution takes care to auto upgrade it when a
new grub is installed, but it doesn't always happen.

Of course in the case of a distribution, it's package management would
already have that information.

I am not saying adding this is a bad idea, I just don't believe it does
anything useful.  I just believe it is trying to solve a problem that
doesn't actually exist.

-- 
Len Sorensen

