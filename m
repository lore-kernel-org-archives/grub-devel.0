Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R3t14-0001T0-Is
	for mharc-grub-devel@gnu.org; Wed, 14 Sep 2011 13:12:54 -0400
Received: from eggs.gnu.org ([140.186.70.92]:56456)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mario_limonciello@dell.com>) id 1R3t0z-0001Pq-TP
	for grub-devel@gnu.org; Wed, 14 Sep 2011 13:12:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mario_limonciello@dell.com>) id 1R3t0v-000569-Bq
	for grub-devel@gnu.org; Wed, 14 Sep 2011 13:12:49 -0400
Received: from ausc60ps301.us.dell.com ([143.166.148.206]:58165)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mario_limonciello@dell.com>) id 1R3t0v-00050W-5o
	for grub-devel@gnu.org; Wed, 14 Sep 2011 13:12:45 -0400
X-Loopcount0: from 10.9.160.253
Message-ID: <4E70E08C.4040807@dell.com>
Date: Wed, 14 Sep 2011 12:12:44 -0500
From: Mario Limonciello <mario_limonciello@dell.com>
Organization: Dell Inc.
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:5.0) Gecko/20110627 Thunderbird/5.0
MIME-Version: 1.0
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: Merge request: more-mingw32-support
References: <4E66CB26.5050900@dell.com>
In-Reply-To: <4E66CB26.5050900@dell.com>
X-Enigmail-Version: 1.2
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 143.166.148.206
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
X-List-Received-Date: Wed, 14 Sep 2011 17:12:51 -0000


-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

On 09/06/2011 08:38 PM, Mario Limonciello wrote:
> Hello,
>
> I've assembled a small collection of patches that get mingw support a little bit futher along, particularly for grub-setup. With these patches i'm able to build a MinGW target by:
>
> # ./autogen.sh
> # CC=i586-mingw32msvc-gcc ./configure --host=i586-mingw32msvc
> # cd grub-core/gnulib && make > /dev/null && cd ../..
> # make grub_script.tab.h grub_script.yy.h grub-setup.exe
>
> The collection is at this URL :
> https://code.launchpad.net/~superm1/grub/more-mingw32-support
> And can be merged from lp:~superm1/grub/more-mingw32-support
>
> Specifically here are links for the individual patches:
> http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision/3423
> http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision/3424
> http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision/3425
> http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision/3426
> http://bazaar.launchpad.net/~superm1/grub/more-mingw32-support/revision/3427
>
> If requested, i'll be happy to resend all of these as individual patches to the mailing list as well.
>
> Thanks,
>
>
Hello,

Can I get some feedback on this merge request?

Thanks,
- -- 
Mario Limonciello
Linux Engineer
Dell | OS Engineering
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iEYEARECAAYFAk5w4IIACgkQ2CrZjkA73YtoSACfZQN5H4CIRNECh+bxqmKoexhT
hNMAn002qGKGhvgPA2jzwNG2DJ3a/SYa
=jmuo
-----END PGP SIGNATURE-----


