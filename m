Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C35Xt-0005De-0d
	for mharc-grub-devel@gnu.org; Fri, 03 Sep 2004 00:19:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C35Xp-0005CB-Pe
	for grub-devel@gnu.org; Fri, 03 Sep 2004 00:19:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C35Xo-0005Bd-KF
	for grub-devel@gnu.org; Fri, 03 Sep 2004 00:19:25 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C35Xo-0005Ba-HY
	for grub-devel@gnu.org; Fri, 03 Sep 2004 00:19:24 -0400
Received: from [207.217.120.228] (helo=mynah.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C35SK-0005gl-TZ
	for grub-devel@gnu.org; Fri, 03 Sep 2004 00:13:45 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[192.168.0.6])
	by mynah.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C35SJ-0002Ru-4A
	for grub-devel@gnu.org; Thu, 02 Sep 2004 21:13:43 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87acwafjfc.fsf@marco.marco-g.com>
References: <5E93E1B4-FBD5-11D8-806D-000A95A0560C@penguinppc.org>
	<87acwafjfc.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <A329F3C8-FD5F-11D8-9CDE-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Thu, 2 Sep 2004 23:13:40 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79d7f020ef765dc876d3c9d36d1b91c686350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: Re: Open Firmware: search devalias children for disks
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
X-List-Received-Date: Fri, 03 Sep 2004 04:19:26 -0000

On Sep 1, 2004, at 4:05 AM, Marco Gerards wrote:
>
> Absolutely!  Have you tested the linux loader, BTW?

I'm pleased to report that I just got Linux 2.6 booted via grub2 on Old 
World Macintosh. I was having trouble with a 2.2.19 kernel before that 
(yes, I haven't touched this box in that long), but 2.6 did the trick. 
:D

I removed the BAT mappings from cmain.c and instead used OF's "map" 
method to map in the kernel. Strangely enough, "claim" does not create 
mappings (this is explicitly stated in IEEE1275). Avoiding BATs may not 
be necessary at the moment, but it's worth pointing out that POWER4 and 
POWER5 chips lack BAT translation registers...

FYI, the linux loader didn't need any modifications other than adding a 
"map" call-method in addition to the current "claim".

-Hollis



