Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KIrfg-00033m-JI
	for mharc-grub-devel@gnu.org; Tue, 15 Jul 2008 17:02:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KIrfe-00033M-Cb
	for grub-devel@gnu.org; Tue, 15 Jul 2008 17:02:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KIrfc-000331-Gv
	for grub-devel@gnu.org; Tue, 15 Jul 2008 17:02:49 -0400
Received: from [199.232.76.173] (port=56357 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KIrfc-00032y-Cu
	for grub-devel@gnu.org; Tue, 15 Jul 2008 17:02:48 -0400
Received: from ns39764.ovh.net ([91.121.25.85]:46175 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1KIrfc-0002rE-0g
	for grub-devel@gnu.org; Tue, 15 Jul 2008 17:02:48 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 7769D3DC75
	for <grub-devel@gnu.org>; Tue, 15 Jul 2008 23:08:24 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 15 Jul 2008 23:02:44 +0200
User-Agent: KMail/1.9.9
References: <200807130354.44386.okuji@enbug.org> <1216039065.9995.28.camel@dv>
In-Reply-To: <1216039065.9995.28.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200807152302.44888.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: subversion repository structure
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
X-List-Received-Date: Tue, 15 Jul 2008 21:02:50 -0000

On Monday 14 July 2008 14:37:45 Pavel Roskin wrote:
> On Sun, 2008-07-13 at 03:54 +0200, Yoshinori K. Okuji wrote:
> > Hello,
> >
> > Thank all of you for making effort on moving the version control system
> > to Subversion. I think this is a big improvement, and I like it.
> >
> > Now, I would like to talk about the structure. Currently, it looks like
> > this:
> >
> > trunk/
> >       grub/
> >       grub2/
> > tags/
> >       release*/
> > branches/
> >       prepare*/
> >
> > IMO, this is not very convenient. This means that, when we want to
> > create, say, version 1.99, we would tag both grub and grub2. This does
> > not sound good to me.
>
> If you look into any directory under tags or branches, is will have
> either grub or grub2.  So not everything needs to be "tagged" (there is
> no real tagging in Subversion, just copying).

Sure. My question is more related to human understanding.

> Anyway, the current layout is in disagreement with the standard
> Subversion practices.
>
> > So, I think that this would be more appropriate:
> >
> > grub/
> >       trunk/
> >       tags/
> >       branches/
> > grub2/
> >       trunk/
> >       tags/
> >       branches/
> >
> > Since grub and grub2 are totally different, it would be better to
> > segregate them completely this way.
> >
> > What is your opinion?
>
> I think grub should be a branch, e.g. grub-legacy.  It is our stable
> branch essentially.  Even if the code is different, the purpose is the
> same.

I don't agree on this. GRUB Legacy and GRUB 2 are developed fully 
independently (if any). If we follow your way, the repository would look like 
this:

branches/
  grub-legacy/
  prepare_0_97/
  prepare_0_98/
  prepare_1_98/
  prepare_1_99/
  ...

I feel that this has no logical structure. When we make a branch for GRUB 2, 
we put it under branches, when we modify the "trunk" of GRUB Legacy, we do 
under branches, when we make a branch for GRUB Legacy, we use branches...

Regards,
Okuji


