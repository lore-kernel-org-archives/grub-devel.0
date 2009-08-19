Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdrlP-0006Jq-CH
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:28:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdrlN-0006Jg-AO
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:28:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdrlJ-0006JQ-Nf
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:28:05 -0400
Received: from [199.232.76.173] (port=55833 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdrlJ-0006JN-K3
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:28:01 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:52311)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MdrlJ-0000sb-9J
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:28:01 -0400
Received: by bwz22 with SMTP id 22so4263233bwz.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 13:28:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=fd9j3gJctG/ri/G65mFfKbWCgHCgoPqFsEdDusjQawo=;
	b=BAuFtgqD/2YUBh7jUXWvAQ9lcPNVlIpmegncMA4aFZPz5Mjqmmpc1rqyzRIXyNALIs
	KoDIGzYh+sDdRSUEa+YpFJlGc7ykvIKpl4esocLVGhUk8kC2dREp5WlPOc96clDKmBD9
	XMDnAw7CleD251G1SYAB8NJathQIdvcXB/w0c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=pbfYZIgg52WG1mGPKlPIuFDX15gVlp1RnZd/fjYOmrIwYDRaJEYjq48bHaQ8L7emcN
	CSIEwC/13QbpnFMq1xDc+RAbRDIl36O2GOiOX5qSlKCj58yCPeEzy3XO/T06VA3Eccj4
	lc3di+/gi5YOCtsbSxJQi1lrSIT+Mx5Hl2pJ4=
MIME-Version: 1.0
Received: by 10.204.34.70 with SMTP id k6mr5212430bkd.178.1250713680076; Wed, 
	19 Aug 2009 13:28:00 -0700 (PDT)
In-Reply-To: <20090819201645.GH3561@mammon.mene.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<d7ead6de0908190451j6ea310eaj5ae0e6641b786921@mail.gmail.com>
	<200908191425.29202.michael@gorven.za.net>
	<20090819144232.GD4210@thorin>
	<20090819201645.GH3561@mammon.mene.za.net>
Date: Wed, 19 Aug 2009 22:27:59 +0200
Message-ID: <d7ead6de0908191327k5ccb757fl7caedb05ac38d094@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Wed, 19 Aug 2009 20:28:05 -0000

>> It could mean you can't read a book unless you use their designated
>> non-free
>> reader (with DRM restrictions, etc).
>
> So use a different bank and a different publisher.
How many record labels will not jump on occasion of an efficient DRM?
How many banks will resist the temptation to say "we're more secure
because of TPM"
>
>> Since we're going to say no anyway, there's no reason to do it later. =
=A0The
>> longer we wait the stronger they'll be, and the more difficult for us to
>> reject their unreasonable demands.
>
> Because there are valid use cases that aren't about restricting the owner=
's
> freedom.
Yes but the cost is too high. And few people who really need high
security can afford coreboot motherboard.
>> Right, but we're defending the rights of the legitimate owner of that
>> device,
>> which doesn't have to be the same as the end user (e.g. kiosk).
>
> I don't see how you're defending the owner's rights. If the owner wants t=
o
> lock down the device then they should be able to.
kiosks are physically protected


--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


