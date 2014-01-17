Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W41Sn-0000vC-Lb
	for mharc-grub-devel@gnu.org; Thu, 16 Jan 2014 23:55:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60667)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W41Sf-0000us-Nb
	for grub-devel@gnu.org; Thu, 16 Jan 2014 23:55:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W41SZ-0007I6-Hj
	for grub-devel@gnu.org; Thu, 16 Jan 2014 23:55:17 -0500
Received: from [50.115.112.57] (port=53364 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1W41SZ-0007Hd-80
	for grub-devel@gnu.org; Thu, 16 Jan 2014 23:55:11 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:64713
	helo=[192.168.1.145])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1W41SW-001nyY-Nb
	for grub-devel@gnu.org; Thu, 16 Jan 2014 21:55:09 -0700
From: Chris Murphy <lists@colorremedies.com>
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_5F64DF9B-49DA-4ECA-91B9-EB5309EE3F51"
Message-Id: <A7D5A891-4B6C-41D8-B06B-45BD9388F805@colorremedies.com>
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: [RFC] Allow separate boot block and core.img location?
Date: Thu, 16 Jan 2014 21:55:07 -0700
References: <20140117021347.232860@gmx.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20140117021347.232860@gmx.com>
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
X-List-Received-Date: Fri, 17 Jan 2014 04:55:24 -0000


--Apple-Mail=_5F64DF9B-49DA-4ECA-91B9-EB5309EE3F51
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii


On Jan 16, 2014, at 7:13 PM, joe faith <dzrdmwjx@gmx.com> wrote:

> =20
>>=20
>> ----- Original Message -----
>> From: Chris Murphy
>> Sent: 01/16/14 04:04 PM
>> To: The development of GNU GRUB
>> Subject: Re: [RFC] Allow separate boot block and core.img location?
>> =20
>> Is there a good reason why we don't have a separate partition for =
core.img? It doesn't seem like it's an OK idea for anything to be using =
the unallocated MBR gap, it's essentially a free for all. So why not an =
0xEA partition of 1MB that's the MBR equivalent of the GPT BIOS Boot =
partition? I don't know if it even necessarily requires use of a primary =
partition if the boot.img code in the MBR simply points to an LBA to =
load. If that's the case core.img could be in an extended partition. And =
once GRUB is running, it doesn't care about primary or extended =
partitions anyway, right?=20
> When using TrueCrypt whole disk encryption, for example, extended =
partitions are not supported (with WinXP anyway).
> That leaves you with a maximum of 4 partitions - often not enough to =
spare one for grub (especially in multi-boot setups).

I must be having a problem counting:

1. GRUB
2. unencrypted "boot" for Windows/Truecrypt
3. Truecrypt encrypted "primary" for Windows
4. extended


Chris Murphy=

--Apple-Mail=_5F64DF9B-49DA-4ECA-91B9-EB5309EE3F51
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=us-ascii

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dus-ascii"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: after-white-space; =
"><br><div><div>On Jan 16, 2014, at 7:13 PM, joe faith &lt;<a =
href=3D"mailto:dzrdmwjx@gmx.com">dzrdmwjx@gmx.com</a>&gt; =
wrote:</div><br class=3D"Apple-interchange-newline"><blockquote =
type=3D"cite"><span style=3D"font-family:Verdana"><span =
style=3D"font-size:12px">&nbsp;<blockquote style=3D"border-left: 1px =
solid #CCC; padding-left: 5px; margin-left: 5px; margin-bottom: 0px; =
margin-top: 0px; margin-right: 0px;" type=3D"cite"><div style=3D"margin: =
0px; padding: 0px; "><span style=3D"font-family:Verdana"><span =
style=3D"font-size:12px">----- Original Message =
-----</span></span></div><div style=3D"margin: 0px; padding: 0px; =
"><span style=3D"font-family:Verdana"><span style=3D"font-size:12px">From:=
 Chris Murphy</span></span></div><div style=3D"margin: 0px; padding: =
0px; "><span style=3D"font-family:Verdana"><span =
style=3D"font-size:12px">Sent: 01/16/14 04:04 PM</span></span></div><div =
style=3D"margin: 0px; padding: 0px; "><span =
style=3D"font-family:Verdana"><span style=3D"font-size:12px">To: The =
development of GNU GRUB</span></span></div><div style=3D"margin: 0px; =
padding: 0px; "><span style=3D"font-family:Verdana"><span =
style=3D"font-size:12px">Subject: Re: [RFC] Allow separate boot block =
and core.img location?</span></span></div>&nbsp;<div><pre =
style=3D"white-space: pre-wrap; word-wrap: break-word; =
font-size:11;pre">Is there a good reason why we don't have a separate =
partition for core.img? It doesn't seem like it's an OK idea for =
anything to be using the unallocated MBR gap, it's essentially a free =
for all. So why not an 0xEA partition of 1MB that's the MBR equivalent =
of the GPT BIOS Boot partition? I don't know if it even necessarily =
requires use of a primary partition if the boot.img code in the MBR =
simply points to an LBA to load. If that's the case core.img could be in =
an extended partition. And once GRUB is running, it doesn't care about =
primary or extended partitions anyway, right?=20
</pre></div></blockquote>When using TrueCrypt whole disk encryption, for =
example, extended partitions are not supported (with WinXP =
anyway).<br>That leaves you with a maximum of 4 partitions - often not =
enough to spare one for grub (especially in multi-boot =
setups).</span></span></blockquote><br></div><div>I must be having a =
problem counting:</div><div><br></div><div>1. GRUB</div><div>2. =
unencrypted "boot" for Windows/Truecrypt</div><div>3. Truecrypt =
encrypted "primary" for Windows</div><div>4. =
extended</div><div><br></div><div><br></div><div>Chris =
Murphy</div></body></html>=

--Apple-Mail=_5F64DF9B-49DA-4ECA-91B9-EB5309EE3F51--

