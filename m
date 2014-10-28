Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XjBNh-0006Sl-Ry
	for mharc-grub-devel@gnu.org; Tue, 28 Oct 2014 14:20:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56505)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XjBNZ-0006RG-NZ
	for grub-devel@gnu.org; Tue, 28 Oct 2014 14:20:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XjBNT-0001cw-CU
	for grub-devel@gnu.org; Tue, 28 Oct 2014 14:20:25 -0400
Received: from [50.115.112.57] (port=47309 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1XjBNT-0001cH-2I
	for grub-devel@gnu.org; Tue, 28 Oct 2014 14:20:19 -0400
Received: from c-75-70-18-61.hsd1.co.comcast.net ([75.70.18.61]:57482
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1XjBNQ-000btP-Q7
	for grub-devel@gnu.org; Tue, 28 Oct 2014 12:20:16 -0600
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_2F9256DA-4551-4232-9D31-1211B1DB575F"
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: about an grub 2.00 installation error
From: Chris Murphy <lists@colorremedies.com>
X-Priority: 1
In-Reply-To: <83BE7A8C0111FD48951B68B36BEFDFD40AA05780@SHSMSX104.ccr.corp.intel.com>
Date: Tue, 28 Oct 2014 12:20:15 -0600
Message-Id: <7D4EC477-9262-447F-A25D-CE4DE355F0F3@colorremedies.com>
References: <83BE7A8C0111FD48951B68B36BEFDFD40AA05780@SHSMSX104.ccr.corp.intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1510)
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
X-List-Received-Date: Tue, 28 Oct 2014 18:20:32 -0000


--Apple-Mail=_2F9256DA-4551-4232-9D31-1211B1DB575F
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252


On Oct 27, 2014, at 6:34 PM, "Sun, Ning" <ning.sun@intel.com> wrote:

> Hi,
> I encountered an error when installing grub 2.00 on my Linux =
system(boot from EFI BIOS), the error showed =93source_dir doesn't =
exist. Please specify --target or =96directory=94
> The error occurred after I run this command:
> #grub-install =96boot-directory=3D/boot /dev/sda

On EFI just run grub-install with no options, it finds /boot/efi/EFI and =
if necessary creates /boot/efi/EFI/grub and puts grubx64.efi there, and =
also writes an entry in NVRAM so it should get used by default instead =
of gummiboot.

Chris Murphy=

--Apple-Mail=_2F9256DA-4551-4232-9D31-1211B1DB575F
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=windows-1252

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dwindows-1252"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: after-white-space; =
"><br><div><div>On Oct 27, 2014, at 6:34 PM, "Sun, Ning" &lt;<a =
href=3D"mailto:ning.sun@intel.com">ning.sun@intel.com</a>&gt; =
wrote:</div><br class=3D"Apple-interchange-newline"><blockquote =
type=3D"cite"><div style=3D"font-family: 'Fira Sans'; font-size: medium; =
font-style: normal; font-variant: normal; font-weight: normal; =
letter-spacing: normal; line-height: normal; orphans: 2; text-align: =
-webkit-auto; text-indent: 0px; text-transform: none; white-space: =
normal; widows: 2; word-spacing: 0px; -webkit-text-size-adjust: auto; =
-webkit-text-stroke-width: 0px; "><font face=3D"Calibri" size=3D"2"><span =
style=3D"font-size: 10.5pt; "><div>Hi,</div><div>I encountered an error =
when installing grub 2.00 on my Linux system(boot from EFI BIOS), the =
error showed =93source_dir doesn't exist. Please specify --target or =
=96directory=94</div><div>The error occurred after I run this =
command:</div><div><b>#grub-install<span =
class=3D"Apple-converted-space">&nbsp;</span></b><b>=96boot-directory=3D/b=
oot /dev/sda</b></div></span></font></div></blockquote><br></div><div>On =
EFI just run grub-install with no options, it finds /boot/efi/EFI and if =
necessary creates /boot/efi/EFI/grub and puts grubx64.efi there, and =
also writes an entry in NVRAM so it should get used by default instead =
of gummiboot.</div><div><br></div><div>Chris Murphy</div></body></html>=

--Apple-Mail=_2F9256DA-4551-4232-9D31-1211B1DB575F--

