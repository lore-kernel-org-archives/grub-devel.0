Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CzXTU-0001HJ-3E
	for mharc-grub-devel@gnu.org; Fri, 11 Feb 2005 04:52:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CzXTM-0001DS-17
	for grub-devel@gnu.org; Fri, 11 Feb 2005 04:52:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CzXT3-0001CH-AM
	for grub-devel@gnu.org; Fri, 11 Feb 2005 04:52:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CzXT0-0001Bg-KM
	for grub-devel@gnu.org; Fri, 11 Feb 2005 04:52:03 -0500
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CzXFL-0005iC-SE
	for grub-devel@gnu.org; Fri, 11 Feb 2005 04:37:56 -0500
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 2073CFA982D8
	for <grub-devel@gnu.org>; Fri, 11 Feb 2005 10:37:55 +0100 (CET)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	11 Feb 05 09:37:54 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 11 Feb 2005 10:38:56 +0100
User-Agent: KMail/1.7.1
References: <20050207121011.GC1380@mjk.myfqdn.de>
	<200502102024.08157.okuji@enbug.org>
	<20050210215112.GE3832@mjk.myfqdn.de>
In-Reply-To: <20050210215112.GE3832@mjk.myfqdn.de>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200502111038.56290.okuji@enbug.org>
Subject: Re: [Suggestion] LILO-like direct menu item access && scripting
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
X-List-Received-Date: Fri, 11 Feb 2005 09:52:29 -0000

On Thursday 10 February 2005 22:51, Marc-Jano Knopp wrote:
> But as your mail left a few things open (Select or execute? Normal
> keys or keys with modifier? Single-letter-keys or strings?), the
> discussion about this would have had to be continued anyway. :-)

I prefer to execute it when a shortcut key is pressed. Why not?

I don't think strings are very useful. The purpose of shortcut keys is 
to select something instantly, then it should be a single key press.

All possible keys should be able to be assigned shortcuts. But, my idea 
is not only for shortcuts. The functions of keys are hardcoded in the 
current implementation, but they should be configurable. For instance, 
if the user wants to use C-c to enter the command-line interface and 
use c to select a menu entry, this should be supported.

Okuji


