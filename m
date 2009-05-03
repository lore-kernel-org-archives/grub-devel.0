Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0bkC-0006x4-48
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 09:28:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0bk9-0006wU-7u
	for grub-devel@gnu.org; Sun, 03 May 2009 09:28:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0bk3-0006wD-Kv
	for grub-devel@gnu.org; Sun, 03 May 2009 09:28:31 -0400
Received: from [199.232.76.173] (port=35108 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0bk3-0006wA-F8
	for grub-devel@gnu.org; Sun, 03 May 2009 09:28:27 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:39548)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M0bk2-0004OG-RY
	for grub-devel@gnu.org; Sun, 03 May 2009 09:28:27 -0400
Received: by ewy6 with SMTP id 6so3408761ewy.42
	for <grub-devel@gnu.org>; Sun, 03 May 2009 06:28:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=xt/cZiSZ4aXMhHKSoLCqj3OzUNBDg0dBLmMGB5WOPOM=;
	b=MTT214SXuAXS1+XZ9SE+sKPhRSkzT7sUwDtyCePPUzHhjPIUFEleIijKMzH78ek2Yu
	1qKsrMIJAVlkDGVONrCn/yTp29+KY3ffN/PGoUCWxKSTjDXv6lhWZz47WNI25YTPrwW9
	qpg6a55unrRJZ3ukRmh92ry6XN7MmPkzg5/5o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=OXlhvmrMZxU3uMRYTt8oyrDhLfGk74OkYk9X8GtvWiZAKGJF/fH18vKUKyYgDYzcr6
	ryFjgTItHyDY58s1+o7iF+Ta5k3NS3zptG+sQcz33ZBqsS6LcHfnBAkraXKqQo6U+nh+
	dktgjEUgV4xdaeesaUb+oD+/zWT1tMviPjV90=
MIME-Version: 1.0
Received: by 10.211.177.12 with SMTP id e12mr1191142ebp.8.1241357305920; Sun, 
	03 May 2009 06:28:25 -0700 (PDT)
In-Reply-To: <ca0f59980905030552g617ac936oa25977ff11d2ddb@mail.gmail.com>
References: <d7ead6de0905020502v7dada423m1b89619cb6419e59@mail.gmail.com>
	<ca0f59980905020708u7da52e8ctf23be22aa40f6f83@mail.gmail.com>
	<d7ead6de0905030212he843ebw95f39adeca7a85c4@mail.gmail.com>
	<ca0f59980905030537k2784d522g52119049034adca7@mail.gmail.com>
	<d7ead6de0905030539w1586eac1j837f3be335e01929@mail.gmail.com>
	<ca0f59980905030552g617ac936oa25977ff11d2ddb@mail.gmail.com>
Date: Sun, 3 May 2009 15:28:25 +0200
Message-ID: <d7ead6de0905030628j2de6d557x2ae7d93ef2b3c5a1@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174c3ef0423d9204690205bc
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [BUGFIX] lexer waits for space to terminate the varname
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
X-List-Received-Date: Sun, 03 May 2009 13:28:33 -0000

--0015174c3ef0423d9204690205bc
Content-Type: multipart/alternative; boundary=0015174c3ef0423d8504690205ba

--0015174c3ef0423d8504690205ba
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Sun, May 3, 2009 at 2:52 PM, Bean <bean123ch@gmail.com> wrote:

