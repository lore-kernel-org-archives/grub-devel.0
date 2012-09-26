Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGsSm-0002MM-Rk
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2012 10:19:44 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35317)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TGsSh-0002GT-PW
	for grub-devel@gnu.org; Wed, 26 Sep 2012 10:19:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TGsSc-0004Qw-3W
	for grub-devel@gnu.org; Wed, 26 Sep 2012 10:19:39 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:39487)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TGsSb-0004QL-VY
	for grub-devel@gnu.org; Wed, 26 Sep 2012 10:19:34 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 1CA82213AD
	for <grub-devel@gnu.org>; Wed, 26 Sep 2012 10:19:31 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Wed, 26 Sep 2012 10:19:31 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Wed, 26 Sep 2012 10:19:31 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: pxe failing on grub 2.00 for files larger than 50KiB
Message-ID: <20120926141931.GL23025@csclub.uwaterloo.ca>
References: <876272dja0.fsf@pip.fifthhorseman.net>
	<alpine.GSO.2.00.1209251200280.1611@oretfbsg>
	<50627598.7000803@fifthhorseman.net> <5062A115.4000600@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <5062A115.4000600@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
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
X-List-Received-Date: Wed, 26 Sep 2012 14:19:43 -0000

On Wed, Sep 26, 2012 at 08:30:45AM +0200, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> AFAIR it has an endianness bug in tftp code (which was mainly tested on
> ppc). Please try bzr.

Nifty.  So endianess bugs can happen both ways.  And here I thought us
big endian users were always the ones having to deal with these things. :=
)

--=20
Len Sorensen

