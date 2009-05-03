Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0awc-0000FF-M4
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 08:37:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0awb-0000FA-0E
	for grub-devel@gnu.org; Sun, 03 May 2009 08:37:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0awW-0000Eq-Fn
	for grub-devel@gnu.org; Sun, 03 May 2009 08:37:20 -0400
Received: from [199.232.76.173] (port=57683 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0awW-0000En-Ac
	for grub-devel@gnu.org; Sun, 03 May 2009 08:37:16 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:50128)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M0awV-0004GG-K9
	for grub-devel@gnu.org; Sun, 03 May 2009 08:37:16 -0400
Received: by ti-out-0910.google.com with SMTP id b6so353907tic.10
	for <grub-devel@gnu.org>; Sun, 03 May 2009 05:37:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=cM760stQcceGIfESf57AJeslcWV3OexPZxKD5Itd2BA=;
	b=r2yXC0/AYAO6DLXjzNcVj1EGVPTJ9QI2Gw7FoV4EJIBd0yypnkzbye5EerXUwep1E1
	vV4cdJPm013ZZCJJaKT8dL7g2ozh3U2HSTxS0CZNh4fRlCu6VysgDD4nvVn2q/aPROez
	QQFYSERcljARyemAESefYEdVZXKiNYIKlDI3k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=CD6OeJT3ICDoD9zKNTijiKd4JwA+oAiz+0Njhu83YJT+zo/ZtdUBzfrihcPtnjGdxw
	9tHu1cKcmZ9tjIXgK9+piU4JV/z7CHsaZ/QtuH1mgZfzCP6enbNCetydM+UfBAn6mPte
	Lshfg4hp6CdTr4GKVgaGOn+JJTqrvxQLcEg1Y=
MIME-Version: 1.0
Received: by 10.110.42.17 with SMTP id p17mr344361tip.47.1241354233640; Sun, 
	03 May 2009 05:37:13 -0700 (PDT)
In-Reply-To: <d7ead6de0905030212he843ebw95f39adeca7a85c4@mail.gmail.com>
References: <d7ead6de0905020502v7dada423m1b89619cb6419e59@mail.gmail.com>
	<ca0f59980905020708u7da52e8ctf23be22aa40f6f83@mail.gmail.com>
	<d7ead6de0905030212he843ebw95f39adeca7a85c4@mail.gmail.com>
Date: Sun, 3 May 2009 20:37:13 +0800
Message-ID: <ca0f59980905030537k2784d522g52119049034adca7@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [BUGFIX] lexer waits for space to terminate the varname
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
X-List-Received-Date: Sun, 03 May 2009 12:37:21 -0000

Hi,

On Sun, May 3, 2009 at 5:12 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Hello
>
> On Sat, May 2, 2009 at 4:08 PM, Bean <bean123ch@gmail.com> wrote:
>>
>> Hi,
>>
>> I think there is problem with this patch. Consider ${aa}, the closing
>> character "}" would be left out.
>>
>> Although you can remedy this by swapping:
>>
>> =A0{ GRUB_PARSER_STATE_VARNAME, GRUB_PARSER_STATE_TEXT, ' ', 1},
>> =A0{ GRUB_PARSER_STATE_VARNAME2, GRUB_PARSER_STATE_TEXT, '}', 0},
>
> It's not the same starting state. However similar issue exists with ' ' a=
nd
> '\"'

Oh right, I copy the wrong sample.

>>
>> so that '}' would be handled before ' ', but it's still not a good
>> practice, as you have added a logic in code that would depend on the
>> order of state_transitions, which is not apparent for casual code
>> viewer.
>
> Perhaps we should switch to just ordering the transition rules instead of
> separate code for default value
>>
>> Also, ' ' might be used for other transition in the future,
>> this code could break that. I suggest you use {} to enclose the
>> variable that doesn't terminated with space,
>
> It can be a workaround=A0 but the bug is still here. The following pieces=
 of
> code fail:
> 1) echo $hello;
> 2) echo $hello
>

Yeah, and there are other varieties as well, such as -. Perhaps it'd
be simpler to use your fix for now, but you should add some comment in
the source code to indicate its purpose.

>> or add the terminating
>> character explicitly in the transition table:
>>
>>
>> =A0{ GRUB_PARSER_STATE_VARNAME, GRUB_PARSER_STATE_TEXT, '/ ', 1},
>>
>>
>> On Sat, May 2, 2009 at 8:02 PM, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>> > Hello. A varname may be terminated by any character which isn't in a s=
et
>> > [A-Za-z0-9_] and not only space. Here is a fix
>> >
>> > --
>> > Regards
>> > Vladimir 'phcoder' Serbinenko
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > http://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>> >
>>
>>
>>
>> --
>> Bean
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Bean


