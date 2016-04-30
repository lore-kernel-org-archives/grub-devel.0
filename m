Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1awRWP-0002Lr-Ao
	for mharc-grub-devel@gnu.org; Sat, 30 Apr 2016 05:49:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57873)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1awRWH-00027O-3k
	for grub-devel@gnu.org; Sat, 30 Apr 2016 05:49:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1awRW5-000556-El
	for grub-devel@gnu.org; Sat, 30 Apr 2016 05:48:55 -0400
Received: from mail-oi0-x22f.google.com ([2607:f8b0:4003:c06::22f]:33011)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1awRW4-00050G-68
	for grub-devel@gnu.org; Sat, 30 Apr 2016 05:48:49 -0400
Received: by mail-oi0-x22f.google.com with SMTP id v145so110766152oie.0
	for <grub-devel@gnu.org>; Sat, 30 Apr 2016 02:48:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to;
	bh=mb42hBOcrw++HPybzKCDhQLAwV3/AOrmRKEwQXD4ai0=;
	b=QUDxj0m/T20eoDBkchIVv8lPVvEHnQitfZ2KFAu9zc0x2m5n7MBSdXZ1riB2F80oQc
	wBCq5AzwxpiF3qtFCNo2HiObjechCVZD5SUyZ0VO+fxPTmgStY9qe5Z8rC2kdcMACrjV
	HLFldXhW0FAfwj+y79djgrPrJ1wfe/XwFU5CIDwucD77MbQ/mf43wJARWsMmaGoBOJXK
	KwjRQ+qQNysOzXGmw8ULnW6h68kk1JLTtVtqP3xO2ZSFKg7RdVfehcj3siBvk+zOmDBq
	iyRea3dxN8MDkDRBPabkoJt87Nd+Gf3cMJUOa9E/EydEKetj+O3GHRyvyIcqV2vNAkQJ
	g+Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=mb42hBOcrw++HPybzKCDhQLAwV3/AOrmRKEwQXD4ai0=;
	b=PzprcbrcP9gc9oRtlGbyVcbInDpDalJeCS7s4pTmiSVh6j8hhFS0wtlwhH5IAN/18G
	h/DHAzAB9QSbX7DBFXEwy40aN3+nZyByfmSlBlbzh1ntEvJPjlGpxViOkkUT8MluzPmT
	Laft7WEKnwwIuSSPABjZQOBcoXgj3EJSCFX9eK8j+N2Gmgf7nzck9jJ6rZMdB2t4J/4e
	ptFdJ4QsYtE5UGfrt54lDRgF9lHnoPhSEXPEKvDAm1DWuy+s1/zoFdvVtanqIBzTFJBK
	+N/3Gs3BikYZ212dsdACZBQh6ZpF20L46xrnpkBt4Hz6kUqcDQoDO4teGpO5Dj0NH8I2
	F4HQ==
X-Gm-Message-State: AOPr4FW2KgvcBSkvfHFVv0a/K79MrgQ69G08UqgY8MOz8BfChxn3Ene8EXSY/d0vC3SgFnD2uVMc0bnbeSaomQ==
MIME-Version: 1.0
X-Received: by 10.202.219.196 with SMTP id s187mr11197358oig.167.1462009710208;
	Sat, 30 Apr 2016 02:48:30 -0700 (PDT)
Received: by 10.202.78.11 with HTTP; Sat, 30 Apr 2016 02:48:30 -0700 (PDT)
Date: Sat, 30 Apr 2016 19:48:30 +1000
Message-ID: <CA+Y=x3k=_3_cCyo06bBRYDT9TXbBUs3KOrUxR044J4RwE2YEnA@mail.gmail.com>
Subject: man page improvements
From: Andrew Worsley <amworsley@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a113d22d46f70270531b0a9ff
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::22f
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 30 Apr 2016 09:49:07 -0000

--001a113d22d46f70270531b0a9ff
Content-Type: text/plain; charset=UTF-8

I would like to improve the man pages as they are very brief and not that
helpful for in-experienced users who may be trying to do simple recoveries
or setup from a recovery disk.

I have discovered that the manual pages are auto-generated via help2man
from the command usage information.

So not wanting to waste my time or other people I thought I should ask
about what would be acceptable prior to do significant work.

I understand that any extensions might create additional work for
translators.

I am suggesting either:

1. A generic top level man page "grub.1 "which you get by running "man
grub" that gives a summary of all the commands plus a brief summary on how
to perform basic install and recovery.

Or

2. Extending the --help information of each command with a basic example or
two of usage.

Thanks

Andrew

--001a113d22d46f70270531b0a9ff
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-family:courier =
new,monospace;font-size:small">I would like to improve the man pages as the=
y are very brief and not that helpful for in-experienced users who may be t=
rying to do simple recoveries or setup from a recovery disk.</div><div clas=
s=3D"gmail_default" style=3D"font-family:courier new,monospace;font-size:sm=
all"><br></div><div class=3D"gmail_default" style=3D"font-family:courier ne=
w,monospace;font-size:small">I have discovered that the manual pages are au=
to-generated via help2man from the command usage information.</div><div cla=
ss=3D"gmail_default" style=3D"font-family:courier new,monospace;font-size:s=
mall"><br></div><div class=3D"gmail_default" style=3D"font-family:courier n=
ew,monospace;font-size:small">So not wanting to waste my time or other peop=
le I thought I should ask about what would be acceptable prior to do signif=
icant work.</div><div class=3D"gmail_default" style=3D"font-family:courier =
new,monospace;font-size:small"><br></div><div class=3D"gmail_default" style=
=3D"font-family:courier new,monospace;font-size:small">I understand that an=
y extensions might create additional work for translators.=C2=A0</div><div =
class=3D"gmail_default" style=3D"font-family:courier new,monospace;font-siz=
e:small"><br></div><div class=3D"gmail_default" style=3D"font-family:courie=
r new,monospace;font-size:small">I am suggesting either:</div><div class=3D=
"gmail_default" style=3D"font-family:courier new,monospace;font-size:small"=
><br></div><div class=3D"gmail_default" style=3D"font-family:courier new,mo=
nospace;font-size:small">1. A generic top level man page &quot;grub.1 &quot=
;which you get by running &quot;man grub&quot; that gives a summary of all =
the commands plus a brief summary on how to perform basic install and recov=
ery.</div><div class=3D"gmail_default" style=3D"font-family:courier new,mon=
ospace;font-size:small"><br></div><div class=3D"gmail_default" style=3D"fon=
t-family:courier new,monospace;font-size:small">Or</div><div class=3D"gmail=
_default" style=3D"font-family:courier new,monospace;font-size:small"><br><=
/div><div class=3D"gmail_default" style=3D"font-family:courier new,monospac=
e;font-size:small">2. Extending the --help information of each command with=
 a basic example or two of usage.</div><div class=3D"gmail_default" style=
=3D"font-family:courier new,monospace;font-size:small"><br></div><div class=
=3D"gmail_default" style=3D"font-family:courier new,monospace;font-size:sma=
ll">Thanks</div><div class=3D"gmail_default" style=3D"font-family:courier n=
ew,monospace;font-size:small"><br></div><div class=3D"gmail_default" style=
=3D"font-family:courier new,monospace;font-size:small">Andrew</div></div>

--001a113d22d46f70270531b0a9ff--

