Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jJCqa-00065R-Lf
	for mharc-grub-devel@gnu.org; Tue, 31 Mar 2020 05:06:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34074)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jJCqX-00065A-GS
 for grub-devel@gnu.org; Tue, 31 Mar 2020 05:06:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jJCqW-0008Gh-99
 for grub-devel@gnu.org; Tue, 31 Mar 2020 05:06:09 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:53407 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1jJCqV-0008EV-DX
 for grub-devel@gnu.org; Tue, 31 Mar 2020 05:06:07 -0400
Received: from [192.168.178.35] (unknown [88.130.155.51])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id EECB520643C52;
 Tue, 31 Mar 2020 11:06:03 +0200 (CEST)
Subject: Re: Native NVMe driver
To: =?UTF-8?Q?Christian_E=2e_J=c3=b8rgensen?= <cj+grub-devel@engelsted.org>
References: <CADjYd4xo+7KycN4EpeW0xwFTiNc1ha=Ydih86F-RYv-N3r5Agg@mail.gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <eea9c493-fedb-76bb-150a-16cd362d2b97@molgen.mpg.de>
Date: Tue, 31 Mar 2020 11:06:03 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <CADjYd4xo+7KycN4EpeW0xwFTiNc1ha=Ydih86F-RYv-N3r5Agg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 141.14.17.11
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
X-List-Received-Date: Tue, 31 Mar 2020 09:06:10 -0000

Dear Christian,


Am 31.03.20 um 00:40 schrieb Christian E. J=C3=B8rgensen:
> Am I correct in assuming that GRUB relies on something like a BIOS for
> support of NVMe devices? I'm running coreboot with GRUB as the payload
> (on amd64 hardware) and GRUB does not seem to detect my NVMe device.
>=20
> If I use SeaBIOS instead of GRUB as the coreboot payload, then SeaBIOS
> detects the NVMe device without issue.

Yes, you are correct. Besides example implementations in SeaBIOS and=20
Linux, there is also one for libpayload [1]. It=E2=80=99d be awesome if y=
ou gave=20
it a shot to implement one.


Kind regards,

Paul


[1]: https://review.coreboot.org/c/coreboot/+/33582

