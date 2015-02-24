Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQDdr-0001wX-Qm
	for mharc-grub-devel@gnu.org; Tue, 24 Feb 2015 06:27:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56093)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YQDdo-0001w2-C0
	for grub-devel@gnu.org; Tue, 24 Feb 2015 06:27:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YQDdm-0005dc-Ur
	for grub-devel@gnu.org; Tue, 24 Feb 2015 06:27:04 -0500
Received: from mail-wg0-x22a.google.com ([2a00:1450:400c:c00::22a]:38377)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YQDdm-0005dW-Im
	for grub-devel@gnu.org; Tue, 24 Feb 2015 06:27:02 -0500
Received: by wgha1 with SMTP id a1so4594040wgh.5
	for <grub-devel@gnu.org>; Tue, 24 Feb 2015 03:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:from:date:message-id:subject:to
	:content-type; bh=kwxJoZJcAdUo9hNbe9t4Im2clSTZFs5y71ry8yQzrwE=;
	b=hmtiKRP9F9K4qdv37z+BEScUFaFE1Dlh40ZWjWsurOVwTw1cCBKzGIx6gTxsm5a+hD
	CM3Ozl1kM705lljINlTV1uAncDuWa7r+whY32i5qwaytdL6JjOMDsVbORrbsw6sRibbw
	EG++2OQdZzegID6cdcE7vfdrEcJxwoyVBy1EfHnROZfcnrY1eIqbkK+NoxcrPuYTnnkj
	dgiuc7IOB0HhfST7nn/sLNwU04LhP5cIvoYzUvaIWOldsV8QALW06fnx7ZFn3EnrJ1u3
	hLw+Oyov04V2gsrPXZkKPrPSYIyA2Idx+/ISDbFoz4qGCcQR7/s8yehngAqgNd+kVmsi
	V9fA==
X-Received: by 10.180.108.199 with SMTP id hm7mr29222254wib.5.1424777221304;
	Tue, 24 Feb 2015 03:27:01 -0800 (PST)
MIME-Version: 1.0
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 24 Feb 2015 11:27:00 +0000
Message-ID: <CAEaD8JOb4eVQRa+o6Fq0qVTqRsvKb5dFJ=Oa4wb1o-Nbss7hNw@mail.gmail.com>
Subject: Re: Image scaling performance
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=e89a8f3bae5d290d7f050fd3ccc4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22a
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
X-List-Received-Date: Tue, 24 Feb 2015 11:27:05 -0000

--e89a8f3bae5d290d7f050fd3ccc4
Content-Type: multipart/alternative; boundary=e89a8f3bae5d290d7a050fd3ccc2

--e89a8f3bae5d290d7a050fd3ccc2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le Tue Feb 24 2015 at 11:01:03 AM, Michael Zimmermann <
sigmaepsilon92@gmail.com> a =C3=A9crit :

> the function seems to use __aeabi_uidiv. I'm not sure if this is a sw
> or hw implementation.
>
software. Try attached patch

> Full code:
> ASM: http://pastebin.com/FnPRZt1H
> pseudo-C <http://pastebin.com/FnPRZt1Hpseudo-C>:
> http://pastebin.com/dH3YBk46
>
> On Tue, Feb 24, 2015 at 10:51 AM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> > Did you try to look at ASM of the function in question? Do you compile =
to
> > thumb? Multiplication sometimes generates function calls in thumb. Try
> > marking the scaling function as arm explicitly
> >
> > Le 2015-02-24 10:39, "Michael Zimmermann" <sigmaepsilon92@gmail.com> a
> =C3=A9crit
> > :
> >>
> >> Any ideas what could slow down the image scaling algorithm?
> >> The only reasons I could think of would either be slow memory or some
> >> compiler problems. Since my Ram is mapped cachable I don't think the
> >> RAM is too slow.
> >>
> >> I even forces using the Nearest neighbor algorithm already. It speeds
> >> things up a lot but it's not as fast as you'd expect.
> >>
> >> Some technical info:
> >> ARMv7
> >> Linaro GCC 4.9
> >> MMU setup is done by the previous bootloader(I disabled GRUB's (uboot)
> >> MMU setup - it prooved to be faster)
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--e89a8f3bae5d290d7a050fd3ccc2
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote">Le=C2=A0Tue Feb 24 2015=
 at 11:01:03 AM, Michael Zimmermann &lt;<a href=3D"mailto:sigmaepsilon92@gm=
