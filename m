Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Wl4rC-0000iP-RS
	for mharc-grub-devel@gnu.org; Thu, 15 May 2014 19:14:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55313)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1Wl4r6-0000e9-KM
	for grub-devel@gnu.org; Thu, 15 May 2014 19:14:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1Wl4r2-0002CE-9j
	for grub-devel@gnu.org; Thu, 15 May 2014 19:14:28 -0400
Received: from mx1.mokafive.com ([38.99.58.15]:33460)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1Wl4r1-0002C5-VO
	for grub-devel@gnu.org; Thu, 15 May 2014 19:14:24 -0400
Received: from localhost (10.83.71.51) by mail.moka5.com (10.83.66.81) with
	Microsoft SMTP Server id 8.3.264.0; Thu, 15 May 2014 15:53:51 -0700
Date: Thu, 15 May 2014 15:53:09 -0700
From: Geoffrey Thomas <gthomas@mokafive.com>
X-X-Sender: gthomas@salmon-of-wisdom.skyblue-technologies.com
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: How to use grub2-extra-lua module
In-Reply-To: <CAD=SU=dGqE2vqKDPnDW0+16ytZDGbtCpWo2ZBDqTRZgx2PkskQ@mail.gmail.com>
Message-ID: <alpine.DEB.2.02.1405151539330.4174@salmon-of-wisdom.skyblue-technologies.com>
References: <CAD=SU=dGqE2vqKDPnDW0+16ytZDGbtCpWo2ZBDqTRZgx2PkskQ@mail.gmail.com>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="1393177415-881053269-1400194389=:4174"
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 38.99.58.15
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
X-List-Received-Date: Thu, 15 May 2014 23:14:33 -0000

--1393177415-881053269-1400194389=:4174
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Thu, 15 May 2014, =E5=BC=A0=E9=A9=B0 wrote:

> I googled for grub2-lua, but found very few information on it. I can't=20
> find an official website for grub2-lua (i.e official stable source code=
=20
> tarball download link), except for a git/bzr clone link.
>=20
> Moreover, I can't find any documentation about grub lua. So I don't know=
=20
> how to use it.
>=20
> I managed to compile grub2 along with lua module, then I boot into grub=
=20
> and type "help lua" to try to get some help info. But it only says that=
=20
> I can use command "lua script_file.lua" to execute the lua script. So I=
=20
> just want to learn the details on how to use lua module. For example,=20
> how to execute lua commands in grub.cfg file, how to return the lua=20
> execution result to the grub.cfg file, and what APIs does grub provide=20
> to the lua module.
>=20
> The reason why I want to use lua module is that I have the need of file=
=20
> system operations in grub (i.e. mv, cp, cd, pwd, mkdir, rm, nano=20
> commands). grub2 itself doesn't provide this functionality. Some posts=20
> said grub-extra-lua module may provide this feature.
>=20
> So I just want to know how to use grub lua module to operate on files=20
> and directories.

Take a look at the grub_lua_lib array at the bottom of grub_lib.h. Those=20
functions are accessible in the "grub" library. Any GRUB command can be=20
accessed via grub.run; for instance, grub.run("boot") will boot the loaded=
=20
kernel. Many GRUB commands have return values, which are returned from=20
grub.run.

You can use the grub.file_* functions for opening files. For instance, you=
=20
can write local f =3D grub.file_open("/boot/myfile.txt", "r") to get a file=
=20
handle, and then call grub.file_getline(f) to read lines from the file.

GRUB generally tries to avoid writing to disks, mostly because safely=20
writing to disks is much harder than safely reading from them, especially=
=20
if an fsck is needed. So you're probably not going to get mv, cp, rm, etc.=
=20
If you need to set persistent settings, you may be interested in the=20
environment block functionality. You can read and write variables via=20
grub.getenv and grub.setenv, and load and store the enviornment block via=
=20
grub.run("load_env") and grub.run("save_env"). See
http://www.gnu.org/software/grub/manual/html_node/Environment-block.html
for more details.

Hope this helps,
--=20
Geoffrey Thomas
gthomas@mokafive.com
--1393177415-881053269-1400194389=:4174--

