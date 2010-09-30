Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1Q0Y-0005U2-QN
	for mharc-grub-devel@gnu.org; Thu, 30 Sep 2010 16:45:38 -0400
Received: from [140.186.70.92] (port=36989 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1Q0V-0005SZ-GO
	for grub-devel@gnu.org; Thu, 30 Sep 2010 16:45:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1P1Q0U-0001rR-1O
	for grub-devel@gnu.org; Thu, 30 Sep 2010 16:45:35 -0400
Received: from smtp-out4.iol.cz ([194.228.2.92]:57406)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1P1Q0T-0001r7-Ir
	for grub-devel@gnu.org; Thu, 30 Sep 2010 16:45:33 -0400
Received: from antivir6.iol.cz (unknown [192.168.30.215])
	by smtp-out4.iol.cz (Postfix) with ESMTP id BEA82CE40E7
	for <grub-devel@gnu.org>; Thu, 30 Sep 2010 20:45:31 +0000 (UTC)
Received: from localhost (antivir6.iol.cz [127.0.0.1])
	by antivir6.iol.cz (Postfix) with ESMTP id AC42C720058
	for <grub-devel@gnu.org>; Thu, 30 Sep 2010 22:45:31 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir6.iol.cz ([127.0.0.1])
	by localhost (antivir6.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id 4PUBEQ6rHyrJ for <grub-devel@gnu.org>;
	Thu, 30 Sep 2010 22:45:31 +0200 (CEST)
Received: from port8.iol.cz (unknown [192.168.30.90])
	by antivir6.iol.cz (Postfix) with ESMTP id 88A71720057
	for <grub-devel@gnu.org>; Thu, 30 Sep 2010 22:45:31 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AqEMAG+TpExVRnXk/2dsb2JhbAAHgxiBAdQbkiWBIoMudAQ
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port8.iol.cz with ESMTP; 30 Sep 2010 22:45:31 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4CA4E6F8.5020404@gmail.com>
References: <4C7519E8.90907@gmail.com> <20100826230527.GA26246@pina.cat>
	<4C76F58D.6020304@gmail.com> <1282995082.14285.4.camel@pracovna>
	<4C7AF2BB.2040606@gmail.com> <4C7AF7E1.7020204@gmail.com>
	<1283551348.27688.89.camel@pracovna>	<1283621655.4824.25.camel@pracovna>
	<1284312512.5714.83.camel@pracovna>	<1284378479.13334.53.camel@pracovna>
	<1284401606.5929.3.camel@pracovna> <1284530296.6578.24.camel@pracovna>
	<4C95F825.9050603@gmail.com> <1285100318.2112.13.camel@pracovna>
	<1285276406.4964.9.camel@pracovna>  <4CA4E6F8.5020404@gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Thu, 30 Sep 2010 22:45:30 +0200
Message-Id: <1285879530.4657.4.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: Trunk: boot problem - unaligned pointer 0x...
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 30 Sep 2010 20:45:37 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> > Unfortunately, I cannot simply debug this problem, because when I set
> > for example "all" into debug variable, problem does not happen and bo=
ot
> > is processed normally... :-(
> >
> >  =20
> It's a typical syndrom of memory corruption. I fixed few memory misusag=
e
> in trunk. Could you retest?

Done. Your corrections were successful, GRUB boots OK on my machines
now.

Regards
Ales



