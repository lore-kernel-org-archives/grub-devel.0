Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nPcwN-0005jb-MS
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2022 23:19:47 -0500
Received: from eggs.gnu.org ([209.51.188.92]:56666)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <robert@leblancnet.us>)
 id 1nPcwM-0005jJ-Kp
 for grub-devel@gnu.org; Wed, 02 Mar 2022 23:19:46 -0500
Received: from [2a00:1450:4864:20::335] (port=52989
 helo=mail-wm1-x335.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <robert@leblancnet.us>)
 id 1nPcwK-0004EQ-1y
 for grub-devel@gnu.org; Wed, 02 Mar 2022 23:19:46 -0500
Received: by mail-wm1-x335.google.com with SMTP id r65so2403660wma.2
 for <grub-devel@gnu.org>; Wed, 02 Mar 2022 20:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=leblancnet-us.20210112.gappssmtp.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=MmhRn81zAHQmoMQKypHvII9fjS+IicCVVoOsVs0xYls=;
 b=ieg+mAbsH5A0RX90SvYAB7F2IMIJrjRRDnoR3JhpDDHoZKSrFjd8rp9NQUxr/sASur
 PQASo7OcPMqjvUm/o2UM3Lh5FKt0z4Tg06cCkq90Ozak532dH10R+nY/1hvsw1T+chCX
 xoJqoiqxNfpeqP7GghDmkCqeB6DFtbcJ5h8svHTJufM4w6+dRl9q8JFcyAFIJHLGzXJV
 q8j17aMhmAzGVwntD7J9+ow/AJTmOY33dd6RYSQKbNsulz5r4aDDfVFHcJumh5abfbWn
 9ub4bFNt031R/S94ZCMG7amzkCs1cRlbdxVlL6frz/wuIikocM2qmEkukted3pqAZwzJ
 1Alg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=MmhRn81zAHQmoMQKypHvII9fjS+IicCVVoOsVs0xYls=;
 b=kQ29UoufFjHjeiTiESliBF803fqeQ0OPRZGyn34XJfSwbcoEZTVkg5EeNrRKLzLLKI
 Zh41GFL+scllvlGthf26W0rfUu1alROou802CmL0/nuK6190eMN9uouBy10ah4XG/Wm7
 O6Au8U56VITl6kVaRyd6BUq3JQq/vqTVXsZm+BSnnCnN3t1aK+6kfin/oOB1wSRwfu9o
 9zelGphhQKst59YrAdm6Y/dKjcOhN7jGDBazy9BXaGvvvJnRIWfug1NGIrTkJq7H8ExM
 EnUDPvRBFxQILmKjiZzH9KqCB7+ELwlW7349xOfO9Kith5eKaoGp3Bo1OQBsFscdZljZ
 zPfg==
X-Gm-Message-State: AOAM531BRz/aivaYFDsY4KnI3YuXToOPO0KHmWA9cTQ52cIpk8s2UlGx
 VSw7cuwJItgC6mZFjffcMnrcbimtVea3uuUxSk5vXf14vPiasw==
X-Google-Smtp-Source: ABdhPJztqjX+C0qP2BIyqaZx2e1C1J1yaWbh6Nw4fEsZpIAKv0TUPVAGHraUmhFSgdTjMD1pxlwuvcvorW0lQvnr8+U=
X-Received: by 2002:a05:600c:1c9c:b0:386:f4ed:3f59 with SMTP id
 k28-20020a05600c1c9c00b00386f4ed3f59mr2073375wms.27.1646281181269; Wed, 02
 Mar 2022 20:19:41 -0800 (PST)
MIME-Version: 1.0
References: <CAANLjFqHOKWZWdtjwgAs0aq2hmU5bHWRJy2-mL2uusnXxuPdtw@mail.gmail.com>
In-Reply-To: <CAANLjFqHOKWZWdtjwgAs0aq2hmU5bHWRJy2-mL2uusnXxuPdtw@mail.gmail.com>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Wed, 2 Mar 2022 21:19:30 -0700
Message-ID: <CAANLjFp2hngL6uNvaA_jiNjL75JhY8GZris57PtXdpuFF0Bztg@mail.gmail.com>
Subject: Re: GRUB PXE not requesting formatted configs automatically
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000002a38305d948b563"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::335
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=robert@leblancnet.us; helo=mail-wm1-x335.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, HTML_MESSAGE=0.001, PDS_HP_HELO_NORDNS=0.659,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Mar 2022 04:19:46 -0000

--00000000000002a38305d948b563
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

