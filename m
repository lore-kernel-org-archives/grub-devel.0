Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dzfNn-00038K-Mv
	for mharc-grub-devel@gnu.org; Wed, 04 Oct 2017 04:50:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50331)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dzfNl-00038A-MX
	for grub-devel@gnu.org; Wed, 04 Oct 2017 04:50:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1dzfNi-0002nN-Jp
	for grub-devel@gnu.org; Wed, 04 Oct 2017 04:50:21 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:37881)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1dzfNi-0002lV-Bh
	for grub-devel@gnu.org; Wed, 04 Oct 2017 04:50:18 -0400
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dzfNg-001SEw-CG>; Wed, 04 Oct 2017 10:50:16 +0200
Received: from charybdis-ext.suse.de ([195.135.221.2] helo=[149.44.171.159])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1dzfNg-0025Pn-5B>; Wed, 04 Oct 2017 10:50:16 +0200
Subject: Re: Maturity of GRUB on powerpc/ppc64?
To: Frank Scheiner <frank.scheiner@web.de>, grub-devel@gnu.org
Cc: "debian-powerpc@lists.debian.org" <debian-powerpc@lists.debian.org>
References: <f4126aa1-23c1-d149-1ca5-b7f9c33eb03d@physik.fu-berlin.de>
	<d902f1d1-5d7f-f6e0-0b94-3ce6a61b6721@web.de>
	<7c1e733c-e054-c30b-53de-97de9cf070c8@web.de>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <b80d282d-ee61-53f7-48b2-4923db201c7e@physik.fu-berlin.de>
Date: Wed, 4 Oct 2017 10:50:15 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.3.0
MIME-Version: 1.0
In-Reply-To: <7c1e733c-e054-c30b-53de-97de9cf070c8@web.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 195.135.221.2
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
X-List-Received-Date: Wed, 04 Oct 2017 08:50:22 -0000

On 10/02/2017 05:04 PM, Frank Scheiner wrote:
> As a follow-up to [1] but maybe better placed under the subject of this thread,
> the promised details for the Grub installation on an Xserve G4 with Debian Sid.

Thanks. Is there any specify reason why you aren't using grub-install?

If I remember correctly, most of the steps you went through above should
actually be performed by single invocation of grub-install which is what
debian-installer is doing as well.

Adrian

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

