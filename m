Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Crz7H-0007PL-Cf
	for mharc-grub-devel@gnu.org; Fri, 21 Jan 2005 08:46:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Crz7F-0007Ob-KF
	for grub-devel@gnu.org; Fri, 21 Jan 2005 08:46:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Crz7D-0007Ng-PB
	for grub-devel@gnu.org; Fri, 21 Jan 2005 08:46:19 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Crz7D-0007NL-M5
	for grub-devel@gnu.org; Fri, 21 Jan 2005 08:46:19 -0500
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Crytv-0002L6-Lp
	for grub-devel@gnu.org; Fri, 21 Jan 2005 08:32:35 -0500
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id A8D69F8DE7E5
	for <grub-devel@gnu.org>; Fri, 21 Jan 2005 14:32:33 +0100 (CET)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	21 Jan 05 13:32:33 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 21 Jan 2005 14:32:54 +0100
User-Agent: KMail/1.7.1
References: <87mzv3vdvt.fsf@marco.marco-g.com>
In-Reply-To: <87mzv3vdvt.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200501211432.54494.okuji@enbug.org>
Subject: Re: Loopback device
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
X-List-Received-Date: Fri, 21 Jan 2005 13:46:22 -0000

On Friday 21 January 2005 01:12, Marco Gerards wrote:
> Here is a patch to add loopback support to GRUB.  Although a lot of
> people told me they would find it useful, I just wrote it out of
> boredom without thinking about its use, just to figure out how hard
> it would be.

That's great. That is the very thing I wanted to have.

BTW, I think it is better to make it possible to choose a device type 
(i.e. if it has a partition table or not). I'm always annoyed with that 
Linux cannot deal with a hard disk image.

Okuji


