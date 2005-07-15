Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DtVvC-0005J8-Bj
	for mharc-grub-devel@gnu.org; Fri, 15 Jul 2005 15:32:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DtVv9-0005Ie-IM
	for grub-devel@gnu.org; Fri, 15 Jul 2005 15:32:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DtVv7-0005II-4a
	for grub-devel@gnu.org; Fri, 15 Jul 2005 15:32:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DtVu9-0004el-Ax
	for grub-devel@gnu.org; Fri, 15 Jul 2005 15:31:25 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DtVTg-00042n-NP
	for grub-devel@gnu.org; Fri, 15 Jul 2005 15:04:05 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 2EE8CFEFCCA8
	for <grub-devel@gnu.org>; Fri, 15 Jul 2005 20:55:24 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	15 Jul 05 18:55:23 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 15 Jul 2005 20:55:05 +0200
User-Agent: KMail/1.7.2
References: <42D6B0CB.9070208@nic.fi> <87hdex5af3.fsf@student.han.nl>
	<42D7E8A4.2050109@nic.fi>
In-Reply-To: <42D7E8A4.2050109@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200507152055.05319.okuji@enbug.org>
Subject: Re: [PATCH] Kernel support for VESA Bios Extension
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
X-List-Received-Date: Fri, 15 Jul 2005 19:32:28 -0000

On Friday 15 July 2005 18:47, Vesa J=E4=E4skel=E4inen wrote:
> > After the comment add a `.' and two spaces instead of one.  This is
> > true for all comments.
>
> Odd... Especially that two spaces. But I don't want to start another
> "war" with this ;)... So I try to adapt.

According to the GNU Coding Standards, two spaces are useful for Emacs to=20
identify the end of a text. I myself do not see any problem without two=20
spaces in Emacs, so I agree that it looks strange. But... this is what the=
=20
GNU Coding Standards says, and I have no problem with this rule, so we foll=
ow=20
it.

> It can of course be removed completely in the commit if required to be.

You don't have to remove it. As far as I know, copyright is not applied to=
=20
this kind of information (at least in USA), because this is merely=20
information but not a so-called "creative work". So, regardless of the=20
origin, you can use this information.

Okuji


