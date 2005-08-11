Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E3Di8-0006XL-Kr
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2005 10:07:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E3Di5-0006Vn-E8
	for grub-devel@gnu.org; Thu, 11 Aug 2005 10:07:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E3Di1-0006SD-4r
	for grub-devel@gnu.org; Thu, 11 Aug 2005 10:07:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E3Dhy-0006F6-NF
	for grub-devel@gnu.org; Thu, 11 Aug 2005 10:06:59 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E3Doq-0006GJ-JA
	for grub-devel@gnu.org; Thu, 11 Aug 2005 10:14:04 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 52DF8FF65CA4
	for <grub-devel@gnu.org>; Thu, 11 Aug 2005 15:59:13 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	11 Aug 05 13:59:13 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 11 Aug 2005 15:58:11 +0200
User-Agent: KMail/1.7.2
References: <200508071939.45278.okuji@enbug.org> <42FB2F1A.3010109@yahoo.fr>
	<87slxgra5a.fsf@student.han.nl>
In-Reply-To: <87slxgra5a.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508111558.11633.okuji@enbug.org>
Subject: Re: GRUB 1.90 is released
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
X-List-Received-Date: Thu, 11 Aug 2005 14:07:06 -0000

On Thursday 11 August 2005 13:22, Marco Gerards wrote:
> > I also don't think we could find any file big enough to need 3 levels of
> > indirection.
>
> It can be a problem if someone uses the loopback command.

It's a good example.

Besides that, we must learn from the history. Many years ago, nobody could 
imagine that computers would have more than 1MB memory. So the braindead Gate 
A20 had to be invented. Likewise, nobody could imagine that hard disks would 
exceed 500MB. So LBA mode had to be invented. You can find many similar 
problems from the computer history.

The causes were sometimes technical limitations, but mostly human limitations 
that we often assume that what we see *now* are everything. Instead, we must 
always think that the future is unpredictable. If you feel that something is 
big enough in reality, it is a bad sign - because the reality changes.

In fact, some people already use quite big initrd, such as 100MB. I think it 
would be just a problem of time that people start using 1GB initrd, 
considering that the price of memory chips is decreasing quickly. Nowadays, 
even so-called embedded systems have 32MB or more memory. (So, when I see 
someone saying "necessary to optimize applications for embedded systems due 
to the resource limitations", I cannot stop laughing, since the target 
systems are always more powerful than my first "desktop computer".)

BTW, the current implementation of GRUB has the limitation of 2TB in the disk 
handling. We will have to solve this in near future.

Okuji


