Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBoUS-0006V8-Rs
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 06:50:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBoUR-0006UK-5Z
	for grub-devel@gnu.org; Sat, 21 Nov 2009 06:50:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBoUM-0006PZ-IL
	for grub-devel@gnu.org; Sat, 21 Nov 2009 06:50:54 -0500
Received: from [199.232.76.173] (port=54776 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBoUM-0006PW-C9
	for grub-devel@gnu.org; Sat, 21 Nov 2009 06:50:50 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:52438
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NBoUL-0007k1-PV
	for grub-devel@gnu.org; Sat, 21 Nov 2009 06:50:50 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 57C642890654F
	for <grub-devel@gnu.org>; Sat, 21 Nov 2009 12:50:46 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id CDAFA452F; Sat, 21 Nov 2009 11:50:51 +0000 (GMT)
Date: Sat, 21 Nov 2009 11:50:51 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091121115051.GB20456@pina.cat>
References: <20091119222257.GA1189@pina.cat> <20091120133620.GA5413@thorin>
	<4B07D189.7000302@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4B07D189.7000302@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-mkrescue and hard links
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 21 Nov 2009 11:50:55 -0000


Hello,

On Nov/21/2009, Vladimir '??-coder/phcoder' Serbinenko wrote:

> On a side note: when I did:
> ./grub-mkrescue -o grub.iso overlay
> it added a directory named overlay to iso. E.g: I had a folder
> overlay/boot instead of /boot on iso

for me too. Yesterday I did then:
./grub-mkrescue -o grub.iso overlay/*

I don't know if Robret did on purpose or not. I forgot to ask.

-- 
Carles Pina i Estany
	http://pinux.info


