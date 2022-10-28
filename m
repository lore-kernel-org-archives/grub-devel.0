Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ooOu5-0002Bj-IA
	for mharc-grub-devel@gnu.org; Fri, 28 Oct 2022 08:56:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ooOu2-00027J-H3
 for grub-devel@gnu.org; Fri, 28 Oct 2022 08:56:03 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ooOu0-0000mx-KC
 for grub-devel@gnu.org; Fri, 28 Oct 2022 08:56:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56198 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2155834AbiJ1Mzy (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 28 Oct 2022 14:55:54 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 28 Oct 2022 14:55:52 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Cc: Glenn Washburn <development@efficientek.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Philip =?iso-8859-1?Q?M=FCller?= <philm@manjaro.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Bernhard Landauer <bernhard@manjaro.org>, Mark Wagie <mark@manjaro.org>
Subject: Re: [Regression] efi: Don't display a uefi-firmware entry if it's
 not supported
Message-ID: <20221028125552.iglltgikikozbudn@tomti.i.net-space.pl>
References: <9274cc62-1922-76c8-925b-b172389b6c3d@manjaro.org>
 <897c60aa-a254-09e3-9efa-a221cd58d2a9@manjaro.org>
 <jlgtu5tbi6e.fsf@redhat.com>
 <CADWks+bTwMYP4FUnxhOcAGjMF9BU2gdk1hzgDp7mginzTOs19A@mail.gmail.com>
 <20220905174947.2508aa72@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20220905174947.2508aa72@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 28 Oct 2022 12:56:04 -0000

On Mon, Sep 05, 2022 at 05:49:47PM -0500, Glenn Washburn wrote:
> On Wed, 31 Aug 2022 16:14:42 +0100
> Dimitri John Ledkov <dimitri.ledkov@canonical.com> wrote:
> > On Tue, 30 Aug 2022 at 21:22, Robbie Harwood <rharwood@redhat.com> wrote:
> > > Philip Müller <philm@manjaro.org> writes:
> > >
> > > >> Hello Robbie, hello Daniel,
> > > >>
> > > >> with the commit 26031d3b101648352e4e427f04bf69d320088e77
> > > >> 30_uefi-firmware will always call `fwsetup --is-supported' to check
> > > >> if the system supports EFI or not. However most installed grub
> > > >> versions on MBR don't support the '--is-supported' flag and crash the
> > > >> menu creation routine.
> > > >>
> > > >> Arch Linux is tracking the issue here: https://bugs.archlinux.org/task/75701
> > > >>
> > > >> What would be the best approach with older installations of grub via
> > > >> grub-install not having to reinstall grub to MBR as some users don't
> > > >> even know on how to install grub properly as that job a graphical
> > > >> installer does.
> > > >
> > > > Hi all,
> > >
> > > Adding grub-devel to CC.
> > >
> > > > I looked into the '30_uefi-firmware' changes a little more and also
> > > > commented my findings at the Arch-Bugtracker:
> > > > https://bugs.archlinux.org/task/75701#comment210684
> > > >
> > > > Before Menu changes we simply had this:
> > > >
> > > > ### BEGIN /etc/grub.d/30_uefi-firmware ###
> > > > menuentry 'UEFI Firmware Settings' $menuentry_id_option 'uefi-firmware' {
> > > >    fwsetup
> > > > }
> > > > ### END /etc/grub.d/30_uefi-firmware ###
> > > >
> > > > After Menu changes we went to that:
> > > >
> > > > ### BEGIN /etc/grub.d/30_uefi-firmware ###
> > > > fwsetup --is-supported
> > > > if [ "$grub_platform" = "efi" -a "$?" = 0 ]; then
> > > >    menuentry 'UEFI Firmware Settings' $menuentry_id_option 'uefi-firmware' {
> > > >      fwsetup
> > > >    }
> > > > fi
> >
> > above code looks buggy to me. As far as I understand fwsetup only
> > works on EFI grub_platform, and thus originally the menu entry and
> > fwsetup call was scoped under efi platform. thus there should be two
> > if conditions, not one:
> >
> > if [ "$grub_platform" = "efi" ]; then
> > fwsetup --is-supported
> > if [ "$?" = 0 ]; then
> > menuetry 'UEFI Firmware Settings' $menuentry_id_option 'uefi-firmware' {
> > fwsetup
> > }
> > fi
> > fi
>
> I agree there's a bug, but I don't think its what is mentioned. The bug
> is that $? is not set to 1 when a command does not exist. So in
> i386-pc, where there is no fwsetup, executing "fwsetup --is-supported"
> will fail because there is no command fwsetup. And $? should be set to
> 1 in this case, which would allow the existing code to work as expected.
>
> Even if we fix the bug I mention, I support the above suggested change
> because its easier to read.

I concur.

Dimitri, may I ask you to send a patch with fix as you suggested above?

Daniel

