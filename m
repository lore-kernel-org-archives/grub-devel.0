Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bwEn2-00055U-5H
	for mharc-grub-devel@gnu.org; Mon, 17 Oct 2016 16:45:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36458)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tedheadster@gmail.com>) id 1bwCkC-0004Vw-3G
	for grub-devel@gnu.org; Mon, 17 Oct 2016 14:34:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tedheadster@gmail.com>) id 1bwCkA-0006u3-Uy
	for grub-devel@gnu.org; Mon, 17 Oct 2016 14:34:40 -0400
Received: from mail-yb0-x242.google.com ([2607:f8b0:4002:c09::242]:33181)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <tedheadster@gmail.com>)
	id 1bwCkA-0006tm-P1
	for grub-devel@gnu.org; Mon, 17 Oct 2016 14:34:38 -0400
Received: by mail-yb0-x242.google.com with SMTP id 63so855029ybs.0
	for <grub-devel@gnu.org>; Mon, 17 Oct 2016 11:34:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:reply-to:from:date:message-id:subject:to:cc;
	bh=Dld3XWN/AdDt2Ar7S9PUjEAyv2ytzU6OegMI4wjxQO4=;
	b=NrDH/pzg6BSUsdsF0fciOHwMimfjlzNqPlhzBLDDDSLDlPzpT0cKd7MwDHO0L+XIR5
	NYM3YLy/mM6RlPlzEVePS406o0ag9J5PS7m2WlRJxQFGr5r06QvVzdlWNwez8CTkim3c
	RHVRBhz2xkqki6XdR6zh/trX+Tl6GInenB1DPviI3VQwT3uSMomDcuauWqk6P4kT/UeO
	rk1h4iKW+9eKwsgghtxTbiTK0+cKS1ytwVwuXYphR7TQXNE05IC8naGWZWTexKTqC3ld
	h+ml30lnn7Nnz3/MrctXA+fuQknA7MnMEVbWx1J+7Mo5enY/ZT/tfvAFB3S50+FBgGZO
	K2Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:from:date:message-id
	:subject:to:cc;
	bh=Dld3XWN/AdDt2Ar7S9PUjEAyv2ytzU6OegMI4wjxQO4=;
	b=VUZo7K89f36Lseh1jU2KWW+B+y9I9k5ffGo+5nKHj07pv6/tipNdHbPHeVLklh9mS+
	5g7Iy9UlRvw9Hq6nc0Jvw/xMJVncLIWeXxnW/rORpxxHZj43jJxuQzBDzj1wgzfzmm8f
	mKWsMR6EMBQSrzn5V+8jUoUG3vujBQrspLp/zAO5T75PrzaV4pWMIpKzm+ulvlzVRjKt
	wyTbTuxrhniK4sxTSRtp1/J9dRZ7SlijHqv6dSwX257Fhmb5Gog1zyZaPTufcvjcff90
	0qscfa/hKadjU3BiuHnU5cFfrQy2CPjw50QNX554bWsu+C0MjwjfRWUwLgcFKSraNuZd
	YzaA==
X-Gm-Message-State: AA6/9RkWcW4hdOt/twDepsbpTFaBBymEs/wKWtbPWWL0KJWbMC/0WffjFFlEl93JPjgoXDF8iux/Z8+g/jRCvA==
X-Received: by 10.37.53.130 with SMTP id c124mr25688334yba.39.1476729277395;
	Mon, 17 Oct 2016 11:34:37 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.37.173.16 with HTTP; Mon, 17 Oct 2016 11:34:16 -0700 (PDT)
Reply-To: whiteheadm@acm.org
From: tedheadster <tedheadster@gmail.com>
Date: Mon, 17 Oct 2016 14:34:16 -0400
Message-ID: <CAP8WD_YrGj255VMrU=x_hQwJQ2H67cPAJKOKQfcaCreSjrLN2w@mail.gmail.com>
Subject: "Illegal Instruction" error in grub_script_comments
To: grub-devel@gnu.org
Cc: Matthew Whitehead <mwhitehe@redhat.com>
Content-Type: multipart/alternative; boundary=001a114bba72023770053f13d424
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c09::242
X-Mailman-Approved-At: Mon, 17 Oct 2016 16:45:43 -0400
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
X-List-Received-Date: Mon, 17 Oct 2016 18:34:41 -0000

