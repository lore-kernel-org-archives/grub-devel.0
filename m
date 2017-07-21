Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dYYyh-0006QV-Oc
	for mharc-grub-devel@gnu.org; Fri, 21 Jul 2017 10:32:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34566)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dYYye-0006Oi-GM
	for grub-devel@gnu.org; Fri, 21 Jul 2017 10:32:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dYYyb-0001qY-FR
	for grub-devel@gnu.org; Fri, 21 Jul 2017 10:32:24 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:33032)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dYYyb-0001op-22
	for grub-devel@gnu.org; Fri, 21 Jul 2017 10:32:21 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1798388AbdGUOcQ (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 21 Jul 2017 16:32:16 +0200
Date: Fri, 21 Jul 2017 16:32:16 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org, mjg59@srcf.ucam.org
Cc: keng-yu.lin@hpe.com, leif.lindholm@linaro.org
Subject: Re: Add TPM measured boot support
Message-ID: <20170721143216.GA861@router-fw-old.local.net-space.pl>
References: <20170705211957.116885-1-mjg59@google.com>
	<20170720224111.GA5619@srcf.ucam.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170720224111.GA5619@srcf.ucam.org>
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
X-List-Received-Date: Fri, 21 Jul 2017 14:32:25 -0000

On Thu, Jul 20, 2017 at 11:41:11PM +0100, Matthew Garrett wrote:
> On Wed, Jul 05, 2017 at 02:19:55PM -0700, Matthew Garrett wrote:
> > This patchset extends the verifier framework to support verifying commands
> > executed by Grub, and makes use of this to add support for measuring files
> > and commands executed by grub into the TPM on UEFI-based systems.
>
> Any feedback on this? Vladimir, are you planning on merging your

Will take a look next week (well, I was going to do some review this
week but still recovering after Xen conference). Sorry for delays.

> verifier branch?

Yes, we are going to merge this. Though we are still discussing some details.
Please be patient...

Daniel

