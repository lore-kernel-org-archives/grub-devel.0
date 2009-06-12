Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MEzmy-0000Wg-Sd
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2009 01:58:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MEzmw-0000Tv-Jj
	for grub-devel@gnu.org; Fri, 12 Jun 2009 01:58:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MEzmr-0000Ll-CS
	for grub-devel@gnu.org; Fri, 12 Jun 2009 01:58:53 -0400
Received: from [199.232.76.173] (port=60932 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MEzmq-0000La-W4
	for grub-devel@gnu.org; Fri, 12 Jun 2009 01:58:49 -0400
Received: from c60.cesmail.net ([216.154.195.49]:8959)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MEzmq-0005Bg-Do
	for grub-devel@gnu.org; Fri, 12 Jun 2009 01:58:48 -0400
Received: from unknown (HELO webmail1) ([192.168.1.181])
	by c60.cesmail.net with ESMTP; 12 Jun 2009 01:58:46 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 12 Jun 2009
	01:58:51 -0400
Message-ID: <20090612015851.d5akdcjim8gkgsk4-cebfxv@webmail.spamcop.net>
Date: Fri, 12 Jun 2009 01:58:51 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <d7ead6de0906050727t9095bd7y801a8e317559648f@mail.gmail.com>
	<1244427041.2690.10.camel@mj>
	<d7ead6de0906080440r467dce71y34131143294a7c92@mail.gmail.com>
In-Reply-To: <d7ead6de0906080440r467dce71y34131143294a7c92@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] drivemap fixes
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
X-List-Received-Date: Fri, 12 Jun 2009 05:58:54 -0000

Quoting Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:

> On Mon, Jun 8, 2009 at 4:10 AM, Pavel Roskin<proski@gnu.org> wrote:
>> =A0Also, it would be great
>> if you specify, which exactly problems the patch fixes.
> You missed that part because it was in the previous drivemap thread.

It would be helpful if you summarize the changes in the patch =20
description.  That would make it easier to review the patch for those =20
who don't have time to go through the list archives.

> It fixes 2 problems: grub2 passes incorrect boot number and %dl not
> being restored after int 0x13

As for the later, it should be documented in comments in =20
drivemap_int13h.S.  The code is very unclear with regard to what =20
exactly is being restored.

Also, I'll appreciate if you avoid adding trailing whitespace in your =20
patches.  The changes to drivemap_int13h.S also introduce pointless =20
spaces before some tabs.

--=20
Regards,
Pavel Roskin