ail.com">sigmaepsilon92@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">the function seems to use __aeabi_uidiv. I&#39;m not s=
ure if this is a sw<br>
or hw implementation.<br></blockquote><div>software. Try attached patch<spa=
n style=3D"font-size:13.1999998092651px">=C2=A0</span></div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">
Full code:<br>
ASM: <a href=3D"http://pastebin.com/FnPRZt1Hpseudo-C" target=3D"_blank">htt=
p://pastebin.com/FnPRZt1H<br>
pseudo-C</a>: <a href=3D"http://pastebin.com/dH3YBk46" target=3D"_blank">ht=
tp://pastebin.com/dH3YBk46</a><br>
<br>
On Tue, Feb 24, 2015 at 10:51 AM, Vladimir &#39;phcoder&#39; Serbinenko<br>
&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.co=
m</a>&gt; wrote:<br>
&gt; Did you try to look at ASM of the function in question? Do you compile=
 to<br>
&gt; thumb? Multiplication sometimes generates function calls in thumb. Try=
<br>
&gt; marking the scaling function as arm explicitly<br>
&gt;<br>
&gt; Le 2015-02-24 10:39, &quot;Michael Zimmermann&quot; &lt;<a href=3D"mai=
lto:sigmaepsilon92@gmail.com" target=3D"_blank">sigmaepsilon92@gmail.com</a=
>&gt; a =C3=A9crit<br>
&gt; :<br>
&gt;&gt;<br>
&gt;&gt; Any ideas what could slow down the image scaling algorithm?<br>
&gt;&gt; The only reasons I could think of would either be slow memory or s=
ome<br>
&gt;&gt; compiler problems. Since my Ram is mapped cachable I don&#39;t thi=
nk the<br>
&gt;&gt; RAM is too slow.<br>
&gt;&gt;<br>
&gt;&gt; I even forces using the Nearest neighbor algorithm already. It spe=
eds<br>
&gt;&gt; things up a lot but it&#39;s not as fast as you&#39;d expect.<br>
&gt;&gt;<br>
&gt;&gt; Some technical info:<br>
&gt;&gt; ARMv7<br>
&gt;&gt; Linaro GCC 4.9<br>
&gt;&gt; MMU setup is done by the previous bootloader(I disabled GRUB&#39;s=
 (uboot)<br>
&gt;&gt; MMU setup - it prooved to be faster)<br>
&gt;&gt;<br>
&gt;&gt; ______________________________<u></u>_________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel=
@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" targ=
et=3D"_blank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-devel</a><=
br>
&gt;<br>
&gt;<br>
&gt; ______________________________<u></u>_________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-devel</a><br=
>
&gt;<br>
<br>
______________________________<u></u>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-devel</a><br>
</blockquote></div></div>

--e89a8f3bae5d290d7a050fd3ccc2--
--e89a8f3bae5d290d7f050fd3ccc4
Content-Type: text/x-patch; charset=US-ASCII; name="scale.diff"
Content-Disposition: attachment; filename="scale.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: 14bbb5708fd6ff87a291

