Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BVTVu-0006IW-9p
	for mharc-grub-devel@gnu.org; Wed, 02 Jun 2004 07:02:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BVTVr-0006Ha-MZ
	for grub-devel@gnu.org; Wed, 02 Jun 2004 07:02:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BVTVp-0006GZ-PP
	for grub-devel@gnu.org; Wed, 02 Jun 2004 07:02:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BVTVp-0006GU-Li
	for grub-devel@gnu.org; Wed, 02 Jun 2004 07:02:25 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BVTV5-0005C7-3a
	for grub-devel@gnu.org; Wed, 02 Jun 2004 07:01:39 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP
	id 22427F0950B8; Wed,  2 Jun 2004 07:01:38 -0400 (EDT)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: ebik@ucw.cz, The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 2 Jun 2004 13:05:24 +0200
User-Agent: KMail/1.5.3
References: <20040602102423.GB1629@artax.karlin.mff.cuni.cz>
In-Reply-To: <20040602102423.GB1629@artax.karlin.mff.cuni.cz>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200406021305.24190.okuji@enbug.org>
Cc: 
Subject: Re: sctripting in grub
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Wed, 02 Jun 2004 11:02:29 -0000

On Wednesday 02 June 2004 12:24, Tomas Ebenlendr wrote:
> One part of TODO is grub scripting. Which way this should be done?
> command source? - should it have own module? (dynamic/static)?
>  + some commands for scripting (if/then/else, goto)

I think this was discussed in PUPA (with Marco?), and the conclusion was 
that a shell script would be preferable for this. Could you look at the 
archive of pupa-devel:

http://lists.gnu.org/archive/html/pupa-devel/

I don't remember when we discussed this exactly.

> PS: How I distinguish dynamic modules (that can be runtime loaded)
> and modules that are staticaly in kernel? (such as cat, boot, ....)

kernel should not be extended unless necessary. The kernel only 
implements a minimal environment which is required to rescue a system.

> PPS: What does the normal mode?

The normal mode is what we want to work on normally. The rescue mode is 
to rescue a system. For example, the rescue mode does not implement any 
menu interface because this is not essential to boot up a system. So 
this kind of high-level features should be implemented in the normal 
mode.

Here is an analogy:

GRUB Legacy        GRUB 2
Stage1             boot
Stage1.5           rescue
Stage2             normal

The main difference is that the rescue mode can boot an OS, while Stage 
1.5 cannot.

Okuji



