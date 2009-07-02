Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MMVjD-0005wH-Mt
	for mharc-grub-devel@gnu.org; Thu, 02 Jul 2009 19:30:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MMVjC-0005vF-3V
	for grub-devel@gnu.org; Thu, 02 Jul 2009 19:30:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MMVj6-0005sS-I1
	for grub-devel@gnu.org; Thu, 02 Jul 2009 19:30:05 -0400
Received: from [199.232.76.173] (port=59959 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MMVj6-0005sK-D0
	for grub-devel@gnu.org; Thu, 02 Jul 2009 19:30:00 -0400
Received: from mail-ew0-f208.google.com ([209.85.219.208]:47091)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MMVj5-0007em-W9
	for grub-devel@gnu.org; Thu, 02 Jul 2009 19:30:00 -0400
Received: by ewy4 with SMTP id 4so2523484ewy.42
	for <grub-devel@gnu.org>; Thu, 02 Jul 2009 16:29:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=GMU+zKLQmMjMuOrso44ngurjuHwV4RlOWACBwTQDkIM=;
	b=GCLYE/W5pdj+QUsJ62RPlUSUiDc/Tlwni7Sf2sQTQ5RY65cIxZMtrOk2xtKE+hFlzA
	RlYf2K94keTRKOeL4V6FOfM0GVKzbR2J6Z7Dn+6BeFfWzNDJ9SUTFzAtKkUlij4dhnbf
	lKAW/w1wqGqKdwExPQHQg6xfVePSvdilZxY0I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=qsGIEbF/mVyjFAtdd77ZVRIOu3utEvlNfeJWd6sTtoJiNX9LjIatbRIEdndCRypGLv
	aZRON3IY/ve0Y0pY6a+rAp/1hcrHBPsn+LScUmuZn0ZpsOA32hlmR+raicTJt0nMVpDx
	zKZ4zVhbmt+v8wlEkA8cj9oPaBknWMFGt84oE=
MIME-Version: 1.0
Received: by 10.210.34.2 with SMTP id h2mr725251ebh.56.1246577398865; Thu, 02 
	Jul 2009 16:29:58 -0700 (PDT)
In-Reply-To: <1246572485.20370.77.camel@mj>
References: <d7ead6de0907021402w47d48021w13e72fa59d8ecd2f@mail.gmail.com>
	<1246572485.20370.77.camel@mj>
Date: Fri, 3 Jul 2009 01:29:58 +0200
Message-ID: <d7ead6de0907021629x770402f1pf55472581bc42049@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Absence notice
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
X-List-Received-Date: Thu, 02 Jul 2009 23:30:06 -0000

On Fri, Jul 3, 2009 at 12:08 AM, Pavel Roskin<proski@gnu.org> wrote:
> On Thu, 2009-07-02 at 23:02 +0200, Vladimir 'phcoder' Serbinenko wrote:
>> Hello. Tomorrow I go on my travel to France (RMLL) and won't be active
>> till 14 July.
>
> Bon voyage! :-)
Thanks
>
>> =A0I'll stay in contact but will not be able to review
>> patches. I know that it doesn't change my status a lot right now -
>> last week was pretty busy too. When I come back I'll catch up with the
>> progress. If someone needs any of my patches in the trunk feel free to
>> commit.
>> Could someone review nested partition patch?
>
> It doesn't apply in loader/i386/pc/chainloader.c at all.
Ok, I'll rediff.
>
> I think some parts could be split and applied separately.
I'll look but afair it's not possible without breaking something
>=A0I don't think
> there are any objections against supporting nested partitions.
Yes but I thought someone may have comments like "let's shave ths part
from the kernel". The patch doesn't increase the core.img because
increase of kernel size is compensated by pc.mod/bsdlabel.mod split.
It the cases when bsdlabel.mod is used usually no modules like raid or
lvm are used
> But I
> think it would be better to support letters for BSD partitions if it's
> not too hard.
It's done. THe patch treats 'a' and 1 completely alike
>
>> =A0It changes sufficiently a
>> lot to need a peer review and I need for clear network naming support
>> (I plan to use a syntax like (ftp,192.168.1.1,21,user,pass)/grub.cfg )
>
> I think the networking is better split from GRUB as a separate project
> under GPLv2. =A0It would be a huge effort to reimplement networking under
> GPLv3.
You wrong on this point because of http://www.sics.se/~adam/lwip/.
It's a complete TCP/IP stack with loads of features suited for preboot
environment and under 3-clause BSD license. I'll use it as a base. We
can import hw drivers from gPXE (most are GPLv3+-compatible) and
FreeBSD then
> =A0And I don't see it as a priority. =A0The priority should be
> supplanting GRUB1, yaboot and other bootloaders currently in use.
>
It's my priority. Solaris folks are willing to move to grub2 but are
uncomfortable to lose netboot. (nested partitions and zfs were for
them too) Additionaly I have a laptop without CD-ROM and want to push
distributors to have completely network-based installation. For this a
FTP or HTTP supportin grub would be very nice
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


