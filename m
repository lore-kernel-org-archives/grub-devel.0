Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ff2Gn-0004rx-86
	for mharc-grub-devel@gnu.org; Mon, 16 Jul 2018 08:06:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59426)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ff2Gk-0004rW-4h
	for grub-devel@gnu.org; Mon, 16 Jul 2018 08:06:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ff2Gg-0001M1-Vx
	for grub-devel@gnu.org; Mon, 16 Jul 2018 08:06:22 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:60178)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1ff2Gg-0001J4-J7
	for grub-devel@gnu.org; Mon, 16 Jul 2018 08:06:18 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1832399AbeGPMGM (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 16 Jul 2018 14:06:12 +0200
Date: Mon, 16 Jul 2018 14:06:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: dpsmith.dev@gmail.com
Cc: daniel.kiper@oracle.com, dkiper@net-space.pl,
	eric.snowberg@oracle.com, javierm@redhat.com, jonmccune@google.com,
	kanth.ghatraju@oracle.com, keng-yu.lin@hpe.com,
	konrad.wilk@oracle.com, leif.lindholm@linaro.org,
	mjg59@srcf.ucam.org, phcoder@gmail.com, philip.b.tricca@intel.com,
	ross.philipson@oracle.com, grub-devel@gnu.org
Subject: Re: TPM support within Grub2
Message-ID: <20180716120612.GA12081@router-fw-old.local.net-space.pl>
References: <f359d274-d2a8-7706-4e4d-b4a1b536e4f6@gmail.com>
	<20180702163508.GC1111@router-fw-old.local.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180702163508.GC1111@router-fw-old.local.net-space.pl>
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
X-List-Received-Date: Mon, 16 Jul 2018 12:06:23 -0000

On Mon, Jul 02, 2018 at 06:35:08PM +0200, Daniel Kiper wrote:
> Hi Daniel,
>
> On Sun, Jul 01, 2018 at 07:09:30PM -0400, Daniel P. Smith wrote:
> > Greetings,
> >
> > I have a measured boot implementation I have been working on that
> > introduces a DRTM relocator that I would like to eventually upstream.
> > This work does rely on the ability to access a TPM 1.2 chip from within
> > Grub2. I am aware of Matthew Garrett's pending patch to add core TPM
> > support[1] but that is limited to UEFI environments. My target
> > environment uses Coreboot with the TCG BIOS payload to launch the
> > environment. For TPM support I am using code picked out of the
> > TrustedGRUB2 fork[2]. As a precursor to upstreaming my DRTM relocator, I
> > would like to see if I could find a way to generically introduce TPM
> > support into Grub2 that support's Matthew's UEFI backend, TrustedGrub2's
> > TPM 1.2 raw I/O, as well as leave a path for TPM2 raw I/O. In both
> > implementations TPM support is include as an x86 device when in fact
> > they can also be found in ARM devices, which is on my wish list of
> > future devices I would like to support. With all of this in mind, I
> > wanted to open a discussion on the best way to implement generic TPM
> > support. In Matthew's approach TPM is implemented under
> > grub-core/commands while TrustedGRUB2 is split between grub-core/kern
> > and grub-core/tpm. IMHO TPM functionality should be divided into HW
> > interfaces, TPM command processing, and higher order TPM operations. If
> > the logic was segmented in this manner, what are other's opinions on
> > where segments of logic should reside within the Grub2 source tree?
> >
> >
> > [1] http://lists.gnu.org/archive/html/grub-devel/2017-07/msg00005.html
> > [2] https://github.com/Rohde-Schwarz-Cybersecurity/TrustedGRUB2

In general I am not against reorganization you are mentioning above.
Though I think that then you should rearange Matthew code and repost
it. Of course if Matthew does not object.

Another thing is the verifiers framework. It would be nice if you could
hook your work there. Though you have to remember about other users like
UEFI secure boot (https://lists.xen.org/archives/html/xen-devel/2017-07/msg00985.html;
I am going to revive work on this patch) or GPG signatures. So, please
take a look at that code at git://git.savannah.gnu.org/grub.git,
phcoder/verifiers branch. If it works for you I will post the patches,
with minor fixes and improvements which are worth doing, for review (of
course if Vladimir does not object). If you discover any issues with the
verifiers framework just drop me a line and then we will try to fix them.

And another thing... Could not we reuse Philip TPM 2.0 work in GRUB2 somehow?

Daniel

