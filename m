Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eEHKy-0002ph-4E
	for mharc-grub-devel@gnu.org; Mon, 13 Nov 2017 11:11:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57489)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1eEHKu-0002kO-ES
	for grub-devel@gnu.org; Mon, 13 Nov 2017 11:11:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1eEHKp-00061d-D1
	for grub-devel@gnu.org; Mon, 13 Nov 2017 11:11:48 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:35027)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1eEHKp-0005xn-5o
	for grub-devel@gnu.org; Mon, 13 Nov 2017 11:11:43 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1eEHKl-000o74-3v>; Mon, 13 Nov 2017 17:11:39 +0100
Received: from z6.physik.fu-berlin.de ([160.45.32.137])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1eEHKk-001wr2-U9>; Mon, 13 Nov 2017 17:11:39 +0100
Subject: Re: [PATCH] ls: prevent double open
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	Eric Snowberg <eric.snowberg@oracle.com>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <1508184672-164532-1-git-send-email-eric.snowberg@oracle.com>
	<20171017132224.GU7593@olila.local.net-space.pl>
	<D7488F39-7B24-4D25-A8EE-D6B381FA9E2B@oracle.com>
	<20171110213530.GQ12877@olila.local.net-space.pl>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <5c94393f-35a8-163c-25a3-a2993243b936@physik.fu-berlin.de>
Date: Mon, 13 Nov 2017 17:11:38 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.4.0
MIME-Version: 1.0
In-Reply-To: <20171110213530.GQ12877@olila.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Originating-IP: 160.45.32.137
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
X-List-Received-Date: Mon, 13 Nov 2017 16:11:49 -0000

On 11/10/2017 10:35 PM, Daniel Kiper wrote:
>> Ok, I’ll add a comment and submit a V2.
> 
> I was going to apply this today but have not found v2... :-(((
> If you post it I will apply it immediately.

I think Eric didn't send a V2 patch yet. But since the only difference
would be adding an additional explanatory comment, why not apply his
patch and then add the comment in another commit?

Or just apply his patch, add a comment and then commit it?

@Eric: What's your opinion?

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

