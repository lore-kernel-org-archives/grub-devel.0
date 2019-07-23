Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hpznE-00039N-7e
	for mharc-grub-devel@gnu.org; Tue, 23 Jul 2019 14:45:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44824)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <cjwatson@ubuntu.com>) id 1hpznB-0002zl-NV
 for grub-devel@gnu.org; Tue, 23 Jul 2019 14:45:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <cjwatson@ubuntu.com>) id 1hpzn9-0003m9-Fz
 for grub-devel@gnu.org; Tue, 23 Jul 2019 14:45:41 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:49867)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1hpzn7-0003lY-Ot
 for grub-devel@gnu.org; Tue, 23 Jul 2019 14:45:38 -0400
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
 helo=riva.pelham.vpn.ucam.org)
 by youngberry.canonical.com with esmtpsa (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.76) (envelope-from <cjwatson@ubuntu.com>) id 1hpzn5-0000qN-IM
 for grub-devel@gnu.org; Tue, 23 Jul 2019 18:45:36 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
 by riva.pelham.vpn.ucam.org with esmtp (Exim 4.92)
 (envelope-from <cjwatson@ubuntu.com>) id 1hpzn4-0000yJ-8Y
 for grub-devel@gnu.org; Tue, 23 Jul 2019 19:45:34 +0100
Date: Tue, 23 Jul 2019 19:45:34 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: Grub2.02 installed with Pythin 3, boots Xen Dom0 but not Xen
 DomU-s
Message-ID: <20190723184534.GC2857@riva.ucam.org>
References: <CAKJd7RPjRQs45fyr7+1v7ZwYagJ-2V53tHoF1JnELjyo-y2ckw@mail.gmail.com>
 <CAEaD8JPai-8f28pkJVaOCvFKwbxXBS0zp-f-aipa41MDRe+kEw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JPai-8f28pkJVaOCvFKwbxXBS0zp-f-aipa41MDRe+kEw@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 91.189.89.112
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
X-List-Received-Date: Tue, 23 Jul 2019 18:45:43 -0000

On Sun, Jul 21, 2019 at 03:23:03PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Pygrub is not part of grub project.

Indeed.  I'd also recommend using GRUB's Xen platform instead of pygrub
if you can:

  https://wiki.xen.org/wiki/PvGrub2

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

