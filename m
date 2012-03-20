Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SA4Vx-0007nu-SG
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 15:14:37 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40159)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SA4Vr-0007mc-F1
	for grub-devel@gnu.org; Tue, 20 Mar 2012 15:14:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SA4Vk-00019p-97
	for grub-devel@gnu.org; Tue, 20 Mar 2012 15:14:31 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:43803)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SA4Vk-00019f-57
	for grub-devel@gnu.org; Tue, 20 Mar 2012 15:14:24 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 311903E1B; Tue, 20 Mar 2012 15:14:23 -0400 (EDT)
Date: Tue, 20 Mar 2012 15:14:23 -0400
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120320191423.GI10301@caffeine.csclub.uwaterloo.ca>
References: <20120309154342.GY14853@caffeine.csclub.uwaterloo.ca>
	<4F5A2667.1000908@gmail.com>
	<20120309160538.GA14853@caffeine.csclub.uwaterloo.ca>
	<4F5A48CF.50607@gmail.com>
	<20120309183946.GB14853@caffeine.csclub.uwaterloo.ca>
	<20120309203757.GC14853@caffeine.csclub.uwaterloo.ca>
	<20120319212850.GE10301@caffeine.csclub.uwaterloo.ca>
	<4F685BC2.1030008@gmail.com>
	<20120320190235.GF10301@caffeine.csclub.uwaterloo.ca>
	<4F68D614.1090809@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F68D614.1090809@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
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
X-List-Received-Date: Tue, 20 Mar 2012 19:14:37 -0000

On Tue, Mar 20, 2012 at 08:10:12PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> My conclusions are based on direct examination of the files you
> supplied not GRUB output.

Right.  Which makes me think the kernel isn't returning consistent data.
That's scary.

I have managed to run the same grub-probe command and get it not work,
and then running it a minute later it works.  That shouldn't be happening=
.

--=20
Len Sorensen

