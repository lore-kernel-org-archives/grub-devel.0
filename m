Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Smh4j-0005td-JQ
	for mharc-grub-devel@gnu.org; Thu, 05 Jul 2012 04:06:09 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44067)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <npsomas@gmail.com>) id 1Smh4b-0005dr-Dh
	for grub-devel@gnu.org; Thu, 05 Jul 2012 04:06:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <npsomas@gmail.com>) id 1Smh4W-0005kT-7K
	for grub-devel@gnu.org; Thu, 05 Jul 2012 04:06:00 -0400
Received: from mail-wi0-f171.google.com ([209.85.212.171]:35071)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <npsomas@gmail.com>) id 1Smh4V-0005jy-SS
	for grub-devel@gnu.org; Thu, 05 Jul 2012 04:05:56 -0400
Received: by wibhq4 with SMTP id hq4so4434489wib.12
	for <grub-devel@gnu.org>; Thu, 05 Jul 2012 01:05:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=5KPYVpE77P8B4kxb/F9pj1guKKfE8/Ew0uxq5scftik=;
	b=Ut1pRazy82y3TOEqu2bfl+zCwD9PFVSjPUJdlzZ9HpQo2tw7NHg4Xy8lPa06m9e6sV
	5/vrX24UUCGt2lW0Ux/ZyS1CGGvnmfaWgT2SchyQ9DOsJuu9eRuSCaP1ZxapEdqNCWrP
	/ePnCeyEHZEo/OM83yALw50R/jMi2g1hWAj0i9o9OYzM1JMUbwICyn5eMUbwyweyZ5dU
	m1dC5M8D+KTfWwNj9iuhqwIvfI5kIzQNsltjyvJlh1Af54eukh/QVRJ/iyKPjvlzmk22
	u+4JXWj6d+3/JYS3YJDsEvXqJAgCZ2sPfLqGpAAudNF/V8h8SOjBo1QnHJKrnL7nvLSa
	RuVg==
MIME-Version: 1.0
Received: by 10.180.105.135 with SMTP id gm7mr46588990wib.10.1341475553901;
	Thu, 05 Jul 2012 01:05:53 -0700 (PDT)
Sender: npsomas@gmail.com
Received: by 10.223.112.75 with HTTP; Thu, 5 Jul 2012 01:05:53 -0700 (PDT)
Date: Thu, 5 Jul 2012 18:05:53 +1000
X-Google-Sender-Auth: 2leg-z5HCOjy7E9z1NtExphW-xU
Message-ID: <CAD+5muofyUe2+Gk+Ak2vkySV5P==OWrdBFuUCtWkBrruOrMmrw@mail.gmail.com>
Subject: Measurements during boot
From: Nicholas Psomas <npso385@cse.unsw.edu.au>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=f46d04182578dd7aaa04c4109d24
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.171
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
X-List-Received-Date: Thu, 05 Jul 2012 08:06:08 -0000

--f46d04182578dd7aaa04c4109d24
Content-Type: text/plain; charset=ISO-8859-1

Hi,

