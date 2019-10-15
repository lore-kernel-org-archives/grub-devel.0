Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iKLPI-0000l5-DB
	for mharc-grub-devel@gnu.org; Tue, 15 Oct 2019 07:54:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33399)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iKLPG-0000ky-3s
 for grub-devel@gnu.org; Tue, 15 Oct 2019 07:54:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iKLPF-0001TO-1X
 for grub-devel@gnu.org; Tue, 15 Oct 2019 07:54:26 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42475)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iKLPE-0001RO-N1
 for grub-devel@gnu.org; Tue, 15 Oct 2019 07:54:24 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52058 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1928274AbfJOLyS (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 15 Oct 2019 13:54:18 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 15 Oct 2019 13:54:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Bideau <mica.devel@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] at_keyboard: fix unreliable key presses
Message-ID: <20191015115415.xfhuckiliguizp5p@tomti.i.net-space.pl>
References: <20191002214810.21347-1-mica.devel@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191002214810.21347-1-mica.devel@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Tue, 15 Oct 2019 11:54:27 -0000

On Wed, Oct 02, 2019 at 11:48:10PM +0200, Michael Bideau wrote:
> This patch fixes an issue that prevented the 'at_keyboard' module to work (for me).
>
> The cause is a bad/wrong return value in the function 'grub_at_keyboard_getkey()' in file 'grub-core/term/at_keyboard.c' at line 237.
>
> My symptoms were to have an unresponsive keyboard: keys needed to be pressed 10x and more to
> effectively be printed, sometimes generating multiple key presses (after 1 or 2 sec of no printing).
> Very problematic for typing passphrase in early stage (with GRUB_ENABLE_CRYPTODISK).
> When switching to 'console' terminal input, keyboard works perfectly.
> It also worked great with grub 2.02 packaged by Debian (2.02+dfsg1-20).
> It was not an output issue, but an input one.
>
> I've managed to analyse the issue and found where it came from: the following commit:
> ///////// commit /////////
> Commit: 216950a4eea1a1ead1c28eaca94e34ea2ef2ad19
> Author: Vladimir Serbinenko <phcoder@gmail.com>
> Date: Mon May 8 21:41:22 2017 +0200
>
> at_keyboard: Split protocol from controller code.
>
> On vexpress controller is different but protocol is the same, so reuse the code.
> ///////// end of commit /////////
>
> 3 lines where moved from the function 'fetch_key()' in file 'grub-core/term/at_keyboard.c', to the begining of function 'grub_at_keyboard_getkey()' (same file).
> But returning '-1' made sense when in function 'fetch_key()' but not anymore in function 'grub_at_keyboard_getkey()', which should return 'GRUB_TERM_NO_KEY'.
>
> I think it was just an incomplete cut-paste, missing a small manual correction.
> Better fix it.

Missing SOB. I can add it in behalf of you if it is not a problem
for you. And I will tweak a commit message a bit before committing.
Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

