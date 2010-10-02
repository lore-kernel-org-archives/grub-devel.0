Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P27Ho-00012X-SN
	for mharc-grub-devel@gnu.org; Sat, 02 Oct 2010 14:58:20 -0400
Received: from [140.186.70.92] (port=50831 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P27Hl-000128-4B
	for grub-devel@gnu.org; Sat, 02 Oct 2010 14:58:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1P27Hk-0000i3-5M
	for grub-devel@gnu.org; Sat, 02 Oct 2010 14:58:16 -0400
Received: from smtp-out4.iol.cz ([194.228.2.92]:33619)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1P27Hk-0000hq-0I
	for grub-devel@gnu.org; Sat, 02 Oct 2010 14:58:16 -0400
Received: from antivir6.iol.cz (unknown [192.168.30.215])
	by smtp-out4.iol.cz (Postfix) with ESMTP id 38BDBCE4166
	for <grub-devel@gnu.org>; Sat,  2 Oct 2010 18:58:13 +0000 (UTC)
Received: from localhost (antivir6.iol.cz [127.0.0.1])
	by antivir6.iol.cz (Postfix) with ESMTP id 1F379720057
	for <grub-devel@gnu.org>; Sat,  2 Oct 2010 20:58:13 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir6.iol.cz ([127.0.0.1])
	by localhost (antivir6.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id oMSL3NzpbmP1 for <grub-devel@gnu.org>;
	Sat,  2 Oct 2010 20:58:13 +0200 (CEST)
Received: from port7.iol.cz (unknown [192.168.30.97])
	by antivir6.iol.cz (Postfix) with ESMTP id F178E720055
	for <grub-devel@gnu.org>; Sat,  2 Oct 2010 20:58:12 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AuQMANMdp0xVRnXk/2dsb2JhbAAHgxeBAdBIkU+BIoMudAQ
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port7.iol.cz with ESMTP; 02 Oct 2010 20:58:12 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4CA62964.2000402@gmail.com>
References: <20100921183525.GP21862@riva.ucam.org>
	<20100923130819.GV21862@riva.ucam.org>	<1285273648.6015.30.camel@pracovna>
	<4CA58F52.4040404@gmail.com> <1285945650.6460.15.camel@pracovna>
	<4CA62964.2000402@gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Sat, 02 Oct 2010 20:58:11 +0200
Message-Id: <1286045891.6517.4.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: [PATCH] Trunk: usbtrans.c - wrong max packet size for
	bulk	transfer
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
X-List-Received-Date: Sat, 02 Oct 2010 18:58:18 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:=20
> > Hi,
> > there is corrected patch (with sizeof and -p) for review before going=
 to
> > trunk.
> > Regards
> > Ales
> >
> >  =20
> Go ahead

Done, revision 2873.



