Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nIF6y-0004Ju-HC
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2022 14:28:12 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39826)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1nIF6x-0004IX-9y
 for grub-devel@gnu.org; Thu, 10 Feb 2022 14:28:11 -0500
Received: from [2620:101:f000:4901:c5c:0:caff:e12e] (port=57485
 helo=caffeine.csclub.uwaterloo.ca)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1nIF6v-0004pN-3H
 for grub-devel@gnu.org; Thu, 10 Feb 2022 14:28:11 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id 04960460811; Thu, 10 Feb 2022 14:28:06 -0500 (EST)
Date: Thu, 10 Feb 2022 14:28:06 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: How to boot Windows when Bitlocker enabled with key sealed in TPM
Message-ID: <YgVnRqTJkVTnKebn@csclub.uwaterloo.ca>
References: <CAJCQCtQFFYgrNy2yO8b3qm0F0cvKsUjojhz00GwmYeCABmEkfw@mail.gmail.com>
 <YgUl2cl+gFcGueY+@csclub.uwaterloo.ca>
 <CAJCQCtStVRoXQmgQv2k7hEYopXDstP=tSpUznMdJosS2qek+4g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJCQCtStVRoXQmgQv2k7hEYopXDstP=tSpUznMdJosS2qek+4g@mail.gmail.com>
From: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
X-Host-Lookup-Failed: Reverse DNS lookup failed for
 2620:101:f000:4901:c5c:0:caff:e12e (failed)
Received-SPF: pass client-ip=2620:101:f000:4901:c5c:0:caff:e12e;
 envelope-from=lsorense@csclub.uwaterloo.ca; helo=caffeine.csclub.uwaterloo.ca
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 10 Feb 2022 19:28:11 -0000

On Thu, Feb 10, 2022 at 11:46:33AM -0700, Chris Murphy wrote:
> On Thu, Feb 10, 2022 at 10:18 AM Lennart Sorensen
> <lsorense@csclub.uwaterloo.ca> wrote:
> >
> > On Mon, Feb 07, 2022 at 04:48:43PM -0700, Chris Murphy wrote:
> > > One idea I've heard floated is, having GRUB alter efivars such that
> > > BootNext is changed to do a one time boot of Windows, instead of using
> > > chainloader. If BIOS, use chainloader as now. If UEFI, set BootNext
> > > efi variable? This has the benefit of working even on UEFI systems
> > > which aren't BitLocker encrypted.
> > >
> > > Can GRUB modify efivars now? If not, what work would be needed to
> > > enable GRUB to modify efivars? Alternatives?
> >
> > I am pretty sure I have read of cases where systems used such low quality
> > flash for their UEFI variables that they broke after being written too
> > many times.  I think Ubuntu had a bug that caused it to rewrite some
> > UEFI variable ever boot that initially spotted the problem or something
> > like that.  Cheap flash is often 10000 writes or even less in some cases.
> >
> > But rewriting the variable each time you boot sounds like a "Don't do
> > that" thing.
> 
> Not every boot. Just when the user picks the Windows entry in the
> menu. Anyway, the death of NVRAM is orthogonal to the issue, which is
> that the current paradigm isn't working for newer systems. Eventually
> it'll be the common case. So is the idea to just leave it broken, or
> fix it? At a certain point it makes more sense to stop creating
> Windows boot entries if they're not going to work.
> 
> Also, systemd-boot is going to support BootNext.
> https://github.com/systemd/systemd/pull/22043/commits/661615a0afacee3545cde0a48286c0fef983f8fe

Well every time you boot windows counts as every boot.  Perhaps not
every boot of the system.  Still seems like way too often at least.

Secureboot combined with dual (or more) booting sure does seem like a
huge mess.

-- 
Len Sorensen

