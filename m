Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPVkm-0007V3-VE
	for mharc-grub-devel@gnu.org; Wed, 21 Nov 2018 11:53:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54861)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPVkk-0007U9-BC
	for grub-devel@gnu.org; Wed, 21 Nov 2018 11:53:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPVkf-0001er-BP
	for grub-devel@gnu.org; Wed, 21 Nov 2018 11:53:26 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:56554)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gPVke-0001dM-VV
	for grub-devel@gnu.org; Wed, 21 Nov 2018 11:53:21 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57758 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1875400AbeKUQrT (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 21 Nov 2018 17:47:19 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 21 Nov 2018 17:47:16 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Matthew Garrett <mjg59@google.com>
Cc: dpsmith.dev@gmail.com, dpsmith@apertussolutions.com,
	The development of GNU GRUB <grub-devel@gnu.org>, flihp@twobit.us
Subject: Re: [PATCH V2 2/3] verifiers: Core TPM support
Message-ID: <20181121164716.uz6oar4wg367nh4m@tomti.i.net-space.pl>
References: <20181114232454.45350-1-matthewgarrett@google.com>
	<20181114232454.45350-2-matthewgarrett@google.com>
	<eee82a8a-d680-477e-34ba-6c3b44fff6ff@gmail.com>
	<CACdnJut=1Z=_qXWCLt4o9TDM+FM9VVK62Mi-D_33-HBbQXrH=w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CACdnJut=1Z=_qXWCLt4o9TDM+FM9VVK62Mi-D_33-HBbQXrH=w@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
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
X-List-Received-Date: Wed, 21 Nov 2018 16:53:27 -0000

On Tue, Nov 20, 2018 at 10:59:18AM +1100, Matthew Garrett wrote:
> On Mon, Nov 19, 2018 at 1:13 AM Daniel P. Smith <dpsmith.dev@gmail.com> wrote:
> >
> > It would be great if the TPM commands that are using EFI protocol and
> > exposed to TPM command module be name spaced under efi, e.g.
> > grub_efi_tpm_log_event. As I lay in a TIS implementation, I can mimic a
> > similar set of tis name spaced functions that can be #ifdef/#else (or
> > any other mechanism GRUB maintainer's would prefer) switched between EFI
> > and TIS.
>
> I'm a little confused - if it's #ifdefed then surely there's no
> namespace collision (because only one implementation can be built at
> once)? If the goal is to allow one binary to support multiple
> implementations then that's not impossible, but it's going to require
> runtime registration of TPM callbacks rather than simply namespacing
> stuff.

I have a feeling that both UEFI and TIS TPM implementations can coexists
together even on UEFI platform. Of course, AIUI, UEFI TPM should be default
if we play with TPM 2.0. TIS implementation should be used with TPM 1.2
or if UEFI is buggy and its hooks does not work well with TPM 2.0.
Does it make sense?

Daniel

