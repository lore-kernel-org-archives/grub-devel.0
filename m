Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S02S5-0007Mj-K9
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 22:01:09 -0500
Received: from eggs.gnu.org ([140.186.70.92]:45404)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1S02S0-0007Ma-Bh
	for grub-devel@gnu.org; Tue, 21 Feb 2012 22:01:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1S02Rx-0006Cn-UL
	for grub-devel@gnu.org; Tue, 21 Feb 2012 22:01:03 -0500
Received: from che.mayfirst.org ([209.234.253.108]:60127)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkg@fifthhorseman.net>) id 1S02Rx-0006Cf-KY
	for grub-devel@gnu.org; Tue, 21 Feb 2012 22:01:01 -0500
Received: from [192.168.13.75] (lair.fifthhorseman.net [108.58.6.98])
	by che.mayfirst.org (Postfix) with ESMTPSA id 2841EF970
	for <grub-devel@gnu.org>; Tue, 21 Feb 2012 22:00:57 -0500 (EST)
Message-ID: <4F445A7B.9050209@fifthhorseman.net>
Date: Tue, 21 Feb 2012 22:01:15 -0500
From: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
User-Agent: Mozilla/5.0 (X11; Linux i686; rv:9.0) Gecko/20120125 Icedove/9.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: cruft left over from "make uninstall" [was: failed to build bzr head
	on powerpc (ieee1275)]
References: <87aa4biwp1.fsf@pip.fifthhorseman.net>
	<CAJ0EP40JhujEzMPR5ED0Qs24p1p_LJZpeLHRvP9Az4uwswkWmw@mail.gmail.com>
In-Reply-To: <CAJ0EP40JhujEzMPR5ED0Qs24p1p_LJZpeLHRvP9Az4uwswkWmw@mail.gmail.com>
X-Enigmail-Version: 1.3.4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 209.234.253.108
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
X-List-Received-Date: Wed, 22 Feb 2012 03:01:08 -0000

On 02/21/2012 09:30 PM, Mike Gilbert wrote:
> I ran into that myself this weekend. Solution: regenerate POTFILES.in.
> 
> find . -name '*.c' -print | sort > po/POTFILES.in

Thanks, that did indeed let the build complete.

i completed building it as a non-privileged user, and then as the
superuser, i did:

 make install
 make uninstall

That appears to have left a few files in /usr/local that i think it
shouldn't have.  I think the uninstall target might have drifted a bit:

0 root@hollywood:/home/dkg/src/grub/grub# find /usr/local/  | grep grub
/usr/local/lib/grub
/usr/local/lib/grub/powerpc-ieee1275
/usr/local/etc/grub.d
/usr/local/share/grub
/usr/local/share/grub/widthspec.h
/usr/local/share/grub/ascii.pf2
/usr/local/share/grub/unicode.pf2
/usr/local/share/grub/euro.pf2
/usr/local/share/grub/ascii.h
0 root@hollywood:/home/dkg/src/grub/grub#

	--dkg

