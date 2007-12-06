Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J0GK3-0004RK-Re
	for mharc-grub-devel@gnu.org; Thu, 06 Dec 2007 07:59:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J0GJz-0004Ok-9j
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:59:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J0GJv-0004M6-2g
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:59:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J0GJu-0004Lt-OJ
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:59:14 -0500
Received: from mailout05.sul.t-online.de ([194.25.134.82]
	helo=mailout05.sul.t-online.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1J0GJu-0002V1-4S
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:59:14 -0500
Received: from fwd28.aul.t-online.de by mailout05.sul.t-online.com with smtp 
	id 1J0GJs-00088v-03; Thu, 06 Dec 2007 13:59:12 +0100
Received: from localhost
	(Tn7ivcZSrh6JIO5vV0WQnGlJFIZqp0UI6+wVMRJop8TyPihA+aiHu2iUfVoNvvXZm4@[172.20.101.250])
	by fwd28.aul.t-online.de
	with esmtp id 1J0GJb-1WFNHU0; Thu, 6 Dec 2007 13:58:55 +0100
MIME-Version: 1.0
In-Reply-To: <20071206120815.GE13758@thorin>
References: <473E2086.9040502@t-online.de> <20071118070706.GA3531@thorin>
	<87oddrrdk4.fsf@xs4all.nl> <4741F21F.5020106@t-online.de>
	<20071206120815.GE13758@thorin>
Date: Thu, 06 Dec 2007 13:58:55 +0100
Errors-To: "Christian Franke" <Christian.Franke@t-online.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-1-3
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1J0GJb-1WFNHU0@fwd28.aul.t-online.de>
X-ID: Tn7ivcZSrh6JIO5vV0WQnGlJFIZqp0UI6+wVMRJop8TyPihA+aiHu2iUfVoNvvXZm4@t-dialin.net
X-TOI-MSGID: 32cbfe3e-76a9-4f3d-b449-299c573c0916
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Building GRUB on platforms without ELF support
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
X-List-Received-Date: Thu, 06 Dec 2007 12:59:22 -0000

Robert Millan wrote:
> ...
> Can't the whole toolchain include ELF support as an alternative
> target?  Kinda like "-m32" on x86_64.  I don't think it's unreasonable
> to request that Cygwin provides this (and it'd probably solve other
> problems somewhere else).
> 
> Have you tried asking the Cygwin maintainers what they think about
> that? 

Besides GRUB2 build, ELF probably support provides no additional
benefit. There are still a lot of open issues to get gcc 4.x working on
Cygwin. Therefore it IMO does not make sense to request such additional
feature now.

I have submitted a patch to fix the PE->ELF relocation info conversion
in objcopy. It was rejected upstream.

Christian





