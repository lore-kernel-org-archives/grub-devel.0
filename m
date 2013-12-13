Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VrTkR-0002Yp-4W
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2013 09:29:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36433)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VrTkK-0002Wy-J4
	for grub-devel@gnu.org; Fri, 13 Dec 2013 09:29:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VrTkJ-0006ym-3W
	for grub-devel@gnu.org; Fri, 13 Dec 2013 09:29:40 -0500
Received: from mail-wg0-x235.google.com ([2a00:1450:400c:c00::235]:40969)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VrTkI-0006yf-QK
	for grub-devel@gnu.org; Fri, 13 Dec 2013 09:29:39 -0500
Received: by mail-wg0-f53.google.com with SMTP id k14so1972631wgh.32
	for <grub-devel@gnu.org>; Fri, 13 Dec 2013 06:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=WnxcO4oqzfmifsENoyetKXglhzPjAEBgJ8Zz+GkpORI=;
	b=b50SpqwPqJxY3+gY5LQT0NsFdaZRZTGf9cYkXJOSz1lYarySCukaPif1EbaoER5G7F
	eO+OP8yfeQ0ZNs0GcPEZkXV/hMkukXnA0oykhiEQtVcgbuEjvCalcwSVOj3XZY9ayrlx
	QNH71hFaehNdRYnSK0E2kPd6WRrnj35aawCO8S0mYlLDQvcx+mFEoTI99olV6BzE8jDh
	kNo3k783LFpZpdVNEytzkw5EJLDTBVIeFliO/xhz1SIAI+gqXwRhghFLPb4jGaqFZb08
	YV75JQrNIVTcbVIIIvw/enWBzQ7Jsd+pnMaZIorIxHfAN/W3O2SKPNbC9GpzVYQHshkz
	0uhQ==
MIME-Version: 1.0
X-Received: by 10.194.104.66 with SMTP id gc2mr2485192wjb.75.1386944977980;
	Fri, 13 Dec 2013 06:29:37 -0800 (PST)
Received: by 10.180.84.38 with HTTP; Fri, 13 Dec 2013 06:29:37 -0800 (PST)
Received: by 10.180.84.38 with HTTP; Fri, 13 Dec 2013 06:29:37 -0800 (PST)
In-Reply-To: <67BFA875989E5748A862DFF55409F2A21B141344@IRSMSX104.ger.corp.intel.com>
References: <67BFA875989E5748A862DFF55409F2A21B141344@IRSMSX104.ger.corp.intel.com>
Date: Fri, 13 Dec 2013 15:29:37 +0100
Message-ID: <CAEaD8JMrZDyo3QMMfW7qTH5UygowCH8vFVh+0-X-zNC6x0+cxw@mail.gmail.com>
Subject: Re: GRUB configure option --with-platform=coreboot
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0102ef84bc547804ed6b4a95
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::235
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
X-List-Received-Date: Fri, 13 Dec 2013 14:29:45 -0000

--089e0102ef84bc547804ed6b4a95
Content-Type: text/plain; charset=ISO-8859-1

Short answer: libfreetype-dev. I'll make message a little bit more
informative
On Dec 13, 2013 3:17 PM, "Stojsavljevic, Zoran" <
zoran.stojsavljevic@intel.com> wrote:

