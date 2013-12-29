Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VxLl7-0007Wr-Kj
	for mharc-grub-devel@gnu.org; Sun, 29 Dec 2013 14:10:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45049)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ijc@hellion.org.uk>) id 1VxLl0-0007W6-PC
	for grub-devel@gnu.org; Sun, 29 Dec 2013 14:10:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ijc@hellion.org.uk>) id 1VxLkv-0005u1-3J
	for grub-devel@gnu.org; Sun, 29 Dec 2013 14:10:38 -0500
Received: from benson.vm.bytemark.co.uk ([212.110.190.137]:46863)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ijc@hellion.org.uk>) id 1VxLku-0005tx-RH
	for grub-devel@gnu.org; Sun, 29 Dec 2013 14:10:32 -0500
Received: from cpc22-cmbg14-2-0-cust482.5-4.cable.virginm.net ([86.6.25.227]
	helo=[192.168.1.164]) by benson.vm.bytemark.co.uk with esmtpsa
	(TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.72)
	(envelope-from <ijc@hellion.org.uk>)
	id 1VxLkt-0000fW-Qq; Sun, 29 Dec 2013 19:10:31 +0000
Message-ID: <1388344230.32105.26.camel@hastur.hellion.org.uk>
Subject: Re: [PATCH 0/7] arm-uboot: support for different RAM bases
From: Ian Campbell <ijc@hellion.org.uk>
To: grub-devel@gnu.org
Date: Sun, 29 Dec 2013 19:10:30 +0000
In-Reply-To: <1388342839.32105.25.camel@hastur.hellion.org.uk>
References: <1388342839.32105.25.camel@hastur.hellion.org.uk>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4-4+b1 
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 212.110.190.137
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
	Leif Lindholm <leif.lindholm@linaro.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 29 Dec 2013 19:10:44 -0000

On Sun, 2013-12-29 at 18:47 +0000, Ian Campbell wrote:
> (there is an
> unrelated issue on cubieboard2 relating to the scan for the uboot API
> signature, which I'm still investigating, but I hacked around it here
> and things worked fine otherwise). 

FYI: http://lists.denx.de/pipermail/u-boot/2013-December/169918.html

Ian.


