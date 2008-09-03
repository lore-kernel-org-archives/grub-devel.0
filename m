Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kaw6g-0004yb-4E
	for mharc-grub-devel@gnu.org; Wed, 03 Sep 2008 13:25:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kaw6d-0004vw-8G
	for grub-devel@gnu.org; Wed, 03 Sep 2008 13:25:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kaw6b-0004vU-Fn
	for grub-devel@gnu.org; Wed, 03 Sep 2008 13:25:22 -0400
Received: from [199.232.76.173] (port=38712 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kaw6b-0004vR-BC
	for grub-devel@gnu.org; Wed, 03 Sep 2008 13:25:21 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:57104)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Kaw6a-0006zD-Qx
	for grub-devel@gnu.org; Wed, 03 Sep 2008 13:25:21 -0400
Received: from [85.180.19.197] (e180019197.adsl.alicedsl.de [85.180.19.197])
	by mrelayeu.kundenserver.de (node=mrelayeu7) with ESMTP (Nemesis)
	id 0ML2xA-1Kaw6Z3YQD-00035W; Wed, 03 Sep 2008 19:25:20 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1220462612.23879.103.camel@localhost>
References: <48BD4C52.6040308@gmail.com>
	<1220367299.23879.15.camel@localhost> <48BD62BE.7090507@gmail.com>
	<1220373059.23879.25.camel@localhost> <48BD8847.9030502@gmail.com>
	<1220386216.23879.55.camel@localhost> <48BDBC96.3010602@gmail.com>
	<1220398682.23879.70.camel@localhost>  <48BEC43A.1000309@nic.fi>
	<1220462612.23879.103.camel@localhost>
Content-Type: text/plain; charset=UTF-8
Date: Wed, 03 Sep 2008 19:25:18 +0200
Message-Id: <1220462718.21922.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX1+zC/MVKcdAESPlUisXCwisrmYq3JO8gG4EftI
	JuMwVtam4I1XAg9VuqF0UNa89e2ehe1At41p+FQh9bZup0KCOY
	wzYBN8vEAiNaqFnss8sICZUu7hZ8+eY
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: Sendkey patch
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
X-List-Received-Date: Wed, 03 Sep 2008 17:25:23 -0000

Am Mittwoch, den 03.09.2008, 19:23 +0200 schrieb Javier Mart=C3=ADn:
>  * I doubt: is the current DL system in GRUB able to hand dependencies
> directly? In other words, is our "insmod" more like modprobe or Linux
> insmod? This affects the handling of "insmod drivemap" or "insmod
> sendkey" if preboot.mod is not loaded beforehand.

Urm /boot/grub/moddep.lst ?
I think grub2 is able to handle module dependencys.
Though I haven't bothered to check the code ;)

--=20
Felix Zielcke