> Hello,
>
> So far, I was able to manage to understand how to configure and
> update/upgrade GRUB in various scenarios.
>
> Today, I again did git clone grub development master tree (snapshot), and
> tried to configure for platform coreboot, instead configuring for i386-pc.
>
> After performing ./autogen.sh I executed:
> ./configure --with-platform=coreboot --prefix=/usr/local --sysconfdir=/etc
>
> The following error poped up: configure: error: qemu, powerpc-ieee1275,
> coreboot and loongson ports needs build-time grub-mkfont
>
> I went to investigate a bit, and found that script configure.ac expects
> to have ready/available tool/script called: grub-mkfont.
>
> In fact, I do not have this one in my /usr (as for example
> /usr/local/sbin/grub-mkconfig):
> [zoran@localhost usr]$ pwd
> /usr
> [zoran@localhost usr]$ find . -name grub-mkconfig
> find: `./libexec/initscripts/legacy-actions/auditd': Permission denied
> find: `./lib/firewalld': Permission denied
> ./local/sbin/grub-mkconfig
> find: `./share/polkit-1/rules.d': Permission denied
> [zoran@localhost usr]$ find . -name grub-mkfont
> find: `./libexec/initscripts/legacy-actions/auditd': Permission denied
> find: `./lib/firewalld': Permission denied
> find: `./share/polkit-1/rules.d': Permission denied
> [zoran@localhost usr]$
>
> Question: how to fix this error? How to obtain script called grub-mkfont?
> Is there any known workaround for this?
>
> YES, it is good to have SeaBIOS as Coreboot payload, since using FSP +
> Coreboot + SeaBIOS I can boot both Win7/Win8.x as well as Linux via GRUB,
> but I wanted also to try GRUB as payload to Coreboot!
>
> Thank you,
> Zoran
>
> Intel GmbH
> Dornacher Strasse 1
> 85622 Feldkirchen/Muenchen, Deutschland
> Sitz der Gesellschaft: Feldkirchen bei Muenchen
> Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lusk
> Registergericht: Muenchen HRB 47456
> Ust.-IdNr./VAT Registration No.: DE129385895
> Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e0102ef84bc547804ed6b4a95
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>Short answer: libfreetype-dev. I&#39;ll make message a little bit more i=
nformative</p>
<div class=3D"gmail_quote">On Dec 13, 2013 3:17 PM, &quot;Stojsavljevic, Zo=
ran&quot; &lt;<a href=3D"mailto:zoran.stojsavljevic@intel.com">zoran.stojsa=
vljevic@intel.com</a>&gt; wrote:<br type=3D"attribution"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
Hello,<br>
<br>
So far, I was able to manage to understand how to configure and update/upgr=
ade GRUB in various scenarios.<br>
<br>
Today, I again did git clone grub development master tree (snapshot), and t=
ried to configure for platform coreboot, instead configuring for i386-pc.<b=
r>
<br>
After performing ./autogen.sh I executed:<br>
./configure --with-platform=3Dcoreboot --prefix=3D/usr/local --sysconfdir=
=3D/etc<br>
<br>
The following error poped up: configure: error: qemu, powerpc-ieee1275, cor=
eboot and loongson ports needs build-time grub-mkfont<br>
<br>
I went to investigate a bit, and found that script <a href=3D"http://config=
ure.ac" target=3D"_blank">configure.ac</a> expects to have ready/available =
tool/script called: grub-mkfont.<br>
<br>
In fact, I do not have this one in my /usr (as for example /usr/local/sbin/=
grub-mkconfig):<br>
[zoran@localhost usr]$ pwd<br>
/usr<br>
[zoran@localhost usr]$ find . -name grub-mkconfig<br>
find: `./libexec/initscripts/legacy-actions/auditd&#39;: Permission denied<=
br>
find: `./lib/firewalld&#39;: Permission denied<br>
./local/sbin/grub-mkconfig<br>
find: `./share/polkit-1/rules.d&#39;: Permission denied<br>
[zoran@localhost usr]$ find . -name grub-mkfont<br>
find: `./libexec/initscripts/legacy-actions/auditd&#39;: Permission denied<=
br>
find: `./lib/firewalld&#39;: Permission denied<br>
find: `./share/polkit-1/rules.d&#39;: Permission denied<br>
[zoran@localhost usr]$<br>
<br>
Question: how to fix this error? How to obtain script called grub-mkfont? I=
s there any known workaround for this?<br>
<br>
YES, it is good to have SeaBIOS as Coreboot payload, since using FSP + Core=
boot + SeaBIOS I can boot both Win7/Win8.x as well as Linux via GRUB, but I=
 wanted also to try GRUB as payload to Coreboot!<br>
<br>
Thank you,<br>
Zoran<br>
<br>
Intel GmbH<br>
Dornacher Strasse 1<br>
85622 Feldkirchen/Muenchen, Deutschland<br>
Sitz der Gesellschaft: Feldkirchen bei Muenchen<br>
Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lusk<b=
r>
Registergericht: Muenchen HRB 47456<br>
Ust.-IdNr./VAT Registration No.: DE129385895<br>
Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--089e0102ef84bc547804ed6b4a95--

