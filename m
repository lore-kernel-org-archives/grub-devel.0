Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dszol-0003Es-VF
	for mharc-grub-devel@gnu.org; Thu, 14 Jul 2005 05:15:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dszoh-0003DB-Vi
	for grub-devel@gnu.org; Thu, 14 Jul 2005 05:15:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dszoe-0003Bn-Kb
	for grub-devel@gnu.org; Thu, 14 Jul 2005 05:15:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dszc6-0000vp-1C
	for grub-devel@gnu.org; Thu, 14 Jul 2005 05:02:40 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DszBu-0006rc-PD
	for grub-devel@gnu.org; Thu, 14 Jul 2005 04:35:34 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id CC359FEFF2FA
	for <grub-devel@gnu.org>; Thu, 14 Jul 2005 10:27:17 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=[::1]) by ASSP-nospam ;
	14 Jul 05 08:27:17 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 14 Jul 2005 10:27:00 +0200
User-Agent: KMail/1.7.2
References: <42D4129A.6010802@yahoo.fr> <42D59268.4090005@yahoo.fr>
	<23f63ec505913b950c9734eee2477a7b@penguinppc.org>
In-Reply-To: <23f63ec505913b950c9734eee2477a7b@penguinppc.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200507141027.00171.okuji@enbug.org>
Subject: Re: [PATCH] sparc64 (common & specific files)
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
X-List-Received-Date: Thu, 14 Jul 2005 09:15:41 -0000

On Thursday 14 July 2005 02:43, Hollis Blanchard wrote:
> On Jul 13, 2005, at 5:15 PM, Vincent Pelletier wrote:
> > Marco Gerards wrote:
> >> For which reason?
> >>
> >> But if it should be more precise, it should be a grub_uint64_t.
> >
> > If the architecture give us a 32 bit number, we won't invent the
> > remaining 32 bits...
>
> We don't invent them; they are 0.

Please do not extend it to 64-bit on i386. 64-bit variables consume more 
registers and enlarge the binary code. GRUB does not have to be very precise 
about the time, so I prefer 32-bit here for all architectures. If you have a 
good reason to use 64-bit except that the native representation is 64-bit, 
let me know.

Okuji


