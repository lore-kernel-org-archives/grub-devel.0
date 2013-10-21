Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYJXA-0006LF-En
	for mharc-grub-devel@gnu.org; Mon, 21 Oct 2013 13:44:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58139)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VYJX7-0006Kz-Cl
	for grub-devel@gnu.org; Mon, 21 Oct 2013 13:44:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VYJX5-0003Cg-3S
	for grub-devel@gnu.org; Mon, 21 Oct 2013 13:44:49 -0400
Received: from mail-ie0-x22a.google.com ([2607:f8b0:4001:c03::22a]:63546)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VYJX4-0003Ca-Rj
	for grub-devel@gnu.org; Mon, 21 Oct 2013 13:44:47 -0400
Received: by mail-ie0-f170.google.com with SMTP id at1so12391753iec.15
	for <grub-devel@gnu.org>; Mon, 21 Oct 2013 10:44:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=e+kKD4ETucSrOGlZ8eMhUu9CMKbnLkTzq8iYE93g98Q=;
	b=Vzi53LYw1UqtXO7AObRi8RCb0HNwkzoadyLMKy+2e4/juI5WqYWw44Rg1/hgKWYHBy
	T+Y4U1GUpR6tbQaJEfXs/88/dAIQB8mNqd2rFqXJte1QAO9SZUKSLraJBoUnY4og/YDn
	y/tdqUxkjpDkTbQkKaPANXQjyW0g5Q6/43HYMSCqmx0A6MYKRlp01/qnOhYR5nFTuu1c
	jRtfewXi2Cv42DVMIxM9upzXOC1eLdv7+7Mn/CkwZrpMe85OnGJERIsuIPh+CHQ8lolR
	0aDaMXtAIzOQVtPBn+ZTOFJafhUnh6FbjdtaIM6AKKU6MzfhmqGk7Sou6B1tmFTW/83i
	hCeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=e+kKD4ETucSrOGlZ8eMhUu9CMKbnLkTzq8iYE93g98Q=;
	b=CeJq5v2aP0YaJVn4D+8R+RlA1dgLQ23AdJbsDT/76UjKejYCTuh+SzXzI8hxWacm79
	LMU+vWllVeZTP1ykcJcoF//B+iDd6QmAS4t24aVN1kH0Es5py25qw43S49VUnpEke9qZ
	AaYekOqH0umO9cofolXPuzKK6ZjPru9rMnRkIUfD8jmdiOs7qbCnznKmdVwT9ceszdwa
	nnFM4++V2Xwu8OmjtPB1MeIarSENbHEzQCtrcbXsPEPaBFU7xrIBnSPruWprwlFs+Kgd
	Ia60h+461ikvO7TP74iuaWlTdYSGPjZLciO1Bm3/POrijJBbEiBDVNOjk8oY6Z31obZb
	YMJQ==
X-Gm-Message-State: ALoCoQkJecc6UXBnJJkm6htjgQFe7vwbxw34DZ6yNBbABkdA+l0vUXfIoGa8AJZRfRiM0mO1iq1zk0Tt3J6ig1+aPgvmSdAar024Z5zGVEdf2eR0LdCNKmDFNCYWgKClsGx4cnXPlOI9rQw4oqN1oSTD0aXVtpnxheLDNohi5rmhtdaqNfrl45KkdOtB6ajHF35/N7dqlIqs
MIME-Version: 1.0
X-Received: by 10.50.178.167 with SMTP id cz7mr10104066igc.7.1382377486021;
	Mon, 21 Oct 2013 10:44:46 -0700 (PDT)
Received: by 10.64.232.9 with HTTP; Mon, 21 Oct 2013 10:44:45 -0700 (PDT)
In-Reply-To: <52656587.6040201@gmail.com>
References: <CADtfRCUUA_h4+VmoBiSj+qX2FD-XrQMqFcW8nSboo0ZoRNGyZA@mail.gmail.com>
	<52605A25.5040300@gmail.com>
	<20131018064404.4f7983fc@opensuse.site>
	<52656587.6040201@gmail.com>
Date: Mon, 21 Oct 2013 10:44:45 -0700
Message-ID: <CADtfRCX2ptTNphUA8_eAkKqj=eLXXjwXFydGaDum=Lv-MZ8Mpg@mail.gmail.com>
Subject: Re: RFC: should the 'trust' and 'verify_detached' commands respect
	'check_signatures=enforce'?
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=089e0158b2e2000f8304e943d770
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22a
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
X-List-Received-Date: Mon, 21 Oct 2013 17:44:50 -0000

--089e0158b2e2000f8304e943d770
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 21, 2013 at 10:33 AM, Vladimir '=CF=86-coder/phcoder' Serbinenk=
o <
phcoder@gmail.com> wrote:

