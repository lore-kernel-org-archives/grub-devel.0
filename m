Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aOPb4-0003sF-Eo
	for mharc-grub-devel@gnu.org; Wed, 27 Jan 2016 07:53:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52883)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aOPb0-0003rt-5f
	for grub-devel@gnu.org; Wed, 27 Jan 2016 07:53:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aOPav-0005tD-5O
	for grub-devel@gnu.org; Wed, 27 Jan 2016 07:53:14 -0500
Received: from sub5.mail.dreamhost.com ([208.113.200.129]:44685
	helo=homiemail-a48.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aOPau-0005su-QL
	for grub-devel@gnu.org; Wed, 27 Jan 2016 07:53:09 -0500
Received: from homiemail-a48.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a48.g.dreamhost.com (Postfix) with ESMTP id E30934F805C;
	Wed, 27 Jan 2016 04:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=shealevy.com; h=message-id
	:from:to:cc:in-reply-to:subject:date:content-type:mime-version;
	s=shealevy.com; bh=YU1V7mEiT/QZZ6X23om8De5YTfU=; b=hq0rdYWdSweE
	uCSM+tp1Eb11be4vUK/sj8YdkfwtxOyxyukPZH9pTpiqbBa31Sdev6iaS8TNs0Tn
	qkasdInRrRsw0xPkHf+M+wodFox9ZqnwTtD0Vd6dQcv/Va8702T1EU9UD6jRMhuI
	kBYRIQxCo0ve2TUDZz+4LehvA4hAiGA=
Received: from localhost (alc-nat.dreamhost.com [66.33.206.8])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: shea@shealevy.com)
	by homiemail-a48.g.dreamhost.com (Postfix) with ESMTPSA id D646E4F805B; 
	Wed, 27 Jan 2016 04:53:07 -0800 (PST)
Message-Id: <1cf383303135546a37c29c688f85327142ac55fc@atmail.dreamhost.com>
From: shea@shealevy.com
To: "The development of GNU GRUB" <grub-devel@gnu.org>
X-Mailer: Atmail 7.5.3
X-Originating-IP: 73.186.74.217
in-reply-to: <CAA91j0VAgxywMDcMt7xSe7=YLTNaigoraBtXaXm_xp9CVgZfoA@mail.gmail.com>
Subject: Re: [PATCH v2] Initial support for the android bootimg filesystem.
Date: Wed, 27 Jan 2016 04:53:07 -0800
Content-Type: multipart/alternative;
	boundary="=_24dcfc6bf5202a33cbbad75e2b4e2c1b"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 208.113.200.129
Cc: Andrei Borzenkov <arvidjaar@gmail.com>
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
X-List-Received-Date: Wed, 27 Jan 2016 12:53:16 -0000

--=_24dcfc6bf5202a33cbbad75e2b4e2c1b
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

The main reason was that it wasn't clear how to easily reuse the code=0A=
in the linux module to load the kernel and initrd; a secondary reason=0A=
is to allow overriding the kernel command line or whatever provided in=
=0Athe bootimg. If there is a relatively straightforward path to fix the=
=0Afirst one, though, I'm happy to do that and figure out ways to=0Aover=
ride later once the need actually arises, if ever.=0A=0A~Shea=0A=0A-----=
 Original Message -----=0AFrom: "The development of GNU GRUB" <grub-deve=
l@gnu.org>=0ATo:"The development of GNU GRUB" <grub-devel@gnu.org>=0ACc:=
"Shea Levy" <shea@shealevy.com>=0ASent:Wed, 27 Jan 2016 10:22:34 +0300=
=0ASubject:Re: [PATCH v2] Initial support for the android bootimg=0Afile=
system.=0A=0A On Tue, Jan 26, 2016 at 10:42 PM, Shea Levy <shea@shealevy=
.com>=0Awrote:=0A > Currently, the kernel and, if present, the ramdisk a=
re made=0Aavailable as=0A > regular files.=0A=0A ...=0A > +=0A > +struct=
 boot_img_hdr=0A > +{=0A > + uint8_t magic[BOOT_MAGIC_SIZE];=0A > +=0A >=
 + uint32_t kernel_size;=0A > + uint32_t kernel_addr;=0A > +=0A > + uint=
32_t ramdisk_size;=0A > + uint32_t ramdisk_addr;=0A > +=0A > + uint32_t=
 second_size;=0A > + uint32_t second_addr;=0A > +=0A > + uint32_t tags_a=
ddr;=0A > + uint32_t page_size;=0A > + uint32_t unused[2];=0A > +=0A > +=
 uint8_t name[BOOT_NAME_SIZE];=0A > +=0A > + uint8_t cmdline[BOOT_ARGS_S=
IZE];=0A > +=0A > + uint32_t id[8];=0A > +=0A > + uint8_t extra_cmdline[=
BOOT_EXTRA_ARGS_SIZE];=0A > +} GRUB_PACKED;=0A > +=0A=0A What is the use=
 case for exposing it as filesystem in the first=0Aplace?=0A Dedicated a=
