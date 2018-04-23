Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fAaB7-0005tZ-HB
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2018 08:02:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38616)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fAaAz-0005rw-VP
	for grub-devel@gnu.org; Mon, 23 Apr 2018 08:02:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fAaAu-00079X-3J
	for grub-devel@gnu.org; Mon, 23 Apr 2018 08:02:33 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:35575)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fAaAt-00078X-Or
	for grub-devel@gnu.org; Mon, 23 Apr 2018 08:02:28 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1837273AbeDWMCW (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 23 Apr 2018 14:02:22 +0200
Date: Mon, 23 Apr 2018 14:02:22 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: lukasz.zemczak@canonical.com
Cc: dkiper@net-space.pl, grub-devel@gnu.org
Subject: Re: [PATCH RFC] Proposition of a --auto-nvram option for grub-install
Message-ID: <20180423120222.GB4061@router-fw-old.local.net-space.pl>
References: <CADH+4gbHbQRCzM2UCqU54eHPfDJfjiuhk6Ah+F_ZczyDiCEU8A@mail.gmail.com>
	<20180417182345.GG21283@router-fw-old.local.net-space.pl>
	<CADH+4gbWnhZs1R4COeKEhnqwb1mhSk1xktO5XqdJ8rx9LQjrLQ@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADH+4gbWnhZs1R4COeKEhnqwb1mhSk1xktO5XqdJ8rx9LQjrLQ@mail.gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Apr 2018 12:02:39 -0000

Hey Lukasz,

On Thu, Apr 19, 2018 at 11:29:28AM +0200, Lukasz Zemczak wrote:
> Hey Daniel!
>
> Thank you for your feedback! I can drop the warning message, sure, I
> added it only for verbosity anyway so there's no real reason for
> keeping it around.

Thanks!

> As for your second comment: generally this is what I want to achieve
> by checking the return value of the efibootmgr command. Whenever
> efibootmgr exits with an error code of 2 this basically means "EFI
> variables are not supported on this system." - i.e. that the system
> we're running on has no NVRAM (at least in efibootmgr's mind). In all
> other cases, if there is any other error returned by efiboomgr, fail
> the grub_install_register_efi() as we did before. Therefore if
> something fails on a platform with NVRAM, we fail hard as previously.

What will happen if efibootmgr is not installed? I think that grub-install
should do nothing silently if --auto-nvram is passed. And should not you
check if /sys/firmware/efi exits instead of blindly trying efibootmgr?
Additionally, please do not forget to update docs: man, grub.texi, --help
for grub-install, etc.

Daniel

