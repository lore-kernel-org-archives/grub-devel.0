Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H3zL7-00007G-FQ
	for mharc-grub-devel@gnu.org; Mon, 08 Jan 2007 13:35:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H3zL5-00005e-Og
	for grub-devel@gnu.org; Mon, 08 Jan 2007 13:35:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H3zL3-0008UX-D7
	for grub-devel@gnu.org; Mon, 08 Jan 2007 13:35:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1H3zL0-0008S3-CQ; Mon, 08 Jan 2007 13:35:14 -0500
Received: from [147.210.8.143] (helo=iona.labri.fr)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52)
	id 1H3zKz-0002o2-Ol; Mon, 08 Jan 2007 13:35:14 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by iona.labri.fr (Postfix) with ESMTP id 7FFE5101767;
	Mon,  8 Jan 2007 19:35:12 +0100 (CET)
X-Virus-Scanned: amavisd-new at labri.fr
Received: from iona.labri.fr ([127.0.0.1])
	by localhost (iona.labri.fr [127.0.0.1]) (amavisd-new, port 10024)
	with LMTP id bWJ3f73w+T7l; Mon,  8 Jan 2007 19:35:10 +0100 (CET)
Received: from bouh.famille.thibault.fr (d83-177-225-44.cust.tele2.fr
	[83.177.225.44]) (using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by iona.labri.fr (Postfix) with ESMTP id 599E7101763;
	Mon,  8 Jan 2007 19:35:10 +0100 (CET)
Received: from samy by bouh.famille.thibault.fr with local (Exim 4.63)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1H3zKu-0001sC-EW; Mon, 08 Jan 2007 19:35:08 +0100
Date: Mon, 8 Jan 2007 19:35:08 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070103145533.GA7508@bouh.residence.ens-lyon.fr>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>,
	Andrew Yates <andrew@andrewyates.net>, Eldon Koyle <esk@cc.usu.edu>,
	"&#317;ubom??r Kundr??k" <lkundrak@skosi.org>,
	Ognyan Kulev <ogi@fmi.uni-sofia.bg>,
	Arun Prasannan <csuead@warwickcompsoc.co.uk>, bug-hurd@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20070103120925.GJ25718@fencepost.gnu.org>
User-Agent: Mutt/1.5.12-2006-07-14
Content-Transfer-Encoding: quoted-printable
Cc: bug-hurd@gnu.org, Ognyan Kulev <ogi@fmi.uni-sofia.bg>, Eldon Koyle
	<esk@cc.usu.edu>, Arun Prasannan <csuead@warwickcompsoc.co.uk>, "&#317;
	ubom??r Kundr??k" <lkundrak@skosi.org>, Andrew Yates
	<andrew@andrewyates.net>
Subject: Re: Xen vs. GRUB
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
X-List-Received-Date: Mon, 08 Jan 2007 18:35:20 -0000

Hi,

Thomas Schwinge, le Wed 03 Jan 2007 13:09:25 +0100, a =E9crit :
> Is there a consensus that GRUB (or rather GRUB2) should be ported to
> allow them to run in a Xen environment?

I'm not sure grub on Xen would be so useful, since people usually choose
their operating system and parameters directly from Xen configuration
files.  And I actually already contacted Xen people, and they agree that
adding a multiboot-like module abstraction to Xen won't be hard and
would be useful.

Well...  Why not.

Samuel


