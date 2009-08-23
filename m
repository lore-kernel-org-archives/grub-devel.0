Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfKGB-00084B-JT
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 17:05:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfKG9-00083p-Mo
	for grub-devel@gnu.org; Sun, 23 Aug 2009 17:05:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfKG5-00082C-2s
	for grub-devel@gnu.org; Sun, 23 Aug 2009 17:05:53 -0400
Received: from [199.232.76.173] (port=40005 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfKG5-000826-0D
	for grub-devel@gnu.org; Sun, 23 Aug 2009 17:05:49 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:48409)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfKG4-0005Eh-4G
	for grub-devel@gnu.org; Sun, 23 Aug 2009 17:05:48 -0400
Received: by ewy7 with SMTP id 7so1934729ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 14:05:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=9D1x1ar15zE1s4HK+e8zdH2WGuixUuWcVrRQ9zRvI48=;
	b=UYL/uGjLLbgUwUIrnBe/tvq1nSBDJNugGJpEQ5SzOGULRzJsdsdc3q/G8DZl06by+u
	LGU4y/VZUFY6OkAlvdCAPd+OT+0GeXMIUo1CqSir3wXCxR9tuSJdgDXzZZ85u/naBjEz
	IyA+QRBoyX8U/Bhik8aimD97Qx84U7EjJpcWg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=r4O5/90C8VAigOXUbSV1R9SdiGJMb2dETYuQWxQDqrx1RxML84kQdlNXNk3zuzvlNs
	lx3fuOCK9BtX1hMg2W8ao0Vp17v5lL9i0H3EeZw0QldTUll2KbxEcIR2LYuKs/Mrd/ms
	XpHbKlx5VUP1bhRFp72iWw0gYJnxdZkqo0jlY=
MIME-Version: 1.0
Received: by 10.210.142.6 with SMTP id p6mr4004645ebd.69.1251061547444; Sun, 
	23 Aug 2009 14:05:47 -0700 (PDT)
In-Reply-To: <20090823120116.GP4130@thorin>
References: <20090818175751.GA8971@thorin> <20090823120116.GP4130@thorin>
Date: Sun, 23 Aug 2009 23:05:47 +0200
Message-ID: <d7ead6de0908231405i64962786s2a152605b3624ce@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: pc.mod -> part_msdos.mod (etc)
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
X-List-Received-Date: Sun, 23 Aug 2009 21:05:54 -0000

It broke grub-install. I already fixed it.

On Sun, Aug 23, 2009 at 2:01 PM, Robert Millan<rmh@aybabtu.com> wrote:
>
> Done.
>
> On Tue, Aug 18, 2009 at 07:57:51PM +0200, Robert Millan wrote:
>>
>> Hi,
>>
>> As was discussed in http://www.mail-archive.com/grub-devel@gnu.org/msg06=
210.html
>> I intend to prefix all partmap modules with "part_" and rename "pc" to
>> "part_msdos".
>>
>> If anyone has an objection, please say it now.
>>
>> --
>> Robert Millan
>>
>> =A0 The DRM opt-in fallacy: "Your data belongs to us. We will decide whe=
n (and
>> =A0 how) you may access your data; but nobody's threatening your freedom=
: we
>> =A0 still allow you to remove your data and not access it at all."
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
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