> On Sun, May 3, 2009 at 8:39 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> >
> >
> > On Sun, May 3, 2009 at 2:37 PM, Bean <bean123ch@gmail.com> wrote:
> >>
> >> Hi,
> >>
> >> On Sun, May 3, 2009 at 5:12 PM, Vladimir 'phcoder' Serbinenko
> >> <phcoder@gmail.com> wrote:
> >> > Hello
> >> >
> >> > On Sat, May 2, 2009 at 4:08 PM, Bean <bean123ch@gmail.com> wrote:
> >> >>
> >> >> Hi,
> >> >>
> >> >> I think there is problem with this patch. Consider ${aa}, the closing
> >> >> character "}" would be left out.
> >> >>
> >> >> Although you can remedy this by swapping:
> >> >>
> >> >>  { GRUB_PARSER_STATE_VARNAME, GRUB_PARSER_STATE_TEXT, ' ', 1},
> >> >>  { GRUB_PARSER_STATE_VARNAME2, GRUB_PARSER_STATE_TEXT, '}', 0},
> >> >
> >> > It's not the same starting state. However similar issue exists with '
> '
> >> > and
> >> > '\"'
> >>
> >> Oh right, I copy the wrong sample.
> >>
> >> >>
> >> >> so that '}' would be handled before ' ', but it's still not a good
> >> >> practice, as you have added a logic in code that would depend on the
> >> >> order of state_transitions, which is not apparent for casual code
> >> >> viewer.
> >> >
> >> > Perhaps we should switch to just ordering the transition rules instead
> >> > of
> >> > separate code for default value
> >> >>
> >> >> Also, ' ' might be used for other transition in the future,
> >> >> this code could break that. I suggest you use {} to enclose the
> >> >> variable that doesn't terminated with space,
> >> >
> >> > It can be a workaround  but the bug is still here. The following
> pieces
> >> > of
> >> > code fail:
> >> > 1) echo $hello;
> >> > 2) echo $hello
> >> >
> >>
> >> Yeah, and there are other varieties as well, such as -. Perhaps it'd
> >> be simpler to use your fix for now, but you should add some comment in
> >> the source code to indicate its purpose.
> >
> > What about making it rely on order of rules? It should make it more
> compact
>
> Hi,
>
> I'm sorry I don't quite follow, could you give an example ?
>
Something like this. Compile tested only


>
> --
> Bean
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

--0015174c3ef0423d8504690205ba
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><div class=3D"gmail_quote">On Sun, May 3, 2009 at 2:52 PM, Bean <span d=
ir=3D"ltr">&lt;<a href=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.com</=
a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"border-l=
eft: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left:=
 1ex;">
On Sun, May 3, 2009 at 8:39 PM, Vladimir &#39;phcoder&#39; Serbinenko<br>
<div><div></div><div class=3D"h5">&lt;<a href=3D"mailto:phcoder@gmail.com">=
phcoder@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt;<br>
&gt; On Sun, May 3, 2009 at 2:37 PM, Bean &lt;<a href=3D"mailto:bean123ch@g=
mail.com">bean123ch@gmail.com</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; Hi,<br>
&gt;&gt;<br>
&gt;&gt; On Sun, May 3, 2009 at 5:12 PM, Vladimir &#39;phcoder&#39; Serbine=
nko<br>
&gt;&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;=
 wrote:<br>
&gt;&gt; &gt; Hello<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; On Sat, May 2, 2009 at 4:08 PM, Bean &lt;<a href=3D"mailto:be=
an123ch@gmail.com">bean123ch@gmail.com</a>&gt; wrote:<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; Hi,<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; I think there is problem with this patch. Consider ${aa},=
 the closing<br>
&gt;&gt; &gt;&gt; character &quot;}&quot; would be left out.<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; Although you can remedy this by swapping:<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; =A0{ GRUB_PARSER_STATE_VARNAME, GRUB_PARSER_STATE_TEXT, &=
#39; &#39;, 1},<br>
&gt;&gt; &gt;&gt; =A0{ GRUB_PARSER_STATE_VARNAME2, GRUB_PARSER_STATE_TEXT, =
&#39;}&#39;, 0},<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; It&#39;s not the same starting state. However similar issue e=
xists with &#39; &#39;<br>
&gt;&gt; &gt; and<br>
&gt;&gt; &gt; &#39;\&quot;&#39;<br>
&gt;&gt;<br>
&gt;&gt; Oh right, I copy the wrong sample.<br>
&gt;&gt;<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; so that &#39;}&#39; would be handled before &#39; &#39;, =
but it&#39;s still not a good<br>
&gt;&gt; &gt;&gt; practice, as you have added a logic in code that would de=
pend on the<br>
&gt;&gt; &gt;&gt; order of state_transitions, which is not apparent for cas=
ual code<br>
&gt;&gt; &gt;&gt; viewer.<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; Perhaps we should switch to just ordering the transition rule=
s instead<br>
&gt;&gt; &gt; of<br>
&gt;&gt; &gt; separate code for default value<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; Also, &#39; &#39; might be used for other transition in t=
he future,<br>
&gt;&gt; &gt;&gt; this code could break that. I suggest you use {} to enclo=
se the<br>
&gt;&gt; &gt;&gt; variable that doesn&#39;t terminated with space,<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; It can be a workaround=A0 but the bug is still here. The foll=
owing pieces<br>
&gt;&gt; &gt; of<br>
&gt;&gt; &gt; code fail:<br>
&gt;&gt; &gt; 1) echo $hello;<br>
&gt;&gt; &gt; 2) echo $hello<br>
&gt;&gt; &gt;<br>
&gt;&gt;<br>
&gt;&gt; Yeah, and there are other varieties as well, such as -. Perhaps it=
&#39;d<br>
&gt;&gt; be simpler to use your fix for now, but you should add some commen=
t in<br>
&gt;&gt; the source code to indicate its purpose.<br>
&gt;<br>
&gt; What about making it rely on order of rules? It should make it more co=
mpact<br>
<br>
</div></div>Hi,<br>
<br>
I&#39;m sorry I don&#39;t quite follow, could you give an example ?<br>
<font color=3D"#888888"></font></blockquote><div>Something like this. Compi=
le tested only<br>=A0</div><blockquote class=3D"gmail_quote" style=3D"borde=
r-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-le=
ft: 1ex;">
<font color=3D"#888888"><br>
--<br>
</font><div><div></div><div class=3D"h5">Bean<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br>

