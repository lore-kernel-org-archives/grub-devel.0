Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1elzLy-0003mM-R8
	for mharc-grub-devel@gnu.org; Wed, 14 Feb 2018 10:52:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33833)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <steve@einval.com>) id 1elzLw-0003jP-Uo
	for grub-devel@gnu.org; Wed, 14 Feb 2018 10:52:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <steve@einval.com>) id 1elzLs-0006ay-3g
	for grub-devel@gnu.org; Wed, 14 Feb 2018 10:52:13 -0500
Received: from cheddar.halon.org.uk ([93.93.131.118]:40102)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <steve@einval.com>) id 1elz1e-0003xu-4Q
	for grub-devel@gnu.org; Wed, 14 Feb 2018 10:31:14 -0500
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.89)
	(envelope-from <steve@einval.com>)
	id 1elz1a-0001yJ-K7; Wed, 14 Feb 2018 15:31:10 +0000
Received: from steve by tack.mossbank.org.uk with local (Exim 4.89)
	(envelope-from <steve@einval.com>)
	id 1elz1E-00077U-SL; Wed, 14 Feb 2018 15:30:48 +0000
Date: Wed, 14 Feb 2018 15:30:48 +0000
From: Steve McIntyre <steve@einval.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Steve McIntyre <93sam@debian.org>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] Make grub-install check for errors from efibootmgr
Message-ID: <20180214153042.qfrv4wiedz6k2rz5@tack.einval.com>
References: <20180130174405.GA11729@router-fw-old.local.net-space.pl>
	<20180131214936.19655-1-steve@einval.com>
	<20180206152923.GA15664@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180206152923.GA15664@router-fw-old.local.net-space.pl>
X-attached: none
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 93.93.131.118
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
X-List-Received-Date: Wed, 14 Feb 2018 15:52:13 -0000

Apologies for the delayed response - just found this in the archives
but for some reason I never got it in my inbox. Weird... :-/

On Tue, Feb 06, 2018 at 04:29:23PM +0100, Daniel Kiper wrote:
>On Wed, Jan 31, 2018 at 09:49:36PM +0000, Steve McIntyre wrote:
>> Code is currently ignoring errors from efibootmgr, giving users
>> clearly bogus output like:
>>
>>         Setting up grub-efi-amd64 (2.02~beta3-4) ...
>>         Installing for x86_64-efi platform.
>>         Could not delete variable: No space left on device
>>         Could not prepare Boot variable: No space left on device
>>         Installation finished. No error reported.
>>
>> and then potentially unbootable systems. If efibootmgr fails,
>> grub-install should know that and report it!
>>
>> We've been using this patch in Debian now for some time, with no ill
>
>s/this/similar/? If you are OK I will change that during commit.

Yup, perfect. :-)

>If there are no objections I will commit this in a week or so.

Please...

-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
We don't need no education.
We don't need no thought control.


