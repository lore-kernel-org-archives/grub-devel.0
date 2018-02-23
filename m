Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1epLUC-00065r-QO
	for mharc-grub-devel@gnu.org; Fri, 23 Feb 2018 17:06:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33440)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1epLUA-00064a-JO
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:06:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1epLU7-0007Xw-9D
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:06:34 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:48803)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1epLU7-0007TO-1g
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:06:31 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1epLU3-0000bX-3b>; Fri, 23 Feb 2018 23:06:27 +0100
Received: from p5dc15542.dip0.t-ipconnect.de ([93.193.85.66]
	helo=[192.168.178.74]) by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1epLU2-000mUT-SR>; Fri, 23 Feb 2018 23:06:27 +0100
Subject: Re: [PATCH] ieee1275: add nvme support within ofpath
To: Daniel Kiper <daniel.kiper@oracle.com>,
	Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org
References: <1519149434-38174-1-git-send-email-eric.snowberg@oracle.com>
	<20180220200105.GR20614@olila.local.net-space.pl>
	<20180223220249.GH20614@olila.local.net-space.pl>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <4fec6a70-62f4-0789-fdcb-3773a2b28ba0@physik.fu-berlin.de>
Date: Fri, 23 Feb 2018 23:06:26 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180223220249.GH20614@olila.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 93.193.85.66
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 130.133.4.66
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
X-List-Received-Date: Fri, 23 Feb 2018 22:06:35 -0000

On 02/23/2018 11:02 PM, Daniel Kiper wrote:
> Applied!

Woohooo \o/. Debian on sparc64 with a working GRUB is getting closer :-).

> FYI, this is last time when I sent commit confirmation.
> If I send one in the future then this will be rather
> exception than rule. So, if you receive my reviewed-by
> and patch is not committed in a week or two then it means
> that it fallen into abyss and you have to ping me.

The abyss a.k.a. Oracle's headquarters :D.

> Have a nice weekend,

Have a nice one, too!

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