I'm currently looking to add support to grub2 to provide code/data
measurement to the TPM on supported PC's (if you want more information on
this topic, google search "root of trust for reporting", otherwise I'm
happy to explain in a further post or email).  I've begun writing some
interfaces to the hardware (TPM), but was wondering what the best way of
structuring this entire operation might be.  To make my current goal clear,
I'm only beginning with the multiboot module as a starting point (but it
would be preferable if it was generic enough to be widely useable in any
loader modules), and I'm currently aiming for the boot loader to be used in
a PXE environment, so am not concerned in measuring separate stages (my
understanding for PXE at the moment is that everything is compiled together
into a single image which is downloaded and measured from a server by a PXE
boot rom, I don't intend to download separate grub modules afterwards).

No matter how I look at it, I feel that the only possible solution will be
one which edits the loader code to insert a call which measures the kernel
and module (initrd, not grub modules) code, just before boot.  Is it
worthwhile however hooking it in such a way that a user could create a line
such as:

measure multiboot /path/to/kernel kernel-cmd-line-args
measure module /path/to/module

or:

measure
multiboot /path/to/kernel kernel-cmd-line-args
module /path/to/module

as opposed to the usual configuration which is just:

multiboot /path/to/kernel kernel-cmd-line-args
module /path/to/module

in their grub.cfg.  Otherwise I could just hard code the measurement
process into the multiboot loader process, possibly making it optional at
compile time with a #define?

Thanks in advance for your time and input.

Nick

--f46d04182578dd7aaa04c4109d24
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<span style=3D"color:rgb(34,34,34);font-family:arial,sans-serif;font-size:1=
3px;background-color:rgb(255,255,255)">Hi,</span><div style=3D"color:rgb(34=
,34,34);font-family:arial,sans-serif;font-size:13px;background-color:rgb(25=
5,255,255)">
<br></div><div style=3D"color:rgb(34,34,34);font-family:arial,sans-serif;fo=
nt-size:13px;background-color:rgb(255,255,255)">I&#39;m currently looking t=
o add support to grub2 to provide code/data measurement to the TPM on suppo=
rted PC&#39;s (if you want more information on this topic, google search &q=
uot;root of trust for reporting&quot;, otherwise I&#39;m happy to explain i=
n a further post or email). =A0I&#39;ve begun writing some interfaces to th=
e hardware (TPM), but was wondering what the best way of structuring this e=
ntire operation might be. =A0To make my current goal clear, I&#39;m only be=
ginning with the multiboot module as a starting point (but it would be pref=
erable if it was generic enough to be widely useable in any loader modules)=
, and I&#39;m currently aiming for the boot loader to be used in a PXE envi=
ronment, so am not concerned in measuring separate stages (my understanding=
 for PXE at the moment is that everything is compiled together into a singl=
e image which is downloaded and measured from a server by a PXE boot rom, I=
 don&#39;t intend to download separate grub modules afterwards).</div>
<div style=3D"color:rgb(34,34,34);font-family:arial,sans-serif;font-size:13=
px;background-color:rgb(255,255,255)"><br></div><div style=3D"color:rgb(34,=
34,34);font-family:arial,sans-serif;font-size:13px;background-color:rgb(255=
,255,255)">
No matter how I look at it, I feel that the only possible solution will be =
one which edits the loader code to insert a call which measures the kernel =
and module (initrd, not grub modules) code, just before boot. =A0Is it wort=
hwhile however hooking it in such a way that a user could create a line suc=
h as:</div>
<div style=3D"color:rgb(34,34,34);font-family:arial,sans-serif;font-size:13=
px;background-color:rgb(255,255,255)"><br></div><div style=3D"color:rgb(34,=
34,34);font-family:arial,sans-serif;font-size:13px;background-color:rgb(255=
,255,255)">
measure multiboot /path/to/kernel kernel-cmd-line-args</div><div style=3D"c=
olor:rgb(34,34,34);font-family:arial,sans-serif;font-size:13px;background-c=
olor:rgb(255,255,255)">measure module /path/to/module</div><div style=3D"co=
lor:rgb(34,34,34);font-family:arial,sans-serif;font-size:13px;background-co=
lor:rgb(255,255,255)">
<br></div><div style=3D"color:rgb(34,34,34);font-family:arial,sans-serif;fo=
nt-size:13px;background-color:rgb(255,255,255)">or:</div><div style=3D"colo=
r:rgb(34,34,34);font-family:arial,sans-serif;font-size:13px;background-colo=
r:rgb(255,255,255)">
<br></div><div style=3D"color:rgb(34,34,34);font-family:arial,sans-serif;fo=
nt-size:13px;background-color:rgb(255,255,255)">measure</div><div style=3D"=
color:rgb(34,34,34);font-family:arial,sans-serif;font-size:13px;background-=
color:rgb(255,255,255)">
multiboot /path/to/kernel kernel-cmd-line-args</div><div style=3D"color:rgb=
(34,34,34);font-family:arial,sans-serif;font-size:13px;background-color:rgb=
(255,255,255)">module /path/to/module</div><div style=3D"color:rgb(34,34,34=
);font-family:arial,sans-serif;font-size:13px;background-color:rgb(255,255,=
255)">
<br></div><div style=3D"color:rgb(34,34,34);font-family:arial,sans-serif;fo=
nt-size:13px;background-color:rgb(255,255,255)">as opposed to the usual con=
figuration which is just:</div><div style=3D"color:rgb(34,34,34);font-famil=
y:arial,sans-serif;font-size:13px;background-color:rgb(255,255,255)">
<br></div><div style=3D"color:rgb(34,34,34);font-family:arial,sans-serif;fo=
nt-size:13px;background-color:rgb(255,255,255)">multiboot /path/to/kernel k=
ernel-cmd-line-args</div><div style=3D"color:rgb(34,34,34);font-family:aria=
l,sans-serif;font-size:13px;background-color:rgb(255,255,255)">
module /path/to/module</div><div style=3D"color:rgb(34,34,34);font-family:a=
rial,sans-serif;font-size:13px;background-color:rgb(255,255,255)"><br></div=
><div style=3D"color:rgb(34,34,34);font-family:arial,sans-serif;font-size:1=
3px;background-color:rgb(255,255,255)">
in their grub.cfg. =A0Otherwise I could just hard code the measurement proc=
ess into the multiboot loader process, possibly making it optional at compi=
le time with a #define?</div><div style=3D"color:rgb(34,34,34);font-family:=
arial,sans-serif;font-size:13px;background-color:rgb(255,255,255)">
<br></div><div style=3D"color:rgb(34,34,34);font-family:arial,sans-serif;fo=
nt-size:13px;background-color:rgb(255,255,255)">Thanks in advance for your =
time and input.</div><div style=3D"color:rgb(34,34,34);font-family:arial,sa=
ns-serif;font-size:13px;background-color:rgb(255,255,255)">
<br></div><div style=3D"color:rgb(34,34,34);font-family:arial,sans-serif;fo=
nt-size:13px;background-color:rgb(255,255,255)">Nick</div>

--f46d04182578dd7aaa04c4109d24--

