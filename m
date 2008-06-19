Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K99gM-0002Ks-1d
	for mharc-grub-devel@gnu.org; Wed, 18 Jun 2008 22:15:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K99gJ-0002Ih-SN
	for grub-devel@gnu.org; Wed, 18 Jun 2008 22:15:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K99gI-0002HB-5F
	for grub-devel@gnu.org; Wed, 18 Jun 2008 22:15:23 -0400
Received: from [199.232.76.173] (port=51300 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K99gI-0002H2-1a
	for grub-devel@gnu.org; Wed, 18 Jun 2008 22:15:22 -0400
Received: from ns39764.ovh.net ([91.121.25.85]:56445 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1K99gH-0002nO-Qs
	for grub-devel@gnu.org; Wed, 18 Jun 2008 22:15:22 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id F1DFD3D991
	for <grub-devel@gnu.org>; Thu, 19 Jun 2008 04:19:13 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 19 Jun 2008 04:14:01 +0200
User-Agent: KMail/1.9.9
References: <20080616091535.GA17206@thorin> <20080618221502.GA24751@thorin>
	<1213833412.5258.5.camel@dv>
In-Reply-To: <1213833412.5258.5.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200806190414.03881.okuji@enbug.org>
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
X-List-Received-Date: Thu, 19 Jun 2008 02:15:24 -0000

On Thursday 19 June 2008 01:56:52 Pavel Roskin wrote:
> On Thu, 2008-06-19 at 00:15 +0200, Robert Millan wrote:
> > > Which implementation of LZMA do you refer to? I think LZMA SDK is
> > > available under LGPL, and most of LZMA Utils is also under LGPL. So
> > > there should be no problem.
> >
> > I expected that LGPL 2.1 wouldn't be compatible with GPL 3, but it seems
> > that it is;  so unless I missed something there's no problem at all.
>
> It would be fine if we were just linking against lzma.  In this case,
> software using GPLv3 would have at least the same rights as proprietary
> software that is allowed to do that.
>
> But we are going to incorporate the decompression function into the
> bootloader, and that may not be allowed by LGPL.  I don't think it would
> be allowed for proprietary software.  It would be a derived work
> regardless of the library exceptions.

I took a look at lzma 4.32.6. All code in liblzmadec is licensed with LGPL 2.1 
or any later version. So where is the problem?

Okuji


