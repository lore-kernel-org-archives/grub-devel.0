Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VTtTx-0005n4-TM
	for mharc-grub-devel@gnu.org; Wed, 09 Oct 2013 09:07:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41035)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ilya_bakulin@genua.de>) id 1VTtTk-0005kG-BK
	for grub-devel@gnu.org; Wed, 09 Oct 2013 09:07:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ilya_bakulin@genua.de>) id 1VTtTJ-0001gs-Q8
	for grub-devel@gnu.org; Wed, 09 Oct 2013 09:07:04 -0400
Received: from gg6-2.genua.de ([2001:a60:f08e:c000::2]:29776 helo=gg.genua.de)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ilya_bakulin@genua.de>) id 1VTtTJ-0001bT-J9
	for grub-devel@gnu.org; Wed, 09 Oct 2013 09:06:37 -0400
Received: from gg.genua.de (localhost.genua.de [127.0.0.1])
	by gg.genua.de (8.14.5/8.14.5) with ESMTP id r99D6TQf024049
	for <grub-devel@gnu.org>; Wed, 9 Oct 2013 15:06:29 +0200 (CEST)
Received: (from localhost) by gg.genua.de (MSCAN) id
	3/gg.genua.de/smtp-gw/mscan; Wed Oct  9 15:06:29 2013
From: Ilya Bakulin <Ilya_Bakulin@genua.de>
To: grub-devel@gnu.org
Subject: Re: [PATCH] A couple of fixes for OpenBSD
Date: Wed, 9 Oct 2013 15:06:25 +0200
User-Agent: KMail/1.9.10 (enterprise35
	20120322.0d8ab49a133482885a7a6ae00ec4472b1859206f)
References: <201310091139.26628.Ilya_Bakulin@genua.de>
	<52552E67.80700@gmail.com>
In-Reply-To: <52552E67.80700@gmail.com>
X-KMail-QuotePrefix: > 
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-ID: <201310091506.25529.Ilya_Bakulin@genua.de>
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:a60:f08e:c000::2
Cc: Vladimir =?utf-8?q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 09 Oct 2013 13:07:17 -0000

On Wednesday 09 October 2013 12:22:31 Vladimir '=CF=86-coder/phcoder' Serbi=
nenko=20
wrote:
> On 09.10.2013 11:39, Ilya Bakulin wrote:
> > Hi,
> > attached is a small fix for getroot.c to make the conversion between
> > partition names and drive names work correctly on OpenBSD.
>
> This patch looks like one of the numerous fixes I've done recently. Do I
> get it correctly that you used some older version? Is there a problem
> with current trunk?

You're right, we have imported the revision #5152 into our private tree and=
=20
use it as the base revision to build GRUB images.

I will try to test the trunk version within the next few days, and then upd=
ate=20
our in-tree version if everything goes well.

Thank you for your work!

=2D-
Ilya

