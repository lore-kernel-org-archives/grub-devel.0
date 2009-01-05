Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LJhew-0006U0-QB
	for mharc-grub-devel@gnu.org; Mon, 05 Jan 2009 00:05:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LJhev-0006Ql-7i
	for grub-devel@gnu.org; Mon, 05 Jan 2009 00:05:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LJhet-0006MZ-IJ
	for grub-devel@gnu.org; Mon, 05 Jan 2009 00:05:48 -0500
Received: from [199.232.76.173] (port=58944 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LJhet-0006MN-Ff
	for grub-devel@gnu.org; Mon, 05 Jan 2009 00:05:47 -0500
Received: from fk-out-0910.google.com ([209.85.128.185]:54306)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1LJher-0002Aj-RQ
	for grub-devel@gnu.org; Mon, 05 Jan 2009 00:05:47 -0500
Received: by fk-out-0910.google.com with SMTP id 18so3808160fkq.10
	for <grub-devel@gnu.org>; Sun, 04 Jan 2009 21:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:cc:in-reply-to:mime-version:content-type:references;
	bh=LNfgmgYD/ngenE8yKNy4Y8NNEDuOsKsjYGQCPRxUppY=;
	b=DrhB6OxvmKmnk8R7R0ubJW6sTFbe9jr14Tjh3rBbZg32KybxkObB2BbiR4czjlx5NJ
	h1cch6N6bLimscNOAee9hcrA5yZq+BCCFSRa092/H+efjM3Lc7WyYXJGNr1jzfY6mZnz
	X7yzE72uDRpjXMEG8fPGQutOCeHDw5PvL5yu8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:cc:in-reply-to:mime-version
	:content-type:references;
	b=h9FIvaVT+k7kD5HBqvWzCTND98ngo9Q/JkPxMsiwZpiUr0MJtLox6+BcVMAuU/xQp+
	DRwekIZG24lKK8VtbJMCHpWFTj+ybEDwXSyjGECP1dAr1WuMxssjzg/ze/WYE5ht6Ygu
	G1BmOryLwf0d/xDQ5B5QHIvAXq/Wzx1ve+qKU=
Received: by 10.103.238.4 with SMTP id p4mr7240289mur.68.1231131940183;
	Sun, 04 Jan 2009 21:05:40 -0800 (PST)
Received: by 10.103.167.20 with HTTP; Sun, 4 Jan 2009 21:05:40 -0800 (PST)
Message-ID: <9f50a7a00901042105p1f1b7e8ep83b9c1b36775c033@mail.gmail.com>
Date: Sun, 4 Jan 2009 23:05:40 -0600
From: "Jerone Young" <jerone@gmail.com>
To: "Colin D Bennett" <colin@gibibit.com>
In-Reply-To: <20090103084552.39b4312e@gibibit.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_147914_13716023.1231131940176"
References: <20080901092753.3918cf73@gamma.lan>
	<20081030121106.4efffecc@gibibit.com>
	<20081030205736.7e080a5e@gibibit.com> <493ADE06.7080001@nic.fi>
	<20081222091443.7280e623@gibibit.com> <49513053.20207@nic.fi>
	<20081223171711.15128818@gibibit.com> <4956C98F.3030006@nic.fi>
	<9f50a7a00901021444j486addd5he087dd8896afdf87@mail.gmail.com>
	<20090103084552.39b4312e@gibibit.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] GSoC #10 new font engine (UTF-8 support+bugfix)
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
X-List-Received-Date: Mon, 05 Jan 2009 05:05:49 -0000

------=_Part_147914_13716023.1231131940176
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

File util/fonttool/src/org/gnu/grub/fonttool/PFF2Loader.java didn't make it
into the repository.

              Jerone

On Sat, Jan 3, 2009 at 10:45 AM, Colin D Bennett <colin@gibibit.com> wrote:

> On Fri, 2 Jan 2009 16:44:49 -0600
> "Jerone Young" <jerone@gmail.com> wrote:
>
> > I just paid attention to this (sorry). So everything seems fine. But
> > the dependency on  a proprietary java stack  to generate fonts isn't
> > good. Does it happen to work with gcc java ?
>
> The font tool does work with gcj (gcc's Java compiler).  I just had to
> make a trivial change (see attached) since gcj 4.3.2 does not yet
> implement the String(byte[], Charset) constructor.
>
> Regards,
> Colin
>

------=_Part_147914_13716023.1231131940176
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

File util/fonttool/src/org/gnu/grub/fonttool/PFF2Loader.java didn&#39;t make it into the repository.<br><br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Jerone<br><br><div class="gmail_quote">On Sat, Jan 3, 2009 at 10:45 AM, Colin D Bennett <span dir="ltr">&lt;<a href="mailto:colin@gibibit.com">colin@gibibit.com</a>&gt;</span> wrote:<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class="Ih2E3d">On Fri, 2 Jan 2009 16:44:49 -0600<br>
&quot;Jerone Young&quot; &lt;<a href="mailto:jerone@gmail.com">jerone@gmail.com</a>&gt; wrote:<br>
<br>
&gt; I just paid attention to this (sorry). So everything seems fine. But<br>
&gt; the dependency on &nbsp;a proprietary java stack &nbsp;to generate fonts isn&#39;t<br>
&gt; good. Does it happen to work with gcc java ?<br>
<br>
</div>The font tool does work with gcj (gcc&#39;s Java compiler). &nbsp;I just had to<br>
make a trivial change (see attached) since gcj 4.3.2 does not yet<br>
implement the String(byte[], Charset) constructor.<br>
<br>
Regards,<br>
<font color="#888888">Colin<br>
</font></blockquote></div><br>

------=_Part_147914_13716023.1231131940176--


