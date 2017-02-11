Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ccfhZ-0006Nd-QY
	for mharc-grub-devel@gnu.org; Sat, 11 Feb 2017 16:59:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40194)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ccfhX-0006NE-25
	for grub-devel@gnu.org; Sat, 11 Feb 2017 16:59:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ccfhW-0000FE-0M
	for grub-devel@gnu.org; Sat, 11 Feb 2017 16:59:27 -0500
Received: from mail-vk0-x233.google.com ([2607:f8b0:400c:c05::233]:35372)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ccfhV-0000F8-R9
	for grub-devel@gnu.org; Sat, 11 Feb 2017 16:59:25 -0500
Received: by mail-vk0-x233.google.com with SMTP id x75so44352442vke.2
	for <grub-devel@gnu.org>; Sat, 11 Feb 2017 13:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=qMloMzG6ro0fEz4QlwoeR60m6cT4AWA93w5s3cSZFuk=;
	b=rjAKQwF6cYsZVfYexar8JQS5kLFt3+WUb3DPocQLWwVF4HKuWCuz/cVBjhUJ1C+G8A
	UOGqym5vzRDO9FlSeivSF40DfaZn3GDb9YcKAyPTFScH/5Vx0jUU0eZAnD7aRRWMOwey
	ktLOOQ0RMStfPq0OrvvIjeuQ5VMtTSkj9wXNSjVe0MUZAZQD3J1PojdiDnDLdpcApWmY
	+okiTt5fJmZar9QrRynK4/fKyiIW+poltLGirMhxl7LgcwdO7SjTBfgLxAPiJg0eN18u
	fbJ9jNgHWB7/GP3hOYuOeRvJgaEyZJjdUbpn0NRuu2LB/GDEg01cAddx0D0WX5GBTJvO
	fX/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=qMloMzG6ro0fEz4QlwoeR60m6cT4AWA93w5s3cSZFuk=;
	b=Vt7XlFC2/eR4ZRkW9GOLvx+xl272kBaY1lj3SEiWcuTF71+NKYdr3B2llNUc4xYEjj
	+G9G//U9pj5COQ0ilLmoFnihBU12ds01Y3yTehInOm7nLSxLsLsANV3HkdqzKf0WI6Rd
	8V1jMlJl7DaDBQu275Qt4IwBv/s99rV0dRFIjfe8UbEHJ94pAEhdQml92HayFi70pdB8
	tb7mTRxLRj455QHgpI0kS5WDC9DTGza1nW9IY0cYixlSZmqoSxhlX8ue+Uh93V3aVH63
	OHS1c73MEVsKb5EVDuG7pGA1y/fAXwYN6gARepUFXBCD4MKNnJkoIwEEPWPNMRMml48o
	uiTQ==
X-Gm-Message-State: AMke39mUQl/7gwALTY4R6P6KFJ9LSnW23W1P0YyDmRSbFhm5g8P+JAYFaLDB4EpjMPhcpU4qqzftXa7Y7gWz6g==
X-Received: by 10.31.2.2 with SMTP id 2mr6446747vkc.33.1486850364801; Sat, 11
	Feb 2017 13:59:24 -0800 (PST)
MIME-Version: 1.0
References: <1486846359-28406-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1486846359-28406-1-git-send-email-arvidjaar@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 11 Feb 2017 21:59:14 +0000
Message-ID: <CAEaD8JNBr2oG4mGTuvvf4K1b=zWamKK2pgDtxWgJsPmdt2GjYw@mail.gmail.com>
Subject: Re: [PATCH] script: fix double free in lexer
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a113dd902d40ab2054848536c
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::233
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 11 Feb 2017 21:59:28 -0000

--001a113dd902d40ab2054848536c
Content-Type: text/plain; charset=UTF-8

Go ahead

On Sat, 11 Feb 2017, 21:53 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> yylex_destroy() already frees scanner.
>
> Found by: Coverity scan.
> CID: 176636
>
> ---
>  grub-core/script/lexer.c | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/grub-core/script/lexer.c b/grub-core/script/lexer.c
> index 89cf677..c6bd317 100644
> --- a/grub-core/script/lexer.c
> +++ b/grub-core/script/lexer.c
> @@ -251,7 +251,6 @@ grub_script_lexer_init (struct grub_parser_param
> *parser, char *script,
>      {
>        parser->lexerstate = 0;
>        yylex_destroy (lexerstate->yyscanner);
> -      grub_free (lexerstate->yyscanner);
>        grub_free (lexerstate->text);
>        grub_free (lexerstate);
>        return 0;
> --
> tg: (5298187..) coverity/176636 (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113dd902d40ab2054848536c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, 11 Feb =
2017, 21:53 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arv=
idjaar@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">yyl=
ex_destroy() already frees scanner.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Found by: Coverity scan.<br class=3D"gmail_msg">
CID: 176636<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
---<br class=3D"gmail_msg">
=C2=A0grub-core/script/lexer.c | 1 -<br class=3D"gmail_msg">
=C2=A01 file changed, 1 deletion(-)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
diff --git a/grub-core/script/lexer.c b/grub-core/script/lexer.c<br class=
=3D"gmail_msg">
index 89cf677..c6bd317 100644<br class=3D"gmail_msg">
--- a/grub-core/script/lexer.c<br class=3D"gmail_msg">
+++ b/grub-core/script/lexer.c<br class=3D"gmail_msg">
@@ -251,7 +251,6 @@ grub_script_lexer_init (struct grub_parser_param *parse=
r, char *script,<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0parser-&gt;lexerstate =3D 0;<br class=3D"gmail_m=
sg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0yylex_destroy (lexerstate-&gt;yyscanner);<br cla=
ss=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 grub_free (lexerstate-&gt;yyscanner);<br class=3D"gma=
il_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (lexerstate-&gt;text);<br class=3D"gma=
il_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (lexerstate);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
tg: (5298187..) coverity/176636 (depends on: master)<br class=3D"gmail_msg"=
>
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a113dd902d40ab2054848536c--

