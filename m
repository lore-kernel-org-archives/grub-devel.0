Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YYzbc-0003cb-AR
	for mharc-grub-devel@gnu.org; Fri, 20 Mar 2015 12:17:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38671)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1YYzbY-0003b7-CG
	for grub-devel@gnu.org; Fri, 20 Mar 2015 12:17:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1YYzbU-0002PL-JE
	for grub-devel@gnu.org; Fri, 20 Mar 2015 12:17:00 -0400
Received: from che.mayfirst.org ([209.234.253.108]:37627)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1YYzbU-0002P9-FH
	for grub-devel@gnu.org; Fri, 20 Mar 2015 12:16:56 -0400
Received: from fifthhorseman.net (unknown [38.109.115.130])
	by che.mayfirst.org (Postfix) with ESMTPSA id 2D54DF984;
	Fri, 20 Mar 2015 12:16:53 -0400 (EDT)
Received: by fifthhorseman.net (Postfix, from userid 1000)
	id 735842038E; Fri, 20 Mar 2015 09:16:38 -0700 (PDT)
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
To: =?utf-8?Q?Vladimir_'=CF=86-coder=2Fphcoder'_Serbinenko?=
	<phcoder@gmail.com>, The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] make grub-install on efi idempotent by omitting
	PE	timestamp
In-Reply-To: <550C3BE5.9070301@gmail.com>
References: <877fubg2c4.fsf@alice.fifthhorseman.net>
	<550C3BE5.9070301@gmail.com>
User-Agent: Notmuch/0.18.2 (http://notmuchmail.org) Emacs/24.4.1
	(x86_64-pc-linux-gnu)
Date: Fri, 20 Mar 2015 12:16:38 -0400
Message-ID: <87y4mreja1.fsf@alice.fifthhorseman.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 209.234.253.108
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
X-List-Received-Date: Fri, 20 Mar 2015 16:17:01 -0000

On Fri 2015-03-20 11:25:25 -0400, Vladimir '=CF=86-coder/phcoder' Serbine=
nko wrote:
> I've already detailed in another post in another post why embedding 0 i=
s=20
> probably bad and that it's better to embed either 2015-01-01 00:00:00 o=
r=20
> the date of last commit which can be put into modinfo.sh during compile=
=20
> time.

whoops, sorry!  I missed that the first time through.

I just followed up on that thread with a patch using 2015-01-01
00:00:00.

I can work up another patch with modinfo.sh approach if you like, but i
think a stable/permanent timestamp is better.  If i recompile grub with
a patch affecting some other piece of code (code that doesn't affect the
core image), and then i use the new grub to produce an image, i'd like
to be able to see that the resultant image is identical.

   --dkg

