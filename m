Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NLyyo-0003Zb-8g
	for mharc-grub-devel@gnu.org; Sat, 19 Dec 2009 08:04:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NLyyk-0003WT-7j
	for grub-devel@gnu.org; Sat, 19 Dec 2009 08:04:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NLyye-0003TO-Uq
	for grub-devel@gnu.org; Sat, 19 Dec 2009 08:04:13 -0500
Received: from [199.232.76.173] (port=51699 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NLyye-0003Sx-Fl
	for grub-devel@gnu.org; Sat, 19 Dec 2009 08:04:08 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:37537
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NLyyd-0002S9-Px
	for grub-devel@gnu.org; Sat, 19 Dec 2009 08:04:08 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id 6ABA1288FBA3F
	for <grub-devel@gnu.org>; Sat, 19 Dec 2009 14:04:06 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 5E7778F36; Sat, 19 Dec 2009 13:04:25 +0000 (GMT)
Date: Sat, 19 Dec 2009 13:04:25 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091219130425.GA2853@pina.cat>
References: <20091219014154.GA15826@pina.cat> <20091219015644.GA20195@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091219015644.GA20195@pina.cat>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: version string in normal/main.c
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
X-List-Received-Date: Sat, 19 Dec 2009 13:04:14 -0000


Hi,

On Dec/19/2009, Carles Pina i Estany wrote:

> On Dec/19/2009, Carles Pina i Estany wrote:
> 
> > Something to improve before committing?

when this will be reviewed and committed I will adapt (some things has
changed) the last part of normal/* files . I sent a week ago aprox. but
needs some changes because it conflicts.

After that I will do other changes in commands/*, and this is mainly all
for Grub2 loader gettext. I'm sure that there are other strings that I
will keep doing but at least from the standard user point of view is
quite gettextizzed.

Then I'll do some documentation about how to test, more testing using
gfxterm, update the .pot in TP and keep working with the utils part.

As Robert pointed should be done soon so translators can translate,
review, spot some deficiencies and sooner better than later.

Cheers,

-- 
Carles Pina i Estany
	http://pinux.info


