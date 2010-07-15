Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OZQXz-000599-It
	for mharc-grub-devel@gnu.org; Thu, 15 Jul 2010 11:40:27 -0400
Received: from [140.186.70.92] (port=49960 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OZQXr-0004zl-I7
	for grub-devel@gnu.org; Thu, 15 Jul 2010 11:40:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jason_michael_butler@yahoo.com>) id 1OZQXl-0007QJ-Bh
	for grub-devel@gnu.org; Thu, 15 Jul 2010 11:40:19 -0400
Received: from web57412.mail.re1.yahoo.com ([66.196.100.64]:39136)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <jason_michael_butler@yahoo.com>) id 1OZQXl-0007Q4-8C
	for grub-devel@gnu.org; Thu, 15 Jul 2010 11:40:13 -0400
Received: (qmail 413 invoked by uid 60001); 15 Jul 2010 15:40:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1279208410; bh=/dN8UdiYHNS7RZ3z/g4JM0OC+hyIiIdt+65tIbcciYQ=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=pOWsF527mNoG/bP7jTjbgVjyW7Ge3PGK5rcxiZuNgwNIWN0gGaaeYf+dbZOEmsGExVZSuhG9xWEYSe5exf12JufYWcLUbW/pJfNJ+unwFaxOAGcwsBOf1v5ZNWkbhU4ENF/9J5kkYdC0b0wj3sYbG/pMoOmrY0zyFKEBUMn+prQ=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=ySGWkeCgKj1yLK3yBvdwu1dAzhPo0iu/F0ZUdK6vUpnK7Sm/LzjfPq4XfOFUxq3jvoc2gZ+QPmmxHf/dvVcZz4Wz+0KKMZczJrY/nsImLTcwVmJ2kmUFOFHap5HGyHs3IC8Y/LaCLxfVr5QfyshQ3WaYRrhJGA2xpf8aGp68tGw=;
Message-ID: <121330.230.qm@web57412.mail.re1.yahoo.com>
X-YMail-OSG: JcXFK0EVM1lARRtYLH9iFOSkCYN1s84Ny6SSfLTWItPFQ9_
	hp3KHYf5ahyVeo4JDC6P8vdv5b0EMjxnaEFfVUPaCrjLy5gZKRmwXgXjvB3K
	_m5BzCb6pTQxx0B_UyPcRsnA4X1x93pUAGunzDOf1ouRgdKjZRG7ddpEA3L7
	TQv3aRJ2dVDb9mwIxTDe2qwf_S46BRcHpZ5u9cDS37LvMMmhkMzZYJz.vdpk
	ebz96.ZAZIbaI0CLQtfposMgn.TCwrN.3lEpXQ7YtEtuco1X8.47msjIhTIZ
	XTHNWbqZgeX_gxfL6w0eOEiG.3.Xv0zXzjjK8jg--
Received: from [99.241.128.254] by web57412.mail.re1.yahoo.com via HTTP;
	Thu, 15 Jul 2010 08:40:09 PDT
X-Mailer: YahooMailClassic/11.2.4 YahooMailWebService/0.8.104.276605
Date: Thu, 15 Jul 2010 08:40:09 -0700 (PDT)
From: Jason Butler <jason_michael_butler@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4C3DAE21.3040208@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
Subject: Re: [Patch] configure --help message for grub-emu
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 15 Jul 2010 15:40:25 -0000

