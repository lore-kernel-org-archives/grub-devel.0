Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S5iaS-000423-Jf
	for mharc-grub-devel@gnu.org; Thu, 08 Mar 2012 14:01:16 -0500
Received: from eggs.gnu.org ([208.118.235.92]:52275)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S5iaP-00041Y-PZ
	for grub-devel@gnu.org; Thu, 08 Mar 2012 14:01:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S5iaG-0000Ly-04
	for grub-devel@gnu.org; Thu, 08 Mar 2012 14:01:13 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:47736)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S5iaF-0000Lg-SQ
	for grub-devel@gnu.org; Thu, 08 Mar 2012 14:01:03 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 7B639EDB; Thu,  8 Mar 2012 14:01:02 -0500 (EST)
Date: Thu, 8 Mar 2012 14:01:02 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120308190102.GT14853@caffeine.csclub.uwaterloo.ca>
References: <20120301194758.GE22241@caffeine.csclub.uwaterloo.ca>
	<4F52947C.3010500@gmail.com>
	<20120305200729.GE14853@caffeine.csclub.uwaterloo.ca>
	<4F58F082.1090504@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F58F082.1090504@gmail.com>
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
X-List-Received-Date: Thu, 08 Mar 2012 19:01:15 -0000

On Thu, Mar 08, 2012 at 06:46:42PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> Yes, I've just fixed one. grub-fstest works on big-endian now.
> Couldn't test grub-probe since the Ubuntu on my PPC test machine is
> outdated.

I can certainly give it a try if it is in bzr now.

> GRUB always assumes that RAID metadata is in little-endian. We don't
> have any "native-endian parsers" since we assume that grub-probe
> results are valid for GRUB runtime as well even if they run on
> different endianness. If we need any support for structures which
> can be either le or be we compile code twice, once for le, once for
> be (look at e.g. cpio code). I couldn't test the images created on
> big-endian platform due to ancient distro.

Fair enough.

--=20
Len Sorensen

