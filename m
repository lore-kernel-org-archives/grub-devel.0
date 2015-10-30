Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZsGmJ-0003vs-GX
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2015 17:00:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50451)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1ZsGmG-0003sT-Nq
	for grub-devel@gnu.org; Fri, 30 Oct 2015 17:00:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1ZsGmD-00089M-E8
	for grub-devel@gnu.org; Fri, 30 Oct 2015 17:00:00 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:51613)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1ZsGmD-00088z-B2; Fri, 30 Oct 2015 16:59:57 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 9EBA220A56;
	Fri, 30 Oct 2015 16:59:55 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Fri, 30 Oct 2015 16:59:55 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Fri, 30 Oct 2015 16:59:55 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Anonymous commit (empty Author and Committer)
Message-ID: <20151030205955.GC21923@csclub.uwaterloo.ca>
References: <56337DF8.5050802@gmail.com> <5633CDCD.10004@gmail.com>
	<5633CE60.8060907@gmail.com> <5633D0C7.2020709@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <5633D0C7.2020709@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 129.97.134.52
Cc: savannah-users@gnu.org, git@vger.kernel.org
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
X-List-Received-Date: Fri, 30 Oct 2015 21:00:01 -0000

On Fri, Oct 30, 2015 at 09:19:19PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 30.10.2015 21:09, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> > On 30.10.2015 21:06, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote=
:
> >> On 30.10.2015 15:26, Andrei Borzenkov wrote:
> >>> See
> >>> http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D206676601eb8=
53fc319df14cd3398fbdfde665ac
> >>>
> >>>
> >>> I was not even aware that this is possible. Is there anything on se=
rver
> >>> side that can prevent it?
> >>>
> >>> Would be good if commit were amended and force pushed to fix it.
> >>>
> >> It is a bug in SGit. I'll investigate how it happened
>=20
> I don't have non-fast-forward rights. Does someone from savannah-users
> have them? Could he just delete this commit?

If you do that, then anyone that already did a pull after it went in
will have a broken tree.  Rather annoying.

--=20
Len Sorensen

