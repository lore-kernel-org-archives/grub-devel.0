Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dugDk-0004rZ-HI
	for mharc-grub-devel@gnu.org; Wed, 20 Sep 2017 10:43:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35358)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dugDi-0004pj-Hn
	for grub-devel@gnu.org; Wed, 20 Sep 2017 10:43:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dugDf-0007gY-Fs
	for grub-devel@gnu.org; Wed, 20 Sep 2017 10:43:22 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:56785)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1dugDf-0007g4-Bo
	for grub-devel@gnu.org; Wed, 20 Sep 2017 10:43:19 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id E5012C157B; Wed, 20 Sep 2017 10:43:17 -0400 (EDT)
Date: Wed, 20 Sep 2017 10:43:17 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Boot 2 Linux simultineously
Message-ID: <20170920144317.ttouj73e74257ws6@csclub.uwaterloo.ca>
References: <CAFgOghK3qPz0O4ijAKcXRVci+_GekzZrrPpwfBY-NF+VFw2CMQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFgOghK3qPz0O4ijAKcXRVci+_GekzZrrPpwfBY-NF+VFw2CMQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Wed, 20 Sep 2017 14:43:23 -0000

On Wed, Sep 20, 2017 at 12:20:54PM +0000, Oleksii Kurochko wrote:
> I want to boot on each processor ( 2 CPUs ) Linux kernel.
> 
> By fast looking on it I did not see any SMP patches.
> Is it some SMP support in the GRUB?

You can only boot one OS on a machine unless you use virtualization.

After all there is only one interrupt controller, keyboard, PCI bus,
video card, etc (at least usually).

grub boots one OS since that is all you can do on normal hardware.

-- 
Len Sorensen

