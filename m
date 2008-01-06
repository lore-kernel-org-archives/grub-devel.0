Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JBeTX-0007Yx-4s
	for mharc-grub-devel@gnu.org; Sun, 06 Jan 2008 18:00:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JBeTV-0007Xl-Un
	for grub-devel@gnu.org; Sun, 06 Jan 2008 18:00:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JBeTQ-0007M7-Gc
	for grub-devel@gnu.org; Sun, 06 Jan 2008 18:00:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JBeTP-0007M1-Vg
	for grub-devel@gnu.org; Sun, 06 Jan 2008 18:00:08 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JBeTP-0003Cr-SI
	for grub-devel@gnu.org; Sun, 06 Jan 2008 18:00:08 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 773893EB24
	for <grub-devel@gnu.org>; Mon,  7 Jan 2008 00:05:02 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 7 Jan 2008 00:00:02 +0100
User-Agent: KMail/1.9.4
References: <200710141556.22613.plr.vincent@gmail.com>
	<20080102222238.GA13898@thorin>
	<200801051141.17390.okuji@enbug.org>
In-Reply-To: <200801051141.17390.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200801070000.02943.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [non-finalised patch] reiserfs handling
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
X-List-Received-Date: Sun, 06 Jan 2008 23:00:14 -0000

On Saturday 05 January 2008 11:41, Yoshinori K. Okuji wrote:
> On Wednesday 02 January 2008 23:22, Robert Millan wrote:
> > On Tue, Dec 25, 2007 at 12:51:35PM +0100, Yoshinori K. Okuji wrote:
> > > On Sunday 14 October 2007 15:56, Vincent Pelletier wrote:
> > > > Attached is my work on reiserfs handling.
> > >
> > > Has anybody tried his patch? If you have reiserfs, please test it and
> > > let me know the result. I am willing to clean up his patch and commit
> > > it.
> >
> > I installed a pristine Debian etch with reiserfs to test, and get
> > "unaligned pointer" error followed by grub_abort().
> >
> > However, if it works for simple test cases I think it'd still be a good
> > idea to clean it up and check it in.  This would encourage other people
> > to debug and improve it.
>
> Thank you for your report. I will work on it.

So I have worked with Vincent on the reiserfs support today. Now it's somehow 
working, although I didn't test it very much.

Okuji


