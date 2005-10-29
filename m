Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EVgFG-0004w3-Qz
	for mharc-grub-devel@gnu.org; Fri, 28 Oct 2005 22:14:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EVgFF-0004vx-PM
	for grub-devel@gnu.org; Fri, 28 Oct 2005 22:14:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVgFE-0004va-HV
	for grub-devel@gnu.org; Fri, 28 Oct 2005 22:14:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVgFE-0004vX-Fm
	for grub-devel@gnu.org; Fri, 28 Oct 2005 22:14:56 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EVgFE-0006Vd-63
	for grub-devel@gnu.org; Fri, 28 Oct 2005 22:14:56 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id A35AD3C7A1EF5
	for <grub-devel@gnu.org>; Sat, 29 Oct 2005 04:16:17 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	29 Oct 05 02:16:17 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 29 Oct 2005 04:14:51 +0200
User-Agent: KMail/1.7.2
MIME-Version: 1.0
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_bstYDeGQCRt5wFY"
Message-Id: <200510290414.51962.okuji@enbug.org>
Subject: Fwd: Re: GRUB 1.91 on PowerPC ( FC4 ) does not find its conf file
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
X-List-Received-Date: Sat, 29 Oct 2005 02:14:58 -0000

--Boundary-00=_bstYDeGQCRt5wFY
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline



--Boundary-00=_bstYDeGQCRt5wFY
Content-Type: message/rfc822;
  name="forwarded message"
Content-Transfer-Encoding: 7bit
Content-Description: Sven Luther <sl@bplan-gmbh.de>: Re: GRUB 1.91 on PowerPC
	( FC4 ) does not find its conf file
Content-Disposition: inline

Return-Path: <okuji@gnu.org>
X-Original-To: okuji@enbug.org
Delivered-To: yo@openbrick.enbug.org
Received: from localhost [127.0.0.1] by localhost with POP3 (fetchmail-6.2.5)
	for yo@localhost (single-drop); Fri, 28 Oct 2005 20:28:25 +0200 (CEST)
Received: from fencepost.gnu.org (fencepost.gnu.org [199.232.76.164])
	by openbrick.enbug.org (Postfix) with ESMTP id 65FDA177464
	for <okuji@enbug.org>; Fri, 28 Oct 2005 20:25:34 +0200 (CEST)
Received: from okuji by fencepost.gnu.org with local (Exim 4.34)
	id 1EVYun-0007Z5-Kb
	for okuji@enbug.org; Fri, 28 Oct 2005 14:25:32 -0400
Received: from monty-python.gnu.org ([199.232.76.173])
	by fencepost.gnu.org with esmtp (Exim 4.34) id 1EVYuS-0007YD-NA
	for okuji@gnu.org; Fri, 28 Oct 2005 14:25:03 -0400
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.34) id 1EVYuS-0006T3-Cw
	for okuji@gnu.org; Fri, 28 Oct 2005 14:25:00 -0400
Received: from [199.232.76.165] (helo=lists.gnu.org)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EVYuS-0006T0-7R
	for okuji@gnu.org; Fri, 28 Oct 2005 14:25:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVYuR-0003za-Kk
	for okuji@gnu.org; Fri, 28 Oct 2005 14:24:59 -0400