--001a114bba72023770053f13d424
Content-Type: text/plain; charset=UTF-8

I am building the older grub2-1.98+20100804 under the similarly old Debian
'squeeze' distribution. However, I bet the error persists with newer
version. This is because I am building it on a true Intel 80486 and I don't
thing the compiler is building for the correct architecture. Here is the
output:

./config.status --file=-:tests/grub_script_dollar.in | sed -e
's,@pkglib_DATA@,efiemu32.o efiemu64.o moddep.lst command.lst fs.lst
partmap.lst parttool.lst handler.lst vi\
deo.lst crypto.lst terminal.lst,g' > grub_script_dollar
chmod +x grub_script_dollar

./config.status --file=-:tests/grub_script_comments.in | sed -e
's,@pkglib_DATA@,efiemu32.o efiemu64.o moddep.lst command.lst fs.lst
partmap.lst parttool.lst handler.lst \
video.lst crypto.lst terminal.lst,g' > grub_script_comments
chmod +x grub_script_comments

Illegal instruction

./grub_script_echo1: GRUB and BASH outputs did not match (see diff -u
/tmp/tmp.tP7l8uR3SD /tmp/tmp.wYCFOK2zor)
make[2]: *** [check] Error 1
make[2]: Leaving directory `/root/grub2-1.98+20100804/build/grub-pc'
dh_auto_test: make -j1 check returned exit code 2
make[1]: *** [build/stamps/build-grub-pc] Error 29
make[1]: Leaving directory `/root/grub2-1.98+20100804'
make: *** [build] Error 2

Is there a file I can modify to pass in -march=i486 or something similar?

- Matthew

--001a114bba72023770053f13d424
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div style=3D"font-family:courier new,monospace" class=3D"=
gmail_default">I am building the older grub2-1.98+20100804 under the simila=
rly old Debian &#39;squeeze&#39; distribution. However, I bet the error per=
sists with newer version. This is because I am building it on a true Intel =
80486 and I don&#39;t thing the compiler is building for the correct archit=
ecture. Here is the output:<br><br>./config.status --file=3D-:tests/<a href=
=3D"http://grub_script_dollar.in">grub_script_dollar.in</a> | sed -e &#39;s=
,@pkglib_DATA@,efiemu32.o efiemu64.o moddep.lst command.lst fs.lst partmap.=
lst parttool.lst handler.lst vi\<br>deo.lst crypto.lst terminal.lst,g&#39; =
&gt; grub_script_dollar<br>chmod +x grub_script_dollar<br><br>./config.stat=
us --file=3D-:tests/<a href=3D"http://grub_script_comments.in">grub_script_=
comments.in</a> | sed -e &#39;s,@pkglib_DATA@,efiemu32.o efiemu64.o moddep.=
lst command.lst fs.lst partmap.lst parttool.lst handler.lst \<br>video.lst =
crypto.lst terminal.lst,g&#39; &gt; grub_script_comments<br>chmod +x grub_s=
cript_comments<br><br>Illegal instruction<br><br>./grub_script_echo1: GRUB =
and BASH outputs did not match (see diff -u /tmp/tmp.tP7l8uR3SD /tmp/tmp.wY=
CFOK2zor)<br>make[2]: *** [check] Error 1<br>make[2]: Leaving directory `/r=
oot/grub2-1.98+20100804/build/grub-pc&#39;<br>dh_auto_test: make -j1 check =
returned exit code 2<br>make[1]: *** [build/stamps/build-grub-pc] Error 29<=
br>make[1]: Leaving directory `/root/grub2-1.98+20100804&#39;<br>make: *** =
[build] Error 2<br><br></div><div style=3D"font-family:courier new,monospac=
e" class=3D"gmail_default">Is there a file I can modify to pass in -march=
=3Di486 or something similar?<br><br></div><div style=3D"font-family:courie=
r new,monospace" class=3D"gmail_default">- Matthew<br><br></div></div>

--001a114bba72023770053f13d424--

