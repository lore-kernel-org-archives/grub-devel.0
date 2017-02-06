Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1capR8-0006au-PJ
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2017 14:58:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54925)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1capR5-0006aQ-LP
	for grub-devel@gnu.org; Mon, 06 Feb 2017 14:58:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1capR4-0008Qm-ES
	for grub-devel@gnu.org; Mon, 06 Feb 2017 14:58:51 -0500
Received: from mail-vk0-x231.google.com ([2607:f8b0:400c:c05::231]:35232)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1capR4-0008Oh-9Z
	for grub-devel@gnu.org; Mon, 06 Feb 2017 14:58:50 -0500
Received: by mail-vk0-x231.google.com with SMTP id x75so63332133vke.2
	for <grub-devel@gnu.org>; Mon, 06 Feb 2017 11:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=2OD+Wgk1/2qI8cpwXYvpheq1wGlheuKrolpVn8XbcMg=;
	b=gr7URcLpXy+Yb2cty2Wv65fnwQmjfWo4ly8zwOGsVEat/TigNbcNZzvslUCFdd4JOA
	YfGs5H0eH1KvHySY91HqhDKTKpKIcguH9iesXWzInV6vgwdHFaaIwNyD9xkKZ8vDe784
	VIrdXUjo6Cex9D1qr0Iq0E53NrcQ/q4Vvv1Jdmb556KYidNLnA7bMURbk+fG/VJR8d8n
	0fQQUlMxSxLvv8PPYtpAYn9CE0tHFKRGrqV1fKXGCcmNUfvWQM4N3k7/6MYw3PturvY5
	UKAioKVZB6/DUDi0xHRkVur1gv8RCpht3rHpapJ1zx8tBkxMafOyZ5U60MyU7zM+aJXB
	hvwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=2OD+Wgk1/2qI8cpwXYvpheq1wGlheuKrolpVn8XbcMg=;
	b=ZKVn0fm0yjSlmu7WNgqGwvmrm/jkPprVMNaadl4SUjupk/oBKk23461Nea51F7mYAI
	79ARfMTHMPFfs4RnW+0wp3tsHD7wf0qXf0llLQHIQ+EtOdTBjPhXcBo+Q67p0G/i8tJF
	XcUNj+Fu+zax4grQP/6bFYoWuJmtZ3H0tNcayOT9kBGLml52v0GU35L6bsg4VRJ2/Fyj
	YLH/Y047WirSSSiYYj/oVxSoR1CcaK0yGxW+5HlxY/CFF5q1XrlWLnx7GT9rPnTqOxHH
	Ll7E3Bk+vUeAYd0Dgkt3bJJ8GjRuOAbWljSBid37F+hXva9P+FcRykfpzYJhWeI1ul84
	Ey7Q==
X-Gm-Message-State: AMke39kV+41UQ2L/MoaHlC95C+WVtaRiuUFkithdWWHayyjS49V32+rc+V7pH7rekdfaucpLnnJVdOAXdtfH0A==
X-Received: by 10.31.79.132 with SMTP id d126mr5410877vkb.24.1486411127894;
	Mon, 06 Feb 2017 11:58:47 -0800 (PST)
MIME-Version: 1.0
References: <20170124003828.24762-1-mjg59@coreos.com>
	<CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
	<CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
	<CAEaD8JO7mkz+oJU89iXcrtQiCM3i813C4J828U9o6d8AU7GQHg@mail.gmail.com>
	<CAPeXnHtj-TLsnqPO95pLWo3UrQ1+S6ZGpa+tdzjtD7Rj-e-hhA@mail.gmail.com>
	<CAEaD8JPfk_QUVXbcFg1yN2-_Bdr0niyKW92xzn1BC7xSZ1gP+A@mail.gmail.com>
	<20170204212359.GA11656@srcf.ucam.org>
	<CAEaD8JNkw386SMmADrC_EHj9GvmydW_ahDVgmo24yKQ+c0+x_g@mail.gmail.com>
	<CAEaD8JO+U4-jmZ4p6iK9zcsEpNht5Hi69WzYuM4yEEKdkNwFjQ@mail.gmail.com>
	<20170206164338.GA4484@srcf.ucam.org>
