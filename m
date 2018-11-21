Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPT9k-0005gb-4x
	for mharc-grub-devel@gnu.org; Wed, 21 Nov 2018 09:07:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47902)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPT9c-0005fw-Lh
	for grub-devel@gnu.org; Wed, 21 Nov 2018 09:07:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPT9W-0007oV-IA
	for grub-devel@gnu.org; Wed, 21 Nov 2018 09:06:56 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:55946)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gPT9W-0007ko-3e
	for grub-devel@gnu.org; Wed, 21 Nov 2018 09:06:50 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57600 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1858490AbeKUOGp (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 21 Nov 2018 15:06:45 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 21 Nov 2018 15:06:41 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: mchang@suse.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3] verifiers: fix double close on pgp's sig file
	descriptor
Message-ID: <20181121140641.u2z3kcfqfyxzkror@tomti.i.net-space.pl>
References: <20181120111537.GA11400@mazu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181120111537.GA11400@mazu>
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
X-List-Received-Date: Wed, 21 Nov 2018 14:07:03 -0000

On Tue, Nov 20, 2018 at 07:15:37PM +0800, Michael Chang wrote:
> An error emerged as when I was tesing the verifiers branch, so instead
> of putting it in pgp prefix, the verifiers is used to reflect what the
> patch is based on.
>
> While running verify_detached, grub aborts with error.
>
> verify_detached /@/.snapshots/1/snapshot/boot/grub/grub.cfg
> /@/.snapshots/1/snapshot/boot/grub/grub.cfg.sig
>
> alloc magic is broken at 0x7beea660: 0
> Aborted. Press any key to exit.
>
> The error is caused by sig file desciptor been closed twice, first time
> in grub_verify_signature() to which it is passed as parameter. Second in
> grub_cmd_verify_signature() or in whichever opens the sig file
> decriptor. The second close is not consider as bug to me either, as in
> common rule of what opens a file has to close it to avoid file
> descriptor leakage.
>
> Afterall the design of grub_verify_signature() makes it diffcult to keep
> a good trace on opened file descriptor from it's caller. Let's refine
> the application interface to accept file path rather than descriptor, in
> this way the caller doesn't have to care about closing the descriptor by
> delegating it to grub_verify_signature() with full tracing to opened
> file descriptor by itself.
>
> Also making it clear that sig descriptor is not referenced in error
> returning path of grub_verify_signature_init(), so it can be closed
> directly by it's caller. This also makes delegating it to
> grub_pubkey_close() infeasible to help in relieving file descriptor
> leakage as it has to depend on uncertainty of ctxt fields in error
> returning path.
>
> Signed-off-by: Michael Chang <mchang@suse.com>

Pushed! Thanks a lot!

Daniel

