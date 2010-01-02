Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NQyWs-0006ot-9i
	for mharc-grub-devel@gnu.org; Sat, 02 Jan 2010 02:36:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NQyWq-0006of-F8
	for grub-devel@gnu.org; Sat, 02 Jan 2010 02:36:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NQyWl-0006o5-HM
	for grub-devel@gnu.org; Sat, 02 Jan 2010 02:36:04 -0500
Received: from [199.232.76.173] (port=54051 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NQyWl-0006o2-EL
	for grub-devel@gnu.org; Sat, 02 Jan 2010 02:35:59 -0500
Received: from mx20.gnu.org ([199.232.41.8]:6920)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bbenson@gmail.com>) id 1NQyWk-0005Ml-O1
	for grub-devel@gnu.org; Sat, 02 Jan 2010 02:35:58 -0500
Received: from mail-yx0-f191.google.com ([209.85.210.191])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bbenson@gmail.com>) id 1NQyWj-0007Ha-VZ
	for grub-devel@gnu.org; Sat, 02 Jan 2010 02:35:58 -0500
Received: by yxe29 with SMTP id 29so39584469yxe.14
	for <grub-devel@gnu.org>; Fri, 01 Jan 2010 23:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=RwcXUx+yvbhR655D0Ua+guK8jDZ3W45AtBUYHHT2NHE=;
	b=DP6wtycV8NOMnWsHmr983nmfxcXecDEjO6k18AmsFeJec+p16NzoNvEx3OcZqHgVzI
	xaHLc4YBi9d+cb4mI/nOlQnOwecYN4hVvU2u1jv81A9TD2Gs8SKTydmR79YOy/LdOS8n
	8gW3fm4uOfFVLU16kjJRICrW/B8MrhLBkpRY4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=DNujj67H9AFJVGLrBZBBxzw63NrLROUAsE/tixRNYt3l+3L6An4RJY9nTlx/BMIyms
	zes7seJ4dE4W/Gn7IXSuNFR2MrlDzsJFts6Kq4dDVAIN7XQfiIuJaehFepDaQGaEVa8G
	cziZCKVD3DT7t2xjZR5Lo209t/+UkLRwIATUk=
MIME-Version: 1.0
Received: by 10.101.160.6 with SMTP id m6mr22710377ano.104.1262417756019; Fri, 
	01 Jan 2010 23:35:56 -0800 (PST)
In-Reply-To: <20100101114244.GE3692@thorin>
References: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>
	<20091112103856.GA27359@thorin>
	<e763acc10911130008u42bf8c08wb39a5967af34e4ee@mail.gmail.com>
	<4AFD48DA.2050903@gmail.com>
	<e763acc10911130734vdf74ce3l2f604ce35e8b842a@mail.gmail.com>
	<ca0f59980911131012i139fd72bs11fc15a6fc261683@mail.gmail.com>
	<ea1996ba0912282024k3cf3764l1c0f67a7dcc1441c@mail.gmail.com>
	<20100101114244.GE3692@thorin>
Date: Sat, 2 Jan 2010 02:35:55 -0500
Message-ID: <ea1996ba1001012335j5309393cl53fe4181b61556ba@mail.gmail.com>
From: "Bruce O. Benson" <bbenson@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=00504502e9d2e7dc26047c29890c
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Roadmap for LUA support in GRUB
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 02 Jan 2010 07:36:05 -0000

--00504502e9d2e7dc26047c29890c
Content-Type: text/plain; charset=ISO-8859-1

On Fri, Jan 1, 2010 at 6:42 AM, Robert Millan <rmh@aybabtu.com> wrote:

> On Mon, Dec 28, 2009 at 11:24:08PM -0500, Bruce O. Benson wrote:
> > As soon as I see a bootloader that uses Lua as its scripting/config
> engine,
> > I'm switching to it.
>
> We have LUA support for GRUB.  It's in grub-extras.
>
>
Exactly.  I didn't say 'support'.  I said 'uses'.

-- 
Bruce O. Benson, mailto:bbenson@gmail.com | http://www.tux.org
Donating spare CPU to science: Folding@home Team Debian (#2019)

--00504502e9d2e7dc26047c29890c
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Fri, Jan 1, 2010 at 6:42 AM, Robert M=
illan <span dir=3D"ltr">&lt;<a href=3D"mailto:rmh@aybabtu.com">rmh@aybabtu.=
com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bor=
der-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-=
left: 1ex;">
<div class=3D"im">On Mon, Dec 28, 2009 at 11:24:08PM -0500, Bruce O. Benson=
 wrote:<br>
&gt; As soon as I see a bootloader that uses Lua as its scripting/config en=
gine,<br>
&gt; I&#39;m switching to it.<br>
<br>
</div>We have LUA support for GRUB. =A0It&#39;s in grub-extras.<br>
<br></blockquote></div><br clear=3D"all">Exactly.=A0 I didn&#39;t say &#39;=
support&#39;.=A0 I said &#39;uses&#39;.<br><br>-- <br>Bruce O. Benson, mail=
to:<a href=3D"mailto:bbenson@gmail.com">bbenson@gmail.com</a> | <a href=3D"=
http://www.tux.org">http://www.tux.org</a><br>
Donating spare CPU to science: Folding@home Team Debian (#2019)<br><br>

--00504502e9d2e7dc26047c29890c--


