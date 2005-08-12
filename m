Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E3gP3-0006IF-38
	for mharc-grub-devel@gnu.org; Fri, 12 Aug 2005 16:45:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E3gP0-0006HF-QW
	for grub-devel@gnu.org; Fri, 12 Aug 2005 16:45:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E3gOy-0006GV-Th
	for grub-devel@gnu.org; Fri, 12 Aug 2005 16:45:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E3gJH-0003uo-0V
	for grub-devel@gnu.org; Fri, 12 Aug 2005 16:39:23 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E3gE8-0007JE-2O
	for grub-devel@gnu.org; Fri, 12 Aug 2005 16:34:04 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 3A488FF65CA4
	for <grub-devel@gnu.org>; Fri, 12 Aug 2005 22:18:55 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	12 Aug 05 20:18:55 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 12 Aug 2005 22:17:49 +0200
User-Agent: KMail/1.7.2
References: <4219D62D.3000109@omniflux.com> <42F94D30.7030204@omniflux.com>
	<874q9vm9ek.fsf@student.han.nl>
In-Reply-To: <874q9vm9ek.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508122217.50084.okuji@enbug.org>
Subject: Re: x86 serial support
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
X-List-Received-Date: Fri, 12 Aug 2005 20:45:19 -0000

On Friday 12 August 2005 18:01, Marco Gerards wrote:
> Why can't we use a menu?  Is it really that slow to update the menu
> over a serial console?

In a dumb terminal, the problem is that there is no way to go back to a 
previous line.

Honestly, I do not want to support dumb terminals. They are rarely used 
nowadays, even though the maintenance cost of an independent menu interface 
is quite high. Today, even fancy serial terminals are also disappearing. 
Since most embedded systems have ethernet interfaces, the future will be net 
console rather than serial console.

Okuji


