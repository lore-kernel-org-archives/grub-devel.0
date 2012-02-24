Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S14JW-0006DC-V8
	for mharc-grub-devel@gnu.org; Fri, 24 Feb 2012 18:12:34 -0500
Received: from eggs.gnu.org ([208.118.235.92]:37915)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S14JT-00067x-A3
	for grub-devel@gnu.org; Fri, 24 Feb 2012 18:12:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S14JR-00064E-MH
	for grub-devel@gnu.org; Fri, 24 Feb 2012 18:12:30 -0500
Received: from nm23.bullet.mail.sp2.yahoo.com ([98.139.91.93]:39800)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <towheedm@yahoo.com>) id 1S14JR-00063u-By
	for grub-devel@gnu.org; Fri, 24 Feb 2012 18:12:29 -0500
Received: from [98.139.91.69] by nm23.bullet.mail.sp2.yahoo.com with NNFMP;
	24 Feb 2012 23:12:28 -0000
Received: from [72.30.22.202] by tm9.bullet.mail.sp2.yahoo.com with NNFMP;
	24 Feb 2012 23:12:28 -0000
Received: from [127.0.0.1] by omp1064.mail.sp2.yahoo.com with NNFMP;
	24 Feb 2012 23:12:28 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 492928.21906.bm@omp1064.mail.sp2.yahoo.com
Received: (qmail 24472 invoked by uid 60001); 24 Feb 2012 23:12:28 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1330125148; bh=JkErCPNkvFEJGS8H1CUniEStk1hA/DgW7VFvj2yNpng=;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=UhCs9wkNhse9Zl6t/PVY2t22YIXRVH9ox6n6b4ojWEy/yiPMPNKclj0M7MEvYQ1iVQJXPQkNejMrZcaVQ5ewrudZ9vrE5lgjVPwbs01G7TJIoV17MggnrcgdeEU8ZzmnaAhZB2pC1HpttyLgt/AV2aIpha5RKOKko2tS8LO6rnU=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Message-ID:Date:From:Reply-To:Subject:To:In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	b=qrVBjKV6BkLlXGttQXJmzbmxKr+JJ1U8C20a0ZPelnKAqAsGC1mm9UH5D7Ayd+Uat5+QXt1PElc4UwqjjhNBm1HtU/cgj4/h9K6p/BhbOeHAqjD2aBy/QOPvuiEvFdAAxIiIjovydsI8+3w8w9MhV/Cok7yvYv07qfXG6bSYHkY=;
X-YMail-OSG: pGcSy8oVM1mDnSDBTAne2GyxzNWDPt1ETutJVM6Dzyv3WiP
	EPBLqhgoZDdD_9lQsSx_KUzhU5JbTcK4EGzzbSyZbK2T_EbgDAFcLzCj5FET
	GOouLws931YTnb2zwkN45VwsvKGf3WNKmaUIZNPZB6uFBx5z_O.xujZmBE7r
	HtvVVachjhfRknWSZF9bEoUOUq9md9uLBLK5GUu7LZD9dQG9RJn4K9KGiKYE
	op4LK0Xtj_.qM_b1mCENJjzz4DXCG15f3RX8eEwNiATW6yEldX4VVFSTHyin
	64f8HcshEa0nWL8I9HbUhgFHbiORZ8u6.EIaczfezmUrvTCG1rALnbUAXfW5
	pHTVbRufirUWpakDIpC1k5wkRNP3g..W2Yrrvz.VwMM5NdT_wYvR5Uhh5cK.
	Mb5jsJahllENHvxlbLHGVQ4gfrinuyMJqgtk_5VjMXC6w14YpLT63ZuLSFNS sOC_3
Received: from [190.213.201.176] by web113501.mail.gq1.yahoo.com via HTTP;
	Fri, 24 Feb 2012 15:12:28 PST
X-Mailer: YahooMailWebService/0.8.116.338427
References: <1330050577.28785.YahooMailNeo@web113511.mail.gq1.yahoo.com>
	<4F47F8AE.4090700@gmail.com>
Message-ID: <1330125148.22124.YahooMailNeo@web113501.mail.gq1.yahoo.com>
Date: Fri, 24 Feb 2012 15:12:28 -0800 (PST)
From: Towheed Mohammed <towheedm@yahoo.com>
Subject: Re: Search for images within sub-directories of the theme's directory.
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4F47F8AE.4090700@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.139.91.93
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
X-List-Received-Date: Fri, 24 Feb 2012 23:12:32 -0000

Then it should not be searched for in the theme file as a component's prope=
rty:=0A=0AFrom gui_image.c=0A210  if (grub_strcmp (name, "theme_dir") =3D=
=3D 0)=0A211 =09=09    {=0A=0AOther components uses theme_dir but do not lo=
ok for it as one of their properties.=0A=0AFor others like myself, who peru=
ses the source files looking for changed components/properties/properties' =
default values etc , it would not lead us into thinking that properties etc=
 have been changed.=0A=0AThanks=0A=0ATowheed Mohammed=0A=0A----- Original M=
essage -----=0AFrom: Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gm=
ail.com>=0ATo: The development of GNU GRUB <grub-devel@gnu.org>=0ACc: =0ASe=
nt: Friday, February 24, 2012 4:53 PM=0ASubject: Re: Search for images with=
in sub-directories of the theme's directory.=0A=0AOn 24.02.2012 03:29, Towh=
eed Mohammed wrote:=0A> The following components:=0A> 1. image=0A> 2. progr=
ess_bar, and=0A>=0A> 3. circular_progress=0A>=0A> have the 'theme_dir' prop=
erty.=C2=A0 A theme designer can use this property to place image files wit=
hin sub-directories of the theme's directory.=C2=A0 However, 00_header sear=
ches for images only in the theme's directory:=0Atheme_dir isn't intended t=
o be set in theme file. It's internal.=0A=0A=0A-- =0ARegards=0AVladimir '=
=CF=86-coder/phcoder' Serbinenko=0A=0A=0A__________________________________=
_____________=0AGrub-devel mailing list=0AGrub-devel@gnu.org=0Ahttps://list=
s.gnu.org/mailman/listinfo/grub-devel=0A

