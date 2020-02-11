Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j1dX7-0003Nq-76
	for mharc-grub-devel@gnu.org; Tue, 11 Feb 2020 16:57:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51412)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j1dX4-0003Kq-OD
 for grub-devel@gnu.org; Tue, 11 Feb 2020 16:57:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j1dX3-0008Px-QM
 for grub-devel@gnu.org; Tue, 11 Feb 2020 16:57:26 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:33833)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j1dX3-0008MP-EF
 for grub-devel@gnu.org; Tue, 11 Feb 2020 16:57:25 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56276 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1942788AbgBKV5X (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 11 Feb 2020 22:57:23 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 11 Feb 2020 22:57:21 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Workaround Profi_GMan <Profi_GMan@outlook.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: Volume keys in grub2
Message-ID: <20200211215721.ivgjihltzca6vkwy@tomti.i.net-space.pl>
References: <SL2PR04MB3451F45F79FFFDF016DEEAAAE4190@SL2PR04MB3451.apcprd04.prod.outlook.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SL2PR04MB3451F45F79FFFDF016DEEAAAE4190@SL2PR04MB3451.apcprd04.prod.outlook.com>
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
X-List-Received-Date: Tue, 11 Feb 2020 21:57:27 -0000

On Mon, Feb 10, 2020 at 09:17:18AM +0000, Workaround Profi_GMan wrote:
> Hello!
> As far as I see, the volume keys are mapped to the normal "up" and "down" keys and they function just as up and down keys. So my aim to make them recognized as different keys so I can adjust each of them separately (I want the volume up key to function as the enter key, but I want the normal down key function as down key).
> So how do I do it?

I think that it would be better if you try to treat simultaneous press of
<UP> and <DOWN> keys as <Enter> key.

Daniel