ZGlmZiAtLWdpdCBhL2dydWItY29yZS92aWRlby9iaXRtYXBfc2NhbGUuYyBiL2dydWItY29yZS92
aWRlby9iaXRtYXBfc2NhbGUuYwppbmRleCAwYjkzZDAyLi4xYzcxOTVmIDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvdmlkZW8vYml0bWFwX3NjYWxlLmMKKysrIGIvZ3J1Yi1jb3JlL3ZpZGVvL2JpdG1h
cF9zY2FsZS5jCkBAIC0zNjYsMjIgKzM2NiwzMiBAQCBzY2FsZV9ubiAoc3RydWN0IGdydWJfdmlk
ZW9fYml0bWFwICpkc3QsIHN0cnVjdCBncnViX3ZpZGVvX2JpdG1hcCAqc3JjKQogICAvKiBieXRl
c19wZXJfcGl4ZWwgaXMgdGhlIHNhbWUgZm9yIGJvdGggc3JjIGFuZCBkc3QuICovCiAgIHVuc2ln
bmVkIGJ5dGVzX3Blcl9waXhlbCA9IGRzdC0+bW9kZV9pbmZvLmJ5dGVzX3Blcl9waXhlbDsKIAot
ICB1bnNpZ25lZCBkeTsKLSAgZm9yIChkeSA9IDA7IGR5IDwgZGg7IGR5KyspCisgIHVuc2lnbmVk
IGR5LCBzeSwgeXN0ZXAsIHlmcmFjLCB5b3ZlcjsKKyAgdW5zaWduZWQgZHgsIHN4LCB4c3RlcCwg
eGZyYWMsIHhvdmVyOworICB5c3RlcCA9IHN3IC8gZHc7CisgIHlvdmVyID0gc3cgJSBkdzsKKyAg
eHN0ZXAgPSBzaCAvIGRoOworICB4b3ZlciA9IHNoICUgZGg7CisKKyAgZm9yIChkeSA9IDAsIHN5
ID0gMDsgZHkgPCBkaDsgZHkrKywgc3kgKz0geXN0ZXAsIHlmcmFjICs9IHlvdmVyKQogICAgIHsK
ICAgICAgIHVuc2lnbmVkIGR4OwotICAgICAgZm9yIChkeCA9IDA7IGR4IDwgZHc7IGR4KyspCisg
ICAgICBpZiAoeWZyYWMgPiBkdykKKwl7CisJICB5ZnJhYyAtPSBkdzsKKwkgIHN5Kys7CisJfQor
ICAgICAgZm9yIChkeCA9IDAsIHN4ID0gMDsgZHggPCBkdzsgZHgrKywgc3ggKz0geHN0ZXAsIHhm
cmFjICs9IHhvdmVyKQogICAgICAgICB7CiAgICAgICAgICAgZ3J1Yl91aW50OF90ICpkcHRyOwog
ICAgICAgICAgIGdydWJfdWludDhfdCAqc3B0cjsKLSAgICAgICAgICB1bnNpZ25lZCBzeDsKLSAg
ICAgICAgICB1bnNpZ25lZCBzeTsKICAgICAgICAgICB1bnNpZ25lZCBjb21wOwogCi0gICAgICAg
ICAgLyogQ29tcHV0ZSB0aGUgc291cmNlIGNvb3JkaW5hdGUgdGhhdCB0aGUgZGVzdGluYXRpb24g
Y29vcmRpbmF0ZQotICAgICAgICAgICAgIG1hcHMgdG8uICBOb3RlOiBzeC9zdyA9IGR4L2R3ICA9
PiAgc3ggPSBzdypkeC9kdy4gKi8KLSAgICAgICAgICBzeCA9IHN3ICogZHggLyBkdzsKLSAgICAg
ICAgICBzeSA9IHNoICogZHkgLyBkaDsKKwkgIGlmICh4ZnJhYyA+IGRoKQorCSAgICB7CisJICAg
ICAgeGZyYWMgLT0gZGg7CisJICAgICAgc3grKzsKKwkgICAgfQogCiAgICAgICAgICAgLyogR2V0
IHRoZSBhZGRyZXNzIG9mIHRoZSBwaXhlbHMgaW4gc3JjIGFuZCBkc3QuICovCiAgICAgICAgICAg
ZHB0ciA9IGRkYXRhICsgZHkgKiBkc3RyaWRlICsgZHggKiBieXRlc19wZXJfcGl4ZWw7Cg==
--e89a8f3bae5d290d7f050fd3ccc4--

