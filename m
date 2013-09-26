Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VPBj0-000247-O0
	for mharc-grub-devel@gnu.org; Thu, 26 Sep 2013 09:35:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43336)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1VPBis-00023D-6i
	for grub-devel@gnu.org; Thu, 26 Sep 2013 09:35:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1VPBik-0004e2-S3
	for grub-devel@gnu.org; Thu, 26 Sep 2013 09:35:14 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:39401)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1VPBik-0004cP-OB
	for grub-devel@gnu.org; Thu, 26 Sep 2013 09:35:06 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id C5FA22D251
	for <grub-devel@gnu.org>; Thu, 26 Sep 2013 09:35:04 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Thu, 26 Sep 2013 09:35:04 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Thu, 26 Sep 2013 09:35:04 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] grub-install C rewrite
Message-ID: <20130926133504.GQ13097@csclub.uwaterloo.ca>
References: <524431E6.60807@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <524431E6.60807@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 129.97.134.52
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
X-List-Received-Date: Thu, 26 Sep 2013 13:35:21 -0000

On Thu, Sep 26, 2013 at 03:08:54PM +0200, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> Hello, all. Recently I made some order in hostdisk.c and getroot.c
> involving splitting in OS-specific parts.
> In the same time I added WinAPI version of getroot/hostdisk allowing
> grub-probe to work on windows natively
> Also on-going is AROS-specific parts.
> Windows and AROS are not friendly with bash.
> The attempt to make both multiple files of same type work and handling
> whitespaces/newlines/... in filenames would result in very ugly code
> with loads of evals.
> Current code may have subtle assumptions on behaviour of common tools
> like sed and on locale (E.g. "[a-z]" doesn't cover u if locale is Eston=
ian).
> So to check viability I rewrote grub-install in C. This is mostly proof
> of concept with loads of FIXMEs but I could boot i386-pc install made
> with it. In many aspects (static variables, some tests, general
> structure) it's reminiscent of sh version of grub-install it's based on=
.
> Some functionality is likely to stay OS-specific, e.g. executing
> compressors or determining firmware.
>=20
> I'd like to know the opinion of other people on possible switchover. If
> switched then it'll have to be all grub-install, grub-mkrescue,
> grub-mknetdir and grub-mkstandalone.
> I'd like to hear from other people.

Given the number of times I have had to edit grub-install in the past to
get it to work right on a powerpc machine (I think it is now working OK),
I would hate to have had that be C code.  After all it really is mainly
a wrapper around other grub tools.

I think windows not having bash is a rather low priority to most people
compared to actually be able to work with grub on the platforms where
it is pretty much the only choice.

So personally, based on my experience, I hate this idea.

--=20
Len Sorensen

