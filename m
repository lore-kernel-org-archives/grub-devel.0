Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh5GE-0000bm-PZ
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 13:29:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh5GC-0000au-Sl
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:29:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh5G8-0000Wk-25
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:29:12 -0400
Received: from [199.232.76.173] (port=57430 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh5G7-0000Wc-Qh
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:29:07 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:65517)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh5G6-0001u8-C5
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:29:06 -0400
Received: by bwz22 with SMTP id 22so2047444bwz.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 10:29:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=mZqRwzxX0i/EDcZc6SLz+9xN47jVVgkJcm2bl1mW33s=;
	b=Nt5OmG6OE/TILMrWYoPDflPCifbv11qQ9QF45icczHI1B5ASEL/LgOzpnCYNcejxx5
	BmhWTgvqN9FwlBSulLvdn+tGYLFQvthkB054pubtw9yGXQziwYdeqgSOPl6wqFFp8KF1
	g0soLflbv9DmYLj/qbCft6XDX/lnFGBhaSsHA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=RhxUgdjI9BGqAElxEWX1Gn1YKPbwOWeaRv+/iK64q0pKjUwbe5YYHjml/tQ7T86/U0
	qY4Q11jVhOnfD6RPfzuj6E5OlrYQZKkmAkwH22ocTuWJWCiShglZQeJBJ8JNQ/zEMNpq
	z6pMXqQj/i2azKQLoyda5CrsxJNt9T4YIt9s8=
MIME-Version: 1.0
Received: by 10.204.153.13 with SMTP id i13mr1114148bkw.161.1251480545453; 
	Fri, 28 Aug 2009 10:29:05 -0700 (PDT)
In-Reply-To: <d7ead6de0908221100r6d51bf63pff37697b5763c5e4@mail.gmail.com>
References: <A0F6CD8D-6607-43E6-8299-4F7B8045F47A@zetam.org>
	<ca0f59980908080744v688846e4sa81881ec7cded995@mail.gmail.com>
	<20090810114103.GG9344@thorin>
	<d7ead6de0908221100r6d51bf63pff37697b5763c5e4@mail.gmail.com>
Date: Fri, 28 Aug 2009 19:29:05 +0200
Message-ID: <d7ead6de0908281029g33910217r33ac9a10bd5f8d3b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Report: compil error on OSX for target=i386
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
X-List-Received-Date: Fri, 28 Aug 2009 17:29:13 -0000

> What about following compromise:
> diff --git a/loader/i386/linux.c b/loader/i386/linux.c
> index 4144384..1380eb8 100644
> --- a/loader/i386/linux.c
> +++ b/loader/i386/linux.c
> @@ -543,7 +543,8 @@ grub_linux_boot (void)
> =A0 asm volatile ("lgdt %0" : : "m" (gdt_desc));
>
> =A0 /* Enter Linux. =A0*/
> - =A0asm volatile ("jmp *%2" : : "b" (0), "S" (real_mode_mem), "g"
> (params->code32_start));
> + =A0asm volatile ("xorl %%ebx, %%ebx\n"
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "jmp *%1" : : "S" (real_mode_me=
m), "g"
> (params->code32_start));
>
> =A0#endif
>
Is this compromise acceptable?
--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


