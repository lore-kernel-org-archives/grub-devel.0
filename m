Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SPJqE-0002Uu-Id
	for mharc-grub-devel@gnu.org; Tue, 01 May 2012 16:38:34 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52130)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel@SynchroDesign.COM>) id 1SPJqB-0002KH-7A
	for grub-devel@gnu.org; Tue, 01 May 2012 16:38:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel@SynchroDesign.COM>) id 1SPJq7-00055A-Nl
	for grub-devel@gnu.org; Tue, 01 May 2012 16:38:30 -0400
Received: from bebita.swaddleez.com ([198.144.208.177]:56437
	helo=bicho.SynchroDesign.COM) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel@SynchroDesign.COM>) id 1SPJq7-00054F-9o
	for grub-devel@gnu.org; Tue, 01 May 2012 16:38:27 -0400
Received: from bicho.SynchroDesign.COM (localhost [127.0.0.1])
	by bicho.SynchroDesign.COM (8.14.4/8.14.4/Debian-2ubuntu2) with ESMTP
	id q41KZ17l017981; Tue, 1 May 2012 13:35:02 -0700
Received: (from daniel@localhost)
	by bicho.SynchroDesign.COM (8.14.4/8.14.4/Submit) id q41KZ1lN017978;
	Tue, 1 May 2012 13:35:01 -0700
X-Authentication-Warning: bicho.SynchroDesign.COM: daniel set sender to
	daniel@SynchroDesign.COM using -f
Message-ID: <1335904501.31051.74.camel@localhost>
Subject: unsubscribe
From: Daniel Senderowicz <daniel@SynchroDesign.COM>
To: grub-devel@gnu.org
Date: Tue, 01 May 2012 13:35:01 -0700
In-Reply-To: <CAF-6-Q0m=ef3CdcOGDvMXYNaP5NV=49EkS5mjuv_fv4riBaPkQ@mail.gmail.com>
References: <CAF-6-Q3wDjwHRCmuAgc8BWkJaASjOH7RULbyxU7N0qywigSA7Q@mail.gmail.com>
	<4FA034B2.2030400@gmail.com>
	<CAF-6-Q2nj3Jh7e=0dovm6RDSa8FY9jJgT3mEB33Y3Y-MVDd9Tw@mail.gmail.com>
	<CAF-6-Q3UShPLwV1d_iKg1K-GcSxdj5CzABAz=hc76seHOWNJzA@mail.gmail.com>
	<4FA03FF2.30607@gmail.com>
	<CAF-6-Q1E1LfngAmajoVBdth-GinQqYBgOSuM6mCh9m5-49dXQw@mail.gmail.com>
	<4FA04234.2060002@gmail.com>
	<CAF-6-Q3Fojnk7FTm9BF+YzKSs3eNZ=iXjRqh1tmhT-61WrJm-g@mail.gmail.com>
	<4FA0448F.2040901@gmail.com>
	<CAF-6-Q0m=ef3CdcOGDvMXYNaP5NV=49EkS5mjuv_fv4riBaPkQ@mail.gmail.com>
Organization: SynchroDesign Incorporated
Content-Type: multipart/alternative; boundary="=-GPVT7sLNa3ymaCJMvWHm"
X-Mailer: Evolution 3.2.2- 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 198.144.208.177
Cc: daniel@SynchroDesign.COM
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 01 May 2012 20:38:33 -0000


--=-GPVT7sLNa3ymaCJMvWHm
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please unsubscribe

On Wed, 2012-05-02 at 04:34 +0800, Bean wrote:

> On Wed, May 2, 2012 at 4:16 AM, Vladimir '=CF=86-coder/phcoder' Serbinenk=
o
> <phcoder@gmail.com> wrote:
> > On 01.05.2012 22:09, Bean wrote:
> >> On Wed, May 2, 2012 at 4:06 AM, Vladimir '=CF=86-coder/phcoder' Serbin=
enko
> >> <phcoder@gmail.com> wrote:
> >>> On 01.05.2012 22:02, Bean wrote:
> >>>> Hi,
> >>>>
> >>>> Yeah, I have a patch that save the buffer for later use when there i=
s
> >>>> no data, it can solve the unnecessary alloc/free loop.
> >>> No, what I mean: allocate a buffer once for every card and then do
> >>> send/recv with only this buffer and copy to/from it when necessary. T=
his
> >>> way if the card DMAs the packet to the same buffer it won't corrupt
> >>> anything.
> >> Hi,
> >>
> >> It's not ok with fragmentation, since there could be multiple ethernet
> >> packet for an ip packet, we need to store the buffer for assembling.
> > We use the buffer I said only for actual calls. It's copied to
> > newly-allocated packet as soon as the call returns.
>=20
> Hi,
>=20
> Yeah, after more thought, it's doable. We can use a ring buffer for
> current active ip frames, and copy ethernet frame to it. This way we
> can get rid of the rsm dynamic queue. It can also get rid of tons of
> grub_netbuff_free scattered around in various layers.
>=20



--=-GPVT7sLNa3ymaCJMvWHm
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 TRANSITIONAL//EN">
<HTML>
<HEAD>
  <META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; CHARSET=3DUTF-8">
  <META NAME=3D"GENERATOR" CONTENT=3D"GtkHTML/4.1.92">
</HEAD>
<BODY>
Please unsubscribe<BR>
<BR>
On Wed, 2012-05-02 at 04:34 +0800, Bean wrote:
<BLOCKQUOTE TYPE=3DCITE>
<PRE>
On Wed, May 2, 2012 at 4:16 AM, Vladimir '&#966;-coder/phcoder' Serbinenko
&lt;<A HREF=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</A>&gt; wrote:
&gt; On 01.05.2012 22:09, Bean wrote:
&gt;&gt; On Wed, May 2, 2012 at 4:06 AM, Vladimir '&#966;-coder/phcoder' Se=
rbinenko
&gt;&gt; &lt;<A HREF=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</A>&gt;=
 wrote:
&gt;&gt;&gt; On 01.05.2012 22:02, Bean wrote:
&gt;&gt;&gt;&gt; Hi,
&gt;&gt;&gt;&gt;
&gt;&gt;&gt;&gt; Yeah, I have a patch that save the buffer for later use wh=
en there is
&gt;&gt;&gt;&gt; no data, it can solve the unnecessary alloc/free loop.
&gt;&gt;&gt; No, what I mean: allocate a buffer once for every card and the=
n do
&gt;&gt;&gt; send/recv with only this buffer and copy to/from it when neces=
sary. This
&gt;&gt;&gt; way if the card DMAs the packet to the same buffer it won't co=
rrupt
&gt;&gt;&gt; anything.
&gt;&gt; Hi,
&gt;&gt;
&gt;&gt; It's not ok with fragmentation, since there could be multiple ethe=
rnet
&gt;&gt; packet for an ip packet, we need to store the buffer for assemblin=
g.
&gt; We use the buffer I said only for actual calls. It's copied to
&gt; newly-allocated packet as soon as the call returns.

Hi,

Yeah, after more thought, it's doable. We can use a ring buffer for
current active ip frames, and copy ethernet frame to it. This way we
can get rid of the rsm dynamic queue. It can also get rid of tons of
grub_netbuff_free scattered around in various layers.

</PRE>
</BLOCKQUOTE>
<BR>
</BODY>
</HTML>

--=-GPVT7sLNa3ymaCJMvWHm--

