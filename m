Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7Ts8-0001Ji-9H
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2011 10:38:16 -0400
Received: from [140.186.70.92] (port=58043 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7Ts5-0001JR-4w
	for grub-devel@gnu.org; Wed, 06 Apr 2011 10:38:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Q7Ts4-0006Pv-98
	for grub-devel@gnu.org; Wed, 06 Apr 2011 10:38:13 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:42118)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Q7Ts4-0006Pm-6t
	for grub-devel@gnu.org; Wed, 06 Apr 2011 10:38:12 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id F07405827; Wed,  6 Apr 2011 10:38:10 -0400 (EDT)
Date: Wed, 6 Apr 2011 10:38:10 -0400
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Message-ID: <20110406143810.GF343@caffeine.csclub.uwaterloo.ca>
References: <20110316151332.GC343@caffeine.csclub.uwaterloo.ca>
	<4D9C6179.5010205@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4D9C6179.5010205@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: How to debug 'out of disk' error.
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
X-List-Received-Date: Wed, 06 Apr 2011 14:38:14 -0000

On Wed, Apr 06, 2011 at 02:50:01PM +0200, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> I have another idea. Could you try GRUB 1.97 and GRUB Legacy? A similar
> report on our BTS seems to indicate that GRUB Legacy works. Major
> difference between Legacy and latest GRUB2 is that GRUB2 uses C-wrapper=
s
> around BIOS calls whereas in GRUB Legacy they are in asm. The change
> happened after 1.97

I managed to get the maker of the board to confirm the BIOS has a bug.
They are going to fix it.  It incorrectly returns error when you try to
do LBA access beyond 8GB, which makes grub fall back to CHS and report
'out of disk'.  They have been trying to add SD card support to the BIOS
and I think they broke this in the process.

So grub is fine as far as I can tell.

--=20
Len Sorensen

