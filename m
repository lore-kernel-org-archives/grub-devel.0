Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ckXpI-0002d0-DA
	for mharc-grub-devel@gnu.org; Sun, 05 Mar 2017 10:12:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37008)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1ckXpF-0002cs-Pn
	for grub-devel@gnu.org; Sun, 05 Mar 2017 10:11:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1ckXpE-0001gT-9n
	for grub-devel@gnu.org; Sun, 05 Mar 2017 10:11:57 -0500
Received: from mail-ua0-x22d.google.com ([2607:f8b0:400c:c08::22d]:36309)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1ckXpE-0001gF-3f
	for grub-devel@gnu.org; Sun, 05 Mar 2017 10:11:56 -0500
Received: by mail-ua0-x22d.google.com with SMTP id 72so145988651uaf.3
	for <grub-devel@gnu.org>; Sun, 05 Mar 2017 07:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=Kqv7dpuEvvcIkT+QkqcPWU+3A86Mcdz/wIJVgGiyMnk=;
	b=uPffrpHHb90Lwdzz0mKUTWkBpDtlyH2hJL4UZ2IlqnSbuTh8QFlb4MbytjLdZGDiMd
	Tze4JP+boKk3DyRoANL+nrWQfc4uxr/F/xbMepEtOzkaekvpB/XO1X7HVTit0djcwKvG
	8D0nVk0VmEaXHbkEZCkfwLLLGDWPgtmS1nI7redogIcCfc/cJlbw3olFKroVFSpBA59K
	Rjb7mlWfuDgyQDwN2zL1M5UPJ56EYIM7IgFgW/TT84z9Dv2LjaGx6htPfwl81UH5AH8C
	+10ordOvtvIH7vsKUkgurLlLIiRksAWWiKGfAEWoqEelv+HNAns+rkCc5W1Z97370iXP
	rRuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=Kqv7dpuEvvcIkT+QkqcPWU+3A86Mcdz/wIJVgGiyMnk=;
	b=L/3X9TKy23AKraPEAYtAVgBC0PwuG6Wt45WBSy4gzKTSHpQMwhz3PTpsKvwY7MfSum
	YuWHQZOaFeeGf3zOoP6lUhx41CNjl3iV+wJgdMyXQhb0aEjk932dKuAlYpJ0NdYU0Geb
	VlbKvxjKNbMontdvLbmqrgoje9OvYhD3hebdQT/oYJaND1q3fsKCV+/NU3uOSdiMECMn
	BP78MMqwfiKOtrEY/gUOrY6bDhQMZcWAVm98KfwW/AS6GjlttjPSCCiqYjHyEzJBXgp4
	+AEREPlM9cB/2icJDL2fs45uY2t+pJl74r+bUB7QHpIVOE62NrYYTGXcYWmCCg3WOIVx
	7D+g==
X-Gm-Message-State: AMke39nseyYEXCTgen6iIUmokCD2lK+pHxi9dhxfHNkQNp2QPfie4fE74krgBJw7YLKk4pscGN3Lvhf3JtcNVw==
X-Received: by 10.176.85.29 with SMTP id t29mr5795127uaa.82.1488726713982;
	Sun, 05 Mar 2017 07:11:53 -0800 (PST)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Sun, 5 Mar 2017 07:11:53 -0800 (PST)
In-Reply-To: <CAOifn+3Q=fdB1hEk2tceL26rDZm-d3eD-9Ddd9wZeszuTDo51g@mail.gmail.com>
References: <CAOifn+3gTwnp_u5Z_5DLcEX=XwWo6c_tC8GgzzvQvnYEqHsSBg@mail.gmail.com>
	<CAOifn+281=_+w9cvyU2ztEp=ix_o44aCG7RPuNuKsnAoVFNv+g@mail.gmail.com>
	<CAA91j0UNn=3qjj92yNemx+kg6qCBAbCzc-EJLCQYsP5z4UZnWQ@mail.gmail.com>
	<CAEYzJUH6UMEUv-_BzeBih+fs32qeX2qT4ktZ074uEHBXz87+YQ@mail.gmail.com>
	<CAOifn+0M519+xF-pcM_dBtEWydHTwdQNgkz2u1O3AvaoG2O+CA@mail.gmail.com>
	<fd49791b-dc92-fa6b-88d8-9e6e2428a69d@gmail.com>
	<CAOifn+3Q=fdB1hEk2tceL26rDZm-d3eD-9Ddd9wZeszuTDo51g@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Sun, 5 Mar 2017 20:41:53 +0530
