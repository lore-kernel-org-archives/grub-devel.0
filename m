Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1BE8lG-00027D-VS
	for mharc-grub-devel@gnu.org; Thu, 15 Apr 2004 11:26:42 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1BE8lC-000256-JR
	for grub-devel@gnu.org; Thu, 15 Apr 2004 11:26:38 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1BE8ke-0001nP-Ju
	for grub-devel@gnu.org; Thu, 15 Apr 2004 11:26:35 -0400
Received: from [12.25.1.128] (helo=gtfw2.enterasys.com)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1BE8hL-0000OH-6G
	for grub-devel@gnu.org; Thu, 15 Apr 2004 11:22:39 -0400
Received: from NHROCAVG2.ets.enterasys.com (nhrocavg2.enterasys.com
	[134.141.79.124])
	by gtfw2.enterasys.com (0.25.1/8.12.6) with ESMTP id i3FFMWTD022074
	for <grub-devel@gnu.org>; Thu, 15 Apr 2004 11:22:32 -0400 (EDT)
Received: from NHROCCNC1.ets.enterasys.com ([134.141.79.124]) by
	134.141.79.124 with InterScan Messaging Security Suite;
	Thu, 15 Apr 2004 11:22:32 -0400
Received: from source ([134.141.77.90]) by host ([134.141.79.124]) with SMTP; 
	Thu, 15 Apr 2004 11:22:32 -0400
Received: from maandmbx1 ([134.141.93.30]) by NHROCCNC1.ets.enterasys.com with
	Microsoft SMTPSVC(5.0.2195.6713); Thu, 15 Apr 2004 11:22:32 -0400
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-MimeOLE: Produced By Microsoft Exchange V6.5.6944.0
Date: Thu, 15 Apr 2004 11:22:31 -0400
Message-ID: <C28780ABC637504896EB86B4FB75FFBF98C0D8@MAANDMBX1.ets.enterasys.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: grub fails to tftp a file with more than 64K blocks
Thread-Index: AcQi3xv6a9r7wwCYQR624VsMUIoUPQAHZrPQ
From: "Guzovsky, Eduard" <eguzovsk@enterasys.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
X-OriginalArrivalTime: 15 Apr 2004 15:22:32.0184 (UTC)
	FILETIME=[78CABF80:01C422FD]
X-pstn-version: pmps:sps_win32_1_1_0c1 pase:2.5
X-pstn-levels: (C:92.2131 M:98.9599 P:95.9108 R:95.9108 S:94.5226 )
X-pstn-settings: 4 (0.2500:0.2500) p:13 m:13 c:14 r:13
X-pstn-addresses: from <eguzovsk@enterasys.com> forward (org good) 
Subject: RE: grub fails to tftp a file with more than 64K blocks
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 15 Apr 2004 15:26:40 -0000

Thanks. I did not realize the bug-grub mailing list is for the patches.
I'll follow the rules next time.

-Ed


-----Original Message-----
From: grub-devel-bounces+eguzovsk=3Denterasys.com@gnu.org
[mailto:grub-devel-bounces+eguzovsk=3Denterasys.com@gnu.org] On Behalf =
Of
Yoshinori K. Okuji
Sent: Thursday, April 15, 2004 7:37 AM
To: The development of GRUB 2
Subject: Re: grub fails to tftp a file with more than 64K blocks

On Wednesday 14 April 2004 04:39, Guzovsky, Eduard wrote:
> Grub version 0.94 with (or without) "grub-0[1].94-diskless-1.patch"
> fails to tftp a file with more than 64K blocks. Bellow is a fix. Note
> that the bug exists in buf_fill() function.

Thanks for your contribution, but this is not the right place to send=20
your patch. grub-devel is used for GRUB 2 but not for GRUB legacy.=20
bug-grub is used for patches against GRUB legacy instead.

This time, I accept your patch here, but please use bug-grub rather than

grub-devel from now on.

Also, I'd like you to read the instructions on how to send patches in=20
the manual. It should say that:

1. Unified format is desirable as a diff format.
2. Reverse patches are not good.
3. You should write a ChangeLog entry for your change.

Okuji



_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://mail.gnu.org/mailman/listinfo/grub-devel




