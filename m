Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hpziy-0001AP-8T
	for mharc-grub-devel@gnu.org; Tue, 23 Jul 2019 14:41:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43899)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <cjwatson@ubuntu.com>) id 1hpziw-000173-5j
 for grub-devel@gnu.org; Tue, 23 Jul 2019 14:41:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <cjwatson@ubuntu.com>) id 1hpziu-0000qB-8P
 for grub-devel@gnu.org; Tue, 23 Jul 2019 14:41:18 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:49665)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1hpzit-0000lg-WC
 for grub-devel@gnu.org; Tue, 23 Jul 2019 14:41:16 -0400
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
 helo=riva.pelham.vpn.ucam.org)
 by youngberry.canonical.com with esmtpsa (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.76) (envelope-from <cjwatson@ubuntu.com>) id 1hpzir-0000YW-OO
 for grub-devel@gnu.org; Tue, 23 Jul 2019 18:41:13 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
 by riva.pelham.vpn.ucam.org with esmtp (Exim 4.92)
 (envelope-from <cjwatson@ubuntu.com>) id 1hpziq-0000sO-DW
 for grub-devel@gnu.org; Tue, 23 Jul 2019 19:41:12 +0100
Date: Tue, 23 Jul 2019 19:41:12 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] 30_os-prober: Provide GRUB_OS_PROBER_DISABLE_DEBUG
Message-ID: <20190723184112.GB2857@riva.ucam.org>
References: <20190715092821.10128-1-mchang@suse.com>
 <20190715162654.GA3712@riva.ucam.org> <20190716072819.GA32066@mazu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190716072819.GA32066@mazu>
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
X-List-Received-Date: Tue, 23 Jul 2019 18:41:19 -0000

On Tue, Jul 16, 2019 at 07:28:32AM +0000, Michael Chang wrote:
> What about changing the os-prober default to disable the debug output ?

I haven't thought about it in detail, but that seems reasonable enough.
Could you file a bug report against os-prober in Debian?

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