What if it said "select the host platform [guessed]. To build grub-emu use =
the option --with-platform=3Demu"=0A=0AIt would just be a little long.=0A=
=0A--- On Wed, 7/14/10, Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder=
@gmail.com> wrote:=0A=0A> From: Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com>=0A> Subject: Re: [Patch] configure --help message for g=
rub-emu=0A> To: grub-devel@gnu.org=0A> Received: Wednesday, July 14, 2010, =
12:31 PM=0A> On 07/14/2010 05:23 AM, Jason Butler=0A> wrote:=0A> > Here is =
a patch to have configure --help print the=0A> build instructions for grub-=
emu=0A> >=0A> >=C2=A0=C2=A0=C2=A0=0A> I'm fine with the principle. However =
in your patch the=0A> syntax of help=0A> message seems unclear for me. Is i=
t 2 sentences? If it's=0A> the same=0A> sentence as the punctuation suggest=
s then it sounds like=0A> "select the host platform for grub-emu"=0A> I rec=
ommend asking someone with English native language to=0A> fix this.=0A> =0A=
> > --- On Tue, 7/13/10, Colin Watson <cjwatson@ubuntu.com>=0A> wrote:=0A> =
>=0A> >=C2=A0=C2=A0=C2=A0=0A> >> From: Colin Watson <cjwatson@ubuntu.com>=
=0A> >> Subject: Re: configure --help message for=0A> grub-emu=0A> >> To: "=
The development of GNU GRUB" <grub-devel@gnu.org>=0A> >> Received: Tuesday,=
 July 13, 2010, 2:15 AM=0A> >> On Mon, Jul 12, 2010 at 06:59:10PM=0A> >> -0=
700, Jason Butler wrote:=0A> >>=C2=A0 =C2=A0=C2=A0=C2=A0=0A> >>> I want to =
alter the configure script so the=0A> --help=0A> >>>=C2=A0 =C2=A0 =C2=A0=C2=
=A0=C2=A0=0A> >> prints the=0A> >>=C2=A0 =C2=A0=C2=A0=C2=A0=0A> >>> instruc=
tions for building grub-emu. I saw it=0A> was asked=0A> >>>=C2=A0 =C2=A0 =
=C2=A0=C2=A0=C2=A0=0A> >> a couple times=0A> >>=C2=A0 =C2=A0=C2=A0=C2=A0=0A=
> >>> in #grub where to get it. I think this means=0A> altering=0A> >>>=C2=
=A0 =C2=A0 =C2=A0=C2=A0=C2=A0=0A> >> the configure.ac=0A> >>=C2=A0 =C2=A0=
=C2=A0=C2=A0=0A> >>> file but some open source projects generate=0A> >>>=C2=
=A0 =C2=A0 =C2=A0=C2=A0=C2=A0=0A> >> configure.ac from a=0A> >>=C2=A0 =C2=
=A0=C2=A0=C2=A0=0A> >>> script.=0A> >>>=C2=A0 =C2=A0 =C2=A0=C2=A0=C2=A0=0A>=
 >> This is rare; configure.ac is normally a source=0A> file.=0A> >>=0A> >>=
=C2=A0 =C2=A0=C2=A0=C2=A0=0A> >>> Is configure.ac the correct file to alter=
?=0A> >>>=C2=A0 =C2=A0 =C2=A0=C2=A0=C2=A0=0A> >> Yes.=0A> >>=0A> >> -- =0A>=
 >> Colin Watson=C2=A0 =C2=A0 =C2=A0 =C2=A0=0A> =C2=A0=C2=A0=C2=A0=0A> >>=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=0A> =C2=A0 =0A> >>=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [cjwatson@ubuntu.com]=0A> >>=0A> >> ____=
___________________________________________=0A> >> Grub-devel mailing list=
=0A> >> Grub-devel@gnu.org=0A> >> http://lists.gnu.org/mailman/listinfo/gru=
b-devel=0A> >>=0A> >>=C2=A0 =C2=A0=C2=A0=C2=A0=0A> >=C2=A0=C2=A0=C2=A0=0A> =
>=0A> >=0A> > _______________________________________________=0A> > Grub-de=
vel mailing list=0A> > Grub-devel@gnu.org=0A> > http://lists.gnu.org/mailma=
n/listinfo/grub-devel=0A> >=C2=A0=C2=A0=C2=A0=0A> =0A> =0A> -- =0A> Regards=
=0A> Vladimir '=CF=86-coder/phcoder' Serbinenko=0A> =0A> =0A> =0A> -----Inl=
ine Attachment Follows-----=0A> =0A> ______________________________________=
_________=0A> Grub-devel mailing list=0A> Grub-devel@gnu.org=0A> http://lis=
ts.gnu.org/mailman/listinfo/grub-devel=0A> =0A=0A

