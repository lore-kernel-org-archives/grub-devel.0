Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gvpMD-0002f0-A0
	for mharc-grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:41 -0500
Received: from eggs.gnu.org ([209.51.188.92]:38392)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gvpM9-0002dj-KC
	for grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gvpM8-0003VI-Bc
	for grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:37 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43493)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gvpM7-0003Nh-8e
	for grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:35 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57258 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1680750AbfBRTCd convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Mon, 18 Feb 2019 20:02:33 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 18 Feb 2019 20:02:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	nvinson234@gmail.com
Subject: Re: [PATCH] Add knobs to allow non-initrd boot config
Message-ID: <20190218190230.dcurpisft5amo3mh@tomti.i.net-space.pl>
References: <965deef9-d8fa-44ae-1217-3f547f8eafb7@molgen.mpg.de>
	<586b8665-9cd7-e09a-1db9-95dd80b3c05b@gmail.com>
	<20190218125814.ulnz4fwmk74vqgxz@tomti.i.net-space.pl>
	<c1da8a5f-51c5-d143-edeb-8653904c48f1@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <c1da8a5f-51c5-d143-edeb-8653904c48f1@molgen.mpg.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Feb 2019 20:17:38 -0000

On Mon, Feb 18, 2019 at 07:41:43PM +0100, Paul Menzel wrote:
> Dear Daniel,
>
> On 18.02.19 13:58, Daniel Kiper wrote:
> > On Fri, Feb 15, 2019 at 07:44:55AM -0800, Nick Vinson wrote:
>
> > > Let me start of by saying that I am a contributor and do not have=
 any
> > > authority to approve or deny patches to GRUB.  That said I do hav=
e a few
> > > comments below that I would like for you to consider.
> >
> > Paul, may I ask you to follow Nick's comments?
>
> Sure, but I=E2=80=99ll two more weeks to give the original authors ti=
me to reply and
> distrubtion maintainers to comment.

I am OK with that. Go ahead. If it is possible please keep Nick and me =
in the loop.

Daniel

