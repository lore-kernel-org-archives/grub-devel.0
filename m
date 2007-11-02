Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1InyVZ-0007Ue-Py
	for mharc-grub-devel@gnu.org; Fri, 02 Nov 2007 11:32:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1InyVX-0007T1-Uz
	for grub-devel@gnu.org; Fri, 02 Nov 2007 11:32:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1InyVW-0007Qt-B7
	for grub-devel@gnu.org; Fri, 02 Nov 2007 11:32:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1InyVW-0007Qj-8j
	for grub-devel@gnu.org; Fri, 02 Nov 2007 11:32:26 -0400
Received: from wa-out-1112.google.com ([209.85.146.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ghotcom@gmail.com>) id 1InyVV-0007o7-QK
	for grub-devel@gnu.org; Fri, 02 Nov 2007 11:32:26 -0400
Received: by wa-out-1112.google.com with SMTP id k34so990193wah
	for <grub-devel@gnu.org>; Fri, 02 Nov 2007 08:32:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	bh=yGLI3EVwLOTsPC4zv/+0t8An8stX0XmDtZ4RQbaKdQM=;
	b=kRg7ACti4LWmM/ilGhDOTMP7I1eTTyKNAcqSH0ejq7TRSDwgDd0IruD7MlPlYU7Ke93IXbiv3pzHu/TsMEjVSjFux57gU7VMg4p5wc5r1z43RGwaZBdgeF9/ikeH/kN9WczuperPoJwGNK3nHq0CrNdSeV0XrOzrrAF+KJ79bG8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=QdLRwpVKsGdQNJR8qd1lt4KA4w6a5cjqshXtqH0w9jI+PAhzOYlrsw/EhAbEUxMsCiNZPz/CAalYfC1lVZlF7j5kqzTkk6pZclKnpriH7oGZYc1rIOx39s8GICGcl7WhkuXzjk+ZfaHX5kMVeq2Xs0Ap90EZk53hSzMoLhf3x7Q=
Received: by 10.114.27.20 with SMTP id a20mr1979259waa.1194017544227;
	Fri, 02 Nov 2007 08:32:24 -0700 (PDT)
Received: by 10.114.183.14 with HTTP; Fri, 2 Nov 2007 08:32:24 -0700 (PDT)
Message-ID: <1785e56c0711020832r279c48adh2c965d95140cb497@mail.gmail.com>
Date: Fri, 2 Nov 2007 15:32:24 +0000
From: Ghotcom <ghotcom@gmail.com>
To: "Pavel Roskin" <proski@gnu.org>, grub-devel@gnu.org
In-Reply-To: <1194015119.6523.5.camel@dv>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_15187_18673469.1194017544221"
References: <1785e56c0711020734y32080ea0i3cd0d5a64eb103a1@mail.gmail.com>
	<1194015119.6523.5.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Cc: 
Subject: Re: Compile Grub2 in pure 64 bits ?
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
X-List-Received-Date: Fri, 02 Nov 2007 15:32:28 -0000

------=_Part_15187_18673469.1194017544221
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Re,

well, there isn t much more in config.log. anyhow, from what I understand I
won t go anywhere with Grub and pure 64 bits ? So maybe I should just
rebuild my toolchain with multilib support ?

Regards

2007/11/2, Pavel Roskin <proski@gnu.org>:
>
>
> On Fri, 2007-11-02 at 14:34 +0000, Ghotcom wrote:
> > Hello folks!
> >
> > I m trying to build Grub2 using a pure 64 bits compilation toolchain,
> > and it doesn t seem to work; i m getting this error in 'configure' :
> > neither start nor _start has been defined...(sort of).
> >
> > Does someone know what the problem here is about ?
>
> GRUB needs a 32-bit compiler, so it adds -m32 to force 32-bit
> compilation.  Checking for "start" and "_start" is the first test that
> involves linking.  I understand that you don't have 32-bit libraries
> installed, so it's the first test that fails.  See config.log, it should
> have the details.
>
> --
> Regards,
> Pavel Roskin
>
>

------=_Part_15187_18673469.1194017544221
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Re, <br><br>well, there isn t much more in config.log. anyhow, from what I understand I won t go anywhere with Grub and pure 64 bits ? So maybe I should just rebuild my toolchain with multilib support ?<br><br>Regards<br><br>
<div><span class="gmail_quote">2007/11/2, Pavel Roskin &lt;<a href="mailto:proski@gnu.org">proski@gnu.org</a>&gt;:</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>On Fri, 2007-11-02 at 14:34 +0000, Ghotcom wrote:<br>&gt; Hello folks!<br>&gt;<br>&gt; I m trying to build Grub2 using a pure 64 bits compilation toolchain,<br>&gt; and it doesn t seem to work; i m getting this error in &#39;configure&#39; :
<br>&gt; neither start nor _start has been defined...(sort of).<br>&gt;<br>&gt; Does someone know what the problem here is about ?<br><br>GRUB needs a 32-bit compiler, so it adds -m32 to force 32-bit<br>compilation.&nbsp;&nbsp;Checking for &quot;start&quot; and &quot;_start&quot; is the first test that
<br>involves linking.&nbsp;&nbsp;I understand that you don&#39;t have 32-bit libraries<br>installed, so it&#39;s the first test that fails.&nbsp;&nbsp;See config.log, it should<br>have the details.<br><br>--<br>Regards,<br>Pavel Roskin<br><br>
</blockquote></div><br>

------=_Part_15187_18673469.1194017544221--


