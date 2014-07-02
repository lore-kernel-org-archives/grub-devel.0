Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X2G3b-0006Lq-Qi
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2014 04:38:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37318)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X2G3Z-0006LU-H4
	for grub-devel@gnu.org; Wed, 02 Jul 2014 04:38:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X2G3X-0005qz-B2
	for grub-devel@gnu.org; Wed, 02 Jul 2014 04:38:21 -0400
Received: from mail-yk0-x22a.google.com ([2607:f8b0:4002:c07::22a]:52850)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X2G3X-0005qr-5a
	for grub-devel@gnu.org; Wed, 02 Jul 2014 04:38:19 -0400
Received: by mail-yk0-f170.google.com with SMTP id q9so6394892ykb.1
	for <grub-devel@gnu.org>; Wed, 02 Jul 2014 01:38:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=wv4AXPqVIhkY0dEvcfvXmCOX0vIjb8tCRB9Q91zwDWc=;
	b=BVFf4c/ly28X2sAZOAT/QAA+cxubDhHtD2lrS0c84dgomouZ+f/TKnxPMO4E/xEbqq
	i4Z9zd17Z6EI9v+P7cgdNRgeBMZkM3MToqSCXdbLjACDySXPsJy0UoQTwn14g/2McaUX
	Sjzs7KT+C4SfPZJOo7NraItSYYAfpknyYhr0iCF5v+hCEEiD4kMADsQxAbWgIdzapptU
	8uxIloLfVlRbkXN5oGqju+lpvF7lFKrTM8H8NuVuOMOJbHsf3klm2oBERY2jthshHcc/
	VGlY0qxgNdywgK4SyRcTZnj8GZtUhBK2g41rUJzK/KqCpYGpdkK7XqlfooL+rkWlEun7
	Pd1g==
MIME-Version: 1.0
X-Received: by 10.236.200.228 with SMTP id z64mr2185201yhn.140.1404290298447; 
	Wed, 02 Jul 2014 01:38:18 -0700 (PDT)
Received: by 10.170.43.70 with HTTP; Wed, 2 Jul 2014 01:38:18 -0700 (PDT)
Received: by 10.170.43.70 with HTTP; Wed, 2 Jul 2014 01:38:18 -0700 (PDT)
In-Reply-To: <53B3E079020000780001F56C@mail.emea.novell.com>
References: <53B2DC70.1040109@ubuntu.com>
	<20140701201814.6234200d@opensuse.site>
	<53B2FDAE.7030506@ubuntu.com>
	<53B3E079020000780001F56C@mail.emea.novell.com>
Date: Wed, 2 Jul 2014 10:38:18 +0200
Message-ID: <CAEaD8JMzOvH2=_do9a_eXod02MmYELu52NrzKiRYjTdhzdFJjg@mail.gmail.com>
Subject: Re: [Xen-devel] Loading a 32 bit kernel from 64 bit grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf303f63e8668e1004fd31d0f2
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::22a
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
X-List-Received-Date: Wed, 02 Jul 2014 08:38:23 -0000

