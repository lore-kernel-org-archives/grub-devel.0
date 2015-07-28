Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZKCa1-0001l9-K9
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2015 17:38:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56292)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZKCZy-0001ke-8G
	for grub-devel@gnu.org; Tue, 28 Jul 2015 17:38:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZKCZw-0005jV-NN
	for grub-devel@gnu.org; Tue, 28 Jul 2015 17:38:30 -0400
Received: from mail-wi0-x232.google.com ([2a00:1450:400c:c05::232]:34240)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZKCZw-0005jF-CR
	for grub-devel@gnu.org; Tue, 28 Jul 2015 17:38:28 -0400
Received: by wibud3 with SMTP id ud3so197238237wib.1
	for <grub-devel@gnu.org>; Tue, 28 Jul 2015 14:38:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=B+M1Q3hNYeQXVuxLYCpggMcxXXELs6nTj2iDpQwzBE8=;
	b=ciT0a6Hms73XmvIxREm57D616Ww9DC4vWt4SC0Wwmq3knxzf1m4CtYlqVNLE8PfOT1
	dIFdnvFE9D4BM+8kiwLQqNZGIvkIHU/mN3OkpGbwuzcLxhruiD3srfJUPXd63eS32brF
	CMlgDaCu8/bRumLLCMuBVcCv4QxXwjj8N61J7jct/xOs8HxAjBiKswRkomDrbqC6BzNl
	mcCys4j1u2Jge8doDGpu0YRndSnKzN6NaLT1KSDDa9HoNVSFWuBiPvhqM/nGavGF8UF3
	1TOpM9d5ZcU2BJX7lMkwQ/yRwtcoh7EtvzxlgpZdOd2JYew1S4wUXTGGDnkK79JkEJSG
	iX3g==
MIME-Version: 1.0
X-Received: by 10.194.58.7 with SMTP id m7mr67331123wjq.109.1438119507137;
	Tue, 28 Jul 2015 14:38:27 -0700 (PDT)
Received: by 10.27.33.88 with HTTP; Tue, 28 Jul 2015 14:38:27 -0700 (PDT)
Received: by 10.27.33.88 with HTTP; Tue, 28 Jul 2015 14:38:27 -0700 (PDT)
In-Reply-To: <55B7CF21.3080808@jelmail.com>
References: <1435588260-29456-1-git-send-email-grub@jelmail.com>
	<55B7CF21.3080808@jelmail.com>
Date: Tue, 28 Jul 2015 23:38:27 +0200
Message-ID: <CAEaD8JO5pht8F6sKhSR4qvvsBSQ3QAwDTNgPDTO=aTLUY4fVMg@mail.gmail.com>
Subject: Re: Cryptomount enhancements - revised
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b86cf3e5e19bd051bf64a9a
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::232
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
X-List-Received-Date: Tue, 28 Jul 2015 21:38:32 -0000

--047d7b86cf3e5e19bd051bf64a9a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Other than 3 and 5 they require difficult configuration. Mapping devices in
GRUB isn't trivial. Those features are difficult to autoconfigure. Consider
"plain" mode: how will you find which disk is yours when you have 5 disks
all looking as random data?
Le 28 juil. 2015 8:59 PM, "John Lane" <grub@jelmail.com> a =C3=A9crit :

