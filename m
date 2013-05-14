Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UcLDw-0007PP-RF
	for mharc-grub-devel@gnu.org; Tue, 14 May 2013 15:49:24 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43847)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UcLDs-0007Ov-T3
	for grub-devel@gnu.org; Tue, 14 May 2013 15:49:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UcLDp-0006Ny-NU
	for grub-devel@gnu.org; Tue, 14 May 2013 15:49:20 -0400
Received: from [50.115.112.57] (port=23097 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UcLDp-0006Nc-Ej
	for grub-devel@gnu.org; Tue, 14 May 2013 15:49:17 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:61834
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80) (envelope-from <lists@colorremedies.com>)
	id 1UcLDm-000ZKi-CG
	for grub-devel@gnu.org; Tue, 14 May 2013 13:49:14 -0600
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.3 \(1503\))
Subject: Re: Where is GRUB development?
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <51927C6E.5080102@gmail.com>
Date: Tue, 14 May 2013 13:49:11 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <D1E09175-9F22-465D-AD99-5FE6E0BAA6AE@colorremedies.com>
References: <CAKRnqN+x-DHm69TyKM-XCPQ6MeJWpa29ALe77o5aLGh+sFTd8w@mail.gmail.com>
	<20130513170714.GC14305@csclub.uwaterloo.ca>
	<20130513220941.391f464d@opensuse.site>
	<20130513181650.GD14305@csclub.uwaterloo.ca>
	<CAKRnqNLmybeNepT93g3aHJnzOveseyPRywYRy+jr2OZB0VL3zg@mail.gmail.com>
	<20130513195446.GE14305@csclub.uwaterloo.ca>
	<CAKRnqNL4pvdOvnQ5Nvvf1D2AW3du0+XPW1pdazuUTZez9FrxPA@mail.gmail.com>
	<51927C6E.5080102@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1503)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Tue, 14 May 2013 19:49:23 -0000


On May 14, 2013, at 12:03 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 14.05.2013 18:33, Bruce Korb wrote:
>=20
>> Whatever.  No indicator
>> that pressing "e" does anything, but pressing "e" gets you to an
>> edit-the-menu-entry screen.
>=20
> Read at the bottom of the screen.
>> For folks who just want to get their Linux
>> up and running, requiring them to learn and understand the mysterious
> ways of
>> the grub boot menu is just too much.  Just a tiny hint alongside the
> "control-x"
>> hint would be very helpful:
> A user who doesn't know anything about administration going to single
> mode is a recipe for disaster

Knowing something about administration in single user mode is orthogonal =
to the boot process.

However, a significant amount of the boot related difficulties are due =
to craptastic firmware implementations. If boot managers like GRUB did =
less to smooth over the utter dog vomit firmware in the world, users =
would direct their irritation elsewhere, where it properly belongs. But =
then we'd also have far fewer bootable systems.

Chris Murphy=

