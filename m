Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dezV5-0003c9-A8
	for mharc-grub-devel@gnu.org; Tue, 08 Aug 2017 04:04:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54205)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dezV1-0003bk-R6
	for grub-devel@gnu.org; Tue, 08 Aug 2017 04:04:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dezUz-0005LE-Us
	for grub-devel@gnu.org; Tue, 08 Aug 2017 04:04:23 -0400
Received: from mail-yw0-x22b.google.com ([2607:f8b0:4002:c05::22b]:35551)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dezUz-0005L4-PF
	for grub-devel@gnu.org; Tue, 08 Aug 2017 04:04:21 -0400
Received: by mail-yw0-x22b.google.com with SMTP id l82so16624386ywc.2
	for <grub-devel@gnu.org>; Tue, 08 Aug 2017 01:04:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=1c5S9vo/APbX0i48G8bHgaSOrI9Y1XhG6bZDMkA3Qmo=;
	b=eLFOnyfthmPFyHRrbFZVVAIDFFmeRiy8VfnJ+58mPiXfQndFDURVGqFSBP6HNShTg7
	6CiYx7LZAKdI9WbTNHRYrLFZEiGjz3SHUrQVqd9ioHeQNT1ABe43vYgU8iES8gvqfsKj
	hZcorupQvDgnxOOvzF46ki7lzLQxC3zULzHrCFQBWA1DJxeJ1pA8RvLrDcVQxLN2AiOV
	Z/x8pSmWcqxyFAxLYwJVelZ8IovZrzeILrJMNXdJKXq4etKbunGsYkqdI33GFzV1Tzeq
	/5TGfDzvd6yZxy8znGPQkuPrRo2fzJdEsuqgQ/9XtumcifCp/xASfcscftOF7EZ9P4TA
	hUTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=1c5S9vo/APbX0i48G8bHgaSOrI9Y1XhG6bZDMkA3Qmo=;
	b=IdS7mGD6maQ5JYYVY/r/LY+mPDYe1StzkaWp8HS5eNOSkM0B87EeIE8Wv5jwDr67LA
	nVoyp7yaI5RxGPLxLcqgFjeh739HAxYLqM/hdQ3VSL68bWIv17Uid84e2pMGZ73MjkYk
	RIZ/2dAnJTib5AGzmQv+FGpyFmnNTQ9Ccl6C03/DQMexwemn2PC49naaBt7NTcLh3+Aq
	R+ww7u833alftQPux9Glq4Dnf/EjNzbp4oPzhQOR9ctj9PshWFHRUJf25mKEIOcpBC8u
	nXubH1GhLCg9dMpXD6wTJqFCNFQ2AU8PHmWEhAg1DbNkuGWwLzv4Y7yj9koG4jEguAmi
	AosQ==
X-Gm-Message-State: AHYfb5h7sq/c8Z+lvFh8G/UvE2s9iGNKd37uktXljbVpLlUD0winJkpS
	yYm9dJn/xJ3Ru9ylIBcO5sxTak1SVw==
X-Received: by 10.37.197.211 with SMTP id v202mr2626756ybe.268.1502179460984; 
	Tue, 08 Aug 2017 01:04:20 -0700 (PDT)
MIME-Version: 1.0
References: <CAJCQCtS7rY0FKvKFh-R6=s88O7G-TVTe8Bda6OW8fWJ+ghP-Wg@mail.gmail.com>
	<CAJCQCtRKEZUwyHZ2CwvMz7bEfPdzry=UT1v2gNBm9_AU5PymmA@mail.gmail.com>
	<CAEaD8JPebA6dVe1AbRmzc=3ciPoZN+TGxf=H56M-nnLqx4NH8w@mail.gmail.com>
	<CAJCQCtTP-4=Qy1QSjW7Fo9pEEaLi5004HUShM8LExh9bHJVVYg@mail.gmail.com>
In-Reply-To: <CAJCQCtTP-4=Qy1QSjW7Fo9pEEaLi5004HUShM8LExh9bHJVVYg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 08 Aug 2017 08:04:10 +0000
Message-ID: <CAEaD8JOvG0=8UT0botAEYureHMOJQWgZVkgEYZnzDNN4ohVH8Q@mail.gmail.com>
Subject: Re: grub2-probe confused by double bind mount?
To: Chris Murphy <lists@colorremedies.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="94eb2c1471aa2938f205563969a7"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22b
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
X-List-Received-Date: Tue, 08 Aug 2017 08:04:25 -0000

--94eb2c1471aa2938f205563969a7
Content-Type: text/plain; charset="UTF-8"

Did you mount /proc ? What is the contents of /proc/self/mountinfo ?

On Tue, Aug 8, 2017, 06:35 Chris Murphy <lists@colorremedies.com> wrote:

