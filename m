Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hpBoE-0004E5-Of
	for mharc-grub-devel@gnu.org; Sun, 21 Jul 2019 09:23:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44579)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1hpBo9-0004Ci-PX
 for grub-devel@gnu.org; Sun, 21 Jul 2019 09:23:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1hpBo6-0003HA-SM
 for grub-devel@gnu.org; Sun, 21 Jul 2019 09:23:21 -0400
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:41625)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hpBo6-0003Gj-Ft
 for grub-devel@gnu.org; Sun, 21 Jul 2019 09:23:18 -0400
Received: by mail-ed1-x542.google.com with SMTP id p15so38329231eds.8
 for <grub-devel@gnu.org>; Sun, 21 Jul 2019 06:23:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=93e2QyxyvcfbL2P9Ynq9cbjKDK7s1nN8fYXUjVgaMmQ=;
 b=TkVkyDPBibEepm0JuYKT/teolzD2Tv2tmAcFrP4ZRGj13qfxNuPTgxoDXBymHQ3Ar9
 62ZYwRlHqV6KR99E0zD4/W+HSzGCiHGObh+AiEoau3rMm1r6YLkxZ2Mpb2xeK2ha4djq
 uwKDooU+1APQ6+fjbq08TcPvqQLFMjo+gKS0sg5ZP4v5FAln7ts+a/w/adp0Ko80jsAX
 PRzQXJEbbwT91gNVC98Gst745GvJ0/wlt97u2o+9vi0SedNuzaMlqophfjdxmGsCt6eg
 ireV6WBbqkJPn0W/C2/8R44F8uULUr7OBrdBlEuuXCRWZoSl8puqneqDxixlB8mcWvVO
 aqYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=93e2QyxyvcfbL2P9Ynq9cbjKDK7s1nN8fYXUjVgaMmQ=;
 b=n7yYWd2oRbTiz+OrN1d4EZhFq1ooRnvw3VWPorjGNt44Y5rN9LfLq1prTB7GmoJpr+
 gFQ3vV8iTfKXtWhg+XP7fV70wWHCihHmQg+QuCiop+2ucud7acUUAN7luPH/E/3X7urA
 IyXUJXodSuuvYEgMrAkPFce1sXuGONCzBRwnF3VB9OsIWvynxiCMWnmNMUUWEE9fGmD4
 gIdAplq7XUqWLE7tP2Kr9yg0usoeFutrp5L69rq84obf2qkPk2cPZ5BnUa4PRf6Xvl8R
 Hjq2YAl1pVMiXYo8tImsrRE65oConE1bOnwewB/mc3YXz5K41HpK8tktqig/j1cFl5et
 mj+g==
X-Gm-Message-State: APjAAAWOX/ir/Oi5X5LJdr2m2jNNvCS+qsGjPJ/yOvX5KTMBKJBuolaz
 o1rJS6QQppfsjblUeesZA8hXn3iSiF9kB5poyZU39SOF
X-Google-Smtp-Source: APXvYqw1kEMFJ/lAmuMRNp48Cui8B8PAsWrluNbcRoEtKMYyBEO92PUr7YZjUy7KvqAz7/ym7/aL46RjNmfELQ/L9fs=
X-Received: by 2002:a17:906:b301:: with SMTP id
 n1mr47661916ejz.246.1563715396043; 
 Sun, 21 Jul 2019 06:23:16 -0700 (PDT)
MIME-Version: 1.0
References: <CAKJd7RPjRQs45fyr7+1v7ZwYagJ-2V53tHoF1JnELjyo-y2ckw@mail.gmail.com>
In-Reply-To: <CAKJd7RPjRQs45fyr7+1v7ZwYagJ-2V53tHoF1JnELjyo-y2ckw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 21 Jul 2019 15:23:03 +0200
Message-ID: <CAEaD8JPai-8f28pkJVaOCvFKwbxXBS0zp-f-aipa41MDRe+kEw@mail.gmail.com>
Subject: Re: Grub2.02 installed with Pythin 3,
 boots Xen Dom0 but not Xen DomU-s
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000b60704058e30dcbb"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::542
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Jul 2019 13:23:24 -0000

