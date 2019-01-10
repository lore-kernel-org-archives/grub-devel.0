Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ghWBn-0007QN-FD
	for mharc-grub-devel@gnu.org; Thu, 10 Jan 2019 03:59:47 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57891)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1ghWBh-0007Og-Ol
	for grub-devel@gnu.org; Thu, 10 Jan 2019 03:59:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1ghWBg-0004Xl-WA
	for grub-devel@gnu.org; Thu, 10 Jan 2019 03:59:41 -0500
Received: from mx2.suse.de ([195.135.220.15]:47922 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1ghWBg-0004XC-Os
	for grub-devel@gnu.org; Thu, 10 Jan 2019 03:59:40 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id CDE27AC4B;
	Thu, 10 Jan 2019 08:59:39 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
Mime-Version: 1.0 (1.0)
Subject: Re: Discuss support for the linux kernel's EFI Handover Protocol on
	x86 and ARM
From: Alexander Graf <agraf@suse.de>
X-Mailer: iPhone Mail (16B92)
In-Reply-To: <20190110081208.GA5021@mazu>
Date: Thu, 10 Jan 2019 09:59:38 +0100
Cc: grub-devel@gnu.org, Ard Biesheuvel <ard.biesheuvel@linaro.org>,
	Leif Lindholm <leif.lindholm@linaro.org>, Peter Jones <pjones@redhat.com>, 
	Matthew Garrett <mjg59@google.com>, Benjamin Brunner <bbrunner@suse.de>
Content-Transfer-Encoding: quoted-printable
Message-Id: <1CE00885-C88C-4D0C-B41C-3BBDDB65F716@suse.de>
References: <20190110081208.GA5021@mazu>
To: Michael Chang <mchang@suse.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Thu, 10 Jan 2019 08:59:46 -0000


> Am 10.01.2019 um 09:12 schrieb Michael Chang <mchang@suse.com>:
>=20
> Hi,
>=20
> With the advent of new verifier framework and shim lock protocol support
> to the grub's community, we are driving to the world of UEFI Secure
> Boot, well, almost ..
>=20
> There is a missing piece in the puzzle remaining, that is booting linux
> kernel via it's own EFI Handover Protocol's entry. Strictly speaking,
> the interface is not part of the UEFI Secure Boot, but we have to use it
> to avoid problem of using UEFI LoadImage Protocol, which will not work
> with shim and it's Machine Owner Key (MOK) as they are not part of
> firmware's KEK and db.

So really dumb question here: What if we didn't use the MS key? What if inst=
ead, we just provide a SUSE/openSUSE key and give customers the ability to s=
ign their own grub+Linux binaries?

Then we would only need to lobby with platform vendors to include our public=
 key in the delivered Keystore in parallel and everything would "just work".=


The only reason shim needs to provide its own key management is that on most=
 x86 systems, we (and customers) don't have control over the keystore, right=
? We can just push to not have that problem on ARM.

Am I missing anything?


Alex



