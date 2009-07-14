Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQm3B-0005XR-JH
	for mharc-grub-devel@gnu.org; Tue, 14 Jul 2009 13:44:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQm39-0005XE-Bh
	for grub-devel@gnu.org; Tue, 14 Jul 2009 13:44:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQm35-0005Wh-W6
	for grub-devel@gnu.org; Tue, 14 Jul 2009 13:44:19 -0400
Received: from [199.232.76.173] (port=35101 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQm35-0005We-Q2
	for grub-devel@gnu.org; Tue, 14 Jul 2009 13:44:15 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:60060)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gilberto@sistemafenix.com.br>) id 1MQm35-0005Xq-9W
	for grub-devel@gnu.org; Tue, 14 Jul 2009 13:44:15 -0400
Received: by bwz19 with SMTP id 19so1287695bwz.42
	for <grub-devel@gnu.org>; Tue, 14 Jul 2009 10:44:13 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.239.137.69 with SMTP id k5mr516189hbk.111.1247593452919; Tue, 
	14 Jul 2009 10:44:12 -0700 (PDT)
Date: Tue, 14 Jul 2009 14:44:12 -0300
Message-ID: <7fd3376f0907141044i6622b992x56251270a068d0a7@mail.gmail.com>
From: Gilberto Fenix <gilberto@sistemafenix.com.br>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001485f4241295de57046eadfcaa
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub change direcional KEYS F9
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
X-List-Received-Date: Tue, 14 Jul 2009 17:44:19 -0000

--001485f4241295de57046eadfcaa
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi, People Anybody, know how I can put one key to entry automatic in grub
option, for example if I push F9 in my keyboard automatic the grub will
execute teste in file menu.lst.
See bellow.

# menu.lst - See: grub(8), info grub, update-grub(8)
#            grub-install(8), grub-floppy(8),
#            grub-md5-crypt, /usr/share/doc/grub
#            and /usr/share/doc/grub-legacy-doc/.

timeout        5


title        Debian GNU/Linux, kernel 2.6.26-2-686
root        (hd0,1)
kernel        /boot/vmlinuz-2.6.26-2-686 root=/dev/sda2 ro quiet
initrd        /boot/initrd.img-2.6.26-2-686

## DO NOT UNCOMMENT THEM, Just edit them to your needs


title        Teste
root        (hd0,1)
kernel        /boot/vmlinuz-2.6.26-1-686-bigmem root=/dev/sda2 ro
initrd        /boot/initrd-2.6.26-1-686-bigmem

### END DEBIAN AUTOMAGIC KERNELS LIST

I need push F9 and execute Title Teste

What I do this?

Thanks

Regards

Gilberto

--001485f4241295de57046eadfcaa
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi, People Anybody, know how I can put one key to entry automatic in grub o=
ption, for example if I push F9 in my keyboard automatic the grub will exec=
ute teste in file menu.lst.<br>See bellow.<br><br># menu.lst - See: grub(8)=
, info grub, update-grub(8)<br>
#=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 grub-install(8), grub-floppy(8),<br>#=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 grub-md5-crypt, /usr/share/doc/grub<br>#=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 and /usr/share/doc/grub-legacy-doc/.<br><br>=
timeout=A0=A0=A0 =A0=A0=A0 5<br><br><br>title=A0=A0=A0 =A0=A0=A0 Debian GNU=
/Linux, kernel 2.6.26-2-686<br>
root=A0=A0=A0 =A0=A0=A0 (hd0,1)<br>kernel=A0=A0=A0 =A0=A0=A0 /boot/vmlinuz-=
2.6.26-2-686 root=3D/dev/sda2 ro quiet<br>initrd=A0=A0=A0 =A0=A0=A0 /boot/i=
nitrd.img-2.6.26-2-686<br><br>## DO NOT UNCOMMENT THEM, Just edit them to y=
our needs<br><br><br>title=A0=A0=A0 =A0=A0=A0 Teste<br>
root=A0=A0=A0 =A0=A0=A0 (hd0,1)<br>kernel=A0=A0=A0 =A0=A0=A0 /boot/vmlinuz-=
2.6.26-1-686-bigmem root=3D/dev/sda2 ro <br>initrd=A0=A0=A0 =A0=A0=A0 /boot=
/initrd-2.6.26-1-686-bigmem<br><br>### END DEBIAN AUTOMAGIC KERNELS LIST<br=
><br>I need push F9 and execute Title Teste<br>
<br>What I do this? <br><br>Thanks<br><br>Regards<br><br>Gilberto<br>

--001485f4241295de57046eadfcaa--


