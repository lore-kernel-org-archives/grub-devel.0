Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EVKiS-0006uV-Av
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2005 23:15:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EVKiQ-0006uN-VB
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:15:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVKiP-0006uB-I3
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:15:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVKiP-0006u8-Fc
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:15:37 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EVKiP-0006ZK-DR
	for grub-devel@gnu.org; Thu, 27 Oct 2005 23:15:37 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 4F3323C32E16F
	for <grub-devel@gnu.org>; Fri, 28 Oct 2005 05:16:34 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	28 Oct 05 03:16:33 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 28 Oct 2005 05:15:35 +0200
User-Agent: KMail/1.7.2
References: <200510212320.31578.T.E.Baldwin99@members.leeds.ac.uk>
	<1c89c6dfa87fc51b6267b7802c9fc2e1@penguinppc.org>
In-Reply-To: <1c89c6dfa87fc51b6267b7802c9fc2e1@penguinppc.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200510280515.35862.okuji@enbug.org>
Subject: Re: ls and grub_vsprintf bug fixes.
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
X-List-Received-Date: Fri, 28 Oct 2005 03:15:39 -0000

On Sunday 23 October 2005 04:57 am, Hollis Blanchard wrote:
> On Oct 21, 2005, at 5:20 PM, Timothy Baldwin wrote:
> > Normal mode ls leaks disk handles because it doesn't close files
> > properly.
> > grub_vsprintf doesn't terminate a string it passes to grub_strtoul.
>
> Have these fixes been applied? Savannah seems to be down, so I can't
> tell. :(

Done. BTW, Hollis, you can apply patches from others, when you think they are 
good.

Okuji


