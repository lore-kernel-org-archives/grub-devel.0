Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CadRP-00040G-Fz
	for mharc-grub-devel@gnu.org; Sat, 04 Dec 2004 12:11:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CadRN-0003zj-H5
	for grub-devel@gnu.org; Sat, 04 Dec 2004 12:11:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CadRN-0003zX-4s
	for grub-devel@gnu.org; Sat, 04 Dec 2004 12:11:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CadRN-0003zU-2n
	for grub-devel@gnu.org; Sat, 04 Dec 2004 12:11:25 -0500
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CadHf-00023n-7S
	for grub-devel@gnu.org; Sat, 04 Dec 2004 12:01:23 -0500
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id A71FCF580FE6
	for <grub-devel@gnu.org>; Sat,  4 Dec 2004 18:01:21 +0100 (CET)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	4 Dec 04 17:01:20 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 4 Dec 2004 18:03:16 +0100
User-Agent: KMail/1.6.1
References: <87actg8ehq.fsf@marco.marco-g.com>
	<200412031818.45358.okuji@enbug.org>
	<874qj2xecp.fsf@marco.marco-g.com>
In-Reply-To: <874qj2xecp.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Disposition: inline
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200412041803.16687.okuji@enbug.org>
Subject: Re: Partition modules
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
X-List-Received-Date: Sat, 04 Dec 2004 17:11:25 -0000

On Saturday 04 December 2004 16:39, Marco Gerards wrote:
> For some reason I can not commit this patch.  I get the following
> message:
>
> cvs commit: [15:39:54] waiting for uid65534's lock in
> /cvsroot/grub/grub2/disk/powerpc/ieee1275
>
> Can someone please help me with this problem?

It is a so-called cvs lock. Ask savannah-hackers.

Okuji