--000000000000b60704058e30dcbb
Content-Type: text/plain; charset="UTF-8"

Pygrub is not part of grub project.

On Sun, 21 Jul 2019, 12:58 Kevin Buckley, <kevin.m.buckley@gmail.com> wrote:

> Hi there,
>
> this may well fall into a "Grub2 should not be run under Python3"
> basket, hence not submitting a bug at savannah, however the fact
> that my Grub appears to allow me to boot my Dom0 system, but not
> boot my Xen DomU-s, has me thinking there's more to it than that.
>
>
> OK, so I am trying to build an LFS (Linux From Scratch) system that
> will serve as a basic Xen Dom0.
>
> You can see the way things have been compiled, including my UEFI-aware
> Grub, here (Very much a WIP)
>
>   http://youvegotbuckleys.org.nz/LFS/LFS-BOOK.html
>
>
> Suffice it to say that the LFS Grub boots either of the two
> UEFI enties (non-Xen and Dom0) I have so as to bring up the
> system.
>
>
> I also have a couple of VBD-backed DomU-s that I can bring up,
> using the pygrub from either an Ubuntu 1404, or a Centos 6.10
> with Xen4Centos, Dom0.
>
> When I come to try and have my LFS Xen's pygrub boot the VBD-backed
> DomU, I get errors of the form
>
>
> # cat /mnt/var/log/xen/bootloader.4.log
> Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
> Traceback (most recent call last):
>   File "/usr/lib/xen/bin/pygrub", line 928, in <module>
>     raise RuntimeError("Unable to find partition containing kernel")
> RuntimeError: Unable to find partition containing kernel
>
> I originally thought that this might be down to my using a Xen
> source from the Xen Git repo that was in beyond 4.12 (which I
> needed so to get a Xen that was happy with just Python3. See
>
> https://lists.xenproject.org/archives/html/xen-devel/2019-04/msg00996.html
> ) and had prhaps had tripped over a regression, as that error used
> to be a problem with Xen (if you go back far enough).
>
>
> However I have since tracked down my problem to the pygrub, in
> that if I point pygrub to the start of the partition in the VBD
> that has the grub.cfg in it, I see the following failure to parse
> the config file:
>
>
> bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=1048576
> --list-entries /dev/vg_xen_vbds/lv_4g_02
> Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
> Traceback (most recent call last):
>   File "/usr/lib/xen/bin/pygrub", line 907, in <module>
>     chosencfg = run_grub(file, entry, fs, incfg["args"])
>   File "/usr/lib/xen/bin/pygrub", line 625, in run_grub
>     g = Grub(file, fs)
>   File "/usr/lib/xen/bin/pygrub", line 249, in __init__
>     self.read_config(file, fs)
>   File "/usr/lib/xen/bin/pygrub", line 460, in read_config
>     self.cf.parse(buf)
>   File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 376, in
> parse
>     lines = buf.split("\n")
> TypeError: a bytes-like object is required, not 'str'
>
>
> whereas if I do the same with the pygrub from the CentOs6.10/Xen4Centos
> environment, I see
>
>
> /usr/bin/pygrub  --debug --offset=1048576 --list-entries
> /dev/vg_xen_vbds/lv_4g_02
> title: Ubuntu
>   root: None
>   kernel: /boot/vmlinuz-4.4.0-31-generic
>   args: root=/dev/xvda1 ro  quiet splash $vt_handoff
>   initrd: /boot/initrd.img-4.4.0-31-generic
> title: Ubuntu, with Linux 4.4.0-31-generic
>   root: None
>   kernel: /boot/vmlinuz-4.4.0-31-generic
>   args: root=UUID=5556a819-ced8-4864-9e7f-73792570703e ro  quiet
> splash $vt_handoff
>   initrd: /boot/initrd.img-4.4.0-31-generic
> title: Ubuntu, with Linux 4.4.0-31-generic (recovery mode)
>   root: None
>   kernel: /boot/vmlinuz-4.4.0-31-generic
>   args: root=UUID=5556a819-ced8-4864-9e7f-73792570703e ro recovery
> nomodeset
>   initrd: /boot/initrd.img-4.4.0-31-generic
> Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
> INFO:root:Ignored directive if
> INFO:root:Ignored directive load_env
> INFO:root:Ignored directive fi
> INFO:root:Ignored directive if
> WARNING:root:grub2's saved_entry/next_entry not supported
> INFO:root:Ignored directive save_env
> ...
>
>
> and it goes on and suceeds.
>
> Ok, so then I went hunting around for the cause of the error
> I was seeing on the LFS system and got pointed towards the
> cause being a Pythin2->3 issue, with the way 3 now differentiates
> between strings and bytes.
>
>
> FWIW, I tried making some changes to the GrubConf.py file but only
> seemed to see more worms coming out of each can that I opened. The
> first of my attempted changes was to try and decode the buffer but
> that seems to have moved me off onto another error again, whilst the
> second line of attack, where I tried to leave the buffer as "bytes"
> whilst altering the operations on it to be "byte-aware" only
> compilacted things further.
>
> The odd things for me is that the same pygrub that can boot my
> LFS system doesn't appear to be failing.
>
> I present the chnages that I made and the resulting errors from
> my attempts to point pygrub at the partition with the grub.cfg
> file on here:
>
> bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=1048576
> --list-entries /dev/vg_xen_vbds/lv_4g_02
> Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
> Traceback (most recent call last):
>   File "/usr/lib/xen/bin/pygrub", line 907, in <module>
>     chosencfg = run_grub(file, entry, fs, incfg["args"])
>   File "/usr/lib/xen/bin/pygrub", line 625, in run_grub
>     g = Grub(file, fs)
>   File "/usr/lib/xen/bin/pygrub", line 249, in __init__
>     self.read_config(file, fs)
>   File "/usr/lib/xen/bin/pygrub", line 460, in read_config
>     self.cf.parse(buf)
>   File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 376, in
> parse
>     lines = buf.split("\n")
> TypeError: a bytes-like object is required, not 'str'
>
> bash-5.0# vim /usr/lib/python3.7/site-packages/grub/GrubConf.py +376
>
> bash-5.0# diff  GrubConf.py
> /usr/lib/python3.7/site-packages/grub/GrubConf.py
> 376c376
> <             lines = buf.split("\n")
> ---
> >             lines = buf.decode().split("\n")
>
>
> bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=1048576
> --list-entries /dev/vg_xen_vbds/lv_4g_02
> Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
> INFO:root:Ignored directive if
> INFO:root:Ignored directive load_env
> INFO:root:Ignored directive fi
> INFO:root:Ignored directive if
> WARNING:root:grub2's saved_entry/next_entry not supported
> Traceback (most recent call last):
>   File "/usr/lib/xen/bin/pygrub", line 907, in <module>
>     chosencfg = run_grub(file, entry, fs, incfg["args"])
>   File "/usr/lib/xen/bin/pygrub", line 625, in run_grub
>     g = Grub(file, fs)
>   File "/usr/lib/xen/bin/pygrub", line 249, in __init__
>     self.read_config(file, fs)
>   File "/usr/lib/xen/bin/pygrub", line 460, in read_config
>     self.cf.parse(buf)
>   File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 440, in
> parse
>     setattr(self, self.commands[com], arg_strip)
>   File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 238,
> in _set_default
>     if self._default < 0:
> TypeError: '<' not supported between instances of 'str' and 'int'
>
>
> Hmmm?
>
> So now try going back and try keeping things as "bytes"
> for as long as possible
>
>
> bash-5.0# vim /usr/lib/python3.7/site-packages/grub/GrubConf.py +376
>
> bash-5.0# diff  GrubConf.py
> /usr/lib/python3.7/site-packages/grub/GrubConf.py
> 376c376
> <             lines = buf.split("\n")
> ---
> >             lines = buf.split(b"\n")
>
> bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=1048576
> --list-entries /dev/vg_xen_vbds/lv_4g_02
> Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
> Traceback (most recent call last):
>   File "/usr/lib/xen/bin/pygrub", line 907, in <module>
>     chosencfg = run_grub(file, entry, fs, incfg["args"])
>   File "/usr/lib/xen/bin/pygrub", line 625, in run_grub
>     g = Grub(file, fs)
>   File "/usr/lib/xen/bin/pygrub", line 249, in __init__
>     self.read_config(file, fs)
>   File "/usr/lib/xen/bin/pygrub", line 460, in read_config
>     self.cf.parse(buf)
>   File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 388, in
> parse
>     if l.startswith('#'):
> TypeError: startswith first arg must be bytes or a tuple of bytes, not str
>
>
> bash-5.0# vim /usr/lib/python3.7/site-packages/grub/GrubConf.py +388
>
> bash-5.0# diff  GrubConf.py
> /usr/lib/python3.7/site-packages/grub/GrubConf.py
> 376c376
> <             lines = buf.split("\n")
> ---
> >             lines = buf.split(b"\n")
> 388c388
> <             if l.startswith('#'):
> ---
> >             if l.startswith(b'#'):
>
>
> bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=1048576
> --list-entries /dev/vg_xen_vbds/lv_4g_02
> Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
> Traceback (most recent call last):
>   File "/usr/lib/xen/bin/pygrub", line 907, in <module>
>     chosencfg = run_grub(file, entry, fs, incfg["args"])
>   File "/usr/lib/xen/bin/pygrub", line 625, in run_grub
>     g = Grub(file, fs)
>   File "/usr/lib/xen/bin/pygrub", line 249, in __init__
>     self.read_config(file, fs)
>   File "/usr/lib/xen/bin/pygrub", line 460, in read_config
>     self.cf.parse(buf)
>   File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 392, in
> parse
>     if l.startswith('function'):
> TypeError: startswith first arg must be bytes or a tuple of bytes, not str
>
>
> bash-5.0# vim /usr/lib/python3.7/site-packages/grub/GrubConf.py +392
>
>
> bash-5.0# diff  GrubConf.py
> /usr/lib/python3.7/site-packages/grub/GrubConf.py
> 376c376
> <             lines = buf.split("\n")
> ---
> >             lines = buf.split(b"\n")
> 388c388
> <             if l.startswith('#'):
> ---
> >             if l.startswith(b'#'):
> 392c392
> <             if l.startswith('function'):
> ---
> >             if l.startswith(b'function'):
>
> bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=1048576
> --list-entries /dev/vg_xen_vbds/lv_4g_02
> Using <class 'grub.GrubConf.Grub2ConfigFile'> to parse /boot/grub/grub.cfg
> Traceback (most recent call last):
>   File "/usr/lib/xen/bin/pygrub", line 907, in <module>
>     chosencfg = run_grub(file, entry, fs, incfg["args"])
>   File "/usr/lib/xen/bin/pygrub", line 625, in run_grub
>     g = Grub(file, fs)
>   File "/usr/lib/xen/bin/pygrub", line 249, in __init__
>     self.read_config(file, fs)
>   File "/usr/lib/xen/bin/pygrub", line 460, in read_config
>     self.cf.parse(buf)
>   File "/usr/lib/python3.7/site-packages/grub/GrubConf.py", line 401, in
> parse
>     title_match = re.match('^menuentry ["\'](.*?)["\'] (.*){', l)
>   File "/usr/lib/python3.7/re.py", line 173, in match
>     return _compile(pattern, flags).match(string)
> TypeError: cannot use a string pattern on a bytes-like object
>
>
> Hmmm?
>
> This looks like something a bit harder to transpose into
> a "bytes" paradigm.
>
> Any ideas as to why my pythin3 Grub works in some cases but not
> in others?
>
> Kevin Buckley.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000b60704058e30dcbb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Pygrub is not part of grub project.=C2=A0</div><br><div c=
lass=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, 21 Jul 2=
019, 12:58 Kevin Buckley, &lt;<a href=3D"mailto:kevin.m.buckley@gmail.com">=
kevin.m.buckley@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">Hi there,<br>
<br>
this may well fall into a &quot;Grub2 should not be run under Python3&quot;=
<br>
basket, hence not submitting a bug at savannah, however the fact<br>
that my Grub appears to allow me to boot my Dom0 system, but not<br>
boot my Xen DomU-s, has me thinking there&#39;s more to it than that.<br>
<br>
<br>
OK, so I am trying to build an LFS (Linux From Scratch) system that<br>
will serve as a basic Xen Dom0.<br>
<br>
You can see the way things have been compiled, including my UEFI-aware<br>
Grub, here (Very much a WIP)<br>
<br>
=C2=A0 <a href=3D"http://youvegotbuckleys.org.nz/LFS/LFS-BOOK.html" rel=3D"=
noreferrer noreferrer" target=3D"_blank">http://youvegotbuckleys.org.nz/LFS=
/LFS-BOOK.html</a><br>
<br>
<br>
Suffice it to say that the LFS Grub boots either of the two<br>
UEFI enties (non-Xen and Dom0) I have so as to bring up the<br>
system.<br>
<br>
<br>
I also have a couple of VBD-backed DomU-s that I can bring up,<br>
using the pygrub from either an Ubuntu 1404, or a Centos 6.10<br>
with Xen4Centos, Dom0.<br>
<br>
When I come to try and have my LFS Xen&#39;s pygrub boot the VBD-backed<br>
DomU, I get errors of the form<br>
<br>
<br>
# cat /mnt/var/log/xen/bootloader.4.log<br>
Using &lt;class &#39;grub.GrubConf.Grub2ConfigFile&#39;&gt; to parse /boot/=
grub/grub.cfg<br>
Traceback (most recent call last):<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 928, in &lt;module&gt=
;<br>
=C2=A0 =C2=A0 raise RuntimeError(&quot;Unable to find partition containing =
kernel&quot;)<br>
RuntimeError: Unable to find partition containing kernel<br>
<br>
I originally thought that this might be down to my using a Xen<br>
source from the Xen Git repo that was in beyond 4.12 (which I<br>
needed so to get a Xen that was happy with just Python3. See<br>
=C2=A0<a href=3D"https://lists.xenproject.org/archives/html/xen-devel/2019-=
04/msg00996.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://l=
ists.xenproject.org/archives/html/xen-devel/2019-04/msg00996.html</a><br>
) and had prhaps had tripped over a regression, as that error used<br>
to be a problem with Xen (if you go back far enough).<br>
<br>
<br>
However I have since tracked down my problem to the pygrub, in<br>
that if I point pygrub to the start of the partition in the VBD<br>
that has the grub.cfg in it, I see the following failure to parse<br>
the config file:<br>
<br>
<br>
bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=3D1048576<br>
--list-entries /dev/vg_xen_vbds/lv_4g_02<br>
Using &lt;class &#39;grub.GrubConf.Grub2ConfigFile&#39;&gt; to parse /boot/=
grub/grub.cfg<br>
Traceback (most recent call last):<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 907, in &lt;module&gt=
;<br>
=C2=A0 =C2=A0 chosencfg =3D run_grub(file, entry, fs, incfg[&quot;args&quot=
;])<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 625, in run_grub<br>
=C2=A0 =C2=A0 g =3D Grub(file, fs)<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 249, in __init__<br>
=C2=A0 =C2=A0 self.read_config(file, fs)<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 460, in read_config<b=
r>
=C2=A0 =C2=A0 self.cf.parse(buf)<br>
=C2=A0 File &quot;/usr/lib/python3.7/site-packages/grub/GrubConf.py&quot;, =
line 376, in parse<br>
=C2=A0 =C2=A0 lines =3D buf.split(&quot;\n&quot;)<br>
TypeError: a bytes-like object is required, not &#39;str&#39;<br>
<br>
<br>
whereas if I do the same with the pygrub from the CentOs6.10/Xen4Centos<br>
environment, I see<br>
<br>
<br>
/usr/bin/pygrub=C2=A0 --debug --offset=3D1048576 --list-entries<br>
/dev/vg_xen_vbds/lv_4g_02<br>
title: Ubuntu<br>
=C2=A0 root: None<br>
=C2=A0 kernel: /boot/vmlinuz-4.4.0-31-generic<br>
=C2=A0 args: root=3D/dev/xvda1 ro=C2=A0 quiet splash $vt_handoff<br>
=C2=A0 initrd: /boot/initrd.img-4.4.0-31-generic<br>
title: Ubuntu, with Linux 4.4.0-31-generic<br>
=C2=A0 root: None<br>
=C2=A0 kernel: /boot/vmlinuz-4.4.0-31-generic<br>
=C2=A0 args: root=3DUUID=3D5556a819-ced8-4864-9e7f-73792570703e ro=C2=A0 qu=
iet<br>
splash $vt_handoff<br>
=C2=A0 initrd: /boot/initrd.img-4.4.0-31-generic<br>
title: Ubuntu, with Linux 4.4.0-31-generic (recovery mode)<br>
=C2=A0 root: None<br>
=C2=A0 kernel: /boot/vmlinuz-4.4.0-31-generic<br>
=C2=A0 args: root=3DUUID=3D5556a819-ced8-4864-9e7f-73792570703e ro recovery=
 nomodeset<br>
