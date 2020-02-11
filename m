Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j1dTy-0001bX-IQ
	for mharc-grub-devel@gnu.org; Tue, 11 Feb 2020 16:54:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:46296)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j1dTw-0001b1-LB
 for grub-devel@gnu.org; Tue, 11 Feb 2020 16:54:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j1dTv-0003ei-I0
 for grub-devel@gnu.org; Tue, 11 Feb 2020 16:54:12 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:33820)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j1dTv-0003ak-6T
 for grub-devel@gnu.org; Tue, 11 Feb 2020 16:54:11 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56272 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1942577AbgBKVyB (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 11 Feb 2020 22:54:01 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 11 Feb 2020 22:53:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 gmazyland@gmail.com, leif@nuviainc.com, agraf@csgraf.de,
 pjones@redhat.com, mjg59@google.com, phcoder@gmail.com
Subject: Re: [PATCH 0/5] Support Argon2 KDF in LUKS2
Message-ID: <20200211215359.m7dpfsq45zssqvtq@tomti.i.net-space.pl>
References: <cover.1580998938.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1580998938.git.ps@pks.im>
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
X-List-Received-Date: Tue, 11 Feb 2020 21:54:13 -0000

Adding Milan, Leif, Alex, Peter, Mathew and Vladimir.

On Thu, Feb 06, 2020 at 03:27:28PM +0100, Patrick Steinhardt wrote:
> Hi,
>
> as promised back when LUKS2 support was merged, here's the code that
> enables decrypting LUKS2 partitions that use Argon2 as their key derival
> function. Most of this is simple legwork, but I expect two things to be
> potentially controversial:
>
>     - I've changed how EFI allocates memory. On my test systems, I was
>       only able to allocate roughly 800MB, which isn't enough for the
>       default of 1GB memory parameter that cryptsetup uses with Argon2.
>       Instead of taking a quarter of available memory, we now take half
>       of it, which amounts to ~1.6GB on 32 bit systems.

That is huge for the bootloader. What about systems with less than 3 GiB of RAM?
Could we reduce amount of RAM required by Argon2?

>     - The import of Argon2 itself. I've imported code from the
>       cryptsetup project, but I've modified it quite a bit to fit into

Milan mentioned something about libgcrypt. Milan, when the Argon2 code
may land in libgcrypt?

>       GRUB's codebase. This included both stripping off unneeded
>       functionality as well as converting the code to use our own coding

Stripping unneeded functionality is OK. However, I think that it does
not make sense to convert coding style to the GRUB one. Especially if we
do not do that for other modules. So, I would leave coding style in
Argon2 module as is and save your precious minutes for something more
productive... ;-)

>       style. While it makes importing upstream fixes harder, I'd argue
>       the code is still very similar in its structure and thus
>       backporting should be easy enough.
>
> Anyway. With these changes I'm able to successfully decrypt LUKS2
> partitions making use of either PBKDF2, Argon2i or Argon2id.

I will take deeper dive into the code if we hammer out things listed above.

Daniel

