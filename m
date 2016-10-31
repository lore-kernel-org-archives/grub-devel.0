Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c136f-0004kY-7U
	for mharc-grub-devel@gnu.org; Sun, 30 Oct 2016 23:17:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48891)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mwhitehe@redhat.com>) id 1c136d-0004kS-7j
	for grub-devel@gnu.org; Sun, 30 Oct 2016 23:17:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mwhitehe@redhat.com>) id 1c136a-00057q-2X
	for grub-devel@gnu.org; Sun, 30 Oct 2016 23:17:51 -0400
Received: from mx5-phx2.redhat.com ([209.132.183.37]:36144)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mwhitehe@redhat.com>) id 1c136Z-00057D-RQ
	for grub-devel@gnu.org; Sun, 30 Oct 2016 23:17:48 -0400
Received: from zmail12.collab.prod.int.phx2.redhat.com
	(zmail12.collab.prod.int.phx2.redhat.com [10.5.83.14])
	by mx5-phx2.redhat.com (8.14.4/8.14.4) with ESMTP id u9V3HgNX032026;
	Sun, 30 Oct 2016 23:17:42 -0400
Date: Sun, 30 Oct 2016 23:17:42 -0400 (EDT)
From: Matthew Whitehead <mwhitehe@redhat.com>
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <1176343069.14464969.1477883862367.JavaMail.zimbra@redhat.com>
In-Reply-To: <20161019190636.GJ20428@csclub.uwaterloo.ca>
References: <CAP8WD_YrGj255VMrU=x_hQwJQ2H67cPAJKOKQfcaCreSjrLN2w@mail.gmail.com>
	<20161018191208.GF20428@csclub.uwaterloo.ca>
	<909472052.9545840.1476891128586.JavaMail.zimbra@redhat.com>
	<20161019190636.GJ20428@csclub.uwaterloo.ca>
Subject: Re: "Illegal Instruction" error in grub_script_comments
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Originating-IP: [10.10.48.85]
X-Mailer: Zimbra 8.0.6_GA_5922 (ZimbraWebClient - FF38 (Linux)/8.0.6_GA_5922)
Thread-Topic: "Illegal Instruction" error in grub_script_comments
Thread-Index: l7PyKc9a6greHP6wJg4zTxhty23TSw==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 209.132.183.37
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
X-List-Received-Date: Mon, 31 Oct 2016 03:17:52 -0000

Lennart,
  I was able to make some progress installing GRUB and Legacy GRUB onto my ancient 80486 computer. Right now I have Legacy GRUB installed as the primary boot loader on the MBR. From there I can boot GRUB via 'kernel /grub2/core.img'. 

However, once I try to load a kernel it reports "cannot allocate real mode pages".  lsmmap reports "base_addr - 0x100000, length = 0x3fffc00, type = 0x1".

What can I do to debug this further?

- Matthew

