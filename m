Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FWFYj-0003mW-CN
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2006 12:29:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FWFYi-0003m2-1b
	for grub-devel@gnu.org; Wed, 19 Apr 2006 12:29:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FWFYh-0003li-Ax
	for grub-devel@gnu.org; Wed, 19 Apr 2006 12:29:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FWFYh-0003lf-6s
	for grub-devel@gnu.org; Wed, 19 Apr 2006 12:29:39 -0400
Received: from [66.111.4.25] (helo=out1.smtp.messagingengine.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FWFZp-0008WE-Rv
	for grub-devel@gnu.org; Wed, 19 Apr 2006 12:30:49 -0400
Received: from frontend2.internal (frontend2.internal [10.202.2.151])
	by frontend1.messagingengine.com (Postfix) with ESMTP id CAA7DD4C0E5
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 12:29:37 -0400 (EDT)
Received: from frontend3.messagingengine.com ([10.202.2.152])
	by frontend2.internal (MEProxy); Wed, 19 Apr 2006 12:29:03 -0400
X-Sasl-enc: oN3XcmxxQa25NhnNGpOTfx+gt1796oGEdaDn8NV+hH9o 1145464143
Received: from basalt.austin.ibm.com (pixpat.austin.ibm.com [192.35.232.241])
	by frontend3.messagingengine.com (Postfix) with ESMTP id 5926F9F8C
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 12:29:03 -0400 (EDT)
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <44466456.7060807@nic.fi>
References: <Pine.LNX.4.64.0604021349320.1262@indiana.corp.fedex.com>
	<87vetsw6yi.fsf@xs4all.nl>
	<Pine.LNX.4.64.0604191909360.7064@boston.corp.fedex.com>
	<87acaherxl.fsf@xs4all.nl>  <44466456.7060807@nic.fi>
Content-Type: text/plain; charset=utf-8
Date: Wed, 19 Apr 2006 11:30:44 -0500
Message-Id: <1145464245.9435.3.camel@basalt.austin.ibm.com>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.0 (2.6.0-1) 
Content-Transfer-Encoding: quoted-printable
Subject: Re: grub cvs ... configfile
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
X-List-Received-Date: Wed, 19 Apr 2006 16:29:40 -0000

On Wed, 2006-04-19 at 19:24 +0300, Vesa J=C3=A4=C3=A4skel=C3=A4inen wrote=
:
> Marco Gerards wrote:
> > Oh sorry, I forgot to reply on this one.  It should all be fixed in
> > CVS.  Your menu entries should look like this:
> >=20
> > @ foo {
> >   linux ...
> >   initrd ...
> > }
> >=20
> > @ bar {
> >   ...
> >   ...
> > }
>=20
> Hi,
>=20
> I think the menuentry were much better and more descriptive. I don't
> think there is a need to have both and it only confuses people. So I
> would propose to remove @-version.

I agree. The "@" is a very odd syntax. Since "menuentry" works as well,
I think "@" should be removed.

-Hollis