For anyone stumbling on this I made some progress. Apparently the version
of GRUB that ships with Ubuntu 18.04 is way too old for this feature (2.02)
and the feature was not included until 2.06 which Ubuntu 22.04 will have.
So I built GRUB from source, but the bootstrap was failing, so I used the
HTTPS URL for the gnulib GIT repo instead and then Python2 wasn't installed
and so I had to set up alternatives for `python` but the PYTHON environment
could have been used. Only issue now is that `terminal_input at keyboard`
gets wonky when I try to load the Dvorak layout. The keys register fine at
first, but every couple of keystrokes it takes an additional keystroke to
register the key. By the end of one command you have to press the key 10
times or more for the key to register. This is a KVM machine and adding `ou=
tb
0x64 0x60; outb 0x60 0x64` right after the `terminal_input` line seems to
have resolved it as mentioned in [1], but I don't know yet if it's a
global fix or will mess up other machines.

```
diff --git a/bootstrap b/bootstrap
index 5b08e7e2d..031784582 100755
--- a/bootstrap
+++ b/bootstrap
@@ -47,7 +47,7 @@ PERL=3D"${PERL-perl}"

 me=3D$0

-default_gnulib_url=3Dgit://git.sv.gnu.org/gnulib
+default_gnulib_url=3Dhttps://git.savannah.gnu.org/git/gnulib.git

 usage() {
   cat <<EOF
```
`sudo update-alternatives --install /usr/bin/python python
/usr/bin/python3.6 20`

[1] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D741464
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1


On Fri, Feb 25, 2022 at 4:31 PM Robert LeBlanc <robert@leblancnet.us> wrote=
:

