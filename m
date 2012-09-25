Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGYpZ-0003ab-Kl
	for mharc-grub-devel@gnu.org; Tue, 25 Sep 2012 13:21:57 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33073)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TGYpX-0003aF-98
	for grub-devel@gnu.org; Tue, 25 Sep 2012 13:21:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TGYpW-0007Zk-5K
	for grub-devel@gnu.org; Tue, 25 Sep 2012 13:21:55 -0400
Received: from qmta01.emeryville.ca.mail.comcast.net ([76.96.30.16]:46922)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TGYpV-0007ZW-S6
	for grub-devel@gnu.org; Tue, 25 Sep 2012 13:21:54 -0400
Received: from omta05.emeryville.ca.mail.comcast.net ([76.96.30.43])
	by qmta01.emeryville.ca.mail.comcast.net with comcast
	id 3UiB1k00T0vp7WLA1VMrYE; Tue, 25 Sep 2012 17:21:51 +0000
Received: from [192.168.1.145] ([24.9.205.42])
	by omta05.emeryville.ca.mail.comcast.net with comcast
	id 3VGq1k00Q0vQSkg8RVGrdY; Tue, 25 Sep 2012 17:16:51 +0000
From: Chris Murphy <lists@colorremedies.com>
Mime-Version: 1.0 (Apple Message framework v1278)
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_4A122DCB-6318-4A9B-8C03-CEF8DB6E432A"
Subject: Re: [2.00] grub-install use on UEFI system?
Date: Tue, 25 Sep 2012 11:16:50 -0600
In-Reply-To: <CAHCtW1gR7bWUes-P-UoOtGuatff9Q5fh53PCnYEysKZWWq-7rg@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <CAHCtW1j=H5WRXSvoCgst5mtYnAcXH_Pa-HWz==T5TCjoUXeTvQ@mail.gmail.com>
	<CAO3UsUSR_5jgFQ5wd_72rcQSZkaeQDVBHpv7gYMcu4Kpax5R5Q@mail.gmail.com>
	<CAHCtW1gR7bWUes-P-UoOtGuatff9Q5fh53PCnYEysKZWWq-7rg@mail.gmail.com>
Message-Id: <2454CB9A-1CA0-4A60-95E8-10CF0A1975EB@colorremedies.com>
X-Mailer: Apple Mail (2.1278)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.30.16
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
X-List-Received-Date: Tue, 25 Sep 2012 17:21:56 -0000


--Apple-Mail=_4A122DCB-6318-4A9B-8C03-CEF8DB6E432A
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=iso-8859-1


On Sep 25, 2012, at 6:17 AM, yannubuntu@gmail.com wrote:
>=20
> With 1.99, i only had to use 'grub-install' (without any parameter, =
and not necessarily booted in EFI mode).=20
> It would be nice (for retrocompatibility) if 2.00 could do the same =
(eg it could guess the 32/64 architecture, and set --efi-directory to =
/boot/efi by default).

It's not that simple. /boot/efi is just a mount point for the EFI System =
partition. grub.efi can't free float on that partition, it won't be =
found. It needs to go in /efi/grub or /efi/fedora or /efi/suse or =
whatever, per the UEFI spec. I think for upstream grub it probably would =
be <mountpoint>/efi/grub. And then each distribution can modify so their =
grub-install will place grub.efi in the distribution specific location =
on the EFI System partition.

Chris Murphy=

--Apple-Mail=_4A122DCB-6318-4A9B-8C03-CEF8DB6E432A
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=iso-8859-1

<html><head></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: after-white-space; =
"><br><div><div>On Sep 25, 2012, at 6:17 AM, <a =
href=3D"mailto:yannubuntu@gmail.com">yannubuntu@gmail.com</a> =
wrote:</div><blockquote type=3D"cite"><div =
class=3D"gmail_quote"><div><font class=3D"Apple-style-span" =
color=3D"#000000"><br></font>With 1.99, i only had to use 'grub-install' =
(without any parameter, and not necessarily booted in EFI mode). <br>It =
would be nice (for retrocompatibility) if 2.00 could do the same (eg it =
could guess the 32/64 architecture, and set --efi-directory to /boot/efi =
by default).</div></div></blockquote><br></div><div>It's not that =
simple. /boot/efi is just a mount point for the EFI System partition. =
grub.efi can't free float on that partition, it won't be found. It needs =
to go in /efi/grub or /efi/fedora or /efi/suse or whatever, per the UEFI =
spec. I think for upstream grub it probably would be =
&lt;mountpoint&gt;/efi/grub. And then each distribution can modify so =
their grub-install will place grub.efi in the distribution specific =
location on the EFI System partition.</div><div><br></div><div>Chris =
Murphy</div></body></html>=

--Apple-Mail=_4A122DCB-6318-4A9B-8C03-CEF8DB6E432A--

