Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cjI6O-0004Sb-39
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2017 23:12:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54999)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cjI6K-0004R1-Jg
	for grub-devel@gnu.org; Wed, 01 Mar 2017 23:12:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cjI6I-0000MB-VN
	for grub-devel@gnu.org; Wed, 01 Mar 2017 23:12:24 -0500
Received: from mail-ua0-x22a.google.com ([2607:f8b0:400c:c08::22a]:35024)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cjI6I-0000Lz-PN
	for grub-devel@gnu.org; Wed, 01 Mar 2017 23:12:22 -0500
Received: by mail-ua0-x22a.google.com with SMTP id q7so31738866uaf.2
	for <grub-devel@gnu.org>; Wed, 01 Mar 2017 20:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=lK14Cu48WrVY3ZhOGeTCPgjPzPFprVTq2pUQoP92wGs=;
	b=BR3Y98QwoaJv8icaMxRNG95N259B0P6ipgwA704xb3I1ixqBmqmfyYSf0crTBpwcjw
	6iFRdeuXOfpgzChcr3hTZtAJdKMgXuUe8jK4oqevLl+bkC1COqDPCrSGF8MoNaSw7WYc
	XkatxdRkfSmVqCoIef0qNxlOJbXNBZbZdS0YCRDbnMWvLh5T+7irEtCzJL5GkRctgeTk
	z1R1HOk+NkUm+e4tomwtikQ8dj5W9RWJa+G3E4ahyQRGk8FVZ2WIIv5relQLK95bl94q
	oCEmga+288bvZeXuaQSp6yiKIqaebLc/99MvJJO0CG0KIQn6Zx7rPnti2AkwCy4F2q4h
	IJwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=lK14Cu48WrVY3ZhOGeTCPgjPzPFprVTq2pUQoP92wGs=;
	b=JQcOHcTxTDqbz+w6fnOzHrjWECS43ygSr3gr6bHN36SX/QjT3kkp0kF2araj8tbTLT
	UlhwliRlvoXHEtx13jdoa9zdpiXSIoOo2BxDvBL6hRD4U8gngHkzSdvBt3QAjJmrZi8Q
	JpgG0TgLGEw4RKRDDBj32qN+Au/4+kL5bcXJiVJrRXFnJkwVFm8jUGCPYeBKxC5LE4zI
	u3wkeEdlNx+Tyaa4Te6dYofZ7W2x4phQtsZ6BkJWBaxuz6xlOKWRi8gkIHCFG+5yd9Ai
	+Xw/EEuaO5efpxL9Hzch+Iml7iWNod2+cxHhJqeePsuL5A5vI5UEsjRbl5mXUq3FFpg2
	MrzQ==
X-Gm-Message-State: AMke39mKPr5KLYi3vqFOnPM09cuTYFL441bdAyfNgAkgRr/AuOMQGUvPBb88sfffLwAXGj6eFi/upc8KGxPfjA==
X-Received: by 10.31.149.15 with SMTP id x15mr1975797vkd.130.1488427942262;
	Wed, 01 Mar 2017 20:12:22 -0800 (PST)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Wed, 1 Mar 2017 20:12:21 -0800 (PST)
In-Reply-To: <fd49791b-dc92-fa6b-88d8-9e6e2428a69d@gmail.com>
References: <CAOifn+3gTwnp_u5Z_5DLcEX=XwWo6c_tC8GgzzvQvnYEqHsSBg@mail.gmail.com>
	<CAOifn+281=_+w9cvyU2ztEp=ix_o44aCG7RPuNuKsnAoVFNv+g@mail.gmail.com>
	<CAA91j0UNn=3qjj92yNemx+kg6qCBAbCzc-EJLCQYsP5z4UZnWQ@mail.gmail.com>
	<CAEYzJUH6UMEUv-_BzeBih+fs32qeX2qT4ktZ074uEHBXz87+YQ@mail.gmail.com>
	<CAOifn+0M519+xF-pcM_dBtEWydHTwdQNgkz2u1O3AvaoG2O+CA@mail.gmail.com>
	<fd49791b-dc92-fa6b-88d8-9e6e2428a69d@gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Thu, 2 Mar 2017 09:42:21 +0530
Message-ID: <CAOifn+3Q=fdB1hEk2tceL26rDZm-d3eD-9Ddd9wZeszuTDo51g@mail.gmail.com>
Subject: Re: USB3.0 XHCI support on GRUB2
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114264d6c5c1be0549b7a262
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::22a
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
X-List-Received-Date: Thu, 02 Mar 2017 04:12:26 -0000

--001a114264d6c5c1be0549b7a262
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I am not using EFI. I am using coreboot with Intel FSP. Intel confirmed
that XHCI controller is initialized by FSP and any standard XHCI driver
should work on top of that.

Problem Details:

Requirement:
My requirement is to load GRUB2 as payload from coreboot and Load Linux
using GRUB2 (from USB pen drive and Hard Disk) based on grub menu selection

