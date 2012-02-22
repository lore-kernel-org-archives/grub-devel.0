Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S0GCZ-00078p-OH
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2012 12:42:03 -0500
Received: from eggs.gnu.org ([140.186.70.92]:60586)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0GCU-000783-F5
	for grub-devel@gnu.org; Wed, 22 Feb 2012 12:42:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0GCT-0005AP-B3
	for grub-devel@gnu.org; Wed, 22 Feb 2012 12:41:58 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:34144)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S0GCT-0005AD-7Y
	for grub-devel@gnu.org; Wed, 22 Feb 2012 12:41:57 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id DDCF7824B; Wed, 22 Feb 2012 12:41:56 -0500 (EST)
Date: Wed, 22 Feb 2012 12:41:56 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Lists and aliasing (Re: Freeze on 27 February)
Message-ID: <20120222174156.GN24235@caffeine.csclub.uwaterloo.ca>
References: <20120221195838.GA24235@caffeine.csclub.uwaterloo.ca>
	<4F43FE94.3040401@gmail.com>
	<20120222153418.GE24235@caffeine.csclub.uwaterloo.ca>
	<20120222155041.GF24235@caffeine.csclub.uwaterloo.ca>
	<4F451057.5080404@gmail.com>
	<20120222161854.GG24235@caffeine.csclub.uwaterloo.ca>
	<20120222162522.GH24235@caffeine.csclub.uwaterloo.ca>
	<4F451CD7.9080106@gmail.com>
	<20120222171612.GL24235@caffeine.csclub.uwaterloo.ca>
	<4F452775.9070900@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F452775.9070900@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Wed, 22 Feb 2012 17:42:02 -0000

On Wed, Feb 22, 2012 at 06:35:49PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> > I don't think -Wno-unsafe-loop-optimisations is valid. One has to
> remove -Wunsafe-loop-optimisations instead, which is currently in
> WARN_FLAGS.
> It's just a question of spelling.
> Also note that warnings from gnulib and minilzo are -Wno-error

Oh OK.

Building now.

--=20
Len Sorensen

