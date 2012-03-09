Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S61Cu-00036W-CJ
	for mharc-grub-devel@gnu.org; Fri, 09 Mar 2012 09:54:12 -0500
Received: from eggs.gnu.org ([208.118.235.92]:55325)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S61CU-00032r-Oh
	for grub-devel@gnu.org; Fri, 09 Mar 2012 09:54:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S61CR-0000F7-Ox
	for grub-devel@gnu.org; Fri, 09 Mar 2012 09:53:46 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:47128)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S61CR-0000Ce-KW
	for grub-devel@gnu.org; Fri, 09 Mar 2012 09:53:43 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id B2D3B1036; Fri,  9 Mar 2012 09:53:41 -0500 (EST)
Date: Fri, 9 Mar 2012 09:53:41 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120309145341.GV14853@caffeine.csclub.uwaterloo.ca>
References: <20120301194758.GE22241@caffeine.csclub.uwaterloo.ca>
	<4F52947C.3010500@gmail.com>
	<20120305200729.GE14853@caffeine.csclub.uwaterloo.ca>
	<4F58F082.1090504@gmail.com>
	<20120308190102.GT14853@caffeine.csclub.uwaterloo.ca>
	<4F590500.3040101@gmail.com>
	<20120308201506.GU14853@caffeine.csclub.uwaterloo.ca>
	<4F5942AD.2060202@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F5942AD.2060202@gmail.com>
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
X-List-Received-Date: Fri, 09 Mar 2012 14:54:10 -0000

On Fri, Mar 09, 2012 at 12:37:17AM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> 2 and 3 actually. But if it didn't notice this it wouldn't be able
> to read them in the first place.

Oh yeah partition 1 is PReP boot.

> I couldn't replicate it on my newly-installed debian squeeze since
> for some strange reason I can't launch kpartx (and /dev/mapper is
> missing)

> Couldn't reproduce it. Can you check that you don't have any changes
> in your tree compared with HEAD?

Well what I did was:

cd grub
bzr pull
cd ..
cp grub grub2-1.99+20120308
cp -a debian grub2-1.99+20120308/
cd grub2-1.99+20120308
edit debian/changelog for new date stamp
dpkg-buildpackage -us -uc -b

I only have a few of Debian's patches enabled, none of which touch the
source code, only the grub-mkconfig and /etc/grub.d/ files.

So yes it has to have been clean.

It compiles without warnings though, which is nice.

--=20
Len Sorensen

