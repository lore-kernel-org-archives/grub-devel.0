Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7qow-0001ON-Nm
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2009 08:31:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7qov-0001Ng-Sz
	for grub-devel@gnu.org; Tue, 10 Nov 2009 08:31:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7qor-0001L9-Tq
	for grub-devel@gnu.org; Tue, 10 Nov 2009 08:31:41 -0500
Received: from [199.232.76.173] (port=37258 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7qor-0001Kz-4h
	for grub-devel@gnu.org; Tue, 10 Nov 2009 08:31:37 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:47158)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1N7qoq-0002s6-Dg
	for grub-devel@gnu.org; Tue, 10 Nov 2009 08:31:36 -0500
Received: by bwz7 with SMTP id 7so11765bwz.26
	for <grub-devel@gnu.org>; Tue, 10 Nov 2009 05:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=uy+D8yiZyLVqEEk7m6ljeIeSwbSacev+yxqHG1TtF7k=;
	b=OgnJzFXzbrNXTI74VObkGWf9DRHqkrge3WYTWuZLfoeE5yeyoqZwe6NzKS/NeyLAXF
	pCkHtkFFBNMmQHBi219uVqak10YXJ/gufYkVHrV9+4UxfZ9jHcoeq2duz5H5ayJJYdsh
	jvXOKSKSvIdPXqkuPGo5HwLLvgu6i5b43nPwM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=wgFUhsadqY7s7wSmKaIrxORgw3fww444wtcoWhYkF07oi65UmSN7xTgbvlosJIaQv8
	G/eka0Qw8ZvlnabRagcZvjh6xiEDuUn75B5QKQfAwM6bP3y9i9OmXBtc5V/JcgVr1OYN
	QCTtsDygrq4FRnpQePHe+95xia/JwNYElFJPA=
MIME-Version: 1.0
Received: by 10.239.184.159 with SMTP id y31mr4399hbg.192.1257859895155; Tue, 
	10 Nov 2009 05:31:35 -0800 (PST)
In-Reply-To: <COL111-W62DB10570A822A9879ABDEB0AB0@phx.gbl>
References: <COL0-MC2-F16V1vqkG000669011@col0-mc2-f16.Col0.hotmail.com>
	<COL111-W62DB10570A822A9879ABDEB0AB0@phx.gbl>
Date: Tue, 10 Nov 2009 07:31:35 -0600
Message-ID: <2e59e6970911100531j23533950udb50a5813ad089f6@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub-devel Digest, Vol 69, Issue 19
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 10 Nov 2009 13:31:42 -0000

On Tue, Nov 10, 2009 at 4:06 AM, Pedro A ARANDA <paaguti@hotmail.com> wrote=
:
> Hi all,
>
> just my .00002 euto-cents:
>
> With this function, you always assume that strlen(s1) <=3D strlen(s2),
> right?
>
>> int
>> grub_auth_strcmp (const char *s1, const char *s2)
>> {
>> int n;
>> volatile int ret =3D 0;
>>
>> for (n =3D grub_strlen (s1); n >=3D 0; n--)
>> {
>> if (*s1 !=3D *s2)
>> ret |=3D 1;
>> else
>> ret |=3D 0;
>>
>> s1++; s2++;
>> }
>>
>> return ret;
>> }
>
> because if not, you'd have to
>
> if (*s1 =3D=3D 0 || *s2 =3D=3D 0)
> break;
>
> in the loop and the return would be something like
>
> return *s1 =3D=3D 0 && *s2 =3D=3D 0 && ret =3D=3D 1;
>
> And then you can continue simplifying to
>
> while (1) {
> =C2=A0 if (*s1 !=3D *s2) break;
> =C2=A0 if (*s1 =3D=3D 0) break;
> =C2=A0 if (*s2 =3D=3D 0) break;
> =C2=A0 s1++; s2++;
> }
> return *s1 =3D=3D 0 && *s2 =3D=3D 0;
>
> Again, just my .00002 euro-cents or less

That's a good efficient strcmp, but the execution time leaks all kinds
of information about the secret.  Specifically, when there's a front
subset match, the function will run longer.  That allows a brute force
attacker to break the password in linear time with the password length
instead of exponential time.  auth_strcmp is specifically trying to
avoid any data-dependent branching.

>
> Cheers,/PA
>
> ________________________________
> Windows Live: Keep your friends up to date with what you do online.
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


