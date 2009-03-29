Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LntMd-0007wo-23
	for mharc-grub-devel@gnu.org; Sun, 29 Mar 2009 07:39:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LntMa-0007vl-Dy
	for grub-devel@gnu.org; Sun, 29 Mar 2009 07:39:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LntMZ-0007uu-Gh
	for grub-devel@gnu.org; Sun, 29 Mar 2009 07:39:39 -0400
Received: from [199.232.76.173] (port=47301 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LntMY-0007uj-HE
	for grub-devel@gnu.org; Sun, 29 Mar 2009 07:39:38 -0400
Received: from mail.nexedi.com ([91.121.25.85]:37911 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1LntMY-0004dm-5X
	for grub-devel@gnu.org; Sun, 29 Mar 2009 07:39:38 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 74ECD3D9F8
	for <grub-devel@gnu.org>; Sun, 29 Mar 2009 13:39:35 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 29 Mar 2009 20:39:31 +0900
User-Agent: KMail/1.9.10
References: <ca0f59980903290225u784b2421u5a50a9822ae27c7d@mail.gmail.com>
	<200903291909.56201.okuji@enbug.org> <49CF520D.8090506@nic.fi>
In-Reply-To: <49CF520D.8090506@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200903292039.31854.okuji@enbug.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Split of the normal mode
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
X-List-Received-Date: Sun, 29 Mar 2009 11:39:41 -0000

On Sunday 29 March 2009 19:48:45 Vesa J=E4=E4skel=E4inen wrote:
> Yoshinori K. Okuji wrote:
> > You should select compile-time "loading" (i.e. linking) whenever
> > possible. If a function is loaded eventually, it should be linked at
> > compile time.
> >
> > You should select automatic loading, if you need runtime linking.
> >
> > Manual loading should be considered evil, in principle.
>
> I agree.
>
> > FYI, I am planning to make a full review of recent changes (i.e. all
> > changes made after I stopped reviewing every patch), and
> > trash/revert/rewrite/blame everything I don't like. Changes made for no
> > good reason must be all reverted.
> >
> > In brief, I take back the leadership of this project for general
> > directions. For some subsystems (e.g. the coreboot support), I continue
> > leaving the responsibility to those who know better or are more active.
> > Once the current code is reviewed and fixed (at some degree), I will ma=
ke
> > a new release.
> >
> > Any objection?
>
> Not really. I will make some grief, but it might be a good thing in
> overall.
>
> I would thou propose that you discuss the issue on mailing list so we
> can probably fine tune principles and objectives of GRUB 2 at the same
> time.

I will.

Thanks,
Okuji


