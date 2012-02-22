Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S030A-0001L0-Nb
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2012 22:36:22 -0500
Received: from eggs.gnu.org ([140.186.70.92]:60473)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S0308-0001Ku-5T
	for grub-devel@gnu.org; Tue, 21 Feb 2012 22:36:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S0306-00036d-Or
	for grub-devel@gnu.org; Tue, 21 Feb 2012 22:36:20 -0500
Received: from nm9-vm0.bullet.mail.sp2.yahoo.com ([98.139.91.196]:25681)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S0306-00036X-BS
	for grub-devel@gnu.org; Tue, 21 Feb 2012 22:36:18 -0500
Received: from [98.139.91.62] by nm9.bullet.mail.sp2.yahoo.com with NNFMP;
	22 Feb 2012 03:36:17 -0000
Received: from [98.139.91.57] by tm2.bullet.mail.sp2.yahoo.com with NNFMP;
	22 Feb 2012 03:36:17 -0000
Received: from [127.0.0.1] by omp1057.mail.sp2.yahoo.com with NNFMP;
	22 Feb 2012 03:36:17 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 173399.24372.bm@omp1057.mail.sp2.yahoo.com
Received: (qmail 86105 invoked by uid 60001); 22 Feb 2012 03:36:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1329881776; bh=X0C9bstEEC8f4FTuyt1TqcjWay2HUTlQZN7k1fI+NbQ=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=N74icHRVyqz+t48W3aZQZMahqA09ny7CP92IuQW4AQrxOUQn+nhChOLr42pkdE8yIo+nRhcdJtTk2yqhhsv9QpXlwkX4skYY+lA7gH5N0/mFcQkFCrhxCpqQRSd8xqtp99YWFcmwcED0x2ql2vpt6pwUiPDgiJSTkSis2eye4Ps=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=kS1hUeIxyyLzRokilEUhAuv+vDQ5KV3pJnGjxnpZSKdRM/YIVpvbOvCbLgwCMW1Q4ZGIHii7MHSRKn1fkCm7v6LJk0rn4GnJWAF77XOcx6rG5liHsn2O1b/3cLha32lXesN1j3ZlFejQ5/YR1sXiV44SylLi9KsWad86ZkqbZSo=;
X-YMail-OSG: h_FiWGkVM1nbg92kLhDbnzSPyF2O.uKR5lxQ1XcJXQ02SXT
	tdJn8vLudFmfMhWgKVyQZNZejt9FjM6wBXumDIN_fIDo1r3qFC5dTg0aVG9n
	oggFeflUwuRyqpwtdxFxNu14EBRcjIuVRvj3GiQJsqZ6MrvS3ZMaZLyE9caq
	LgBjw3Ed3nq6478Xg2HIukelCqM5V6VYyADupUpnY9tZ5AYujUyj4IZz6qo.
	nqF4Svjk.0HRzyEeGx_KDoFAB1PpgtwEmgyRD6MUiOSuS1yp3Z60CWvtmQLm
	wNuAlRSUjZhfdoY8drptFzjeBopN6.Bc6Z9DBliO3zR8gk5C5Wni1dYMYpBX
	meTkSLLz1TcvrL5vNScK0Y.Ojwz4MY0J1BBHgYbdrtVBq6cwODle08d.zTq7
	mvXnZzFelpPNSJYshnu0wih_pCkltcRhpb3j88yaktjnnEEqAh7G85BnecaW EJBgE
Received: from [190.213.201.176] by web113509.mail.gq1.yahoo.com via HTTP;
	Tue, 21 Feb 2012 19:36:16 PST
X-Mailer: YahooMailWebService/0.8.116.338427
References: <1329877070.93805.YahooMailNeo@web113507.mail.gq1.yahoo.com>
	<4F445FBD.3020109@gmail.com>
Message-ID: <1329881776.85441.YahooMailNeo@web113509.mail.gq1.yahoo.com>
Date: Tue, 21 Feb 2012 19:36:16 -0800 (PST)
From: Towheed Mohammed <towheedm@yahoo.com>
Subject: Re: grub-mkfont generate errors when converting truetype fonts
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4F445FBD.3020109@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.196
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
X-List-Received-Date: Wed, 22 Feb 2012 03:36:21 -0000

But as you can see from the verbose output, because of these warnings, it p=
roduces only 95 glyphs as opposed to the expected 128.  As for the quality,=
 it is much lower than the fonts produced by earlier versions.=0A=0A----- O=
riginal Message -----=0AFrom: Vladimir '=CF=86-coder/phcoder' Serbinenko <p=
hcoder@gmail.com>=0ATo: grub-devel@gnu.org=0ACc: =0ASent: Tuesday, February=
 21, 2012 11:23 PM=0ASubject: Re: grub-mkfont generate errors when converti=
ng truetype fonts=0A=0AOn 22.02.2012 03:17, Towheed Mohammed wrote:=0A> Whe=
never you grub-mkfont is used to convert truetype fonts to PFF2 fonts, it g=
enerates several errors.=C2=A0 For example:=0A> grub-mkfont -v -s 12 -r 0x0=
-0x7F -o ~/Documents/dejavu-sans-12.pf2 /usr/share/fonts/truetype/ttf-dejav=
u/DejaVuSans.ttf=0A> gives the following error:=0AIt's not errors. Just war=
nings that the resulting pf2 will be of lesser quality than source TTF=0A> =
This is a long-standing issue with grub-mkfont that started somewhere in th=
e later releases of 1.98.=C2=A0 This never occurred in earlier releaes of 1=
.98.=0AThe earlier versions just ignored the features altogether. Newer rep=
ort them but it's *warnings*, not errors.=0A=0A=0A-- Regards=0AVladimir '=
=CF=86-coder/phcoder' Serbinenko=0A=0A=0A__________________________________=
_____________=0AGrub-devel mailing list=0AGrub-devel@gnu.org=0Ahttps://list=
s.gnu.org/mailman/listinfo/grub-devel=0A

