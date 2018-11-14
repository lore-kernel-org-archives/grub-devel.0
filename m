Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMyIC-0007GF-0r
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 11:45:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49737)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gMyI9-0007CH-Fd
	for grub-devel@gnu.org; Wed, 14 Nov 2018 11:45:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gMyI4-0005lf-E9
	for grub-devel@gnu.org; Wed, 14 Nov 2018 11:45:25 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:40271)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gMyI2-0005ix-Hs
	for grub-devel@gnu.org; Wed, 14 Nov 2018 11:45:20 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45240 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1880028AbeKNQpP (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 14 Nov 2018 17:45:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 14 Nov 2018 17:45:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Matthew Garrett <matthewgarrett@google.com>
Cc: grub-devel@gnu.org, Matthew Garrett <mjg59@google.com>
Subject: Re: [PATCH 1/3] verifiers: Verify commands executed by grub
Message-ID: <20181114164512.pqwt25qx4wyq7xd3@tomti.i.net-space.pl>
References: <20181109234103.207730-1-matthewgarrett@google.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181109234103.207730-1-matthewgarrett@google.com>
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
X-List-Received-Date: Wed, 14 Nov 2018 16:45:26 -0000

On Fri, Nov 09, 2018 at 03:41:01PM -0800, Matthew Garrett wrote:
> From: Matthew Garrett <mjg59@google.com>
>
> Pass all commands executed by grub to the verifiers layer. Most
> verifiers will ignore this, but some (such as the TPM verifier) want to
> be able to measure and log each command executed in order to ensure that
> the boot state is as expected.

Except lack of SOB patch LGTM. May I add your SOB before pushing this
patch. Or you can repost it with
  Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