> On Mon, Aug 7, 2017 at 9:09 AM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> > Upstream doesn't use grub2 prefix. Please try with latest upstream and
> make
> > sure it's compiled with libdevmapper
>
>
> Same result with current git as of today.
>
> [chris@f26wnuc grub]$ ./configure --build=x86_64 --host=x86_64
> --with-platform=efi
>
>
> GRUB2 will be compiled with following components:
> Platform: x86_64-efi
> With devmapper support: Yes
>
> And in the chroot:
>
> [root@localhost /]# /usr/local/sbin/grub-probe -V
> /usr/local/sbin/grub-probe (GRUB) 2.03
> [root@localhost /]# /usr/local/sbin/grub-probe -v /
> /usr/local/sbin/grub-probe: info: cannot open `/boot/grub/device.map':
> No such file or directory.
> /usr/local/sbin/grub-probe: info: changing current directory to /dev.
> /usr/local/sbin/grub-probe: info: changing current directory to v4l.
> /usr/local/sbin/grub-probe: info: changing current directory to by-path.
> /usr/local/sbin/grub-probe: info: changing current directory to by-id.
> /usr/local/sbin/grub-probe: info: changing current directory to dri.
> /usr/local/sbin/grub-probe: info: changing current directory to by-path.
> /usr/local/sbin/grub-probe: info: changing current directory to snd.
> /usr/local/sbin/grub-probe: info: changing current directory to by-path.
> /usr/local/sbin/grub-probe: info: changing current directory to vfio.
> /usr/local/sbin/grub-probe: info: changing current directory to mqueue.
> /usr/local/sbin/grub-probe: info: changing current directory to hugepages.
> /usr/local/sbin/grub-probe: info: changing current directory to disk.
> /usr/local/sbin/grub-probe: info: changing current directory to by-uuid.
> /usr/local/sbin/grub-probe: info: changing current directory to
> by-partuuid.
> /usr/local/sbin/grub-probe: info: changing current directory to
> by-partlabel.
> /usr/local/sbin/grub-probe: info: changing current directory to by-label.
> /usr/local/sbin/grub-probe: info: changing current directory to by-path.
> /usr/local/sbin/grub-probe: info: changing current directory to by-id.
> /usr/local/sbin/grub-probe: info: changing current directory to block.
> /usr/local/sbin/grub-probe: info: changing current directory to usb.
> /usr/local/sbin/grub-probe: info: changing current directory to char.
> /usr/local/sbin/grub-probe: info: changing current directory to net.
> /usr/local/sbin/grub-probe: info: changing current directory to pts.
> /usr/local/sbin/grub-probe: info: changing current directory to shm.
> /usr/local/sbin/grub-probe: info: changing current directory to bsg.
> /usr/local/sbin/grub-probe: info: changing current directory to mapper.
> /usr/local/sbin/grub-probe: info: changing current directory to input.
> /usr/local/sbin/grub-probe: info: changing current directory to by-path.
> /usr/local/sbin/grub-probe: info: changing current directory to by-id.
> /usr/local/sbin/grub-probe: info: changing current directory to bus.
> /usr/local/sbin/grub-probe: info: changing current directory to usb.
> /usr/local/sbin/grub-probe: info: changing current directory to 004.
> /usr/local/sbin/grub-probe: info: changing current directory to 003.
> /usr/local/sbin/grub-probe: info: changing current directory to 002.
> /usr/local/sbin/grub-probe: info: changing current directory to 001.
> /usr/local/sbin/grub-probe: info: changing current directory to raw.
> /usr/local/sbin/grub-probe: info: changing current directory to cpu.
> /usr/local/sbin/grub-probe: info: changing current directory to 7.
> /usr/local/sbin/grub-probe: info: changing current directory to 6.
> /usr/local/sbin/grub-probe: info: changing current directory to 5.
> /usr/local/sbin/grub-probe: info: changing current directory to 4.
> /usr/local/sbin/grub-probe: info: changing current directory to 3.
> /usr/local/sbin/grub-probe: info: changing current directory to 2.
> /usr/local/sbin/grub-probe: info: changing current directory to 1.
> /usr/local/sbin/grub-probe: info: changing current directory to 0.
> /usr/local/sbin/grub-probe: error: cannot find a device for / (is /dev
> mounted?).
> [root@localhost /]#
>
>
>
>
>
>
> --
> Chris Murphy
>

--94eb2c1471aa2938f205563969a7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Did you mount /proc ? What is the contents of /proc/self/mountinfo ?<br><br=
><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, Aug 8, 2017, 06:35 Chr=
is Murphy &lt;<a href=3D"mailto:lists@colorremedies.com">lists@colorremedie=
s.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon, Aug 7,=
 2017 at 9:09 AM, Vladimir &#39;phcoder&#39; Serbinenko<br>
&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.co=
m</a>&gt; wrote:<br>
&gt; Upstream doesn&#39;t use grub2 prefix. Please try with latest upstream=
 and make<br>
&gt; sure it&#39;s compiled with libdevmapper<br>
<br>
<br>
Same result with current git as of today.<br>
<br>
[chris@f26wnuc grub]$ ./configure --build=3Dx86_64 --host=3Dx86_64<br>
--with-platform=3Defi<br>
<br>
<br>
GRUB2 will be compiled with following components:<br>
Platform: x86_64-efi<br>
With devmapper support: Yes<br>
<br>
And in the chroot:<br>
<br>
[root@localhost /]# /usr/local/sbin/grub-probe -V<br>
/usr/local/sbin/grub-probe (GRUB) 2.03<br>
[root@localhost /]# /usr/local/sbin/grub-probe -v /<br>
/usr/local/sbin/grub-probe: info: cannot open `/boot/grub/device.map&#39;:<=
br>
No such file or directory.<br>
/usr/local/sbin/grub-probe: info: changing current directory to /dev.<br>
/usr/local/sbin/grub-probe: info: changing current directory to v4l.<br>
/usr/local/sbin/grub-probe: info: changing current directory to by-path.<br=
>
/usr/local/sbin/grub-probe: info: changing current directory to by-id.<br>
/usr/local/sbin/grub-probe: info: changing current directory to dri.<br>
/usr/local/sbin/grub-probe: info: changing current directory to by-path.<br=
>
/usr/local/sbin/grub-probe: info: changing current directory to snd.<br>
/usr/local/sbin/grub-probe: info: changing current directory to by-path.<br=
>
/usr/local/sbin/grub-probe: info: changing current directory to vfio.<br>
/usr/local/sbin/grub-probe: info: changing current directory to mqueue.<br>
/usr/local/sbin/grub-probe: info: changing current directory to hugepages.<=
br>
/usr/local/sbin/grub-probe: info: changing current directory to disk.<br>
/usr/local/sbin/grub-probe: info: changing current directory to by-uuid.<br=
>
/usr/local/sbin/grub-probe: info: changing current directory to by-partuuid=
.<br>
/usr/local/sbin/grub-probe: info: changing current directory to by-partlabe=
l.<br>
/usr/local/sbin/grub-probe: info: changing current directory to by-label.<b=
r>
/usr/local/sbin/grub-probe: info: changing current directory to by-path.<br=
>
/usr/local/sbin/grub-probe: info: changing current directory to by-id.<br>
/usr/local/sbin/grub-probe: info: changing current directory to block.<br>
/usr/local/sbin/grub-probe: info: changing current directory to usb.<br>
/usr/local/sbin/grub-probe: info: changing current directory to char.<br>
/usr/local/sbin/grub-probe: info: changing current directory to net.<br>
/usr/local/sbin/grub-probe: info: changing current directory to pts.<br>
/usr/local/sbin/grub-probe: info: changing current directory to shm.<br>
/usr/local/sbin/grub-probe: info: changing current directory to bsg.<br>
/usr/local/sbin/grub-probe: info: changing current directory to mapper.<br>
/usr/local/sbin/grub-probe: info: changing current directory to input.<br>
/usr/local/sbin/grub-probe: info: changing current directory to by-path.<br=
>
/usr/local/sbin/grub-probe: info: changing current directory to by-id.<br>
/usr/local/sbin/grub-probe: info: changing current directory to bus.<br>
/usr/local/sbin/grub-probe: info: changing current directory to usb.<br>
/usr/local/sbin/grub-probe: info: changing current directory to 004.<br>
/usr/local/sbin/grub-probe: info: changing current directory to 003.<br>
/usr/local/sbin/grub-probe: info: changing current directory to 002.<br>
/usr/local/sbin/grub-probe: info: changing current directory to 001.<br>
/usr/local/sbin/grub-probe: info: changing current directory to raw.<br>
/usr/local/sbin/grub-probe: info: changing current directory to cpu.<br>
/usr/local/sbin/grub-probe: info: changing current directory to 7.<br>
/usr/local/sbin/grub-probe: info: changing current directory to 6.<br>
/usr/local/sbin/grub-probe: info: changing current directory to 5.<br>
/usr/local/sbin/grub-probe: info: changing current directory to 4.<br>
/usr/local/sbin/grub-probe: info: changing current directory to 3.<br>
/usr/local/sbin/grub-probe: info: changing current directory to 2.<br>
/usr/local/sbin/grub-probe: info: changing current directory to 1.<br>
/usr/local/sbin/grub-probe: info: changing current directory to 0.<br>
/usr/local/sbin/grub-probe: error: cannot find a device for / (is /dev<br>
mounted?).<br>
[root@localhost /]#<br>
<br>
<br>
<br>
<br>
<br>
<br>
--<br>
Chris Murphy<br>
</blockquote></div>

--94eb2c1471aa2938f205563969a7--

