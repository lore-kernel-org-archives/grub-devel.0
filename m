Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KpBux-0006Ue-J1
	for mharc-grub-devel@gnu.org; Sun, 12 Oct 2008 21:08:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KpBuv-0006SP-Ro
	for grub-devel@gnu.org; Sun, 12 Oct 2008 21:08:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KpBuu-0006QK-75
	for grub-devel@gnu.org; Sun, 12 Oct 2008 21:08:13 -0400
Received: from [199.232.76.173] (port=42506 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KpBut-0006Q5-Vq
	for grub-devel@gnu.org; Sun, 12 Oct 2008 21:08:12 -0400
Received: from wf-out-1314.google.com ([209.85.200.173]:6888)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jdshewey@gmail.com>) id 1KpBuu-0007it-2q
	for grub-devel@gnu.org; Sun, 12 Oct 2008 21:08:12 -0400
Received: by wf-out-1314.google.com with SMTP id 28so1668282wfc.24
	for <grub-devel@gnu.org>; Sun, 12 Oct 2008 18:08:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=hPARcnx52iBq4kf/uAzHotc+pEw7Y1486+pA6joBLVU=;
	b=TBpWHHKweemRmb76wJvpyyo3t8jKhqr645V2WGMeKjW9Zubit9VASGE7cSqga7iNG+
	W1k/779qlEOPYT7KdYGX+g/nWvzgDf8p/ZXKIcw4e9DfME+X55Wa2fmOR4b3RKQrloIc
	IgpjVKFhf34/T5LR6iEmYlp2dVmJHgeYCUp8s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=T8GvUtjLYO94CZ/8UdHPWMEabbJh7sKa/UJL06gCIiAEGlhlC7Bwc2fDieGoK78f67
	DLcyMnCaj4rUWuiS0/d5BxWhpJNeo00IAG0tn57EaC7Bad/p9Tnvqa26VTszWouFV5i9
	ETgjzhGsmwSGsNk6QQuGuOrvrDCeEfQgUjpt8=
Received: by 10.142.187.8 with SMTP id k8mr2257099wff.226.1223860090005;
	Sun, 12 Oct 2008 18:08:10 -0700 (PDT)
Received: by 10.142.232.18 with HTTP; Sun, 12 Oct 2008 18:08:09 -0700 (PDT)
Message-ID: <da3a2a260810121808j3daf99c7mfdabb31f0d876c70@mail.gmail.com>
Date: Sun, 12 Oct 2008 21:08:09 -0400
From: "James Shewey" <jdshewey@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <da3a2a260810121729w426ab386r1f6c4d1f320cee1f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_99001_25266585.1223860089996"
References: <da3a2a260810121729w426ab386r1f6c4d1f320cee1f@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Problem in configure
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
X-List-Received-Date: Mon, 13 Oct 2008 01:08:14 -0000

------=_Part_99001_25266585.1223860089996
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

This may be a nevermind situation. I was compiling on a 64 bit system.
Changing the line described to if test "$grub_cv_prog_target_cc" = xno;
then" Resulted in an error stating that neither start or _start was defined.
This led me to the following post:
http://bbs.archlinux.org/viewtopic.php?id=56033. This led me to try
compiling on my 32 bit system which worked just fine.

On Sun, Oct 12, 2008 at 8:29 PM, James Shewey <jdshewey@gmail.com> wrote:

> I believe that line 6938, which reads:
>
> if test "x$grub_cv_prog_target_cc" = xno; then
>
> May contain an error. Perhaps this should read
>
> if test "$grub_cv_prog_target_cc" = xno; then
>
> or
>
> if test "$grub_cv_prog_target_cc" = no; then
>
> ?
>
> -James
>
>
>
>

------=_Part_99001_25266585.1223860089996
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr">This may be a nevermind situation. I was compiling on a 64 bit system. Changing the line described to if test &quot;$grub_cv_prog_target_cc&quot; = xno; then&quot; Resulted in an error stating that neither start or _start was defined. This led me to the following post: <a href="http://bbs.archlinux.org/viewtopic.php?id=56033">http://bbs.archlinux.org/viewtopic.php?id=56033</a>. This led me to try compiling on my 32 bit system which worked just fine.<br>
<br><div class="gmail_quote">On Sun, Oct 12, 2008 at 8:29 PM, James Shewey <span dir="ltr">&lt;<a href="mailto:jdshewey@gmail.com">jdshewey@gmail.com</a>&gt;</span> wrote:<br><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div dir="ltr">I believe that line 6938, which reads:<br><br>if test &quot;x$grub_cv_prog_target_cc&quot; = xno; then<br><br>May contain an error. Perhaps this should read<br><br>if test &quot;$grub_cv_prog_target_cc&quot; = xno; then<br>

<br>or<br><br>if test &quot;$grub_cv_prog_target_cc&quot; = no; then<br><br>?<br><br>-James<br>
<br><br><br></div>
</blockquote></div><br></div>

------=_Part_99001_25266585.1223860089996--


