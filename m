Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iAr1s-0001Dy-6T
	for mharc-grub-devel@gnu.org; Thu, 19 Sep 2019 03:39:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57234)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <schwab@suse.de>) id 1iAr1p-0001BB-Aq
 for grub-devel@gnu.org; Thu, 19 Sep 2019 03:39:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <schwab@suse.de>) id 1iAr1n-0001lD-Vc
 for grub-devel@gnu.org; Thu, 19 Sep 2019 03:39:00 -0400
Received: from mx2.suse.de ([195.135.220.15]:42616 helo=mx1.suse.de)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <schwab@suse.de>) id 1iAr1n-0001kw-Pm
 for grub-devel@gnu.org; Thu, 19 Sep 2019 03:38:59 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
 by mx1.suse.de (Postfix) with ESMTP id 5CB56AC93;
 Thu, 19 Sep 2019 07:38:58 +0000 (UTC)
From: Andreas Schwab <schwab@suse.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: agraf@csgraf.de,  eric.snowberg@oracle.com,  grub-devel@gnu.org
Subject: Re: [PATCH] riscv64-emu: add __clzdi2 symbol
References: <mvmk1ahsl66.fsf@suse.de>
 <20190918182326.q65de75r6ucy5hca@tomti.i.net-space.pl>
X-Yow: Don't worry, nobody really LISTENS to lectures in MOSCOW, either!
 ..  FRENCH, HISTORY, ADVANCED CALCULUS, COMPUTER PROGRAMMING,
 BLACK STUDIES, SOCIOBIOLOGY!..  Are there any QUESTIONS??
Date: Thu, 19 Sep 2019 09:38:57 +0200
In-Reply-To: <20190918182326.q65de75r6ucy5hca@tomti.i.net-space.pl> (Daniel
 Kiper's message of "Wed, 18 Sep 2019 20:23:26 +0200")
Message-ID: <mvmr24cohv2.fsf@suse.de>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/26.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
 timestamps) [generic]
X-Received-From: 195.135.220.15
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 19 Sep 2019 07:39:02 -0000

On Sep 18 2019, Daniel Kiper <dkiper@net-space.pl> wrote:

> Hmmm... Is __clzdi2() declaration correct?

It doesn't really matter, since nobody is using the prototype.  It's
only used for generating the symbol list.

Andreas.

-- 
Andreas Schwab, SUSE Labs, schwab@suse.de
GPG Key fingerprint = 0196 BAD8 1CE9 1970 F4BE  1748 E4D4 88E3 0EEA B9D7
"And now for something completely different."