--20cf303f63e8668e1004fd31d0f2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 2 Jul 2014 10:36, "Jan Beulich" <JBeulich@suse.com> wrote:
>
> >>> On 01.07.14 at 20:27, <psusi@ubuntu.com> wrote:
> > -----BEGIN PGP SIGNED MESSAGE-----
> > Hash: SHA1
> >
> > On 7/1/2014 12:18 PM, Andrey Borzenkov wrote:
> >> =D0=92 Tue, 01 Jul 2014 12:06:08 -0400 Phillip Susi <psusi@ubuntu.com>
> >> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >>
> >>> -----BEGIN PGP SIGNED MESSAGE----- Hash: SHA1
> >>
> >>> I have been trying to fix grub to load a 32 bit kernel from the
> >>> 64 bit xen build.  After fixing up one or two minor issues with
> >>> the elf loader, I believe I now have it to the point where it
> >>> jumps correctly to the 32 bit kernel and it crashes there, since
> >>> it is 32 bit code still executing on a cpu in 64 bit mode.  The
> >>> question is how to return the cpu to 32 bit mode *under xen*?
> >>
> >>
> >> IIRC it was already discussed not long ago and it seems to be Xen
> >> limitation. You probably need to ask on xen-devel to be sure.
> >>
> >> Is it not more simple to use 32 bit grub with 32 bit kernel to
> >> start with?
> >
> > The problem with that is that you have to know in advance which kernel
> > you are going to boot.  That makes configuring virtual hosts harder;
> > they just want one grub image they can use to chainload whatever the
> > guest wants to install in their domain.
> >
> > Also there must be a way to do this otherwise a 64 bit kernel running
> > under xen wouldn't be able to execute a 32 bit binary.  I suppose I'll
> > Cc xen-devel.
>
> Perhaps there's some confusion about what "kernel" here means:
> The thing that's the kernel from GrUB's perspective is the hypervisor,
> i.e. xen.gz or xen.efi. While the former expects to be entered in 32-bit
> mode, on the Xen side we all agree that this isn't the way things
> should work under UEFI; Daniel already proposed how to handle this
> case (Xen should be entered in 64-bit mode, with ExitBootServices()
> not having got called yet).
>
> The thing that you'd traditionally call kernel (e.g. Linux) can be 32-
> or 64-bit irrespective of GrUB's bitness: Xen knows how to load either
> (both for Dom0 and, likely irrelevant here, DomU).
>
Actually you're the first one to speak about dom0 here. Whole discussion
was about domU.
> Jan
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--20cf303f63e8668e1004fd31d0f2
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On 2 Jul 2014 10:36, &quot;Jan Beulich&quot; &lt;<a href=3D"mailto:JBeulich=
@suse.com">JBeulich@suse.com</a>&gt; wrote:<br>
&gt;<br>
&gt; &gt;&gt;&gt; On 01.07.14 at 20:27, &lt;<a href=3D"mailto:psusi@ubuntu.=
com">psusi@ubuntu.com</a>&gt; wrote:<br>
&gt; &gt; -----BEGIN PGP SIGNED MESSAGE-----<br>
&gt; &gt; Hash: SHA1<br>
&gt; &gt;<br>
&gt; &gt; On 7/1/2014 12:18 PM, Andrey Borzenkov wrote:<br>
&gt; &gt;&gt; =D0=92 Tue, 01 Jul 2014 12:06:08 -0400 Phillip Susi &lt;<a hr=
ef=3D"mailto:psusi@ubuntu.com">psusi@ubuntu.com</a>&gt;<br>
&gt; &gt;&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; -----BEGIN PGP SIGNED MESSAGE----- Hash: SHA1<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; I have been trying to fix grub to load a 32 bit kernel fr=
om the<br>
&gt; &gt;&gt;&gt; 64 bit xen build. =C2=A0After fixing up one or two minor =
issues with<br>
&gt; &gt;&gt;&gt; the elf loader, I believe I now have it to the point wher=
e it<br>
&gt; &gt;&gt;&gt; jumps correctly to the 32 bit kernel and it crashes there=
, since<br>
&gt; &gt;&gt;&gt; it is 32 bit code still executing on a cpu in 64 bit mode=
. =C2=A0The<br>
&gt; &gt;&gt;&gt; question is how to return the cpu to 32 bit mode *under x=
en*?<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; IIRC it was already discussed not long ago and it seems to be=
 Xen<br>
&gt; &gt;&gt; limitation. You probably need to ask on xen-devel to be sure.=
<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Is it not more simple to use 32 bit grub with 32 bit kernel t=
o<br>
&gt; &gt;&gt; start with?<br>
&gt; &gt;<br>
&gt; &gt; The problem with that is that you have to know in advance which k=
ernel<br>
&gt; &gt; you are going to boot. =C2=A0That makes configuring virtual hosts=
 harder;<br>
&gt; &gt; they just want one grub image they can use to chainload whatever =
the<br>
&gt; &gt; guest wants to install in their domain.<br>
&gt; &gt;<br>
&gt; &gt; Also there must be a way to do this otherwise a 64 bit kernel run=
ning<br>
&gt; &gt; under xen wouldn&#39;t be able to execute a 32 bit binary. =C2=A0=
I suppose I&#39;ll<br>
&gt; &gt; Cc xen-devel.<br>
&gt;<br>
&gt; Perhaps there&#39;s some confusion about what &quot;kernel&quot; here =
means:<br>
&gt; The thing that&#39;s the kernel from GrUB&#39;s perspective is the hyp=
ervisor,<br>
&gt; i.e. xen.gz or xen.efi. While the former expects to be entered in 32-b=
it<br>
&gt; mode, on the Xen side we all agree that this isn&#39;t the way things<=
br>
&gt; should work under UEFI; Daniel already proposed how to handle this<br>
&gt; case (Xen should be entered in 64-bit mode, with ExitBootServices()<br=
>
&gt; not having got called yet).<br>
&gt;<br>
&gt; The thing that you&#39;d traditionally call kernel (e.g. Linux) can be=
 32-<br>
&gt; or 64-bit irrespective of GrUB&#39;s bitness: Xen knows how to load ei=
ther<br>
&gt; (both for Dom0 and, likely irrelevant here, DomU).<br>
&gt;<br>
Actually you&#39;re the first one to speak about dom0 here. Whole discussio=
n was about domU.<br>
&gt; Jan<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--20cf303f63e8668e1004fd31d0f2--

