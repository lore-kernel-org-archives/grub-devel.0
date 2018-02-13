Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1elXPw-0000x8-F9
	for mharc-grub-devel@gnu.org; Tue, 13 Feb 2018 05:02:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58422)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1elXPp-0000uo-UE
	for grub-devel@gnu.org; Tue, 13 Feb 2018 05:02:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1elXPl-0001v5-2x
	for grub-devel@gnu.org; Tue, 13 Feb 2018 05:02:21 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:44603)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1elXPk-0001tE-RH
	for grub-devel@gnu.org; Tue, 13 Feb 2018 05:02:16 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:DHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1elXPg-0027UU-W8>; Tue, 13 Feb 2018 11:02:13 +0100
Received: from suse-laptop.physik.fu-berlin.de ([160.45.32.140])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:DHE-RSA-AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1elXPg-0014F9-N1>; Tue, 13 Feb 2018 11:02:12 +0100
Subject: Re: LiMux GRUB-Patches
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Max Harmathy <max.harmathy@web.de>, phcoder@gmail.com
References: <0fe1f5fe-01b2-7db8-7f64-143880dcaefb@in.tum.de>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <6c65d608-53d3-73e6-a6dc-a110de409ee2@physik.fu-berlin.de>
Date: Tue, 13 Feb 2018 11:02:12 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <0fe1f5fe-01b2-7db8-7f64-143880dcaefb@in.tum.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 160.45.32.140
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
X-List-Received-Date: Tue, 13 Feb 2018 10:02:28 -0000

Hi Max!

On 02/13/2018 10:49 AM, Max Harmathy wrote:
> The main reason why we have a patched version is to restrict the
> fallback options using a password provided by the administrators (see
> attachment). The fallback options basically provide the possibility to
> drop to a root shell, which is not what you want on client systems in a
> large enterprise environment.

I'm pretty sure it also works with the default GRUB package.

> There is a way to set a password in the Ubuntu package. I haven't looked
> up in which way that mechanism comes from upstream grub or is added by
> debian/ubuntu. Anyway it lets you set a password for all the entries or
> for none. Thus we use the debian debconf mechanism to set a password for
> the fallback options only.

No, that's not what the password mechanism does, at least not the one
in the Debian package - I'm not sure whether this was patched in Debian
since I didn't check - but I am very confident that the password protection
in GRUB2 does exactly that: It allows booting the default entry but not
anything else.

We've been using it here at the physics department at FU Berlin (I'm
the SUSE guy you met who has his office here).

> We very much appreciate the proposal for adding a simple configuration
> interface as presented at FOSDEM. Please keep our use case in mind while
> developing. I guess every desktop distribution would benefit from it,
> since most of them have such fallback options.

Did you actually try setting a password without patch GRUB2? We
just added the following to /etc/grub.d/40_custom:

#!/bin/sh
exec tail -n +3 $0
# This file provides an easy way to add custom menu entries.  Simply type the
# menu entries you want to add after this comment.  Be careful not to change
# the 'exec tail' line above.

#Password Protection
set superusers="root"
password_pbkdf2 root grub.pbkdf2.sha512.10000.<password hash>

Adrian

-- 
  .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

