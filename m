Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rwy07-0005ar-Pn
	for mharc-grub-devel@gnu.org; Mon, 13 Feb 2012 10:39:35 -0500
Received: from eggs.gnu.org ([140.186.70.92]:36257)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rwxzw-0005Wp-3L
	for grub-devel@gnu.org; Mon, 13 Feb 2012 10:39:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rwxzr-0001Tl-4j
	for grub-devel@gnu.org; Mon, 13 Feb 2012 10:39:24 -0500
Received: from physclub.uwaterloo.ca ([129.97.134.17]:58315
	helo=caffeine.csclub.uwaterloo.ca)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rwxzr-0001R6-2G
	for grub-devel@gnu.org; Mon, 13 Feb 2012 10:39:19 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id C2C89222; Mon, 13 Feb 2012 10:39:17 -0500 (EST)
Date: Mon, 13 Feb 2012 10:39:17 -0500
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120213153917.GT27742@caffeine.csclub.uwaterloo.ca>
References: <20120210190852.GH27742@caffeine.csclub.uwaterloo.ca>
	<20120210191421.GJ27742@caffeine.csclub.uwaterloo.ca>
	<4F356F2C.1000308@gmail.com>
	<20120210202507.GK27742@caffeine.csclub.uwaterloo.ca>
	<4F358041.5090600@gmail.com>
	<20120210204301.GN27742@caffeine.csclub.uwaterloo.ca>
	<20120210231425.GO27742@caffeine.csclub.uwaterloo.ca>
	<4F35AA81.4010706@gmail.com>
	<20120212000258.GP27742@caffeine.csclub.uwaterloo.ca>
	<4F370FA5.3020707@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F370FA5.3020707@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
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
X-List-Received-Date: Mon, 13 Feb 2012 15:39:33 -0000

On Sun, Feb 12, 2012 at 02:02:29AM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> Looks like they all come from double-linked list code. This should help=
:
> =3D=3D=3D modified file 'include/grub/list.h'
> --- include/grub/list.h    2012-01-29 17:09:53 +0000
> +++ include/grub/list.h    2012-02-12 01:00:48 +0000
> @@ -24,6 +24,10 @@
>  #include <grub/types.h>
>  #include <grub/misc.h>
> =20
> +struct grub_list __attribute__ ((may_alias));
> +struct grub_named_list __attribute__ ((may_alias));
> +struct grub_prio_list __attribute__ ((may_alias));
> +
>  struct grub_list
>  {
>    struct grub_list *next;

Well that doesn't really seem to be helping.  I just checked out the
latest tree from bzr and applied this one patch, and I am still getting
close to 5000 warnings.

--=20
Len Sorensen

