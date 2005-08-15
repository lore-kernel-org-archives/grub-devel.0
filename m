Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4kK2-00032z-GQ
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2005 15:08:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4kJt-0002yo-KD
	for grub-devel@gnu.org; Mon, 15 Aug 2005 15:08:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4kJi-0002sp-Sm
	for grub-devel@gnu.org; Mon, 15 Aug 2005 15:08:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4kJf-0002nR-J0
	for grub-devel@gnu.org; Mon, 15 Aug 2005 15:08:11 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4kNO-0006ej-VC
	for grub-devel@gnu.org; Mon, 15 Aug 2005 15:12:03 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 4F699FF8C102
	for <grub-devel@gnu.org>; Mon, 15 Aug 2005 20:56:12 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	15 Aug 05 18:56:11 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 15 Aug 2005 20:55:04 +0200
User-Agent: KMail/1.7.2
References: <42FF3097.7030904@nic.fi> <200508151919.01579.okuji@enbug.org>
	<87r7cvxflo.fsf@student.han.nl>
In-Reply-To: <87r7cvxflo.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508152055.04208.okuji@enbug.org>
Subject: Re: vesafb terminal for testing.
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
X-List-Received-Date: Mon, 15 Aug 2005 19:08:27 -0000

On Monday 15 August 2005 19:41, Marco Gerards wrote:
> It would be nice if GUI's can be distributed as plugins...

Maybe. This kind of change is easy to make later, so I'd like to stick to a 
hardcoded menu interface for now. First of all, I must make it perfectly 
working with internationalized text.

> Isn't XML often used to describe interfaces?  Perhaps we can use a
> structured form of storing data like XML...  But that is just a random
> thought. :-)

No XML, please!

XML is a holy sh*t. Do you know how many pages you must read to understand it 
completely? XML is widely used only because it is a standard, so many 
utilities are provided. XML is bloated, ugly, and space-inefficient. It would 
be interesting to think why CSS2 is not based on XML, even though nearly all 
technologies related to WWW are based on XML nowadays. The designer of CSS2 
must be a sane person.

Okuji


