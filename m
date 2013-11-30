Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VmpL5-0004Tk-Br
	for mharc-grub-devel@gnu.org; Sat, 30 Nov 2013 13:32:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46598)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VmpL3-0004Sm-6N
	for grub-devel@gnu.org; Sat, 30 Nov 2013 13:32:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VmpL2-0002Zw-8J
	for grub-devel@gnu.org; Sat, 30 Nov 2013 13:32:21 -0500
Received: from mail-we0-x22f.google.com ([2a00:1450:400c:c03::22f]:62446)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VmpL2-0002Zs-0r
	for grub-devel@gnu.org; Sat, 30 Nov 2013 13:32:20 -0500
Received: by mail-we0-f175.google.com with SMTP id p61so10554980wes.34
	for <grub-devel@gnu.org>; Sat, 30 Nov 2013 10:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=K+RlR1c2vZMWsbI6EzboOP8kqPB9OGZK6WE3qdg0cco=;
	b=lpiHJptWkLfZTfu9YM/gO3wpm7fCQVOAFLdcCI9Vqa24M1DZtUnHt/5nkxzjPr1OZF
	310Ku4GsRacXLyWizKPTzDTjQGkDgV1SniDsgTZcgJ+NpikbgPA5X287vL16dwMsejqD
	s4BiI6kLspg5PTPNnLcQZD39ap8lq1h5Opl96PdcogX0UljPnwHeYteFoqrRDdL5mMUy
	YWUPt0wGn6dnvM/ZVODf/nmzI3V5NzQkx20qvMopbPawcOTwJLS7zVygK02EkjItWFFb
	aVDb7016yRhTS0oFymG7WZj/nHFwOxrmfq31qFZP3tyovV3nNMKFtTCprQfW2dCqn6ym
	CSSg==
MIME-Version: 1.0
X-Received: by 10.180.37.237 with SMTP id b13mr10600571wik.52.1385836338918;
	Sat, 30 Nov 2013 10:32:18 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Sat, 30 Nov 2013 10:32:18 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Sat, 30 Nov 2013 10:32:18 -0800 (PST)
In-Reply-To: <1385835542-27494-1-git-send-email-arvidjaar@gmail.com>
References: <1385835542-27494-1-git-send-email-arvidjaar@gmail.com>
Date: Sat, 30 Nov 2013 19:32:18 +0100
Message-ID: <CAEaD8JMUesBHAiOmutPLhRfMLsRMoFqC=ZvRmt5JbdT1H_CGYA@mail.gmail.com>
Subject: Re: [PATCH] fix libgrub.pp build post arm64 merge
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=e89a8f64673db2bb9c04ec692a89
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22f
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 30 Nov 2013 18:32:22 -0000

--e89a8f64673db2bb9c04ec692a89
Content-Type: text/plain; charset=ISO-8859-1

go ahead
On Nov 30, 2013 7:19 PM, "Andrey Borzenkov" <arvidjaar@gmail.com> wrote:

> grub-core/kern/arm64/dl_helper.c:26:28: fatal error: grub/cpu/reloc.h: No
> such file or directory
>
> ---
>  grub-core/kern/arm64/dl_helper.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/arm64/dl_helper.c
> b/grub-core/kern/arm64/dl_helper.c
> index b2f7ee5..6f99087 100644
> --- a/grub-core/kern/arm64/dl_helper.c
> +++ b/grub-core/kern/arm64/dl_helper.c
> @@ -23,7 +23,7 @@
>  #include <grub/err.h>
>  #include <grub/mm.h>
>  #include <grub/i18n.h>
> -#include <grub/cpu/reloc.h>
> +#include <grub/arm64/reloc.h>
>
>  static grub_ssize_t
>  sign_compress_offset (grub_ssize_t offset, int bitpos)
> --
> tg: (8a952d2..) u/post-arm64-distfiles (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--e89a8f64673db2bb9c04ec692a89
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>go ahead</p>
<div class=3D"gmail_quote">On Nov 30, 2013 7:19 PM, &quot;Andrey Borzenkov&=
quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt=
; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
grub-core/kern/arm64/dl_helper.c:26:28: fatal error: grub/cpu/reloc.h: No s=
uch file or directory<br>
<br>
---<br>
=A0grub-core/kern/arm64/dl_helper.c | 2 +-<br>
=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/kern/arm64/dl_helper.c b/grub-core/kern/arm64/dl_hel=
per.c<br>
index b2f7ee5..6f99087 100644<br>
--- a/grub-core/kern/arm64/dl_helper.c<br>
+++ b/grub-core/kern/arm64/dl_helper.c<br>
@@ -23,7 +23,7 @@<br>
=A0#include &lt;grub/err.h&gt;<br>
=A0#include &lt;grub/mm.h&gt;<br>
=A0#include &lt;grub/i18n.h&gt;<br>
-#include &lt;grub/cpu/reloc.h&gt;<br>
+#include &lt;grub/arm64/reloc.h&gt;<br>
<br>
=A0static grub_ssize_t<br>
=A0sign_compress_offset (grub_ssize_t offset, int bitpos)<br>
--<br>
tg: (8a952d2..) u/post-arm64-distfiles (depends on: master)<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--e89a8f64673db2bb9c04ec692a89--