--0015174c3ef0423d8504690205ba--
--0015174c3ef0423d9204690205bc
Content-Type: text/x-diff; charset=US-ASCII; name="lex_bugfix.diff"
Content-Disposition: attachment; filename="lex_bugfix.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fu9s2d330

ZGlmZiAtLWdpdCBhL2tlcm4vcGFyc2VyLmMgYi9rZXJuL3BhcnNlci5jCmluZGV4IDY4NWFiMjIu
LmVlNmIxNjkgMTAwNjQ0Ci0tLSBhL2tlcm4vcGFyc2VyLmMKKysrIGIva2Vybi9wYXJzZXIuYwpA
QCAtNDcsOCArNDcsOCBAQCBzdGF0aWMgc3RydWN0IGdydWJfcGFyc2VyX3N0YXRlX3RyYW5zaXRp
b24gc3RhdGVfdHJhbnNpdGlvbnNbXSA9CiAKICAgeyBHUlVCX1BBUlNFUl9TVEFURV9RVkFSLCBH
UlVCX1BBUlNFUl9TVEFURV9RVkFSTkFNRTIsICd7JywgMH0sCiAgIHsgR1JVQl9QQVJTRVJfU1RB
VEVfUVZBUiwgR1JVQl9QQVJTRVJfU1RBVEVfUVZBUk5BTUUsIDAsIDF9LAotICB7IEdSVUJfUEFS
U0VSX1NUQVRFX1FWQVJOQU1FLCBHUlVCX1BBUlNFUl9TVEFURV9EUVVPVEUsICcgJywgMX0sCiAg
IHsgR1JVQl9QQVJTRVJfU1RBVEVfUVZBUk5BTUUsIEdSVUJfUEFSU0VSX1NUQVRFX1RFWFQsICdc
IicsIDB9LAorICB7IEdSVUJfUEFSU0VSX1NUQVRFX1FWQVJOQU1FLCBHUlVCX1BBUlNFUl9TVEFU
RV9EUVVPVEUsICcgJywgMX0sCiAgIHsgR1JVQl9QQVJTRVJfU1RBVEVfUVZBUk5BTUUyLCBHUlVC
X1BBUlNFUl9TVEFURV9EUVVPVEUsICd9JywgMH0sCiAKICAgeyAwLCAwLCAwLCAwfQpAQCAtNjAs
OSArNjAsNyBAQCBncnViX3BhcnNlcl9zdGF0ZV90CiBncnViX3BhcnNlcl9jbWRsaW5lX3N0YXRl
IChncnViX3BhcnNlcl9zdGF0ZV90IHN0YXRlLCBjaGFyIGMsIGNoYXIgKnJlc3VsdCkKIHsKICAg
c3RydWN0IGdydWJfcGFyc2VyX3N0YXRlX3RyYW5zaXRpb24gKnRyYW5zaXRpb247Ci0gIHN0cnVj
dCBncnViX3BhcnNlcl9zdGF0ZV90cmFuc2l0aW9uICpuZXh0X21hdGNoID0gMDsKICAgc3RydWN0
IGdydWJfcGFyc2VyX3N0YXRlX3RyYW5zaXRpb24gZGVmYXVsdF90cmFuc2l0aW9uOwotICBpbnQg
Zm91bmQgPSAwOwogCiAgIGRlZmF1bHRfdHJhbnNpdGlvbi50b19zdGF0ZSA9IHN0YXRlOwogICBk
ZWZhdWx0X3RyYW5zaXRpb24ua2VlcF92YWx1ZSA9IDE7CkBAIC03MCwyNiArNjgsMjQgQEAgZ3J1
Yl9wYXJzZXJfY21kbGluZV9zdGF0ZSAoZ3J1Yl9wYXJzZXJfc3RhdGVfdCBzdGF0ZSwgY2hhciBj
LCBjaGFyICpyZXN1bHQpCiAgIC8qIExvb2sgZm9yIGEgZ29vZCB0cmFuc2xhdGlvbi4gICovCiAg
IGZvciAodHJhbnNpdGlvbiA9IHN0YXRlX3RyYW5zaXRpb25zOyB0cmFuc2l0aW9uLT5mcm9tX3N0
YXRlOyB0cmFuc2l0aW9uKyspCiAgICAgeworICAgICAgaWYgKHRyYW5zaXRpb24tPmZyb21fc3Rh
dGUgIT0gc3RhdGUpCisJY29udGludWU7CiAgICAgICAvKiBBbiBleGFjdCBtYXRjaCB3YXMgZm91
bmQsIHVzZSBpdC4gICovCi0gICAgICBpZiAodHJhbnNpdGlvbi0+ZnJvbV9zdGF0ZSA9PSBzdGF0
ZSAmJiB0cmFuc2l0aW9uLT5pbnB1dCA9PSBjKQotCXsKLQkgIGZvdW5kID0gMTsKLQkgIGJyZWFr
OwotCX0KKyAgICAgIGlmICh0cmFuc2l0aW9uLT5pbnB1dCA9PSBjKQorCWJyZWFrOworCisgICAg
ICBpZiAodHJhbnNpdGlvbi0+aW5wdXQgPT0gJyAnICYmICEgZ3J1Yl9pc2FscGhhIChjKSAKKwkg
ICYmICEgZ3J1Yl9pc2RpZ2l0IChjKSAmJiBjICE9ICdfJykKKwlicmVhazsKIAogICAgICAgLyog
QSBsZXNzIHBlcmZlY3QgbWF0Y2ggd2FzIGZvdW5kLCB1c2UgdGhpcyBvbmUgaWYgbm8gZXhhY3QK
IAkgbWF0Y2ggY2FuIGJlIGZvdW5kLiAgKi8KLSAgICAgIGlmICh0cmFuc2l0aW9uLT5mcm9tX3N0
YXRlID09IHN0YXRlICYmIHRyYW5zaXRpb24tPmlucHV0ID09IDApCi0JbmV4dF9tYXRjaCA9IHRy
YW5zaXRpb247CisgICAgICBpZiAodHJhbnNpdGlvbi0+aW5wdXQgPT0gMCkKKwlicmVhazsKICAg
ICB9CiAKLSAgaWYgKCEgZm91bmQpCi0gICAgewotICAgICAgaWYgKG5leHRfbWF0Y2gpCi0JdHJh
bnNpdGlvbiA9IG5leHRfbWF0Y2g7Ci0gICAgICBlbHNlCi0JdHJhbnNpdGlvbiA9ICZkZWZhdWx0
X3RyYW5zaXRpb247Ci0gICAgfQorICBpZiAoISB0cmFuc2l0aW9uLT5mcm9tX3N0YXRlKQorICAg
IHRyYW5zaXRpb24gPSAmZGVmYXVsdF90cmFuc2l0aW9uOwogCiAgIGlmICh0cmFuc2l0aW9uLT5r
ZWVwX3ZhbHVlKQogICAgICpyZXN1bHQgPSBjOwo=
--0015174c3ef0423d9204690205bc--


