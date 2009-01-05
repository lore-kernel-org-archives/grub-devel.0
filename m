Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LJi3p-0000aN-1C
	for mharc-grub-devel@gnu.org; Mon, 05 Jan 2009 00:31:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LJi3m-0000Zz-F4
	for grub-devel@gnu.org; Mon, 05 Jan 2009 00:31:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LJi3k-0000Zm-2i
	for grub-devel@gnu.org; Mon, 05 Jan 2009 00:31:29 -0500
Received: from [199.232.76.173] (port=54990 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LJi3j-0000Zj-SQ
	for grub-devel@gnu.org; Mon, 05 Jan 2009 00:31:27 -0500
Received: from fk-out-0910.google.com ([209.85.128.184]:50814)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1LJi3j-0003WU-Cs
	for grub-devel@gnu.org; Mon, 05 Jan 2009 00:31:27 -0500
Received: by fk-out-0910.google.com with SMTP id 18so3810778fkq.10
	for <grub-devel@gnu.org>; Sun, 04 Jan 2009 21:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=p8hBZtgoGdGzdIHcL8wStPHx7vqClwFZcTmDnJMhvvs=;
	b=ZzvgpWzJiMq1mIsr2zTaeJuVMV2n7UEH27vRtIg4McMs3YzlUJRhWhpLgO2Cv3YOi1
	mrivv4pQUd1X3n+ocLpVd/FfX+8+0C/X4R6CZRy83IZk1iPuJI+ENO1ACJJxI+D8SU8s
	UwldcwddvouBs976MFl7RthUz5OYOK51pPPTk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=Sa2h+drNj+RFcfuZaFi7jWG+YlGZVmzExTalSCZBlgAiTTrVrcOupNAeu8SkRZOlGI
	jr5P6Aqmmr2NrBdfI9wjhrQspZeb9sKw8J4zV2kZCa7SfuiIASuSyj890g64PSQZROfs
	79Z3U57j7pDYO/KlgEPXT6WwRRmO11CNRoAQA=
Received: by 10.103.49.12 with SMTP id b12mr7244288muk.98.1231133486428;
	Sun, 04 Jan 2009 21:31:26 -0800 (PST)
Received: by 10.103.167.20 with HTTP; Sun, 4 Jan 2009 21:31:26 -0800 (PST)
Message-ID: <9f50a7a00901042131t64cd263frfa524b7c9304f905@mail.gmail.com>
Date: Sun, 4 Jan 2009 23:31:26 -0600
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87prjesg37.fsf@jidanni.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_148300_4129223.1231133486416"
References: <20081226204645.GB16297@pina.cat> <87prjesg37.fsf@jidanni.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] menu.c clearer instructions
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
X-List-Received-Date: Mon, 05 Jan 2009 05:31:30 -0000

------=_Part_148300_4129223.1231133486416
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Committed a variant of this patch into the repository.

                      Thanks,

                                Jerone

On Fri, Dec 26, 2008 at 4:54 PM, <jidanni@jidanni.org> wrote:

> 2008-12-27 jidanni@jidanni.org
>
>        * normal/menu.c: print clearer instructions on the screen
>
> --- menuORIG.c  2008-12-27 02:42:57.000000000 +0800
> +++ menu.c      2008-12-27 02:53:49.000000000 +0800
> @@ -82,8 +82,8 @@
>     {
>       grub_printf ("\n\
>        Minimum Emacs-like screen editing is supported. TAB lists\n\
> -      available completions. Press C-x (\'x\' with Ctrl) to boot,\n\
> -      C-c (\'c\' with Ctrl) for a command-line or ESC to return menu.");
> +      completions. C-x (\'x\' with Ctrl) to boot, C-c for command-line,\n\
> +      or ESC to throw away changes and return to menu.");
>     }
>    else
>     {
>
>
> "No name needed".
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_148300_4129223.1231133486416
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Committed a variant of this patch into the repository.<br>&nbsp;&nbsp;&nbsp; <br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Thanks,<br><br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Jerone<br><br><div class="gmail_quote">On Fri, Dec 26, 2008 at 4:54 PM,  <span dir="ltr">&lt;<a href="mailto:jidanni@jidanni.org">jidanni@jidanni.org</a>&gt;</span> wrote:<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">2008-12-27 <a href="mailto:jidanni@jidanni.org">jidanni@jidanni.org</a><br>
<br>
 &nbsp; &nbsp; &nbsp; &nbsp;* normal/menu.c: print clearer instructions on the screen<br>
<br>
--- menuORIG.c &nbsp;2008-12-27 02:42:57.000000000 +0800<br>
<div class="Ih2E3d">+++ menu.c &nbsp; &nbsp; &nbsp;2008-12-27 02:53:49.000000000 +0800<br>
</div>@@ -82,8 +82,8 @@<br>
 &nbsp; &nbsp; {<br>
 &nbsp; &nbsp; &nbsp; grub_printf (&quot;\n\<br>
<div class="Ih2E3d"> &nbsp; &nbsp; &nbsp; Minimum Emacs-like screen editing is supported. TAB lists\n\<br>
- &nbsp; &nbsp; &nbsp;available completions. Press C-x (\&#39;x\&#39; with Ctrl) to boot,\n\<br>
- &nbsp; &nbsp; &nbsp;C-c (\&#39;c\&#39; with Ctrl) for a command-line or ESC to return menu.&quot;);<br>
</div><div class="Ih2E3d">+ &nbsp; &nbsp; &nbsp;completions. C-x (\&#39;x\&#39; with Ctrl) to boot, C-c for command-line,\n\<br>
+ &nbsp; &nbsp; &nbsp;or ESC to throw away changes and return to menu.&quot;);<br>
 &nbsp; &nbsp; }<br>
</div> &nbsp; else<br>
 &nbsp; &nbsp; {<br>
<br>
<br>
&quot;No name needed&quot;.<br>
<div><div></div><div class="Wj3C7c"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

------=_Part_148300_4129223.1231133486416--


