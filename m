Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OLtvf-0006oz-NF
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2010 04:12:59 -0400
Received: from [140.186.70.92] (port=59908 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OLtvX-0006n5-Pp
	for grub-devel@gnu.org; Tue, 08 Jun 2010 04:12:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OLtvT-0005oe-JO
	for grub-devel@gnu.org; Tue, 08 Jun 2010 04:12:51 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:61029)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OLtvT-0005oQ-Gv
	for grub-devel@gnu.org; Tue, 08 Jun 2010 04:12:47 -0400
Received: by vws19 with SMTP id 19so228800vws.0
	for <grub-devel@gnu.org>; Tue, 08 Jun 2010 01:12:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=51NhOKl/V/R3KMvPA93Qs6ATTDno5PNyuS59NJJzP5w=;
	b=mT0uqilqTYXJJRkAi36NQIuT2k0zaIoN2//MxjMsMSTOFHMvJ8EOwnhYmnq7Xq7VFs
	DuDIROM1beseZvLztDioHtx54YkTlqLmHEklqJsNKmsGLBpaxHsFsX0ic8bXVViuNEIP
	3yYw2KCLzzo+Y0Wy2q3itW4B66rS4bfVHHNC8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=aDvRMA5wjvIJDkmdakcPjFr4Mfq4XRbXhCS13nY2vgSpT2111JJF5rNdRgSjGHMDMR
	RoV6E8nTeH4ydWMqHV/vR7PvcTAcVmzC820Yx6Zb+Gfz/WZ6Ei5O7FsTxUGYu4k1A7MS
	zsp85Nhht0MsMXly2+IsqswZCLfQJPxI6iojE=
MIME-Version: 1.0
Received: by 10.229.236.135 with SMTP id kk7mr5653321qcb.145.1275984766596; 
	Tue, 08 Jun 2010 01:12:46 -0700 (PDT)
Received: by 10.220.108.129 with HTTP; Tue, 8 Jun 2010 01:12:46 -0700 (PDT)
In-Reply-To: <4C0D687D.4020208@gmail.com>
References: <x2od019d53c1004282137i8faf521fgf66d4f6b8ef4bdd3@mail.gmail.com>
	<AANLkTilOWBlomuw8Wz7XxgjG7aHn-pHJ178crnWk_I8o@mail.gmail.com>
	<AANLkTimWLHQfwLM2hqa8AP9p6eclVA4BDh8_8isu3SzZ@mail.gmail.com>
	<AANLkTikp0bbxANbVttOC1OQn8NfLY0Vgnb57o7bANGQi@mail.gmail.com>
	<AANLkTik2ikhlxGYF5agcmohN1XFo_iUPSaK3f_VhXCn6@mail.gmail.com>
	<4C0D687D.4020208@gmail.com>
Date: Tue, 8 Jun 2010 13:42:46 +0530
Message-ID: <AANLkTim3QIcLZhoBRTnYltBbcP59_GDbvl6fgIvW9pMS@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] grub-emu-lite tool instead of --enable-grub-emu-modules
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 08 Jun 2010 08:12:56 -0000

2010/6/8 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 06/02/2010 11:29 AM, BVK Chaitanya wrote:
>> Updated patch with review comments (on IRC) is attached.
>>
>>
> go ahead
>>


Committed into experimental.



--=20
bvk.chaitanya