Problem I am facing:
1. GRUB2 does not recognize USB pen drive, so can not boot linux from USB
pen drive
2. GRUB2 does not recognize USB keyboard so not able to select menu entry

Board: Intel Oxbohill CRB (Apollo lake)



On Thu, Mar 2, 2017 at 9:29 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> 02.03.2017 06:00, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > Thanks for the update. I will try your patches on Apollo lake and repor=
t
> > back the results. Intel strategy seems to be XHCI only option on newer
> > boards so sooner or later xhci support is required in Grub. Thanks for
> your
> > effort to take initiative.
> >
>
> On physical platforms grub normally relies on firmware to access
> devices. What exact problem do you solve? Why do you need direct xHCI
> access? What firmware this board has (I presume, EFI)?
>
> > On Wed, Mar 1, 2017 at 4:07 PM, Bj=C3=B8rn Forsman <bjorn.forsman@gmail=
.com>
> > wrote:
> >
> >> On 1 March 2017 at 07:57, Andrei Borzenkov <arvidjaar@gmail.com> wrote=
:
> >>> Yes, Bj=C3=B8rn Forsman intended to work on implementation.
> >>
> >> So now is apparently a good time to tell you about the status of that
> >> implementation :-)
> >>
> >>
> >> The good:
> >>
> >> I ported the xHCI driver from Coreboot / libpayload to GRUB. In basic
> >> tests, it works. (I tested a Lenovo G50-80 laptop with Intel Wildcat
> >> Point-LP USB xHCI controller [8086:9cb1].)
> >>
> >>
> >> The bad:
> >>
> >> The code doesn't support HUBs and completely hangs on one xHCI
> >> controller I tested (Intel NUC6i5SYH Skylake with Sunrise Point-LP
> >> xHCI USB controller [8086:9d2f]).
> >>
> >> The HUB problem is due to GRUB using a different code path for HUBs
> >> than normal devices. I implemented hooks for "control_transfer" and
> >> "bulk_transfer" in GRUB USB stack, because that required little
> >> changes and it made it easy to hook it up with the xHCI driver. But
> >> when GRUB sees a HUB, it uses the "old" setup_transfer code path which
> >> isn't implemented in the xHCI driver.
> >>
> >> I'm thinking the "hanging" issue (the controller never responds to a
> >> basic "NOP" command) is a problem with the Coreboot driver itself, or
> >> more specifically, the lack of a "quirk" handling for this controller.
> >> But blaming that driver doesn't fix it.
> >>
> >> About the implementation. I tried to change as little code as
> >> possible, both in GRUB and the Coreboot driver, thinking that it'd
> >> make maintenance easier. My reasoning was (perhaps wrongly?) that
> >> there is little help to get in the community, and if I reuse enough of
> >> the Coreboot driver, I can easiliy re-import the driver if/when they
> >> fix some bugs. This "change as little as possible" policy means that
> >> now the xHCI driver initializes and tracks some state that also GRUB
> >> USB stack does. It works but it's not something I think is good enough
> >> to integrate in mainline GRUB. (That's one of the reasons why I didn't
> >> tell you about the status earlier. I don't see how to make it "clean"
> >> enough for mainline. Also, the above issues are sort of blockers in
> >> themselves.)
> >>
> >>
> >> The ugly :-)
> >>
> >> https://github.com/bjornfor/grub/tree/add-coreboot-xhci-
> >> driver-2nd-attempt-v2
> >>
> >> (I just cleaned up history and rebased on master, so it's less ugly
> >> than it was a few hours ago.)
> >>
> >> Best regards,
> >> Bj=C3=B8rn Forsman
> >>
> >
>
>

--001a114264d6c5c1be0549b7a262
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I am not using EFI. I am using coreboot with Intel FSP. In=
tel confirmed that XHCI controller is initialized by FSP and any standard X=
HCI driver should work on top of that.<div><br></div><div>Problem Details:<=
/div><div><br></div><div>Requirement:</div><div>My requirement is to load G=
RUB2 as payload from coreboot and Load Linux using GRUB2 (from USB pen driv=
e and Hard Disk) based on grub menu selection</div><div><br></div><div>Prob=
lem I am facing:</div><div>1. GRUB2 does not recognize USB pen drive, so ca=
n not boot linux from USB pen drive</div><div>2. GRUB2 does not recognize U=
SB keyboard so not able to select menu entry</div><div><br></div><div>Board=
: Intel Oxbohill CRB (Apollo lake)</div><div><br></div><div><br></div></div=
><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Thu, Mar 2, 2=
017 at 9:29 AM, Andrei Borzenkov <span dir=3D"ltr">&lt;<a href=3D"mailto:ar=
vidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt;</span> wro=
te:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-=
left:1px #ccc solid;padding-left:1ex">02.03.2017 06:00, Gailu Singh =D0=BF=
=D0=B8=D1=88=D0=B5=D1=82:<br>
<span class=3D"">&gt; Thanks for the update. I will try your patches on Apo=
llo lake and report<br>
&gt; back the results. Intel strategy seems to be XHCI only option on newer=
<br>
&gt; boards so sooner or later xhci support is required in Grub. Thanks for=
 your<br>
&gt; effort to take initiative.<br>
&gt;<br>
<br>
</span>On physical platforms grub normally relies on firmware to access<br>
devices. What exact problem do you solve? Why do you need direct xHCI<br>
access? What firmware this board has (I presume, EFI)?<br>
<div class=3D"HOEnZb"><div class=3D"h5"><br>
&gt; On Wed, Mar 1, 2017 at 4:07 PM, Bj=C3=B8rn Forsman &lt;<a href=3D"mail=
to:bjorn.forsman@gmail.com">bjorn.forsman@gmail.com</a>&gt;<br>
&gt; wrote:<br>
&gt;<br>
&gt;&gt; On 1 March 2017 at 07:57, Andrei Borzenkov &lt;<a href=3D"mailto:a=
rvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br>
&gt;&gt;&gt; Yes, Bj=C3=B8rn Forsman intended to work on implementation.<br=
>
&gt;&gt;<br>
&gt;&gt; So now is apparently a good time to tell you about the status of t=
hat<br>
&gt;&gt; implementation :-)<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; The good:<br>
&gt;&gt;<br>
&gt;&gt; I ported the xHCI driver from Coreboot / libpayload to GRUB. In ba=
sic<br>
&gt;&gt; tests, it works. (I tested a Lenovo G50-80 laptop with Intel Wildc=
at<br>
&gt;&gt; Point-LP USB xHCI controller [8086:9cb1].)<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; The bad:<br>
&gt;&gt;<br>
&gt;&gt; The code doesn&#39;t support HUBs and completely hangs on one xHCI=
<br>
&gt;&gt; controller I tested (Intel NUC6i5SYH Skylake with Sunrise Point-LP=
<br>
&gt;&gt; xHCI USB controller [8086:9d2f]).<br>
&gt;&gt;<br>
&gt;&gt; The HUB problem is due to GRUB using a different code path for HUB=
s<br>
&gt;&gt; than normal devices. I implemented hooks for &quot;control_transfe=
r&quot; and<br>
&gt;&gt; &quot;bulk_transfer&quot; in GRUB USB stack, because that required=
 little<br>
&gt;&gt; changes and it made it easy to hook it up with the xHCI driver. Bu=
t<br>
&gt;&gt; when GRUB sees a HUB, it uses the &quot;old&quot; setup_transfer c=
ode path which<br>
&gt;&gt; isn&#39;t implemented in the xHCI driver.<br>
&gt;&gt;<br>
&gt;&gt; I&#39;m thinking the &quot;hanging&quot; issue (the controller nev=
er responds to a<br>
&gt;&gt; basic &quot;NOP&quot; command) is a problem with the Coreboot driv=
er itself, or<br>
&gt;&gt; more specifically, the lack of a &quot;quirk&quot; handling for th=
is controller.<br>
&gt;&gt; But blaming that driver doesn&#39;t fix it.<br>
&gt;&gt;<br>
&gt;&gt; About the implementation. I tried to change as little code as<br>
&gt;&gt; possible, both in GRUB and the Coreboot driver, thinking that it&#=
39;d<br>
&gt;&gt; make maintenance easier. My reasoning was (perhaps wrongly?) that<=
br>
&gt;&gt; there is little help to get in the community, and if I reuse enoug=
h of<br>
&gt;&gt; the Coreboot driver, I can easiliy re-import the driver if/when th=
ey<br>
&gt;&gt; fix some bugs. This &quot;change as little as possible&quot; polic=
y means that<br>
&gt;&gt; now the xHCI driver initializes and tracks some state that also GR=
UB<br>
&gt;&gt; USB stack does. It works but it&#39;s not something I think is goo=
d enough<br>
&gt;&gt; to integrate in mainline GRUB. (That&#39;s one of the reasons why =
I didn&#39;t<br>
&gt;&gt; tell you about the status earlier. I don&#39;t see how to make it =
&quot;clean&quot;<br>
&gt;&gt; enough for mainline. Also, the above issues are sort of blockers i=
n<br>
&gt;&gt; themselves.)<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; The ugly :-)<br>
&gt;&gt;<br>
&gt;&gt; <a href=3D"https://github.com/bjornfor/grub/tree/add-coreboot-xhci=
-" rel=3D"noreferrer" target=3D"_blank">https://github.com/bjornfor/<wbr>gr=
ub/tree/add-coreboot-xhci-</a><br>
&gt;&gt; driver-2nd-attempt-v2<br>
&gt;&gt;<br>
&gt;&gt; (I just cleaned up history and rebased on master, so it&#39;s less=
 ugly<br>
&gt;&gt; than it was a few hours ago.)<br>
&gt;&gt;<br>
&gt;&gt; Best regards,<br>
&gt;&gt; Bj=C3=B8rn Forsman<br>
&gt;&gt;<br>
&gt;<br>
<br>
</div></div></blockquote></div><br></div>

--001a114264d6c5c1be0549b7a262--

