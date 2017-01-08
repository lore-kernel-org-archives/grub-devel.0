Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cQ7gD-0007MU-HT
	for mharc-grub-devel@gnu.org; Sun, 08 Jan 2017 02:14:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51200)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wbx@openadk.org>) id 1cQ7gA-0007MO-Qn
	for grub-devel@gnu.org; Sun, 08 Jan 2017 02:14:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wbx@openadk.org>) id 1cQ7g9-0004Fe-Ek
	for grub-devel@gnu.org; Sun, 08 Jan 2017 02:14:10 -0500
Received: from helium.openadk.org ([2a00:1828:2000:679::23]:34528)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <wbx@openadk.org>) id 1cQ7g9-0004FR-86
	for grub-devel@gnu.org; Sun, 08 Jan 2017 02:14:09 -0500
Received: by helium.openadk.org (Postfix, from userid 1000)
	id 51D92100BB; Sun,  8 Jan 2017 08:14:07 +0100 (CET)
Date: Sun, 8 Jan 2017 08:14:07 +0100
From: Waldemar Brodkorb <wbx@openadk.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: sgi O2 supported?
Message-ID: <20170108071407.GV1913@waldemar-brodkorb.de>
References: <20170107193419.GT1913@waldemar-brodkorb.de>
	<CAEaD8JNH85s2FGWX_jFnu+VZqwO8-WFqpAQxOBjW_btE+1F9FA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAEaD8JNH85s2FGWX_jFnu+VZqwO8-WFqpAQxOBjW_btE+1F9FA@mail.gmail.com>
X-Operating-System: Linux 3.16.0-4-amd64 x86_64
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1828:2000:679::23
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
X-List-Received-Date: Sun, 08 Jan 2017 07:14:12 -0000

Hi Vladimir,
Vladimir 'phcoder' Serbinenko wrote,

> Can you send me an image (of any bootloade) that boots? We can then try another
> address then

http://debug.openadk.org/arc/

The arcboot.ip32 is for SGI O2, the arcboot.ip22 for SGI Indy.
The arcboot.ip32 at least executes fine on my SGI O2. (it is MIPS32
binary)
I need to check if ARCS can execute arcboot compiled to ELF64
binary.

best regards
 Waldemar
 

