Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MErhQ-00040H-67
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 17:20:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MErhP-0003yh-0L
	for grub-devel@gnu.org; Thu, 11 Jun 2009 17:20:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MErhK-0003qI-CP
	for grub-devel@gnu.org; Thu, 11 Jun 2009 17:20:38 -0400
Received: from [199.232.76.173] (port=43456 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MErhK-0003q9-9U
	for grub-devel@gnu.org; Thu, 11 Jun 2009 17:20:34 -0400
Received: from mailout08.t-online.de ([194.25.134.20]:55584)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1MErhJ-0001X3-IY
	for grub-devel@gnu.org; Thu, 11 Jun 2009 17:20:33 -0400
Received: from fwd11.aul.t-online.de by mailout08.t-online.de with smtp 
	id 1MErhI-0005Dq-01; Thu, 11 Jun 2009 23:20:32 +0200
Received: from [10.3.2.2]
	(T5PNvOZfZhA0auNLOXCXjWp1mlnTtFWRLkh4eEc38rabRRJks3ZNj7gDTnmt2u4QTK@[217.235.174.93])
	by fwd11.aul.t-online.de
	with esmtp id 1MErh7-0LeSlU0; Thu, 11 Jun 2009 23:20:21 +0200
Message-ID: <4A317515.3050203@t-online.de>
Date: Thu, 11 Jun 2009 23:20:21 +0200
From: Christian Franke <Christian.Franke@t-online.de>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.8.1.21) Gecko/20090403 SeaMonkey/1.1.16
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <E1MESar-000663-Ax@cvs.savannah.gnu.org>	<4A315D61.8060705@t-online.de>	<d7ead6de0906111245l94e612gb7d5182f99db10a7@mail.gmail.com>	<4A3161C6.3040405@t-online.de>	<d7ead6de0906111305o60d443e5ha81496e9091e5847@mail.gmail.com>	<1244751636.9926.6.camel@mj>	<d7ead6de0906111327k9e52c78g6237792c8b85fda5@mail.gmail.com>
	<1244752459.9926.10.camel@mj>
In-Reply-To: <1244752459.9926.10.camel@mj>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-ID: T5PNvOZfZhA0auNLOXCXjWp1mlnTtFWRLkh4eEc38rabRRJks3ZNj7gDTnmt2u4QTK
X-TOI-MSGID: 88d64dc2-08af-444e-849d-36571b0d4117
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [2290] 2009-06-10 Pavel Roskin <proski@gnu.org>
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
X-List-Received-Date: Thu, 11 Jun 2009 21:20:39 -0000

Pavel Roskin wrote:
> We can use -Wl,--defsym,___main=0x8100 as it's done elsewhere in
> configure.ac.  Let me just check it doesn't break anything.
>
>   
This (r2310) works on Cygwin, thanks.

-- 
Regards,
Christian Franke



