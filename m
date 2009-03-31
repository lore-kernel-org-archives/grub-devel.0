Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LoU1J-0002CW-SI
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2009 22:48:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LoU1H-0002Aa-K6
	for grub-devel@gnu.org; Mon, 30 Mar 2009 22:48:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LoU1D-000275-W5
	for grub-devel@gnu.org; Mon, 30 Mar 2009 22:48:07 -0400
Received: from [199.232.76.173] (port=44400 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LoU1D-000270-Ip
	for grub-devel@gnu.org; Mon, 30 Mar 2009 22:48:03 -0400
Received: from an-out-0708.google.com ([209.85.132.241]:7601)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mrsteveman1@gmail.com>) id 1LoU1D-0002SP-4q
	for grub-devel@gnu.org; Mon, 30 Mar 2009 22:48:03 -0400
Received: by an-out-0708.google.com with SMTP id c38so1541136ana.21
	for <grub-devel@gnu.org>; Mon, 30 Mar 2009 19:48:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=probKaz674hnJ3m7fSOlqe6CJr52evVmiHHmQF1UT10=;
	b=dWj6EjgQrHV20UlVqteMOpU+hqmJij7GZfKngx1MkvcQYba66GjBdyi2tPrpUAnT1Y
	HZcQF96buNBZOC8yuHeEYuW5osh4B+5ysIDLgAMkfobUf37fib9CoYGJn2F3ZX3Mo4Y+
	UFo+GXkYZ0rggyQH+ZE/hwJN5GoYcQXDgj5nQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=YiL2iZ/nhiFI9pTbl0QljzaWMYgV2LTlX6TegWrgVnHpLS/hOdkwFtHbrfQJcA5sqt
	dDbjSOzyZiOGCRR26jvgIELbQADXzeajTUSinQaNaneaEUSkWbVG4w1xrFAgdxnpMBIE
	hTHIv4A1M1JNpcO+ngd7+afZmfiLkGRiMRDIM=
MIME-Version: 1.0
Received: by 10.100.46.10 with SMTP id t10mr3281718ant.151.1238467682568; Mon, 
	30 Mar 2009 19:48:02 -0700 (PDT)
In-Reply-To: <200903301306.42256.michael@gorven.za.net>
References: <4b0e68160903291254u26b4dd18g4f974116e97b70c7@mail.gmail.com>
	<200903301306.42256.michael@gorven.za.net>
Date: Mon, 30 Mar 2009 22:48:02 -0400
Message-ID: <4b0e68160903301948o38e0b836q7a626dd9d3d6ac33@mail.gmail.com>
From: steve <mrsteveman1@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001485f945a64909380466613adc
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Current state of grub2 encryption support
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
X-List-Received-Date: Tue, 31 Mar 2009 02:48:07 -0000

--001485f945a64909380466613adc
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Update, i was able to get the right modules to load into a core.img by
making the encrypted partition start at 1mb instead of 32.5kb, the modules
loaded into core.img were:

configfile sha1 fs_uuid biosdisk pc linux ext2 help minicmd crypto aes luks
sha256 devmapper

At boot, i issue the ls command which causes it to find the luks partition
and ask for the password, after that point i am able to have it read a
grub.cfg file from (lk0)/boot/grub/grub.cfg, which then loads the kernel.

So it appears to be working perfectly!

Thanks,
Steve
Xerces Partners

2009/3/30 Michael Gorven <michael@gorven.za.net>

> On Sunday 29 March 2009 21:54:54 steve wrote:
> > Whatever is easier for you, though a repo would be easier for me.
>
> I've published the repo at http://michael.gorven.za.net/hg/grub/luks. I
> merged
> with trunk this morning and fixed some compilation errors, but haven't
> actually tested it yet so it might be broken ;-)
>
> Michael
>
> --
> http://michael.gorven.za.net
> PGP Key ID 6612FE85
> S/MIME Key ID AAF09E0E
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001485f945a64909380466613adc
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Update, i was able to get the right modules to load into a core.img by maki=
ng the encrypted partition start at 1mb instead of 32.5kb, the modules load=
ed into core.img were:<br><br>configfile sha1 fs_uuid biosdisk pc linux ext=
2 help minicmd crypto aes luks sha256 devmapper<br>
<br>At boot, i issue the ls command which causes it to find the luks partit=
ion and ask for the password, after that point i am able to have it read a =
grub.cfg file from (lk0)/boot/grub/grub.cfg, which then loads the kernel.<b=
r>
<br>So it appears to be working perfectly!<br><br>Thanks,<br>Steve<br>Xerce=
s Partners<br><br><div class=3D"gmail_quote">2009/3/30 Michael Gorven <span=
 dir=3D"ltr">&lt;<a href=3D"mailto:michael@gorven.za.net">michael@gorven.za=
.net</a>&gt;</span><br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=3D"im"=
>On Sunday 29 March 2009 21:54:54 steve wrote:<br>
&gt; Whatever is easier for you, though a repo would be easier for me.<br>
<br>
</div>I&#39;ve published the repo at <a href=3D"http://michael.gorven.za.ne=
t/hg/grub/luks" target=3D"_blank">http://michael.gorven.za.net/hg/grub/luks=
</a>. I merged<br>
with trunk this morning and fixed some compilation errors, but haven&#39;t<=
br>
actually tested it yet so it might be broken ;-)<br>
<br>
Michael<br>
<font color=3D"#888888"><br>
--<br>
<a href=3D"http://michael.gorven.za.net" target=3D"_blank">http://michael.g=
orven.za.net</a><br>
PGP Key ID 6612FE85<br>
S/MIME Key ID AAF09E0E<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--001485f945a64909380466613adc--


