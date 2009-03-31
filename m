Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LoTDE-0004nM-Ra
	for mharc-grub-devel@gnu.org; Mon, 30 Mar 2009 21:56:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LoTDC-0004kR-Ly
	for grub-devel@gnu.org; Mon, 30 Mar 2009 21:56:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LoTD7-0004dy-K4
	for grub-devel@gnu.org; Mon, 30 Mar 2009 21:56:22 -0400
Received: from [199.232.76.173] (port=53736 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LoTD7-0004dv-G6
	for grub-devel@gnu.org; Mon, 30 Mar 2009 21:56:17 -0400
Received: from an-out-0708.google.com ([209.85.132.249]:59107)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mrsteveman1@gmail.com>) id 1LoTD7-0006SH-2n
	for grub-devel@gnu.org; Mon, 30 Mar 2009 21:56:17 -0400
Received: by an-out-0708.google.com with SMTP id c38so1529261ana.21
	for <grub-devel@gnu.org>; Mon, 30 Mar 2009 18:56:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=kHVg9Z7DplCKCmsDOA2eSTB9ZExf5UdEqbvyPVulCuI=;
	b=VAvp4XqVLTuQLvY/RVvLN9prsgDcc5I8/0YnHR+gT0kRPfi5NCmvliq5wedzqJc/7v
	ZcljY4O6U91CyROk55EDqFgKw4pR1TSv8lSp2P0bt7ShSBsbN6N+IYBeGo1wMCPI/bdH
	KM5N0S7SrumrVrWMKuPZlFYUlbkoRTw8rI1Jk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=BMM0+Rl77F5CHjdtJwwJBVAHQd0T46pHGlMeuiFiOZt8VlB2mk4QJBpv44r4WOoGXi
	XPBM2+zg897F/ZZVurYeWNE4vR84535A2opC60laeW5ioe5ddwrbWkKVDgfeL/oHeKSk
	47O5BsGDP902axQhI84XzsVX2mJTBnVvJOYgg=
MIME-Version: 1.0
Received: by 10.100.13.2 with SMTP id 2mr4587765anm.102.1238464576081; Mon, 30 
	Mar 2009 18:56:16 -0700 (PDT)
In-Reply-To: <200903301306.42256.michael@gorven.za.net>
References: <4b0e68160903291254u26b4dd18g4f974116e97b70c7@mail.gmail.com>
	<200903301306.42256.michael@gorven.za.net>
Date: Mon, 30 Mar 2009 21:56:16 -0400
Message-ID: <4b0e68160903301856q67965b9eg48749d98dde24e9f@mail.gmail.com>
From: steve <mrsteveman1@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e644c7661fcf7204666081cd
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
X-List-Received-Date: Tue, 31 Mar 2009 01:56:23 -0000

--0016e644c7661fcf7204666081cd
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Thank you very much. The source builds and seems to function fine, I did
some experimentation loading the necessary crypto modules directly into
core.img but i believe i hit either a size limit or some other unknown
problem, so i loaded the bare necessity of minicmd, ext2, biosdisk and pc
and had it read the rest of the modules from an ext2 partition. The luks
module loads fine, finds an aes:cbc-essiv:sha256 partition and asks for the
key, seems to unlock it, and i am currently investigating why it doesn't
want to read the filesystem :) It did however produce a new device (hd2)
which i presume would be the plaintext device.

Is it going to be possible in the future to have everything needed for
crypto loaded into core.img so that an unencrypted partition is not
necessary?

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

--0016e644c7661fcf7204666081cd
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Thank you very much. The source builds and seems to function fine, I did so=
me experimentation loading the necessary crypto modules directly into core.=
img but i believe i hit either a size limit or some other unknown problem, =
so i loaded the bare necessity of minicmd, ext2, biosdisk and pc and had it=
 read the rest of the modules from an ext2 partition. The luks module loads=
 fine, finds an aes:cbc-essiv:sha256 partition and asks for the key, seems =
to unlock it, and i am currently investigating why it doesn&#39;t want to r=
ead the filesystem :) It did however produce a new device (hd2) which i pre=
sume would be the plaintext device.<br>
<br>Is it going to be possible in the future to have everything needed for =
crypto loaded into core.img so that an unencrypted partition is not necessa=
ry?<br><br>Thanks, <br>Steve<br>Xerces Partners<br><br><div class=3D"gmail_=
quote">
2009/3/30 Michael Gorven <span dir=3D"ltr">&lt;<a href=3D"mailto:michael@go=
rven.za.net">michael@gorven.za.net</a>&gt;</span><br><blockquote class=3D"g=
mail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt=
 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"im">On Sunday 29 March 2009 21:54:54 steve wrote:<br>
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

--0016e644c7661fcf7204666081cd--


