Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh599-00036e-IR
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 13:21:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh598-00035U-4w
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:21:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh593-00033L-Gt
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:21:53 -0400
Received: from [199.232.76.173] (port=57978 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh593-00033G-CI
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:21:49 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:53139)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh592-0000ai-Sx
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:21:49 -0400
Received: by bwz22 with SMTP id 22so2043355bwz.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 10:21:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=NLvWs+C3OtAmmdf/AqOzcOFc36uib5Qxf5fg7lN21iA=;
	b=XYZZ7P6V2M5VFpYbqdiPbMAgreo3tYsLLfaF8VNsTgGpaa0MnO4P6e/HQDwsdrcaMF
	0I1kz24ONo7jOOk7p8dnPLQiw5R6XYv0hQ4liWN4PSsrLSCfJDAZRbUYgMXPOuwi1w5K
	KQhqZQH4QDT4LcQ78DqsODlSkfoNOxz2eQV1g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=oGfU1lCu3f9RRzEBMkBTiSQp5FvaOtyjVyw/lVvAznZKovrqu+/txu5Tqa/V+3APom
	Pe4FvvXkvXNo8SjDZZRJCKkiSa9ceiRBxLw6fT/bQM4gZsg/2MfM8YspLVhsrOCcIu6l
	lugsyFfoVVazG2wEIMgsigRiVuNTNjuFJYbew=
MIME-Version: 1.0
Received: by 10.204.23.193 with SMTP id s1mr1148218bkb.25.1251480107454; Fri, 
	28 Aug 2009 10:21:47 -0700 (PDT)
In-Reply-To: <20090308123207.GB28676@thorin>
References: <49B29605.4020802@gmail.com> <20090308123207.GB28676@thorin>
Date: Fri, 28 Aug 2009 19:21:47 +0200
Message-ID: <d7ead6de0908281021u1fc20e30w2a665966683244d0@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Interrupt testing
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
X-List-Received-Date: Fri, 28 Aug 2009 17:21:54 -0000

On Sun, Mar 8, 2009 at 2:32 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Sat, Mar 07, 2009 at 04:43:01PM +0100, phcoder wrote:
>> Hello. Here is a trivial patch for testing which interrupts are and
>> which aren't handled by BIOS. Can be used as a simple but not reliable
>> test for boot viruses
>
> Would it be feasible to make this more generic? =A0BIOS works with 16-bit=
 8086
> mode interrupt handlers, others might have setup 32-bit interrupt handler=
s.
>
> What would you think of:
>
> =A0- Detect both 16-bit / 8086 interrupts and 32-bit ones.
> =A0- Make it agnostic about what firmware instead of assuming BIOS.
> =A0- Building it in i386.rmk instead.
>
I don't know if it's possible. Any interrupt handler would also
intercept mmap interrupts so checking against memory map is useless.
The problem is to know which parts of memory are ROM and which ones
are RAM. I think what you propose is possible but I don't know how to
do it. The main idea behind this checker is to check for simple boot
viruses (not advanced ones) and the main target for boot viruses is
BIOS (even if EFI would be excellent for virus writers)
> =A0?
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


