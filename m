Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SZRY7-0006cZ-Fp
	for mharc-grub-devel@gnu.org; Tue, 29 May 2012 14:53:43 -0400
Received: from eggs.gnu.org ([208.118.235.92]:37429)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SZRY4-0006bN-Ic
	for grub-devel@gnu.org; Tue, 29 May 2012 14:53:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SZRY2-0006PP-1O
	for grub-devel@gnu.org; Tue, 29 May 2012 14:53:40 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:54532)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SZRY1-0006P0-Tm
	for grub-devel@gnu.org; Tue, 29 May 2012 14:53:37 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id C902E23603
	for <grub-devel@gnu.org>; Tue, 29 May 2012 14:53:34 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Tue, 29 May 2012 14:53:34 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Tue, 29 May 2012 14:53:34 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Skip boot-device set for powerpc-ieee1275
Message-ID: <20120529185334.GI32727@csclub.uwaterloo.ca>
References: <20120529142807.Horde.OEb8Spir309PxRU3g5GgjYA@imap.linux.ibm.com>
	<4FC51738.3030308@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4FC51738.3030308@gmail.com>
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
X-List-Received-Date: Tue, 29 May 2012 18:53:41 -0000

On Tue, May 29, 2012 at 08:36:40PM +0200, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> As I've already told when discussing this patch in fedora, this patch i=
s
> both dirty and wrong. On most systems it would just make the result
> unbootable and doesn't provide any compensation for the missing step.
> The most affected systems would probably be PowerMacs since setting
> nvram is the only way currently to boot HD install without involving
> user going to OF prompt which on some systems defaults to a serial port
> which uses nonstandard connector.
> Why isn't completing but issuing the warning like we do on failure not
> acceptable solution on those machines?
> Why isn't it possible to modify nvram on those machines?
> What are the "problems" you're talking about?

Well also already have '--no-nvram' which does just fine.

--=20
Len Sorensen