Received: from localhost ([127.0.0.1] helo=lists.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVYuR-0003zR-HP
	for okuji@gnu.org; Fri, 28 Oct 2005 14:24:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EVYuP-0003xh-23
	for grub-devel-owner@gnu.org; Fri, 28 Oct 2005 14:24:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVYuN-0003xH-SX
	for grub-devel-owner@gnu.org; Fri, 28 Oct 2005 14:24:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVYuN-0003x3-O5
	for grub-devel-owner@gnu.org; Fri, 28 Oct 2005 14:24:55 -0400
Received: from [193.252.22.20] (helo=smtp12.wanadoo.fr)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EVYuN-0006S5-Hy
	for grub-devel-owner@gnu.org; Fri, 28 Oct 2005 14:24:55 -0400
Received: from me-wanadoo.net (localhost [127.0.0.1])
	by mwinf1204.wanadoo.fr (SMTP Server) with ESMTP id B847D1C00044
	for <grub-devel-owner@gnu.org>; Fri, 28 Oct 2005 20:24:54 +0200 (CEST)
Received: from pegasos (AStrasbourg-251-1-40-23.w82-126.abo.wanadoo.fr
	[82.126.157.23])
	by mwinf1204.wanadoo.fr (SMTP Server) with ESMTP id 6829E1C000BA
	for <grub-devel-owner@gnu.org>; Fri, 28 Oct 2005 20:24:54 +0200 (CEST)
X-ME-UUID: 20051028182454426.6829E1C000BA@mwinf1204.wanadoo.fr
Received: from sven by pegasos with local (Exim 4.50)
	id 1EVYst-0005ET-RD; Fri, 28 Oct 2005 20:23:23 +0200
Date: Fri, 28 Oct 2005 20:23:18 +0200
From: Sven Luther <sl@bplan-gmbh.de>
To: grub-devel-owner@gnu.org
Cc: sl@bplan-gmbh.de
Subject: Re: GRUB 1.91 on PowerPC ( FC4 ) does not find its conf file
Message-ID: <20051028182318.GD19779@localhost.localdomain>
References: <mailman.134452.1130523281.20276.grub-devel@gnu.org>
Mime-Version: 1.0
Content-Type: text/plain;
  charset=us-ascii
Content-Disposition: inline
In-Reply-To: <mailman.134452.1130523281.20276.grub-devel@gnu.org>
User-Agent: Mutt/1.5.9i
Errors-To: mailman-bounces@gnu.org
X-Spam-Checker-Version: SpamAssassin 2.63 (2004-01-11) on monty-python
X-Spam-Level: 
X-Spam-Status: No, hits=0.1 required=5.0 tests=RCVD_IN_SORBS autolearn=no 
	version=2.63
Sender: "Yoshinori K. Okuji" <okuji@gnu.org>
X-UIDL: j/V!!Ek&"!:4]"!7\["!
X-Bogosity: No, tests=bogofilter, spamicity=0.048068, version=0.94.4
	int  cnt   prob  spamicity histogram
	0.00 43 0.029226 0.021680 ###########################################
	0.10    8 0.110155 0.035991 ######## 0.20    0 0.000000 0.035991 
	0.30    0 0.000000 0.035991 0.40    0 0.000000 0.035991 
	0.50    0 0.000000 0.035991 0.60    0 0.000000 0.035991 
	0.70    0 0.000000 0.035991 0.80    0 0.000000 0.035991 
	0.90   10 0.971362 0.371104 ##########
X-UID: 

On Fri, Oct 28, 2005 at 02:14:41PM -0400, grub-devel-owner@gnu.org wrote:
> You are not allowed to post to this mailing list, and your message has
> been automatically rejected.  If you think that your messages are
> being rejected in error, contact the mailing list owner at
> grub-devel-owner@gnu.org.

Ok, i contact you :) I mean this is a reply to a mail Hollis CCed to the
grub-devel team, so i guess it is legit or something.

Friendly,

Sven Luther

> Date: Fri, 28 Oct 2005 20:12:52 +0200
> From: Sven Luther <sl@bplan-gmbh.de>
> To: Hollis Blanchard <hollis@penguinppc.org>
> Cc: The development of GRUB 2 <grub-devel@gnu.org>,
> 	Sven Luther <sl@bplan-gmbh.de>
> Subject: Re: GRUB 1.91 on PowerPC ( FC4 ) does not find its conf file
> Message-ID: <20051028181252.GA19779@localhost.localdomain>
> 
> On Fri, Oct 28, 2005 at 09:27:01AM -0500, Hollis Blanchard wrote:
> > On Oct 28, 2005, at 5:50 AM, Dennis Clarke wrote:
> > >
> > >ok boot hd:1 /grub/grubof.modules
> > >
> > >That works and gets me to GRUB
> > >
> > >then I type your commands above ...
> > >
> > >grub> suspend
> > >Run 'go' to resume GRUB.
> > >ok dev /chosen
> > >ok .properties
> > >name          "chosen"
> > >stdin         0xFDA01A0 (265945504)
> > >stdout        0xFD9FEF8 (265944824)
> > >bootpath      "/pci@80000000/ide@C,1/disk@0,0"
> > >bootargs      ""
> > >memory        0xFC54D40 (264588608)
> > >mmu           0xFC55D48 (264592712)
> > >ok
> > 
> > Ah, right. Pegasos firmware does not pass the boot arguments, so GRUB 
> > cannot determine where to load its config file from. In fact, both the 
> > filesystem path and the partition number are missing, so there's really 
> > no way to guess the location correctly.
> > 
> > If you are using the latest firmware, you will need to remind the 
> > Genesi folks about this problem (I have CCed Sven). I have not heard 
> > when they intend to release fixed firmware, or maybe they have already 
> > and you just need to install the update.
> 
> No, he is not, i fixed this, but want to find a solution to the claim
> problem we discussed the other day before giving out a new beta.
> 
> > I can't see any workarounds, since you can't pass any options to grub. 
> > I suppose you could hardcode "(hd,0)" as the default prefix in GRUB 
> > source... either that, or be happy you can use the "configfile" command 
> > (a feature yaboot lacks :).
> 
> there is the prefix=(hd,0) option no ? 
> 
> > >I then type "go" ( without the quotes ) and the screen goes black with
> > >the exception of this single line at the top :
> > >
> > >Failed to claim heap at 0x4000, len 0x1fb000
> > 
> > This is another Pegasos firmware bug. suspend works, but resume 
> > doesn't. Luckily, in this case suspend is all we needed for debug 
> > information. :)
> 
> Well. i think we spoke about this earlier, there is another command which
> works. We provided that info almost a year ago now, if i remember well :)
> 
> Friendly,
> 
> Sven Luther
> 
> 
> 







--Boundary-00=_bstYDeGQCRt5wFY--


