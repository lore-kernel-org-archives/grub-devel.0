Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DtCgJ-0000Ie-CK
	for mharc-grub-devel@gnu.org; Thu, 14 Jul 2005 18:59:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DtCgE-0000Et-C7
	for grub-devel@gnu.org; Thu, 14 Jul 2005 18:59:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DtCgB-0000Cm-EK
	for grub-devel@gnu.org; Thu, 14 Jul 2005 18:59:44 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DtCgA-0000Bc-Ma
	for grub-devel@gnu.org; Thu, 14 Jul 2005 18:59:42 -0400
Received: from [217.12.11.33] (helo=smtp002.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DtCj4-0000kJ-DC
	for grub-devel@gnu.org; Thu, 14 Jul 2005 19:02:42 -0400
Received: (qmail 95270 invoked from network); 14 Jul 2005 22:54:16 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=3CnO0VrhLceJQcx8VnvUumRWHAbLnmeZq8HPM3I3sON29p+RJXinQVk+rXHm0VeqqosNg+Vz3sME659PsR+yozljAaiqXxTtiCCbvwnWA5hYZ3HtHMEuqXCE5Xb3wIzR9kX7/nj33igsx/4Yc4GMY+un+q2DdyhFuRb6M3cIW5k=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.181.30 with
	plain)
	by smtp002.mail.ukl.yahoo.com with SMTP; 14 Jul 2005 22:54:16 -0000
Message-ID: <42D6ED25.4030101@yahoo.fr>
Date: Fri, 15 Jul 2005 00:54:29 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D26452.3010706@yahoo.fr>
	<200507121258.40668.okuji@enbug.org>	<42D3B827.4090103@yahoo.fr>
	<87hdf0p4jy.fsf@student.han.nl>	<42D3C877.3040607@yahoo.fr>	<5b8d0feefaf6717dc015cc834de2da1b@penguinppc.org>	<877jfwowlo.fsf@student.han.nl>
	<42D41013.4040601@yahoo.fr>	<d27594e0ba2eaadbd0015b792c7a1bc5@penguinppc.org>	<87k6juadlg.fsf@student.han.nl>	<7f2f3597952c64ba8bb70f54ca34379f@penguinppc.org>	<87u0ix7lv1.fsf@student.han.nl>
	<c1cdc484351ac3077d73fd20e075dee8@penguinppc.org>
In-Reply-To: <c1cdc484351ac3077d73fd20e075dee8@penguinppc.org>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Subject: Re: common ieee1275 code
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 14 Jul 2005 22:59:49 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Hollis Blanchard wrote:
> "reboot" and "halt" commands are not specified by IEEE1275, so vary by
> implementation. For example, although "reset-all" works on both Mac and
> pSeries, "shut-down" doesn't work on pSeries. The odds of OpenBoot
> diverging here are pretty good.

Reboot is "reset-all" too, and shutdown is "power-off" (from OB v3
documentation). Tested on U1, U10, Sun blade 150.
Maybe could these be set with #define.

Something like :

kern/ieee1275/openfw.c :
[...]
#include <grub/machine/ieee1275.h>
[...]

include/grub/machine/ieee1275.h :
#define REBOOT "reset-all"
#define HALT "power-off"
[maybe others]

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC1u0lFEQoKRQyjtURArpfAKCIcw8pc+2ZYfI3pEjv5HkGQTMLigCcDy/Y
nU7GfthXExumgxVGoErbCe4=
=NOTX
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



