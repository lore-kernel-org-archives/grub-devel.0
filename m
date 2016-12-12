Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cGQkV-0005kN-4H
	for mharc-grub-devel@gnu.org; Mon, 12 Dec 2016 08:34:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56375)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cGQWq-0000Kp-U8
	for grub-devel@gnu.org; Mon, 12 Dec 2016 08:20:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cGQWo-0002xB-7n
	for grub-devel@gnu.org; Mon, 12 Dec 2016 08:20:28 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:54191)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1cGQWn-0002wa-T1
	for grub-devel@gnu.org; Mon, 12 Dec 2016 08:20:26 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1689492AbcLLNUV (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 12 Dec 2016 14:20:21 +0100
Date: Mon, 12 Dec 2016 14:20:21 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Ignat Korchagin <ignat@cloudflare.com>
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2] verify: search keyid in hashed signature subpackets
Message-ID: <20161212132021.GA6640@router-fw-old.local.net-space.pl>
References: <1480697919-23371-1-git-send-email-ignat@cloudflare.com>
	<e4b03c7f-2f8b-910c-54ac-949b4b759a88@gmail.com>
	<CALrw=nH=ajqpqmBW31Zh53WMkHpOPc3K-nBcr_thE8h=v_fHOA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CALrw=nH=ajqpqmBW31Zh53WMkHpOPc3K-nBcr_thE8h=v_fHOA@mail.gmail.com>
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
X-List-Received-Date: Mon, 12 Dec 2016 13:20:29 -0000

Hi Ignat,

On Sun, Dec 11, 2016 at 02:51:00PM +0000, Ignat Korchagin wrote:
> General thoughts:
> Just a reminder: this patch tries to fix a BUG in code, which was
> present from the introduction of this functionality and acknowledged
> for more than 9 month now. The goal of this patch is to fix it without
> introducing too much change. We are spending too much time "improving"
> things and forgetting that basic functionality is broken.

[...]

Thank you for your work. I understand your POV but I think that Andrei's questions
are valid too. I know that this sounds stupid but please be patient. We are trying
to rectify all GRUB2 maintenance issues. Unfortunately it takes time especially if
backlog is huge. Personally I can promise that I will do my best to get your fixes
into 2.02 release. However, we need your support and a bit of understanding too.

Daniel