> On 18.10.2013 04:44, Andrey Borzenkov wrote:
> > =D0=92 Thu, 17 Oct 2013 23:44:05 +0200
> > Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=
=D0=B8=D1=88=D0=B5=D1=82:
> >
> >> On 17.10.2013 20:28, Jonathan McCune wrote:
> >>> Presently the 'trust' and 'verify_detached' commands disable all
> filters
> >>> (e.g., verify.c:grub_cmd_trust() calls grub_file_filter_disable_all()=
)
> >>> when opening a file containing a public key (note the distinction fro=
m
> >>> verify_detached implicitly using an already-loaded key).
> >>
> >> This is the intended behaviour. Usecase to manually add keys when
> >> needed. Your proposal is for other usecases which would probably requi=
re
> >> special arguments or separate functions.
> >>
> >
> > This has the same MITM problem we already discussed and that was fixed
> > if pubkey filter is used - you cannot actually know that key you trust
> > is the same as key you verified. So I think that at least by default
> > "trust" should not disable pubkey filter.
> >
> > verify_detached probably should, but may be only for file that is
> > verified itself, bit for pubkey.
> >
> I didn't oppose to a command or options having the described
> functionality. Thinking about it, I have to agree that default behaviour
> should be paranoid with options to relax it. Would you or Jonathan
> prepare a patch to change the behaviour with an option to restore
> current behaviour?
>

How about addressing this by adding a --skip-sig option to both trust and
verify_detached, that disables signature checking for the loaded public
key?  This would be similar in structure to the --skip-sig option to
load_env, and the consistent use of --skip-sig would hopefully make things
easier on the author of a .cfg file.  It's mildly confusing to say
verify_detached --skip-sig since the whole point of that command is to
check a signature, but the documentation can make it clear.

I can prepare a patch but it could be a week or more before I have time to
do so.

Thanks,
-Jon

--089e0158b2e2000f8304e943d770
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">On Mon, Oct 21, 2013 at 10:33 AM, Vladimir &#39;=CF=86-cod=
er/phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@=
gmail.com" target=3D"_blank">phcoder@gmail.com</a>&gt;</span> wrote:<br><di=
v class=3D"gmail_extra">
<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div class=3D"im"=
>On 18.10.2013 04:44, Andrey Borzenkov wrote:<br>
&gt; =D0=92 Thu, 17 Oct 2013 23:44:05 +0200<br>
&gt; Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko &lt;<a href=3D"mail=
to:phcoder@gmail.com">phcoder@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:<br>
&gt;<br>
&gt;&gt; On 17.10.2013 20:28, Jonathan McCune wrote:<br>
&gt;&gt;&gt; Presently the &#39;trust&#39; and &#39;verify_detached&#39; co=
mmands disable all filters<br>
&gt;&gt;&gt; (e.g., verify.c:grub_cmd_trust() calls grub_file_filter_disabl=
e_all())<br>
&gt;&gt;&gt; when opening a file containing a public key (note the distinct=
ion from<br>
&gt;&gt;&gt; verify_detached implicitly using an already-loaded key).<br>
&gt;&gt;<br>
&gt;&gt; This is the intended behaviour. Usecase to manually add keys when<=
br>
&gt;&gt; needed. Your proposal is for other usecases which would probably r=
equire<br>
&gt;&gt; special arguments or separate functions.<br>
&gt;&gt;<br>
&gt;<br>
&gt; This has the same MITM problem we already discussed and that was fixed=
<br>
&gt; if pubkey filter is used - you cannot actually know that key you trust=
<br>
&gt; is the same as key you verified. So I think that at least by default<b=
r>
&gt; &quot;trust&quot; should not disable pubkey filter.<br>
&gt;<br>
&gt; verify_detached probably should, but may be only for file that is<br>
&gt; verified itself, bit for pubkey.<br>
&gt;<br>
</div>I didn&#39;t oppose to a command or options having the described<br>
functionality. Thinking about it, I have to agree that default behaviour<br=
>
should be paranoid with options to relax it. Would you or Jonathan<br>
prepare a patch to change the behaviour with an option to restore<br>
current behaviour?<br></blockquote><div><br></div><div>How about addressing=
 this by adding a --skip-sig option to both trust and verify_detached, that=
 disables signature checking for the loaded public key? =C2=A0This would be=
 similar in structure to the --skip-sig option to load_env, and the consist=
ent use of --skip-sig would hopefully make things easier on the author of a=
 .cfg file. =C2=A0It&#39;s mildly confusing to say verify_detached --skip-s=
ig since the whole point of that command is to check a signature, but the d=
ocumentation can make it clear.</div>
<div><br></div><div>I can prepare a patch but it could be a week or more be=
fore I have time to do so.</div><div><br></div><div>Thanks,</div><div>-Jon<=
/div><div><br></div><div><br></div><div><br></div><div>=C2=A0</div></div></=
div>
</div>

--089e0158b2e2000f8304e943d770--

