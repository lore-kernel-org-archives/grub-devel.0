Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K91pj-0000SG-70
	for mharc-grub-devel@gnu.org; Wed, 18 Jun 2008 13:52:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K91pi-0000RU-97
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:52:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K91pg-0000Pn-Mh
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:52:33 -0400
Received: from [199.232.76.173] (port=42954 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K91pg-0000Pe-GT
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:52:32 -0400
Received: from ns39764.ovh.net ([91.121.25.85]:54920 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1K91pg-0002LK-81
	for grub-devel@gnu.org; Wed, 18 Jun 2008 13:52:32 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 50EB23D985
	for <grub-devel@gnu.org>; Wed, 18 Jun 2008 19:56:22 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 18 Jun 2008 19:52:26 +0200
User-Agent: KMail/1.9.9
References: <20080616091535.GA17206@thorin> <20080617123348.GC12117@thorin>
	<20080617125423.GA13883@thorin>
In-Reply-To: <20080617125423.GA13883@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200806181952.27260.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Wed, 18 Jun 2008 17:52:34 -0000

On Tuesday 17 June 2008 14:54:23 Robert Millan wrote:
> On Tue, Jun 17, 2008 at 02:33:48PM +0200, Robert Millan wrote:
> > On Tue, Jun 17, 2008 at 02:22:15PM +0200, Robert Millan wrote:
> > > A problem I see here is that LZMA is licensed under GPLv2-only, so it'd
> > > probably take a rewrite of the decompressor for us to use it, or ask
> > > the author to make it "or later".
> > >
> > > By the looks (no explicit license header in individual files) I doubt
> > > it was an explicit decision to exclude GPLv3.  I'll try contact him.
> >
> > Actually, after checking:
> >
> >   http://www.gnu.org/licenses/gpl-faq.html#AllCompatibility
> >
> > it seems there's no problem.  But I'd like to see what Okuji thinks about
> > it.
>
> CCing him.

Which implementation of LZMA do you refer to? I think LZMA SDK is available 
under LGPL, and most of LZMA Utils is also under LGPL. So there should be no 
problem.

Okuji


