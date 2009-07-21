Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTNE5-0002F8-Tt
	for mharc-grub-devel@gnu.org; Tue, 21 Jul 2009 17:50:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTNE3-0002F3-S1
	for grub-devel@gnu.org; Tue, 21 Jul 2009 17:50:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTNDz-0002ER-2L
	for grub-devel@gnu.org; Tue, 21 Jul 2009 17:50:19 -0400
Received: from [199.232.76.173] (port=58363 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTNDy-0002EO-Th
	for grub-devel@gnu.org; Tue, 21 Jul 2009 17:50:14 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:44842)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTNDy-0007KK-F2
	for grub-devel@gnu.org; Tue, 21 Jul 2009 17:50:14 -0400
Received: by bwz19 with SMTP id 19so3574249bwz.42
	for <grub-devel@gnu.org>; Tue, 21 Jul 2009 14:50:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=c7X77Jx+aoOcm3XA8q0gR1GLZxZjr/bQWXXYhFSSt0s=;
	b=Ie+ibWWixuElEkHabkqsNOrJkFYR9WYvJ3pONIRB8wiEpMEbHhhJqw+FioGtbRPGrp
	gWJMLMBm8wia9dIxEusAPGGMVlbmuY07SSXR/Erp1tr255LKI7gRnAWuHIWXRpRTreyl
	DgY9RyHRqxSP1o/I+laUy3kF26yIMQzZZ226U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=svqcHAlfC0DB3xfXC2IjiRpVDksRmnvCan5To/A6dRfT1XsRPcu42tsXJN+P5n4ceI
	0Eptr+NAV+Eo72DVFHU+1mEEY7ti93vgh9Thn1yPth3DsqlHV4ZIyTCIfvZzqWIuyTF+
	7SqVYdPqCC61pzN07ZdFTc8FDZfT7rRnAqlfQ=
MIME-Version: 1.0
Received: by 10.204.54.198 with SMTP id r6mr116106bkg.191.1248213012240; Tue, 
	21 Jul 2009 14:50:12 -0700 (PDT)
In-Reply-To: <1248211531.18091.5.camel@mj>
References: <d7ead6de0907210645g58c9b157t1e16dc4b94e96b31@mail.gmail.com>
	<1248192179.27068.18.camel@mj>
	<d7ead6de0907211317h44838027g2bbf40cb5dc227a6@mail.gmail.com>
	<1248211531.18091.5.camel@mj>
Date: Tue, 21 Jul 2009 23:50:12 +0200
Message-ID: <d7ead6de0907211450ma824fe7u8669e1db0dadb170@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Support FreeBSD in osdetect.lua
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
X-List-Received-Date: Tue, 21 Jul 2009 21:50:20 -0000

>> We put it into our repository this means that we accept improvements.
>> I also think that there will be distributions similar to Super GRUB
>> Disk and other recovery tools based on osdetect.lua. Unless we provide
>> a good reference osdetect.lua there will be a bitrot between such
>> distributions every one neglecting some OSes
>
> I don't fee strongly against your change. =A0However, I would hate to see
> five lines for every Linux kernel (although it would be nice to have
> safe mode for Windows in the GRUB menu).
You can have a look at my sendkey branch
> =A0So this should not be an
> example for other OSes.
We need two-level menu. However I prefer to merge gfxmenu first.
>
> Obviously, the zfs part shouldn't go in yet.
>
We discussed with Robert Millan the issue and decided that zfs.mod
will go to grub-extras. Just I had no time to upload it yet. As zfs
part of osdetect.lua is harmless and effectless if no zfs.mod is
present I see no reason for it not to be in mainstream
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