> I've been struggling with getting GRUB PXE to request the automatic list
> of config files, but nothing is working (I'm sniffing the network traffic=
).
> I can get GRUB to load the config just fine if I specify
> ```
> configfile (tftp,192.168.100.10)/grub.cfg/$net_pxe_mac
> ```
> in an embedded config file. I'm using proxyDHCP so I have to embed the
> target here instead of leveraging $net_default_server or
> $net_pxe_next_server which have the DHCP server listed.
>
> After grub loads the modules from TFTP, it immediately jumps to loading
> `/boot/grub/grub.cfg` and not the list specified in the documentation [1]
> as
> ```
> =E2=80=98(FWPATH)=E2=80=99/grub.cfg-7726a678-7fc0-4853-a4f6-c85ac36a120a
> =E2=80=98(FWPATH)=E2=80=99/grub.cfg-52-54-00-ec-33-81
> =E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A000082
> =E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A00008
> =E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A0000
> =E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A000
> =E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A00
> =E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A0
> =E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A
> =E2=80=98(FWPATH)=E2=80=99/grub.cfg-0
> =E2=80=98(FWPATH)=E2=80=99/grub.cfg
> ```
> According to a comment in `main.c`, it appears that it only tries this
> code path when entering normal mode from rescue mode. I've tried typing
> `normal` from the GRUB command line without any luck. I've set `debug=3Da=
ll`
> and I don't get any messages from `net.c` and only `disk.c` saying that
> `Opening 'tftp,192.168.100.10' failed`.
>
> I'm at a loss here and hope someone can shed some light since my searchin=
g
> is turning up empty.
>
> Thank you,
> Robert LeBlanc
>
> [1] https://www.gnu.org/software/grub/manual/grub/grub.html#Network
> ----------------
> Robert LeBlanc
> PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1
>

--00000000000002a38305d948b563
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">For anyone stumbling on this I made some progress. Apparen=
tly the version of GRUB that ships with Ubuntu 18.04 is way too old for thi=
s=C2=A0feature (2.02) and the feature was not included=C2=A0until 2.06 whic=
h Ubuntu 22.04 will have. So I built=C2=A0GRUB from source, but the bootstr=
ap was failing, so I used the HTTPS URL for the gnulib GIT repo instead and=
 then Python2 wasn&#39;t installed and so I had to set up alternatives for =
`python` but the PYTHON environment could have been used. Only issue now is=
 that `terminal_input at keyboard` gets wonky when I try to load the Dvorak=
 layout. The keys register fine at first, but every couple of keystrokes it=
 takes an additional keystroke to register the key. By the end of one comma=
nd you have to press the key 10 times or more for the key to register. This=
 is a KVM machine and adding=C2=A0`<font face=3D"monospace">outb 0x64 0x60;=
 outb 0x60 0x64</font>`<font face=3D"arial, sans-serif">=C2=A0right after t=
he `terminal_input` line seems to have resolved it as mentioned in [1], but=
 I don&#39;t know yet if it&#39;s a global=C2=A0fix or will mess up other m=
achines.</font><br>
<br><font face=3D"monospace">```</font><div><font face=3D"monospace">diff -=
-git a/bootstrap b/bootstrap<br>index 5b08e7e2d..031784582 100755<br>--- a/=
bootstrap<br>+++ b/bootstrap<br>@@ -47,7 +47,7 @@ PERL=3D&quot;${PERL-perl}=
&quot;<br><br>=C2=A0me=3D$0<br><br>-default_gnulib_url=3Dgit://<a href=3D"h=
ttp://git.sv.gnu.org/gnulib">git.sv.gnu.org/gnulib</a><br>+default_gnulib_u=
rl=3D<a href=3D"https://git.savannah.gnu.org/git/gnulib.git">https://git.sa=
vannah.gnu.org/git/gnulib.git</a><br><br>=C2=A0usage() {<br>=C2=A0 =C2=A0ca=
t &lt;&lt;EOF<br></font><div><div dir=3D"ltr" class=3D"gmail_signature" dat=
a-smartmail=3D"gmail_signature"><font face=3D"monospace">```</font></div><d=
iv dir=3D"ltr" class=3D"gmail_signature" data-smartmail=3D"gmail_signature"=
><font face=3D"monospace">`<span style=3D"color:rgb(0,0,0)">sudo update-alt=
ernatives --install /usr/bin/python python /usr/bin/python3.6 20`</span></f=
ont></div><div dir=3D"ltr" class=3D"gmail_signature" data-smartmail=3D"gmai=
l_signature"><font face=3D"monospace"><span style=3D"color:rgb(0,0,0)"><br>=
</span></font></div><div dir=3D"ltr" class=3D"gmail_signature" data-smartma=
il=3D"gmail_signature"><font face=3D"monospace"><span style=3D"color:rgb(0,=
0,0)">[1]=C2=A0</span></font><a href=3D"https://bugs.debian.org/cgi-bin/bug=
report.cgi?bug=3D741464">https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=
=3D741464</a></div><div dir=3D"ltr" class=3D"gmail_signature" data-smartmai=
l=3D"gmail_signature"><font face=3D"monospace">----------------</font><br>R=
obert LeBlanc<br>PGP Fingerprint 79A2 9CA4 6CC4 45DD A904 =C2=A0C70E E654 3=
BB2 FA62 B9F1</div></div><br></div></div><br><div class=3D"gmail_quote"><di=
v dir=3D"ltr" class=3D"gmail_attr">On Fri, Feb 25, 2022 at 4:31 PM Robert L=
eBlanc &lt;<a href=3D"mailto:robert@leblancnet.us">robert@leblancnet.us</a>=
&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div=
 dir=3D"ltr">I&#39;ve been struggling with getting GRUB PXE to request the =
automatic list of config files, but nothing is working (I&#39;m sniffing th=
e network traffic). I can get GRUB to load the config just fine if I specif=
y<br>```<div>configfile (tftp,192.168.100.10)/grub.cfg/$net_pxe_mac</div><d=
iv>```</div><div>in an embedded=C2=A0config file. I&#39;m using proxyDHCP s=
o I have to embed the target here instead of leveraging=C2=A0$net_default_s=
erver or $net_pxe_next_server which have the DHCP server listed.</div><div>=
<br></div><div>After grub loads the modules from TFTP, it immediately=C2=A0=
jumps to loading `/boot/grub/grub.cfg` and not the list specified in the do=
cumentation [1] as=C2=A0<br>```</div><div>=E2=80=98(FWPATH)=E2=80=99/grub.c=
fg-7726a678-7fc0-4853-a4f6-c85ac36a120a<br>=E2=80=98(FWPATH)=E2=80=99/grub.=
cfg-52-54-00-ec-33-81<br>=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A000082<br>=
=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A00008<br>=E2=80=98(FWPATH)=E2=80=99/g=
rub.cfg-0A0000<br>=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A000<br>=E2=80=98(FW=
PATH)=E2=80=99/grub.cfg-0A00<br>=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A0<br>=
=E2=80=98(FWPATH)=E2=80=99/grub.cfg-0A<br>=E2=80=98(FWPATH)=E2=80=99/grub.c=
fg-0<br>=E2=80=98(FWPATH)=E2=80=99/grub.cfg<br></div><div>```</div><div>Acc=
ording to a comment in `main.c`, it appears that it only tries this code pa=
th when entering normal mode from rescue mode. I&#39;ve tried typing `norma=
l` from the GRUB command line without any luck. I&#39;ve set `debug=3Dall` =
and I don&#39;t get any messages from `net.c` and only `disk.c` saying that=
 `Opening &#39;tftp,192.168.100.10&#39; failed`.</div><div><br></div><div>I=
&#39;m at a loss here and hope someone can shed some light since my searchi=
ng is turning up empty.</div><div><br></div><div>Thank you,</div><div>Rober=
t LeBlanc</div><div><br></div><div>[1]=C2=A0<a href=3D"https://www.gnu.org/=
software/grub/manual/grub/grub.html#Network" target=3D"_blank">https://www.=
gnu.org/software/grub/manual/grub/grub.html#Network</a><br clear=3D"all"><d=
iv><div dir=3D"ltr">----------------<br>Robert LeBlanc<br>PGP Fingerprint 7=
9A2 9CA4 6CC4 45DD A904 =C2=A0C70E E654 3BB2 FA62 B9F1</div></div></div></d=
iv>
</blockquote></div>

--00000000000002a38305d948b563--

