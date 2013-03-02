Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UBg87-00007M-HH
	for mharc-grub-devel@gnu.org; Sat, 02 Mar 2013 01:41:11 -0500
Received: from eggs.gnu.org ([208.118.235.92]:33720)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UBg84-000069-Ns
	for grub-devel@gnu.org; Sat, 02 Mar 2013 01:41:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UBg83-0006rV-Jm
	for grub-devel@gnu.org; Sat, 02 Mar 2013 01:41:08 -0500
Received: from [50.115.112.57] (port=12791 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1UBg83-0006rA-6O
	for grub-devel@gnu.org; Sat, 02 Mar 2013 01:41:07 -0500
Received: from c-24-9-205-42.hsd1.co.comcast.net ([24.9.205.42]:49369
	helo=mingisapsycho.hsd1.co.comcast.net)
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80) (envelope-from <lists@colorremedies.com>)
	id 1UBg80-003kI4-AO
	for grub-devel@gnu.org; Fri, 01 Mar 2013 23:41:04 -0700
From: Chris Murphy <lists@colorremedies.com>
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_54F67A03-AC01-4836-AF57-DE525539374B"
Message-Id: <4ECA22CA-4356-4352-81DC-DDD59B8FA635@colorremedies.com>
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: Console Resolution with GRUB2
Date: Fri, 1 Mar 2013 23:41:03 -0700
References: <BLU002-W38C02C7D622E3B031DD59CFDF80@phx.gbl>
	<CADO5Rbi-zbcqSPzJG=hThG+vZWtp4mA_6QZzZe8DtmJ=_SUeSg@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CADO5Rbi-zbcqSPzJG=hThG+vZWtp4mA_6QZzZe8DtmJ=_SUeSg@mail.gmail.com>
X-Mailer: Apple Mail (2.1499)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Sat, 02 Mar 2013 06:41:09 -0000


--Apple-Mail=_54F67A03-AC01-4836-AF57-DE525539374B
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii


On Mar 1, 2013, at 11:20 PM, "D.J.J. Ring, Jr." <n1ea@arrl.net> wrote:

> We need grub to set console resolution, show the grub menu in that =
resolution, keep that resolution while the computer boots up, then when =
I type startx I have high resolution in X gui.
>=20
GRUB is responsible only for GRUB. As soon as the kernel and initramfs =
are loaded and executed, the console resolution is up to that =
distribution's behavior (init for most, and systemd for others including =
Fedora, not sure about Debian). Once those are running, GRUB is totally =
dropped and has no say in the matter and as far as I know it never has.

There is a limited time inheritance of GRUB's setting, but the OS itself =
can override this early on in the boot process. I see that turning text =
only boot with at least Fedora, CentOS, and SUSE, so I'm guessing that =
what you attribute to GRUB2 is actually a concomitant change in behavior =
of your distribution's init process.

Chris Murphy=

--Apple-Mail=_54F67A03-AC01-4836-AF57-DE525539374B
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=us-ascii

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dus-ascii"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: after-white-space; =
"><br><div><div>On Mar 1, 2013, at 11:20 PM, "D.J.J. Ring, Jr." &lt;<a =
href=3D"mailto:n1ea@arrl.net">n1ea@arrl.net</a>&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><blockquote type=3D"cite"><p>We need =
grub to set console resolution, show the grub menu in that resolution, =
keep that resolution while the computer boots up, then when I type =
startx I have high resolution in X gui.</p></blockquote><div>GRUB is =
responsible only for GRUB. As soon as the kernel and initramfs are =
loaded and executed, the console resolution is up to that distribution's =
behavior (init for most, and systemd for others including Fedora, not =
sure about Debian). Once those are running, GRUB is totally dropped and =
has no say in the matter and as far as I know it never =
has.</div><div><br></div><div>There is a limited time inheritance of =
GRUB's setting, but the OS itself can override this early on in the boot =
process. I see that turning text only boot with at least Fedora, CentOS, =
and SUSE, so I'm guessing that what you attribute to GRUB2 is actually a =
concomitant change in behavior of your distribution's init =
process.</div><div><br></div></div>Chris Murphy</body></html>=

--Apple-Mail=_54F67A03-AC01-4836-AF57-DE525539374B--

