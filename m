Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4ZWz-0003Tl-FN
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2005 03:37:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4ZWM-0003Ii-2B
	for grub-devel@gnu.org; Mon, 15 Aug 2005 03:36:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4ZWJ-0003HX-KT
	for grub-devel@gnu.org; Mon, 15 Aug 2005 03:36:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4ZWG-0003Ew-Pa
	for grub-devel@gnu.org; Mon, 15 Aug 2005 03:36:30 -0400
Received: from [194.25.134.84] (helo=mailout09.sul.t-online.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4Zf1-0002BW-PY
	for grub-devel@gnu.org; Mon, 15 Aug 2005 03:45:32 -0400
Received: from fwd26.aul.t-online.de by mailout09.sul.t-online.com with smtp 
	id 1E4ZNb-0004Q9-02; Mon, 15 Aug 2005 09:27:31 +0200
Received: from localhost
	(TcESPiZfQesTgxGtG2TO-SQn96IzMrByV556MIsJjMUOqZAnpsoxQO@[172.20.101.250])
	by fwd16.aul.t-online.de
	with esmtp id 1E4ZNR-0eBtCK0; Mon, 15 Aug 2005 09:27:21 +0200
MIME-Version: 1.0
In-Reply-To: <20050814225411.GA4037@pell.home.ka8zrt.com>
References: <42FF0C53.1070601@gmail.com>
	<20050814132946.GB27055@pell.home.ka8zrt.com>
	<200508141712.06190.okuji@enbug.org>
	<20050814225411.GA4037@pell.home.ka8zrt.com>
Date: Mon, 15 Aug 2005 09:27:21 +0200
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V5-1PL1
From: "marm.mm@t-online.de" <marm.mm@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1E4ZNR-0eBtCK0@fwd16.aul.t-online.de>
X-ID: TcESPiZfQesTgxGtG2TO-SQn96IzMrByV556MIsJjMUOqZAnpsoxQO@t-dialin.net
X-TOI-MSGID: eee456ac-3a06-4e93-8c07-496679614dd5
Subject: [DISCUSSION] Grub2 Improvements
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
X-List-Received-Date: Mon, 15 Aug 2005 07:36:35 -0000





-----Original Message-----
> Date: Mon, 15 Aug 2005 00:54:11 +0200
> Subject: Re: [DISCUSSION] Scripts and menus
> From: Douglas Wade Needham <site.grub@ka8zrt.com>
> To: The development of GRUB 2 <grub-devel@gnu.org>

> Quoting Yoshinori K. Okuji (okuji@enbug.org):
> > On Sunday 14 August 2005 15:29, Douglas Wade Needham wrote:
> > > BTW...If 1.9 is supposed to be indicating that we are nearing a
> > > 2.0 release, I don't think that now would be the time for such a
> > > major change.  After nearly 30 years of programming, one of the
> > > problems I have seen in too many Open Source projects is that a
> > > release cycle is supposedly started, but...
> > > 
> > 
> > Do not care about the version number. For now, GRUB 2 is at an alpha
> > stage.
> > Rather, you must not stop thinking how to improve GRUB 2. So I
> > appreciate that Vladimir is thinking various possibilities.
> > 
> > Possibly, we will have to begin stabilizing GRUB 2 in near future,
> > maybe in 6 months. Once we decide this, we should not make any
> > (user-visible) incompatible change, because the requirement for a
> > boot loader is more severe than other software. So, reversely, we
> > should consider what we can change as much as possible at this
> > moment. If we miss this occasion, the next chance is GRUB 3.
> > 
> 
> I agree that we should not continue to think about improvements, etc.
> However, if we are talking alpha/beta/rc stages, then we should be
> talking about a release branch, into which we only put controlled
> changes.  Otherwise, we will not get the stability during testing, and
> the end result will likely be far from what we want, either in time or
> in quality.

I would agree with this. We should have a stable basis on which we can
improve grub2. There are so many improvments, e.g. vesafb module and
many others, and later a graphical menu, but we dont have a structure
for a menu entry (or a stable). Other modules/improvement uses this
basis and when this basis changes, parts of grub2/modules must be
rewritten to fit to the basis. We should create a list of improvments
(all the improvments which occurs in the list) and set priorities. We
should cralify which improvements apear in the next release and which
not, ...
BTW I have successfully compiled grub2 on FreeBSD 5.3-RELEASE, but
havent tested it completely.
> 
> - Doug
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel





