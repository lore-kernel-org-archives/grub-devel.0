Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ag8sr-00028z-QT
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2016 06:40:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60050)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ag8sY-0001k6-0U
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:40:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ag8rs-0007aP-My
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:40:37 -0400
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:34619)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ag8rs-0007aE-9w
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:39:56 -0400
Received: by mail-wm0-x236.google.com with SMTP id p65so183297902wmp.1
	for <grub-devel@gnu.org>; Wed, 16 Mar 2016 03:39:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=qSDZHjGnpkmH0vCDcNepcu4PdlaxO3rPftPnlHug81A=;
	b=N0NShS/nztGN51Rvnqw0bPGBACGvYREdlYQ4IcCSR9easDHfHmZa/1IYZjsCLJEHKk
	NVGj0qU99QdWTn0YpTR3bjxUPpinxAc29MK+V6TL0qktgnNksVk5ok86fn3EMpqigSoI
	mtDbcqKFuoNYCbXshsObd8JNaJynZq4pHyz4/6gFK++2xHKMAg03ZvmDp8NzZQZxsdSz
	qFnNG1KAKfm6j9LcdQD4vCaWVqKNL+ov3MC495CGSubhprzzKyLWIYHqadytRhXh7T7z
	dPC5YmsrNxWOly0ZqjwrX7xae+ff250MwucI6GMrqkojOl5uXEEhBTg2RvJldeDOxSJE
	T9kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=qSDZHjGnpkmH0vCDcNepcu4PdlaxO3rPftPnlHug81A=;
	b=KoclM8A66yVQ72RSGFfoDB3KFxETZKTrG44JyHxpD4oIGHu3ft8E+H6YGkOkUrO9dR
	fltcSdsYe6Nr8xkcgatqZLxaC0+Nw6zON7AhIHpSQH/r1hkKReEEoQ3bwhwHlV3vCKRB
	sXRtVjZJnenFPnxZ3HhuTSeNNarXbfjowhvYXVYAy4EVDjHiFDHt0j6LC9HP+FdM6qT8
	faOA99zG+puheODHY0OiZIFHYPMy+6q7Dd+k+/qCz0aEvhge6o36JD/ClYN8TEErH6Wg
	jvIIVOVAkeiTnKZAE/XG9pVtR1HTi3hEojs4wh8EYkifaxcISGTbPRlOUuRmji16/VLV
	U1Jw==
X-Gm-Message-State: AD7BkJIjS76bEJWKH7Ay1FBI1U3Nu2lKcEZHqsgH5+XJSsYPAAXK1OdkHkIYmFfeQZjXBb0m/RpqEt0n4HOwcQ==
MIME-Version: 1.0
X-Received: by 10.194.121.136 with SMTP id lk8mr3304406wjb.92.1458124795498;
	Wed, 16 Mar 2016 03:39:55 -0700 (PDT)
Received: by 10.28.22.211 with HTTP; Wed, 16 Mar 2016 03:39:55 -0700 (PDT)
In-Reply-To: <D5F25A44-6157-46FB-B717-A7ED06FD01C8@me.com>
References: <1458055562-24950-1-git-send-email-daniel.kiper@oracle.com>
	<1458055562-24950-4-git-send-email-daniel.kiper@oracle.com>
	<20160315234646.GE29495@char.us.oracle.com>
	<20160316100214.GF31771@olila.local.net-space.pl>
	<D5F25A44-6157-46FB-B717-A7ED06FD01C8@me.com>
Date: Wed, 16 Mar 2016 11:39:55 +0100
Message-ID: <CAEaD8JMaJpkcvUhpxeKNQK7YP7s492ZsqRmg13kO7pXSSAdOOg@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v4 3/4 - FOR REVIEW ONLY] multiboot2: Do not pass
	memory maps to image if EFI boot services are enabled
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Toomas Soome <tsoome@me.com>
Content-Type: multipart/alternative; boundary=089e01227f4279592b052e282257
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::236
Cc: "jgross@suse.com" <jgross@suse.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	"fu.wei@linaro.org" <fu.wei@linaro.org>,
	"eric.snowberg@oracle.com" <eric.snowberg@oracle.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	"andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
	"cardoe@cardoe.com" <cardoe@cardoe.com>,
	"pgnet.dev@gmail.com" <pgnet.dev@gmail.com>,
	"roy.franz@linaro.org" <roy.franz@linaro.org>,
	"ning.sun@intel.com" <ning.sun@intel.com>,
	"david.vrabel@citrix.com" <david.vrabel@citrix.com>,
	"jbeulich@suse.com" <jbeulich@suse.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"qiaowei.ren@intel.com" <qiaowei.ren@intel.com>,
	"richard.l.maliszewski@intel.com" <richard.l.maliszewski@intel.com>,
	"gang.wei@intel.com" <gang.wei@intel.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	"seth.goldberg@oracle.com" <seth.goldberg@oracle.com>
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
X-List-Received-Date: Wed, 16 Mar 2016 10:40:56 -0000

--089e01227f4279592b052e282257
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wednesday, March 16, 2016, Toomas Soome <tsoome@me.com> wrote:

>
> > On 16. m=C3=A4rts 2016, at 12:02, Daniel Kiper <daniel.kiper@oracle.com
> <javascript:;>> wrote:
> >
> > On Tue, Mar 15, 2016 at 07:46:46PM -0400, Konrad Rzeszutek Wilk wrote:
> >> On Tue, Mar 15, 2016 at 04:26:00PM +0100, Daniel Kiper wrote:
> >>> Do not pass memory maps to image if it asked for EFI boot services.
> >>
> >> .. I would change this sentence a bit.
> >>
> >> If image requested EFI boot services then skip multiboot2 memory maps.
> >>
> >>> Main reason for not providing maps is because they will likely be
> >>> invalid. We do a few allocations after filling them, e.g. for relocat=
or
> >>> needs. Usually we do not care as we would already finish boot service=
s.
> >>
> >> s/would already finish/would have finished/ ?
> >>
> >>> If we keep boot services then it is easier to not provide maps.
> However,
> >>
> >> s/easier/safer?/
> >>
> >>> if image needs memory maps and they are not provided by bootloader th=
en
> >>> it should get them itself just before ExitBootServices() call.
> >>
> >> s/them// ?
> >>
> >> That is making an assumption that the user of Multiboot2 + EFI will
> >> do this. Which is OK since only Xen is using it.. but is this
> >> inline with the spec? Can you ignore not providing this information?
> >
> > AIUI, spec does not require that anything must be provided. Of course
> > on every platform GRUB2 should provide minimal set of system informatio=
n
> > to properly boot loaded image. However, docs does not say which set mak=
e
> > sense or not. This is role of image to know what it requires to properl=
y
> > run on a given platform. And I think that it make sense.
> >
> >> That aside - why not sync the multiboot memory map with what
> >> the EFI one will be? Or is it too to complex to move the memory map
> >> creation to a later phase of the bootup?
> >
> > IIRC, GRUB2 does some allocations after getting memory map and it is
> > quite complicated to change that.
> >
> >> Wish there was some multboot memory map flag indicating
> 'STALE-CHECK-EFI'..
> >
> > Why provide map which is invalid and must be verified with something
> else?
> > Let's ignore (do not provide) invalid data and use correct one without
> > any additional (unneeded) checks.
> >
>
> If you are *not* calling exit efi boot services from grub, there is no
> sense to provide EFI memory map at all, because to exit boot services [fr=
om
> OS], you *have to* fetch current memory map to get the map key to exit bo=
ot
> services.
>
But this doesn't apply for e820-like and simple maps which are unaffected
by bootloader allocations

>
> basically it means, if BS is not disabled and grub is still providing EFI
> memory map, the OS has to assume this map is not valid - which is bad and
> better not to provide (potentially) invalid data in first place.
>
> rgds,
> toomas



--=20
Regards
Vladimir 'phcoder' Serbinenko

--089e01227f4279592b052e282257
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Wednesday, March 16, 2016, Toomas Soome &lt;<a href=3D"mailto:ts=
oome@me.com">tsoome@me.com</a>&gt; wrote:<br><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
><br>
&gt; On 16. m=C3=A4rts 2016, at 12:02, Daniel Kiper &lt;<a href=3D"javascri=
pt:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;daniel.kiper@oracle.com&#39=
;)">daniel.kiper@oracle.com</a>&gt; wrote:<br>
&gt;<br>
&gt; On Tue, Mar 15, 2016 at 07:46:46PM -0400, Konrad Rzeszutek Wilk wrote:=
<br>
&gt;&gt; On Tue, Mar 15, 2016 at 04:26:00PM +0100, Daniel Kiper wrote:<br>
&gt;&gt;&gt; Do not pass memory maps to image if it asked for EFI boot serv=
ices.<br>
&gt;&gt;<br>
&gt;&gt; .. I would change this sentence a bit.<br>
&gt;&gt;<br>
&gt;&gt; If image requested EFI boot services then skip multiboot2 memory m=
aps.<br>
&gt;&gt;<br>
&gt;&gt;&gt; Main reason for not providing maps is because they will likely=
 be<br>
&gt;&gt;&gt; invalid. We do a few allocations after filling them, e.g. for =
relocator<br>
&gt;&gt;&gt; needs. Usually we do not care as we would already finish boot =
services.<br>
&gt;&gt;<br>
&gt;&gt; s/would already finish/would have finished/ ?<br>
&gt;&gt;<br>
&gt;&gt;&gt; If we keep boot services then it is easier to not provide maps=
. However,<br>
&gt;&gt;<br>
&gt;&gt; s/easier/safer?/<br>
&gt;&gt;<br>
&gt;&gt;&gt; if image needs memory maps and they are not provided by bootlo=
ader then<br>
&gt;&gt;&gt; it should get them itself just before ExitBootServices() call.=
<br>
&gt;&gt;<br>
&gt;&gt; s/them// ?<br>
&gt;&gt;<br>
&gt;&gt; That is making an assumption that the user of Multiboot2 + EFI wil=
l<br>
&gt;&gt; do this. Which is OK since only Xen is using it.. but is this<br>
&gt;&gt; inline with the spec? Can you ignore not providing this informatio=
n?<br>
&gt;<br>
&gt; AIUI, spec does not require that anything must be provided. Of course<=
br>
&gt; on every platform GRUB2 should provide minimal set of system informati=
on<br>
&gt; to properly boot loaded image. However, docs does not say which set ma=
ke<br>
&gt; sense or not. This is role of image to know what it requires to proper=
ly<br>
&gt; run on a given platform. And I think that it make sense.<br>
&gt;<br>
&gt;&gt; That aside - why not sync the multiboot memory map with what<br>
&gt;&gt; the EFI one will be? Or is it too to complex to move the memory ma=
p<br>
&gt;&gt; creation to a later phase of the bootup?<br>
&gt;<br>
&gt; IIRC, GRUB2 does some allocations after getting memory map and it is<b=
r>
&gt; quite complicated to change that.<br>
&gt;<br>
&gt;&gt; Wish there was some multboot memory map flag indicating &#39;STALE=
-CHECK-EFI&#39;..<br>
&gt;<br>
&gt; Why provide map which is invalid and must be verified with something e=
lse?<br>
&gt; Let&#39;s ignore (do not provide) invalid data and use correct one wit=
hout<br>
&gt; any additional (unneeded) checks.<br>
&gt;<br>
<br>
If you are *not* calling exit efi boot services from grub, there is no sens=
e to provide EFI memory map at all, because to exit boot services [from OS]=
, you *have to* fetch current memory map to get the map key to exit boot se=
rvices.<br></blockquote><div>But this doesn&#39;t apply for e820-like and s=
imple maps which are unaffected by bootloader allocations=C2=A0</div><block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc=
 solid;padding-left:1ex">
<br>
basically it means, if BS is not disabled and grub is still providing EFI m=
emory map, the OS has to assume this map is not valid - which is bad and be=
tter not to provide (potentially) invalid data in first place.<br>
<br>
rgds,<br>
toomas</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Ser=
binenko<br><br>

--089e01227f4279592b052e282257--

