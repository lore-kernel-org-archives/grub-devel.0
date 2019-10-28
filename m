Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iP8H5-0006H7-Ds
	for mharc-grub-devel@gnu.org; Mon, 28 Oct 2019 12:53:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44017)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iP8H1-0006B2-8q
 for grub-devel@gnu.org; Mon, 28 Oct 2019 12:53:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iP8Gz-0003I3-8T
 for grub-devel@gnu.org; Mon, 28 Oct 2019 12:53:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39385)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iP8Gc-00036f-8K
 for grub-devel@gnu.org; Mon, 28 Oct 2019 12:53:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41354 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1914583AbfJ1QxJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 28 Oct 2019 17:53:09 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 28 Oct 2019 17:53:07 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>,
 mjg59@google.com
Cc: Mathieu Trudel-Lapierre <mathieu.tl@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] tpm: Pass unknown error as non-fatal, but debug print
 the error we got
Message-ID: <20191028165307.4xjdg2kvfmagfee6@tomti.i.net-space.pl>
References: <20191025142754.1514-1-mathieu.trudel-lapierre@canonical.com>
 <CAF_rnBTmaYMpAK9SfRvv1t+HwpRznuctjKUK=34a3vJJZcQ3xQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAF_rnBTmaYMpAK9SfRvv1t+HwpRznuctjKUK=34a3vJJZcQ3xQ@mail.gmail.com>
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
X-List-Received-Date: Mon, 28 Oct 2019 16:53:46 -0000

Adding Matthew...

Matthew, whole thread is at [1].

Daniel

[1] https://lists.gnu.org/archive/html/grub-devel/2019-10/msg00103.html

On Fri, Oct 25, 2019 at 10:48:43AM -0400, Mathieu Trudel-Lapierre wrote:
> On Fri, Oct 25, 2019 at 10:28 AM Mathieu Trudel-Lapierre
> <mathieu.tl@gmail.com> wrote:
> >
> > Signed-off-by: Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>
> > Patch-Name: ubuntu-tpm-unknown-error-non-fatal.patch
> > ---
> >  grub-core/commands/efi/tpm.c | 12 ++++++++----
> >  1 file changed, 8 insertions(+), 4 deletions(-)
> >
>
> I see I omitted to explain why I'm proposing this.
>
> I've seen a couple of reports so far of issues with booting with TPM
> measurement enabled, when the firmware has TPM enabled, on some
> hardware.
>
> In particular, this has happened on a Dell laptop at Plumbers this
> year (an older model XPS15 IIRC), and a few different models of
> laptops/motherboards. Some report having a TPM, and some do not:
>
> HP EliteBook 820 G4 (Infineon SLB9670?)
> ASUS M32CD4-K motherboard (unknown)
> ASUS ROG GL553VE Laptop (unknown)
> ASUS ZenBook 3 UX390UA (unknown)
> ASUS Zenbook UX305FA (unspecified TPM)
> ASUS ZenBook UX303UA (unknown)
> ASUS 2O7HSV6 ??
>
> See https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1848892.
>
> Unfortunately the reports are not of great quality, but I'm starting
> to worry about what exactly is wrong, if it's really a firmware / TPM
> issue or a bug in the TPM code.
>
> For now, it seems like the best is to get more information as to what
> exactly the failure is (hence grub_dprintf()), and treating these
> errors as non-fatal so people can still boot.
>
> After briefly discussing this with others, it's not clear whether all
> the affected systems really do have a TPM, but they might still report
> in firmware that they do. Are we running into a case where the
> firmware wrongly reports there is a TPM, but fails to do any
> measurements?
>
> Kindly,
>
> --
>
> Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>
> Freenode: cyphermox, Jabber: mathieu.tl@gmail.com
> 4096R/65B58DA1 818A D123 0992 275B 23C2  CF89 C67B B4D6 65B5 8DA1

