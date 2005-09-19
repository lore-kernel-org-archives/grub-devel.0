Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EHQv7-0002XY-2z
	for mharc-grub-devel@gnu.org; Mon, 19 Sep 2005 15:03:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EHQuz-0002Vd-CM
	for grub-devel@gnu.org; Mon, 19 Sep 2005 15:03:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EHQus-0002Rp-TM
	for grub-devel@gnu.org; Mon, 19 Sep 2005 15:03:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EHQup-0002QN-Me
	for grub-devel@gnu.org; Mon, 19 Sep 2005 15:02:59 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EHQsZ-0006oB-3X
	for grub-devel@gnu.org; Mon, 19 Sep 2005 15:00:39 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 615803C07C6B3
	for <grub-devel@gnu.org>; Mon, 19 Sep 2005 23:18:49 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	19 Sep 05 21:18:49 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 19 Sep 2005 21:00:37 +0200
User-Agent: KMail/1.7.2
References: <42FF3097.7030904@nic.fi> <200508190248.38363.okuji@enbug.org>
	<432DD623.8050907@nic.fi>
In-Reply-To: <432DD623.8050907@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200509192100.37584.okuji@enbug.org>
Subject: Re: vesafb terminal for testing.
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
X-List-Received-Date: Mon, 19 Sep 2005 19:03:10 -0000

On Sunday 18 September 2005 11:03 pm, Vesa J=E4=E4skel=E4inen wrote:
> Sorry it took a bit longer to check those out, but after returning from
> my vacation it took some time to get back to normal day life.

Presumably you didn't sleep enough in your airplain...

> I would like to know why did you add checking for reserved bit (D1) in
> grub2/commands/i386/pc/vbeinfo.c around line 88. There is some notes
> about this bit in standard (VBE 3.0, page 33, top of page) that tells
> that after VBE 1.2 this field has always contained value 1. In light of
> this I do not see need to verify for this?

This is two different views for the same thing. :)

Since it says that D1 is always 1, I want to make sure that it is really 1.=
=20
That's it.

> Also there was small semantic change in grub_vbe_probe, now if user
> provides info_block parameter, it will always call VESA BIOS to get
> information even though this would be cached in second run. I have no
> problem with this, but out of curiosity, was there some reason for this
> change?

As I wrote in ChangeLog, you cannot reuse the information block over multip=
le=20
BIOS calls, because that region resides at a BIOS data area, and it is=20
overwritten in next call. In fact, vbeinfo didn't show correct modes, until=
 I=20
fixed it.

But, according to Subdino, vbetest does not run twice correctly. So there m=
ust=20
be still something I looked over.

Okuji