ndroid loader that reads them looks more logical.=0A=0A Should this layo=
ut/content ever change in the future it will be near=0A to impossible to=
 modify without breaking unknown number of users=0A relying on it; while=
 simple=0A=0A android hd1,msdos4=0A=0A can transparently handle any forw=
ard and backward compatibility=0A without impacting existing grub.cfg.=
=0A=0A _______________________________________________=0A Grub-devel mai=
ling list=0A Grub-devel@gnu.org=0A https://lists.gnu.org/mailman/listinf=
o/grub-devel=0A

--=_24dcfc6bf5202a33cbbad75e2b4e2c1b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html><body style=3D"font-family: Helvetica,Arial,sans-serif; font-size:=
 12px;">The main reason was that it wasn't clear how to easily reuse the=
 code in the linux module to load the kernel and initrd; a secondary rea=
son is to allow overriding the kernel command line or whatever provided=
 in the bootimg. If there is a relatively straightforward path to fix th=
e first one, though, I'm happy to do that and figure out ways to overrid=
e later once the need actually arises, if ever.<div><br></div><div>~Shea=
<br><br><br><blockquote><br>----- Original Message -----<br><div id=3D"o=
rigionalMessageFromField" style=3D"width:100%;background:rgb(228,228,228=
);"><div style=3D"font-weight:bold;">From:</div> "The development of GNU=
 GRUB" &lt;grub-devel@gnu.org&gt;</div><br><div id=3D"origionalMessageTo=
Field" style=3D"font-weight:bold;">To:</div>"The development of GNU GRUB=
" &lt;grub-devel@gnu.org&gt;<br><div id=3D"origionalMessageSentField" st=
yle=3D"font-weight:bold;">Cc:</div>"Shea Levy" &lt;shea@shealevy.com&gt;=
<br><div style=3D"font-weight:bold;">Sent:</div>Wed, 27 Jan 2016 10:22:3=
4 +0300<br><div id=3D"origionalMessageSubjectField" style=3D"font-weight=
:bold;">Subject:</div>Re: [PATCH v2] Initial support for the android boo=
timg filesystem.<br><br><br>=0AOn Tue, Jan 26, 2016 at 10:42 PM, Shea Le=
vy &lt;shea@shealevy.com&gt; wrote:<br>=0A&gt; Currently, the kernel and=
, if present, the ramdisk are made available as<br>=0A&gt; regular files=
.<br><br>=0A...<br>=0A&gt; +<br>=0A&gt; +struct boot_img_hdr<br>=0A&gt;=
 +{<br>=0A&gt; +  uint8_t magic[BOOT_MAGIC_SIZE];<br>=0A&gt; +<br>=0A&gt=
; +  uint32_t kernel_size;<br>=0A&gt; +  uint32_t kernel_addr;<br>=0A&gt=
; +<br>=0A&gt; +  uint32_t ramdisk_size;<br>=0A&gt; +  uint32_t ramdisk_=
addr;<br>=0A&gt; +<br>=0A&gt; +  uint32_t second_size;<br>=0A&gt; +  uin=
t32_t second_addr;<br>=0A&gt; +<br>=0A&gt; +  uint32_t tags_addr;<br>=0A=
&gt; +  uint32_t page_size;<br>=0A&gt; +  uint32_t unused[2];<br>=0A&gt;=
 +<br>=0A&gt; +  uint8_t name[BOOT_NAME_SIZE];<br>=0A&gt; +<br>=0A&gt; +=
  uint8_t cmdline[BOOT_ARGS_SIZE];<br>=0A&gt; +<br>=0A&gt; +  uint32_t i=
d[8];<br>=0A&gt; +<br>=0A&gt; +  uint8_t extra_cmdline[BOOT_EXTRA_ARGS_S=
IZE];<br>=0A&gt; +} GRUB_PACKED;<br>=0A&gt; +<br><br>=0AWhat is the use=
 case for exposing it as filesystem in the first place?<br>=0ADedicated=
 android loader that reads them looks more logical.<br><br>=0AShould thi=
s layout/content ever change in the future it will be near<br>=0Ato impo=
ssible to modify without breaking unknown number of users<br>=0Arelying=
 on it; while simple<br><br>=0Aandroid hd1,msdos4<br><br>=0Acan transpar=
ently handle any forward and backward compatibility<br>=0Awithout impact=
ing existing grub.cfg.<br><br>=0A_______________________________________=
________<br>=0AGrub-devel mailing list<br>=0AGrub-devel@gnu.org<br>=0Aht=
tps://lists.gnu.org/mailman/listinfo/grub-devel<br></blockquote></div></=
body></html>

--=_24dcfc6bf5202a33cbbad75e2b4e2c1b--


