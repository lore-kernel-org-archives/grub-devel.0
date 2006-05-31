Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FlFLo-0006o2-8B
	for mharc-grub-devel@gnu.org; Tue, 30 May 2006 21:18:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FlFLm-0006nq-TW
	for grub-devel@gnu.org; Tue, 30 May 2006 21:18:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FlFLk-0006nE-86
	for grub-devel@gnu.org; Tue, 30 May 2006 21:18:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FlFLk-0006nA-3R
	for grub-devel@gnu.org; Tue, 30 May 2006 21:18:16 -0400
Received: from [64.233.162.200] (helo=nz-out-0102.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FlFRe-0005Fz-Ed
	for grub-devel@gnu.org; Tue, 30 May 2006 21:24:22 -0400
Received: by nz-out-0102.google.com with SMTP id k1so1052384nzf
	for <grub-devel@gnu.org>; Tue, 30 May 2006 18:18:14 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=j9W5MbCv5J1zHQYashwx8klJQ88uUPBzm0fp4udTfPU33YvDoU74tOCEnR9IDR4Q+Qm9NpHJgQ95IBx8d7dcjncobpv0D6vKoKjiJsDIs4h/7mRFa72apTWakNjnAQiPrJ3fTPdrCZD+Pz0Sb+mdmqYYXJCrq/zOIoHeBPrmiug=
Received: by 10.64.53.8 with SMTP id b8mr2042343qba;
	Tue, 30 May 2006 18:18:14 -0700 (PDT)
Received: by 10.64.49.17 with HTTP; Tue, 30 May 2006 18:18:14 -0700 (PDT)
Message-ID: <5876e7e80605301818r2fff0c44j811a3a132983ea7b@mail.gmail.com>
Date: Tue, 30 May 2006 20:18:14 -0500
From: "=?ISO-8859-1?Q?Jes=FAs_Velazquez?=" <jesus.velazquez@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_1449_13033951.1149038294555"
Subject: Initrd file not loaded
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 31 May 2006 01:18:19 -0000

------=_Part_1449_13033951.1149038294555
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi guys:

We are trying to use Grub2 for booting RedHat Enterprise Linux 4 update 2 o=
n
Xeon Platforms. But, we found that the initrd file is not loaded by grub an=
d
the kernel can't mount /. The linux kernel doesn't recognize the boot disk
and It dies.

 Do you know how the Linux Kernel knows where the initrd file is in memory?=
.
Is this a known issue?, Has it happened before?.

Thanks

Jes=FAs

------=_Part_1449_13033951.1149038294555
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<div class=3D"Section1">
<p class=3D"MsoNormal"><font face=3D"Arial" size=3D"2"><span style=3D"FONT-=
SIZE: 10pt; FONT-FAMILY: Arial">Hi guys:</span></font></p>
<p class=3D"MsoNormal"><font face=3D"Arial" size=3D"2"><span style=3D"FONT-=
SIZE: 10pt; FONT-FAMILY: Arial"></span></font></p>
<p class=3D"MsoNormal"><font face=3D"Arial" size=3D"2"><span style=3D"FONT-=
SIZE: 10pt; FONT-FAMILY: Arial">We are trying to use Grub2 for booting RedH=
at Enterprise Linux 4 update 2 on Xeon Platforms. But, we found that the in=
itrd=20
</span></font><font face=3D"Arial" size=3D"2"><span style=3D"FONT-SIZE: 10p=
t; FONT-FAMILY: Arial">file is not loaded by grub and the kernel can't moun=
t /. The linux kernel doesn't recognize the boot disk and It dies.</span></=
font>
</p>
<p class=3D"MsoNormal"><font face=3D"Arial" size=3D"2"><span style=3D"FONT-=
SIZE: 10pt; FONT-FAMILY: Arial">&nbsp;</span></font><font face=3D"Arial" si=
ze=3D"2"><span style=3D"FONT-SIZE: 10pt; FONT-FAMILY: Arial">Do you know ho=
w the Linux Kernel knows where the initrd file is in memory?. Is this a kno=
wn issue?, Has it happened before?.
</span></font></p>
<p class=3D"MsoNormal"><font face=3D"Arial" size=3D"2"><span style=3D"FONT-=
SIZE: 10pt; FONT-FAMILY: Arial"></span></font></p>
<p class=3D"MsoNormal"><font face=3D"Arial" size=3D"2"><span style=3D"FONT-=
SIZE: 10pt; FONT-FAMILY: Arial">Thanks</span></font></p>
<p class=3D"MsoNormal"><font face=3D"Arial" size=3D"2"><span style=3D"FONT-=
SIZE: 10pt; FONT-FAMILY: Arial"></span></font></p>
<p class=3D"MsoNormal"><font face=3D"Arial" size=3D"2"><span style=3D"FONT-=
SIZE: 10pt; FONT-FAMILY: Arial">Jes=FAs</span></font></p></div>

------=_Part_1449_13033951.1149038294555--