Message-ID: <CAOifn+2tYtaX4ZE2xDagSOPHXsd+J5miGAPC1SB6bn5SDtGTaQ@mail.gmail.com>
Subject: Re: USB3.0 XHCI support on GRUB2
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f403045dd7f8f466b70549fd323a
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::22d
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
X-List-Received-Date: Sun, 05 Mar 2017 15:11:59 -0000

--f403045dd7f8f466b70549fd323a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Getting Build error related to include path. Looks like some Makefile
problem

bus/usb/xhci/usb/xhci.c:36:26: fatal error: arch/virtual.h: No such file or
directory
 #include <arch/virtual.h>

On Thu, Mar 2, 2017 at 9:42 AM, Gailu Singh <gailu96@gmail.com> wrote:

> I am not using EFI. I am using coreboot with Intel FSP. Intel confirmed
> that XHCI controller is initialized by FSP and any standard XHCI driver
> should work on top of that.
>
> Problem Details:
>
> Requirement:
> My requirement is to load GRUB2 as payload from coreboot and Load Linux
> using GRUB2 (from USB pen drive and Hard Disk) based on grub menu selecti=
on
>
> Problem I am facing:
> 1. GRUB2 does not recognize USB pen drive, so can not boot linux from USB
> pen drive
> 2. GRUB2 does not recognize USB keyboard so not able to select menu entry
>
> Board: Intel Oxbohill CRB (Apollo lake)
>
>
>
> On Thu, Mar 2, 2017 at 9:29 AM, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
>
>> 02.03.2017 06:00, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> > Thanks for the update. I will try your patches on Apollo lake and repo=
rt
>> > back the results. Intel strategy seems to be XHCI only option on newer
>> > boards so sooner or later xhci support is required in Grub. Thanks for
>> your
>> > effort to take initiative.
>> >
>>
>> On physical platforms grub normally relies on firmware to access
>> devices. What exact problem do you solve? Why do you need direct xHCI
>> access? What firmware this board has (I presume, EFI)?
>>
>> > On Wed, Mar 1, 2017 at 4:07 PM, Bj=C3=B8rn Forsman <bjorn.forsman@gmai=
l.com>
>> > wrote:
>> >
>> >> On 1 March 2017 at 07:57, Andrei Borzenkov <arvidjaar@gmail.com>
>> wrote:
>> >>> Yes, Bj=C3=B8rn Forsman intended to work on implementation.
>> >>
>> >> So now is apparently a good time to tell you about the status of that
>> >> implementation :-)
>> >>
>> >>
>> >> The good:
>> >>
>> >> I ported the xHCI driver from Coreboot / libpayload to GRUB. In basic
>> >> tests, it works. (I tested a Lenovo G50-80 laptop with Intel Wildcat
>> >> Point-LP USB xHCI controller [8086:9cb1].)
>> >>
>> >>
>> >> The bad:
>> >>
>> >> The code doesn't support HUBs and completely hangs on one xHCI
>> >> controller I tested (Intel NUC6i5SYH Skylake with Sunrise Point-LP
>> >> xHCI USB controller [8086:9d2f]).
>> >>
>> >> The HUB problem is due to GRUB using a different code path for HUBs
>> >> than normal devices. I implemented hooks for "control_transfer" and
>> >> "bulk_transfer" in GRUB USB stack, because that required little
>> >> changes and it made it easy to hook it up with the xHCI driver. But
>> >> when GRUB sees a HUB, it uses the "old" setup_transfer code path whic=
h
>> >> isn't implemented in the xHCI driver.
>> >>
>> >> I'm thinking the "hanging" issue (the controller never responds to a
>> >> basic "NOP" command) is a problem with the Coreboot driver itself, or
>> >> more specifically, the lack of a "quirk" handling for this controller=
.
>> >> But blaming that driver doesn't fix it.
>> >>
>> >> About the implementation. I tried to change as little code as
>> >> possible, both in GRUB and the Coreboot driver, thinking that it'd
>> >> make maintenance easier. My reasoning was (perhaps wrongly?) that
>> >> there is little help to get in the community, and if I reuse enough o=
f
>> >> the Coreboot driver, I can easiliy re-import the driver if/when they
>> >> fix some bugs. This "change as little as possible" policy means that
>> >> now the xHCI driver initializes and tracks some state that also GRUB
>> >> USB stack does. It works but it's not something I think is good enoug=
h
>> >> to integrate in mainline GRUB. (That's one of the reasons why I didn'=
t
>> >> tell you about the status earlier. I don't see how to make it "clean"
>> >> enough for mainline. Also, the above issues are sort of blockers in
>> >> themselves.)
>> >>
>> >>
>> >> The ugly :-)
>> >>
>> >> https://github.com/bjornfor/grub/tree/add-coreboot-xhci-
>> >> driver-2nd-attempt-v2
>> >>
>> >> (I just cleaned up history and rebased on master, so it's less ugly
>> >> than it was a few hours ago.)
>> >>
>> >> Best regards,
>> >> Bj=C3=B8rn Forsman
>> >>
>> >
>>
>>
>

