Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqXQ5-00005B-4Y
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2010 16:27:01 -0400
Received: from [140.186.70.92] (port=51577 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqXPy-0008Sr-FM
	for grub-devel@gnu.org; Tue, 31 Aug 2010 16:26:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OqXPq-0000ix-3m
	for grub-devel@gnu.org; Tue, 31 Aug 2010 16:26:54 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:48950)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OqXPp-0000iq-VC
	for grub-devel@gnu.org; Tue, 31 Aug 2010 16:26:46 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 4C14AC151
	for <grub-devel@gnu.org>; Tue, 31 Aug 2010 16:26:45 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 3FCD8D437; Tue, 31 Aug 2010 16:26:45 -0400 (EDT)
Date: Tue, 31 Aug 2010 16:26:45 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100831202645.GF2632@caffeine.csclub.uwaterloo.ca>
References: <COL116-W35B5396B6E6649360C79C4A38A0@phx.gbl>
	<4C7D5881.4090101@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4C7D5881.4090101@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: status of grub netboot in GRUB2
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
X-List-Received-Date: Tue, 31 Aug 2010 20:26:59 -0000

On Tue, Aug 31, 2010 at 09:31:13PM +0200, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 08/31/2010 09:05 PM, John Lumby wrote:
> First of all please avoid sending HTML-formatted mails to this list.
> > Anyone know if any work is being done on implementing a netboot
> > function into GRUB2 similar to what is available in GRUB1?    I.e., =20
> >    .   supports current network hardware with self-contained drivers
> >    .  does not require PXE hardware
> >    .  does not require any other software
> >
> This is useful functionality for e.g. OS recovery over internet, system
> where firmware supports netboot but provides only pretty unusable
> functions to bootloader or when GRUB itself is a firmware
> Manoelo Abranches is working on this feature:
> http://bzr.savannah.gnu.org/r/grub/people/mrabran/grub_net/ . One of th=
e
> tasks in my TODO list is to assess how much can be merged into 1.99.

Well a neat program for booting over the internet would be gPXE:
http://boot.kernel.org/

Maybe that does what needed already.

--=20
Len Sorensen

