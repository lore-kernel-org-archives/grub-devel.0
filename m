Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gRfmp-0000U3-Pi
	for mharc-grub-devel@gnu.org; Tue, 27 Nov 2018 11:00:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59997)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gRfmm-0000R7-BM
	for grub-devel@gnu.org; Tue, 27 Nov 2018 11:00:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gRfmh-0001mH-Mz
	for grub-devel@gnu.org; Tue, 27 Nov 2018 11:00:28 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:41535)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gRfmf-0001iH-Ik
	for grub-devel@gnu.org; Tue, 27 Nov 2018 11:00:23 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37536 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1882381AbeK0QAH (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 27 Nov 2018 17:00:07 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 27 Nov 2018 17:00:01 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Matthew Garrett <mjg59@google.com>
Cc: dpsmith.dev@gmail.com, dpsmith@apertussolutions.com,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Philip Tricca <flihp@twobit.us>
Subject: Re: [PATCH V2 2/3] verifiers: Core TPM support
Message-ID: <20181127160001.pc6m3tp3htajft6o@tomti.i.net-space.pl>
References: <20181114232454.45350-1-matthewgarrett@google.com>
	<20181114232454.45350-2-matthewgarrett@google.com>
	<eee82a8a-d680-477e-34ba-6c3b44fff6ff@gmail.com>
	<CACdnJut=1Z=_qXWCLt4o9TDM+FM9VVK62Mi-D_33-HBbQXrH=w@mail.gmail.com>
	<20181121164716.uz6oar4wg367nh4m@tomti.i.net-space.pl>
	<CACdnJuvSpBYe9U5xjRJ5-Gw_7hGrAYgqv98jbmco86jbTTeqLQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CACdnJuvSpBYe9U5xjRJ5-Gw_7hGrAYgqv98jbmco86jbTTeqLQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Tue, 27 Nov 2018 16:00:30 -0000

On Mon, Nov 26, 2018 at 05:00:03PM +1100, Matthew Garrett wrote:
> On Mon, Nov 26, 2018 at 4:47 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > I have a feeling that both UEFI and TIS TPM implementations can coexists
> > together even on UEFI platform. Of course, AIUI, UEFI TPM should be default
> > if we play with TPM 2.0. TIS implementation should be used with TPM 1.2
> > or if UEFI is buggy and its hooks does not work well with TPM 2.0.
> > Does it make sense?
>
> The implementation here should work fine with TPM 1.2, so the only

Hmmm... IIRC UEFI interface only supports TPM 2.0. However, there is
a chance that I am missing something.

> reason to avoid the UEFI implementation is if it's buggy - but given
> current versions of Windows will use the TPM by default if it's
> available, I'd be surprised if there's any significant bugs in the
> wild. I'm not sure there's a real case where you'd have a TPM on a
> UEFI system without having working firmware support, and if you don't
> have the firmware support I don't know how you'd discover the TPM in
> the first place (eg, if it's on SPI we'd need a full SPI
> implementation in grub to talk to it)

OK, let's go ahead then. If at some point it come out that we need direct
communication with TPM then we can add it later.

Just please take into account my minor comments for v2.

Daniel