--f403045dd7f8f466b70549fd323a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Getting Build error related to include path. Looks like so=
me Makefile problem<div><br></div><div><div>bus/usb/xhci/usb/xhci.c:36:26: =
fatal error: arch/virtual.h: No such file or directory</div><div>=C2=A0#inc=
lude &lt;arch/virtual.h&gt;</div></div></div><div class=3D"gmail_extra"><br=
><div class=3D"gmail_quote">On Thu, Mar 2, 2017 at 9:42 AM, Gailu Singh <sp=
an dir=3D"ltr">&lt;<a href=3D"mailto:gailu96@gmail.com" target=3D"_blank">g=
ailu96@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><d=
iv dir=3D"ltr">I am not using EFI. I am using coreboot with Intel FSP. Inte=
l confirmed that XHCI controller is initialized by FSP and any standard XHC=
I driver should work on top of that.<div><br></div><div>Problem Details:</d=
iv><div><br></div><div>Requirement:</div><div>My requirement is to load GRU=
B2 as payload from coreboot and Load Linux using GRUB2 (from USB pen drive =
and Hard Disk) based on grub menu selection</div><div><br></div><div>Proble=
m I am facing:</div><div>1. GRUB2 does not recognize USB pen drive, so can =
not boot linux from USB pen drive</div><div>2. GRUB2 does not recognize USB=
 keyboard so not able to select menu entry</div><div><br></div><div>Board: =
Intel Oxbohill CRB (Apollo lake)</div><div><br></div><div><br></div></div><=
div class=3D"HOEnZb"><div class=3D"h5"><div class=3D"gmail_extra"><br><div =
class=3D"gmail_quote">On Thu, Mar 2, 2017 at 9:29 AM, Andrei Borzenkov <spa=
n dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">=
arvidjaar@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>02.03.2017 06:00, Gailu Singh =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<span>&gt; Thanks for the update. I will try your patches on Apollo lake an=
d report<br>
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
<div class=3D"m_-4458500334724243454HOEnZb"><div class=3D"m_-44585003347242=
43454h5"><br>
&gt; On Wed, Mar 1, 2017 at 4:07 PM, Bj=C3=B8rn Forsman &lt;<a href=3D"mail=
to:bjorn.forsman@gmail.com" target=3D"_blank">bjorn.forsman@gmail.com</a>&g=
t;<br>
&gt; wrote:<br>
&gt;<br>
&gt;&gt; On 1 March 2017 at 07:57, Andrei Borzenkov &lt;<a href=3D"mailto:a=
rvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt; wrote:<br=
>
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
-" rel=3D"noreferrer" target=3D"_blank">https://github.com/bjornfor/gr<wbr>=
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
</div></div></blockquote></div><br></div>

--f403045dd7f8f466b70549fd323a--

