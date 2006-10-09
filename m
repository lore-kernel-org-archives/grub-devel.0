Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GWrc2-0001Tn-IV
	for mharc-grub-devel@gnu.org; Mon, 09 Oct 2006 05:39:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GWrc0-0001RO-H5
	for grub-devel@gnu.org; Mon, 09 Oct 2006 05:39:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GWrbv-0001NL-P4
	for grub-devel@gnu.org; Mon, 09 Oct 2006 05:39:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GWrbv-0001Mw-97
	for grub-devel@gnu.org; Mon, 09 Oct 2006 05:39:47 -0400
Received: from [195.101.28.97] (helo=obiou.calistel.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GWrjR-00077U-Gq
	for grub-devel@gnu.org; Mon, 09 Oct 2006 05:47:33 -0400
Received: by obiou.calistel.com (Postfix, from userid 1001)
	id 88559F3; Mon,  9 Oct 2006 11:39:45 +0200 (CEST)
Received: from localhost (localhost [127.0.0.1])
	by obiou.calistel.com (Postfix) with ESMTP id 2AB9149
	for <grub-devel@gnu.org>; Mon,  9 Oct 2006 11:39:44 +0200 (CEST)
Received: from obiou.calistel.com ([127.0.0.1])
	by localhost (obiou [127.0.0.1]) (amavisd-new, port 10024) with LMTP
	id 00755-04-6 for <grub-devel@gnu.org>;
	Mon, 9 Oct 2006 11:39:44 +0200 (CEST)
Received: from Prem1s.calistel.com (Prem3s.calistel.com [192.168.136.200])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by obiou.calistel.com (Postfix) with ESMTP id 00D7C10
	for <grub-devel@gnu.org>; Mon,  9 Oct 2006 11:39:43 +0200 (CEST)
Date: Mon, 9 Oct 2006 11:39:42 +0200
From: =?ISO-8859-15?Q?Fr=E9d=E9ric?= BOITEUX <fboiteux@calistel.com>
To: grub-devel@gnu.org
Message-ID: <20061009113942.48ef8277@Prem1s.calistel.com>
Organization: Calistel
X-Mailer: Sylpheed-Claws 2.5.0-rc3 (GTK+ 2.6.4; i386-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by amavisd-new-20030616-p10 (Debian) at calistel.com
Subject: net boot howto ?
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
X-List-Received-Date: Mon, 09 Oct 2006 09:39:53 -0000

	Hello,

  I'd like to test grub2 through netboot (I previously succesfully use
old grub with etherboot or pxe interfaces). I've downloaded latest
grub2 Debian source package (version 1.94+20060926-1) and compiled it,
and look for information on the wiki, but without success now.
  In the wiki, it's told to cat pxeboot.img and core.img files to build
a PXE=A0netbootale grub2, but I=A0didn't have such core.img nor found how
to build it (I never used grub2=A0for standard disks yet).

  Can somebody tell me how to do it ?

	with regards,
		Fr=E9d=E9ric Boiteux


