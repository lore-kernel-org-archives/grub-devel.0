Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E9N0q-0004R8-PE
	for mharc-grub-devel@gnu.org; Sun, 28 Aug 2005 09:15:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E9N0l-0004P7-9F
	for grub-devel@gnu.org; Sun, 28 Aug 2005 09:15:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E9N0e-0004LB-Gh
	for grub-devel@gnu.org; Sun, 28 Aug 2005 09:15:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E9N0a-0004HM-HF
	for grub-devel@gnu.org; Sun, 28 Aug 2005 09:15:36 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E9Mua-0007Kt-C0
	for grub-devel@gnu.org; Sun, 28 Aug 2005 09:09:24 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 2E5CCFF94DA1
	for <grub-devel@gnu.org>; Sun, 28 Aug 2005 15:07:22 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	28 Aug 05 13:07:21 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 28 Aug 2005 15:06:12 +0200
User-Agent: KMail/1.7.2
References: <200508200739.04549.okuji@enbug.org>
	<87u0hfur11.fsf@student.han.nl>
In-Reply-To: <87u0hfur11.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508281506.12774.okuji@enbug.org>
Subject: Re: font in open firmware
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
X-List-Received-Date: Sun, 28 Aug 2005 13:15:49 -0000

On Wednesday 24 August 2005 20:30, Marco Gerards wrote:
> Can you please explain why this is important and what you mean?  AFAIK
> the console font on the new world apple is fixed width.  On the
> pegasos a text screen just like the PC is used.

Maybe this is the second time, but I talk about it.

It completely depends on the implementation of a terminal how characters are 
displayed. For example, some are capable of displaying wide characters, while 
others do not support them so display merely dummy characters. Or, some want 
to display the border characters used in the menu interface in a single 
width, while others may want to display them as two-column characters.

Even if an underlying system does not support wide characters, you can often 
emulate such support by combining multiple 1-column characters on the 
display. This is feasible only if a target language has a small set of 
characters in comparison with the size of a font area in a firmware.

BTW, the VGA font used in standard PCs is not only ASCII characters but also 
has extra characters. There is a table in the wikipedia:

http://en.wikipedia.org/wiki/CP437

Does pegasos support the same character set?

Okuji


