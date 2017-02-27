Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ci9Bk-0000L3-9u
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2017 19:29:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49617)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ci9Bh-0000Kq-8c
	for grub-devel@gnu.org; Sun, 26 Feb 2017 19:29:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ci9Bf-0002M7-V2
	for grub-devel@gnu.org; Sun, 26 Feb 2017 19:29:13 -0500
Received: from mail-ua0-x243.google.com ([2607:f8b0:400c:c08::243]:35188)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ci9Bf-0002L3-OD
	for grub-devel@gnu.org; Sun, 26 Feb 2017 19:29:11 -0500
Received: by mail-ua0-x243.google.com with SMTP id 40so5675512uau.2
	for <grub-devel@gnu.org>; Sun, 26 Feb 2017 16:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=gpc5Tar2bicvj3adhimH+JHb9SZZLOud0WN/RmUY57A=;
	b=vVN9hKg6mhGTw4QMWjSsqu0cyc0swdowo3/6f7NoNWtRlFBIzNUND0hEBKQiheadkX
	e+67ZXjpuaOvQP75JZTVjxiJHQ1/ON+XTWyQFtENn565WxoE9Fg6ZgiKUo0zapPPCZ5M
	3xfgsDFPSErVD7n5NgUxhoxP6pj1Y50pU9bqcvpIZ9VVGbm5Mp+XsasRcszXwDgwMFDT
	BQloS3sSipVlhllnEOT0pZYF7glO97pppMB/IL+ReynG+Y+5UBliPVcVFhGY8bsfdcHM
	3LBlnuSul7SIXDQntg+yBn5ZnreGvG1V/tZh34j0mPsOooQ9GDrjROZRdvl25L5rga/Z
	SGvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=gpc5Tar2bicvj3adhimH+JHb9SZZLOud0WN/RmUY57A=;
	b=o64DvmFgFEY4JBnNOGt8Cp4Xx+NsGojMSXtwtKUDv//CIDnJVa1oaCAmD52vZNi3WG
	wLJ98N/S9W6BRDmQ21TpdRoFR1zkX72t4LkAI7Thwt9hvyX/+1sAGWQsb46eZzYqz03y
	WPBL6uvKyO3YTHoF6TvAI7GtyqPtrXH/LlaNw17Ccj/iK9+TNImyym8FNJ1xOY2IkU/o
	vlDsd5LkT6QlPaTEhJ7xc6jzKu8E3X+KwZNHzIEVmwWWI0sHBGNc+ZfUnd/C+sBzkmsS
	VgUghXGcsurN1pm4d7tW0J/DWWV16xKSyk3ZER2HBZStVeJ+ve+Iy1TPJdJSWOI9KNIX
	0Dew==
X-Gm-Message-State: AMke39kxNkLMe/D19nzmirrgBqTb2S72Ewqg+HjEgT7T/bM0g4NwJHxBNy8C79MD2DmgfJxHKHP6UJvnA/pgog==
X-Received: by 10.31.238.12 with SMTP id m12mr5186852vkh.141.1488155349459;
	Sun, 26 Feb 2017 16:29:09 -0800 (PST)
MIME-Version: 1.0
References: <20170227002055.5829-1-nvinson234@gmail.com>
	<20170227002055.5829-2-nvinson234@gmail.com>
In-Reply-To: <20170227002055.5829-2-nvinson234@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 27 Feb 2017 00:28:58 +0000
Message-ID: <CAEaD8JNZ-Z91+oUjU-Lo41BaT59QeqzDcfScjVM_gK2hf0MTQw@mail.gmail.com>
Subject: Re: [GRUB PARTUUID PATCH V3 1/5] Fix flex-2.6.3 incompatbility issue
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c149952f9bc970549782a63
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::243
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
X-List-Received-Date: Mon, 27 Feb 2017 00:29:14 -0000

--94eb2c149952f9bc970549782a63
Content-Type: text/plain; charset=UTF-8

Please explain why this patch is needed. I compile with 2.6.1 just fine

On Sun, Feb 26, 2017, 16:22 Nicholas Vinson <nvinson234@gmail.com> wrote:

> ---
>  grub-core/script/yylex.l | 22 ++++++++++++++++++----
>  1 file changed, 18 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/script/yylex.l b/grub-core/script/yylex.l
> index 95b219170..3917904b4 100644
> --- a/grub-core/script/yylex.l
> +++ b/grub-core/script/yylex.l
> @@ -31,10 +31,6 @@
>  #pragma GCC diagnostic ignored "-Wunused-function"
>  #pragma GCC diagnostic ignored "-Wsign-compare"
>
> -#define yyalloc(size, scanner)   (grub_malloc((size)))
> -#define yyfree(ptr, scanner)   (grub_free((ptr)))
> -#define yyrealloc(ptr, size, scanner) (grub_realloc((ptr), (size)))
> -
>  /*
>   * As we don't have access to yyscanner, we cannot do much except to
>   * print the fatal error.
> @@ -327,6 +323,24 @@ POS_MULTILINE   {WORD}?\\\n
>                  }
>  %%
>
> +void *
> +yyalloc(yy_size_t size, yyscan_t yyscanner)
> +{
>
This is missing __attribute__ ((unused)) for second argument

> +  return grub_malloc(size);
> +}
> +
> +void
> +yyfree(void *ptr, yyscan_t yyscanner)
> +{
>
Ditto

> +  return grub_free(ptr);
> +}
> +
> +void *
> +yyrealloc(void *ptr, yy_size_t size, yyscan_t yyscanner)
> +{
>
Ditto

> +  return grub_realloc(ptr, size);
> +}
> +
>  int
>  yywrap (yyscan_t yyscanner)
>  {
> --
> 2.12.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c149952f9bc970549782a63
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Please explain why this patch is needed. I compile with 2.6.1 just fine<br>=
<br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sun, Feb 26, 2017, 16:22=
 Nicholas Vinson &lt;<a href=3D"mailto:nvinson234@gmail.com">nvinson234@gma=
il.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">---<br class=
=3D"gmail_msg">
=C2=A0grub-core/script/yylex.l | 22 ++++++++++++++++++----<br class=3D"gmai=
l_msg">
=C2=A01 file changed, 18 insertions(+), 4 deletions(-)<br class=3D"gmail_ms=
g">
<br class=3D"gmail_msg">
diff --git a/grub-core/script/yylex.l b/grub-core/script/yylex.l<br class=
=3D"gmail_msg">
index 95b219170..3917904b4 100644<br class=3D"gmail_msg">
--- a/grub-core/script/yylex.l<br class=3D"gmail_msg">
+++ b/grub-core/script/yylex.l<br class=3D"gmail_msg">
@@ -31,10 +31,6 @@<br class=3D"gmail_msg">
=C2=A0#pragma GCC diagnostic ignored &quot;-Wunused-function&quot;<br class=
=3D"gmail_msg">
=C2=A0#pragma GCC diagnostic ignored &quot;-Wsign-compare&quot;<br class=3D=
"gmail_msg">
<br class=3D"gmail_msg">
-#define yyalloc(size, scanner)=C2=A0 =C2=A0(grub_malloc((size)))<br class=
=3D"gmail_msg">
-#define yyfree(ptr, scanner)=C2=A0 =C2=A0(grub_free((ptr)))<br class=3D"gm=
ail_msg">
-#define yyrealloc(ptr, size, scanner) (grub_realloc((ptr), (size)))<br cla=
ss=3D"gmail_msg">
-<br class=3D"gmail_msg">
=C2=A0/*<br class=3D"gmail_msg">
=C2=A0 * As we don&#39;t have access to yyscanner, we cannot do much except=
 to<br class=3D"gmail_msg">
=C2=A0 * print the fatal error.<br class=3D"gmail_msg">
@@ -327,6 +323,24 @@ POS_MULTILINE=C2=A0 =C2=A0{WORD}?\\\n<br class=3D"gmai=
l_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br class=3D=
"gmail_msg">
=C2=A0%%<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
+void *<br class=3D"gmail_msg">
+yyalloc(yy_size_t size, yyscan_t yyscanner)<br class=3D"gmail_msg">
+{<br class=3D"gmail_msg"></blockquote></div><div>This is missing __attribu=
te__ ((unused)) for second argument</div><div class=3D"gmail_quote"><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">
+=C2=A0 return grub_malloc(size);<br class=3D"gmail_msg">
+}<br class=3D"gmail_msg">
+<br class=3D"gmail_msg">
+void<br class=3D"gmail_msg">
+yyfree(void *ptr, yyscan_t yyscanner)<br class=3D"gmail_msg">
+{<br class=3D"gmail_msg"></blockquote></div><div>Ditto</div><div class=3D"=
gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 return grub_free(ptr);<br class=3D"gmail_msg">
+}<br class=3D"gmail_msg">
+<br class=3D"gmail_msg">
+void *<br class=3D"gmail_msg">
+yyrealloc(void *ptr, yy_size_t size, yyscan_t yyscanner)<br class=3D"gmail=
_msg">
+{<br class=3D"gmail_msg"></blockquote></div><div>Ditto</div><div class=3D"=
gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 return grub_realloc(ptr, size);<br class=3D"gmail_msg">
+}<br class=3D"gmail_msg">
+<br class=3D"gmail_msg">
=C2=A0int<br class=3D"gmail_msg">
=C2=A0yywrap (yyscan_t yyscanner)<br class=3D"gmail_msg">
=C2=A0{<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
2.12.0<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c149952f9bc970549782a63--

