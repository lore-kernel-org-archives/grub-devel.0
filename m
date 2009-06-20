Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHoGv-0001l0-9J
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 20:17:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHoGt-0001kh-7d
	for grub-devel@gnu.org; Fri, 19 Jun 2009 20:17:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHoGn-0001kE-Hu
	for grub-devel@gnu.org; Fri, 19 Jun 2009 20:17:25 -0400
Received: from [199.232.76.173] (port=45157 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHoGn-0001kB-CH
	for grub-devel@gnu.org; Fri, 19 Jun 2009 20:17:21 -0400
Received: from mail-bw0-f227.google.com ([209.85.218.227]:33823)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MHoGm-0003JA-6O
	for grub-devel@gnu.org; Fri, 19 Jun 2009 20:17:20 -0400
Received: by bwz27 with SMTP id 27so45199bwz.42
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 17:17:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=6w/Utk4JnH9P7qra7ezkkRz0TcqrYpb0GkiG2eDC3w4=;
	b=SDrZhCGhYLH9kZNY6xSQ8c30O6y/gZsoW02eHoPJVZz+7IK9wNP/qM8EbNMZ9LxIn1
	Niskdc6mRC1YM5AKrZDPeCZxPy/nTURaAeyoBnbaONqAIQLTnNVDpmGp5ObIn/ZXBi3K
	T4bvqKfpSysLeSYpaa51aHM+TvjhUTrYey/m0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=dHwmkzobpPFIEfOQZD+YX+0D4sNm43M+/RbiRV6MHi14q3jpHopMM+DPZ3N+uG4Xkz
	e6YAg9ZiuLkk40DQSeIcuw0eL3azCXG0tXL/6DRropZK1E5e5PzK4J4AA4rAqs5PcjPh
	elX9Y4cKjvZu6sJcSgC1IDPYOzqAm15h+Krqg=
MIME-Version: 1.0
Received: by 10.204.116.69 with SMTP id l5mr3104506bkq.102.1245457037502; Fri, 
	19 Jun 2009 17:17:17 -0700 (PDT)
In-Reply-To: <20090619231336.GC7064@pina.cat>
References: <20090616214709.GA31314@pina.cat>
	<d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090617202913.GA4085@pina.cat> <20090618133828.GA20069@thorin>
	<d7ead6de0906180745j8349ce5idd0d5aefeb84acc8@mail.gmail.com>
	<20090618210736.GB20132@pina.cat>
	<d7ead6de0906191022k75e2d8b1y6c97db5561873438@mail.gmail.com>
	<20090619231336.GC7064@pina.cat>
Date: Sat, 20 Jun 2009 02:17:16 +0200
Message-ID: <d7ead6de0906191717s767be8aweb72241c2f859363@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016e6d460b84dbfe0046cbc90d9
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fw: gettext support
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
X-List-Received-Date: Sat, 20 Jun 2009 00:17:27 -0000

--0016e6d460b84dbfe0046cbc90d9
Content-Type: multipart/alternative; boundary=0016e6d460b84dbfd6046cbc90d7

--0016e6d460b84dbfd6046cbc90d7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sat, Jun 20, 2009 at 1:13 AM, Carles Pina i Estany <carles@pina.cat>wrote:

>
> Hi,
>
> On Jun/19/2009, Vladimir 'phcoder' Serbinenko wrote:
> > On Thu, Jun 18, 2009 at 11:07 PM, Carles Pina i Estany <carles@pina.cat
> >wrote:
> >
> > >
> > > Hi,
> > >
> > > On Jun/18/2009, Vladimir 'phcoder' Serbinenko wrote:
> > >
> > > > If you want I'll add compilation po to mo to build system.
> > >
> > > this would be very nice and speed up the process :-)
> > >
> > > As it's written in the TODO in grub/po, we need:
> > >
> > > -Compile all .po to .mo (msgfmt $LANG.po -o $LANG.mo) (during the make
> > > of Grub?)
> > >
> > > -Copy to /usr/share/locale/$LANG/LC_MESSAGES/grub.mo (or
> > >  /usr/local/share/locale/$LANG/LC_MESSAGES/..., so $prefix...)
> > > ((Well, now with the last changes I suggest to copy *.mo to
> > > $prefix/locale/ :-) ))
> >
> > In my git repository you can find a possible way how to do it (branch
>
> Could you send the details of your git repository? (I don't have it
> handy)

To recieve the branch for-carles initially you do:
 git clone git://repo.or.cz/grub2/phcoder.git
  cd phcoder/
 git checkout -b for-carles origin/for-carles
Later to update do:
git pull
Alternatively you find the attached patch

>
>
> > for-carles). There is a possibility with minimal modification to copy
>
> thanks :-)
>
> > languages to both ls /usr/local/lib/grub/<platform>/ and $prefix like
> it's
> > the case with modules. It still needs work because I haven't updated non
> > i386-pc scripts yet and because putting to lib/grub/platform is
> > inappropriate. But you can already get the idea Would it be ok if it will
> go
> > to /usr/local/share/grub and $prefix/locale ? Can you make gettext in
> > utilities to use /usr/local/share/grub/$LANG.mo
>
> As far as I remember, gettext utilities uses a shell variable to search
> for the .mo file (or to the directory where the .mo file is located). So
> yes, we could test if /usr/locale/share/grub exists and failback to
> /usr/share/locale/grub, etc.
> (I can do something like this during the weekend)
>
> > > -Make uptrans should execute:
> > > uptrans:
> > >       xgettext -k_ -LC -o - `find "$(srcdir)/" -name '*.c'` -o
> po/grub.pot
> > >       xgettext -k_ -Lshell -o - $(GRUBD)/* -j -o po/grub.pot
> > >
> > This will need to be adjusted to use DISTLIST
>
> I leave it to you since I'm not familiar with DISTLIST, etc.
>
ok. Remember  to pull the updates

>
> > > (first line generates the new po template from the *.c files and otehr
> > > one from the grub.d scripts)
> > >
> > > Then we have other things to do, like be sure that the scripts that
> > > generates grub.cfg are using the appropiate location of the files. For
> > > example, 10_linux.d is using $eval_gettext, and the system has the
> > > grub-gettext_lib.in that setups some paths and includes gettext.sh
> (this
> > > is a generic script that comes with gettext-base package).
> > >
> > > Maybe we can, now (next days) add gettext support in Grub booting time
> > > and then to the scripts?
> > >
> > Works for me
>
> ok. I think that adding Gettext to Grub is not a very BIG patch itself,
> but it touches many places (Grub itself, Scripts, building system) that
> makes difficult to prepare only one patch for everything.
>
Make several patches. It's  also much better for review and goes faster

>
> --
> Carles Pina i Estany
>        http://pinux.info
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--0016e6d460b84dbfd6046cbc90d7
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Sat, Jun 20, 2009 at 1:13 AM, Carles =
Pina i Estany <span dir=3D"ltr">&lt;carles@pina.cat&gt;</span> wrote:<br><b=
lockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 20=
4, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
Hi,<br>
<div class=3D"im"><br>
On Jun/19/2009, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; On Thu, Jun 18, 2009 at 11:07 PM, Carles Pina i Estany &lt;carles@pina=
.cat&gt;wrote:<br>
&gt;<br>
&gt; &gt;<br>
&gt; &gt; Hi,<br>
&gt; &gt;<br>
&gt; &gt; On Jun/18/2009, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; &gt;<br>
&gt; &gt; &gt; If you want I&#39;ll add compilation po to mo to build syste=
m.<br>
&gt; &gt;<br>
&gt; &gt; this would be very nice and speed up the process :-)<br>
&gt; &gt;<br>
&gt; &gt; As it&#39;s written in the TODO in grub/po, we need:<br>
&gt; &gt;<br>
&gt; &gt; -Compile all .po to .mo (msgfmt $LANG.po -o $LANG.mo) (during the=
 make<br>
&gt; &gt; of Grub?)<br>
&gt; &gt;<br>
&gt; &gt; -Copy to /usr/share/locale/$LANG/LC_MESSAGES/grub.mo (or<br>
&gt; &gt; =A0/usr/local/share/locale/$LANG/LC_MESSAGES/..., so $prefix...)<=
br>
&gt; &gt; ((Well, now with the last changes I suggest to copy *.mo to<br>
&gt; &gt; $prefix/locale/ :-) ))<br>
&gt;<br>
&gt; In my git repository you can find a possible way how to do it (branch<=
br>
<br>
</div>Could you send the details of your git repository? (I don&#39;t have =
it<br>
handy)</blockquote><div>To recieve the branch for-carles initially you do:<=
br>=A0git clone git://<a href=3D"http://repo.or.cz/grub2/phcoder.git">repo.=
or.cz/grub2/phcoder.git</a><br>=A0 cd phcoder/<br>=A0git checkout -b for-ca=
rles origin/for-carles<br>
Later to update do:<br>git pull<br>Alternatively you find the attached patc=
h<br></div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px soli=
d rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
<div class=3D"im"><br>
&gt; for-carles). There is a possibility with minimal modification to copy<=
br>
<br>
</div>thanks :-)<br>
<div class=3D"im"><br>
&gt; languages to both ls /usr/local/lib/grub/&lt;platform&gt;/ and $prefix=
 like it&#39;s<br>
&gt; the case with modules. It still needs work because I haven&#39;t updat=
ed non<br>
&gt; i386-pc scripts yet and because putting to lib/grub/platform is<br>
&gt; inappropriate. But you can already get the idea Would it be ok if it w=
ill go<br>
&gt; to /usr/local/share/grub and $prefix/locale ? Can you make gettext in<=
br>
&gt; utilities to use /usr/local/share/grub/$LANG.mo<br>
<br>
</div>As far as I remember, gettext utilities uses a shell variable to sear=
ch<br>
for the .mo file (or to the directory where the .mo file is located). So<br=
>
yes, we could test if /usr/locale/share/grub exists and failback to<br>
/usr/share/locale/grub, etc.<br>
(I can do something like this during the weekend)<br>
<div class=3D"im"><br>
&gt; &gt; -Make uptrans should execute:<br>
&gt; &gt; uptrans:<br>
&gt; &gt; =A0 =A0 =A0 xgettext -k_ -LC -o - `find &quot;$(srcdir)/&quot; -n=
ame &#39;*.c&#39;` -o po/grub.pot<br>
&gt; &gt; =A0 =A0 =A0 xgettext -k_ -Lshell -o - $(GRUBD)/* -j -o po/grub.po=
t<br>
&gt; &gt;<br>
&gt; This will need to be adjusted to use DISTLIST<br>
<br>
</div>I leave it to you since I&#39;m not familiar with DISTLIST, etc.<br>
<div class=3D"im"></div></blockquote><div>ok. Remember=A0 to pull the updat=
es<br></div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px sol=
id rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div =
class=3D"im">
<br>
&gt; &gt; (first line generates the new po template from the *.c files and =
otehr<br>
&gt; &gt; one from the grub.d scripts)<br>
&gt; &gt;<br>
&gt; &gt; Then we have other things to do, like be sure that the scripts th=
at<br>
&gt; &gt; generates grub.cfg are using the appropiate location of the files=
. For<br>
&gt; &gt; example, 10_linux.d is using $eval_gettext, and the system has th=
e<br>
&gt; &gt; <a href=3D"http://grub-gettext_lib.in" target=3D"_blank">grub-get=
text_lib.in</a> that setups some paths and includes gettext.sh (this<br>
&gt; &gt; is a generic script that comes with gettext-base package).<br>
&gt; &gt;<br>
&gt; &gt; Maybe we can, now (next days) add gettext support in Grub booting=
 time<br>
&gt; &gt; and then to the scripts?<br>
&gt; &gt;<br>
&gt; Works for me<br>
<br>
</div>ok. I think that adding Gettext to Grub is not a very BIG patch itsel=
f,<br>
but it touches many places (Grub itself, Scripts, building system) that<br>
makes difficult to prepare only one patch for everything.<br>
<font color=3D"#888888"></font></blockquote><div>Make several patches. It&#=
39;s=A0 also much better for review and goes faster<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); mar=
gin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<font color=3D"#888888"><br>
--<br>
</font><div><div></div><div class=3D"h5">Carles Pina i Estany<br>
 =A0 =A0 =A0 =A0<a href=3D"http://pinux.info" target=3D"_blank">http://pinu=
x.info</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br><br>Personal git repository: <a hr=
ef=3D"http://repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phco=
der.git</a><br>


--0016e6d460b84dbfd6046cbc90d7--
--0016e6d460b84dbfe0046cbc90d9
Content-Type: text/x-diff; charset=US-ASCII; name="for-carles.diff"
Content-Disposition: attachment; filename="for-carles.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fw5kx3fm0

ZGlmZiAtLWdpdCBhL01ha2VmaWxlLmluIGIvTWFrZWZpbGUuaW4KaW5kZXggZjgyNTY2YS4uNzdl
OTI1MCAxMDA2NDQKLS0tIGEvTWFrZWZpbGUuaW4KKysrIGIvTWFrZWZpbGUuaW4KQEAgLTkyLDYg
KzkyLDcgQEAgSEVMUDJNQU4gPSB0cnVlCiBlbHNlCiBIRUxQMk1BTiA6PSBMQU5HPUMgJChIRUxQ
Mk1BTikgLS1uby1pbmZvIC0tc291cmNlPUZTRgogZW5kaWYKK01TR0ZNVCA9IEBNU0dGTVRACiBB
V0sgPSBAQVdLQAogTElCQ1VSU0VTID0gQExJQkNVUlNFU0AKIExJQkxaTyA9IEBMSUJMWk9ACkBA
IC0xMDgsNiArMTA5LDcgQEAgZW5hYmxlX2dydWJfbWtmb250ID0gQGVuYWJsZV9ncnViX21rZm9u
dEAKIGZyZWV0eXBlX2NmbGFncyA9IEBmcmVldHlwZV9jZmxhZ3NACiBmcmVldHlwZV9saWJzID0g
QGZyZWV0eXBlX2xpYnNACiBlbmFibGVfZWZpZW11ID0gQGVuYWJsZV9lZmllbXVACitlbmFibGVf
bGFuZ3VhZ2VzID0gQGVuYWJsZV9sYW5ndWFnZXNACiAKICMjIyBHZW5lcmFsIHZhcmlhYmxlcy4K
IApkaWZmIC0tZ2l0IGEvY29uZi9jb21tb24ucm1rIGIvY29uZi9jb21tb24ucm1rCmluZGV4IGZi
Y2EyZTQuLjJmYTY4MzYgMTAwNjQ0Ci0tLSBhL2NvbmYvY29tbW9uLnJtaworKysgYi9jb25mL2Nv
bW1vbi5ybWsKQEAgLTU5OCwzICs1OTgsMTAgQEAgcGtnbGliX01PRFVMRVMgKz0geG51X3V1aWQu
bW9kCiB4bnVfdXVpZF9tb2RfU09VUkNFUyA9IGNvbW1hbmRzL3hudV91dWlkLmMKIHhudV91dWlk
X21vZF9DRkxBR1MgPSAkKENPTU1PTl9DRkxBR1MpCiB4bnVfdXVpZF9tb2RfTERGTEFHUyA9ICQo
Q09NTU9OX0xERkxBR1MpCisKK0xBTkdVQUdFUyA9IGNhLm1vCitpZmVxICgkKGVuYWJsZV9sYW5n
dWFnZXMpLCB5ZXMpCitwa2dsaWJfREFUQSArPSAkKExBTkdVQUdFUykKKyUubW86IHBvLyUucG8K
KwkkKE1TR0ZNVCkgJDwgLW8gJEAKK2VuZGlmCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9j
b25maWd1cmUuYWMKaW5kZXggYThjYjIzNC4uMzQ1NzBhOCAxMDA2NDQKLS0tIGEvY29uZmlndXJl
LmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpAQCAtNDMzLDYgKzQzMywzNCBAQCBBSF9CT1RUT00oWyNp
ZiBkZWZpbmVkKF9faTM4Nl9fKSAmJiAhZGVmaW5lZChHUlVCX1VUSUwpCiAjZGVmaW5lIE5FU1RF
RF9GVU5DX0FUVFIKICNlbmRpZl0pCiAKK0FDX0FSR19FTkFCTEUoW2VmaWVtdV0sCisJICAgICAg
W0FTX0hFTFBfU1RSSU5HKFstLWVuYWJsZS1lZmllbXVdLAorICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBbYnVpbGQgYW5kIGluc3RhbGwgdGhlIGVmaWVtdSBydW50aW1lcyAoZGVmYXVsdD1n
dWVzc2VkKV0pXSkKK2lmIHRlc3QgeCIkZW5hYmxlX2VmaWVtdSIgPSB4bm8gOyB0aGVuCisgIGVm
aWVtdV9leGN1c2U9ImV4cGxpY2l0ZWx5IGRpc2FibGVkIgorZmkKK2lmIHRlc3QgeCIkZWZpZW11
X2V4Y3VzZSIgPSB4IDsgdGhlbgorICBBQ19DQUNIRV9DSEVDSyhbd2hldGhlciBvcHRpb25zIHJl
cXVpcmVkIGZvciBlZmllbXUgd29ya10sIGdydWJfY3ZfY2Nfbm9fcmVkX3pvbmUsIFsKKyAgICBD
RkxBR1M9IiRDRkxBR1MgLW02NCAtbWNtb2RlbD1sYXJnZSAtbW5vLXJlZC16b25lIC1ub3N0ZGxp
YiAtYyIKKyAgICBBQ19DT01QSUxFX0lGRUxTRShbQUNfTEFOR19QUk9HUkFNKFtbXV0sIFtbXV0p
XSwKKwkJICAgICAgW2dydWJfY3ZfY2NfZWZpZW11PXllc10sCisJCSAgICAgIFtncnViX2N2X2Nj
X2VmaWVtdT1ub10pCisgIF0pCisgIGlmIHRlc3QgeCRncnViX2N2X2NjX2VmaWVtdSA9IHgkbm87
IHRoZW4KKyAgICAgZWZpZW11X2V4Y3VzZT0iY29tcGlsZXIgZG9lc24ndCBzdXBwb3J0IGNvbXBp
bGluZyB3aXRoIC1tNjQgLW1jbW9kZWw9bGFyZ2UgLW1uby1yZWQtem9uZSAtbm9zdGRsaWIgLWMi
CisgIGZpCitmaQoraWYgdGVzdCB4IiRlbmFibGVfZWZpZW11IiA9IHh5ZXMgJiYgdGVzdCB4IiRl
ZmllbXVfZXhjdXNlIiAhPSB4IDsgdGhlbgorICBBQ19NU0dfRVJST1IoW2VmaWVtdSBydW50aW1l
IHdhcyBleHBsaWNpdGVseSByZXF1ZXN0ZWQgYnV0IGNhbid0IGJlIGNvbXBpbGVkXSkKK2ZpCitp
ZiB0ZXN0IHgiJGVmaWVtdV9leGN1c2UiID0geCA7IHRoZW4KK2VuYWJsZV9lZmllbXU9eWVzCitl
bHNlCitlbmFibGVfZWZpZW11PW5vCitmaQorQUNfU1VCU1QoW2VuYWJsZV9lZmllbXVdKQorCisK
ICMgUmVzdG9yZSB0aGUgZmxhZ3MuCiBDQz0iJHRtcF9DQyIKIENGTEFHUz0iJHRtcF9DRkxBR1Mi
CkBAIC00NTMsNDAgKzQ4MSw3NSBAQCBBQ19BUkdfRU5BQkxFKFttbS1kZWJ1Z10sCiAKIEFDX0FS
R19FTkFCTEUoW2dydWItZW11XSwKIAkgICAgICBbQVNfSEVMUF9TVFJJTkcoWy0tZW5hYmxlLWdy
dWItZW11XSwKLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgW2J1aWxkIGFuZCBpbnN0YWxs
IHRoZSBgZ3J1Yi1lbXUnIGRlYnVnZ2luZyB1dGlsaXR5XSldKQorICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBbYnVpbGQgYW5kIGluc3RhbGwgdGhlIGBncnViLWVtdScgZGVidWdnaW5nIHV0
aWxpdHkgKGRlZmF1bHQ9Z3Vlc3NlZCldKV0pCiBBQ19BUkdfRU5BQkxFKFtncnViLWVtdS11c2Jd
LAogCSAgICAgIFtBU19IRUxQX1NUUklORyhbLS1lbmFibGUtZ3J1Yi1lbXUtdXNiXSwKLSAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgW2J1aWxkIGFuZCBpbnN0YWxsIHRoZSBgZ3J1Yi1lbXUn
IGRlYnVnZ2luZyB1dGlsaXR5IHdpdGggVVNCIHN1cHBvcnRdKV0pCi1baWYgWyB4IiRlbmFibGVf
Z3J1Yl9lbXUiID0geHllcyBdOyB0aGVuCi0gICMgQ2hlY2sgZm9yIGN1cnNlcyBsaWJyYXJpZXMu
XQorICAgICAgICAgICAgICAgICAgICAgICAgICAgICBbYnVpbGQgYW5kIGluc3RhbGwgdGhlIGBn
cnViLWVtdScgZGVidWdnaW5nIHV0aWxpdHkgd2l0aCBVU0Igc3VwcG9ydCAoZGVmYXVsdD1ndWVz
c2VkKV0pXSkKK2lmIHRlc3QgeCIkZW5hYmxlX2dydWJfZW11IiA9IHhubyA7IHRoZW4KKyAgZ3J1
Yl9lbXVfZXhjdXNlPSJleHBsaWNpdGVseSBkaXNhYmxlZCIKK2ZpCisKKyAgWyMgQ2hlY2sgZm9y
IGN1cnNlcyBsaWJyYXJpZXMuXQorW2lmIFsgeCIkZ3J1Yl9lbXVfZXhjdXNlIiA9IHggXTsgdGhl
biBdCiAgIEFDX0NIRUNLX0xJQihbbmN1cnNlc10sIFt3Z2V0Y2hdLCBbTElCQ1VSU0VTPSItbG5j
dXJzZXMiXSwKICAgICBbQUNfQ0hFQ0tfTElCKFtjdXJzZXNdLCBbd2dldGNoXSwgW0xJQkNVUlNF
Uz0iLWxjdXJzZXMiXSwKLSAgICAgIFtBQ19NU0dfRVJST1IoWyhuKWN1cnNlcyBsaWJyYXJpZXMg
YXJlIHJlcXVpcmVkIHRvIGJ1aWxkIGBncnViLWVtdSddKV0pXSkKKyAgICAgIFtncnViX2VtdV9l
eGN1c2U9WyIobiljdXJzZXMgbGlicmFyaWVzIGFyZSByZXF1aXJlZCB0byBidWlsZCBcYGdydWIt
ZW11JyJdXSldKQogICBBQ19TVUJTVChbTElCQ1VSU0VTXSkKLQorW2ZpXQorW2lmIFsgeCIkZ3J1
Yl9lbXVfZXhjdXNlIiA9IHggXTsgdGhlbiBdCiAgIFsjIENoZWNrIGZvciBoZWFkZXJzLl0KICAg
QUNfQ0hFQ0tfSEVBREVSUyhbbmN1cnNlcy9jdXJzZXMuaF0sIFtdLAogICAgIFtBQ19DSEVDS19I
RUFERVJTKFtuY3Vyc2VzLmhdLCBbXSwKICAgICAgIFtBQ19DSEVDS19IRUFERVJTKFtjdXJzZXMu
aF0sIFtdLAotCVtBQ19NU0dfRVJST1IoWyhuKWN1cnNlcyBoZWFkZXIgZmlsZXMgYXJlIHJlcXVp
cmVkIHRvIGJ1aWxkIGBncnViLWVtdSddKV0pXSldKQorCVtncnViX2VtdV9leGN1c2U9WyIobilj
dXJzZXMgaGVhZGVyIGZpbGVzIGFyZSByZXF1aXJlZCB0byBidWlsZCBcYGdydWItZW11JyJdXSld
KV0pCitbZmldCiAKLSAgW2lmIFsgeCIkZW5hYmxlX2dydWJfZW11X3VzYiIgPSB4eWVzIF07IHRo
ZW4KK2lmIHRlc3QgeCIkZW5hYmxlX2dydWJfZW11IiA9IHh5ZXMgJiYgdGVzdCB4IiRncnViX2Vt
dV9leGN1c2UiICE9IHggOyB0aGVuCisgIEFDX01TR19FUlJPUihbZ3J1Yi1lbXUgd2FzIGV4cGxp
Y2l0ZWx5IHJlcXVlc3RlZCBidXQgY2FuJ3QgYmUgY29tcGlsZWRdKQorZmkKK2lmIHRlc3QgeCIk
Z3J1Yl9lbXVfZXhjdXNlIiA9IHggOyB0aGVuCitlbmFibGVfZ3J1Yl9lbXU9eWVzCitlbHNlCitl
bmFibGVfZ3J1Yl9lbXU9bm8KK2dydWJfZW11X3VzYl9leGN1c2U9ImdydWItZW11IGlzbid0IGJ1
aWx0IgorZmkKK2lmIHRlc3QgeCIkZW5hYmxlX2dydWJfZW11X3VzYiIgPSB4bm8gOyB0aGVuCisg
IGdydWJfZW11X3VzYl9leGN1c2U9ImV4cGxpY2l0ZWx5IGRpc2FibGVkIgorZmkKK1tpZiBbIHgi
JGdydWJfZW11X3VzYl9leGN1c2UiID0geCBdOyB0aGVuCiAgICAgIyBDaGVjayBmb3IgbGlidXNi
IGxpYnJhcmllcy5dCi0gICAgQUNfQ0hFQ0tfTElCKFt1c2JdLCBbdXNiX2NsYWltX2ludGVyZmFj
ZV0sIFtMSUJVU0I9Ii1sdXNiIl0sCi0gICAgICBbQUNfTVNHX0VSUk9SKFtsaWJ1c2IgbGlicmFy
aWVzIGFyZSByZXF1aXJlZCB0byBidWlsZCBgZ3J1Yi1lbXUnIHdpdGggVVNCIHN1cHBvcnRdKV0p
CitBQ19DSEVDS19MSUIoW3VzYl0sIFt1c2JfY2xhaW1faW50ZXJmYWNlXSwgW0xJQlVTQj0iLWx1
c2IiXSwKKyAgICBbZ3J1Yl9lbXVfdXNiX2V4Y3VzZT1bImxpYnVzYiBsaWJyYXJpZXMgYXJlIHJl
cXVpcmVkIHRvIGJ1aWxkIFxgZ3J1Yi1lbXUnIHdpdGggVVNCIHN1cHBvcnQiXV0pCiAgICAgQUNf
U1VCU1QoW0xJQlVTQl0pCi0KLSAgICBbIyBDaGVjayBmb3IgaGVhZGVycy5dCitbZmldCitbaWYg
WyB4IiRncnViX2VtdV91c2JfZXhjdXNlIiA9IHggXTsgdGhlbgorICAgICMgQ2hlY2sgZm9yIGhl
YWRlcnMuXQogICAgIEFDX0NIRUNLX0hFQURFUlMoW3VzYi5oXSwgW10sCi0gICAgICBbQUNfTVNH
X0VSUk9SKFtsaWJ1c2IgaGVhZGVyIGZpbGUgaXMgcmVxdWlyZWQgdG8gYnVpbGQgYGdydWItZW11
JyB3aXRoIFVTQiBzdXBwb3J0XSldKQotICBbZmldCisgICAgICBbZ3J1Yl9lbXVfdXNiX2V4Y3Vz
ZT1bImxpYnVzYiBoZWFkZXIgZmlsZSBpcyByZXF1aXJlZCB0byBidWlsZCBcYGdydWItZW11JyB3
aXRoIFVTQiBzdXBwb3J0Il1dKQogW2ZpXQoraWYgdGVzdCB4ImVuYWJsZV9ncnViX2VtdV91c2Ii
ID0geHllcyAmJiB0ZXN0IHgiJGdydWJfZW11X3VzYl9leGN1c2UiICE9IHggOyB0aGVuCisgIEFD
X01TR19FUlJPUihbVVNCIHN1cHBvcnQgZm9yIGdydWItZW11IHdhcyBleHBsaWNpdGVseSByZXF1
ZXN0ZWQgYnV0IGNhbid0IGJlIGNvbXBpbGVkXSkKK2ZpCitpZiB0ZXN0IHgiJGdydWJfZW11X3Vz
Yl9leGN1c2UiID0geCA7IHRoZW4KK2VuYWJsZV9ncnViX2VtdV91c2I9eWVzCitlbHNlCitlbmFi
bGVfZ3J1Yl9lbXVfdXNiPW5vCitmaQorCiBBQ19TVUJTVChbZW5hYmxlX2dydWJfZW11XSkKIEFD
X1NVQlNUKFtlbmFibGVfZ3J1Yl9lbXVfdXNiXSkKIAogQUNfQVJHX0VOQUJMRShbZ3J1Yi1mc3Rl
c3RdLAogCSAgICAgIFtBU19IRUxQX1NUUklORyhbLS1lbmFibGUtZ3J1Yi1mc3Rlc3RdLAotICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBbYnVpbGQgYW5kIGluc3RhbGwgdGhlIGBncnViLWZz
dGVzdCcgZGVidWdnaW5nIHV0aWxpdHldKV0pCisgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IFtidWlsZCBhbmQgaW5zdGFsbCB0aGUgYGdydWItZnN0ZXN0JyBkZWJ1Z2dpbmcgdXRpbGl0eSAo
ZGVmYXVsdD1ndWVzc2VkKV0pXSkKK2lmIHRlc3QgeCIkZW5hYmxlX2dydWJfZnN0ZXN0IiA9IHhu
byA7IHRoZW4KKyAgZ3J1Yl9mc3Rlc3RfZXhjdXNlPSJleHBsaWNpdGVseSBkaXNhYmxlZCIKK2Zp
CitpZiB0ZXN0IHgiJGdydWJfZnN0ZXN0X2V4Y3VzZSIgPSB4IDsgdGhlbgorZW5hYmxlX2dydWJf
ZnN0ZXN0PXllcworZWxzZQorZW5hYmxlX2dydWJfZnN0ZXN0PW5vCitmaQogQUNfU1VCU1QoW2Vu
YWJsZV9ncnViX2ZzdGVzdF0pCiAKIEFDX0FSR19FTkFCTEUoW2dydWItcGUyZWxmXSwKQEAgLTQ5
NCwyNiArNTU3LDU4IEBAIEFDX0FSR19FTkFCTEUoW2dydWItcGUyZWxmXSwKICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgW2J1aWxkIGFuZCBpbnN0YWxsIHRoZSBgZ3J1Yi1wZTJlbGYnIGNv
bnZlcnNpb24gdXRpbGl0eV0pXSkKIEFDX1NVQlNUKFtlbmFibGVfZ3J1Yl9wZTJlbGZdKQogCitB
Q19BUkdfRU5BQkxFKFtsYW5ndWFnZXNdLAorCSAgICAgIFtBU19IRUxQX1NUUklORyhbLS1lbmFi
bGUtbGFuZ3VhZ2VzXSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgW2J1aWxkIGFuZCBp
bnN0YWxsIGxhbmd1YWdlcyAoZGVmYXVsdD1ndWVzc2VkKV0pXSkKK2lmIHRlc3QgeCIkZW5hYmxl
X2xhbmd1YWdlcyIgPSB4bm8gOyB0aGVuCisgIGxhbmd1YWdlc19leGN1c2U9ImV4cGxpY2l0ZWx5
IGRpc2FibGVkIgorZmkKKworaWYgdGVzdCB4IiRsYW5ndWFnZXNfZXhjdXNlIiA9IHggOyB0aGVu
CisgICMgQ2hlY2sgZm9yIGZyZWV0eXBlIGxpYnJhcmllcy4KKyAgQUNfQ0hFQ0tfUFJPR1MoW01T
R0ZNVF0sIFttc2dmbXRdKQorICBpZiB0ZXN0ICJ4JE1TR0ZNVCIgPSB4IDsgdGhlbgorICAgIGxh
bmd1YWdlc19leGN1c2U9Im1zZ2ZtdCBub3QgZm91bmQiCisgIGZpCitmaQoraWYgdGVzdCB4IiRs
YW5ndWFnZXNfZXhjdXNlIiA9IHggOyB0aGVuCitlbmFibGVfbGFuZ3VhZ2VzPXllcworZWxzZQor
ZW5hYmxlX2xhbmd1YWdlcz1ubworZmkKK2lmIHRlc3QgeCIkZW5hYmxlX2xhbmd1YWdlcyIgPSB4
eWVzICYmIHRlc3QgeCIkbGFuZ3VhZ2VzX2V4Y3VzZSIgIT0geCA7IHRoZW4KKyAgQUNfTVNHX0VS
Uk9SKFtsYW5ndWFnZSBmaWxlcyBleHBsaWNpdGVseSByZXF1ZXN0ZWQgYnV0IGNhbid0IGJlIGNv
bXBpbGVkXSkKK2ZpCitBQ19TVUJTVChbZW5hYmxlX2xhbmd1YWdlc10pCisKIEFDX0FSR19FTkFC
TEUoW2dydWItbWtmb250XSwKIAkgICAgICBbQVNfSEVMUF9TVFJJTkcoWy0tZW5hYmxlLWdydWIt
bWtmb250XSwKLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgW2J1aWxkIGFuZCBpbnN0YWxs
IHRoZSBgZ3J1Yi1ta2ZvbnQnIHV0aWxpdHldKV0pCi1pZiB0ZXN0IHgiJGVuYWJsZV9ncnViX21r
Zm9udCIgPSB4eWVzIDsgdGhlbgorICAgICAgICAgICAgICAgICAgICAgICAgICAgICBbYnVpbGQg
YW5kIGluc3RhbGwgdGhlIGBncnViLW1rZm9udCcgdXRpbGl0eSAoZGVmYXVsdD1ndWVzc2VkKV0p
XSkKK2lmIHRlc3QgeCIkZW5hYmxlX2dydWJfbWtmb250IiA9IHhubyA7IHRoZW4KKyAgZ3J1Yl9t
a2ZvbnRfZXhjdXNlPSJleHBsaWNpdGVseSBkaXNhYmxlZCIKK2ZpCisKK2lmIHRlc3QgeCIkZ3J1
Yl9ta2ZvbnRfZXhjdXNlIiA9IHggOyB0aGVuCiAgICMgQ2hlY2sgZm9yIGZyZWV0eXBlIGxpYnJh
cmllcy4KICAgQUNfQ0hFQ0tfUFJPR1MoW0ZSRUVUWVBFXSwgW2ZyZWV0eXBlLWNvbmZpZ10pCiAg
IGlmIHRlc3QgIngkRlJFRVRZUEUiID0geCA7IHRoZW4KLSAgICBBQ19NU0dfRVJST1IoW2ZyZWV0
eXBlMiBsaWJyYXJpZXMgYXJlIHJlcXVpcmVkIHRvIGJ1aWxkIGBncnViLW1rZm9udCddKQorICAg
IGdydWJfbWtmb250X2V4Y3VzZT1bImZyZWV0eXBlMiBsaWJyYXJpZXMgYXJlIHJlcXVpcmVkIHRv
IGJ1aWxkIFxgZ3J1Yi1ta2ZvbnQnIl0KICAgZmkKICAgZnJlZXR5cGVfY2ZsYWdzPWBmcmVldHlw
ZS1jb25maWcgLS1jZmxhZ3NgCiAgIGZyZWV0eXBlX2xpYnM9YGZyZWV0eXBlLWNvbmZpZyAtLWxp
YnNgCiBmaQoraWYgdGVzdCB4IiRlbmFibGVfZ3J1Yl9ta2ZvbnQiID0geHllcyAmJiB0ZXN0IHgi
JGdydWJfbWtmb250X2V4Y3VzZSIgIT0geCA7IHRoZW4KKyAgQUNfTVNHX0VSUk9SKFtncnViLW1r
Zm9udCB3YXMgZXhwbGljaXRlbHkgcmVxdWVzdGVkIGJ1dCBjYW4ndCBiZSBjb21waWxlZF0pCitm
aQoraWYgdGVzdCB4IiRncnViX21rZm9udF9leGN1c2UiID0geCA7IHRoZW4KK2VuYWJsZV9ncnVi
X21rZm9udD15ZXMKK2Vsc2UKK2VuYWJsZV9ncnViX21rZm9udD1ubworZmkKIEFDX1NVQlNUKFtl
bmFibGVfZ3J1Yl9ta2ZvbnRdKQogQUNfU1VCU1QoW2ZyZWV0eXBlX2NmbGFnc10pCiBBQ19TVUJT
VChbZnJlZXR5cGVfbGlic10pCiAKLUFDX0FSR19FTkFCTEUoW2VmaWVtdV0sCi0JICAgICAgW0FT
X0hFTFBfU1RSSU5HKFstLWVuYWJsZS1lZmllbXVdLAotICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBbYnVpbGQgYW5kIGluc3RhbGwgdGhlIGVmaWVtdSBydW50aW1lc10pXSkKLUFDX1NVQlNU
KFtlbmFibGVfZWZpZW11XSkKIEFDX1NVQlNUKEFTRkxBR1MpCiAKICMgT3V0cHV0IGZpbGVzLgpA
QCAtNTMxLDMgKzYyNiw1OCBAQCBmaQogQUNfQ09ORklHX0ZJTEVTKFtNYWtlZmlsZSBnZW5zeW1s
aXN0LnNoIGdlbmtlcm5zeW1zLnNoXSkKIEFDX0NPTkZJR19GSUxFUyhbc3RhbXAtaF0sIFtlY2hv
IHRpbWVzdGFtcCA+IHN0YW1wLWhdKQogQUNfT1VUUFVUCitbCitlY2hvICIqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqIgorZWNobyBHUlVCMiB3
aWxsIGJlIGNvbXBpbGVkIHdpdGggZm9sbG93aW5nIGNvbXBvbmVudHM6CitlY2hvIFBsYXRmb3Jt
OiAiJHRhcmdldF9jcHUiLSIkcGxhdGZvcm0iCitpZiB0ZXN0ICIkdGFyZ2V0X2NwdSItIiRwbGF0
Zm9ybSIgPSBpMzg2LXBjOyB0aGVuCitpZiBbIHgiJGVuYWJsZV9sem8iID0geHllcyBdOyB0aGVu
CitlY2hvIENvbXByZXNzaW9uOiBMWk8KK2Vsc2UKK2VjaG8gQ29tcHJlc3Npb246IExaTUEKK2Zp
CitmaQoraWYgWyB4IiRncnViX2VtdV9leGN1c2UiID0geCBdOyB0aGVuCitlY2hvIGdydWItZW11
OiBZZXMKK2Vsc2UKK2VjaG8gZ3J1Yi1lbXU6IE5vICIoJGdydWJfZW11X2V4Y3VzZSkiCitmaQor
aWYgWyB4IiRncnViX2VtdV91c2JfZXhjdXNlIiA9IHggXTsgdGhlbgorZWNobyBVU0Igc3VwcG9y
dCBmb3IgZ3J1Yi1lbXU6IFllcworZWxzZQorZWNobyBVU0Igc3VwcG9ydCBmb3IgZ3J1Yi1lbXU6
IE5vICIoJGdydWJfZW11X3VzYl9leGN1c2UpIgorZmkKK2lmIFsgeCIkZW5hYmxlX21tX2RlYnVn
IiA9IHh5ZXMgXTsgdGhlbgorZWNobyBXaXRoIG1lbW9yeSBkZWJ1Z2dpbmc6IFllcworZWxzZQor
ZWNobyBXaXRoIG1lbW9yeSBkZWJ1Z2dpbmc6IE5vCitmaQoraWYgWyB4IiRlbmFibGVfZ3J1Yl9w
ZTJlbGYiID0geHllcyBdOyB0aGVuCitlY2hvIGdydWItcGUyZWxmIHdpbGwgYmUgYnVpbHQgYW5k
IGluc3RhbGxlZAorZWxpZiBbIHgkVEFSR0VUX09CSjJFTEYgPSB4Z3J1Yi1wZTJlbGYgXTsgdGhl
bgorZWNobyBncnViLXBlMmVsZiB3aWxsIGJlIGJ1aWx0IGJ1dCBub3QgaW5zdGFsbGVkCitlbHNl
CitlY2hvIGdydWItcGUyZWxmIHdpbGwgbm90IGJlIGJ1aWx0CitmaQoraWYgWyB4IiRsYW5ndWFn
ZXNfZXhjdXNlIiA9IHggXTsgdGhlbgorZWNobyBsYW5ndWFnZXM6IFllcworZWxzZQorZWNobyBs
YW5ndWFnZXM6IE5vICIoJGVmaWVtdV9leGN1c2UpIgorZmkKK2lmIFsgeCIkZWZpZW11X2V4Y3Vz
ZSIgPSB4IF07IHRoZW4KK2VjaG8gZWZpZW11IHJ1bnRpbWU6IFllcworZWxzZQorZWNobyBlZmll
bXUgcnVudGltZTogTm8gIigkZWZpZW11X2V4Y3VzZSkiCitmaQoraWYgWyB4IiRncnViX2ZzdGVz
dF9leGN1c2UiID0geCBdOyB0aGVuCitlY2hvIGdydWItZnN0ZXN0OiBZZXMKK2Vsc2UKK2VjaG8g
Z3J1Yi1mc3Rlc3Q6IE5vICIoJGdydWJfZnN0ZXN0X2V4Y3VzZSkiCitmaQoraWYgWyB4IiRncnVi
X21rZm9udF9leGN1c2UiID0geCBdOyB0aGVuCitlY2hvIGdydWItbWtmb250OiBZZXMKK2Vsc2UK
K2VjaG8gZ3J1Yi1ta2ZvbnQ6IE5vICIoJGdydWJfbWtmb250X2V4Y3VzZSkiCitmaQorZWNobyAi
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKiIK
K10KZGlmZiAtLWdpdCBhL2Rpc2svc2NzaS5jIGIvZGlzay9zY3NpLmMKaW5kZXggMzUzZTYzOS4u
MDQ2ZGNiOCAxMDA2NDQKLS0tIGEvZGlzay9zY3NpLmMKKysrIGIvZGlzay9zY3NpLmMKQEAgLTI0
Niw2NSArMjQ2LDY2IEBAIGdydWJfc2NzaV9vcGVuIChjb25zdCBjaGFyICpuYW1lLCBncnViX2Rp
c2tfdCBkaXNrKQogCiAgIGZvciAocCA9IGdydWJfc2NzaV9kZXZfbGlzdDsgcDsgcCA9IHAtPm5l
eHQpCiAgICAgewotICAgICAgaWYgKHAtPm9wZW4gKG5hbWUsIHNjc2kpKQotCWNvbnRpbnVlOwot
ICAgICAgZGlzay0+aWQgPSAodW5zaWduZWQgbG9uZykgInNjc2kiOyAvKiBYWFggKi8KLSAgICAg
IGRpc2stPmRhdGEgPSBzY3NpOwotICAgICAgc2NzaS0+ZGV2ID0gcDsKLSAgICAgIHNjc2ktPmx1
biA9IGx1bjsKLSAgICAgIHNjc2ktPm5hbWUgPSBncnViX3N0cmR1cCAobmFtZSk7Ci0gICAgICBp
ZiAoISBzY3NpLT5uYW1lKQorICAgICAgaWYgKCEgcC0+b3BlbiAobmFtZSwgc2NzaSkpCiAJewot
CSAgZ3J1Yl9mcmVlIChzY3NpKTsKLQkgIHJldHVybiBncnViX2Vycm5vOworCSAgZGlzay0+aWQg
PSAodW5zaWduZWQgbG9uZykgInNjc2kiOyAvKiBYWFggKi8KKwkgIGRpc2stPmRhdGEgPSBzY3Np
OworCSAgc2NzaS0+ZGV2ID0gcDsKKwkgIHNjc2ktPmx1biA9IGx1bjsKKwkgIHNjc2ktPm5hbWUg
PSBncnViX3N0cmR1cCAobmFtZSk7CisJICBpZiAoISBzY3NpLT5uYW1lKQorCSAgICB7CisJICAg
ICAgZ3J1Yl9mcmVlIChzY3NpKTsKKwkgICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKKwkgICAgfQor
CisJICBncnViX2RwcmludGYgKCJzY3NpIiwgImRldiBvcGVuZWRcbiIpOworCisJICBlcnIgPSBn
cnViX3Njc2lfaW5xdWlyeSAoc2NzaSk7CisJICBpZiAoZXJyKQorCSAgICB7CisJICAgICAgZ3J1
Yl9mcmVlIChzY3NpKTsKKwkgICAgICBncnViX2RwcmludGYgKCJzY3NpIiwgImlucXVpcnkgZmFp
bGVkXG4iKTsKKwkgICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKKwkgICAgfQorCisJICBncnViX2Rw
cmludGYgKCJzY3NpIiwgImlucXVpcnk6IGRldnR5cGU9MHglMDJ4IHJlbW92YWJsZT0lZFxuIiwK
KwkJCXNjc2ktPmRldnR5cGUsIHNjc2ktPnJlbW92YWJsZSk7CisKKwkgIC8qIFRyeSB0byBiZSBj
b25zZXJ2YXRpdmUgYWJvdXQgdGhlIGRldmljZSB0eXBlcworCSAgICAgc3VwcG9ydGVkLiAgKi8K
KwkgIGlmIChzY3NpLT5kZXZ0eXBlICE9IGdydWJfc2NzaV9kZXZ0eXBlX2RpcmVjdAorCSAgICAg
ICYmIHNjc2ktPmRldnR5cGUgIT0gZ3J1Yl9zY3NpX2RldnR5cGVfY2Ryb20pCisJICAgIHsKKwkg
ICAgICBncnViX2ZyZWUgKHNjc2kpOworCSAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VS
Ul9VTktOT1dOX0RFVklDRSwKKwkJCQkgInVua25vd24gU0NTSSBkZXZpY2UiKTsKKwkgICAgfQor
CisJICBpZiAoc2NzaS0+ZGV2dHlwZSA9PSBncnViX3Njc2lfZGV2dHlwZV9jZHJvbSkKKwkgICAg
ZGlzay0+aGFzX3BhcnRpdGlvbnMgPSAwOworCSAgZWxzZQorCSAgICBkaXNrLT5oYXNfcGFydGl0
aW9ucyA9IDE7CisKKwkgIGVyciA9IGdydWJfc2NzaV9yZWFkX2NhcGFjaXR5IChzY3NpKTsKKwkg
IGlmIChlcnIpCisJICAgIHsKKwkgICAgICBncnViX2ZyZWUgKHNjc2kpOworCSAgICAgIGdydWJf
ZHByaW50ZiAoInNjc2kiLCAiUkVBRCBDQVBBQ0lUWSBmYWlsZWRcbiIpOworCSAgICAgIHJldHVy
biBncnViX2Vycm5vOworCSAgICB9CisKKwkgIC8qIFNDU0kgYmxvY2tzIGNhbiBiZSBzb21ldGhp
bmcgZWxzZSB0aGFuIDUxMiwgYWx0aG91Z2ggR1JVQgorCSAgICAgd2FudHMgNTEyIGJ5dGUgYmxv
Y2tzLiAgKi8KKwkgIGRpc2stPnRvdGFsX3NlY3RvcnMgPSAoKHNjc2ktPnNpemUgKiBzY3NpLT5i
bG9ja3NpemUpCisJCQkJIDw8IEdSVUJfRElTS19TRUNUT1JfQklUUyk7CisKKwkgIGdydWJfZHBy
aW50ZiAoInNjc2kiLCAiY2FwYWNpdHk9JWxsdSwgYmxrc2l6ZT0lZFxuIiwKKwkJCSh1bnNpZ25l
ZCBsb25nIGxvbmcpIGRpc2stPnRvdGFsX3NlY3RvcnMsCisJCQlzY3NpLT5ibG9ja3NpemUpOwor
CisJICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKIAl9Ci0KLSAgICAgIGdydWJfZHByaW50ZiAoInNj
c2kiLCAiZGV2IG9wZW5lZFxuIik7Ci0KLSAgICAgIGVyciA9IGdydWJfc2NzaV9pbnF1aXJ5IChz
Y3NpKTsKLSAgICAgIGlmIChlcnIpCi0JewotCSAgZ3J1Yl9mcmVlIChzY3NpKTsKLQkgIGdydWJf
ZHByaW50ZiAoInNjc2kiLCAiaW5xdWlyeSBmYWlsZWRcbiIpOwotCSAgcmV0dXJuIGdydWJfZXJy
bm87Ci0JfQotCi0gICAgICBncnViX2RwcmludGYgKCJzY3NpIiwgImlucXVpcnk6IGRldnR5cGU9
MHglMDJ4IHJlbW92YWJsZT0lZFxuIiwKLQkJICAgIHNjc2ktPmRldnR5cGUsIHNjc2ktPnJlbW92
YWJsZSk7Ci0KLSAgICAgIC8qIFRyeSB0byBiZSBjb25zZXJ2YXRpdmUgYWJvdXQgdGhlIGRldmlj
ZSB0eXBlcwotCSBzdXBwb3J0ZWQuICAqLwotICAgICAgaWYgKHNjc2ktPmRldnR5cGUgIT0gZ3J1
Yl9zY3NpX2RldnR5cGVfZGlyZWN0Ci0JICAmJiBzY3NpLT5kZXZ0eXBlICE9IGdydWJfc2NzaV9k
ZXZ0eXBlX2Nkcm9tKQotCXsKLQkgIGdydWJfZnJlZSAoc2NzaSk7Ci0JICByZXR1cm4gZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfVU5LTk9XTl9ERVZJQ0UsCi0JCQkgICAgICJ1bmtub3duIFNDU0kgZGV2
aWNlIik7Ci0JfQotCi0gICAgICBpZiAoc2NzaS0+ZGV2dHlwZSA9PSBncnViX3Njc2lfZGV2dHlw
ZV9jZHJvbSkKLQlkaXNrLT5oYXNfcGFydGl0aW9ucyA9IDA7Ci0gICAgICBlbHNlCi0JZGlzay0+
aGFzX3BhcnRpdGlvbnMgPSAxOwotCi0gICAgICBlcnIgPSBncnViX3Njc2lfcmVhZF9jYXBhY2l0
eSAoc2NzaSk7Ci0gICAgICBpZiAoZXJyKQotCXsKLQkgIGdydWJfZnJlZSAoc2NzaSk7Ci0JICBn
cnViX2RwcmludGYgKCJzY3NpIiwgIlJFQUQgQ0FQQUNJVFkgZmFpbGVkXG4iKTsKLQkgIHJldHVy
biBncnViX2Vycm5vOwotCX0KLQotICAgICAgLyogU0NTSSBibG9ja3MgY2FuIGJlIHNvbWV0aGlu
ZyBlbHNlIHRoYW4gNTEyLCBhbHRob3VnaCBHUlVCCi0JIHdhbnRzIDUxMiBieXRlIGJsb2Nrcy4g
ICovCi0gICAgICBkaXNrLT50b3RhbF9zZWN0b3JzID0gKChzY3NpLT5zaXplICogc2NzaS0+Ymxv
Y2tzaXplKQotCQkJICAgICA8PCBHUlVCX0RJU0tfU0VDVE9SX0JJVFMpOwotCi0gICAgICBncnVi
X2RwcmludGYgKCJzY3NpIiwgImNhcGFjaXR5PSVsbHUsIGJsa3NpemU9JWRcbiIsCi0JCSAgICAo
dW5zaWduZWQgbG9uZyBsb25nKSBkaXNrLT50b3RhbF9zZWN0b3JzLAotCQkgICAgc2NzaS0+Ymxv
Y2tzaXplKTsKLQotICAgICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CiAgICAgfQogCiAgIGdydWJf
ZnJlZSAoc2NzaSk7CmRpZmYgLS1naXQgYS9nZW5tay5yYiBiL2dlbm1rLnJiCmluZGV4IDM2ZjQw
MjAuLmY2MGUzNzcgMTAwNjQ0Ci0tLSBhL2dlbm1rLnJiCisrKyBiL2dlbm1rLnJiCkBAIC0zMTAs
NyArMzEwLDkgQEAgY2xhc3MgU2NyaXB0CiAgICAgIkNMRUFORklMRVMgKz0gI3tAbmFtZX0KIAog
I3tAbmFtZX06ICN7c3JjfSAkKCN7c3JjfV9ERVBFTkRFTkNJRVMpIGNvbmZpZy5zdGF0dXMKLQku
L2NvbmZpZy5zdGF0dXMgLS1maWxlPSN7bmFtZX06I3tzcmN9CisJLi9jb25maWcuc3RhdHVzIC0t
ZmlsZT0je25hbWV9LnRtcDoje3NyY30KKwljYXQgJEAudG1wIHwgc2VkICdzL0Bwa2dsaWJfREFU
QUAvJChwa2dsaWJfREFUQSkvZzsnID4gJEAKKwktcm0gLWYgJEAudG1wCiAJY2htb2QgK3ggJEAK
IAogIgpkaWZmIC0tZ2l0IGEvdXRpbC9pMzg2L3BjL2dydWItaW5zdGFsbC5pbiBiL3V0aWwvaTM4
Ni9wYy9ncnViLWluc3RhbGwuaW4KaW5kZXggNWMzZmZjZC4uZDI2NmIzNSAxMDA2NDQKLS0tIGEv
dXRpbC9pMzg2L3BjL2dydWItaW5zdGFsbC5pbgorKysgYi91dGlsL2kzODYvcGMvZ3J1Yi1pbnN0
YWxsLmluCkBAIC0yMzEsMTYgKzIzMSwxOSBAQCBpZiB0ZXN0IC1uICIkdG1wIjsgdGhlbgogZmkK
IAogIyBDb3B5IHRoZSBHUlVCIGltYWdlcyB0byB0aGUgR1JVQiBkaXJlY3RvcnkuCi1mb3IgZmls
ZSBpbiAke2dydWJkaXJ9LyoubW9kICR7Z3J1YmRpcn0vKi5sc3QgJHtncnViZGlyfS8qLmltZyAk
e2dydWJkaXJ9L2VmaWVtdT8/Lm87IGRvCitmb3IgZmlsZSBpbiAke2dydWJkaXJ9LyoubW9kICR7
Z3J1YmRpcn0vKi5sc3QgJHtncnViZGlyfS8qLmltZyAke2dydWJkaXJ9LyoubW8gJHtncnViZGly
fS9lZmllbXU/Py5vOyBkbwogICAgIGlmIHRlc3QgLWYgJGZpbGUgJiYgWyAiYGJhc2VuYW1lICRm
aWxlYCIgIT0gbWVudS5sc3QgXTsgdGhlbgogCXJtIC1mICRmaWxlIHx8IGV4aXQgMQogICAgIGZp
CiBkb25lCi1mb3IgZmlsZSBpbiAke3BrZ2xpYmRpcn0vKi5tb2QgJHtwa2dsaWJkaXJ9LyoubHN0
OyBkbworZm9yIGZpbGUgaW4gJHtwa2dsaWJkaXJ9LyoubW9kOyBkbwogICAgIGNwIC1mICRmaWxl
ICR7Z3J1YmRpcn0gfHwgZXhpdCAxCiBkb25lCitmb3IgZmlsZSBpbiBAcGtnbGliX0RBVEFAOyBk
bworICAgIGNwIC1mICR7cGtnbGliZGlyfS8kZmlsZSAke2dydWJkaXJ9IHx8IGV4aXQgMQorZG9u
ZQogaWYgWyAiJHt0YXJnZXRfY3B1fS0ke3BsYXRmb3JtfSIgPSAiaTM4Ni1wYyIgXSA7IHRoZW4K
LSAgICBmb3IgZmlsZSBpbiAke3BrZ2xpYmRpcn0vKi5pbWcgJHtwa2dsaWJkaXJ9L2VmaWVtdT8/
Lm87IGRvCisgICAgZm9yIGZpbGUgaW4gJHtwa2dsaWJkaXJ9LyouaW1nOyBkbwogCWlmIHRlc3Qg
LWYgJGZpbGU7IHRoZW4KIAkgICAgY3AgLWYgJGZpbGUgJHtncnViZGlyfSB8fCBleGl0IDEKIAlm
aQo=
--0016e6d460b84dbfe0046cbc90d9--