> On 29/06/15 15:30, John Lane wrote:
> > These patches provide extensions to the "cryptomount" command. There ar=
e
> five patches
> >
> >  [PATCH 1/5] Cryptomount support LUKS detached header
> >  Support LUKS detached headers so that the header can be separated from
> the data payload, e.g. by storing on external removable media such as a U=
SB
> key.
> >
> >  [PATCH 2/5] Cryptomount support key files
> >  Support key files so that passphrase entry can be suppressed. The
> passphrase can be stored in a "key file" that can be stored, for example,
> on external removable media such as a USB key.
> >
> >  [PATCH 3/5] cryptomount luks allow multiple passphrase attempts
> >  Allow a second attempt to enter a passphrase. If unlocking fails on th=
e
> first attempt then the user is presented with the passphrase entry prompt
> again. If a key file is given that does not unlock the device then the us=
er
> is given the opportunity to enter a passphrase.
> >
> >  [PATCH 4/5] Cryptomount support plain dm-crypt
> >  Support plain dm-crypt mode. Allow plain volumes to be opened. This is
> largely a re-factoring of exisitng code to allow the crypto routines be
> used independently of LUKS.
> >
> >  [PATCH 5/5] Cryptomount support for hyphens in UUID
> >  Support for hyphens in UUID. The "-u" option of cryptomount accepts a
> UUID. This option allows that to be delimited with hyphens so that the sa=
me
> format can be given to Grub as is passed to the Linux kernel boot options=
.
> >
> >
> > This is a revised patch set following feedback from patches sent on
> 16/6/15.
> >
> >  grub-core/disk/cryptodisk.c | 382
> ++++++++++++++++++++++++++++++++++++++++++++++++++--
> >  grub-core/disk/geli.c       |   9 +-
> >  grub-core/disk/luks.c       | 508
> +++++++++++++++++++++++++--------------------------------------------
> >  include/grub/cryptodisk.h   |  18 ++-
> >  4 files changed, 581 insertions(+), 336 deletions(-)
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> Just wondering if there's any feedback on these patches... It's been a
> while since I posted them.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b86cf3e5e19bd051bf64a9a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Other than 3 and 5 they require difficult configuration. Map=
ping devices in GRUB isn&#39;t trivial. Those features are difficult to aut=
oconfigure. Consider &quot;plain&quot; mode: how will you find which disk i=
s yours when you have 5 disks all looking as random data?</p>
<div class=3D"gmail_quote">Le=C2=A028 juil. 2015 8:59 PM, &quot;John Lane&q=
uot; &lt;<a href=3D"mailto:grub@jelmail.com">grub@jelmail.com</a>&gt; a =C3=
=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On 29=
/06/15 15:30, John Lane wrote:<br>
&gt; These patches provide extensions to the &quot;cryptomount&quot; comman=
d. There are five patches<br>
&gt;<br>
&gt;=C2=A0 [PATCH 1/5] Cryptomount support LUKS detached header<br>
&gt;=C2=A0 Support LUKS detached headers so that the header can be separate=
d from the data payload, e.g. by storing on external removable media such a=
s a USB key.<br>
&gt;<br>
&gt;=C2=A0 [PATCH 2/5] Cryptomount support key files<br>
&gt;=C2=A0 Support key files so that passphrase entry can be suppressed. Th=
e passphrase can be stored in a &quot;key file&quot; that can be stored, fo=
r example, on external removable media such as a USB key.<br>
&gt;<br>
&gt;=C2=A0 [PATCH 3/5] cryptomount luks allow multiple passphrase attempts<=
br>
&gt;=C2=A0 Allow a second attempt to enter a passphrase. If unlocking fails=
 on the first attempt then the user is presented with the passphrase entry =
prompt again. If a key file is given that does not unlock the device then t=
he user is given the opportunity to enter a passphrase.<br>
&gt;<br>
&gt;=C2=A0 [PATCH 4/5] Cryptomount support plain dm-crypt<br>
&gt;=C2=A0 Support plain dm-crypt mode. Allow plain volumes to be opened. T=
his is largely a re-factoring of exisitng code to allow the crypto routines=
 be used independently of LUKS.<br>
&gt;<br>
&gt;=C2=A0 [PATCH 5/5] Cryptomount support for hyphens in UUID<br>
&gt;=C2=A0 Support for hyphens in UUID. The &quot;-u&quot; option of crypto=
mount accepts a UUID. This option allows that to be delimited with hyphens =
so that the same format can be given to Grub as is passed to the Linux kern=
el boot options.<br>
&gt;<br>
&gt;<br>
&gt; This is a revised patch set following feedback from patches sent on 16=
/6/15.<br>
&gt;<br>
&gt;=C2=A0 grub-core/disk/cryptodisk.c | 382 ++++++++++++++++++++++++++++++=
++++++++++++++++++++--<br>
&gt;=C2=A0 grub-core/disk/geli.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A09 =
+-<br>
&gt;=C2=A0 grub-core/disk/luks.c=C2=A0 =C2=A0 =C2=A0 =C2=A0| 508 ++++++++++=
+++++++++++++++--------------------------------------------<br>
&gt;=C2=A0 include/grub/cryptodisk.h=C2=A0 =C2=A0|=C2=A0 18 ++-<br>
&gt;=C2=A0 4 files changed, 581 insertions(+), 336 deletions(-)<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
&gt;<br>
Just wondering if there&#39;s any feedback on these patches... It&#39;s bee=
n a<br>
while since I posted them.<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--047d7b86cf3e5e19bd051bf64a9a--

