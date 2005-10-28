Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EVKoF-0000ma-T0
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2005 23:21:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EVKoD-0000m7-TA
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:21:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVKoB-0000lB-S6
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:21:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVKoB-0000l6-EN
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:21:35 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EVKoB-0006w9-C4
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:21:35 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 474A63C32E16F
	for <grub-devel@gnu.org>; Fri, 28 Oct 2005 05:22:32 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	28 Oct 05 03:22:31 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 28 Oct 2005 05:21:33 +0200
User-Agent: KMail/1.7.2
References: <435B72E9.6070603@nic.fi>
In-Reply-To: <435B72E9.6070603@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200510280521.33631.okuji@enbug.org>
Subject: Re: Video subsystem draft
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
X-List-Received-Date: Fri, 28 Oct 2005 03:21:38 -0000

On Sunday 23 October 2005 01:24 pm, Vesa J=C3=A4=C3=A4skel=C3=A4inen wrote:
> I made a draft how video subsystem could work. It doesn't currently
> contain information about internals, but is more concentrated on usage
> of the API.

It looks good.

> In order to make GRUB 2's video subsystem more flexible, there is a need
> to modify font manager in order to support more variety of different
> character types. I already tested it with one idea and it seems to work
> nicely, but in order to support more character types I think someone
> else have to give some comments about how glyph's should be defined.

=46or the glyph support, it should be based on the font manager, but I have=
n't=20
decided the API yet. As a starting point, it would be enough to assume that=
=20
we always use a fixed size (currently, 8x16 or mutiples of 8x16). In the=20
future, we will want to support different size or even vector fonts.

> Anyway, here is first draft and I would like to get some comments about i=
t:
>
> http://jumi.lut.fi/~vjaaskel/grub2/

Can you put the contents on the wiki? This would be easier to maintain the=
=20
document.

Okuji


