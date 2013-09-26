Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VP60C-0004J9-Ge
	for mharc-grub-devel@gnu.org; Thu, 26 Sep 2013 03:28:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57658)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vengantivijay@gmail.com>) id 1VP606-0004IW-H8
	for grub-devel@gnu.org; Thu, 26 Sep 2013 03:28:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vengantivijay@gmail.com>) id 1VP603-0002Yv-KS
	for grub-devel@gnu.org; Thu, 26 Sep 2013 03:28:38 -0400
Received: from mail-wi0-x229.google.com ([2a00:1450:400c:c05::229]:61741)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vengantivijay@gmail.com>) id 1VP603-0002Yo-Cj
	for grub-devel@gnu.org; Thu, 26 Sep 2013 03:28:35 -0400
Received: by mail-wi0-f169.google.com with SMTP id hj3so6306362wib.4
	for <grub-devel@gnu.org>; Thu, 26 Sep 2013 00:28:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=TsR1RPKjsR4Xio89ByS1jTQsKJBo9E7Nyc6EQEqQx8U=;
	b=r3r25uvBuZjFUcli/6mAsHXmAzM1rLgO4v+03K8Fah34nVS4tQegjnM8aYZ+Jx0Kr0
	jsWoTTZn4uxmnKNiQh4UsxORYAvz1icnTfRPkXuYlVxzqOCM7RewVenZq/DvZyL7SBcE
	30VI0yEZGJzlZY2Bc8910NdrvYRKYmamFjTV+p8pi5nvfskdeN6qGBfwTrm0V2It6GbM
	/Z/mfItIdKhLgBnmT3TyzC0zv8CKuejBFQ9NJYvh+gNe4HsrIZz69bm5JQpPQOqevste
	da5QRmZLg2M9faZ25Ah+JsWLGLGIVqQG6N6gKFL9KHTzbbhdSn6aBFAWjxuTCljnWEbC
	MkYA==
X-Received: by 10.180.72.226 with SMTP id g2mr26126189wiv.52.1380180513611;
	Thu, 26 Sep 2013 00:28:33 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.216.2.202 with HTTP; Thu, 26 Sep 2013 00:28:13 -0700 (PDT)
From: Vijayakumar Venganti <vengantivijay@gmail.com>
Date: Thu, 26 Sep 2013 12:58:13 +0530
Message-ID: <CACixeCgZ2Ke_xZkyrUsqSxxWA2L6MEAdnhiwihzcfk8p6n0SSw@mail.gmail.com>
Subject: How to develop and integrate brand new module into GRUB2?
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=f46d043890ed3d674804e744512e
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::229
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
X-List-Received-Date: Thu, 26 Sep 2013 07:28:43 -0000

--f46d043890ed3d674804e744512e
Content-Type: text/plain; charset=ISO-8859-1

Dear Friends,

I need to develop a new module and integrate into GRUB2. I already have the
code written, my question is how to integrate the code into the existing
GRUB2 build system so that the code gets built when make is entered at
GRUB2's top level directory?

My module is located at <Working directory>/grub2/grub-core*
/testmodule/Makefile*
So, I want to run the Makefile inside testmodule and integrate that module
into GRUB2.
Any help is greatly appreciated..


Thanks,
Vijay

--f46d043890ed3d674804e744512e
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><font color=3D"#000000" face=3D"Times New Roman" size=3D"3=
">Dear Friends,</font><br style=3D"color:rgb(0,0,0);font-family:&#39;Times =
New Roman&#39;;font-size:medium"><div style=3D"color:rgb(0,0,0);font-family=
:&#39;Times New Roman&#39;;font-size:medium">

<br>I need to develop a new module and integrate into GRUB2. I already have=
 the code written, my question is how to integrate the code into the existi=
ng GRUB2 build system so that the code gets built when make is entered at G=
RUB2&#39;s top level directory?<br>

<br></div><div style=3D"color:rgb(0,0,0);font-family:&#39;Times New Roman&#=
39;;font-size:medium">My module is located at &lt;Working directory&gt;/gru=
b2/grub-core<b>/testmodule/Makefile</b><br></div><div style=3D"color:rgb(0,=
0,0);font-family:&#39;Times New Roman&#39;;font-size:medium">

So, I want to run the Makefile inside testmodule and integrate that module =
into GRUB2.</div><div style=3D"color:rgb(0,0,0);font-family:&#39;Times New =
Roman&#39;;font-size:medium">Any help is greatly appreciated..</div><div st=
yle=3D"color:rgb(0,0,0);font-family:&#39;Times New Roman&#39;;font-size:med=
ium">

<br></div><div style=3D"color:rgb(0,0,0);font-family:&#39;Times New Roman&#=
39;;font-size:medium"><br></div><div style=3D"color:rgb(0,0,0);font-family:=
&#39;Times New Roman&#39;;font-size:medium">Thanks,<br></div><div style=3D"=
color:rgb(0,0,0);font-family:&#39;Times New Roman&#39;;font-size:medium">

Vijay</div></div>

--f46d043890ed3d674804e744512e--

