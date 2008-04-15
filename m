Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jlm7r-0002Fo-Su
	for mharc-grub-devel@gnu.org; Tue, 15 Apr 2008 10:27:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jlm7q-0002Dh-0Q
	for grub-devel@gnu.org; Tue, 15 Apr 2008 10:27:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jlm7o-0002BT-65
	for grub-devel@gnu.org; Tue, 15 Apr 2008 10:27:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jlm7n-0002BI-Rk
	for grub-devel@gnu.org; Tue, 15 Apr 2008 10:27:07 -0400
Received: from mailout02.t-online.de ([194.25.134.17])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1Jlm7n-0001au-HV
	for grub-devel@gnu.org; Tue, 15 Apr 2008 10:27:07 -0400
Received: from fwd30.aul.t-online.de by mailout02.sul.t-online.de with smtp 
	id 1Jlm7l-0005MI-00; Tue, 15 Apr 2008 16:27:05 +0200
Received: from localhost
	(Sro1yyZc8hPOtkkf4Bbl2q3Sgi3OK6ULeIe54CxLfiV-Qxme6G0r8xQ5V2rFgTNQHM@[172.20.101.250])
	by fwd30.aul.t-online.de
	with esmtp id 1Jlm7d-1i2HHE0; Tue, 15 Apr 2008 16:26:57 +0200
MIME-Version: 1.0
In-Reply-To: <20080415131236.GA21548@thorin>
References: <1JhPUa-0XNW4m0@fwd35.aul.t-online.de>
	<20080413103939.GB19533@thorin> <48026C18.1090106@t-online.de>
	<20080414120032.GA24443@thorin> <1JlOrY-1BZxNA0@fwd28.aul.t-online.de>
	<20080415131236.GA21548@thorin>
Date: Tue, 15 Apr 2008 16:26:57 +0200
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-2-4
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1Jlm7d-1i2HHE0@fwd30.aul.t-online.de>
X-ID: Sro1yyZc8hPOtkkf4Bbl2q3Sgi3OK6ULeIe54CxLfiV-Qxme6G0r8xQ5V2rFgTNQHM@t-dialin.net
X-TOI-MSGID: 7122eac4-5d6f-4064-a781-a468d5204935
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] grub2 for Cygwin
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
X-List-Received-Date: Tue, 15 Apr 2008 14:27:10 -0000

Robert Millan wrote:
> > 
> > I already have such a tool (based on objcopy with a small fix for
> > PE->ELF added). See this thread:
> > http://lists.gnu.org/archive/html/grub-devel/2007-11/msg00174.html
> 
> I understand that it may be difficult to fix this in a way the
> binutils maintainers will accept, but in your own words (from that
> thread), the alternative of fixing it in GRUB is a workaround.
> 

Yes, I will remove this hack.


> I think you should really try either fixing BFD or
> working around the problem somewhere else (the runtime ELF loader
> seems like the worst of all the options to me).
>

Fixing this in BFD is difficult, the PE and ELF backends don't care
about relocation format conversion.

To provide a self-contained package for Cygwin in the future, I will add
the reduced+fixed objcopy to my branch of the source tree and modify
Makefile accordingly.

I don't see any other option which fits into the limited time I have for
this project.

Christian





