Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TJqUO-0002u8-M9
	for mharc-grub-devel@gnu.org; Thu, 04 Oct 2012 14:49:40 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52921)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <t.bubeck@reinform.de>) id 1TJqUM-0002tI-Ba
	for grub-devel@gnu.org; Thu, 04 Oct 2012 14:49:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <t.bubeck@reinform.de>) id 1TJm77-0003Pk-1v
	for grub-devel@gnu.org; Thu, 04 Oct 2012 10:10:14 -0400
Received: from gw1.reinform.de ([82.141.45.9]:58006
	helo=mail-out.dmz.loef.reinform.de)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <t.bubeck@reinform.de>) id 1TJm76-0003NT-IO
	for grub-devel@gnu.org; Thu, 04 Oct 2012 10:09:20 -0400
Received: from postfix.loef.reinform.de (postfix.loef.reinform.de [10.1.1.39])
	by mail-out.dmz.loef.reinform.de (Postfix) with ESMTP id 02B0FA842D
	for <grub-devel@gnu.org>; Thu,  4 Oct 2012 16:09:16 +0200 (CEST)
Received: from mail.reinform.de (mail.reinform.de [82.141.45.14])
	by postfix.loef.reinform.de (Postfix) with ESMTP id E86941BE07
	for <grub-devel@gnu.org>; Thu,  4 Oct 2012 15:28:17 +0200 (CEST)
Received: from cnd0370px4.ent.rt.verigy.net
	(tmo-013-89.customers.d1-online.com [80.187.13.89])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.reinform.de (Postfix) with ESMTPSA id C69CFBB439
	for <grub-devel@gnu.org>; Thu,  4 Oct 2012 16:09:14 +0200 (CEST)
Content-Type: text/plain; charset=iso-8859-15; format=flowed; delsp=yes
To: grub-devel@gnu.org
Subject: Conditional themes?
Date: Thu, 04 Oct 2012 16:09:10 +0200
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: "Dr. Tilmann Bubeck" <t.bubeck@reinform.de>
Organization: reinform AG
Message-ID: <op.wlnqxkckw201t7@cnd0370px4.ent.rt.verigy.net>
User-Agent: Opera Mail/12.02 (Win32)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 82.141.45.9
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
X-List-Received-Date: Thu, 04 Oct 2012 18:49:39 -0000

Hello GRUB,

are there plans to make theming conditional, depending on screen  
resolution? Today you have one theme, which is used for all screen  
resolutions from 320x200 up to 1600x800. When using "gfxmode=auto" you do  
not really know, which resolution you get. The theme may look ugly or may  
be completly unusable (see  
https://bugzilla.redhat.com/show_bug.cgi?id=850783).

I could think of some application logic in grub.cfg, e.g.

if [ "${gfxwidth}" -lt 800 ]; then
   theme=${root}/grub2/themes/small
else
   theme=${root}/grub2/themes/large
fi

What do you think about that?

An even more general idea would be to implement a shellish backticks  
operator $() and extend some commands to print out information (here  
"videoinfo"), like:

width=$(videoinfo --show-width)
if [ "${width}" -lt 800 ]; then
   theme=${root}/grub2/themes/small
else
   theme=${root}/grub2/themes/large
fi

Any comments?

Kind regards,
  Tilmann

+-------+-------------------------------------------------------------+
|       | dr. tilmann bubeck               reinform medien- und       |
|       |                                  informationstechnologie AG |
| rein  | fon  : +49 (711) 7 82 76-52      loeffelstr. 40             |
| form  | fax  : +49 (711) 7 82 76-46      70597 stuttgart / germany  |
|    AG | cell.: +49 (172) 8 84 29 72      fon: +49 (711) 75 86 56-10 |
|       | email: t.bubeck@reinform.de      http://www.reinform.de     |
|       +-------------------------------------------------------------+
|       | pflichtangaben nach paragraph 80, AktG:                     |
|       | reinform medien- und informationstechnologie AG, stuttgart  |
|       | handelsregister stuttgart, HRB 23001                        |
|       | vorstand:     dr. tilmann bubeck (vorsitz)                  |
|       | aufsichtsrat: frank stege (vorsitz)                         |
+-------+-------------------------------------------------------------+