=C2=A0 initrd: /boot/initrd.img-4.4.0-31-generic<br>
Using &lt;class &#39;grub.GrubConf.Grub2ConfigFile&#39;&gt; to parse /boot/=
grub/grub.cfg<br>
INFO:root:Ignored directive if<br>
INFO:root:Ignored directive load_env<br>
INFO:root:Ignored directive fi<br>
INFO:root:Ignored directive if<br>
WARNING:root:grub2&#39;s saved_entry/next_entry not supported<br>
INFO:root:Ignored directive save_env<br>
...<br>
<br>
<br>
and it goes on and suceeds.<br>
<br>
Ok, so then I went hunting around for the cause of the error<br>
I was seeing on the LFS system and got pointed towards the<br>
cause being a Pythin2-&gt;3 issue, with the way 3 now differentiates<br>
between strings and bytes.<br>
<br>
<br>
FWIW, I tried making some changes to the GrubConf.py file but only<br>
seemed to see more worms coming out of each can that I opened. The<br>
first of my attempted changes was to try and decode the buffer but<br>
that seems to have moved me off onto another error again, whilst the<br>
second line of attack, where I tried to leave the buffer as &quot;bytes&quo=
t;<br>
whilst altering the operations on it to be &quot;byte-aware&quot; only<br>
compilacted things further.<br>
<br>
The odd things for me is that the same pygrub that can boot my<br>
LFS system doesn&#39;t appear to be failing.<br>
<br>
I present the chnages that I made and the resulting errors from<br>
my attempts to point pygrub at the partition with the grub.cfg<br>
file on here:<br>
<br>
bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=3D1048576<br>
--list-entries /dev/vg_xen_vbds/lv_4g_02<br>
Using &lt;class &#39;grub.GrubConf.Grub2ConfigFile&#39;&gt; to parse /boot/=
grub/grub.cfg<br>
Traceback (most recent call last):<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 907, in &lt;module&gt=
;<br>
=C2=A0 =C2=A0 chosencfg =3D run_grub(file, entry, fs, incfg[&quot;args&quot=
;])<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 625, in run_grub<br>
=C2=A0 =C2=A0 g =3D Grub(file, fs)<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 249, in __init__<br>
=C2=A0 =C2=A0 self.read_config(file, fs)<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 460, in read_config<b=
r>
=C2=A0 =C2=A0 self.cf.parse(buf)<br>
=C2=A0 File &quot;/usr/lib/python3.7/site-packages/grub/GrubConf.py&quot;, =
line 376, in parse<br>
=C2=A0 =C2=A0 lines =3D buf.split(&quot;\n&quot;)<br>
TypeError: a bytes-like object is required, not &#39;str&#39;<br>
<br>
bash-5.0# vim /usr/lib/python3.7/site-packages/grub/GrubConf.py +376<br>
<br>
bash-5.0# diff=C2=A0 GrubConf.py /usr/lib/python3.7/site-packages/grub/Grub=
Conf.py<br>
376c376<br>
&lt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0lines =3D buf.split(&qu=
ot;\n&quot;)<br>
---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0lines =3D buf.decode().=
split(&quot;\n&quot;)<br>
<br>
<br>
bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=3D1048576<br>
--list-entries /dev/vg_xen_vbds/lv_4g_02<br>
Using &lt;class &#39;grub.GrubConf.Grub2ConfigFile&#39;&gt; to parse /boot/=
grub/grub.cfg<br>
INFO:root:Ignored directive if<br>
INFO:root:Ignored directive load_env<br>
INFO:root:Ignored directive fi<br>
INFO:root:Ignored directive if<br>
WARNING:root:grub2&#39;s saved_entry/next_entry not supported<br>
Traceback (most recent call last):<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 907, in &lt;module&gt=
;<br>
=C2=A0 =C2=A0 chosencfg =3D run_grub(file, entry, fs, incfg[&quot;args&quot=
;])<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 625, in run_grub<br>
=C2=A0 =C2=A0 g =3D Grub(file, fs)<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 249, in __init__<br>
=C2=A0 =C2=A0 self.read_config(file, fs)<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 460, in read_config<b=
r>
=C2=A0 =C2=A0 self.cf.parse(buf)<br>
=C2=A0 File &quot;/usr/lib/python3.7/site-packages/grub/GrubConf.py&quot;, =
line 440, in parse<br>
=C2=A0 =C2=A0 setattr(self, self.commands[com], arg_strip)<br>
=C2=A0 File &quot;/usr/lib/python3.7/site-packages/grub/GrubConf.py&quot;, =
line 238,<br>
in _set_default<br>
=C2=A0 =C2=A0 if self._default &lt; 0:<br>
TypeError: &#39;&lt;&#39; not supported between instances of &#39;str&#39; =
and &#39;int&#39;<br>
<br>
<br>
Hmmm?<br>
<br>
So now try going back and try keeping things as &quot;bytes&quot;<br>
for as long as possible<br>
<br>
<br>
bash-5.0# vim /usr/lib/python3.7/site-packages/grub/GrubConf.py +376<br>
<br>
bash-5.0# diff=C2=A0 GrubConf.py /usr/lib/python3.7/site-packages/grub/Grub=
Conf.py<br>
376c376<br>
&lt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0lines =3D buf.split(&qu=
ot;\n&quot;)<br>
---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0lines =3D buf.split(b&q=
uot;\n&quot;)<br>
<br>
bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=3D1048576<br>
--list-entries /dev/vg_xen_vbds/lv_4g_02<br>
Using &lt;class &#39;grub.GrubConf.Grub2ConfigFile&#39;&gt; to parse /boot/=
grub/grub.cfg<br>
Traceback (most recent call last):<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 907, in &lt;module&gt=
;<br>
=C2=A0 =C2=A0 chosencfg =3D run_grub(file, entry, fs, incfg[&quot;args&quot=
;])<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 625, in run_grub<br>
=C2=A0 =C2=A0 g =3D Grub(file, fs)<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 249, in __init__<br>
=C2=A0 =C2=A0 self.read_config(file, fs)<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 460, in read_config<b=
r>
=C2=A0 =C2=A0 self.cf.parse(buf)<br>
=C2=A0 File &quot;/usr/lib/python3.7/site-packages/grub/GrubConf.py&quot;, =
line 388, in parse<br>
=C2=A0 =C2=A0 if l.startswith(&#39;#&#39;):<br>
TypeError: startswith first arg must be bytes or a tuple of bytes, not str<=
br>
<br>
<br>
bash-5.0# vim /usr/lib/python3.7/site-packages/grub/GrubConf.py +388<br>
<br>
bash-5.0# diff=C2=A0 GrubConf.py /usr/lib/python3.7/site-packages/grub/Grub=
Conf.py<br>
376c376<br>
&lt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0lines =3D buf.split(&qu=
ot;\n&quot;)<br>
---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0lines =3D buf.split(b&q=
uot;\n&quot;)<br>
388c388<br>
&lt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if l.startswith(&#39;#&=
#39;):<br>
---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if l.startswith(b&#39;#=
&#39;):<br>
<br>
<br>
bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=3D1048576<br>
--list-entries /dev/vg_xen_vbds/lv_4g_02<br>
Using &lt;class &#39;grub.GrubConf.Grub2ConfigFile&#39;&gt; to parse /boot/=
grub/grub.cfg<br>
Traceback (most recent call last):<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 907, in &lt;module&gt=
;<br>
=C2=A0 =C2=A0 chosencfg =3D run_grub(file, entry, fs, incfg[&quot;args&quot=
;])<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 625, in run_grub<br>
=C2=A0 =C2=A0 g =3D Grub(file, fs)<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 249, in __init__<br>
=C2=A0 =C2=A0 self.read_config(file, fs)<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 460, in read_config<b=
r>
=C2=A0 =C2=A0 self.cf.parse(buf)<br>
=C2=A0 File &quot;/usr/lib/python3.7/site-packages/grub/GrubConf.py&quot;, =
line 392, in parse<br>
=C2=A0 =C2=A0 if l.startswith(&#39;function&#39;):<br>
TypeError: startswith first arg must be bytes or a tuple of bytes, not str<=
br>
<br>
<br>
bash-5.0# vim /usr/lib/python3.7/site-packages/grub/GrubConf.py +392<br>
<br>
<br>
bash-5.0# diff=C2=A0 GrubConf.py /usr/lib/python3.7/site-packages/grub/Grub=
Conf.py<br>
376c376<br>
&lt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0lines =3D buf.split(&qu=
ot;\n&quot;)<br>
---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0lines =3D buf.split(b&q=
uot;\n&quot;)<br>
388c388<br>
&lt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if l.startswith(&#39;#&=
#39;):<br>
---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if l.startswith(b&#39;#=
&#39;):<br>
392c392<br>
&lt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if l.startswith(&#39;fu=
nction&#39;):<br>
---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if l.startswith(b&#39;f=
unction&#39;):<br>
<br>
bash-5.0# /usr/lib/xen/bin/pygrub --debug --offset=3D1048576<br>
--list-entries /dev/vg_xen_vbds/lv_4g_02<br>
Using &lt;class &#39;grub.GrubConf.Grub2ConfigFile&#39;&gt; to parse /boot/=
grub/grub.cfg<br>
Traceback (most recent call last):<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 907, in &lt;module&gt=
;<br>
=C2=A0 =C2=A0 chosencfg =3D run_grub(file, entry, fs, incfg[&quot;args&quot=
;])<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 625, in run_grub<br>
=C2=A0 =C2=A0 g =3D Grub(file, fs)<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 249, in __init__<br>
=C2=A0 =C2=A0 self.read_config(file, fs)<br>
=C2=A0 File &quot;/usr/lib/xen/bin/pygrub&quot;, line 460, in read_config<b=
r>
=C2=A0 =C2=A0 self.cf.parse(buf)<br>
=C2=A0 File &quot;/usr/lib/python3.7/site-packages/grub/GrubConf.py&quot;, =
line 401, in parse<br>
=C2=A0 =C2=A0 title_match =3D re.match(&#39;^menuentry [&quot;\&#39;](.*?)[=
&quot;\&#39;] (.*){&#39;, l)<br>
=C2=A0 File &quot;/usr/lib/python3.7/re.py&quot;, line 173, in match<br>
=C2=A0 =C2=A0 return _compile(pattern, flags).match(string)<br>
TypeError: cannot use a string pattern on a bytes-like object<br>
<br>
<br>
Hmmm?<br>
<br>
This looks like something a bit harder to transpose into<br>
a &quot;bytes&quot; paradigm.<br>
<br>
Any ideas as to why my pythin3 Grub works in some cases but not<br>
in others?<br>
<br>
Kevin Buckley.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000b60704058e30dcbb--

