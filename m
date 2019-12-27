Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ikhgI-0005KC-5L
	for mharc-grub-devel@gnu.org; Thu, 26 Dec 2019 23:56:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:58836)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <Manfred.Haertel@rz-online.de>) id 1ikhgF-0005Jn-Dk
 for grub-devel@gnu.org; Thu, 26 Dec 2019 23:56:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <Manfred.Haertel@rz-online.de>) id 1ikhgE-0003WH-5L
 for grub-devel@gnu.org; Thu, 26 Dec 2019 23:56:55 -0500
Received: from mx2.isp.ktk.de ([2a02:1628:0:c004::229]:38521)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <Manfred.Haertel@rz-online.de>)
 id 1ikhgD-0003V9-WA
 for grub-devel@gnu.org; Thu, 26 Dec 2019 23:56:54 -0500
Received: from donald.local (p57B656A3.dip0.t-ipconnect.de [87.182.86.163])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by mx2.isp.ktk.de (Postfix) with ESMTPSA id 47kZL754Rhz11cx
 for <grub-devel@gnu.org>; Fri, 27 Dec 2019 05:56:47 +0100 (CET)
Received: from [192.168.1.13] (work.donald.local [192.168.1.13])
 by donald.local (Postfix) with ESMTP id A17CEA0CC0
 for <grub-devel@gnu.org>; Fri, 27 Dec 2019 05:56:33 +0100 (CET)
From: Manfred Haertel <Manfred.Haertel@rz-online.de>
Subject: Re: SSH into GRUB2
References: <20191227000735.GJ27729@think-future.de>
X-Mozilla-News-Host: news://server.donald.local
To: grub-devel@gnu.org
Message-ID: <f7cbe83a-4d28-d4d9-71ac-03c3bf9feaa9@rz-online.de>
Date: Fri, 27 Dec 2019 05:56:33 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
 Firefox/52.0 SeaMonkey/2.49.4
MIME-Version: 1.0
In-Reply-To: <20191227000735.GJ27729@think-future.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a02:1628:0:c004::229
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 27 Dec 2019 04:56:56 -0000

DebBug schrieb:

> Is there any support for or are there any intentions to support SSHing=20
> into GRUB2?
>=20
> I realize this would require a network stack to be integrated. Is this=20
> feasible with reasonable effort? Would it be accepted at all?

grub2 already contains a complete and working TCP/IP stack. The only=20
thing which may be missing is a card driver for the environment it is=20
running on.

I once wrote a card driver for the Xen virtual network card and a Telnet=20
implementation, just to educate myself. It is not perfect (nor secure),=20
but it works. So it should not be impossible to implement ssh support.

--=20
Manfred H=C3=A4rtel, DB3HM    mailto:Manfred.Haertel@rz-online.de
                          http://rz-home.de/mhaertel

