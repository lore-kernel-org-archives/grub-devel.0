Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KvymY-0001CU-GF
	for mharc-grub-devel@gnu.org; Fri, 31 Oct 2008 14:31:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KvymV-0001B3-Kx
	for grub-devel@gnu.org; Fri, 31 Oct 2008 14:31:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KvymT-0001AQ-Pc
	for grub-devel@gnu.org; Fri, 31 Oct 2008 14:31:35 -0400
Received: from [199.232.76.173] (port=60676 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KvymT-0001AM-LO
	for grub-devel@gnu.org; Fri, 31 Oct 2008 14:31:33 -0400
Received: from el-out-1112.google.com ([209.85.162.179]:63839)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <capt.gen@bberry.biz>) id 1KvymT-0005Nb-Ie
	for grub-devel@gnu.org; Fri, 31 Oct 2008 14:31:33 -0400
Received: by el-out-1112.google.com with SMTP id n30so774354elf.12
	for <grub-devel@gnu.org>; Fri, 31 Oct 2008 11:31:31 -0700 (PDT)
Received: by 10.150.52.10 with SMTP id z10mr6000691ybz.130.1225477891422;
	Fri, 31 Oct 2008 11:31:31 -0700 (PDT)
Received: by 10.150.191.2 with HTTP; Fri, 31 Oct 2008 11:31:31 -0700 (PDT)
Message-ID: <c56587950810311131w29365e5cp7c6bc7c27c38edc2@mail.gmail.com>
Date: Fri, 31 Oct 2008 18:31:31 +0000
From: "Matt Sturgeon" <mttza1@gmail.com>
Sender: capt.gen@bberry.biz
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20081030205736.7e080a5e@gibibit.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_22376_22036252.1225477891414"
References: <20080901092753.3918cf73@gamma.lan>
	<20081004214640.5ab21f53@gibibit.com> <48E87FB9.8070603@nic.fi>
	<20081030121106.4efffecc@gibibit.com>
	<20081030205736.7e080a5e@gibibit.com>
X-Google-Sender-Auth: fc561cc7103bb345
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Fri, 31 Oct 2008 18:31:36 -0000

------=_Part_22376_22036252.1225477891414
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

will all these fonts be included in the next release of GRUB 2?

2008/10/31 Colin D Bennett <colin@gibibit.com>

> Update:
>
> I fixed an error pointed out to me by Y.Volta:
> In grub_font_get(), if no fonts are loaded, a null pointer is
> dereferenced.  This is fixed in the attached patch.
>
> The grub_font_get() function now returns a dummy font object (a
> statically allocated font object with no characters) so that callers of
> grub_font_get() can be assured that the return value will never be
> NULL.  If no fonts are loaded, then the "unknown glyph" will be used
> for all characters, but it will be safe.
>
> Regards,
> Colin
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

------=_Part_22376_22036252.1225477891414
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

will all these fonts be included in the next release of GRUB 2?<br><br><div class="gmail_quote">2008/10/31 Colin D Bennett <span dir="ltr">&lt;<a href="mailto:colin@gibibit.com">colin@gibibit.com</a>&gt;</span><br><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Update:<br>
<br>
I fixed an error pointed out to me by Y.Volta:<br>
In grub_font_get(), if no fonts are loaded, a null pointer is<br>
dereferenced. &nbsp;This is fixed in the attached patch.<br>
<br>
The grub_font_get() function now returns a dummy font object (a<br>
statically allocated font object with no characters) so that callers of<br>
grub_font_get() can be assured that the return value will never be<br>
NULL. &nbsp;If no fonts are loaded, then the &quot;unknown glyph&quot; will be used<br>
for all characters, but it will be safe.<br>
<br>
Regards,<br>
<font color="#888888">Colin<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

------=_Part_22376_22036252.1225477891414--