In-Reply-To: <20170206164338.GA4484@srcf.ucam.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 06 Feb 2017 19:58:37 +0000
Message-ID: <CAEaD8JPpP2kqt9Ad7dnvi=23RJGFvOFv-Y3zVE3XqfJukcrpKg@mail.gmail.com>
Subject: Re: Support for TPM measurements on UEFI systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114dd4cc44ba270547e20f8e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::231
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
X-List-Received-Date: Mon, 06 Feb 2017 19:58:52 -0000

--001a114dd4cc44ba270547e20f8e
Content-Type: text/plain; charset=UTF-8

On Mon, 6 Feb 2017, 17:44 Matthew Garrett <mjg59@srcf.ucam.org> wrote:

> On Sun, Feb 05, 2017 at 01:28:20PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > See verify.h for the interface. Obviously if you need changes in the API,
> > please say.
>
> I think that's a starting point, but it doesn't seem sufficient for some
> of the cases I care about. For instance, measuring boot state isn't just
> about the files that are read - we also need to measure the commands
> that grub runs and the command line passed to the kernel, for instance.
>
Those can be added as separate non-file verification hooks if they are
needed.

> Ideally we'd also have more context available in order to make a better
> decision about which PCR to measure something into, but I can't think of
> a good way to do that simply by hooking open. That also seems to make it
> difficult to implement a handler that should only be verifying some
> objects - for instance, a UEFI secure boot handler only wants to verify
> the kernel (or something that's chainloaded) and ignore everything else.
>
This branch adds additional parameter to open that indicates what's the
file will be used for (kernel, initrd, ...). In which cases doesn't it
provide enough context?

>
> --
> Matthew Garrett | mjg59@srcf.ucam.org
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114dd4cc44ba270547e20f8e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Mon, 6 Feb 2017, 17:=
44 Matthew Garrett &lt;<a href=3D"mailto:mjg59@srcf.ucam.org">mjg59@srcf.uc=
am.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Sun, Feb 0=
5, 2017 at 01:28:20PM +0000, Vladimir &#39;phcoder&#39; Serbinenko wrote:<b=
r class=3D"gmail_msg">
&gt; See verify.h for the interface. Obviously if you need changes in the A=
PI,<br class=3D"gmail_msg">
&gt; please say.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
I think that&#39;s a starting point, but it doesn&#39;t seem sufficient for=
 some<br class=3D"gmail_msg">
of the cases I care about. For instance, measuring boot state isn&#39;t jus=
t<br class=3D"gmail_msg">
about the files that are read - we also need to measure the commands<br cla=
ss=3D"gmail_msg">
that grub runs and the command line passed to the kernel, for instance.<br =
class=3D"gmail_msg"></blockquote></div><div>Those can be added as separate =
non-file verification hooks if they are needed.</div><div class=3D"gmail_qu=
ote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex">
Ideally we&#39;d also have more context available in order to make a better=
<br class=3D"gmail_msg">
decision about which PCR to measure something into, but I can&#39;t think o=
f<br class=3D"gmail_msg">
a good way to do that simply by hooking open. That also seems to make it<br=
 class=3D"gmail_msg">
difficult to implement a handler that should only be verifying some<br clas=
s=3D"gmail_msg">
objects - for instance, a UEFI secure boot handler only wants to verify<br =
class=3D"gmail_msg">
the kernel (or something that&#39;s chainloaded) and ignore everything else=
.<br class=3D"gmail_msg"></blockquote></div><div>This branch adds additiona=
l parameter to open that indicates what&#39;s the file will be used for (ke=
rnel, initrd, ...). In which cases doesn&#39;t it provide enough context?</=
div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
Matthew Garrett | <a href=3D"mailto:mjg59@srcf.ucam.org" class=3D"gmail_msg=
" target=3D"_blank">mjg59@srcf.ucam.org</a><br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a114dd4cc44ba270547e20f8e--

