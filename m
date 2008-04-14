Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JlOrs-00028F-GM
	for mharc-grub-devel@gnu.org; Mon, 14 Apr 2008 09:37:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JlOrq-000236-AK
	for grub-devel@gnu.org; Mon, 14 Apr 2008 09:37:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JlOrp-00020Q-Jv
	for grub-devel@gnu.org; Mon, 14 Apr 2008 09:37:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JlOro-00020A-W9
	for grub-devel@gnu.org; Mon, 14 Apr 2008 09:37:05 -0400
Received: from mailout08.t-online.de ([194.25.134.20])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1JlOrn-0006Ui-OP
	for grub-devel@gnu.org; Mon, 14 Apr 2008 09:37:04 -0400
Received: from fwd28.aul.t-online.de by mailout08.sul.t-online.de with smtp 
	id 1JlOrj-0006fo-00; Mon, 14 Apr 2008 15:36:59 +0200
Received: from localhost
	(EAlpPEZGwhjh1IdFjKffjC69bpdArA7wsulfzWGf8NGrbVaNzAyMZX5pmo2UTzjQD8@[172.20.101.250])
	by fwd28.aul.t-online.de
	with esmtp id 1JlOrY-1BZxNA0; Mon, 14 Apr 2008 15:36:48 +0200
MIME-Version: 1.0
In-Reply-To: <20080414120032.GA24443@thorin>
References: <1JhPUa-0XNW4m0@fwd35.aul.t-online.de>
	<20080413103939.GB19533@thorin> <48026C18.1090106@t-online.de>
	<20080414120032.GA24443@thorin>
Date: Mon, 14 Apr 2008 15:36:48 +0200
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-2-4
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1JlOrY-1BZxNA0@fwd28.aul.t-online.de>
X-ID: EAlpPEZGwhjh1IdFjKffjC69bpdArA7wsulfzWGf8NGrbVaNzAyMZX5pmo2UTzjQD8@t-dialin.net
X-TOI-MSGID: 5b1cbd0b-b31f-48b1-9b3e-80e23203c72a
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
X-List-Received-Date: Mon, 14 Apr 2008 13:37:06 -0000

Robert Millan wrote:
> 
> Alternatively, why don't you convert PE to ELF somewhere in util/ or
> so?  See how the EFI port handles the reverse conversion (the ia64
> patch adds more of this).
> 

I already have such a tool (based on objcopy with a small fix for
PE->ELF added). See this thread:
http://lists.gnu.org/archive/html/grub-devel/2007-11/msg00174.html

Christian





