Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CJHyU-0000jG-4P
	for mharc-grub-devel@gnu.org; Sun, 17 Oct 2004 16:49:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CJHyT-0000j4-5b
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:49:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CJHyS-0000ie-7g
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:49:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CJHyS-0000ib-4H
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:49:52 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CJHqp-0006XM-L5
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:41:59 -0400
Received: from localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 290EDF5EA492
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 22:41:59 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 17 Oct 2004 22:42:34 +0200
User-Agent: KMail/1.6.1
References: <87pt3kj56d.fsf@marco.marco-g.com>
	<878ya5nncv.fsf@marco.marco-g.com>
	<20041017203115.GA12214@artax.karlin.mff.cuni.cz>
In-Reply-To: <20041017203115.GA12214@artax.karlin.mff.cuni.cz>
MIME-Version: 1.0
Content-Disposition: inline
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200410172242.34570.okuji@enbug.org>
Subject: Re: NESTED_FUNC_ATTR (was: Re: iso9660 support)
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
X-List-Received-Date: Sun, 17 Oct 2004 20:49:53 -0000

On Sunday 17 October 2004 22:31, Tomas Ebenlendr wrote:
> Hmm, so you want to have grub-setup, and install mechanism in grub
> (because of some grub rescue floppy, or so). I thought there will be
> one mechanism common for both cases. (This is grub legacy feature,
> isn't it?)

In GRUB 2, I don't intend to have an install mechanism in GRUB itself.

This feature is rarely useful nowadays, because it is necessary to put 
GRUB files in an appropriate place, reboot your machine then install 
it. After I wrote the grub shell, almost all people install GRUB under 
an OS but not from a boot floppy, since you don't need to reboot your 
machine any longer.

Okuji


