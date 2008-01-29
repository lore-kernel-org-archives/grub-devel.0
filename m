Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJqxE-0007Qo-G9
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 08:56:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJqxC-0007QM-JH
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:56:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJqx7-0007Oc-G5
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:56:45 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJqx7-0007OX-9f
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:56:41 -0500
Received: from wx-out-0506.google.com ([66.249.82.234])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJqx7-00025t-6Q
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:56:41 -0500
Received: by wx-out-0506.google.com with SMTP id s7so1693098wxc.24
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 05:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=kohamDJZxMgJYnop7Pa9XhPQQ7Fyo7AQluaHdNfqauY=;
	b=trZVibyCaqSRIv4qEFfUP+dn1WOXrkY7fiWwmEp0CaQPK2M1o1T3mL10oOfL3nZDEcqIeXcoKjtFTgbJ/TS9d5mRZqzF9rDq+ZxL/Fo+rKlcJp7eJ90S2vVylnB/kSempSeigvAJJF2nppkffATHhnLDbBx1+19yMJ315ihTTD4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Znscsco3DCJsdh3B5MVMPozPZQ6E9m2Bj1nziCeX39tY8Y2ZREiWvB4GCCOUvnOQ/SQM2jxaYjdnpyXTLKJJ60U5PgYGBzAQxyXX9qj44dbSZWYvKm+MWx2jxQmifsdQds/VHBO3YWhl2Q3L13Tw4VJqbNJYV1b3hkFiBPdYxJ4=
Received: by 10.110.11.10 with SMTP id 10mr2736564tik.42.1201614998393;
	Tue, 29 Jan 2008 05:56:38 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Tue, 29 Jan 2008 05:56:38 -0800 (PST)
Message-ID: <ca0f59980801290556h345d451djb1128bcf311ddeaa@mail.gmail.com>
Date: Tue, 29 Jan 2008 21:56:38 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87bq75at8m.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801271053s49b8dfbes356e6e496687759b@mail.gmail.com>
	<20080127194135.GA7041@thorin>
	<ca0f59980801271155w1890348fr7c0ac3a0f0e7c60c@mail.gmail.com>
	<20080127200634.GA8249@thorin>
	<ca0f59980801271210o276831acs9ca4eca2badf4f8a@mail.gmail.com>
	<20080128091133.GA14058@thorin>
	<ca0f59980801280348r686d3445qc24a7641228ffd29@mail.gmail.com>
	<87y7a9auga.fsf@xs4all.nl>
	<ca0f59980801290102y192a3fddjcfd9f80818e967d3@mail.gmail.com>
	<87bq75at8m.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out kernel loader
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
X-List-Received-Date: Tue, 29 Jan 2008 13:56:47 -0000

On Jan 29, 2008 5:14 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
> > On Jan 29, 2008 4:48 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> >> Bean <bean123ch@gmail.com> writes:
> >>
> >> > On Jan 28, 2008 5:11 PM, Robert Millan <rmh@aybabtu.com> wrote:
> >> >> On Mon, Jan 28, 2008 at 04:10:42AM +0800, Bean wrote:
> >> >> > > > >
> >> >> > > > > How FreeBSD-specific is this?  Will the same module apply to other a.out
> >> >> > > > > binaries ?  (I ask since you gave it a generic name)
> >> >> > > >
> >> >> > > > it's an old format of the unix system:
> >> >> > > >
> >> >> > > > http://en.wikipedia.org/wiki/A.out
> >> >> > >
> >> >> > > I know.. I was referring to your loader.
> >> >> >
> >> >> > it should be generic, but i only test it using the loader from freebsd.
> >> >>
> >> >> In that case, I'd suggest putting it directly in loader/ (without i386/pc/).
> >> >>
> >> >> Moving files on CVS is a PITA :-/
> >> >
> >> > ok, here is the new patch.
> >>
> >> It would be nice if a.out support could be shared so it can be used
> >> for multiboot as well.
> >
> > you mean adding it to the multiboot module ?
>
> The multiboot standard supports a.out.  It would be nice if it was
> also capable of a.out.  So this code can somehow be shared, like ELF
> support is shared now.

but it doesn't have the multiboot header, or the header is not
necessary in multiboot 2 ?

btw, where can i find spec on multiboot 2 ?

-- 
Bean


